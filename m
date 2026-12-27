Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99959606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR/wFAV3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0597A10E851;
	Sun, 27 Dec 2026 16:47:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD79710E9F4;
 Sun, 27 Dec 2026 16:47:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 50CD7605E9;
 Sun, 27 Dec 2026 16:47:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9BD31F000D9;
 Sun, 27 Dec 2026 16:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798390069;
 bh=iBm4libWBAAe4sRchy/bLfJ9n/sV7t69dPQmsCkFfGU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DR/wFAV3xxQOXd7ukhqryHG5EOMmANww0tA/CkrF9DgEjqHt5M8ZRQSB0Rk6BYQBf
 99YTpbcs2RbeO09Qlpjf7ti4DlMGuHqakGzl7/oGQWlSI+Div9a3KiJpkH4Z+mw/np
 8iWw87PsOgrGtHLycz4Kx4dCS7YvrQ4nfF0YJy9oqRQfSlu1wC1QPzMoZgN4lxWZMB
 0McYXh0RyUjjBaqntggO+0/GMdUkjsh/wTgGly5dkDdW2ToIotmZ3IHdcMvyabMI9U
 62G6gLTuV2k430j1p1ZHj3C/BvCCwp55YD1pBgP7AIrL+ZxQGPZDX/QT1KPhvfEBfO
 UQBEVzAlPJQew==
Message-ID: <sashiko-outbox-289675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/i915/gsc: reload GSC FW after S3 when proxy init
 failed
To: "Ward Vandewege" <ward@jhvc.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261227163151.7581-1-ward@jhvc.com>
References: <20261227163151.7581-1-ward@jhvc.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 16:47:48 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/gsc: early -EIO in upload clears failure state in
  gsc_work()
- [Medium] drm/i915/gsc: lockless read-order race in
  intel_gsc_uc_fw_proxy_get_status()
--

commit dc42a925c99d0eb9d19eab2751a82fb7ddd6ac64
Author: Ward Vandewege <ward@jhvc.com>

drm/i915/gsc: reload GSC FW after S3 when proxy init failed

This commit tracks GSC proxy initialization failure separately in
gsc->proxy.init_failed so that S3 resume can reload GSC firmware without
re-attempting proxy init when hardware returns to reset. It also updates
intel_gsc_uc_fw_proxy_get_status() and pxp_required_fw_failed() to keep PXP
status consistent during the reload window.

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c b/drivers/gpu/drm/=
i915/gt/uc/intel_gsc_fw.c
> index d550eb6edfb8e..b0d7d426425cd 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> @@ -51,7 +51,8 @@ int intel_gsc_uc_fw_proxy_get_status(struct intel_gsc_u=
c *gsc)
>  		return -ENODEV;
>  	if (!intel_uc_fw_is_loadable(&gsc->fw))
>  		return -ENODEV;
> -	if (__intel_uc_fw_status(&gsc->fw) =3D=3D INTEL_UC_FIRMWARE_LOAD_FAIL)
> +	if (__intel_uc_fw_status(&gsc->fw) =3D=3D INTEL_UC_FIRMWARE_LOAD_FAIL ||
> +	    gsc->proxy.init_failed)
>  		return -ENOLINK;
>  	if (!intel_gsc_uc_fw_proxy_init_done(gsc, true))
>  		return -EAGAIN;

[Severity: Medium]
Can intel_gsc_uc_fw_proxy_get_status() transiently return -EAGAIN during a
post-S3 upload failure because it reads gsc->fw and gsc->proxy.init_failed
in the same order that gsc_work() updates them?

CPU0                               CPU1
intel_gsc_uc_load_start()
  gsc->fw.__status =3D LOADABLE
  queue_work(&gsc->work)
                                   intel_gsc_uc_fw_proxy_get_status()
                                     reads gsc->fw.__status (LOADABLE)
gsc_work()
  intel_gsc_uc_fw_upload() fails
    gsc->fw.__status =3D LOAD_FAIL
  gsc->proxy.init_failed =3D false
                                     reads proxy.init_failed (false)
                                     returns -EAGAIN  <-- not -ENOLINK

When this race hits, pxp_required_fw_failed() treats the GSC as still
initializing, so I915_PARAM_PXP_STATUS reports pending instead of -ENODEV
and intel_pxp_start() stalls for 250ms before returning -EIO.

Even if the reader order were reversed, plain unsynchronized accesses to
gsc->fw.__status and gsc->proxy.init_failed remain a data race and allow
compiler or CPU reordering. Synchronizing both fields with a lock or paired
READ_ONCE()/WRITE_ONCE() and memory barriers would prevent this.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c b/drivers/gpu/drm/=
i915/gt/uc/intel_gsc_uc.c
> index 3d3191deb0ab9..f196e1505a870 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> @@ -30,11 +30,18 @@ static void gsc_work(struct work_struct *work)
> =20
>  	if (actions & GSC_ACTION_FW_LOAD) {
>  		ret =3D intel_gsc_uc_fw_upload(gsc);
> -		if (!ret)
> -			/* setup proxy on a new load */
> -			actions |=3D GSC_ACTION_SW_PROXY;
> -		else if (ret !=3D -EEXIST)
> +		if (!ret) {
> +			/* setup proxy on a new load unless proxy init previously failed */
> +			if (!gsc->proxy.init_failed)
> +				actions |=3D GSC_ACTION_SW_PROXY;
> +		} else if (ret !=3D -EEXIST) {
> +			/*
> +			 * Clear proxy.init_failed on an upload failure so the error is not
> +			 * misclassified as proxy-only and retried on subsequent resumes.
> +			 */
> +			gsc->proxy.init_failed =3D false;
>  			goto out_put;
> +		}

[Severity: Medium]
Can clearing gsc->proxy.init_failed here leave both failure markers cleared
when intel_gsc_uc_fw_upload() returns -EIO?

After a proxy failure, intel_gsc_uc_load_start() sets gsc->fw back to
INTEL_UC_FIRMWARE_LOADABLE before queuing gsc_work(). Unlike later failure
paths in intel_gsc_uc_fw_upload(), the reset check returns without calling
intel_uc_fw_mark_load_failed():

drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c:intel_gsc_uc_fw_upload() {
    ...
	if (!gsc_is_in_reset(gt->uncore))
		return -EIO;
    ...
}

If the GSC leaves reset before gsc_work() runs, clearing
gsc->proxy.init_failed leaves gsc->fw at INTEL_UC_FIRMWARE_LOADABLE.
intel_gsc_uc_fw_proxy_get_status() then persistently returns -EAGAIN
instead of -ENOLINK, breaking PXP readiness, and subsequent resumes retry
loading the firmware and proxy. Marking gsc->fw as
INTEL_UC_FIRMWARE_LOAD_FAIL on that -EIO path (or before clearing
gsc->proxy.init_failed here) would keep the failure state intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227163151.7581=
-1-ward@jhvc.com?part=3D1
