Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680C8606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRCa9o+/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA64710E598;
	Sun, 27 Dec 2026 16:47:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C29F10E598;
 Sun, 27 Dec 2026 16:47:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A4F29605C6;
 Sun, 27 Dec 2026 16:47:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4991F000D9;
 Sun, 27 Dec 2026 16:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798390048;
 bh=86gzFZfRU/3hDJgV1A5YTZ+cAgz3xlOO4Gr/iMaNNh0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bRCa9o+/mr9g+p8Y+fVNhNPg+4bY9Hbh6e2EDXj55eBrq3NPj5g7bpwjc3riWbKrz
 UKTIitgKoB7+n+8sYQGrA5clhKtFKWU6zi2XasHAp+dEG3OwafUIy+4i4SlXvVguOY
 Fi3/3AlRN5rI9uqf+yQGkqQSHS7+v4e1dn8cYfE4DW1+nqcNfF9AtlpssQYTBvukM0
 G7mijOKIZCvmPhNiCZ6kLttd4Ja79ntqpqAeZxA5HOnRffOxoZkmhA5ZLwo+b2imv2
 kydtQ4eFR0hlQxUi4+eZB2UWdVkqJKKxtDE9eZQXolyxZKJez10RIYEhQU2N3bg/G8
 uF3dUkxPbmL2w==
Message-ID: <sashiko-outbox-289674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/xe/gsc: reload GSC FW after S3 when proxy init
 failed
To: "Ward Vandewege" <ward@jhvc.com>, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261227163217.7624-1-ward@jhvc.com>
References: <20261227163217.7624-1-ward@jhvc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 16:47:27 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe/gsc: xe_gsc_stop_prepare() flushes !WQ_MEM_RECLAIM
  gsc->wq on reset
- [Low] drm/xe/gsc: unsynchronized proxy.init_failed clear races
  xe_gsc_is_in_error()
--

commit a3893e305395d8889876e930e4e901802d51a5ea
Author: Ward Vandewege <ward@jhvc.com>

drm/xe/gsc: reload GSC FW after S3 when proxy init failed

This commit tracks GSC proxy initialization failure separately so that GSC
firmware can be reloaded without re-attempting proxy init after S3 resume,
updates PXP readiness checks to reflect proxy failure during reload, and
replaces the MMIO poll in xe_gsc_stop_prepare() with a GSC worker flush.

> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd8..00cbda60e0ae3 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c

[ ... ]

> @@ -285,8 +293,17 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>  	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691))
>  		xe_force_wake_put(gt_to_fw(tile->primary_gt), fw_ref);
> =20
> -	if (ret)
> +	if (ret) {
> +		if (ret =3D=3D -EEXIST)
> +			return gsc->proxy.init_failed ? -ENODEV : -EEXIST;
> +
> +		/*
> +		 * Clear proxy.init_failed on an upload failure so the error is not
> +		 * misclassified as proxy-only and retried on subsequent resumes.
> +		 */
> +		gsc->proxy.init_failed =3D false;
>  		return ret;
> +	}

[Severity: Low]
Can clearing gsc->proxy.init_failed here race with xe_gsc_is_in_error()?

After S3 resume, xe_gsc_load_start() sanitizes gsc->fw to
XE_UC_FIRMWARE_LOADABLE while relying on gsc->proxy.init_failed to keep
xe_gsc_is_in_error() true. If gsc_upload() fails with a non-EEXIST error,
gsc->proxy.init_failed is cleared before gsc_work() restores
XE_UC_FIRMWARE_LOAD_FAIL:

CPU0 (gsc_work)                       CPU1 (ioctl)
gsc_upload_and_init()
  gsc->proxy.init_failed =3D false
                                      xe_pxp_get_readiness_status()
                                        xe_gsc_is_in_error()
                                          fw.status =3D=3D LOADABLE
                                          proxy.init_failed =3D=3D false
                                          <-- returns false
xe_uc_fw_change_status(LOAD_FAIL)

In that window, xe_pxp_get_readiness_status() returns 0 instead of -EIO,
so userspace PXP queries see initialization in progress instead of a
permanent error. Even if XE_UC_FIRMWARE_LOAD_FAIL were set first,
xe_gsc_is_in_error() reads gsc->fw.status before gsc->proxy.init_failed
with plain unlocked loads and no barriers, which is also a data race.

Setting XE_UC_FIRMWARE_LOAD_FAIL before clearing gsc->proxy.init_failed
and synchronizing both fields (or using paired WRITE_ONCE/READ_ONCE with
memory barriers and checking proxy.init_failed first) would close this
window.

[ ... ]

>  void xe_gsc_stop_prepare(struct xe_gsc *gsc)
>  {
> -	struct xe_gt *gt =3D gsc_to_gt(gsc);
> -	int ret;
> -
> -	if (!xe_uc_fw_is_loadable(&gsc->fw) || xe_uc_fw_is_in_error_state(&gsc-=
>fw))
> +	if (!xe_uc_fw_is_loadable(&gsc->fw))
>  		return;
> =20
> -	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);
> -
>  	/*
>  	 * If the GSC FW load or the proxy init are interrupted, the only way
>  	 * to recover it is to do an FLR and reload the GSC from scratch.
> -	 * Therefore, let's wait for the init to complete before stopping
> -	 * operations. The proxy init is the last step, so we can just wait on
> -	 * that
> +	 * Flush the GSC worker so any in-flight load, proxy init, or post-S3
> +	 * reload without proxy completes before stopping operations.
>  	 */
> -	ret =3D xe_gsc_wait_for_proxy_init_done(gsc);
> -	if (ret)
> -		xe_gt_err(gt, "failed to wait for GSC init completion before uc stop\n=
");
> +	xe_gsc_wait_for_worker_completion(gsc);
>  }

[Severity: High]
Does flushing gsc->work here reintroduce a WQ_MEM_RECLAIM violation on the
GT reset path?

gt_reset_worker() runs on gt->ordered_wq, which is allocated with
WQ_MEM_RECLAIM, and calls xe_uc_stop_prepare() -> xe_gsc_stop_prepare().
gsc->wq is allocated without WQ_MEM_RECLAIM because gsc_work() performs
GFP_KERNEL allocations such as kmalloc() in memcpy_fw(). This reverts
12370bfcc4f0 ("drm/xe/gsc: do not flush the GSC worker from the reset
path").

Whenever a media GT reset overlaps with queued or running GSC work,
flush_work(&gsc->work) triggers check_flush_dependency() WARN_ONCE and
risks a memory-reclaim deadlock because gt->ordered_wq also runs scheduler
TDRs and TLB invalidation timeouts needed to signal GPU fences.

Flushing gsc->work here also stalls GT reset while holding
XE_FORCEWAKE_ALL for up to 20 seconds (GSC_PROXY_INIT_TIMEOUT_MS) in
xe_gsc_proxy_request_handler() on unbound-MEI systems. In addition, if a
concurrent reset causes gsc_upload() to time out during a post-S3 reload,
gsc_upload_and_init() clears gsc->proxy.init_failed, permanently disabling
future post-S3 reloads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227163217.7624=
-1-ward@jhvc.com?part=3D1
