Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9899D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9LkZJv7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0263810E2D8;
	Thu, 17 Dec 2026 03:54:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC29110E2D8;
 Thu, 17 Dec 2026 03:54:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1D8F2600CF;
 Thu, 17 Dec 2026 03:54:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB771F01564;
 Thu, 17 Dec 2026 03:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797479643;
 bh=p594GXrDryvTOXNeZpu4+TJLo00YFgAiMJZ1WeILwUg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R9LkZJv7JDVhFH20bEDENkBCyQtgssSdl6a8f2SNTE1GPIY2TtWdwkYmDqXvhhkMT
 tvN3kfmBptMzimalm3BefZTUWvHMNdnAKSpFIk6UlO9ha4zPJk7TgmXmc2wp+JmdWY
 itMEyCn4hzaUrgG9VNeIFr3aLvlW3PphIv7kX2pvSlk73UhF6fb/LBs8DD6oUV+E4T
 vXcY5UeqyOhsQMpyjx79OXjLCJsypRuVmNgWMZMDzca6diM8mHLOzEDR0ZNBQjppVr
 D2Y6CTII+psvX87jL08A8l2DhK7lmaSrpZ5tSUVc1Sn6XgzkWGM3OpJ8YhK7ufuVm0
 DQHKt5fkBe3Sw==
Message-ID: <sashiko-outbox-274429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/gsc: reload GSC FW after S3 when proxy init
 failed
To: "Ward Vandewege" <ward@jhvc.com>, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217033918.7234-1-ward@jhvc.com>
References: <20261217033918.7234-1-ward@jhvc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 03:54:03 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe/gsc: stale proxy.init_failed after gsc_upload()
  failure
- [Medium] drm/xe/gsc: 1s proxy poll in xe_gsc_stop_prepare() during
  post-S3 reload
- [Medium] drm/xe/gsc: lockless race between gsc_work() and
  xe_gsc_load_start()
- [Medium] drm/xe/gsc: post-S3 reload clears fw error during PXP
  readiness query
--

commit fee5c2fe1f9e70af15e4fc8c3c44aeed95706aae
Author: Ward Vandewege <ward@jhvc.com>

drm/xe/gsc: reload GSC FW after S3 when proxy init failed

This commit tracks GSC proxy initialization failure separately in
gsc->proxy.init_failed so xe_gsc_load_start() can reload GSC firmware after
ACPI S3 resets the hardware, while skipping proxy initialization on
subsequent reloads.

> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd8..a59a672aba794 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c

[ ... ]

> @@ -299,9 +307,17 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>  	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
>  		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
> =20
> +	if (gsc->proxy.init_failed) {
> +		xe_gt_info(gt,
> +			   "GSC FW reloaded without proxy (previous proxy init failed)\n");
> +		return -ENODEV;
> +	}
> +
>  	ret =3D xe_gsc_proxy_start(gsc);
> -	if (ret)
> +	if (ret) {
> +		gsc->proxy.init_failed =3D true;
>  		return ret;
> +	}
> =20
>  	xe_gt_dbg(gt, "GSC proxy init completed\n");

[Severity: Medium]
Can gsc->proxy.init_failed stay stale if a post-S3 gsc_upload() fails?

Once proxy init fails on boot, gsc->proxy.init_failed remains true.  If a
subsequent post-S3 reload fails earlier in gsc_upload_and_init() when
gsc_upload() returns an error (such as a timeout in gsc_fw_wait()),
gsc_work() sets gsc->fw back to XE_UC_FIRMWARE_LOAD_FAIL without clearing
gsc->proxy.init_failed.

When that failed upload leaves GSC in reset, every later xe_gsc_load_start()
on GT reset or S3 resume treats it as a proxy-only failure and retries
gsc_upload() repeatedly, incurring repeated timeout cycles and breaking the
rule from 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple
times").  Clearing gsc->proxy.init_failed when gsc_upload() fails with
ret !=3D -EEXIST would keep retries limited to proxy-only failures.

[ ... ]

> @@ -518,15 +534,19 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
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

[Severity: Medium]
Will a GT reset during the post-S3 reload window stall xe_gsc_stop_prepare()
for a full second?

Calling xe_uc_fw_sanitize(&gsc->fw) moves gsc->fw out of error state while
gsc_work() runs asynchronously, even though gsc_upload_and_init() will skip
xe_gsc_proxy_start() because gsc->proxy.init_failed is true.  If
gt_reset_worker() runs xe_uc_stop_prepare() -> xe_gsc_stop_prepare() before
gsc_work() restores XE_UC_FIRMWARE_LOAD_FAIL, xe_gsc_stop_prepare() calls
xe_gsc_wait_for_proxy_init_done(gsc).

Because proxy init is never started, HECI1_FWSTS1_PROXY_STATE_NORMAL is
never reached, so gt_reset_worker() stalls for the 1-second timeout while
holding XE_FORCEWAKE_ALL and logs a spurious error.  Waiting on
gsc_fw_wait(gt) instead when gsc->proxy.init_failed is true would avoid the
timeout.

[Severity: Medium]
Does clearing gsc->fw out of error state here transiently break the
drm_xe_query_pxp_status UAPI contract after S3 resume?

While gsc_work() is queued or running gsc_upload() and xe_huc_auth(),
gsc->fw.status is XE_UC_FIRMWARE_LOADABLE or XE_UC_FIRMWARE_TRANSFERRED.
xe_pxp_get_readiness_status() only checks
xe_uc_fw_status_to_error(pxp->gt->uc.gsc.fw.status) and does not check
gsc->proxy.init_failed, so DRM_XE_DEVICE_QUERY_PXP_STATUS flips from -EIO
back to 0 ("PXP init still in progress") and pxp_start() returns -EBUSY.

The UAPI documents that -EIO means PXP will never be enabled and status 0
only occurs shortly after driver load.  Checking gsc->proxy.init_failed in
xe_pxp_get_readiness_status() would keep -EIO consistent across S3 resume.

> =20
>  	/* GSC FW survives GT reset and D3Hot */
>  	if (gsc_fw_is_loaded(gt)) {

[Severity: Medium]
Could a concurrent GT reset race with gsc_work() here and clobber
XE_UC_FIRMWARE_LOAD_FAIL back to XE_UC_FIRMWARE_TRANSFERRED?

gt_reset_worker() on gt->ordered_wq calls do_gt_restart() ->
xe_uc_load_hw() -> xe_gsc_load_start() without flushing gsc->work on
gsc->wq or holding a shared lock:

CPU0 (gsc->wq)                   CPU1 (gt->ordered_wq)
gsc_work()
  gsc_upload_and_init()
    gsc_upload()
    set status =3D TRANSFERRED
                                 gt_reset_worker()
                                   ...
                                   xe_gsc_load_start()
                                     fw_is_in_error_state() -> false
    if (proxy.init_failed)
      return -ENODEV;
  set status =3D LOAD_FAIL
                                     gsc_fw_is_loaded() -> true
                                     set status =3D TRANSFERRED
                                       <-- clobbers LOAD_FAIL

Once gsc->fw is stuck in XE_UC_FIRMWARE_TRANSFERRED after gsc_work() exits,
xe_pxp_get_readiness_status() returns 0 instead of -EIO indefinitely and
every subsequent GT reset stalls for 1 second in xe_gsc_stop_prepare().

Separately, gsc->proxy.init_failed and gsc->fw.__status are read and
written locklessly without ordering between gsc->wq and gt->ordered_wq,
causing a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217033918.7234=
-1-ward@jhvc.com?part=3D1
