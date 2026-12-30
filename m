Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BF4606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngBMqZyj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B624210E195;
	Wed, 30 Dec 2026 06:33:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F72410E195
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:33:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EA4C5612AD;
 Wed, 30 Dec 2026 06:33:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D5B1F000DD;
 Wed, 30 Dec 2026 06:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612388;
 bh=v7/C3BmTDwfUWXGbks9nRPpacJj/hLTZ4UXR5YBkjPs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ngBMqZyj/w9orQipzVVSTXqoi6b2E3iU6oSmj6n077QN8Qi3sY4XGCxtbvjrHLCtT
 P3FMkudzkR4pQ5kEurvkMMI1VQzY6vyVKtMu0TjxPE8GOZkEA0vQKPD6uD7bqsftqc
 2T1CUVfudYQwIsLx0vlfas+dQbTwnVi0pP54r0p4iJSBEpvxQpznXljqnuI9JnDlGc
 uizyEbicpkZQLA0tTnCvvQEg3BsC9RIoPFuiJxDJB1L9PgLFB3W9p7FqYudVPiZir0
 aksunVN2b9WiHwDRKrwt4EWgOQi8wpDTVDvxlIT1yKsCAX77+pJZK9wkhX4DFOvJdU
 +X01pNBzKbHdA==
Message-ID: <sashiko-outbox-292361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/25] drm/msm/dcp: Add DCP planes
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-13-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-13-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:33:07 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 27 potential
issues to consider:
- [High] drm/msm/dcp: dcp_hfi_scale_alpha() left-shifts 16-bit alpha on
  8-bpc displays
- [High] drm/msm/dcp: cross-CRTC nonblocking race on shared HFI pipes
- [Medium] drm/msm/dcp: stale firmware bandwidth votes when active CRTC
  hides planes
- [Medium] drm/msm/dcp: missing mode scanout clock floor in
  dcp_crtc_aggregate_bw()
- [Medium] drm/msm/dcp: VIG-first sticky pipe allocation starves
  YUV/scaled planes
- [Medium] drm/msm/dcp: rejects clipped off-screen planes and sends
  unclipped ROIs
- [Medium] drm/msm/dcp: dcp_plane_pipe_busy() blocks same-commit pipe
  handoffs
- [Medium] drm/msm/dcp: plane HFI commits lack commit_pm_active, active,
  and hfi_error guards
- [Medium] drm/msm/dcp: under-calculated YUV and downscaled BW in
  dcp_plane_calc_bw()
- [Medium] drm/msm/dcp: stale hfi_pipe_id on disabled planes causes
  spurious -ENOSPC
- [Medium] drm/msm/dcp: sub-pixel RGB source size truncates to zero in
  HFI SRC_ROI
- [Medium] drm/msm/dcp: old CRTC hfi_error not set on cross-CRTC detach
  failure
- [Medium] drm/msm/dcp: dcp_plane_atomic_create_state() returns NULL on
  OOM
- [Medium] drm/msm/dcp: stale hfi_pipe_id causes false busy and ENOSPC
  in check
- [Medium] drm/msm/dcp: unratelimited drm_err() in
  dcp_plane_atomic_check()
- [Medium] drm/msm/dcp: HFI ATTACH_LAYER packed after SRC_ROI and
  DEST_ROI
- [Medium] drm/msm/dcp: non-alpha formats not forced opaque in HFI plane
  props
- [Medium] drm/msm/dcp: missing UBWC plane address and stride handling
  in HFI
- [Medium] drm/msm/dcp: unvalidated 90/270-degree rotation on DCP planes
- [Medium] drm/msm/dcp: blocking HFI sync detach in atomic plane
  disable/update
- [Low] drm/msm/dcp: ignored plane property creation errors in
  dcp_plane_init()
- [Low] drm/msm/dcp: unsynchronized writes to live plane->state in
  atomic_update
- [Low] drm/msm/dcp: negative drm_mode_vrefresh() sign-extension in
  calc_perf()
- [Low] drm/msm/dcp: quadratic dcp_plane_prepare_visibility() in
  atomic_check()
- [Low] drm/msm/dcp: O(M^2) nested plane scan in dcp_plane_pipe_busy()
- [Low] drm/msm/dcp: raw hfi->packet_id increment in
  dcp_plane_submit_update()
- [Low] drm/msm/dcp: oversized prop_pkt in dcp_plane_state and stack
  payload
--

commit b6156475c2335925e3556c3910e915063022c651
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add DCP planes

This commit adds DRM plane support for the Qualcomm DCP display backend,
including atomic state validation, firmware pipe assignment, bandwidth and
clock calculation, HFI property packet construction, and CRTC bandwidth
aggregation.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp=
/dcp_crtc.c
> index 05f699ae3beff..55286ef2a8b13 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c

[ ... ]

> @@ -84,6 +85,36 @@ dcp_crtc_atomic_create_state(struct drm_crtc *crtc)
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
> +
> +		cstate->dram_ib  =3D max(cstate->dram_ib, dcp_pstate->fetch_bw);
> +		cstate->dram_ab +=3D dcp_pstate->fetch_bw;
> +		cstate->llcc_ib  =3D max(cstate->llcc_ib, dcp_pstate->fetch_bw);
> +		cstate->llcc_ab +=3D dcp_pstate->fetch_bw;
> +		cstate->core_clk =3D max(cstate->core_clk, dcp_pstate->clk);
> +	}
> +}

[Severity: Medium]
Should cstate->core_clk start from the CRTC display mode scanout clock floor
instead of 0?

dcp_plane_calc_clk() scales each plane's clock by its destination width
dst_w rather than mode->hdisplay.  When an active CRTC only displays a
narrow plane (such as a 64x64 overlay on a 1920x1080 mode), cstate->core_clk
is voted far below the full-width scanout rate needed by the mixer and timi=
ng
engine, risking underruns.  _dpu_core_perf_calc_clk() in dpu_core_perf.c
initializes the floor to (u64)mode->vtotal * mode->hdisplay *
drm_mode_vrefresh(mode) before taking the max over planes.

[ ... ]

> @@ -369,6 +400,9 @@ void dcp_crtc_complete_commit(struct drm_crtc *crtc)
>  	pending_seq_id =3D dcp_crtc->pending_seq_id;
>  	spin_unlock_irqrestore(&dcp_crtc->spin_lock, flags);
> =20
> +	if (!crtc->state->active)
> +		dcp_crtc_aggregate_bw(crtc->state, false);
> +

[Severity: Medium]
What happens to firmware bandwidth votes when an active CRTC transitions
from visible planes to having zero visible planes?

In that case dcp_crtc_aggregate_bw() leaves dram_ib and core_clk at 0, so
dcp_crtc_atomic_begin() skips dcp_hfi_crtc_set_bw() because of its
(cstate->core_clk > 0 || cstate->dram_ib > 0) guard.  The previous frame's
non-zero DRAM, LLCC, and core clock votes then stay pinned in firmware until
the next visible plane commit or CRTC disable.

Also, mutating live post-swap crtc->state here sends no HFI update and the
fields are already zeroed by kzalloc_obj() on state duplication when the CR=
TC
is inactive.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane.c b/drivers/gpu/drm/msm/dc=
p/dcp_plane.c
> new file mode 100644
> index 0000000000000..b9036209f66f9
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_plane.c

[ ... ]

> +static bool dcp_plane_pipe_busy(struct drm_atomic_commit *state,
> +				struct drm_plane *self, u32 pipe_id)
> +{
> +	struct drm_plane *plane;
> +	struct drm_plane *iter_plane;
> +	struct drm_plane_state *old_plane_state;
> +	struct drm_plane_state *new_plane_state;
> +	int i;
> +
> +	drm_for_each_plane(plane, state->dev) {
> +		if (plane =3D=3D self)
> +			continue;
> +
> +		/*
> +		 * The pipe allocator private state serializes atomic checks and
> +		 * state swaps, so current plane states stay alive while inspected.
> +		 */
> +		old_plane_state =3D plane->state;
> +		if (old_plane_state && old_plane_state->crtc &&
> +		    old_plane_state->visible &&
> +		    to_dcp_plane_state(old_plane_state)->hfi_pipe_id =3D=3D pipe_id)
> +			return true;

[Severity: Medium]
Does checking plane->state unconditionally here block same-commit pipe
handoffs?

When a single atomic commit disables Plane A (holding the last free VIG
pipe) and enables Plane B with a YUV or scaled buffer, plane->state still
holds Plane A's pre-commit state during atomic_check, so
dcp_plane_pipe_busy() reports the pipe as busy and fails the commit with
-ENOSPC even though Plane A is releasing it in the same commit.

> +
> +		for_each_new_plane_in_state(state, iter_plane, new_plane_state, i) {
> +			if (iter_plane !=3D plane)
> +				continue;
> +
> +			if (new_plane_state->crtc && new_plane_state->visible &&
> +			    to_dcp_plane_state(new_plane_state)->hfi_pipe_id =3D=3D pipe_id)
> +				return true;
> +		}
> +	}
> +
> +	return false;
> +}

[Severity: Low]
Can this inner for_each_new_plane_in_state() loop be replaced with an O(1)
drm_atomic_get_new_plane_state(state, plane) lookup?

As written, dcp_plane_pipe_busy() scans all planes in state for every
registered plane without breaking on match, inside dcp_plane_assign_pipe()'s
candidate pipe loops.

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
Won't allocating VIG pipes before DMA pipes starve YUV and scaled planes?

Because planes start with hfi_pipe_id =3D U32_MAX, initial unscaled RGB pla=
nes
take all VIG pipes first and then keep them pinned via the reuse check abov=
e.
A subsequent YUV or scaled plane then fails with -ENOSPC even while DMA pip=
es
are idle.  Preferring DMA pipes first when !yuv && !scaling (as
dpu_rm_reserve_sspp() does) avoids this.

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
Should this shift 16-bit DRM alpha right instead of left on < 10 bpc
topologies?

state->alpha and dcp_compute_bg_alpha() are 16-bit values in [0, 0xffff],
and dcp_crtc_atomic_create_state() defaults topology_bits_per_component to =
8.
Left-shifting by 8 turns opaque alpha (0xffff) into 0x00ffff00 with a zero
low byte, corrupting HFI_PROPERTY_LAYER_ALPHA and HFI_PROPERTY_LAYER_BG_ALP=
HA
on every default 8-bpc commit.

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
> +	if (vbp + vpw + vfp <=3D 0)
> +		return 0;
> +
> +	plane_bw =3D (u64)src_w * mode->vtotal * fps * bpp * scale_factor;

[Severity: Medium]
Does mult_frac(src_h, 1, dst_h) truncate fractional vertical downscale
ratios to an integer floor?

With a multiplier of 1, mult_frac(src_h, 1, dst_h) reduces to src_h / dst_h,
so downscaling 1080p to 720p (1.5x) produces scale_factor =3D 1 and
under-votes bandwidth by up to nearly 50%.  Multiplying plane_bw by src_h
before dividing by dst_h (as dcp_plane_calc_clk() does) preserves the
fraction.

In addition, dcp_plane_calc_perf() only queries drm_format_info_bpp() for
plane 0, omitting subsampled chroma plane traffic for the five 4:2:0 YUV
formats (NV12, NV21, P010, YUV420, YVU420) and under-voting their bandwidth
by 33%.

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
Should this guard against drm_mode_vrefresh(mode) <=3D 0 instead of only 0?

drm_mode_vrefresh() truncates its 64-bit result to signed int without
clamping to INT_MAX, so a crafted userspace mode with a large clock and
small htotal/vtotal can return a negative int.  Multiplying a u64 by that
negative fps in dcp_plane_calc_bw() and dcp_plane_calc_clk() sign-extends it
and wraps the bandwidth and clock votes.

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
Should formats without an alpha channel (!fb->format->has_alpha) force
opaque blending instead of using state->pixel_blend_mode directly?

DRM defaults pixel_blend_mode to DRM_MODE_BLEND_PREMULTI, so non-alpha
formats like XRGB8888 or NV12 get programmed with HFI_BLEND_OP_PREMULTIPLIED
and bg_alpha =3D (fg_alpha !=3D 0xffff) ? fg_alpha : 0 instead of
HFI_BLEND_OP_OPAQUE and DRM_BLEND_ALPHA_OPAQUE - fg_alpha (matching
_dpu_crtc_setup_blend_cfg() in dpu_crtc.c).

> +
> +	for (i =3D 0; i < 4 && i < fb->format->num_planes; i++)
> +		pitches[i] =3D fb->pitches[i];
> +
> +	for (i =3D 0; i < HFI_MAX_PLANES && i < fb->format->num_planes; i++)
> +		fb_iova[i] =3D msm_framebuffer_iova(fb, i);

[Severity: Medium]
Is this missing UBWC bitstream and metadata plane address/stride calculation
for DRM_FORMAT_MOD_QCOM_COMPRESSED buffers?

dcp_plane_formats[] and dcp_fmt_table[] advertise UBWC for five RGB formats
and NV12/P010, and msm_framebuffer_init() packs all UBWC sub-planes into
bos[0] while leaving offsets[1] and pitches[1] unused and unvalidated.
Linearly copying fb->pitches[i] and msm_framebuffer_iova(fb, i) leaves
metadata slots 2 and 3 zeroed and forwards unvalidated user plane-1
offset/pitch values for UBWC NV12 and P010.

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
Should prop_attach() precede HFI_PROPERTY_LAYER_SRC_ROI and
HFI_PROPERTY_LAYER_DEST_ROI?

hfi_properties_display.h documents HFI_PROPERTY_DISPLAY_ATTACH_LAYER as
associating a layer before its properties are programmed.  If firmware
processes the property array in order, the two ROI properties arrive before
the layer is attached on initial enable or after a detach.

[ ... ]

> +static int dcp_plane_prepare_visibility(struct drm_atomic_commit *state)
> +{
> +	struct drm_plane *plane;
> +	struct drm_plane_state *plane_state;
> +	struct drm_crtc_state *crtc_state;
> +	int i, ret;
> +
> +	for_each_new_plane_in_state(state, plane, plane_state, i) {
> +		if (!plane_state->crtc || !plane_state->fb) {
> +			plane_state->visible =3D false;
> +			continue;
> +		}
> +
> +		crtc_state =3D drm_atomic_get_new_crtc_state(state, plane_state->crtc);
> +		if (!crtc_state)
> +			return -EINVAL;
> +
> +		/* Compute prospective visibility before shared pipes are chosen. */
> +		ret =3D drm_atomic_helper_check_plane_state(plane_state, crtc_state,
> +							  0, S32_MAX, true, true);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can dcp_plane_prepare_visibility() run once per commit instead of once per
plane?

Because dcp_plane_atomic_check() calls it unconditionally for every plane in
state, a commit with P planes runs drm_atomic_helper_check_plane_state()
O(P^2) times on unchanged coordinates and modes.

[ ... ]

> +	/*
> +	 * Every plane allocation check takes this private state. It serializes
> +	 * cross-CRTC pipe ownership and protects plane->state until state swap.
> +	 */
> +	pipe_alloc_state =3D
> +		drm_atomic_get_private_obj_state(state, &dcp_kms->pipe_alloc_obj);
> +	if (IS_ERR(pipe_alloc_state))
> +		return PTR_ERR(pipe_alloc_state);

[Severity: High]
Does pipe_alloc_obj serialize nonblocking commits across different CRTCs in
commit_tail?

Acquiring pipe_alloc_obj only holds pipe_alloc_obj.lock across atomic_check
and swap_state.  Because drm_atomic_helper_wait_for_dependencies() does not
wait on drm_private_obj states and msm_kms does not attach a drm_crtc_commit
to pipe_alloc_obj in atomic_commit_setup, two nonblocking commits on
disjoint CRTCs can race on the same physical HFI pipe:

Commit A (CRTC 0, Plane 0 on P0)     Commit B (CRTC 1, Plane 1)
atomic_check() + swap_state()
  plane0->state =3D disabled
  unlock(pipe_alloc_obj.lock)
  queue commit_work(A)
                                     dcp_plane_atomic_check()
                                       dcp_plane_pipe_busy(..., P0)
                                         sees plane0->state disabled
                                       assigns P0 to Plane 1
                                     commit_work(B):
                                       ATTACH_LAYER(P0) on CRTC 1 <-- race
commit_work(A):
  dcp_plane_atomic_disable(Plane 0)
    DETACH_LAYER(P0) on CRTC 0

This allows firmware to see P0 attached on CRTC 1 while still active on
CRTC 0, or detached after CRTC 1 has claimed it.  Storing a drm_crtc_commit
reference in the private state during atomic_commit_setup and waiting on the
previous commit before programming planes would order these handoffs.

> +
> +	ret =3D dcp_plane_prepare_visibility(state);
> +	if (ret)
> +		return ret;
> +
> +	if (!new_state->crtc || !new_state->fb || !new_state->visible)
> +		return 0;

[Severity: Medium]
Should this early return clear pstate->hfi_pipe_id to U32_MAX?

When a higher-indexed Plane B is disabled, returning here leaves its old
hfi_pipe_id (say VIG0) intact.  If a later commit updates lower-indexed
Plane A (currently owning VIG0) and re-enables Plane B,
dcp_plane_prepare_visibility() sets Plane B's new_state->visible =3D true
before Plane B has run atomic_check, causing dcp_plane_pipe_busy() to treat
Plane B's stale hfi_pipe_id as busy and fail Plane A with -ENOSPC.

[ ... ]

> +	pstate->hfi_pipe_id =3D dcp_plane_assign_pipe(dcp_kms, state, plane,
> +						    pstate, new_state->fb->format->is_yuv,
> +						    scaling);
> +	if (pstate->hfi_pipe_id =3D=3D U32_MAX) {
> +		drm_err(plane->dev, "plane%u: no compatible HFI pipe available\n",
> +			plane->base.id);
> +		return -ENOSPC;
> +	}

[Severity: Medium]
Should the validation rejection logs in dcp_plane_atomic_check() use
drm_dbg_atomic() instead of drm_err()?

There are eight unratelimited drm_err() calls in this function (pipe
exhaustion, plane state check, destination bounds, unsupported format,
oversized fb, oversized pitch, and YUV size/alignment), including one right
after an identical drm_dbg_atomic() for unsupported format.  A compositor
probing overlay promotion with DRM_MODE_ATOMIC_TEST_ONLY every frame will
flood the kernel log.

[ ... ]

> +	if (!new_state->visible)
> +		return 0;
> +	if (new_state->crtc_x < 0 || new_state->crtc_y < 0 ||
> +	    new_state->crtc_w <=3D 0 || new_state->crtc_h <=3D 0 ||
> +	    (u64)new_state->crtc_x + new_state->crtc_w >
> +			crtc_state->adjusted_mode.hdisplay ||
> +	    (u64)new_state->crtc_y + new_state->crtc_h >
> +			crtc_state->adjusted_mode.vdisplay) {
> +		drm_err(plane->dev,
> +			"plane%u: destination out of bounds: (%d,%d %ux%u), mode %ux%u\n",
> +			plane->base.id, new_state->crtc_x, new_state->crtc_y,
> +			new_state->crtc_w, new_state->crtc_h,
> +			crtc_state->adjusted_mode.hdisplay,
> +			crtc_state->adjusted_mode.vdisplay);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Why reject partially off-screen planes here after
drm_atomic_helper_check_plane_state() has already clipped new_state->src and
new_state->dst?

Checking the raw unclipped crtc_x/crtc_y/crtc_w/crtc_h returns -EINVAL for
any cursor or overlay extending past a display edge.
dcp_plane_build_one_hfi_props_packet() likewise packs the raw unclipped
state->src_* and state->crtc_* fields into HFI_PROPERTY_LAYER_SRC_ROI and
HFI_PROPERTY_LAYER_DEST_ROI instead of the clipped state->src and
state->dst rectangles.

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
pass atomic_check and send a zero-sized SRC_ROI to firmware?

Minimum integer source dimensions are only checked for YUV formats.  An RGB
plane with src_w =3D 0x8000 (0.5 px) and crtc_w =3D 1 passes the 20x VIG up=
scale
limit, then right-shifts to 0 in dcp_plane_calc_bw() (giving a zero
bandwidth vote) and in dcp_plane_build_one_hfi_props_packet() (packing a
zero-width HFI_PROPERTY_LAYER_SRC_ROI).

[ ... ]

> +	pstate->prop_pkt_id =3D
> +		(u32)atomic_inc_return(&dcp_kms->hfi->packet_id);

[Severity: Low]
Should this call dcp_hfi_next_packet_id(dcp_kms->hfi) instead of
incrementing hfi->packet_id directly?

dcp_hfi_next_packet_id() skips 0 on 32-bit wraparound to preserve the
non-zero packet ID invariant, and all other HFI senders use it to assign
distinct non-zero IDs for header_id and packet_id.

[ ... ]

> +	pstate->prop_pkt_size =3D 0;

[Severity: Low]
Is writing pstate->prop_pkt_size (here and in
dcp_plane_build_one_hfi_props_packet()) and pstate->prop_pkt_id (in
dcp_plane_submit_update()) on the live plane->state safe without
plane->mutex?

In a nonblocking commit, swap_state installs new_state as plane->state and
drops plane->mutex before commit_work runs, so these writes race with
dcp_plane_atomic_print_state() (reading prop_pkt_size under plane->mutex)
and dcp_plane_atomic_duplicate_state() (reading prop_pkt_id under
plane->mutex).

> +
> +	old_layer_released =3D old_state->visible && old_state->fb &&
> +		(old_state->crtc !=3D new_state->crtc || !new_state->visible ||
> +		 !new_state->fb ||
> +		 old_pstate->hfi_pipe_id !=3D pstate->hfi_pipe_id);
> +	if (old_layer_released && old_pstate->hfi_pipe_id !=3D U32_MAX) {
> +		ret =3D dcp_plane_submit_disable(plane, old_state);
> +		if (ret) {
> +			drm_err(plane->dev,
> +				"plane%u: old HFI pipe detach failed: %d\n",
> +				plane->base.id, ret);
> +			dcp_plane_set_hfi_error(new_state, ret);
> +			return;
> +		}
> +	}

[Severity: Medium]
When a plane migrates across CRTCs (old_state->crtc !=3D new_state->crtc) a=
nd
dcp_plane_submit_disable() fails, shouldn't hfi_error also be set on
old_state->crtc?

Because dcp_plane_set_hfi_error() is only called on new_state,
old_state->crtc's cstate->hfi_error stays 0, so dcp_crtc_atomic_flush() and
dcp_crtc_commit_kickoff() still send SCAN_SEQUENCE_ID and FRAME_TRIGGER to
the source CRTC even though the layer failed to detach.

> +
> +	if (!new_state->visible || !new_state->fb)
> +		return;
> +
> +	ret =3D dcp_plane_submit_update(plane, new_state);

[Severity: Medium]
Should dcp_plane_atomic_update() and dcp_plane_atomic_disable() check
dcp_kms->commit_pm_active, crtc->state->active, and cstate->hfi_error before
sending HFI commands?

msm_atomic_commit_tail() calls drm_atomic_helper_commit_planes() without
DRM_PLANE_COMMIT_ACTIVE_ONLY.  If runtime PM resume failed
(!dcp_kms->commit_pm_active) or dcp_crtc_atomic_begin() aborted with
cstate->hfi_error on a CRTC with an open session, the CRTC callbacks skip
HFI traffic while the plane callbacks still submit SET_PROPERTY and
DETACH_LAYER commands without runtime PM or a matching frame trigger.

[ ... ]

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
> +	ret =3D 0;
> +	if (old_state->visible && old_state->fb &&
> +	    pstate->hfi_pipe_id !=3D U32_MAX)
> +		ret =3D dcp_plane_submit_disable(plane, old_state);

[Severity: Medium]
Does dcp_plane_submit_disable() need to block synchronously on a firmware
response during atomic commit?

All other per-frame HFI commands in the commit path are queued
asynchronously on the ordered command virtqueue, but dcp_hfi_plane_disable()
calls dcp_hfi_set_display_property() -> dcp_hfi_send_sync() with
HFI_TX_FLAGS_RESPONSE_REQUIRED.  Every disabled, hidden, or reassigned plane
stalls the commit thread waiting for a full VirtIO round-trip before
subsequent plane updates and FRAME_TRIGGER can be queued.

[ ... ]

> +	__drm_atomic_helper_plane_duplicate_state(plane, &pstate->base);
> +	pstate->hfi_pipe_id     =3D old_pstate->hfi_pipe_id;

[Severity: Medium]
Can copying old_pstate->hfi_pipe_id from a disabled plane into the new
duplicated state cause false busy conflicts during multi-plane commits?

If a disabled plane (Plane 1) still carries the hfi_pipe_id of a VIG pipe P0
that an active lower-indexed plane (Plane 0) now owns, re-enabling Plane 1
in the same commit causes dcp_plane_prepare_visibility() to mark Plane 1
visible before Plane 1's atomic_check runs.  dcp_plane_pipe_busy() then sees
Plane 1's duplicated hfi_pipe_id =3D=3D P0 and forces Plane 0 off its own p=
ipe
or fails the commit with -ENOSPC.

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
returning NULL is treated as success and leaves plane->state set to NULL.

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

[Severity: Low]
Should dcp_plane_init() propagate errors from drm_plane_create_zpos_propert=
y(),
drm_plane_create_alpha_property(), drm_plane_create_blend_mode_property(),
and drm_plane_create_rotation_property() instead of returning a partially
initialized plane on allocation failure?

> +
> +	drm_plane_create_rotation_property(plane,
> +					   DRM_MODE_ROTATE_0,
> +		DRM_MODE_ROTATE_0 | DRM_MODE_ROTATE_90 |
> +		DRM_MODE_ROTATE_180 | DRM_MODE_ROTATE_270 |
> +		DRM_MODE_REFLECT_X | DRM_MODE_REFLECT_Y);

[Severity: Medium]
Does every DCP plane and format actually support 90/270-degree rotation?

dcp_plane_init() advertises DRM_MODE_ROTATE_90 and DRM_MODE_ROTATE_270 on
all planes, while dcp_plane_assign_pipe() and dcp_plane_atomic_check()
accept 90/270 rotation on DMA pipes, linear modifiers, and arbitrary formats
and heights.  On DPU hardware (see dpu_plane_check_inline_rotation()),
inline 90/270 rotation requires a VIG pipe with inline rotation support, a
UBWC modifier, a supported format, and a height limit; accepting unsupported
configurations during TEST_ONLY prevents compositors from falling back to
GPU composition.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane_state.h b/drivers/gpu/drm/=
msm/dcp/dcp_plane_state.h
> new file mode 100644
> index 0000000000000..aafa93cb69b95
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_plane_state.h

[ ... ]

> +struct dcp_plane_state {
> +	struct drm_plane_state base;
> +
> +	u64 fetch_bw;
> +	u64 clk;
> +
> +	u8     prop_pkt[DCP_PLANE_PROP_PKT_MAX_SIZE];
> +	size_t prop_pkt_size;
> +	u32 prop_pkt_id;

[Severity: Low]
Does prop_pkt need to live inside struct dcp_plane_state?

pstate->prop_pkt is only built and immediately copied into a dcp_hfi_buf in
dcp_plane_submit_update(), never read again.  Embedding 512 bytes in every
plane state pushes struct dcp_plane_state from kmalloc-256 to kmalloc-1024,
forces kzalloc_obj() to zero it on every plane duplicate, and adds an extra
copy on top of the oversized 512-byte stack payload array (for a fixed
252-byte payload) in dcp_plane_build_one_hfi_props_packet().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D13
