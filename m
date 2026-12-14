Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2DF606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxz7hRhn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9100710E7E6;
	Mon, 14 Dec 2026 13:48:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E38B10E7E6;
 Mon, 14 Dec 2026 13:47:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9F1D0611A7;
 Mon, 14 Dec 2026 13:47:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D371F00936;
 Mon, 14 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797256077;
 bh=QdA32SbMQkOHwTc9vzB0SmZkEgvblZwb8OILbia03Bs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lxz7hRhndHG2MZlZFD7sE20pIIcSkUpp1kO7AnseLi+n76c3ZjUSEQip5f8QHcXaR
 nfux92LvrAHZutXnC6qJKrU9p1jIcldxSVM+2zdEztUPQISsK8X4sIQDDoh815EJUm
 EswOMPEien4d5VnyE/DGgDDvJg2mubm8OCFmNwzP7/4+VlXQgJySeSd/Jzd6Qb+czw
 6cTX2eYcDibRCYHLFmeOYtSqdi1BBYWhwnZ4mmanZjZXhpGwp0KopGPYKROEL/+l1l
 iQM9jSAYwwr9nEdxlNNC9UjlKalzXxkqUBKPJGj3WpdXsgiBMRi+ELSV9ksoHhkF0m
 Ul+lRQpa4RGJg==
Message-ID: <sashiko-outbox-268644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/gsc: reload GSC FW after S3 when proxy init failed
To: "Ward Vandewege" <ward@jhvc.com>, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214001645.9875-1-ward@jhvc.com>
References: <20261214001645.9875-1-ward@jhvc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:47:56 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/gsc: stale proxy.init_failed after gsc_upload()
  failure
- [Medium] drm/xe/gsc: proxy bind check races with MEI S3 unbind and
  async rescan
- [Low] drm/xe/gsc: unlocked gsc->proxy.init_failed race with
  xe_gsc_load_start()
--

commit 375937a875d7dbd3639281b1ff1985e22efc49b6
Author: Ward Vandewege <ward@jhvc.com>

drm/xe/gsc: reload GSC FW after S3 when proxy init failed

This commit tracks GSC proxy initialization failures separately in
gsc->proxy.init_failed and allows xe_gsc_load_start() to retry loading
GSC firmware when the hardware returns to reset after S3 resume.  It
also skips the proxy bind wait in gsc_upload_and_init() if proxy init
previously failed and the MEI proxy component is not bound.

> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd8..1b156a89524c6 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c

[ ... ]

> @@ -299,10 +307,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>  	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
>  		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
> =20
> +	if (gsc->proxy.init_failed && !xe_gsc_proxy_component_bound(gsc)) {
> +		xe_gt_info(gt,
> +			   "GSC FW reloaded without proxy (previous proxy init failed)\n");
> +		return -ENODEV;
> +	}

[Severity: Medium]
Can this one-shot check race with MEI re-enumerating and rebinding
mei_gsc_proxy after S3 resume?

On S3 suspend, mei_me_pci_suspend() -> mei_stop() ->
mei_cl_bus_remove_devices() removes mei_gsc_proxy, which runs
xe_gsc_proxy_component_unbind() and clears gsc->proxy.component to NULL.
On S3 resume, MEI rebinds the component asynchronously via
bus_rescan_work while xe immediately schedules gsc_work():

MEI resume                         xe resume
mei_me_pci_resume()                xe_pm_resume()
  mei_restart()                      xe_gt_resume()
  ...                                  xe_gsc_load_start()
                                         queue_work(gsc->wq, &gsc->work)
                                   gsc_work()
                                     gsc_upload_and_init()
                                       xe_gsc_proxy_component_bound()
                                         <-- sees NULL, returns -ENODEV
  mei_host_client_init()
    schedule_work(bus_rescan_work)
bus_rescan_work
  xe_gsc_proxy_component_bind()    <-- binds too late, no proxy kick

Once gsc->proxy.init_failed has been set (for example, after a transient
boot failure or late-loaded mei_gsc_proxy), this skips
xe_gsc_proxy_start() and leaves GSC proxy, PXP, and HDCP 2.x unable to
recover across S3 cycles.

> =20
>  	ret =3D xe_gsc_proxy_start(gsc);
> -	if (ret)
> +	if (ret) {
> +		gsc->proxy.init_failed =3D true;
>  		return ret;
> +	}
> =20
> +	gsc->proxy.init_failed =3D false;
>  	xe_gt_dbg(gt, "GSC proxy init completed\n");
> =20
>  	return 0;

[Severity: Medium]
Does gsc->proxy.init_failed stay stale if a post-S3 retry fails earlier
in gsc_upload()?

gsc_upload_and_init() only clears gsc->proxy.init_failed after
xe_gsc_proxy_start() succeeds.  If gsc_upload() fails on a post-S3 retry
and returns early, gsc_work() marks gsc->fw as XE_UC_FIRMWARE_LOAD_FAIL
while gsc->proxy.init_failed remains true.

That misclassifies a firmware upload failure as a proxy-only failure, so
xe_gsc_load_start() keeps sanitizing gsc->fw and retrying the broken
upload on later GT resets and S3 resumes, regressing commit 2160f6f6e3cf
("drm/xe/gsc: Do not attempt to load the GSC multiple times").  Clearing
gsc->proxy.init_failed when gsc_upload() fails (for ret !=3D -EEXIST)
avoids the stale state.

[ ... ]

> @@ -518,15 +535,19 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
>  		return;
> =20
>  	/*
> -	 * The GSC HW is only reset by driver FLR or D3cold entry. We don't
> -	 * support the former at runtime, while the latter is only supported on
> -	 * DGFX, for which we don't support GSC. Therefore, if GSC failed to
> -	 * load previously there is no need to try again because the HW is
> -	 * stuck in the error state.
> +	 * On iGPUs, the GSC HW survives GT resets and D3hot, and at runtime is
> +	 * only reset by driver FLR or ACPI S3 (D3cold is only supported on DGF=
X,
> +	 * for which we don't support GSC). If GSC failed to load previously,
> +	 * only retry when it failed solely at proxy init and the HW is back in
> +	 * reset (e.g., after S3 resume) so media GT can re-enter MC6.
>  	 */
>  	xe_assert(xe, !IS_DGFX(xe));
> -	if (xe_uc_fw_is_in_error_state(&gsc->fw))
> -		return;
> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
> +		if (!gsc->proxy.init_failed || !gsc_fw_is_in_reset(gt))
> +			return;
> +
> +		xe_uc_fw_sanitize(&gsc->fw);
> +	}

[Severity: Low]
Is there a data race on gsc->proxy.init_failed between gsc_work() and
xe_gsc_load_start()?

gt_reset_worker() calls do_gt_restart() -> xe_uc_load_hw() ->
xe_gsc_load_start() on gt->ordered_wq without flushing gsc->work, because
xe_gsc_stop_prepare() only waits up to 1s in
xe_gsc_wait_for_proxy_init_done().  When a GT reset overlaps with
gsc_work() finishing gsc_upload_and_init(), both sides access
gsc->proxy.init_failed without a lock or ordering against gsc->fw status:

gsc->wq                            gt->ordered_wq
gsc_work()                         gt_reset_worker()
  gsc_upload_and_init()              do_gt_restart()
    gsc->proxy.init_failed =3D ...       xe_gsc_load_start()
  xe_uc_fw_change_status(...)            xe_uc_fw_is_in_error_state()
                                         if (!gsc->proxy.init_failed ...)
                                           <-- unlocked data race

Serializing gsc->proxy.init_failed (for example under gsc->lock) or using
acquire/release ordering with the firmware status update would avoid the
KCSAN data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214001645.9875=
-1-ward@jhvc.com?part=3D1
