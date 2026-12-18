Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DECC606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5EoDQ9r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9518113742;
	Fri, 18 Dec 2026 14:16:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 470FC11372C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:16:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C09A44759;
 Fri, 18 Dec 2026 14:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E681F000DB;
 Fri, 18 Dec 2026 14:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603394;
 bh=kAv5ennMYnJQosO2aWYWOAecys23BzL4b3tMg1XqWeY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m5EoDQ9rVU1I4rCEsH+hrq8e/HQGBAoo5UbecQ0uYZ98MEwgB4cNU2E2cUHhY7D89
 On4vXZYFfbuE8m1uFvZMIvZZAIiWCIr5qC949fSFMWeObHyD5k6L7ejMr7mBe+fhVv
 6oBQPW52tq0QaNVD3FWFUcZdwasCV0ccCJoJEWvJ6uDeSUmqv+r0lK5EC6nLNgYe/6
 W/wuAHHpX9bJQgVQ/Z7fE3mfzAQSzEequ847Jjq/sEVUx5EAyDdHUDiXcIeIn0RA30
 HDjO9bJDVDrAMxOcHlual/yZnmKZnE1yGZoaoKoEdD/7FsBqJS3ScnxtK+uwIJs88h
 n8mbhkQkRGVUg==
Message-ID: <sashiko-outbox-277886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 19/20] drm/meson: integrate VPU pipeline with planes
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-19-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-19-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:16:34 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] drm/meson: uninitialized osd1_blk0_cfg[0] in
  meson_osd_mif_setup()
- [High] drm/meson: g12a_osd_afbc_setup() hardcodes 32-line AFBC height
  alignment
- [High] drm/meson: AFBC-to-linear switch leaves OSD1 AFBC active on GXM
  and G12A
- [High] drm/meson: missing MESON_VD_AFBC variant caps breaks VD1 AFBC
  routing
- [High] drm/meson: commit fails to build and breaks bisectability
- [High] drm/meson: G12A OSD2 plane broken without pipeline support for
  plane index 2
- [High] drm/meson: meson_plane_atomic_check() drops fb->offsets[0] in
  info->phy_addr
- [High] drm/meson: g12a_osd_afbc_setup() over-aligns buffer height past
  GEM bounds
- [High] drm/meson: VPP postblend reads zero or stale plane_info[0] mode
  on VD1 commits
- [High] drm/meson: meson_vpu_pipeline_rebuild_plane_mask() unlocked
  plane->state UAF
- [High] drm/meson: plane_info->interlace never set and OSD scaler uses
  unhalved dst_h
- [High] drm/meson: dropped GXBB RGB, GXL/GXM reset, GXM AFBC clear, and
  blend bits
- [High] drm/meson: uninitialized osd1_blk0_cfg[0] on AFBC in
  meson_osd_mif_setup()
- [High] drm/meson: double right-shift of src_y in meson_osd_mif_setup()
- [High] drm/meson: unclipped/invisible planes bypass check causing
  scaler div-by-zero
- [High] drm/meson: AFBC modifiers dropped from IN_FORMATS due to
  pipeline init order
- [Medium] drm/meson: meson_vpp_blend_disable() leaves G12A blend
  sources enabled
- [Medium] drm/meson: unlocked post-swap mutation of pipe_st in plane
  update/disable
--

commit 0a0406f0031d2cd8a17e3173c4a6add428feb57c
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: integrate VPU pipeline with planes

This commit switches the Meson primary, OSD2, and video overlay planes from
updating legacy priv->viu state directly to populating the VPU pipeline
state and delegating updates, disables, and format modifier queries to the
pipeline framework.

> diff --git a/drivers/gpu/drm/meson/meson_overlay.c b/drivers/gpu/drm/meso=
n/meson_overlay.c
> index 8a13b4ee33322..dbcf2fae16df6 100644
> --- a/drivers/gpu/drm/meson/meson_overlay.c
> +++ b/drivers/gpu/drm/meson/meson_overlay.c

[ ... ]

> @@ -181,6 +51,34 @@ static int meson_overlay_atomic_check(struct drm_plan=
e *plane,
>  	if (IS_ERR(crtc_state))
>  		return PTR_ERR(crtc_state);
> =20
> +	meson_crtc_state =3D to_meson_crtc_state(crtc_state);
> +	pipe_st =3D &meson_crtc_state->pipe_st;

[Severity: High]
Does this commit build and remain bisectable on its own?

At this commit, meson_crtc.h does not yet define struct meson_crtc_state or
to_meson_crtc_state(), struct meson_drm in meson_drv.h has no pipelines or
num_pipelines fields (used in meson_plane_format_mod_supported()), and the
Makefile does not build or link meson_pipeline.o, meson_vpu_data.o, or
blocks/*.o.  meson_crtc.c also still allocates plain struct drm_crtc_state
objects until commit "drm/meson: integrate VPU pipeline with CRTC".  The
CRTC state subclassing, device fields, and Makefile plumbing need to
precede or be combined with the plane conversion.

[ ... ]

> +	info->mode_width =3D crtc_state->mode.hdisplay;
> +	info->mode_height =3D crtc_state->mode.vdisplay;

[Severity: High]
What happens in VPP postblend when VD1 is enabled without OSD1?

meson_overlay_atomic_check() stores mode_width and mode_height only in
plane_info[1], while meson_plane_atomic_check() returns early when OSD1 is
disabled, leaving plane_info[0].mode_width and mode_height at 0 (or stale
after a modeset).  Both meson_vpp_blend_enable() and meson_vpp_blend_setup()
unconditionally read mode_width and mode_height from plane_info[0], writing
0 into VPP_POSTBLEND_H_SIZE and underflowing (mode_width - 1) and
(mode_height - 1) to 0xffffffff in VPP_OSD1_BLD_H_SCOPE and
VPP_OSD1_BLD_V_SCOPE.  Storing output mode dimensions in pipeline-level
state rather than plane_info[0] would avoid this.

[ ... ]

>  static void meson_overlay_atomic_update(struct drm_plane *plane,
>  					struct drm_atomic_commit *state)
>  {

[ ... ]

> +	meson_crtc_state =3D to_meson_crtc_state(crtc_state);
> +	meson_vpu_pipeline_plane_update(&meson_crtc_state->pipe_st,
> +					drm_plane_index(plane));
>  }

[Severity: High]
Can Amlogic FBC video playback on VD1 still route to the hardware decoder?

meson_vd_afbc_setup() in drivers/gpu/drm/meson/blocks/meson_video_afbc.c
gates programming VD1_AFBCD0_MISC_CTRL and VIU_CTRL0_AFBC_TO_VD1 in
VIU_MISC_CTRL0 on CAP_VPP_BLEND_G12A and CAP_VPP_BLEND_GXBB in
block->variant->caps.  However, none of gxbb_variant, gxm_variant, or
g12_variant in meson_vpu_data.c initialize a [MESON_VD_AFBC] entry, so
block->variant->caps is always 0 and VD1 AFBC routing is never programmed
on any SoC.

> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/=
meson_plane.c
> index e9f3ff3755fb3..be4371ed8820a 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c

[ ... ]

> @@ -95,6 +69,38 @@ static int meson_plane_atomic_check(struct drm_plane *=
plane,
>  	if (IS_ERR(crtc_state))
>  		return PTR_ERR(crtc_state);
> =20
> +	meson_crtc_state =3D to_meson_crtc_state(crtc_state);
> +	pipe_st =3D &meson_crtc_state->pipe_st;
> +	info =3D &pipe_st->plane_info[drm_plane_index(plane)];
> +	info->fb =3D new_plane_state->fb;
> +	info->enable =3D !!new_plane_state->fb;
> +	if (new_plane_state->fb) {
> +		info->fb_w =3D new_plane_state->fb->width;
> +		info->fb_h =3D new_plane_state->fb->height;
> +	}
> +	info->dst_x =3D new_plane_state->crtc_x;
> +	info->dst_y =3D new_plane_state->crtc_y;
> +	info->dst_w =3D new_plane_state->crtc_w;
> +	info->dst_h =3D new_plane_state->crtc_h;

[Severity: High]
Can an invisible or zero-sized plane cause a divide-by-zero in the scaler?

Both meson_plane_atomic_check() and meson_overlay_atomic_check() copy raw,
unclipped signed crtc_x/crtc_y and crtc_w/crtc_h into unsigned plane_info
fields and set info->enable and pipe_st->plane_mask before calling
drm_atomic_helper_check_plane_state().  When userspace submits crtc_w =3D=
=3D 0
or crtc_h =3D=3D 0, drm_atomic_helper_check_plane_state() sets visible =3D =
false
and returns 0, and neither atomic_check nor
meson_vpu_pipeline_rebuild_plane_mask() checks plane_state->visible.

During commit, meson_osd_scaler_setup() divides unconditionally by
plane_info->dst_w and plane_info->dst_h, causing a divide-by-zero; partially
off-screen planes also wrap negative crtc_x/crtc_y into unsigned scope
registers.  Populating plane_info from the clipped new_plane_state->src and
dst rects after drm_atomic_helper_check_plane_state() and gating enable on
new_plane_state->visible would prevent this.

> +	info->src_x =3D new_plane_state->src_x >> 16;
> +	info->src_y =3D new_plane_state->src_y >> 16;
> +	info->src_w =3D new_plane_state->src_w >> 16;
> +	info->src_h =3D new_plane_state->src_h >> 16;

[Severity: High]
Does meson_osd_mif_setup() shift plane_info->src_y right by 16 a second
time?

meson_plane_atomic_check() converts src_* from 16.16 fixed-point to integer
pixels (while meson_overlay_atomic_check() leaves them in 16.16), but
meson_osd_mif_setup() still applies fixed16_to_int() to src_y:

drivers/gpu/drm/meson/blocks/meson_osd_mif.c:meson_osd_mif_setup() {
    ...
	osd1_blk0_cfg[2] =3D ((plane_info->src_y +
				plane_info->src_h) - 1) << 16 |
				fixed16_to_int(plane_info->src_y);
    ...
}

For any non-zero vertical crop or pan, this double shift forces the vertical
start line in VIU_OSD1_BLK0_CFG_W2 to 0 while keeping y_end at
src_y + src_h - 1, corrupting OSD1 scanout.

> +	info->mode_width =3D crtc_state->mode.hdisplay;
> +	info->mode_height =3D crtc_state->mode.vdisplay;
> +	info->global_alpha =3D new_plane_state->alpha >> 8;
> +	info->pixel_blend =3D new_plane_state->pixel_blend_mode;
> +	info->zorder =3D new_plane_state->zpos;

[Severity: High]
Is info->interlace ever initialized for interlaced display modes?

Neither meson_plane_atomic_check() nor meson_overlay_atomic_check() sets
info->interlace from crtc_state->mode.flags & DRM_MODE_FLAG_INTERLACE, so
interlaced modes such as 480i, 576i, and 1080i over CVBS and HDMI are always
programmed as progressive across the OSD and VD1 pipeline blocks.

Even once info->interlace is set, meson_osd_scaler_setup() halves local
dst_h when plane_info->interlace is true, but then computes vf_phase_step
and checks vertical scaler enablement against the unhalved
plane_info->dst_h, bypassing VSC_PROG_INTERLACE for 1:1 interlaced modes.

> +	if (new_plane_state->fb) {
> +		gem =3D drm_fb_dma_get_gem_obj(new_plane_state->fb, 0);
> +		if (!gem)
> +			return -EINVAL;
> +		info->phy_addr =3D gem->dma_addr;
> +		info->enable =3D true;
> +		pipe_st->plane_mask |=3D BIT(drm_plane_index(plane));
> +	}

[Severity: High]
Does assigning info->phy_addr =3D gem->dma_addr drop fb->offsets[0]?

meson_plane_atomic_check() still validates alignment of
gem->dma_addr + fb->offsets[0], and all downstream pipeline consumers
(meson_osd_mif_setup(), gxm_osd_afbc_setup(), and g12a_osd_afbc_setup())
program DMA registers directly from plane_info->phy_addr.  Omitting
fb->offsets[0] regresses commit 73a6f441e946 ("drm/meson: honor framebuffer
offsets for the primary plane") and causes primary-plane framebuffers with
a non-zero offset to scan out from offset 0 of the GEM object.

[Severity: High]
Can meson_vpu_pipeline_rebuild_plane_mask() hit a use-after-free when
reading plane->state without plane->mutex?

When rebuilding pipe_state->plane_mask during atomic check,
meson_vpu_pipeline_rebuild_plane_mask() iterates all planes in
mode_config.plane_list and falls back to plane_state =3D plane->state for a=
ny
plane not in the current atomic state.  A concurrent commit modifying a
property on an unbound plane (crtc =3D=3D NULL) acquires only that plane's
mutex, not crtc->mutex:

CPU0 (commit on primary + crtc)   CPU1 (commit on unbound overlay)
lock(&primary_plane->mutex)
lock(&crtc->mutex)
                                  drm_atomic_get_plane_state(overlay)
                                    lock(&overlay->mutex)
                                    /* overlay->state->crtc =3D=3D NULL,
                                     * so crtc->mutex is not taken */
meson_vpu_pipeline_rebuild_plane_mask()
  plane_state =3D overlay->state
                                  drm_atomic_helper_swap_state()
                                  unlock(&overlay->mutex)
                                  drm_atomic_commit_put()
                                    kfree(old_plane_state)
  plane_state->crtc =3D=3D crtc  <-- use-after-free

Inspecting crtc_state->plane_mask (protected by crtc->mutex) or locking
affected planes with drm_atomic_add_affected_planes() would avoid reading
plane->state unlocked.

[ ... ]

> -		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
> -			osd->ctrl_stat2 &=3D ~OSD_DPATH_MALI_AFBCD;
> -	}
> -
> -	/* On GXBB, Use the old non-HDR RGB2YUV converter */
> -	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
> -		osd->blk0_cfg[0] |=3D OSD_OUTPUT_COLOR_RGB;

[Severity: High]
Were these OSD1 hardware workarounds and blend settings intentionally
dropped when moving to meson_osd_mif_setup()?

Removing this code leaves several regressions across the pipeline:

- GXBB no longer sets OSD_OUTPUT_COLOR_RGB anywhere in the driver, breaking
  the non-HDR RGB2YUV converter on GXBB.
- The only caller of meson_viu_osd1_reset() is removed and
  meson_plane->enabled becomes unused, dropping the GXL/GXM alpha OSD reset
  workaround on disabled-to-enabled transitions.
- meson_osd_mif_setup() never clears OSD_DPATH_MALI_AFBCD on the GXM linear
  path.
- meson_osd_mif_setup() ignores plane_info->pixel_blend (breaking
  DRM_MODE_BLEND_PIXEL_NONE) and omits RGB888/RGB565 in its OSD_REPLACE_EN
  switch, leaving OSD_REPLACE_EN cleared after switching from ARGB8888.
- plane atomic_update/atomic_disable now only update updated_planes and
  disabled_planes, which nothing in meson_vpu_pipeline_atomic_commit() or
  the VPU blocks reads.

[ ... ]

> +	meson_crtc_state =3D to_meson_crtc_state(crtc_state);
> +	meson_vpu_pipeline_plane_update(&meson_crtc_state->pipe_st,
> +					drm_plane_index(plane));
>  }

[Severity: High]
Does wiring OSD1 AFBC updates to meson_osd_mif_setup() write uninitialized
stack memory into VIU_OSD1_BLK0_CFG_W0?

In drivers/gpu/drm/meson/blocks/meson_osd_mif.c, meson_osd_mif_setup()
declares uint32_t osd1_blk0_cfg[5] on the stack without initializing element
0.  When osd1_afbcd is true, both the G12A and GXM branches bitwise-OR into
osd1_blk0_cfg[0] and write the garbage-contaminated word into the RDMA
buffer and VIU_OSD1_BLK0_CFG_W0; on GXM AFBC, the if (!osd1_afbcd) guard
also skips programming OSD_BLK_MODE and OSD_COLOR_MATRIX.

[Severity: High]
In meson_osd_mif_setup(), is osd1_blk0_cfg[0] left uninitialized on both
the CAP_OSD_AFBCD_G12A and CAP_OSD_AFBCD_GXM AFBC paths?

Because osd1_blk0_cfg[5] is never initialized before the |=3D assignments in
the osd1_afbcd branch, every AFBC scanout on G12A and GXM triggers
undefined behavior from reading uninitialized stack data and programs
corrupted control bits into VIU_OSD1_BLK0_CFG_W0, while also omitting the
pixel format and color-matrix bits that GXM AFBC requires.

[Severity: High]
Does g12a_osd_afbc_setup() over-program VPU_MAFBC_BUFFER_HEIGHT_S0 for
non-32-aligned AFBC buffers?

The deleted legacy code propagated fb_to_afbc_fb(fb)->aligned_height, which
drm_gem_afbc_min_size() aligns to 16 lines for 16x16 AFBC and 8 lines for
32x8 AFBC.  g12a_osd_afbc_setup() instead hardcodes ALIGN(fb->height, 32),
so a standard 1280x720 AFBC buffer (aligned_height 720) is programmed with
height 736, causing out-of-bounds DMA reads and decode corruption on G12A.

[Severity: High]
Can g12a_osd_afbc_setup() cause the AFBC decoder to read past the GEM
buffer bounds validated by meson_fb_create()?

meson_fb_create() only checks that the GEM object covers
afbc->offset + afbc->afbc_size computed from afbc->aligned_height (8-line
aligned for 32x8 or 16-line aligned for 16x16), whereas
g12a_osd_afbc_setup() writes ALIGN(fb->height, 32) to
VPU_MAFBC_BUFFER_HEIGHT_S0, reading up to 24 rows past the validated GEM
buffer size for heights such as 712 or 720.

[Severity: High]
What happens when OSD1 switches from an AFBC framebuffer to a linear
framebuffer while staying enabled on GXM or G12A?

Because MESON_OSD_AFBC stays in block_mask whenever plane 0 is enabled,
meson_vpu_pipeline_atomic_commit() runs setup_block() rather than
disable_block().  On GXM, gxm_osd_afbc_setup() returns early on linear
buffers without clearing OSD1_AFBCD_ENABLE or pulsing
VIU_SW_RESET_OSD1_AFBCD, and meson_osd_mif_setup() never clears
OSD_DPATH_MALI_AFBCD.  On G12A, g12a_osd_afbc_setup() clears
VPU_MAFBC_SURFACE_CFG and returns without clearing VIU_OSD1_MALI_UNPACK_EN
or resetting the AFBC arbiter and decoder, breaking linear scanout after
AFBC use.

[Severity: High]
Does removing legacy OSD2 programming break the G12A OSD2 overlay plane?

meson_drv_bind_master() still exposes OSD2 on G12A as the third DRM plane
(drm_plane_index 2), and meson_plane_atomic_update() now delegates it to
the VPU pipeline.  However, meson_plane_descs[] in meson_vpu_data.c only
defines entries for plane_index 0 (OSD1) and plane_index 1 (VD1), and the
OSD MIF and blend blocks hardcode plane_info[0], so OSD2 commits succeed
silently without programming any hardware.

[Severity: Medium]
Does mutating meson_crtc_state->pipe_st in plane atomic_update and
atomic_disable race with concurrent atomic_duplicate_state()?

During a DRM_MODE_ATOMIC_NONBLOCK commit, drm_atomic_helper_commit() swaps
new_crtc_state into crtc->state, queues state->commit_work, and drops
crtc->mutex.  commit_work then updates pipe_st->updated_planes and
disabled_planes without holding crtc->mutex while a concurrent TEST_ONLY or
next atomic commit copies that published pipe_st:

kworker (nonblock commit_work)  CPU1 (next commit or TEST_ONLY)
/* crtc->mutex not held */
                                lock(&crtc->mutex)
                                meson_crtc_atomic_duplicate_state()
meson_plane_atomic_update()
  meson_vpu_pipeline_plane_update()
    pipe_st->updated_planes |=3D ...
                                  memcpy(&new->pipe_st,
                                         &old->pipe_st, ...)  <-- data race

This violates DRM atomic state immutability after swap and triggers a data
race across both meson_plane.c and meson_overlay.c.

[ ... ]

> -	/* Disable OSD1 */
> -	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
> -		writel_bits_relaxed(VIU_OSD1_POSTBLD_SRC_OSD1, 0,
> -				    priv->io_base + _REG(OSD1_BLEND_SRC_CTRL));
> -	else
> -		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
> -				    priv->io_base + _REG(VPP_MISC));
> +	meson_crtc_state =3D to_meson_crtc_state(crtc_state);
> +	meson_vpu_pipeline_plane_disable(&meson_crtc_state->pipe_st,
> +					 drm_plane_index(plane));
>  }

[Severity: Medium]
Does meson_vpp_blend_disable() leave G12A postblend sources enabled when
all planes are turned off?

When all planes are disabled, MESON_POSTBLEND moves to disable_mask and
meson_vpu_pipeline_atomic_commit() calls meson_vpp_blend_disable().  Unlike
the deleted disable paths in meson_plane.c and meson_overlay.c,
meson_vpp_blend_disable() only handles CAP_VPP_BLEND_GXBB and performs no
writes for CAP_VPP_BLEND_G12A, leaving OSD1_BLEND_SRC_CTRL and
VD1_BLEND_SRC_CTRL enabled.

[ ... ]

> @@ -526,10 +218,20 @@ static bool meson_plane_format_mod_supported(struct=
 drm_plane *plane,
>  		return false;
>  	}
> =20
> -	if (priv->afbcd.ops && priv->afbcd.ops->supported_fmt)
> -		return priv->afbcd.ops->supported_fmt(modifier, format);
> +	if (!priv->num_pipelines)
> +		return false;
> +
> +	for (i =3D 0; i < priv->num_pipelines; i++) {
> +		if (!(plane->possible_crtcs & BIT(i)))
> +			continue;
> +
> +		pipe =3D &priv->pipelines[i];
> +
> +		if (meson_vpu_pipeline_format_mod_supported(pipe,
> +							    format, modifier))
> +			return true;
> +	}
> =20
> -	DRM_DEBUG_KMS("AFBC Unsupported\n");
>  	return false;
>  }

[Severity: High]
Are all AFBC modifiers permanently dropped from IN_FORMATS because the VPU
pipeline blocks are not initialized yet when the primary plane is created?

meson_drv_bind_master() calls meson_plane_create(priv, 0) before
meson_crtc_create(priv), and drm_universal_plane_init() invokes
meson_plane_format_mod_supported() synchronously via create_in_format_blob()
to build the immutable IN_FORMATS blob.  Because meson_vpu_pipeline_init()
does not run until meson_crtc_create(), pipe->num_blocks is still 0 (even
after commit "drm/meson: integrate VPU pipeline with CRTC"), so
meson_vpu_pipeline_format_mod_supported() always returns false and strips
every AFBC modifier on GXM and G12A.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D19
