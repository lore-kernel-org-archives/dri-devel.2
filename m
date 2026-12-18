Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB19606A339
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebiUEVkT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F3D110ED73;
	Fri, 18 Dec 2026 04:17:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8775C10EE0D;
 Fri, 18 Dec 2026 04:17:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 41979453D3;
 Fri, 18 Dec 2026 04:17:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0840B1F000DA;
 Fri, 18 Dec 2026 04:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797567454;
 bh=MQVF7M7RuZpi8/BXvqkp6d7En4EOvwLIL5EDLNj2U3g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ebiUEVkTFd6enBE/ysE4pqvq/dRT/jil6WoNsWTpX/XFQGvtwNtvIPD/P3j+GYcTd
 aMkwdm1/HdSSnZEg2cRvz5qZWy2XRTkFF13E4ye3C0lhwkWuE6/sJgwbfuD4pD3ysr
 9ezNSpOg5kYJ9I362gSROA6BWQTVpWiUaZRHBlvA5LHmXCrGi1EBb6kg1VEKjjTjLE
 QBAYqVWtkU9ulPPt+audwN5i4ZMtfWOeUiRkMojVmVnZ4GBMEvCpOWZaX7OlVkVV7v
 0tj83onMZnotZyzvgz16eJqMzRHlJBnyW81IfUW7JcYE9EgDTqiY6lGE6RmlWZQlyb
 CgGVO0ETnseWg==
Message-ID: <sashiko-outbox-276691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/xe/gsc: reload GSC FW after S3 when proxy init
 failed
To: "Ward Vandewege" <ward@jhvc.com>, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218035631.6263-1-ward@jhvc.com>
References: <20261218035631.6263-1-ward@jhvc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:17:33 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/gsc: gsc_work() leaks or mis-clears reload_in_progress
  and reload_done
- [Medium] drm/xe/gsc: xe_gsc_stop_prepare() 1000 ms timeout can abort
  post-S3 reload
- [Medium] drm/xe/gsc: unlocked gsc->fw status race desynchronizes
  proxy.init_failed
--

commit 603ed72cfb60fced0f0e2311de45f590f16f7b8e
Author: Ward Vandewege <ward@jhvc.com>

drm/xe/gsc: reload GSC FW after S3 when proxy init failed

This commit tracks GSC proxy initialization failure separately so that
xe_gsc_load_start() reloads GSC firmware without proxy after an S3 cycle
resets the hardware, keeping gsc->fw in XE_UC_FIRMWARE_LOAD_FAIL while
tracking the reload with reload_in_progress and reload_done.

> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd8..567a7fc940632 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c

[ ... ]

> @@ -372,10 +405,27 @@ static void gsc_work(struct work_struct *work)
> =20
>  	if (actions & GSC_ACTION_FW_LOAD) {
>  		ret =3D gsc_upload_and_init(gsc);
> -		if (ret && ret !=3D -EEXIST)
> -			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
> -		else
> +		if (ret && ret !=3D -EEXIST) {
> +			if (!xe_uc_fw_is_in_error_state(&gsc->fw))
> +				xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
> +		} else {
>  			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_RUNNING);
> +		}
> +
> +		spin_lock_irq(&gsc->lock);
> +		if (gsc->proxy.reload_in_progress) {
> +			gsc->proxy.reload_in_progress =3D false;
> +			complete_all(&gsc->proxy.reload_done);
> +			spin_unlock_irq(&gsc->lock);
> +
> +			/*
> +			 * Restore WA_22019338487 freq cap once the post-S3
> +			 * reload has finished (whether it succeeded or failed).
> +			 */
> +			xe_gt_sanitize_freq(gt);
> +		} else {
> +			spin_unlock_irq(&gsc->lock);
> +		}
>  	}

[Severity: Medium]
Can gsc_work() leave gsc->proxy.reload_in_progress set and reload_done
unsignaled if gsc_er_complete() returns an error?

Earlier in gsc_work(), work_actions is cleared and a non-zero return from
gsc_er_complete() returns early before GSC_ACTION_FW_LOAD runs.  If
GSC_ACTION_ER_COMPLETE coalesces with a post-S3 reload, reload_in_progress
stays true, reload_done never completes, and future reloads are blocked.

Separately, because gsc_work() does not check whether this invocation owns
the reload, a finishing initial load that just failed proxy init can clear
reload_in_progress and complete reload_done for a newly queued reload if
xe_gsc_load_start() runs before gsc_work() takes gsc->lock here.

Snapshotting reload ownership when draining gsc->work_actions and cleaning
it up on all exit paths would cover both cases.

[ ... ]

> @@ -518,15 +580,37 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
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
> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
> +		bool proxy_failed;
> +
> +		spin_lock_irq(&gsc->lock);
> +		proxy_failed =3D gsc->proxy.init_failed &&
> +			       !gsc->proxy.reload_in_progress;
> +		spin_unlock_irq(&gsc->lock);
> +
> +		if (!proxy_failed || !gsc_fw_is_in_reset(gt))
> +			return;
> +
> +		spin_lock_irq(&gsc->lock);
> +		if (!gsc->proxy.init_failed || gsc->proxy.reload_in_progress) {
> +			spin_unlock_irq(&gsc->lock);
> +			return;
> +		}
> +		gsc->proxy.reload_in_progress =3D true;
> +		reinit_completion(&gsc->proxy.reload_done);
> +		gsc->work_actions |=3D GSC_ACTION_FW_LOAD;
> +		spin_unlock_irq(&gsc->lock);
> +
> +		queue_work(gsc->wq, &gsc->work);
>  		return;
> +	}
> =20
>  	/* GSC FW survives GT reset and D3Hot */
>  	if (gsc_fw_is_loaded(gt)) {

[Severity: Medium]
Can a concurrent GT reset during initial proxy init desynchronize
gsc->fw status from gsc->proxy.init_failed?

During initial boot load, xe_gsc_proxy_start() can wait up to 20 s for
component bind while xe_gsc_stop_prepare() times out after 1000 ms in
xe_gsc_wait_for_proxy_init_done().  Because gsc->fw status is read and
updated without gsc->lock, gt_reset_worker() can race with gsc_work():

CPU0 (gt_reset_worker)                CPU1 (gsc_work)
xe_gsc_stop_prepare()
  xe_gsc_wait_for_proxy_init_done()
    times out after 1000 ms
...
xe_gsc_load_start()
  xe_uc_fw_is_in_error_state() =3D=3D false
  gsc_fw_is_loaded() =3D=3D true
                                      xe_gsc_proxy_start() fails
                                      gsc->proxy.init_failed =3D true
                                      xe_uc_fw_change_status(LOAD_FAIL)
  xe_uc_fw_change_status(TRANSFERRED) <-- overwrites LOAD_FAIL

That leaves gsc->proxy.init_failed true while gsc->fw is no longer in an
error state, so PXP stops returning -EIO and the next S3 resume bypasses
the error-state branch without setting reload_in_progress or reload_done.

[ ... ]

> @@ -569,8 +659,24 @@ void xe_gsc_stop_prepare(struct xe_gsc *gsc)
>  	struct xe_gt *gt =3D gsc_to_gt(gsc);
>  	int ret;
> =20
> -	if (!xe_uc_fw_is_loadable(&gsc->fw) || xe_uc_fw_is_in_error_state(&gsc-=
>fw))
> +	if (!xe_uc_fw_is_loadable(&gsc->fw))
> +		return;
> +
> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
> +		if (!xe_gsc_reload_in_progress(gsc))
> +			return;
> +
> +		/*
> +		 * Wait for an in-flight proxy-failed post-S3 reload (FW upload
> +		 * and HuC auth) before stopping the GT so we neither reset
> +		 * mid-load nor stall waiting for proxy init that is skipped.
> +		 */
> +		if (!wait_for_completion_timeout(&gsc->proxy.reload_done,
> +						 msecs_to_jiffies(1000)))
> +			xe_gt_err(gt,
> +				  "failed to wait for GSC FW reload before uc stop\n");
>  		return;
> +	}

[Severity: Medium]
Is a 1000 ms timeout enough for a full post-S3 GSC reload here?

gsc_work() only completes reload_done after gsc_upload() and xe_huc_auth()
finish, whose sequential timeouts easily exceed 1000 ms (emit_gsc_upload()
and query_compatibility_version() each allow HZ, gsc_fw_wait() up to
500 ms, plus huc_auth_via_gsccs() retries).

If a GT reset arrives during a reload exceeding 1000 ms, gt_reset_worker()
can reset the GT mid-upload.  The aborted gsc_upload() then causes
gsc_upload_and_init() to clear gsc->proxy.init_failed, permanently
disabling post-S3 GSC reload and MC6 recovery on future S3 cycles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218035631.6263=
-1-ward@jhvc.com?part=3D1
