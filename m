Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE508606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgO4dX2j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4192710E118;
	Fri, 18 Dec 2026 14:17:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D117710E118
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:17:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B82FA45FDE;
 Fri, 18 Dec 2026 14:17:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0071F0181B;
 Fri, 18 Dec 2026 14:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603454;
 bh=oJX9/EuWXnp8dAVsXoEX7qspS/WSOFYu4OzMdT9LPH4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lgO4dX2jY+Lwf2/TsXRKr9EjPmrvk2Ca0oWXVZ92xjGZb+7B3BnscAUeJ/HchxDYl
 /9RBHbZOSAq6m7H3nXKy/9GoUjW0CuLuereCMWgKCgMTu0RLEHKMqT65W5w5qoQRgx
 kJtMIOL2FZ9ckY0X5bkyoCVtX1G6pppTDBErZRpFeAm23G/PlufITF4Oeo2XWgGycW
 qZWVwWh9gwdmj2aJiFEvK89bkOrn/8heGsrl3y71f69s14CedRGmv31GcIZWxXmyZe
 ELPjnNbYoExymZUtE7+F3l7mtkHWCh6AM7FAiATKFbGs5D5DBTOAOfyXpODUTF5YIe
 gEsjLUwhTV3Yw==
Message-ID: <sashiko-outbox-277889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/20] drm/meson: integrate VPU pipeline with CRTC
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-20-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-20-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:17:33 +0000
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

Thank you for your contribution! Sashiko AI review found 34 potential
issues to consider:
- [High] drm/meson: CRTC disable arms VSYNC RDMA after VENC stops
- [High] drm/meson: uninitialized osd1_blk0_cfg[0] bitwise-ORed on AFBC
  path
- [High] drm/meson: VD1 AFBC mux registers never programmed due to wrong
  caps
- [High] drm/meson: meson_vd_mif_enable() sets VD_ENABLE in VD1 AFBC
  mode
- [High] drm/meson: VPP postblend reads mode size only from
  plane_info[0]
- [High] drm/meson: meson_vpp_blend_disable() is a no-op on
  G12A/G12B/SM1
- [High] drm/meson: mandatory rdma IRQ in meson_drv_bind_master() breaks
  existing DTBs
- [High] drm/meson: meson_vpu_pipeline_init_block() RDMA writes are
  never flushed
- [High] drm/meson: meson_drv_pm_resume() skips RDMA_CTRL and AFBC/block
  re-init
- [High] drm/meson: meson_crtc_atomic_disable() arms VSYNC RDMA after
  VENC stops
- [High] drm/meson: meson_crtc_atomic_flush() stalls VSYNC RDMA when
  event is NULL
- [High] drm/meson: meson_crtc_atomic_check() ignores !active on DPMS
  off
- [High] drm/meson: meson_crtc_atomic_disable() sets pipe_st.committed
  on modeset
- [High] drm/meson: G12A Mali AFBC loses forced VSYNC and per-VSYNC RDMA
  replay
- [High] drm/meson: meson_crtc_atomic_flush() publishes event before
  arming RDMA
- [High] drm/meson: G12A OSD2 overlay plane broken after VPU pipeline
  migration
- [High] drm/meson: plane init before CRTC drops AFBC modifiers from
  IN_FORMATS
- [High] drm/meson: meson_drv_pm_resume() fails to restore RDMA and
  block state
- [High] drm/meson: GXBB/GXL/GXM pipeline migration drops SoC-specific
  OSD/AFBC setup
- [High] drm/meson: devm vs drmm lifetime inversion causes UAF in
  meson_crtc_destroy()
- [High] drm/meson: unsynchronized VSYNC/RDMA IRQ and ignored -EBUSY
  drop frames
- [High] drm/meson: meson_vpu_pipeline_rebuild_plane_mask() UAF on
  plane->state
- [High] drm/meson: meson_rdma_set_trigger() encodes VSYNC trigger as
  STOP (0)
- [High] drm/meson: uninitialized osd1_blk0_cfg[0] used in
  meson_osd_mif_setup()
- [High] drm/meson: OSD1 AFBC missing GXM VIU_MISC_CTRL1 and linear
  switch cleanup
- [Medium] drm/meson: meson_osd_mif_setup() double-shifts
  plane_info->src_y
- [Medium] drm/meson: meson_viu_init() drops G12A OSD2 reset with no
  replacement
- [Medium] drm/meson: meson_osd_mif_init() hardcodes G12A FIFO settings
  on GX
- [Medium] drm/meson: per-frame XArray teardown and GFP_ATOMIC rebuild
  in RDMA flush
- [Medium] drm/meson: missing meson_rdma_manager_remove() leaks RDMA IRQ
  and device
- [Medium] drm/meson: meson_rdma_channel_register() destroys
  uninitialized xarray
- [Medium] drm/meson: UAF in meson_rdma_irq() due to synchronize_irq()
  order
- [Medium] drm/meson: meson_rdma_channel_config() leaves ch->state stuck
  in RDMA_PENDING
- [Low] drm/meson: orphaned meson_osd_afbcd files and stale declarations
  remain
--

commit ac3f290a0a4f29afcbc469542d0cc69ee6fd9e58
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: integrate VPU pipeline with CRTC

This commit wires the VPU pipeline and block modules into the Meson DRM
build and CRTC atomic lifecycle, replacing the legacy per-VSYNC register
commit path in meson_crtc.c and meson_viu.c with RDMA-backed pipeline
commits.

> diff --git a/drivers/gpu/drm/meson/Makefile b/drivers/gpu/drm/meson/Makef=
ile
> index 43071bdbd4b99..9c1c51136e6c8 100644
> --- a/drivers/gpu/drm/meson/Makefile
> +++ b/drivers/gpu/drm/meson/Makefile
> @@ -1,7 +1,15 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +
> +ccflags-y +=3D -I$(src)
> +
>  meson-drm-y :=3D meson_drv.o meson_plane.o meson_crtc.o meson_encoder_cv=
bs.o
>  meson-drm-y +=3D meson_viu.o meson_vpp.o meson_venc.o meson_vclk.o meson=
_overlay.o
> -meson-drm-y +=3D meson_rdma.o meson_osd_afbcd.o
> +meson-drm-y +=3D meson_rdma.o

[Severity: Low]
Should meson_osd_afbcd.c and meson_osd_afbcd.h be removed along with the
Makefile entry?  Now that priv->afbcd and priv->viu are gone from
meson_drv.h, meson_osd_afbcd.c no longer compiles, and stale declarations
and fields remain in meson_viu.h (meson_viu_{g12a,gxm}_{enable,disable}_osd=
1_afbc),
meson_drv.h (struct meson_osd_state and priv->rdma), meson_crtc.c
(enable_osd1, enable_vd1, enable_osd1_afbc, disable_osd1_afbc, viu_offset,
vsync_forced), and meson_rdma.c/h.

> +meson-drm-y +=3D meson_pipeline.o meson_vpu_data.o
> +meson-drm-y +=3D blocks/meson_osd_mif.o blocks/meson_osd_afbc.o

[Severity: High]
Does meson_osd_mif_setup() leave osd1_blk0_cfg[0] uninitialized on the AFBC
path before writing it to the DMA-coherent RDMA buffer?

In blocks/meson_osd_mif.c:meson_osd_mif_setup(), osd1_blk0_cfg[5] is
allocated on the stack without initialization, and only the linear else
branch assigns osd1_blk0_cfg[0].  Both the G12A and GXM AFBC branches
bitwise-OR into it:

drivers/gpu/drm/meson/blocks/meson_osd_mif.c:meson_osd_mif_setup() {
    ...
		if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A)) {
			...
			osd1_blk0_cfg[0] |=3D OSD_ENDIANNESS_BE | OSD_MALI_SRC_EN | osd_blk_mode;
			...
		} else if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM)) {
			osd1_ctrl_stat2 |=3D OSD_DPATH_MALI_AFBCD;
			osd1_blk0_cfg[0] |=3D OSD_ENDIANNESS_LE;
		}
    ...
}

That leaks uninitialized stack bits into VIU_OSD1_BLK0_CFG_W0 on every OSD1
AFBC commit on GXM and G12A/G12B/SM1.

[Severity: High]
Can the uninitialized osd1_blk0_cfg[0] in meson_osd_mif_setup() corrupt
OSD1 color mode, canvas selection, and endianness on G12A and GXM AFBC
frames?  Initializing osd1_blk0_cfg[0] to 0 (or using direct assignment
instead of bitwise OR) avoids programming arbitrary stack bits into
VIU_OSD1_BLK0_CFG_W0.

[Severity: Medium]
Does meson_osd_mif_setup() shift plane_info->src_y right by 16 a second
time?

meson_plane_atomic_check() already converts new_plane_state->src_y from
16.16 fixed point to integer pixels, yet meson_osd_mif_setup() applies
fixed16_to_int(plane_info->src_y) when building osd1_blk0_cfg[2].  For any
non-zero vertical source crop, the start Y coordinate collapses to 0 while
the end Y coordinate remains unshifted, breaking cropped OSD1 scanout.

[Severity: Medium]
Should meson_osd_mif_init() distinguish GXBB/GXL/GXM from G12A when
programming VIU_OSD1_FIFO_CTRL_STAT?

gxbb_vpu_data and gxm_vpu_data share meson_osd_mif_ops, but
meson_osd_mif_init() unconditionally writes VIU_OSD_BURST_LENGTH_32 |
VIU_OSD_HOLD_FIFO_LINES(31), whereas meson_viu_init() uses
VIU_OSD_BURST_LENGTH_64 | VIU_OSD_HOLD_FIFO_LINES(4) on GXBB/GXL/GXM.

> +meson-drm-y +=3D blocks/meson_osd_scaler.o blocks/meson_osd_blend.o
> +meson-drm-y +=3D blocks/meson_video_mif.o blocks/meson_video_afbc.o

[Severity: High]
Does meson_vd_mif_enable() turn VD_ENABLE back on during VD1 AFBC scanout?

meson_vd_mif_setup() deliberately leaves VD_ENABLE clear in
VD1_IF0_GEN_REG when vd1_afbc is true, but meson_vpu_pipeline_atomic_commit=
()
runs enable_block() after setup_block().  On any disabled-to-enabled
transition with an Amlogic FBC framebuffer, meson_vd_mif_enable()
unconditionally sets VD_ENABLE, enabling the linear canvas MIF alongside
the AFBC decoder.

[Severity: High]
Are VD1_AFBCD0_MISC_CTRL and VIU_MISC_CTRL0 ever programmed in
meson_vd_afbc_setup()?

meson_vd_afbc_setup() guards those register writes with
CAP_VPP_BLEND_G12A and CAP_VPP_BLEND_GXBB, but none of the variant tables
in meson_vpu_data.c populate caps for MESON_VD_AFBC.  Because
block->variant->caps is always 0, the VD1 AFBC mux is never configured on
any SoC, breaking compressed VD1 overlay scanout.

> +meson-drm-y +=3D blocks/meson_video_scaler.o blocks/meson_vpp_blend.o

[Severity: High]
What happens in meson_vpp_blend_enable() and meson_vpp_blend_setup() when
OSD1 is disabled and only VD1 is active?

Both functions read mode_width and mode_height exclusively from
pipe_st->plane_info[0] (MESON_PLANE_OSD1), which meson_plane_atomic_check()
skips updating when OSD1 has no CRTC.  On a VD1-only modeset, mode_width
and mode_height are 0 (or stale from an earlier mode), programming 0 into
VPP_POSTBLEND_H_SIZE and underflowing VPP_OSD1_BLD_H_SCOPE and
VPP_OSD1_BLD_V_SCOPE to 0xffffffff.

[Severity: High]
Is meson_vpp_blend_disable() missing a CAP_VPP_BLEND_G12A path?

It only checks CAP_VPP_BLEND_GXBB to clear VPP_MISC, so disabling the last
active plane or the CRTC on G12A/G12B/SM1 leaves OSD1_BLEND_SRC_CTRL and
VD1_BLEND_SRC_CTRL enabled in the VPP postblender.

> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/m=
eson_crtc.c
> index ad25a2d0cf837..1965201bbdc07 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c

[ ... ]

> +static void meson_crtc_destroy(struct drm_crtc *crtc)
> +{
> +	struct meson_crtc *meson_crtc =3D to_meson_crtc(crtc);
> +	struct meson_drm *priv =3D meson_crtc->priv;
> +
> +	meson_vpu_pipeline_destroy(&priv->pipelines[drm_crtc_index(crtc)]);
> +	drm_crtc_cleanup(crtc);
> +}

[Severity: High]
Can meson_crtc_destroy() trigger a use-after-free when userspace closes
/dev/dri/cardX after device unbind or remove?

priv, priv->pipelines, priv->io_base, rdma_dev, rdma_dev->irq, meson_crtc,
and pipe->blocks are all devm-managed, while meson_crtc_destroy() runs from
drm_mode_config_cleanup() on the final drm_dev_put().  If an open DRM fd
outlives meson_drv_remove(), devres_release_all() frees those objects and
unmaps io_base first; closing the fd then runs meson_vpu_pipeline_destroy()
and meson_rdma_channel_unregister(), dereferencing freed structures and
writing to unmapped MMIO.

[Severity: Medium]
Can meson_rdma_irq() use-after-free struct meson_rdma_channel while
meson_rdma_channel_unregister() is tearing it down?

meson_rdma_channel_unregister() calls synchronize_irq(rdma_dev->irq) before
clearing rdma_dev->channels[ch->id] and channel_bitmap.  Because the RDMA
IRQ is registered with IRQF_SHARED and stays active, a new interrupt can
load ch right after synchronize_irq() returns:

CPU0                              CPU1 (<hardirq>)
meson_rdma_channel_unregister()
  meson_rdma_channel_stop(ch)
  synchronize_irq(rdma_dev->irq)
                                  meson_rdma_irq()
                                    test_bit(id, channel_bitmap)
                                    ch =3D rdma->channels[id]
  rdma_dev->channels[id] =3D NULL
  clear_bit(id, channel_bitmap)
  kfree(ch)
                                    spin_lock_irqsave(&ch->lock, ...)
                                      <-- use-after-free

Clearing rdma_dev->channels[ch->id] and channel_bitmap before
synchronize_irq() (with WRITE_ONCE/READ_ONCE) prevents the handler from
observing a channel about to be freed.

[ ... ]

> +	old_state =3D to_meson_crtc_state(old_crtc_state);
> +	meson_vpu_pipeline_atomic_commit(
> +		&priv->pipelines[drm_crtc_index(crtc)],
> +		&old_state->pipe_st, &new_state->pipe_st);
> +	new_state->pipe_st.committed =3D true;

[Severity: High]
Does meson_rdma_set_trigger() program RDMA_ACCESS_TRIGGER_STOP (0) when
asked for MESON_RDMA_TRIGGER_VIU1_VSYNC?

enum meson_rdma_trigger_type assigns MESON_RDMA_TRIGGER_VIU1_VSYNC =3D 0,
while the hardware trigger field in RDMA_ACCESS_AUTO is a bitmask where
RDMA_ACCESS_TRIGGER_STOP is 0 and RDMA_ACCESS_TRIGGER_VSYNC is 1 (BIT(0)).
meson_rdma_set_trigger() writes (trig << shift) & mask verbatim without
converting the enum index with BIT(trig), so RDMA never triggers on VSYNC
on any SoC, no pipeline writes reach hardware, and ch->state stays
RDMA_RUNNING permanently.

[Severity: High]
Can back-to-back atomic page flips silently drop frames because
meson_crtc_irq() and meson_rdma_irq() are unsynchronized and
meson_vpu_pipeline_atomic_commit() ignores -EBUSY?

Flip completion is signalled by meson_crtc_irq() on VENC VSYNC, while
ch->state only returns to RDMA_IDLE later in meson_rdma_irq():

CPU0 (<hardirq>)                  CPU1
meson_crtc_irq()
  drm_crtc_send_vblank_event()
                                  meson_crtc_atomic_flush()
                                    meson_vpu_pipeline_atomic_commit()
                                      meson_rdma_start() -> -EBUSY
                                        (ch->state =3D=3D RDMA_RUNNING)
                                      setup_block() writes unreset buf
                                      meson_rdma_channel_config()
                                        -> -EBUSY (ignored)
                                        <-- frame silently dropped

Userspace sees a normal flip completion even though the RDMA transfer was
never armed and the pending buffer was mutated without being reset.

[Severity: Medium]
Does meson_rdma_channel_config() leave ch->state stuck in RDMA_PENDING when
an atomic commit produces zero RDMA writes?

When no block callbacks emit register writes (for example, enabling or
disabling a CRTC with no active planes), meson_vpu_pipeline_atomic_commit()
calls meson_rdma_start() (setting RDMA_PENDING) and then
meson_rdma_channel_config(), which returns -EINVAL on !buf->write_ptr
without restoring RDMA_IDLE.  Because no transfer is armed, meson_rdma_irq()
never runs to clear RDMA_PENDING, so subsequent meson_rdma_start() calls
return -EBUSY and skip resetting the pending buffer.

[ ... ]

> @@ -228,8 +203,8 @@ static void meson_crtc_send_pending_event(struct drm_=
crtc *crtc)
>  	meson_crtc->event =3D NULL;
>  }
> =20
> -static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
> -					   struct drm_atomic_commit *state)
> +static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
> +				      struct drm_atomic_commit *state)
>  {
>  	struct meson_crtc *meson_crtc =3D to_meson_crtc(crtc);
>  	struct meson_drm *priv =3D meson_crtc->priv;
> @@ -237,17 +212,10 @@ static void meson_g12a_crtc_atomic_disable(struct d=
rm_crtc *crtc,
> =20
>  	DRM_DEBUG_DRIVER("\n");
> =20
> +	meson_crtc_pipeline_commit(crtc, state);
>  	drm_crtc_vblank_off(crtc);

[Severity: High]
Can the VSYNC-triggered RDMA batch queued by meson_crtc_pipeline_commit()
ever fire here?

In drm_atomic_helper_commit_modeset_disables(), encoder bridge
atomic_disable runs before meson_crtc_atomic_disable() and clears
ENCI_VIDEO_EN, ENCP_VIDEO_EN, or ENCL_VIDEO_EN.  Because VENC timing is
already stopped, VIU1_VSYNC does not fire while the CRTC is off, leaving
block disables unapplied and ch->state stuck in RDMA_RUNNING so the next
enable commit is silently dropped with -EBUSY while the stale disable
buffer executes once VENC restarts.

[Severity: High]
Does calling drm_crtc_vblank_off() immediately after
meson_crtc_pipeline_commit() also gate VSYNC before RDMA can complete?

drm_crtc_vblank_off() invokes meson_crtc_disable_vblank() ->
meson_venc_disable_vsync(), which clears HHI_GCLK_MPEG2 BIT(25) and
VENC_INTCTRL without waiting for RDMA completion.  Combined with VENC
already being stopped, the RDMA channel remains wedged in RDMA_RUNNING
across subsequent commits.

[Severity: High]
Does calling meson_crtc_pipeline_commit() in meson_crtc_atomic_disable()
cause a full modeset on an active CRTC to skip committing the new pipeline
state?

During an active-to-active modeset (such as changing resolution),
meson_atomic_commit_tail() runs modeset disables before modeset enables and
plane updates.  meson_crtc_atomic_disable() commits new_state->pipe_st
prematurely and sets new_state->pipe_st.committed =3D true, so when
meson_crtc_atomic_flush() runs after enable and plane updates,
meson_crtc_pipeline_commit() returns early without committing the new mode.

[ ... ]

> +	if (!crtc_state->enable) {
> +		pipe_st->block_mask =3D 0;
> +		return 0;
> +	}
> +
> +	return meson_vpu_pipeline_atomic_check(pipe_st->pipeline, pipe_st, stat=
e);

[Severity: High]
Should this also clear pipe_st->block_mask when !crtc_state->active?

On DPMS off (enable =3D=3D true, active =3D=3D false), planes remain attach=
ed so
meson_vpu_pipeline_atomic_check() leaves pipe_st->block_mask populated.
As a result, disable_mask is 0 on DPMS off (skipping disable_block()) and
enable_mask is 0 on DPMS on (skipping enable_block()).

[Severity: High]
Can meson_vpu_pipeline_rebuild_plane_mask() hit a use-after-free when
reading plane->state without holding plane->mutex?

For planes not included in the current atomic state,
meson_vpu_pipeline_rebuild_plane_mask() falls back to plane->state and
dereferences plane_state->crtc and plane_state->fb.  A concurrent atomic
commit updating an unbound plane (plane_state->crtc =3D=3D NULL) acquires o=
nly
plane->mutex, not crtc->mutex:

CPU0                              CPU1
meson_crtc_atomic_check()
  (holds crtc->mutex only)
  ...
  meson_vpu_pipeline_rebuild_plane_mask()
    plane_state =3D plane->state
                                  drm_atomic_get_plane_state()
                                    (holds plane->mutex only)
                                  drm_atomic_helper_swap_state()
                                  drm_atomic_state_put()
                                    kfree(old_plane_state)
    plane_state->crtc             <-- use-after-free

Using new_crtc_state->plane_mask (protected by crtc->mutex) or acquiring
affected plane states via drm_atomic_get_plane_state() avoids reading
unlocked plane->state pointers.

[ ... ]

>  	if (crtc->state->event)
>  		WARN_ON(drm_crtc_vblank_get(crtc) !=3D 0);
> =20
>  	spin_lock_irqsave(&priv->drm->event_lock, flags);
> -	priv->viu.osd[0].commit =3D priv->viu.osd[0].enabled;
> -	if (priv->osd2_plane &&
> -	    drm_atomic_get_new_plane_state(state, priv->osd2_plane))
> -		priv->viu.osd[1].commit =3D true;
> -	priv->viu.vd1_commit =3D priv->viu.vd1_enabled;
>  	if (crtc->state->event) {
>  		meson_crtc->event =3D crtc->state->event;
>  		crtc->state->event =3D NULL;
>  	}
>  	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> +
> +	meson_crtc_pipeline_commit(crtc, state);

[Severity: High]
What triggers the VSYNC RDMA transfer when crtc->state->event is NULL and
vblank is currently disabled?

With vsync_forced never set to true, idle vblank disable calls
meson_venc_disable_vsync() and gates VSYNC.  On non-event commits such as
fbdev/fbcon updates, meson_crtc_atomic_flush() skips drm_crtc_vblank_get()
and arms MESON_RDMA_TRIGGER_VIU1_VSYNC while VSYNC is off, stalling the
update and leaving ch->state stuck in RDMA_RUNNING until vblank is
re-enabled.

[Severity: High]
Can a VSYNC interrupt consume meson_crtc->event and signal flip_done before
meson_crtc_pipeline_commit() has armed the RDMA batch?

meson_crtc->event is now published and event_lock released before
meson_crtc_pipeline_commit() runs:

CPU0                              CPU1 (<hardirq>)
meson_crtc_atomic_flush()
  spin_lock_irqsave(&event_lock)
  meson_crtc->event =3D event
  spin_unlock_irqrestore(&event_lock)
                                  meson_crtc_irq()
                                    spin_lock_irqsave(&event_lock)
                                    event =3D meson_crtc->event
                                    meson_crtc->event =3D NULL
                                    spin_unlock_irqrestore(&event_lock)
                                    drm_crtc_send_vblank_event()
                                      <-- premature flip_done
  meson_crtc_pipeline_commit()
    (RDMA armed for next VSYNC)

DRM can then unpin and free the old framebuffer while hardware is still
scanning it out for another frame, and the next commit can race into
meson_rdma_start() while RDMA is still running.

[Severity: Medium]
Is tearing down and rebuilding an XArray with GFP_ATOMIC allocations on
every atomic flush necessary?

On every frame, meson_rdma_start() holds ch->lock with IRQs disabled while
calling xa_destroy() (queuing call_rcu() for every xa_node), and block
setup then issues 30 to 90 calls to meson_rdma_append_register() ->
xa_store(..., GFP_ATOMIC) across sparse 14-bit VPU register offsets.  That
creates continuous per-frame slab and RCU churn with no concurrent RCU
readers, and because callers ignore the return value of
meson_rdma_write_register(), any GFP_ATOMIC allocation failure silently
drops register writes from the frame.

[ ... ]

> -		if (priv->viu.osd1_afbcd) {
> -			priv->afbcd.ops->reset(priv);
> -			priv->afbcd.ops->setup(priv);
> -			priv->afbcd.ops->enable(priv);
> -			meson_crtc->vsync_forced =3D true;
> -		}

[Severity: High]
Does removing vsync_forced and per-VSYNC RDMA replay break sustained G12A
Mali AFBC scanout?

Previously, G12A AFBC kept vsync_forced =3D true and left RDMA armed across
VSYNCs to replay VIU_SW_RESET and VPU_MAFBC_DIRECT_SWAP on every frame.
Now vsync_forced is never set, meson_rdma_irq() unconditionally calls
meson_rdma_channel_stop_locked(ch) after a single transfer, and
g12a_osd_afbc_setup() only writes a one-shot VPU_MAFBC_COMMAND without
per-frame VIU_SW_RESET or continuous VSYNC replay.

[ ... ]

> +	pipe->rdma_handle =3D meson_rdma_channel_register(priv);
> +	if (IS_ERR(pipe->rdma_handle)) {
> +		ret =3D PTR_ERR(pipe->rdma_handle);
> +		pipe->rdma_handle =3D NULL;
> +		goto err_pipeline;
> +	}
> +
> +	ret =3D meson_vpu_pipeline_init_block(pipe);
> +	if (ret)
> +		goto err_pipeline;

[Severity: Medium]
Does meson_rdma_channel_register() call xa_destroy() on an uninitialized
xarray if the first dma_alloc_coherent() fails?

When dma_alloc_coherent() fails at i =3D=3D 0, ch->buf[1].reg_map has not b=
een
passed to xa_init(), yet the err: unwind loop calls xa_destroy() on all
RDMA_BUFFER_NUM entries, locking an uninitialized xa_lock spinlock.

[Severity: High]
Are the register writes queued by meson_vpu_pipeline_init_block() ever
flushed to hardware?

Block init_block() callbacks write one-time setup (including
MALI_AFBCD_MANUAL_RESET, VIU_SW_RESET, AFBC disable bits, OSD1 FIFO
config, and scaling filter coefficients) into ch->buf[ch->pending] via
meson_rdma_write_register*(), but neither meson_vpu_pipeline_init_block()
nor meson_crtc_create() submits that buffer.  The first atomic commit calls
meson_rdma_start() -> meson_rdma_buf_reset(), silently discarding all
init_block() writes.

Even if flushed via RDMA, buf->reg_map deduplicates by register address in
place, which collapses the VIU_SW_RESET assert/deassert pulse in
g12a_osd_afbc_init() to 0 and overwrites VPP_OSD_SCALE_COEF_IDX and
VPP_SCALE_COEF_IDX with the horizontal index before the vertical
coefficients are written.

> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/me=
son_drv.c
> index d6742e8576445..9310e03e2f618 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c

[ ... ]

> +	ret =3D meson_rdma_manager_init(priv);
> +	if (ret)
> +		goto free_drm;

[Severity: High]
Does requiring meson_rdma_manager_init() here break existing DTBs?

meson_rdma_manager_init() calls platform_get_irq_byname(pdev, "rdma") and
returns the error when absent.  Documentation/devicetree/bindings/display/a=
mlogic,meson-vpu.yaml
allows a single unnamed VENC VSYNC interrupt without interrupt-names or an
rdma interrupt, so probe fails with -ENXIO on all existing DTBs in the
field.

[ ... ]

>  	ret =3D meson_plane_create(priv, 0);
>  	if (ret)
> -		goto exit_afbcd;
> +		goto free_drm;
> =20
>  	ret =3D meson_overlay_create(priv);
>  	if (ret)
> -		goto exit_afbcd;
> +		goto free_drm;
>  	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>  		ret =3D meson_plane_create(priv, 1);
>  		if (ret)
> -			goto exit_afbcd;
> +			goto free_drm;
>  	}
> =20
>  	ret =3D meson_crtc_create(priv);
>  	if (ret)
> -		goto exit_afbcd;
> +		goto free_drm;

[Severity: High]
Does creating the primary plane before meson_crtc_create() drop all AFBC
modifiers from the plane's IN_FORMATS blob on GXM and G12A?

drm_universal_plane_init() queries meson_plane_format_mod_supported()
immediately during meson_plane_create(priv, 0), which iterates
pipe->num_blocks in meson_vpu_pipeline_format_mod_supported().  Because
meson_vpu_pipeline_init() does not run until meson_crtc_create(),
pipe->num_blocks is 0 and every AFBC format/modifier pair returns false.

[Severity: High]
Is G12A OSD2 overlay scanout broken now that meson_crtc_flush_osd() has
been removed?

meson_drv_bind_master() still exposes meson_osd2_plane at DRM plane index 2
on G12A, but meson_plane_descs[] in meson_vpu_data.c only defines pipeline
blocks for plane indices 0 (OSD1) and 1 (VD1).  Commits to OSD2 are
accepted and set BIT(2) in plane_mask without programming any OSD2
registers, and an OSD2-only commit enables MESON_POSTBLEND with zeroed
plane_info[0] dimensions.

[ ... ]

>  	drm_kms_helper_poll_fini(drm);
>  	drm_atomic_helper_shutdown(drm);
>  	free_irq(priv->vsync_irq, drm);
> -
> -	if (priv->canvas) {
> -		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
> -		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
> -			meson_canvas_free(priv->canvas, priv->canvas_id_osd[1]);
> -		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
> -		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_1);
> -		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
> -	}
> -
>  	drm_dev_put(drm);

[Severity: Medium]
Should meson_drv_unbind() and the free_drm error path in
meson_drv_bind_master() call meson_rdma_manager_remove(priv)?

Because bind and unbind run as component master callbacks, a deferred bind
retry (for example -EPROBE_DEFER from component_bind_all()) or component
unbind does not trigger devres cleanup.  Without calling
meson_rdma_manager_remove(), meson_rdma_irq() remains registered against
the stale rdma_dev and a subsequent bind leaks the old rdma_dev and
registers a duplicate shared IRQ handler.

[ ... ]

>  	meson_venc_init(priv);
>  	meson_vpp_init(priv);
>  	meson_viu_init(priv);
> -	if (priv->afbcd.ops)
> -		priv->afbcd.ops->init(priv);
> -
>  	return drm_mode_config_helper_resume(priv->drm);

[Severity: High]
Does meson_drv_pm_resume() leave RDMA_CTRL and pipeline block hardware
uninitialized after suspend?

RDMA_CTRL soft reset and AHB burst settings are now programmed only once in
meson_rdma_manager_init() during probe, and priv->afbcd.ops->init(priv) is
removed here without re-initializing RDMA_CTRL or pipeline block hardware
before drm_mode_config_helper_resume() commits through RDMA.

[Severity: High]
Can suspend leave the RDMA channel wedged in RDMA_RUNNING across
meson_drv_pm_resume()?

drm_mode_config_helper_suspend() invokes meson_crtc_atomic_disable(), which
arms RDMA right before drm_crtc_vblank_off().  Neither suspend nor resume
calls meson_rdma_channel_stop() or resets ch->state to RDMA_IDLE, so
drm_mode_config_helper_resume() hits -EBUSY on meson_rdma_start() and fails
to restore display output.

[ ... ]

>  static struct meson_drm_match_data meson_drm_gxbb_data =3D {
>  	.compat =3D VPU_COMPATIBLE_GXBB,
> +	.vpu_data =3D &gxbb_vpu_data,
>  };
> =20
>  static struct meson_drm_match_data meson_drm_gxl_data =3D {
>  	.compat =3D VPU_COMPATIBLE_GXL,
> +	.vpu_data =3D &gxbb_vpu_data,
>  };

[Severity: High]
Does sharing gxbb_vpu_data across GXBB and GXL and removing the legacy
SoC-specific hooks regress GXBB, GXL, and GXM display output?

OSD_OUTPUT_COLOR_RGB (needed on GXBB, which does not load the 10-bit HDR
matrix) is no longer set anywhere in blocks/meson_osd_mif.c,
meson_viu_osd1_reset() has no remaining callers on GXL/GXM enable, and
GXM's VIU_MISC_CTRL1 (MALI_AFBC_MISC) programming was removed without a
replacement in blocks/meson_osd_afbc.c.

> diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/me=
son_viu.c
> index 29562da3efa1f..e4fe786d86ad4 100644
> --- a/drivers/gpu/drm/meson/meson_viu.c
> +++ b/drivers/gpu/drm/meson/meson_viu.c

[ ... ]

> -void meson_viu_gxm_enable_osd1_afbc(struct meson_drm *priv)
> -{
> -	writel_bits_relaxed(MALI_AFBC_MISC, FIELD_PREP(MALI_AFBC_MISC, 0x90),
> -			    priv->io_base + _REG(VIU_MISC_CTRL1));
> -}
> -
> -void meson_viu_gxm_disable_osd1_afbc(struct meson_drm *priv)
> -{
> -	writel_bits_relaxed(MALI_AFBC_MISC, FIELD_PREP(MALI_AFBC_MISC, 0x00),
> -			    priv->io_base + _REG(VIU_MISC_CTRL1));
> -}

[Severity: High]
Does deleting meson_viu_gxm_{enable,disable}_osd1_afbc() break GXM OSD1
AFBC routing, and do active AFBC-to-linear flips leave stale AFBC bits set
on G12A and GXM?

No pipeline block writes MALI_AFBC_MISC in VIU_MISC_CTRL1.  In addition,
because MESON_OSD_AFBC stays in block_mask when flipping an active OSD1
plane from AFBC to linear, disable_block() is not called:
g12a_osd_afbc_setup() returns without clearing VIU_OSD1_MALI_UNPACK_EN in
VIU_OSD1_MALI_UNPACK_CTRL, and gxm_osd_afbc_setup()/meson_osd_mif_setup()
return without clearing OSD1_AFBCD_ENABLE and OSD_DPATH_MALI_AFBCD.

[ ... ]

> -		/* OSD2 uses the canvas path without its scaler or AFBC decoder. */
> -		writel_relaxed(0, priv->io_base + _REG(OSD2_SC_CTRL0));
> -		writel_relaxed(0, priv->io_base + _REG(OSD2_VSC_CTRL0));
> -		writel_relaxed(0, priv->io_base + _REG(OSD2_HSC_CTRL0));
> -		writel_relaxed(0, priv->io_base + _REG(VIU_OSD2_DIMM_CTRL));
> -		writel_bits_relaxed(OSD_PATH_OSD_AXI_SEL_OSD2_AFBCD, 0,
> -				    priv->io_base + _REG(OSD_PATH_MISC_CTRL));
> -		writel_bits_relaxed(VIU_OSD1_MALI_UNPACK_EN |
> -				    OSD_MALI_ALPHA_DIV_EN |
> -				    OSD_MALI_ALPHA_DIV_CLK_GATE |
> -				    OSD_MALI_ALPHA_MAPPING, 0,
> -				    priv->io_base + _REG(VIU_OSD2_MALI_UNPACK_CTRL));

[Severity: Medium]
Should this G12A OSD2 hardware reset remain until OSD2 has pipeline block
support?  Because meson_plane_descs[] has no OSD2 blocks, removing these
writes leaves any bootloader OSD2 scaler, dimmer, AFBC mux, and Mali unpack
state uncleared on probe and resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D20
