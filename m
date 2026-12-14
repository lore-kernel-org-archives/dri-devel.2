Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DCC606A696
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNZ8HWrf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62EF310F470;
	Mon, 14 Dec 2026 11:25:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C96210F470
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:25:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E814340B48;
 Mon, 14 Dec 2026 11:25:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86B11F00936;
 Mon, 14 Dec 2026 11:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797247540;
 bh=uOmbcHsA/m14sHhIAxisXCh6A0AiY/ucx1XBkaaJkbI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cNZ8HWrf9W288pjxKCe6PvgD/Nkul/StDLv95CzZGTy0hHzpD39gNyKwXKl05dggu
 QLuo6hO7YVAzeHwjJ3gf9mmpmjko7xH8ijLNIjR/OwzyFv8rDG8/qEmdTL0jU3FiOw
 lxIodtpWxjB2j5bEGQISvSFxp8N6+6UH5tY1B8DOg4K0cyMYPLvVwUPldueRQDgO6r
 VcKjkXfSrVWc4gIlL31NTmVhP/TaWbS6gHDevcCak/Mu39KrLGd9rVeylr6SG+E2QR
 XNCh+K831yAAOx4jS0uRyLiT/wjpMozTmYWG19l1Zs5A0ZTpjowqE6Pl+CzPL2ay/l
 hgqlGZhSzcrfg==
Message-ID: <sashiko-outbox-268430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/adreno: skip duplicate debugfs_init on unified
 debugfs root
To: "Devon Openheim" <devopenm@proton.me>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-b4-adreno-debugfs-dup-v1-1-0884deeac6b1@proton.me>
References: <20261214-b4-adreno-debugfs-dup-v1-1-0884deeac6b1@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:25:40 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm/adreno: adreno_load_gpu() accesses private drm_minor
  fields
- [Low] drm/msm/adreno: missing Fixes trailer for unified debugfs root
  regression
--

commit 309434b26e399a0d21d67912d8dfd4c3618b0750
Author: Devon Openheim <devopenm@proton.me>

> drm/msm/adreno: skip duplicate debugfs_init on unified debugfs root
>
> Since DRM unified minor->debugfs_root to point to dev->debugfs_root,
> dev->primary->debugfs_root and dev->render->debugfs_root reference the
> same dentry.
>
> Calling gpu->funcs->debugfs_init() unconditionally for both
> dev->primary and dev->render causes duplicate debugfs file creation
> warnings (e.g. pfp, me, meq, roq, reset) during probe on Adreno GPUs.
>
> Skip the dev->render debugfs_init() call when dev->render is NULL or
> shares the same debugfs_root as dev->primary.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes the duplicate debugfs file creation warnings introduced when
commit 0b30d57acafc ("drm/debugfs: rework debugfs directory creation v5")
unified minor->debugfs_root.  Should this include:

  Fixes: 0b30d57acafc ("drm/debugfs: rework debugfs directory creation v5")

> diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm=
/msm/adreno/adreno_device.c
> index 7108d4aa59b5b..d3677aad674b8 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_device.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
> @@ -6,6 +6,8 @@
>   * Copyright (c) 2014,2017 The Linux Foundation. All rights reserved.
>   */
> =20
> +#include <drm/drm_file.h>
> +
>  #include "adreno_gpu.h"
> =20
>  bool hang_debug =3D false;
> @@ -124,8 +126,11 @@ struct msm_gpu *adreno_load_gpu(struct drm_device *d=
ev)
> =20
>  #ifdef CONFIG_DEBUG_FS
>  	if (gpu->funcs->debugfs_init) {
> -		gpu->funcs->debugfs_init(gpu, dev->primary);
> -		gpu->funcs->debugfs_init(gpu, dev->render);
> +		if (dev->primary)
> +			gpu->funcs->debugfs_init(gpu, dev->primary);
> +		if (dev->render && (!dev->primary ||
> +				    dev->render->debugfs_root !=3D dev->primary->debugfs_root))
> +			gpu->funcs->debugfs_init(gpu, dev->render);
>  	}
>  #endif

[Severity: Low]
Should adreno_load_gpu() inspect private drm_minor fields here?

include/drm/drm_device.h documents dev->primary and dev->render as not
meant for direct driver use, and struct drm_minor::debugfs_root is a
private compatibility alias for dev->debugfs_root.

Because none of the msm DRM drivers set DRIVER_COMPUTE_ACCEL, dev->primary
is always allocated and drm_debugfs_register() sets minor->debugfs_root
identically on both minors, making the dev->render fallback check dead code.

a5xx_debugfs_init() is the only gpu->funcs->debugfs_init implementation
and only uses minor for minor->dev and minor->debugfs_root.  Registering
these files once via drm_debugfs_add_files() and dev->debugfs_root would
avoid touching drm_minor altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-adreno-=
debugfs-dup-v1-1-0884deeac6b1@proton.me?part=3D1
