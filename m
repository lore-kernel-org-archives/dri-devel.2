Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772E5606A32C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLwW7HX0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA09710E6A8;
	Fri, 18 Dec 2026 04:08:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3DD710E2C6;
 Fri, 18 Dec 2026 04:08:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8F87A4081F;
 Fri, 18 Dec 2026 04:08:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551E41F000D9;
 Fri, 18 Dec 2026 04:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797566890;
 bh=8vWTpP1+kjFAk/a5StKxqaE91WDiuWL6v9DSOc/Iaus=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MLwW7HX00HZS0wAdEhUPnR4OJ/cjuc/YVD7AHj8nhdEJPP1ZLnIyufYxXF+UnKm4h
 s7e+wrTeMBmrbwfsSUcCSRq0pzWy/cHUTaZ9YTa+Tpfj71lbYpILD98vvnZWZulczL
 lTA5lCQ8VW/2TD3J/TGQ6DNdIxCz8p9X3PuI5GbQ9WZJsXQsrbhE3s0yM7bl46Ye20
 L1a5nT61spC97nBOqNuTAMt93YNOSwOJi77SEMnX1x7v3NQJK912zj7JgsL46syQkM
 yFTbpjtAJ/YGzYJULKULK9N5PLUPe62AvlnA8GwkLAe6MQiPH9ZV1Ct2aQ3398gTRy
 897U1brX1QCVw==
Message-ID: <sashiko-outbox-276680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/i915/gsc: reload GSC FW after S3 when proxy init
 failed
To: "Ward Vandewege" <ward@jhvc.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218035554.6224-1-ward@jhvc.com>
References: <20261218035554.6224-1-ward@jhvc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:08:09 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/gsc: unblocked proxy IRQs desync gsc->fw and
  proxy.init_failed
--

commit da1046d6b1f5a462274758e41a72a5a94e0a0f12
Author: Ward Vandewege <ward@jhvc.com>

drm/i915/gsc: reload GSC FW after S3 when proxy init failed

This commit tracks GSC proxy initialization failure separately in
gsc->proxy.init_failed so that intel_gsc_uc_load_start() can reload GSC
firmware after S3 resets the hardware, while keeping gsc->fw in
INTEL_UC_FIRMWARE_LOAD_FAIL and skipping proxy initialization.

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c b/drivers/gpu/drm/=
i915/gt/uc/intel_gsc_uc.c
> index 3d3191deb0ab9..716d1a0c38ac6 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c

[ ... ]

> @@ -26,15 +27,23 @@ static void gsc_work(struct work_struct *work)
>  	spin_lock_irq(gt->irq_lock);
>  	actions =3D gsc->gsc_work_actions;
>  	gsc->gsc_work_actions =3D 0;
> +	proxy_failed =3D gsc->proxy.init_failed;
>  	spin_unlock_irq(gt->irq_lock);
> =20
>  	if (actions & GSC_ACTION_FW_LOAD) {
>  		ret =3D intel_gsc_uc_fw_upload(gsc);
> -		if (!ret)
> -			/* setup proxy on a new load */
> -			actions |=3D GSC_ACTION_SW_PROXY;
> -		else if (ret !=3D -EEXIST)
> +		if (!ret) {
> +			/* setup proxy on a new load unless proxy init previously failed */
> +			if (!proxy_failed)
> +				actions |=3D GSC_ACTION_SW_PROXY;
> +		} else if (ret !=3D -EEXIST) {
> +			if (proxy_failed) {
> +				spin_lock_irq(gt->irq_lock);
> +				gsc->proxy.init_failed =3D false;
> +				spin_unlock_irq(gt->irq_lock);
> +			}
>  			goto out_put;
> +		}

[ ... ]

> @@ -86,6 +102,9 @@ static void gsc_work(struct work_struct *work)
>  				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_RUNNING);
>  			} else {
>  				gt_err(gt, "GSC status reports proxy init not complete\n");
> +				spin_lock_irq(gt->irq_lock);
> +				gsc->proxy.init_failed =3D true;
> +				spin_unlock_irq(gt->irq_lock);
>  				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
>  			}
>  		}

[Severity: Medium]
Can unblocked HECI2 proxy interrupts desynchronize gsc->fw and
gsc->proxy.init_failed?

gsc_work() only checks proxy_failed before OR-ing GSC_ACTION_SW_PROXY inside
the GSC_ACTION_FW_LOAD block, not before running the GSC_ACTION_SW_PROXY
handler itself.  HECI_H_CSR_IE is never disabled after proxy init fails (and
i915_gsc_proxy_component_bind() unconditionally re-enables it on late bind =
or
rebind), and intel_gsc_proxy_irq_handler() still queues GSC_ACTION_SW_PROXY
without checking gsc->proxy.init_failed.

If a proxy IRQ arrives on resume and coalesces with GSC_ACTION_FW_LOAD befo=
re
gsc_work() runs, proxy handling still executes and can transition gsc->fw to
INTEL_UC_FIRMWARE_RUNNING while leaving gsc->proxy.init_failed set:

<hardirq>                         resume / kworker
                                  intel_gsc_uc_load_start()
                                    gsc_work_actions |=3D GSC_ACTION_FW_LOAD
intel_gsc_proxy_irq_handler()
  gsc_work_actions |=3D GSC_ACTION_SW_PROXY
                                  gsc_work()
                                    actions =3D FW_LOAD | SW_PROXY
                                    proxy_failed =3D true
                                    intel_gsc_uc_fw_upload()
                                    intel_gsc_proxy_request_handler()
                                    intel_uc_fw_change_status(RUNNING)
                                      <-- proxy.init_failed still true

On the next S3 resume, intel_gsc_uc_fw_upload() calls intel_uc_fw_sanitize()
to demote RUNNING to INTEL_UC_FIRMWARE_LOADABLE and then skips transitioning
to TRANSFERRED because proxy_failed is still true.  That strands gsc->fw in
LOADABLE so intel_gsc_uc_fw_proxy_get_status() returns -EAGAIN indefinitely
instead of -ENOLINK (and intel_pxp_get_readiness_status() stays at 2 instead
of -ENODEV).  If that reload fails instead, intel_gsc_uc_fw_upload() skips
intel_uc_fw_mark_load_failed() while gsc_work() clears init_failed, leaving
gsc->fw in LOADABLE to retry failed uploads on later resumes.

Disabling HECI_H_CSR_IE on proxy init failure (and skipping it in
i915_gsc_proxy_component_bind() when init_failed is set), ignoring proxy IR=
Qs
in intel_gsc_proxy_irq_handler() when init_failed is true, and gating the
GSC_ACTION_SW_PROXY block in gsc_work() on !proxy_failed would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218035554.6224=
-1-ward@jhvc.com?part=3D1
