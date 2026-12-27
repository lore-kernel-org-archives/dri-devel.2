Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03564606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o145io/a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 492C510E0AE;
	Sun, 27 Dec 2026 07:00:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FCAA10E12F
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:00:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C6D8F4123D;
 Sun, 27 Dec 2026 07:00:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943F51F000D9;
 Sun, 27 Dec 2026 07:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798354824;
 bh=IA5/VT1cwD+Eyv6a7JBkWk3wtm5BaMyl70MnIrAD/5o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=o145io/aGkVlViPx9vUMtom8XbHLX8YQvn+oFSAy4/Aiib9fGALMTMQg/2wRv+q0G
 ab+1KQHDeOYVt7Vl+T+aZHAC/azfGKioPp+17PRA7MNvljTk98pX6KZvbZ6AUGwbVk
 fmGKt0XH08Gmnr7i20O1ka/J8YZxTIqM7x81HqUXP0gPYq1k8qqnk9uaJUcMAYOSTv
 vKXHKLd4KSt3snzY2DNKDijl0skG+tnlJjraDQNzaHxrd4e8bbWcmZySzZr2qCdPu/
 a6O52FysebTfrKDcrlkfHGaZ/F/8NxCQykxcMbGbSIJnGFw56DZseyFz8s0XgOGo1z
 LciLv47am8oZw==
Message-ID: <sashiko-outbox-289447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is
 used
To: =?utf-8?b?WXVzdWYgTWlyYcOnIMOcesO8bWPDvGxlcg==?=
 <ymiracuzumculer@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
References: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 07:00:24 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/rockchip: omitting .dirty causes drm_fbdev_dma type
  confusion on VOP2
- [Medium] drm/rockchip: drm_WARN_ON() on vmalloc fbdev buffer in probe
  tail
- [Medium] drm/rockchip: non-zero offset /dev/fb0 mmap broken via
  drm_fbdev_dma
- [Low] drm/rockchip: rockchip_drm_needs_dirtyfb() reads private
  self_refresh_data
- [Low] drm/rockchip: rockchip_drm_needs_dirtyfb() leaves non-PSR VOP1
  stalling
--

commit 95a8b2f2e66bc087588c31b206f6654d2c4868b9
Author: Yusuf Mira=C3=A7 =C3=9Cz=C3=BCmc=C3=BCler <ymiracuzumculer@gmail.co=
m>

drm/rockchip: Only expose dirtyfb when self refresh is used

This commit omits the .dirty framebuffer callback when no CRTC on the
device has self_refresh_data set, so that DIRTYFB returns -ENOSYS on
devices without self refresh instead of running a blocking atomic commit.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c b/drivers/gpu/drm=
/rockchip/rockchip_drm_fb.c
> index 45588b79b3d4d..028d6498ceacd 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_fb.c
> @@ -24,6 +24,29 @@ static const struct drm_framebuffer_funcs rockchip_drm=
_fb_funcs =3D {

[ ... ]

> +static bool rockchip_drm_needs_dirtyfb(struct drm_device *dev)
> +{
> +	struct drm_crtc *crtc;
> +
> +	drm_for_each_crtc(crtc, dev)
> +		if (crtc->self_refresh_data)
> +			return true;
> +
> +	return false;
> +}

[Severity: Low]
Should rockchip_drm_needs_dirtyfb() inspect crtc->self_refresh_data
directly?

struct drm_self_refresh_data is private to drm_self_refresh_helper.c and
no other driver reads this pointer.  Relying on public atomic state such
as crtc_state->self_refresh_active, or Rockchip-owned state, avoids
coupling rockchip_drm_fb.c to self-refresh helper internals.

[Severity: Low]
Does rockchip_drm_needs_dirtyfb() actually reflect whether self refresh is
used on VOP1 devices?

vop_create_crtc() calls drm_self_refresh_helper_init() unconditionally on
every VOP1 CRTC regardless of whether an eDP panel with PSR is attached,
so this check always returns true on VOP1 boards and leaves non-PSR VOP1
outputs (such as HDMI on RK3399) hitting blocking DIRTYFB commits.

Keeping .dirty and gating the commit on crtc_state->self_refresh_active
(as msm_framebuffer_dirtyfb() does) would also cover non-PSR VOP1 outputs.

[ ... ]

> @@ -42,7 +65,9 @@ rockchip_fb_create(struct drm_device *dev, struct drm_f=
ile *file,
> =20
>  	ret =3D drm_gem_fb_init_with_funcs(dev, &afbc_fb->base,
>  					 file, info, mode_cmd,
> -					 &rockchip_drm_fb_funcs);
> +					 rockchip_drm_needs_dirtyfb(dev) ?
> +					 &rockchip_drm_fb_funcs :
> +					 &rockchip_drm_fb_funcs_no_dirty);

[Severity: High]
Will omitting .dirty cause GEM object type confusion in
drm_fbdev_dma_driver_fbdev_probe_tail() on VOP2 devices?

rockchip_drm_driver uses DRM_FBDEV_DMA_DRIVER_OPS while allocating struct
rockchip_gem_object instead of struct drm_gem_dma_object.  Because .dirty
was previously always set, drm_fbdev_dma_driver_fbdev_probe() always took
the shadowed path; with .dirty now NULL on VOP2, it enters:

drivers/gpu/drm/drm_fbdev_dma.c:drm_fbdev_dma_driver_fbdev_probe_tail() {
    ...
	struct drm_gem_dma_object *dma_obj =3D to_drm_gem_dma_obj(buffer->gem);
    ...
	if (dma_obj->map_noncoherent)
		info->flags |=3D FBINFO_READS_FAST; /* signal caching */
    ...
}

map_noncoherent aliases byte 0 of rk_obj->dma_attrs.  Without IOMMU,
rockchip_gem_alloc_dma() sets dma_attrs to DMA_ATTR_WRITE_COMBINE (4),
tripping CONFIG_UBSAN_BOOL and falsely setting FBINFO_READS_FAST so fbcon
scrolls with uncached reads from write-combined memory (SCROLL_MOVE).

Keeping .dirty populated with a Rockchip wrapper, or moving Rockchip off
DRM_FBDEV_DMA_DRIVER_OPS, would avoid entering this incompatible probe
tail.

[Severity: Medium]
Can entering drm_fbdev_dma_driver_fbdev_probe_tail() trigger
drm_WARN_ON(dev, is_vmalloc_addr(info->screen_buffer)) on IOMMU-enabled
VOP2 boards?

On IOMMU-enabled systems, rockchip_gem_alloc_iommu() maps rk_obj->kvaddr
with vmap(), making info->screen_buffer a vmalloc address.  When
CONFIG_DRM_FBDEV_LEAK_PHYS_SMEM and drm_leak_fbdev_smem=3D1 leave
FBINFO_HIDE_SMEM_START clear, fbdev probe warns and leaves smem_start 0.

[Severity: Medium]
Is non-zero offset mmap() on /dev/fb0 regressed by switching VOP2 fbdev to
drm_fbdev_dma_fb_mmap()?

Previously fb_deferred_io_mmap() honored the caller's page offset.  With
.dirty set to NULL, /dev/fb0 mmap goes through drm_fbdev_dma_fb_mmap() ->
drm_gem_prime_mmap() -> rockchip_drm_gem_object_mmap().

drm_gem_prime_mmap() adds drm_vma_node_start(&obj->vma_node) to preserve
the requested offset, but rockchip_drm_gem_object_mmap() unconditionally
sets vma->vm_pgoff =3D 0 instead of subtracting the node start.  Any
non-zero or out-of-range /dev/fb0 mmap offset silently maps from page 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227064914.1999=
-1-ymiracuzumculer@gmail.com?part=3D1
