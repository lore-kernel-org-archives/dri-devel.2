Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C281606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4cJmKZN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08726112AC4;
	Wed, 16 Dec 2026 16:40:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA238112AC4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:40:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7DB0341ACC;
 Wed, 16 Dec 2026 16:40:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3130C1F00936;
 Wed, 16 Dec 2026 16:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797439212;
 bh=x1f1Cah5NRHoY2ZNTn15n60LwhNOgZYWGgW32iOUZoU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l4cJmKZNXvPClleWHOA+DSkxFqhw0z5DUDkL54dJq6RrXbrCr0wBBdEkpUOLUZf3d
 v0ZiwxvUauHMnxzj2ewx+50thEXeCUJbtnAtxclqIGYZSQbYro77bKFQbG1neRlcTs
 bAqjASNK0A8UGwL1lX+mqkJLuktkkupiO6bFmxQVNo/fiNT1Nma3sgmjJ64cVu3jJf
 Vuqns1NSjqLiPSA93nYVMYkmrvu7NqTuscPCq2YwC104ITwy8zrfLd+Z3C2UOUNon5
 EEDB1ePFTos74ZsvbG6xyTND0wGiGK/pcqzg2JaUxWz1EJPTaHWxkgwIvuQgs2PXX+
 96OqV9M2qU8Sg==
Message-ID: <sashiko-outbox-273495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] drm/hisilicon/hibmc: Use framebuffer damage iterator
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160334.63561-8-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
 <20261216160334.63561-8-tzimmermann@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:40:11 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] drm/hibmc: out-of-bounds VRAM write in
  hibmc_plane_atomic_update()
- [Medium] drm/hibmc: stale VRAM when enabling plane with damage clips
- [Medium] drm/hibmc: VRAM upload runs for invisible planes and disabled
  CRTCs
- [Medium] drm/hibmc: unclipped VRAM copy regression and false panning
  rationale
--

commit 3db1b7987e52b37050c5cca1b28e845a2fed011c
Author: Thomas Zimmermann <tzimmermann@suse.de>

drm/hisilicon/hibmc: Use framebuffer damage iterator

This commit switches hibmc_plane_atomic_update() from the plane damage
iterator to the framebuffer damage iterator so that all framebuffer
damage areas are copied to video memory without clipping to plane state.

> diff --git a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c b/drivers/gpu=
/drm/hisilicon/hibmc/hibmc_drm_de.c
> index 7849abd0488e6..bf1a934eb2015 100644
> --- a/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
> +++ b/drivers/gpu/drm/hisilicon/hibmc/hibmc_drm_de.c
> @@ -107,7 +107,6 @@ static void hibmc_plane_atomic_update(struct drm_plan=
e *plane,
>  	struct drm_plane_state *new_state =3D drm_atomic_get_new_plane_state(st=
ate, plane);
>  	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(new_state);
>  	struct drm_framebuffer *fb =3D new_state->fb;
> -	struct drm_plane_state *old_state =3D drm_atomic_get_old_plane_state(st=
ate, plane);
>  	u32 gpu_addr =3D 0;
>  	u32 reg;
>  	u32 line_l;
> @@ -117,10 +116,10 @@ static void hibmc_plane_atomic_update(struct drm_pl=
ane *plane,
> =20
>  	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE) =3D=3D 0) {
>  		struct drm_rect damage;
> -		struct drm_atomic_helper_damage_iter iter;
> +		struct drm_atomic_helper_fb_damage_iter iter;
> =20
> -		drm_atomic_helper_damage_iter_init(&iter, old_state, new_state);
> -		drm_atomic_for_each_plane_damage(&iter, &damage) {
> +		drm_atomic_helper_fb_damage_iter_init(&iter, new_state);
> +		drm_atomic_for_each_fb_damage(&iter, &damage) {
>  			struct iosys_map dst[DRM_FORMAT_MAX_PLANES] =3D {
>  				IOSYS_MAP_INIT_VADDR_IOMEM(priv->vram + gpu_addr),
>  			};

[Severity: Critical]
Can this write past the end of priv->vram when the framebuffer is larger
than priv->vram_size?

priv->vram_size is only checked in hibmc_mode_config_mode_valid(), never
during framebuffer creation or in hibmc_plane_atomic_check().  Without
clipping to new_state->src or checking new_state->visible, a local DRM
master can commit an oversized framebuffer on a smaller or disabled CRTC.

drm_fb_memcpy() then writes user-controlled pixel data past the
devm_ioremap_wc() mapping, causing a kernel page fault or corrupting
adjacent vmalloc memory if FB_DAMAGE_CLIPS skips the guard page.

[Severity: Medium]
Does dropping old_state leave stale VRAM on screen when a disabled
primary plane is re-enabled with FB_DAMAGE_CLIPS?

hibmc_crtc_helper_funcs has no atomic_check requiring a primary plane,
so userspace can disable and re-enable the plane on an already-active
CRTC without triggering a modeset.  drm_atomic_helper_check_plane_damage()
only clears fb_damage_clips on a modeset.

Previously, drm_atomic_helper_damage_iter_init() compared old_state->src
and forced a full upload when enabling a disabled plane.  Now only the
partial damage clips are copied, leaving stale pixels outside the clips
in priv->vram.

[Severity: Medium]
Will this now upload VRAM for invisible planes and disabled CRTCs?

hibmc_plane_atomic_check() passes can_update_disabled =3D true and returns
0 when !new_plane_state->visible, while the default commit_tail omits
DRM_PLANE_COMMIT_ACTIVE_ONLY.  Previously,
drm_atomic_helper_damage_iter_init() exited early when !new_state->visible.

drm_atomic_helper_fb_damage_iter_init() ignores plane_state->visible and
hibmc_plane_atomic_update() only guards on if (!fb).  An off-screen
primary plane on an active CRTC now overwrites live scanout at gpu_addr
0, and updates on a disabled CRTC do unnecessary PCIe MMIO copies.

[Severity: Medium]
Is copying the full unclipped framebuffer justified when hibmc does not
implement hardware panning?

hibmc_plane_atomic_update() hardcodes gpu_addr =3D 0 and writes 0 to
HIBMC_CRT_FB_ADDRESS without reading new_state->src, so off-screen
framebuffer regions can never be scanned out.

For a framebuffer larger than the active CRTC mode (such as 1920x1200 on
an 800x600 or 1024x768 mode), removing plane_src clipping copies 3x to
4.8x more data over PCIe BAR0 MMIO on every unclipped frame with no
panning benefit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160334.6356=
1-1-tzimmermann@suse.de?part=3D7
