Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6355606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SINNIflb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E2DE113720;
	Fri, 18 Dec 2026 14:14:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41B60113720
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:14:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD02461F09;
 Fri, 18 Dec 2026 14:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249551F000DB;
 Fri, 18 Dec 2026 14:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603262;
 bh=w+WZLgqXNoALk+qJUyuuKZj8JF3t0rHDPUUP6EmwdY8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SINNIflbX6P6+x/kRPKtruLPJ9nEpakTjRph8t57K8fpEpZp0fLFIrFra64a9bIFS
 nD+L7+HICxNa9CpkLEYXugcDiUGG4074VJxLLwtr0R5EnIZ932Z7baMS7WFSZJK/G+
 8EwY7Wb/7yvtVVIwIP5aTF9WasZZ7q0WcR/3QEaY6WpuSYusbBKUt2GS6OoCT+A3os
 ixKiLdb1LmBUswv8AF7XW5iXPh3UbYQ69WLQZrSGH0Vu62VQhfEGXFFWS42cCOOiR5
 dOQWdBFmt4ytFFTB6AJPdMy/LnQiyZzA/3+hTsQCggLfgfgTzKUDbab3VRtOGz1aTT
 TxQYJH0oqrSEg==
Message-ID: <sashiko-outbox-277882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/20] drm/meson: add video scaler block
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-16-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-16-f693ed1dc1d9@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:14:21 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/meson: divide-by-zero on sub-pixel source in
  meson_vd_scaler_setup()
- [High] drm/meson: swapped crop_left and crop_top in
  meson_vd_scaler_setup()
- [Medium] drm/meson: clipping underflow and off-by-one in
  meson_vd_scaler_setup()
- [Medium] drm/meson: interlaced clamping underflow in
  meson_vd_scaler_setup()
- [Medium] drm/meson: always-true AFBC horizontal scope check in
  meson_vd_scaler_setup()
- [Medium] drm/meson: RDMA deduplication overwrites vertical
  VPP_SCALE_COEF_IDX
- [Medium] drm/meson: meson_vd_scaler_setup() leaves stale scaler
  enabled on zero dst
- [Medium] drm/meson: meson_vd_scaler_setup() omits VD1_IF0 X1 and Y1
  window registers
- [Low] drm/meson: unconditional MIF and AFBC writes in
  meson_vd_scaler_setup()
- [Low] drm/meson: VD scaling filter setup omitted from
  meson_vd_scaler_init()
--

commit 7ac5a8177904bc8610b2a4d08ee3ac99e9366339
Author: Ao Xu <ao.xu@amlogic.com>

drm/meson: add video scaler block

This commit adds the video scaler VPU block implementation in
meson_video_scaler.c, providing init, enable, disable, and setup callbacks
for VD1 scaling and geometry registers.

> diff --git a/drivers/gpu/drm/meson/blocks/meson_video_scaler.c b/drivers/=
gpu/drm/meson/blocks/meson_video_scaler.c
> new file mode 100644
> index 0000000000000..248301ebdb493
> --- /dev/null
> +++ b/drivers/gpu/drm/meson/blocks/meson_video_scaler.c
> @@ -0,0 +1,324 @@

[ ... ]

> +static int meson_vd_scaler_init(struct meson_vpu_block *block,
> +				 struct meson_vpu_pipeline *pipe)
> +{
> +	/* The video scaler has no independent software resources. */
> +	return 0;
> +}

[Severity: Medium]
Should meson_vd_scaler_init() load the VD scaling filter coefficients
instead of leaving them in meson_osd_scaler_init()?

Currently meson_osd_scaler_init() calls
meson_vpp_write_vd_scaling_filter_coefs() twice into the same pending RDMA
buffer (vertical then horizontal), and that helper writes
VPP_SCALE_COEF_IDX via meson_rdma_write_register().  Because
meson_rdma_write_register() deduplicates by overwriting the existing entry
in-place, the horizontal index overwrites the vertical index 0, so
executing the RDMA buffer would write 66 values into the horizontal table
and leave vertical filter RAM unprogrammed.

This is currently masked by legacy meson_vpp_init(), which still writes
both tables directly.  Moving VD coefficient loading here and using
meson_rdma_append_register() for VPP_SCALE_COEF_IDX (and
VPP_OSD_SCALE_COEF_IDX in meson_osd_scaler.c) would avoid the overwrite.

[Severity: Low]
Does leaving meson_vd_scaler_init() as a stub contradict the commit
message?  The commit message says video scaling filter configuration is
moved into this block, but vpp_filter_coefs_bicubic and
meson_vpp_write_vd_scaling_filter_coefs() remain in meson_osd_scaler.c,
keeping VD filter setup coupled to the OSD scaler block.

[ ... ]

> +	w_in =3D fixed16_to_int(info->src_w);
> +	h_in =3D fixed16_to_int(info->src_h);
> +	crop_top =3D fixed16_to_int(info->src_y);
> +	crop_left =3D fixed16_to_int(info->src_x);
> +
> +	video_top =3D info->dst_y;
> +	video_left =3D info->dst_x;
> +	video_width =3D info->dst_w;
> +	video_height =3D info->dst_h;

[ ... ]

> +	if (!video_width || !video_height)
> +		return;

[Severity: Medium]
Does this early return leave stale video scaler state active in hardware
when userspace commits a plane with zero dst_w or dst_h?

meson_vpu_pipeline_rebuild_plane_mask() keeps a plane in block_mask
whenever plane_state->crtc and plane_state->fb are set without checking
plane_state->visible, so meson_vpu_pipeline_atomic_commit() skips
meson_vd_scaler_disable() and invokes meson_vd_scaler_setup() instead.
Returning here without clearing the scaler enable bits in VPP_SC_MISC
leaves the previous frame's scaler configuration latched.

> +	ratio_x =3D (w_in << 18) / video_width;
> +	ratio_y =3D (h_in << 18) / video_height;
> +
> +	if (ratio_x * video_width < (w_in << 18))
> +		ratio_x++;

[ ... ]

> +	start =3D video_top + video_height / 2 - ((h_in << 17) / ratio_y);
> +	end =3D (h_in << 18) / ratio_y + start - 1;

[Severity: High]
Can a sub-pixel source width or height trigger a divide-by-zero on ratio_y
(and ratio_x below)?

drm_atomic_plane_check() allows sub-pixel src_w/src_h (for example 0x8000
with dst =3D 2, which produces scale 0x4000 and passes
meson_overlay_atomic_check()), and fixed16_to_int() truncates that to 0.
That yields ratio_x =3D=3D 0 or ratio_y =3D=3D 0, causing a kernel divide-b=
y-zero
oops on 32-bit ARM or under CONFIG_UBSAN_DIV_ZERO, and unsigned underflow
in h_in - 1, w_in - 1, and (afbc_right / 32) - 1 even on ARM64.

Guarding against !w_in || !h_in || !ratio_x || !ratio_y here, or rejecting
sub-pixel dimensions in atomic check, would prevent this.

[ ... ]

> +	if (video_top < 0)
> +		temp_height =3D min_t(unsigned int,
> +				    video_top + video_height - 1,
> +				    crtc_height - 1);
> +	else
> +		temp_height =3D min_t(unsigned int,
> +				    video_top + video_height - 1,
> +				    crtc_height - 1) - video_top + 1;
> +
> +	temp =3D vd_start_lines + (temp_height * ratio_y >> 18);
> +	vd_end_lines =3D (temp <=3D (h_in - 1)) ? temp : (h_in - 1);

[Severity: Medium]
Are there off-by-one and signed-to-unsigned wraparound bugs here and in the
matching horizontal temp_width calculation below?

When video_top < 0 and the plane is partially visible, the if branch omits
the + 1 from the else branch, clipping the height by one line.

When a plane is completely off-screen (which reaches this function because
meson_vpu_pipeline_rebuild_plane_mask() does not check
plane_state->visible), a negative video_top + video_height - 1 wraps to a
large unsigned value in min_t(unsigned int, ...), and
video_top >=3D crtc_height produces a negative temp_height that wraps when
multiplied by unsigned ratio_y.  This leads to inverted bounds and unsigned
underflow in VPP_LINE_IN_LENGTH, VPP_PREBLEND_H_SIZE, VIU_VD1_FMT_W, and
the VPP_*SC_REGION* registers.

> +	vd_start_lines +=3D crop_left;
> +	vd_end_lines +=3D crop_left;

[Severity: High]
Are crop_left and crop_top swapped here and in the horizontal path below
(hd_start_lines +=3D crop_top)?

crop_left comes from info->src_x and crop_top from info->src_y.  Because
drm_atomic_plane_check() validates src_x against fb->width and src_y
against fb->height independently, asymmetric cropping corrupts the
displayed image and in AFBC mode programs out-of-bounds vertical fetch
ranges into AFBC_MIF_VER_SCOPE and AFBC_PIXEL_VER_SCOPE, causing the AFBC
DMA engine to read physical memory past the end of the GEM buffer.

[ ... ]

> +	if (interlace_mode) {
> +		start >>=3D 1;
> +		end >>=3D 1;
> +	}
> +
> +	vsc_startp =3D max_t(int, start,
> +			   max_t(int, 0, video_top));
> +	vsc_endp =3D min_t(int, end,
> +			 min_t(int, crtc_height - 1,
> +			       video_top + video_height - 1));

[Severity: Medium]
Should vsc_startp and vsc_endp be clamped before halving for interlaced
mode, or clamped against halved bounds?

Here start and end are shifted into field coordinates and then clamped
against unhalved full-frame video_top and crtc_height - 1.  On 1080i with
video_top =3D 600 and video_height =3D 400, that yields vsc_startp =3D 600 =
and
vsc_endp =3D 499, mispositioning the top edge and underflowing
vsc_endp - vsc_startp in VPP_VSC_REGION34_STARTP and VPP_VSC_REGION4_ENDP.

[ ... ]

> +	if (hd_start_lines > 0 || (hd_end_lines < w_in)) {
> +		afbc_left =3D 0;
> +		afbc_right =3D round_up(w_in, 32);
> +	} else {
> +		afbc_left =3D round_down(hd_start_lines, 32);
> +		afbc_right =3D round_up(hd_end_lines + 1, 32);
> +	}

[Severity: Medium]
Isn't this condition always true for w_in > 0, making the else branch dead
code and breaking horizontally cropped AFBC frames?

hd_end_lines is clamped to w_in - 1 before cropping is added, so either the
crop offset is 0 (hd_end_lines < w_in) or it is positive
(hd_start_lines > 0).  When horizontal cropping is used, taking the if
branch caps afbc_right at round_up(w_in, 32) instead of covering
hd_end_lines + 1, so AFBC_PIXEL_HOR_SCOPE selects pixels outside the
decoded AFBC_MIF_HOR_SCOPE and AFBC_SIZE_OUT region.

[ ... ]

> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_LUMA_X0,
> +				  VD_X_START(hd_start_lines) |
> +				  VD_X_END(hd_end_lines));
> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CHROMA_X0,
> +				  VD_X_START(hd_start_lines >> 1) |
> +				  VD_X_END(hd_end_lines >> 1));
> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_LUMA_Y0,
> +				  VD_Y_START(vd_start_lines) |
> +				  VD_Y_END(vd_end_lines));
> +	meson_rdma_write_register(rdma_channel, reg_offset + VD1_IF0_CHROMA_Y0,
> +				  VD_Y_START(vd_start_lines >> 1) |
> +				  VD_Y_END(vd_end_lines >> 1));

[Severity: Medium]
Is it safe to omit VD1_IF0_LUMA_X1, VD1_IF0_CHROMA_X1, VD1_IF0_LUMA_Y1,
and VD1_IF0_CHROMA_Y1?

The legacy path in meson_crtc_irq() mirrors the X0/Y0 values into those
four X1/Y1 registers on every VD1 commit, and no other block writes them.
If GX/G12A hardware selects the second field window during interlaced
scanout or from residual bootloader state, omitting them can cause
corrupted video readout or out-of-bounds DMA fetches.

> +	meson_rdma_write_register(rdma_channel, reg_offset + VIU_VD1_FMT_W,
> +			VD_H_WIDTH(hd_end_lines - hd_start_lines + 1) |
> +			VD_V_WIDTH(hd_end_lines/2 - hd_start_lines/2 + 1));
> +
> +	meson_rdma_write_register(rdma_channel, AFBC_VD_CFMT_W,
> +			AFBC_VD_H_WIDTH(afbc_right - afbc_left) |
> +			AFBC_VD_V_WIDTH(afbc_right / 2 - afbc_left / 2));
> +	meson_rdma_write_register(rdma_channel, AFBC_VD_CFMT_H,
> +				  AFBC_VD_HEIGHT((afbc_bottom - afbc_top) / 2));
> +	meson_rdma_write_register(rdma_channel, AFBC_SIZE_IN,
> +				AFBC_HSIZE_IN(afbc_right - afbc_left) |
> +				AFBC_VSIZE_IN(afbc_bottom_src - afbc_top_src));
> +	meson_rdma_write_register(rdma_channel, AFBC_SIZE_OUT,
> +				AFBC_HSIZE_OUT(afbc_right - afbc_left) |
> +				AFBC_VSIZE_OUT(afbc_bottom - afbc_top));
> +	meson_rdma_write_register(rdma_channel, AFBC_MIF_HOR_SCOPE,
> +				AFBC_MIF_BLK_BGN_H(afbc_left / 32) |
> +				AFBC_MIF_BLK_END_H((afbc_right / 32) - 1));
> +	meson_rdma_write_register(rdma_channel, AFBC_MIF_VER_SCOPE,
> +				AFBC_MIF_BLK_BGN_V(afbc_top / 4) |
> +				AFBC_MIF_BLK_END_V((afbc_bottom / 4) - 1));
> +	meson_rdma_write_register(rdma_channel, AFBC_PIXEL_HOR_SCOPE,
> +				AFBC_DEC_PIXEL_BGN_H(hd_start_lines - afbc_left) |
> +				AFBC_DEC_PIXEL_END_H(hd_end_lines - afbc_left));
> +	meson_rdma_write_register(rdma_channel, AFBC_PIXEL_VER_SCOPE,
> +				AFBC_DEC_PIXEL_BGN_V(vd_start_lines - afbc_top) |
> +				AFBC_DEC_PIXEL_END_V(vd_end_lines - afbc_top));

[Severity: Low]
Why does meson_vd_scaler_setup() program five VD1 MIF registers (using
block->variant->reg_offset) and unconditionally write eight AFBC geometry
registers on every commit?

The commit message says video scaling is kept independent from the MIF and
AFBC blocks, yet this couples the scaler's reg_offset to the G12A MIF VIU
offset and consumes eight unnecessary RDMA slots on linear non-AFBC frames
(unlike meson_vd_afbc_setup(), which skips AFBC register writes when AFBC
is disabled).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-meson-vpu-=
pipeline-v1-0-f693ed1dc1d9@amlogic.com?part=3D16
