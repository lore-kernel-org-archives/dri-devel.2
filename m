Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDCE606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTJy+oTx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C9EE10E32F;
	Wed, 30 Dec 2026 08:50:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C11810E32F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 08:50:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B628A40DB0;
 Wed, 30 Dec 2026 08:50:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DAEE1F000D9;
 Wed, 30 Dec 2026 08:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798620647;
 bh=sU0gv7f5dnIWgMMdtNFLyBdb7Sx4HW2hjpNv+2ixYRg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aTJy+oTxsA5UGBbk/WXxKEZ4JKTaOxAAWNibLFhjwaNEBrLht3gBINOJU2jJWKlGx
 TF8NfgM6ZSenisU36SI43SKDEEotiQcT4pFULVgJkrvW2EMj9AWoZna+jWF2Awo2Yg
 xjCk4gW3ofZDGtfR48CCBAPkKMpsPamBJDXY1gfBxTLAbMReFc+5HFWPNh/yZ0gJlO
 9z7twZPjaaLO77grCtLm4c+ukrmTuauXXhUYTz9vm7kcYlecJE1eFR6MSv/pkuMrur
 lIORNrGhiuZ1d/hBViWGk8iHAuEJm1jxrnu1eeRh2Gzk1FoW+DU44wrxoixQurEKgn
 cdNiiKKSgDLiw==
Message-ID: <sashiko-outbox-292518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/atomic-helper: hold modeset locks while
 resetting modes during resume
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <179861974124.18696.212078020173166813@163.com>
References: <179861973715.18696.8491065538009957949@163.com>
 <179861974124.18696.212078020173166813@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:50:47 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/atomic-helper: missing Fixes trailer for resume locking bug
  fix
- [Low] drm/atomic-helper: outdated locking order in
  drm_atomic_helper_resume() doc
--

commit 0fedf1f2b3f7d668b8a4ec3dadfde7524e5807b8
Author: River Zhou <riverzhou2000@163.com>

> drm/atomic-helper: hold modeset locks while resetting modes during resume
>
> drm_mode_config_reset() destroys and reallocates the CRTC/plane state.
>
> drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
> a concurrent atomic commit can observe or use state that resume is
> replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
> serialize it with atomic commits.
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This fixes a concurrency bug in drm_atomic_helper_resume().  Should this
include:

  Fixes: 1494276000db ("drm/atomic-helper: Implement subsystem-level suspen=
d/resume")

> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_at=
omic_helper.c
> index ccfe3840d5052..622b9bf6212af 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c
> @@ -3920,10 +3920,9 @@ int drm_atomic_helper_resume(struct drm_device *de=
v,
>  	struct drm_modeset_acquire_ctx ctx;
>  	int err;
> =20
> -	drm_mode_config_reset(dev);
> -
>  	DRM_MODESET_LOCK_ALL_BEGIN(dev, ctx, 0, err);
> =20
> +	drm_mode_config_reset(dev);
>  	err =3D drm_atomic_helper_commit_duplicated_state(state, &ctx);
> =20
>  	DRM_MODESET_LOCK_ALL_END(dev, ctx, err);

[Severity: Low]
Should the kernel-doc comment above drm_atomic_helper_resume() be updated to
match the new locking order?  It still states that the helper calls
drm_mode_config_reset() and then grabs all modeset locks, whereas driver
reset callbacks now run with all modeset locks held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861973715.18696.=
8491065538009957949@163.com?part=3D2
