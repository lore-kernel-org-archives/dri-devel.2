Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E22606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzy3bhjH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62E8F10F053;
	Tue, 29 Dec 2026 07:25:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10B7410F05B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:25:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0CB9360F4E;
 Tue, 29 Dec 2026 07:25:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A60721F000D9;
 Tue, 29 Dec 2026 07:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798529123;
 bh=rry6uNhiQ09xpMqQtSvoCpc2Sl5o6pLBsTyU1TmGz5o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lzy3bhjH3/L1xK6DInGmDgdumqUVwc2qV+rmZIkkWhxZIlohO+QClIXAfgijRUXzY
 CsR1eI8b3SK//+ry3lKokYqhsK20iXaBOJtFI86iPlV7piPbRoQ6rvWLgWnOjXKvi6
 NRUsQbt2bJa8bL5vLw4Z8+7tIw+OBAd2556OMMLCQnZFtroPzywe6ROazaBRR44msX
 JvhN3HyS7t0yl1yiDNiPR0P4rAVgrmrfcd1/o7U2n91v1VZ4j3yHJahSq4DX+ppGqQ
 3ocCgqh9gr9CAIevIh69U2tH5yD8ZrSO6/Lq/rQHwe2KA2WVR8nXNtGvJbclknHUWJ
 ngba1mLtV8X4w==
Message-ID: <sashiko-outbox-291247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/rockchip: vop2: Add support for RFBC on RK3576
To: "Chaoyi Chen" <kernel@airkyi.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vop-rfbc-v1-2-ac9acbfbecc5@rock-chips.com>
References: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
 <20261229-vop-rfbc-v1-2-ac9acbfbecc5@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:25:23 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/rockchip: vop2 rejects linear YUYV on RK3576 Esmart planes
- [High] drm/rockchip: missing RFBC pitch and BO size checks in
  rockchip_fb_create()
- [Medium] drm/rockchip: missing RFBC 64-pixel stride check in
  vop2_plane_atomic_check()
- [Medium] drm/rockchip: wrong UV swap and format for RK3576 RFBC YUYV
- [Medium] drm/rockchip: RFBC ymirror offset mismatch on fractional
  src->y1
- [Low] drm/rockchip: vop2_plane_state_dump() omits RFBC label in
  debugfs
--

commit 2633b250fa5de8ec641c002b568ae44e901709dc
Author: Chaoyi Chen <chaoyi.chen@rock-chips.com>

drm/rockchip: vop2: Add support for RFBC on RK3576

This commit adds support for Rockchip Frame Buffer Compression (RFBC) on
RK3576 VOP2 Cluster windows for 8-bit and 10-bit single-plane YCbCr
formats.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/d=
rm/rockchip/rockchip_drm_vop2.c
> index 76d151b8bc52b..82205f630b348 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c

[ ... ]

> @@ -396,13 +426,21 @@ static bool rockchip_vop2_mod_supported(struct drm_=
plane *plane, u32 format,
>  		return false;
>  	}
> =20
> +	if (vop2->version =3D=3D VOP_VERSION_RK3576 && vop2_is_rfbc_format(form=
at) &&
> +	    modifier !=3D DRM_FORMAT_MOD_ROCKCHIP_RFBC)
> +		return false;
> +
>  	/* Linear is otherwise supported everywhere */
>  	if (modifier =3D=3D DRM_FORMAT_MOD_LINEAR)
>  		return true;

[Severity: High]
Does this break linear DRM_FORMAT_YUYV on RK3576 Esmart planes?

vop2_is_rfbc_format() returns true for DRM_FORMAT_YUYV, and this check
does not gate on vop2_cluster_window(win).  All four RK3576 Esmart
windows list DRM_FORMAT_YUYV in formats_rk3576_esmart with linear-only
format_modifiers, so this regression leaves DRM_FORMAT_YUYV with no
valid modifier on those planes and breaks direct overlay scanout.

[ ... ]

> @@ -1401,7 +1462,7 @@ static void vop2_plane_atomic_update(struct drm_pla=
ne *plane,
>  		vp->id, win->data->name, src_w, src_h, dsp_w, dsp_h,
>  		dest->x1, dest->y1,
>  		&fb->format->format,
> -		afbc_en ? "AFBC" : "", &yrgb_mst);
> +		afbc_en ? "AFBC" : rfbc_en ? "RFBC" : "", &yrgb_mst);

[Severity: Low]
Should vop2_plane_state_dump() also be updated to report "[RFBC]" in
debugfs?  It currently only checks drm_is_afbc(fb->modifier), so active
RFBC planes are reported as linear in the debugfs summary.

[ ... ]

> @@ -1415,11 +1476,14 @@ static void vop2_plane_atomic_update(struct drm_p=
lane *plane,
>  	if (vop2_cluster_window(win))
>  		vop2_win_write(win, VOP2_WIN_AFBC_HALF_BLOCK_EN, half_block_en);
> =20
> -	if (afbc_en) {
> +	if (afbc_en || rfbc_en) {
>  		u32 stride, block_w;
> =20
> -		/* the afbc superblock is 16 x 16 or 32 x 8 */
> -		block_w =3D fb->modifier & AFBC_FORMAT_MOD_BLOCK_SIZE_32x8 ? 32 : 16;
> +		/* the afbc superblock is 16 x 16 or 32 x 8, rfbc is 64 x 4 */
> +		if (rfbc_en)
> +			block_w =3D 64;
> +		else
> +			block_w =3D fb->modifier & AFBC_FORMAT_MOD_BLOCK_SIZE_32x8 ? 32 : 16;

[Severity: Medium]
Does vop2_plane_atomic_check() also need to enforce 64-pixel stride
alignment for RFBC buffers with DRM_MODE_REFLECT_X?

RK3576 Cluster planes advertise DRM_MODE_REFLECT_X, and this path uses
64-pixel superblocks to compute VOP2_WIN_AFBC_PIC_VIR_WIDTH and the
horizontal mirror transform offset.  However, the alignment check in
vop2_plane_atomic_check() only tests drm_is_afbc(fb->modifier), so an
unaligned RFBC pitch with horizontal mirroring bypasses validation and
can corrupt mirrored output.

[ ... ]

> @@ -1454,6 +1518,8 @@ static void vop2_plane_atomic_update(struct drm_pla=
ne *plane,
>  		if (vop2_cluster_window(win))
>  			vop2_win_write(win, VOP2_WIN_AFBC_ENABLE, 1);
>  		vop2_win_write(win, VOP2_WIN_AFBC_FORMAT, afbc_format);
> +		rb_swap =3D vop2_afbc_rb_swap(fb->format->format);
> +		vop2_win_write(win, VOP2_WIN_AFBC_RB_SWAP, rb_swap);
>  		vop2_win_write(win, VOP2_WIN_AFBC_UV_SWAP, uv_swap);

[Severity: Medium]
Will RFBC DRM_FORMAT_YUYV on RK3576 Cluster windows end up with UV swap
enabled twice and the wrong VOP2_WIN_FORMAT?

For DRM_FORMAT_YUYV, vop2_afbc_uv_swap() returns true here, and later in
vop2_plane_atomic_update() vop2_win_uv_swap() also returns true and
writes VOP2_WIN_UV_SWAP.  Unlike RK3568 and RK3588 where that field is a
no-op on Cluster windows, rk3576_vop_cluster_regs maps VOP2_WIN_UV_SWAP
to a live bit in RK3568_CLUSTER_WIN_CTRL0, risking swapped chroma.

In addition, vop2_convert_format() maps DRM_FORMAT_YUYV to packed linear
VOP2_FMT_VYUY422 for VOP2_WIN_FORMAT, whereas the other five RFBC
formats all map to semi-planar YUV format codes.

[ ... ]

> @@ -1482,7 +1548,15 @@ static void vop2_plane_atomic_update(struct drm_pl=
ane *plane,
>  		vop2_win_write(win, VOP2_WIN_AFBC_HDR_PTR, yrgb_mst);
>  		vop2_win_write(win, VOP2_WIN_AFBC_PIC_SIZE, act_info);
>  		vop2_win_write(win, VOP2_WIN_TRANSFORM_OFFSET, transform_offset);
> -		vop2_win_write(win, VOP2_WIN_AFBC_PIC_OFFSET, ((src->x1 >> 16) | src->=
y1));
> +		if (rfbc_en) {
> +			u32 yoffset =3D ymirror ? (src->y2 >> 16) - 1 : src->y1 >> 16;
> +
> +			vop2_win_write(win, VOP2_WIN_AFBC_PIC_OFFSET,
> +				       (src->x1 >> 16) | (yoffset << 16));
> +		} else {
> +			vop2_win_write(win, VOP2_WIN_AFBC_PIC_OFFSET,
> +				       ((src->x1 >> 16) | src->y1));
> +		}

[Severity: Medium]
Can yoffset disagree with vop2_afbc_transform_offset() when ymirror is
set and src->y1 has a fractional part?

When drm_rect_clip_scaled() clips a vertically scaled plane at the top
edge, src->y1 can be fractional while src->y2 is an integer (for example
src->y1 =3D 0x8000 and src->y2 =3D 0x50000, giving src_h =3D 4).  Here yoff=
set
becomes (src->y2 >> 16) - 1 =3D 4, whereas vop2_afbc_transform_offset()
computes ty from act_yoffset =3D src->y1 >> 16 and height =3D src_h, which
assumes bottom line 3 and shifts scanout into the next 4-line
superblock.

Using (src->y1 >> 16) + src_h - 1 keeps VOP2_WIN_AFBC_PIC_OFFSET
consistent with act_info and VOP2_WIN_TRANSFORM_OFFSET.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/d=
rm/rockchip/rockchip_vop2_reg.c
> index c44648e1bc0d6..a50a9df0707a3 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c

[ ... ]

> @@ -274,6 +280,7 @@ static const uint64_t format_modifiers_rk3576_afbc[] =
=3D {
>  				AFBC_FORMAT_MOD_YTR |
>  				AFBC_FORMAT_MOD_SPARSE |
>  				AFBC_FORMAT_MOD_SPLIT),
> +	DRM_FORMAT_MOD_ROCKCHIP_RFBC,
>  	DRM_FORMAT_MOD_LINEAR,
>  	DRM_FORMAT_MOD_INVALID,
>  };

[Severity: High]
Does exposing DRM_FORMAT_MOD_ROCKCHIP_RFBC without validation in
rockchip_fb_create() allow out-of-bounds VOP2 DMA reads?

rockchip_fb_create() only calls drm_gem_fb_afbc_init() when
drm_is_afbc() is true, leaving RFBC framebuffers unvalidated.  For
zero-cpp RFBC formats (DRM_FORMAT_YUV420_8BIT, DRM_FORMAT_YUV420_10BIT,
and DRM_FORMAT_VUY101010), framebuffer_check() skips the min_pitch check
and drm_gem_fb_prepare() evaluates min_size to just offsets[0], so
ADDFB2 accepts pitches[0] =3D=3D 0 or a 4 KiB GEM object for a large
framebuffer.  Even for the non-zero-cpp RFBC formats, 64x4 superblock
alignment and 16-byte header overhead are not checked.

When such a framebuffer is committed, vop2_plane_atomic_update() sets
VOP2_WIN_AFBC_PIC_VIR_WIDTH to 0 and programs VOP2_WIN_AFBC_HDR_PTR for
DMA scanout past the end of the GEM object, risking reads from adjacent
buffers in the shared IOMMU domain or CMA memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vop-rfbc-v=
1-0-ac9acbfbecc5@rock-chips.com?part=3D2
