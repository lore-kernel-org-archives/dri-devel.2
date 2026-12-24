Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCEB606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Syf0dMDv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9642F10F2EF;
	Thu, 24 Dec 2026 06:20:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A76DE10F2EE
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:20:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E48786135E;
 Thu, 24 Dec 2026 06:20:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2651C1F000D9;
 Thu, 24 Dec 2026 06:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093230;
 bh=tjhi2exawW6t7wIFRBMFtCBJNCaMTZUcGTYn7V08ZRE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Syf0dMDvGm2z1xgZNQrK0i5bEpr8+oUuizcL00G1RU/oKabysf9VTPRck/LrLarql
 HeSpDetcngVdEHA8ShlEb1YkZzvuAnoGwQ52zRlzgLAUnPzFkLkWCO4Md9uctEE8DH
 FplB1mydVnlQrqi9RmA/br9KDMkeiA7+qa0ubGdHQ8ZwZv44NzTBh7u35AD/WL2nEG
 eVD+UJhNbtPDbd+T0EQEEMGjz0xm2Rg7u3KvInBwMGt+FyT/ZuOAHupUoelZGJd6WB
 11iVlqQvys6HXYSHundVG5Y1RGaY68DycMfkuoLTTa3tZeclK3EwNoEhIfeajWnnH0
 wnD/HRaimrr8g==
Message-ID: <sashiko-outbox-286929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/25] drm/msm/dcp: Add DCP planes
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-13-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-13-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:20:29 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 23 potential
issues to consider:
- [Critical] drm/msm/dcp: unlocked plane->state UAF and pipe race in
  dcp_plane_pipe_busy()
- [High] drm/msm/dcp: missing dcp_plane_state.h include breaks
  dcp_crtc.c build
- [High] drm/msm/dcp: missing old HFI pipe detach in
  dcp_plane_atomic_update()
- [High] drm/msm/dcp: out-of-order and stale pipe detach in
  dcp_plane_atomic_disable()
- [High] drm/msm/dcp: 90/270 rotation ignored in plane scaling and perf
  calculations
- [High] drm/msm/dcp: dcp_hfi_scale_alpha() left-shifts 16-bit alpha on
  8-bpc displays
- [High] drm/msm/dcp: stale plane visibility used during HFI pipe
  assignment
- [High] drm/msm/dcp: divide-by-zero on zero vblank mode in
  dcp_plane_calc_bw()
- [Medium] drm/msm/dcp: stale bandwidth/clock vote when all planes on
  active CRTC hide
- [Medium] drm/msm/dcp: missing mode scanout clock floor in
  dcp_crtc_aggregate_bw()
- [Medium] drm/msm/dcp: greedy VIG-first pipe allocation starves
  YUV/scaled planes
- [Medium] drm/msm/dcp: dcp_plane_atomic_create_state() returns NULL on
  OOM
- [Medium] drm/msm/dcp: unratelimited drm_err() in
  dcp_plane_atomic_check()
- [Medium] drm/msm/dcp: plane HFI commits lack commit_pm_active and
  active CRTC guards
- [Medium] drm/msm/dcp: sub-pixel RGB source size truncates to zero in
  HFI SRC_ROI
- [Medium] drm/msm/dcp: under-calculated YUV and downscaled BW in
  dcp_plane_calc_bw()
- [Medium] drm/msm/dcp: blocking HFI sync wait per disabled plane in
  atomic commit
- [Medium] drm/msm/dcp: non-alpha formats not forced opaque in dcp_plane
  HFI props
- [Medium] drm/msm/dcp: missing UBWC plane address/stride handling in
  HFI packet
- [Medium] drm/msm/dcp: HFI ATTACH_LAYER packed after SRC_ROI and
  DEST_ROI
- [Low] drm/msm/dcp: IS_ERR() used on NULL-returning
  drm_atomic_get_new_crtc_state()
- [Low] drm/msm/dcp: ignored property creation errors in
  dcp_plane_init()
- [Low] drm/msm/dcp: negative fps sign-extension and u64 overflow in
  perf calc
--

commit 4b935f359df3d6f75ae1294fe227d0b388dc89e9
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP planes

This commit adds DRM plane support for DCP, including format and scaling
validation, firmware pipe assignment, framebuffer preparation, bandwidth
and clock calculation, atomic state handling, and HFI property packet
submission.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp=
/dcp_crtc.c
> index 81ee894e54df8..8a03dca280376 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> @@ -84,6 +84,36 @@ dcp_crtc_atomic_create_state(struct drm_crtc *crtc)
>  	return &cstate->base;
>  }
> =20
> +static void dcp_crtc_aggregate_bw(struct drm_crtc_state *crtc_state,
> +				  bool enable)
> +{
> +	struct dcp_crtc_state *cstate =3D to_dcp_crtc_state(crtc_state);
> +	struct drm_plane *plane;
> +	const struct drm_plane_state *pstate;
> +
> +	cstate->dram_ib  =3D 0;
> +	cstate->dram_ab  =3D 0;
> +	cstate->llcc_ib  =3D 0;
> +	cstate->llcc_ab  =3D 0;
> +	cstate->core_clk =3D 0;
> +
> +	if (!enable)
> +		return;
> +
> +	drm_atomic_crtc_state_for_each_plane_state(plane, pstate, crtc_state) {
> +		if (!pstate->visible)
> +			continue;
> +
> +		const struct dcp_plane_state *dcp_pstate =3D to_dcp_plane_state(pstate=
);

[Severity: High]
Does dcp_crtc.c fail to build at this commit when CONFIG_DRM_MSM_DCP is
enabled?  None of the headers included by dcp_crtc.c pull in
dcp_plane_state.h, so to_dcp_plane_state() and struct dcp_plane_state are
undeclared here.  The missing include is only added later in commit
"drm/msm/dcp: Integrate the DSI bridge with KMS", which breaks git bisect
across the intermediate patches.

> +
> +		cstate->dram_ib  =3D max(cstate->dram_ib, dcp_pstate->fetch_bw);
> +		cstate->dram_ab +=3D dcp_pstate->fetch_bw;
> +		cstate->llcc_ib  =3D max(cstate->llcc_ib, dcp_pstate->fetch_bw);
> +		cstate->llcc_ab +=3D dcp_pstate->fetch_bw;
> +		cstate->core_clk =3D max(cstate->core_clk, dcp_pstate->clk);

[Severity: Medium]
Should cstate->core_clk start from the CRTC mode scanout clock floor rather
than 0?  dcp_plane_calc_clk() scales with plane dst_w, so when an active
CRTC displays only partial-screen planes (such as a small overlay or
cursor), cstate->core_clk under-votes the MDP core clock compared to the
full mode->hdisplay scanout rate, risking display underruns.  Compare
_dpu_core_perf_calc_clk(), which initializes mode_clk from
(u64)mode->vtotal * mode->hdisplay * drm_mode_vrefresh(mode).

> +	}
> +}

[Severity: Medium]
When an active CRTC transitions from visible planes to zero visible planes,
does firmware retain the previous frame's bandwidth and clock votes?
dcp_crtc_aggregate_bw() resets all fields to 0, but dcp_crtc_atomic_begin()
gates dcp_hfi_crtc_set_bw() on (cstate->core_clk > 0 || cstate->dram_ib > 0)
and therefore skips sending the zero vote, leaving the old votes pinned
until a visible plane is committed or the CRTC is disabled.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane.c b/drivers/gpu/drm/msm/dc=
p/dcp_plane.c
> new file mode 100644
> index 0000000000000..ff6ce28d61c8b
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_plane.c

[ ... ]

> +static bool dcp_plane_pipe_busy(struct drm_atomic_commit *state,
> +				struct drm_plane *self, u32 pipe_id)
> +{
> +	struct drm_plane *plane;
> +	struct drm_plane_state *plane_state;
> +	struct drm_plane *iter_plane;
> +	struct drm_plane_state *new_plane_state;
> +	int i;
> +
> +	drm_for_each_plane(plane, state->dev) {
> +		if (plane =3D=3D self)
> +			continue;
> +
> +		plane_state =3D plane->state;
> +		for_each_new_plane_in_state(state, iter_plane, new_plane_state, i) {
> +			if (iter_plane =3D=3D plane) {
> +				plane_state =3D new_plane_state;
> +				break;
> +			}
> +		}
> +
> +		if (plane_state && plane_state->crtc && plane_state->visible &&
> +		    to_dcp_plane_state(plane_state)->hfi_pipe_id =3D=3D pipe_id)
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Critical]
Can reading plane->state for planes not in the current atomic state cause a
use-after-free and double pipe assignment?

During atomic_check, DRM only locks plane->mutex for planes included in
state.  A concurrent commit on another plane (such as an unbound overlay or
a plane on another CRTC) can swap and free that plane's state while
dcp_plane_pipe_busy() dereferences it without holding plane->mutex:

CPU0 (Commit A on CRTC 0)         CPU1 (Commit B on plane_B)
dcp_plane_atomic_check()
  dcp_plane_pipe_busy()
    plane_state =3D plane_B->state
                                  drm_atomic_helper_swap_state()
                                  ...
                                  dcp_plane_atomic_destroy_state()
                                    kfree(old_plane_state)
    plane_state->crtc  <-- use-after-free

On multi-CRTC configurations, two concurrent commits on different CRTCs
also hold disjoint locks and can both see the same VIG or DMA pipe as free
in dcp_plane_assign_pipe(), assigning the same physical HFI pipe to two
active CRTCs.  Tracking device-wide HFI pipe ownership in a drm_private_obj
protected by its drm_modeset_lock would serialize both.

> +
> +static u32 dcp_plane_assign_pipe(struct dcp_dpu_kms *dcp_kms,
> +				 struct drm_atomic_commit *state,
> +				 struct drm_plane *plane,
> +				 struct dcp_plane_state *pstate,
> +				 bool yuv, bool scaling)
> +{
> +	const struct dcp_caps *caps =3D dcp_kms->caps;
> +	u32 i, pipe_id;
> +
> +	/* YUV scanout requires a VIG pipe with the CSC path. */
> +	if (dcp_plane_hfi_pipe_valid(dcp_kms, pstate->hfi_pipe_id) &&
> +	    (!yuv || dcp_plane_pipe_is_vig(caps, pstate->hfi_pipe_id)) &&
> +	    (!scaling || dcp_plane_pipe_is_vig(caps, pstate->hfi_pipe_id)) &&
> +	    !dcp_plane_pipe_busy(state, plane, pstate->hfi_pipe_id))
> +		return pstate->hfi_pipe_id;
> +
> +	/*
> +	 * R1/virtual pipes are intentionally not allocated as independent
> +	 * planes yet. They require transactional physical-pipe/R1 ownership
> +	 * and multirect programming, which will be added with the resource
> +	 * manager.
> +	 */
> +	for (i =3D 0; i < caps->num_vig_pipes; i++) {
> +		pipe_id =3D caps->vig_pipe_ids[i];
> +		if (!dcp_plane_pipe_busy(state, plane, pipe_id))
> +			return pipe_id;
> +	}
> +
> +	if (yuv || scaling)
> +		return U32_MAX;
> +
> +	for (i =3D 0; i < caps->num_dma_pipes; i++) {
> +		pipe_id =3D caps->dma_pipe_ids[i];
> +		if (!dcp_plane_pipe_busy(state, plane, pipe_id))
> +			return pipe_id;
> +	}
> +
> +	return U32_MAX;
> +}

[Severity: Medium]
Does searching vig_pipe_ids[] before dma_pipe_ids[] for unscaled RGB planes
starve YUV and scaled planes?  Because planes start with hfi_pipe_id set to
U32_MAX, initial unscaled RGB planes grab and indefinitely retain all VIG
pipes while DMA pipes remain idle, causing later YUV or scaled overlay
planes to fail atomic_check with -ENOSPC.  Unscaled RGB planes should
prefer DMA pipes first.

[ ... ]

> +static u32 dcp_hfi_scale_alpha(const struct drm_plane_state *state, u32 =
alpha)
> +{
> +	if (to_dcp_crtc_state(state->crtc->state)->topology_bits_per_component =
>=3D 10)
> +		return alpha;
> +
> +	return alpha << 8;
> +}

[Severity: High]
Should the 8-bpc branch shift right instead of left?  DRM plane alpha and
dcp_compute_bg_alpha() are 16-bit values in [0, 0xffff], so on the default
8-bpc topology (topology_bits_per_component =3D=3D 8) alpha << 8 overflows =
16
bits and zeroes the low byte (0x00ffff00 for opaque alpha), corrupting
HFI_PROPERTY_LAYER_ALPHA and HFI_PROPERTY_LAYER_BG_ALPHA on every plane
commit.

> +
> +static u64 dcp_plane_calc_bw(u32 bpp,
> +			     const struct drm_display_mode *mode,
> +			     const struct drm_rect *src,
> +			     const struct drm_rect *dst)
> +{
> +	int src_w =3D drm_rect_width(src) >> 16;
> +	int src_h =3D drm_rect_height(src) >> 16;
> +	int dst_h =3D drm_rect_height(dst);
> +	int fps   =3D drm_mode_vrefresh(mode);
> +	int vbp   =3D mode->vtotal - mode->vsync_end;
> +	int vpw   =3D mode->vsync_end - mode->vsync_start;
> +	int vfp   =3D mode->vsync_start - mode->vdisplay;
> +	u32 hw_latency =3D 25;
> +	u64 scale_factor =3D (src_h > dst_h) ? mult_frac(src_h, 1, dst_h) : 1;
> +	u64 plane_bw, prefill_bw;
> +
> +	plane_bw =3D (u64)src_w * mode->vtotal * fps * bpp * scale_factor;
> +	prefill_bw =3D plane_bw * hw_latency;
> +
> +	if ((vbp + vpw) > hw_latency)
> +		do_div(prefill_bw, (vbp + vpw));
> +	else if ((vbp + vpw + vfp) < hw_latency)
> +		do_div(prefill_bw, (vbp + vpw + vfp));
> +	else
> +		do_div(prefill_bw, hw_latency);

[Severity: High]
Can do_div(prefill_bw, (vbp + vpw + vfp)) divide by zero?
drm_mode_validate_basic() and dcp_crtc_mode_valid() both allow a mode with
vdisplay =3D=3D vsync_start =3D=3D vsync_end =3D=3D vtotal, where vbp + vpw=
 + vfp is 0
and the else-if branch triggers a kernel divide-by-zero exception or UBSAN
fault.

> +
> +	/* HFI DRAM/LLCC votes are expressed in Kbps. */
> +	return div_u64(max(plane_bw, prefill_bw), 1000);
> +}

[ ... ]

> +void dcp_plane_calc_perf(const struct drm_plane_state *state,
> +			 const struct drm_display_mode *mode,
> +			 struct dcp_plane_perf *perf)
> +{
> +	struct drm_rect src, dst;
> +	u32 bpp;
> +
> +	memset(perf, 0, sizeof(*perf));
> +
> +	if (!state || !state->visible || !state->fb || !mode || !mode->clock ||
> +	    !drm_mode_vrefresh(mode))
> +		return;

[Severity: Low]
Can drm_mode_vrefresh(mode) return a negative int on extreme synthetic
modes where the result overflows 32-bit signed int?  Checking
drm_mode_vrefresh(mode) <=3D 0 instead of !drm_mode_vrefresh(mode) avoids
sign-extending a negative fps into u64 inside dcp_plane_calc_bw() and
dcp_plane_calc_clk().  Unchecked multiplications (plane_bw * hw_latency,
clk *=3D src_h) and summation in dcp_crtc_aggregate_bw() can also wrap u64 =
on
synthetic modes.

> +
> +	src =3D drm_plane_state_src(state);
> +	dst =3D drm_plane_state_dest(state);
> +	bpp =3D drm_format_info_bpp(state->fb->format, 0);

[Severity: Medium]
Does querying only plane 0 bpp under-calculate bandwidth for multi-planar
YUV formats?  For 4:2:0 formats (NV12, NV21, P010, YUV420, YVU420), plane 0
omits the chroma planes and under-votes DRAM/LLCC bandwidth by 33%.

In dcp_plane_calc_bw(), scale_factor =3D mult_frac(src_h, 1, dst_h) also
truncates fractional vertical downscale ratios (such as 1080p to 720p) to
an integer floor, under-voting bandwidth by up to nearly 50%; multiplying
before dividing like dcp_plane_calc_clk() avoids this.  It is also worth
confirming that DCP firmware expects Kbps (bits/sec / 1000) rather than
DPU's kBps (bytes/sec / 1000).

[ ... ]

> +static int dcp_plane_build_one_hfi_props_packet(struct dcp_plane_state *=
pstate,
> +						const struct drm_plane_state *state,
> +						u32 session_id, u32 packet_id,
> +						u8 *packet)
> +{

[ ... ]

> +	hfi_rotation =3D dcp_drm_to_hfi_rotation(state->rotation);
> +	hfi_blend_op =3D dcp_drm_to_hfi_blend_op(state->pixel_blend_mode);
> +
> +	src_x =3D state->src_x >> 16;
> +	src_y =3D state->src_y >> 16;
> +	src_w =3D state->src_w >> 16;
> +	src_h =3D state->src_h >> 16;
> +	dst_x =3D state->crtc_x;
> +	dst_y =3D state->crtc_y;
> +	dst_w =3D state->crtc_w;
> +	dst_h =3D state->crtc_h;
> +
> +	hfi_alpha =3D dcp_hfi_scale_alpha(state, state->alpha);
> +	hfi_bg_alpha =3D dcp_hfi_scale_alpha(state,
> +					   dcp_compute_bg_alpha(state->pixel_blend_mode,
> +								state->alpha));

[Severity: Medium]
Should non-alpha formats (!fb->format->has_alpha, such as XRGB8888, RGB565,
and NV12) force DRM_MODE_BLEND_PIXEL_NONE here?  The default pixel blend
mode is DRM_MODE_BLEND_PREMULTI, so passing state->pixel_blend_mode
unchanged programs HFI_BLEND_OP_PREMULTIPLIED and an inverted bg_alpha
instead of HFI_BLEND_OP_OPAQUE with DRM_BLEND_ALPHA_OPAQUE - fg_alpha,
breaking composition when plane alpha is translucent or the unused X byte
is non-0xff.

> +
> +	for (i =3D 0; i < 4 && i < fb->format->num_planes; i++)
> +		pitches[i] =3D fb->pitches[i];
> +
> +	for (i =3D 0; i < HFI_MAX_PLANES && i < fb->format->num_planes; i++)
> +		fb_iova[i] =3D msm_framebuffer_iova(fb, i);

[Severity: Medium]
Does this handle DRM_FORMAT_MOD_QCOM_COMPRESSED (UBWC) buffer layouts
correctly?  msm_framebuffer_init() packs all UBWC metadata and bitstream
planes in bos[0] and explicitly leaves offsets[1] and pitches[1] unused and
unvalidated for UBWC YUV formats.  Copying fb->pitches[i] and
msm_framebuffer_iova(fb, i) linearly leaves metadata slots 2..3 zeroed and
forwards unvalidated plane 1 offset/pitch values for UBWC NV12 and P010.

> +
> +	num_props_ptr =3D p++;
> +
> +	p =3D prop_roi(p, HFI_PROPERTY_LAYER_SRC_ROI, lid,
> +		     src_x, src_y, src_w, src_h);
> +	num_props++;
> +
> +	p =3D prop_roi(p, HFI_PROPERTY_LAYER_DEST_ROI, lid,
> +		     dst_x, dst_y, dst_w, dst_h);
> +	num_props++;
> +
> +	p =3D prop_attach(p, lid);
> +	num_props++;

[Severity: Medium]
Should prop_attach() be packed before HFI_PROPERTY_LAYER_SRC_ROI and
HFI_PROPERTY_LAYER_DEST_ROI?  hfi_properties_display.h documents
HFI_PROPERTY_DISPLAY_ATTACH_LAYER as associating a layer before its
properties are programmed, so firmware that parses the property array
sequentially may reject or ignore the ROI properties on initial attach.

[ ... ]

> +static int dcp_plane_atomic_check(struct drm_plane *plane,
> +				  struct drm_atomic_commit *state)
> +{

[ ... ]

> +	if (!new_state->crtc)
> +		return 0;
> +
> +	crtc_state =3D drm_atomic_get_new_crtc_state(state, new_state->crtc);
> +	if (IS_ERR(crtc_state)) {
> +		ret =3D PTR_ERR(crtc_state);
> +		drm_err(plane->dev, "plane%u: failed to get CRTC state: %d\n",
> +			plane->base.id, ret);
> +		return ret;
> +	}

[Severity: Low]
drm_atomic_get_new_crtc_state() returns NULL rather than an ERR_PTR when
the CRTC is absent from state, so IS_ERR(crtc_state) is always false and
would not catch a NULL pointer.  Checking !crtc_state (or calling
drm_atomic_get_crtc_state()) fixes this.

Similarly, dcp_plane_assign_pipe() dereferences caps unconditionally right
after dcp_plane_hfi_pipe_valid() explicitly checks !dcp_kms->caps.

> +
> +	if (!new_state->fb)
> +		return 0;
> +
> +	scaling =3D new_state->src_w !=3D ((u32)new_state->crtc_w << 16) ||
> +			  new_state->src_h !=3D ((u32)new_state->crtc_h << 16);

[Severity: High]
Does this scaling check account for 90-degree and 270-degree rotation?
dcp_plane_init() advertises DRM_MODE_ROTATE_90 and DRM_MODE_ROTATE_270, but
src_w and src_h are compared to crtc_w and crtc_h without swapping
dimensions when drm_rotation_90_or_270(new_state->rotation) is set.  A 1:1
non-square rotated plane falsely requires a VIG pipe (failing with -ENOSPC
if only DMA pipes are free), while a scaled rotated plane with matching
unrotated dimensions can be assigned a DMA pipe and fail
drm_atomic_helper_check_plane_state() with -ERANGE.

dcp_plane_calc_perf() also passes unrotated source coordinates to
dcp_plane_calc_bw() and dcp_plane_calc_clk(), miscalculating bandwidth and
clock votes under 90/270 rotation.  In addition, dcp_plane_init() exposes
90/270 rotation on all planes without checking any pipe or format
inline-rotation constraints.

> +
> +	pstate->hfi_pipe_id =3D dcp_plane_assign_pipe(dcp_kms, state, plane,
> +						    pstate, new_state->fb->format->is_yuv,
> +						    scaling);
> +	if (pstate->hfi_pipe_id =3D=3D U32_MAX) {
> +		drm_err(plane->dev, "plane%u: no compatible HFI pipe available\n",
> +			plane->base.id);
> +		return -ENOSPC;
> +	}

[Severity: Medium]
Should the userspace validation rejections in dcp_plane_atomic_check() use
drm_dbg_atomic() instead of unratelimited drm_err()?  Routine
DRM_MODE_ATOMIC_TEST_ONLY overlay probing hits these paths (pipe
exhaustion, scaling, bounds, format, framebuffer size, pitch, and YUV
alignment) every frame and will flood the kernel log.  The unsupported
format path also logs a duplicate drm_err() immediately after an identical
drm_dbg_atomic().

> +
> +	if (dcp_plane_pipe_is_vig(dcp_kms->caps, pstate->hfi_pipe_id)) {
> +		min_scale =3D FRAC_16_16(1, DCP_MAX_UPSCALE_RATIO);
> +		max_scale =3D DCP_MAX_DOWNSCALE_RATIO << 16;
> +	}
> +
> +	ret =3D drm_atomic_helper_check_plane_state(new_state, crtc_state,
> +						  min_scale, max_scale,
> +						  true, true);

[Severity: High]
Can stale plane visibility cause spurious -ENOSPC failures during HFI pipe
assignment?

Three issues interact here:
- Returning early on !new_state->crtc or !new_state->fb leaves
  new_state->visible set to the duplicated old value (true), so a disabled
  plane retains visible =3D=3D true and its old hfi_pipe_id.
- dcp_plane_assign_pipe() runs before drm_atomic_helper_check_plane_state()
  computes visibility, so a plane clipped completely off-screen or attached
  to a disabled CRTC can fail with -ENOSPC when all compatible pipes are
  busy.
- drm_atomic_helper_check_planes() checks planes in ascending index order,
  so dcp_plane_pipe_busy() reads higher-indexed planes' unchecked old
  visible and hfi_pipe_id values, causing lower-indexed planes to see a
  freeing pipe as busy or steal a VIG pipe from a higher-indexed YUV plane
  becoming visible.

> +	if (ret) {
> +		drm_err(plane->dev, "plane%u: plane state check failed: %d\n",
> +			plane->base.id, ret);
> +		return ret;
> +	}
> +
> +	if (!new_state->visible)
> +		return 0;
> +	if (new_state->crtc_x < 0 || new_state->crtc_y < 0 ||
> +	    new_state->crtc_w <=3D 0 || new_state->crtc_h <=3D 0 ||
> +	    (u64)new_state->crtc_x + new_state->crtc_w >
> +			crtc_state->adjusted_mode.hdisplay ||
> +	    (u64)new_state->crtc_y + new_state->crtc_h >
> +			crtc_state->adjusted_mode.vdisplay) {

[ ... ]

> +	if (new_state->fb->format->is_yuv) {
> +		u32 src_x =3D src.x1 >> 16;
> +		u32 src_y =3D src.y1 >> 16;
> +		u32 src_w =3D drm_rect_width(&src) >> 16;
> +		u32 src_h =3D drm_rect_height(&src) >> 16;
> +
> +		if (src_w < 2 || src_h < 2) {

[Severity: Medium]
Can an RGB plane with a sub-pixel 16.16 source width or height (< 1.0 px)
pass atomic_check and program a zero-sized SRC_ROI?  Minimum integer source
size is only checked for YUV formats, so an RGB plane on a VIG pipe with
src_w =3D 0x8000 and crtc_w =3D 1 passes scaling checks, truncates to 0 in
dcp_plane_calc_bw() (producing a zero bandwidth vote), and packs a
zero-width HFI_PROPERTY_LAYER_SRC_ROI.

Separately, the bounds check above rejects partially off-screen planes
using unclipped crtc_x/y/w/h instead of programming the clipped
new_state->src and new_state->dst computed by
drm_atomic_helper_check_plane_state().

[ ... ]

> +static void dcp_plane_atomic_update(struct drm_plane *plane,
> +				    struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *new_state =3D
> +		drm_atomic_get_new_plane_state(state, plane);
> +	struct dcp_plane_state *pstate =3D to_dcp_plane_state(new_state);
> +	int ret;
> +
> +	drm_dbg_driver(plane->dev,
> +		       "plane%u: atomic_update visible=3D%d fb=3D%u pipe_id=3D%u\n",
> +		       plane->base.id, new_state->visible,
> +		       new_state->fb ? new_state->fb->base.id : 0,
> +		       pstate->hfi_pipe_id);
> +
> +	pstate->prop_pkt_size =3D 0;
> +
> +	if (!new_state->visible || !new_state->fb)
> +		return;
> +
> +	ret =3D dcp_plane_submit_update(plane, new_state);

[Severity: High]
Does dcp_plane_atomic_update() leak an attached HFI pipe when a plane stays
bound to a CRTC but becomes invisible, switches pipes, or migrates to
another CRTC?  DRM calls atomic_update rather than atomic_disable whenever
new_state->crtc is non-NULL, and dcp_plane_atomic_update() never inspects
old_state to detach old_pstate->hfi_pipe_id.  After the commit finishes,
dcp_plane_cleanup_fb() unpins and unmaps old_state->fb while the undetached
firmware pipe can still DMA-read it, risking SMMU faults or DMA
use-after-free.

[Severity: Medium]
Should dcp_plane_atomic_update() and dcp_plane_atomic_disable() check
dcp_kms->commit_pm_active, crtc->state->active, and cstate->hfi_error
before sending HFI commands?  When pm_runtime_resume_and_get() fails in
dcp_dpu_kms_enable_commit(), dcp_crtc_atomic_begin() aborts with -EIO, but
the plane callbacks only check dcp_crtc_get_session() and still transmit
HFI packets without runtime PM active.

> +	if (ret) {
> +		drm_err(plane->dev,
> +			"plane%u: HFI update failed: %d\n", plane->base.id, ret);
> +		dcp_plane_set_hfi_error(new_state, ret);
> +		return;
> +	}
> +}
> +
> +static void dcp_plane_atomic_disable(struct drm_plane *plane,
> +				     struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *old_state =3D
> +		drm_atomic_get_old_plane_state(state, plane);
> +	struct dcp_plane_state *pstate =3D to_dcp_plane_state(old_state);
> +	int ret;
> +
> +	drm_dbg_driver(plane->dev,
> +		       "plane%u: atomic_disable pipe_id=3D%u\n",
> +		       plane->base.id, pstate->hfi_pipe_id);
> +
> +	ret =3D dcp_plane_submit_disable(plane, old_state);

[Severity: High]
Can dcp_plane_atomic_disable() tear down a pipe that was just assigned to
another plane?

dcp_plane_pipe_busy() only checks new_plane_state, so a lower-index plane B
can reuse a pipe released by a higher-index disabling plane A in the same
atomic commit.  Because drm_atomic_helper_commit_planes() iterates in
ascending plane-index order, plane B attaches the pipe first and plane A's
dcp_plane_atomic_disable() then sends HFI_PROPERTY_DISPLAY_DETACH_LAYER for
the same pipe.  Additionally, dcp_plane_atomic_disable() detaches
unconditionally without checking old_state->visible, so disabling a
previously invisible plane can detach a pipe already claimed by another
plane.

[Severity: Medium]
Does calling synchronous dcp_hfi_plane_disable() here stall the atomic
commit thread for each disabled plane?  Every other per-frame HFI command
submits asynchronously on the ordered command virtqueue, whereas
dcp_plane_submit_disable() waits in dcp_hfi_send_sync() for a firmware
response round-trip before remaining plane updates and FRAME_TRIGGER can be
queued, risking dropped frames when hiding overlays or cursors.

[ ... ]

> +static struct drm_plane_state *
> +dcp_plane_atomic_create_state(struct drm_plane *plane)
> +{
> +	struct dcp_plane_state *pstate;
> +	u32 hfi_pipe_id =3D to_dcp_plane(plane)->hfi_pipe_id;
> +
> +	pstate =3D kzalloc_obj(*pstate, GFP_KERNEL);
> +	if (!pstate)
> +		return NULL;

[Severity: Medium]
Should this return ERR_PTR(-ENOMEM) instead of NULL?
drm_mode_config_plane_create_state() only checks IS_ERR(plane_state), so
returning NULL reports success with plane->state left NULL (compare
dcp_crtc_atomic_create_state(), which returns ERR_PTR(-ENOMEM)).

[ ... ]

> +	ret =3D drm_plane_create_zpos_property(plane, 0, 0, DCP_ZPOS_MAX);
> +	if (ret)
> +		drm_dbg_driver(plane->dev, "plane%u: zpos property failed\n", hfi_pipe=
_id);
> +
> +	drm_plane_create_alpha_property(plane);
> +
> +	drm_plane_create_blend_mode_property(plane,
> +					     BIT(DRM_MODE_BLEND_PIXEL_NONE) |
> +		BIT(DRM_MODE_BLEND_PREMULTI) |
> +		BIT(DRM_MODE_BLEND_COVERAGE));
> +
> +	drm_plane_create_rotation_property(plane,
> +					   DRM_MODE_ROTATE_0,
> +		DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90 |
> +		DRM_MODE_ROTATE_180 | DRM_MODE_ROTATE_270 |
> +		DRM_MODE_REFLECT_X | DRM_MODE_REFLECT_Y);

[Severity: Low]
Should dcp_plane_init() propagate errors from these four property creation
helpers via ERR_PTR(ret) instead of ignoring them?  Otherwise an allocation
failure during probe silently exposes a partially initialized plane missing
standard properties.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D13
