Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212ED606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFvBwHHn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71B7E113718;
	Fri, 18 Dec 2026 14:05:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEE78113718
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:05:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 16F3F62164;
 Fri, 18 Dec 2026 14:05:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7124F1F000DE;
 Fri, 18 Dec 2026 14:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602703;
 bh=PeqUwVi7WuRUIlewVweBAp6NfkYkkMG+XhxkdPUDUrg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IFvBwHHnebDQU7AFHu2AgsE5tVUDnROFx7jkwoz2ULs5FS6Bu2rIUb/mBmx2lgxP8
 MyjggzW5ejt3E50oSUQAItns7SzxNVu0LejVK13N7hE480W+Z8dcshEYTBUBuEderE
 WkBpbyMY5WpiXsqnMig29C3p3SoNDXYwFlBLjwkYryKqLj421PSdrzm/e984vg8iJK
 b2An7Go1n4r1d5AMS5u8/KecPBm2v8F4rmiOdp9D8ijKtAoQAaUXBrwa9MGCvTHCCX
 xTWBRTtq+fRtMT5DOqy2ey0VYMaQZYu0lFA1fZwQcz3sRg1d334bpURK3jXAJzs/p8
 nzDRBSvOa8/FA==
Message-ID: <sashiko-outbox-277855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/20] drm/meson: add OSD MIF block
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-10-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-10-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:05:03 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/meson: meson_osd_mif_init() RDMA init writes are discarded
  unflushed
- [High] drm/meson: uninitialized osd1_blk0_cfg[0] used in
  meson_osd_mif_setup()
- [High] drm/meson: meson_osd_mif_setup() omits OSD_OUTPUT_COLOR_RGB on
  GXBB
- [High] drm/meson: GXM AFBCD omits pixel format bits in
  meson_osd_mif_setup()
- [High] drm/meson: OSD_DPATH_MALI_AFBCD never cleared on GXM linear
  scanout
- [High] drm/meson: canvas double-buffer race in meson_osd_mif_setup()
  with RDMA
- [Medium] drm/meson: meson_osd_mif_setup() shifts integer src_y with
  fixed16_to_int()
- [Medium] drm/meson: meson_osd_mif_setup() drops pixel_blend and
  RGB888/RGB565 alpha
- [Medium] drm/meson: meson_osd_mif_setup() zeroes shared G12A-only
  OSD_PATH_MISC_CTRL
- [Medium] drm/meson: meson_osd_mif_init() hardcodes G12A FIFO and AFBCD
  registers
- [Medium] drm/meson: OSD canvases freed in meson_osd_mif_fini() before
  RDMA stop
- [Low] drm/meson: meson_osd_mif_setup() checks AFBC via bitwise AND not
  drm_is_afbc()
--

commit caec593a4dd1c7735154bc13658a46b8ea678827
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add OSD MIF block

This commit introduces the OSD memory interface (MIF) block, moving OSD1
MIF initialization, enable, disable, and per-frame setup into a dedicated
meson_vpu_block_ops implementation.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_osd_mif.c b/drivers/gpu/d=
rm/meson/blocks/meson_osd_mif.c
> new file mode 100644
> index 0000000000000..5d9c747d0b956
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_osd_mif.c

[ ... ]

> +	reg =3D VIU_OSD_DDR_PRIORITY_URGENT | VIU_OSD_FIFO_DEPTH_VAL(32) |
> +		VIU_OSD_WORDS_PER_BURST(4) | VIU_OSD_FIFO_LIMITS(2);
> +
> +	reg |=3D (VIU_OSD_BURST_LENGTH_32 | VIU_OSD_HOLD_FIFO_LINES(31));
> +
> +	/* Disable OSDs, Enable in setup*/
> +	meson_rdma_write_register_bits(channel, VIU_OSD1_OSD_BLK_ENABLE |
> +				       VIU_OSD1_OSD_ENABLE, 0,
> +				       VIU_OSD1_CTRL_STAT);
> +	meson_rdma_write_register(channel, VIU_OSD1_FIFO_CTRL_STAT, reg);
> +	/* Set OSD alpha replace value */
> +	meson_rdma_write_register_bits(channel, 0xff << OSD_REPLACE_SHIFT,
> +				       0xff << OSD_REPLACE_SHIFT,
> +				       VIU_OSD1_CTRL_STAT2);
> +
> +
> +	/* Disable AFBCD path for OSD1 */
> +	meson_rdma_write_register_bits(channel, OSD_PATH_OSD_AXI_SEL_OSD1_AFBCD,
> +				       0, OSD_PATH_MISC_CTRL);
> +
> +	/* Disable AFBCD unpack */
> +	meson_rdma_write_register_bits(channel, VIU_OSD1_MALI_UNPACK_EN, 0,
> +				       VIU_OSD1_MALI_UNPACK_CTRL);

[Severity: High]
Are all five register writes in meson_osd_mif_init() silently discarded bef=
ore
reaching hardware?

meson_rdma_write_register() and meson_rdma_write_register_bits() only stage
entries into ch->buf[ch->pending], and meson_vpu_pipeline_init_block() never
starts or submits the RDMA channel.  On the first atomic commit,
meson_vpu_pipeline_atomic_commit() calls meson_rdma_start(), which resets t=
he
pending buffer and wipes out every staged init write.  Should these
initialization registers be written directly via MMIO or flushed before
returning?

[Severity: Medium]
Should meson_osd_mif_init() gate the G12A FIFO settings and AFBCD registers=
 on
CAP_OSD_AFBCD_G12A?

meson_osd_mif_ops is shared across GXBB, GXL, GXM, and G12A-family pipeline=
s,
so unconditionally setting VIU_OSD_BURST_LENGTH_32 and
VIU_OSD_HOLD_FIFO_LINES(31) halves the DDR burst length on GXBB/GXL/GXM and
reintroduces the vertical offset regression fixed by 3b754ed6d1cd ("drm/mes=
on:
Reduce the FIFO lines held when AFBC is not used").  OSD_PATH_MISC_CTRL and
VIU_OSD1_MALI_UNPACK_CTRL are also G12A-only registers and are read directly
from MMIO by meson_rdma_write_register_bits() on non-G12A SoCs.

[ ... ]

> +static void meson_osd_mif_fini(struct meson_vpu_block *block)
> +{
> +	struct meson_vpu_pipeline *pipe =3D block->pipeline;
> +
> +	meson_free_canvases(pipe->canvas, pipe->canvas_osd, OSD_CANVAS_NUM);
> +}

[Severity: Medium]
Can meson_osd_mif_fini() return pipe->canvas_osd[] to the shared canvas pool
while the RDMA channel is still active?

During driver unbind, meson_vpu_pipeline_destroy() calls fini_block() on all
blocks before calling meson_rdma_channel_unregister() to stop RDMA and
synchronize its IRQ.  Another media consumer can reallocate and reprogram
those canvas IDs while an armed VSYNC-triggered RDMA transfer or active OSD1
scanout still references them.

[ ... ]

> +	if ((block->variant->caps & BIT(CAP_OSD_AFBCD)) &&
> +	    (fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS)))
> +		osd1_afbcd =3D true;
> +	else
> +		osd1_afbcd =3D false;

[Severity: Low]
Should this check use drm_is_afbc(fb->modifier) instead of a bitwise AND?

A DRM format modifier encodes vendor and type IDs in the upper bits, so
bitwise AND matches any non-AFBC modifier that happens to share a single bit
with DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS).

[ ... ]

> +	if (osd1_afbcd) {
> +		if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A)) {
> +			osd1_ctrl_stat2 |=3D OSD_PENDING_STAT_CLEAN;
> +			osd1_ctrl_stat |=3D VIU_OSD1_CFG_SYN_EN | OSD_MEM_LINEAR_ADDR;
> +			osd_blk_mode =3D meson_g12a_afbcd_fmt_to_blk_mode(fb->format->format);
> +			osd1_blk0_cfg[0] |=3D OSD_ENDIANNESS_BE | OSD_MALI_SRC_EN | osd_blk_m=
ode;
> +			osd1_blk1_cfg4 =3D MESON_G12A_AFBCD_OUT_ADDR;
> +			osd1_blk2_cfg4 =3D meson_g12a_afbcd_line_stride(fb);
> +		} else if (block->variant->caps & BIT(CAP_OSD_AFBCD_GXM)) {
> +			osd1_ctrl_stat2 |=3D OSD_DPATH_MALI_AFBCD;
> +			osd1_blk0_cfg[0] |=3D OSD_ENDIANNESS_LE;
> +		}

[Severity: High]
Is osd1_blk0_cfg[0] uninitialized on the AFBCD paths?

osd1_blk0_cfg is declared on the stack without initialization, and both the
G12A and GXM branches OR bits into osd1_blk0_cfg[0] before writing it to
VIU_OSD1_BLK0_CFG_W0.  This writes stack garbage into the RDMA buffer and
corrupts OSD1 control bits (such as endianness, canvas selector, and color
matrix) on every AFBC frame.

> +	} else {
> +		/*0: canvas_addr;1:linear_addr[for mali-afbc-mode]*/
> +		/* if afbc_en is 0, set 0 */
> +		canvas_id_osd1 =3D  pipe->canvas_osd[pipe->osd_front_idx];
> +		osd1_blk0_cfg[0] =3D canvas_id_osd1 << OSD_CANVAS_SEL;
> +		osd1_blk0_cfg[0] |=3D OSD_ENDIANNESS_LE;
> +
> +		meson_canvas_config(pipe->canvas, canvas_id_osd1,
> +				    plane_info->phy_addr, fb->pitches[0],
> +				    fb->height, MESON_CANVAS_WRAP_NONE,
> +				    MESON_CANVAS_BLKMODE_LINEAR, 0);
> +		pipe->osd_front_idx ^=3D 1;

[Severity: High]
Can meson_osd_mif_setup() overwrite the live hardware-active canvas LUT ent=
ry
mid-frame when RDMA is still running?

meson_crtc_irq() completes flip_done on VSYNC without waiting for
meson_rdma_irq() to move the RDMA channel back to RDMA_IDLE.  Because
meson_vpu_pipeline_atomic_commit() ignores -EBUSY from meson_rdma_start() a=
nd
meson_rdma_channel_config(), a commit that arrives while RDMA is still runn=
ing
still toggles pipe->osd_front_idx even though its canvas switch is dropped:

CPU0 (atomic commit)              CPU1 (IRQ)
--------------------              ----------
Commit N:
  meson_crtc_atomic_flush()
    meson_crtc_pipeline_commit()
      meson_rdma_channel_config()
      /* ch->state =3D RDMA_RUNNING */
                                  meson_crtc_irq() (VSYNC)
                                    drm_crtc_send_vblank_event()
                                    /* completes flip_done */
Commit N+1:
  meson_vpu_pipeline_atomic_commit()
    meson_rdma_start() -> -EBUSY
    meson_osd_mif_setup()
      meson_canvas_config(canvas[1])
      osd_front_idx ^=3D 1  /* -> 0 */
    meson_rdma_channel_config() -> -EBUSY
                                  meson_rdma_irq()
                                    /* ch->state =3D RDMA_IDLE */
Commit N+2:
  meson_osd_mif_setup()
    meson_canvas_config(canvas[0])  <-- overwrites live scanout canvas

Because Commit N+1 was dropped, hardware is still scanning out canvas[0] wh=
en
Commit N+2 reprograms it via direct MMIO, corrupting the active frame.

> +		if (block->variant->caps & BIT(CAP_OSD_AFBCD_G12A))
> +			osd1_ctrl_stat &=3D ~(OSD_MEM_LINEAR_ADDR);
> +	}

[Severity: High]
Does the linear branch forget to clear OSD_DPATH_MALI_AFBCD on GXM?

osd1_ctrl_stat2 is read-modify-written from VIU_OSD1_CTRL_STAT2, so once a =
GXM
AFBC frame sets OSD_DPATH_MALI_AFBCD, every subsequent linear framebuffer
remains routed to the AFBCD data path instead of the linear canvas path.

> +	switch (fb->format->format) {
> +	case DRM_FORMAT_XRGB8888:
> +	case DRM_FORMAT_XBGR8888:
> +		/* For XRGB, replace the pixel's alpha by 0xFF */
> +		osd1_ctrl_stat2 |=3D OSD_REPLACE_EN;
> +		break;
> +	case DRM_FORMAT_ARGB8888:
> +	case DRM_FORMAT_ABGR8888:
> +		/* For ARGB, use the pixel's alpha */
> +		osd1_ctrl_stat2 &=3D ~OSD_REPLACE_EN;
> +		break;
> +	}

[Severity: Medium]
Does this switch drop DRM_MODE_BLEND_PIXEL_NONE handling and leave
OSD_REPLACE_EN stale for RGB888 and RGB565?

Unlike the baseline check on !fb->format->has_alpha || pixel_blend_mode =3D=
=3D
DRM_MODE_BLEND_PIXEL_NONE, this ignores plane_info->pixel_blend on
ARGB8888/ABGR8888 and leaves OSD_REPLACE_EN in whatever state the previous
frame left it when switching to RGB888 or RGB565.

[ ... ]

> +	if (!osd1_afbcd) {
> +		switch (fb->format->format) {
> +		case DRM_FORMAT_XRGB8888:
> +		case DRM_FORMAT_ARGB8888:
> +			osd1_blk0_cfg[0] |=3D OSD_BLK_MODE_32 |
> +					    OSD_COLOR_MATRIX_32_ARGB;
> +			break;
> +		case DRM_FORMAT_XBGR8888:
> +		case DRM_FORMAT_ABGR8888:
> +			osd1_blk0_cfg[0] |=3D OSD_BLK_MODE_32 |
> +					    OSD_COLOR_MATRIX_32_ABGR;
> +			break;
> +		case DRM_FORMAT_RGB888:
> +			osd1_blk0_cfg[0] |=3D OSD_BLK_MODE_24 |
> +					    OSD_COLOR_MATRIX_24_RGB;
> +			break;
> +		case DRM_FORMAT_RGB565:
> +			osd1_blk0_cfg[0] |=3D OSD_BLK_MODE_16 |
> +					    OSD_COLOR_MATRIX_16_RGB565;
> +			break;
> +		}
> +	}

[Severity: High]
Does guarding this format switch with if (!osd1_afbcd) omit OSD_BLK_MODE_* =
and
OSD_COLOR_MATRIX_* on GXM AFBC frames?

Only G12A AFBCD uses OSD_MALI_SRC_EN and meson_g12a_afbcd_fmt_to_blk_mode().
On GXM, VIU_OSD1_BLK0_CFG_W0 still needs the standard block mode and color
matrix bits when scanning out AFBC buffers, so skipping this switch corrupts
AFBC output on GXM.

[Severity: High]
Is OSD_OUTPUT_COLOR_RGB missing from osd1_blk0_cfg[0] on GXBB?

GXBB lacks the GXL/GXM 10-bit HDR matrix and G12A wrapper matrix, so it rel=
ies
on OSD_OUTPUT_COLOR_RGB in VIU_OSD1_BLK0_CFG_W0 to select the built-in RGB2=
YUV
converter.  Leaving it cleared breaks OSD1 color output on every GXBB frame.

> +	osd1_blk0_cfg[1] =3D ((plane_info->src_x +
> +				plane_info->src_w - 1) << 16) |
> +				plane_info->src_x;
> +	osd1_blk0_cfg[2] =3D ((plane_info->src_y +
> +				plane_info->src_h) - 1) << 16 |
> +				fixed16_to_int(plane_info->src_y);

[Severity: Medium]
Does fixed16_to_int(plane_info->src_y) shift an already-integer src_y right=
 by
16 a second time?

plane_info->src_y is already converted to integer pixels in
meson_plane_atomic_check() (and used unshifted in the upper 16 bits on the
preceding line), so fixed16_to_int() forces y_start to 0 and breaks vertical
source cropping and panning.

[ ... ]

> +	if (!osd1_afbcd)
> +		meson_rdma_write_register(channel, OSD_PATH_MISC_CTRL, 0);

[Severity: Medium]
Should this clear only OSD_PATH_OSD_AXI_SEL_OSD1_AFBCD and be guarded by
CAP_OSD_AFBCD_G12A?

Writing 0 to the entire OSD_PATH_MISC_CTRL register clobbers the shared
OSD2/OSD3 AFBCD AXI select bits on G12A+ and writes a G12A-only register on
GXBB, GXL, and GXM on every linear commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D10
