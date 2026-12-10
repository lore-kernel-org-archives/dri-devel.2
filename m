Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9FB606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qtk/KdAN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAFC9112916;
	Thu, 10 Dec 2026 09:06:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA535112916;
 Thu, 10 Dec 2026 09:05:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 313BB44474;
 Thu, 10 Dec 2026 09:05:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540241F00A12;
 Thu, 10 Dec 2026 09:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796893556;
 bh=K1zXFSyhvP0et4giTbTpROXwYssF8v5sxJYopM4/9p0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Qtk/KdANPVKFcW7tTI8tI6sCKvbJSvIupEj6OQKApwcLdcx21jtTxtNk+Xktp0iku
 ulHpUDOeUIuK2lrVzxvm0Z1L77rMC9/tjzMc0Xy0Jj4qk0/GB9/omzjQhJyG5RHlr9
 C+ETVYEkI0m3RjuJRcUCwbpPkzXecKEUPU+5mdXPlSgaGotPgPGYAIFLhbNt+MXfl1
 JE4umHgLPAWQOuHh9kScqUOeCtVmhydRLXXZ2iKtHiPN76GoDoimxz0UQl1loNjV6F
 sp7fjfKCzpq5FSEeSetChn8lhAYHFOdiX7camuoewz7adrhGC0vxmiDTWa2HczygcO
 UlpofI+713jbA==
Message-ID: <sashiko-outbox-260614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/13] drm/i915/dp: Account for the symbol TG in the
 DP BW calculations
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-12-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-12-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:05:44 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/dp: UHBR SST BW and TU calculations omit SSC margin
  overhead
- [Medium] drm/i915/dp: intel_dp_config_required_rate() gets 0 DSC
  slices on HW readout
- [Medium] drm/i915/dp: 32-bit overflow in
  intel_dp_effective_data_rate() with symbol TG
- [Low] drm/i915/dp: intel_dp_can_link_train_fallback_for_edp() ignores
  symbol TG BW
--

commit e15f717b2f17a7038e4887b49cfe6f41430c52e6
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Account for the symbol TG in the DP BW calculations

This commit adds helpers to compute effective bpp and bandwidth overhead
from the symbol based timing generator's LL symbol timings, and updates
DP SST, MST, and tunnel bandwidth calculations to use them.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bb58474d928d6..d812078de245a 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -3021,13 +3029,30 @@ intel_dp_compute_config_limits(struct intel_atomi=
c_state *state,
>  						       limits);
>  }
> =20
> -int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_st=
ate)
> +int intel_dp_config_required_rate(struct intel_dp *intel_dp,
> +				  const struct intel_crtc_state *crtc_state)
>  {
>  	const struct drm_display_mode *adjusted_mode =3D
>  		&crtc_state->hw.adjusted_mode;
>  	int link_bpp_x16 =3D crtc_state->dsc.compression_enable ?
>  		crtc_state->dsc.compressed_bpp_x16 :
>  		fxp_q4_from_int(crtc_state->pipe_bpp);
> +	int dsc_slice_count =3D crtc_state->dsc.compression_enable ?
> +		intel_dsc_line_slice_count(&crtc_state->dsc.slice_config) : 0;

[Severity: Medium]
Can dsc_slice_count evaluate to 0 here on hardware-readout CRTC states even
when DSC is enabled?

allocate_initial_tunnel_bw_for_pipes() calls intel_dp_config_required_rate()
on BIOS-inherited CRTC states populated by intel_dsc_get_config().  That
readout sets dsc.compression_enable and slice_config.streams_per_pipe, but
leaves slice_config.pipes_per_line and slice_config.slices_per_stream at 0,
so intel_dsc_line_slice_count() returns 0.

Passing dsc_slices =3D=3D 0 to intel_dp_symbol_tg_calc_cycles() takes the
uncompressed branch instead of the DSC chunk branch, underestimating the
initial DP tunnel bandwidth allocated via drm_dp_tunnel_alloc_bw().

[ ... ]

> @@ -3889,23 +3914,73 @@ static bool intel_dp_symbol_tg_cycles_in_range(co=
nst struct intel_dp_symbol_tg_c
>  }

[ ... ]

> +int intel_dp_symbol_tg_bw_params(struct intel_dp *intel_dp,
> +				 int hdisplay, int htotal,
> +				 int link_bpp_x16, int dsc_slice_count,
> +				 enum intel_output_format output_format,
> +				 bool is_uhbr, unsigned long bw_overhead_flags,
> +				 int *bw_bpp_x16, int *bw_overhead)
>  {
>  	struct intel_dp_symbol_tg_cycles cycles;
> +	int symbol_size =3D is_uhbr ? 32 : 8;
> +
> +	intel_dp_symbol_tg_calc_cycles(intel_dp, hdisplay, htotal, link_bpp_x16,
> +				       dsc_slice_count, output_format, is_uhbr,
> +				       &cycles);
> =20
> -	intel_dp_symbol_tg_calc_cycles(intel_dp, mode->hdisplay, mode->htotal,
> -				       link_bpp_x16, dsc_slices, output_format,
> -				       drm_dp_is_uhbr_rate(link_rate), &cycles);
> +	if (!intel_dp_symbol_tg_cycles_in_range(&cycles))
> +		return -EINVAL;
> +
> +	if (is_uhbr)
> +		bw_overhead_flags |=3D DRM_DP_BW_OVERHEAD_UHBR;
> +
> +	/* EFF_PIX_BPP_LL_SYM =3D EFF_HTOTAL_LL_SYM_CYC_CNT * SYMBOL_SIZE * 4 /=
 Htotal */
> +	*bw_bpp_x16 =3D DIV_ROUND_UP((cycles.hactive + cycles.hblank) *
> +				   LL_SYMBOLS_PER_CYCLE * symbol_size * 16, htotal);
> +	*bw_overhead =3D max(drm_dp_bw_margin_overhead(bw_overhead_flags),
> +			   intel_dp_bw_fec_overhead(bw_overhead_flags & DRM_DP_BW_OVERHEAD_FE=
C));
> +
> +	return 0;
> +}

[Severity: Medium]
Can *bw_bpp_x16 become large enough here to overflow the 32-bit
pixel_clock * bpp_x16 multiplication in intel_dp_effective_data_rate()?

Userspace modesets are not filtered by intel_cpu_transcoder_mode_valid(), so
a custom mode with a tiny htotal (such as hdisplay =3D 1, htotal =3D 1) rea=
ches
compute_config.  On UHBR (symbol_size =3D 32), cycles.hactive + cycles.hbla=
nk
is at least 4 (and up to 19+ with DP_RX_MIN_HBLANK_ENABLE), giving
bw_bpp_x16 >=3D 8192 instead of the usual <=3D 576:

drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_effective_data_rate() {
	return DIV_ROUND_UP_ULL(mul_u32_u32(pixel_clock * bpp_x16, bw_overhead),
				1000000 * 16 * 8);
}

At pixel_clock =3D 524288 kHz and bw_bpp_x16 =3D 8192, pixel_clock * bpp_x16
overflows signed 32-bit int and wraps to 0, bypassing link bandwidth checks
and producing data_m =3D 0 and tu =3D 0 in intel_dp_mst_compute_m_n().  When
the product wraps near U32_MAX instead, intel_dp_effective_data_rate() can
exceed 33554431 kB/s and overflow effective_data_rate * 64 to a negative
PBN in intel_dp_mst_calc_pbn().

Widening pixel_clock * bpp_x16 (and effective_data_rate * 64 in
intel_dp_mst_calc_pbn()) to 64-bit before multiplying would avoid this.

[ ... ]

> +int intel_dp_stream_link_required(struct intel_dp *intel_dp, bool is_mst,
> +				  int link_clock, int lane_count,
> +				  int mode_clock, int mode_hdisplay, int mode_htotal,
> +				  int dsc_slice_count,
> +				  enum intel_output_format output_format,
> +				  int link_bpp_x16, unsigned long bw_overhead_flags)
> +{
> +	struct intel_display *display =3D to_intel_display(intel_dp);
> +	bool is_uhbr =3D drm_dp_is_uhbr_rate(link_clock);
> +	int bw_bpp_x16, bw_overhead, ret;
> +
> +	if (!intel_dp_use_symbol_tg(display, is_mst, is_uhbr))
> +		return intel_dp_link_required(link_clock, lane_count,
> +					      mode_clock, mode_hdisplay,
> +					      link_bpp_x16, bw_overhead_flags);

[Severity: Low]
Should intel_dp_can_link_train_fallback_for_edp() in
intel_dp_link_training.c also be switched to intel_dp_stream_link_required(=
)?

It is the only remaining external caller of intel_dp_link_required().  On a
UHBR-capable eDP panel using the symbol TG, it ignores per-line LL symbol
padding and cycle range limits, so link-training fallback can downgrade to a
UHBR link config that intel_dp_compute_link_config_wide() later rejects.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/dr=
m/i915/display/intel_dp_mst.c
> index 0f0bcfa0476bb..4f0ae85d6445c 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c

[ ... ]

> @@ -340,21 +380,36 @@ int intel_dp_mtp_tu_compute_config(struct intel_ato=
mic_state *state,
>  			intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
>  							    fxp_q4_to_int(bpp_x16));
> =20
> -		local_bw_overhead =3D intel_dp_mst_bw_overhead(crtc_state,
> -							     false, dsc_slice_count, link_bpp_x16);
> +		/*
> +		 * With the symbol based timing generator the BW is calculated
> +		 * from the effective bpp of the LL symbol timings, and the
> +		 * candidate is rejected if these don't fit the timing generator.
> +		 */
> +		ret =3D intel_dp_mst_bw_params(intel_dp, crtc_state, false,
> +					     dsc_slice_count, link_bpp_x16,
> +					     &local_bw_bpp_x16, &local_bw_overhead);
> +		if (ret) {
> +			drm_dbg_kms(display->drm,
> +				    "LL symbol timings don't fit with bpp " FXP_Q4_FMT "\n",
> +				    FXP_Q4_ARGS(bpp_x16));
> +			continue;
> +		}
> =20
>  		intel_dp_mst_compute_m_n(crtc_state,
>  					 local_bw_overhead,
> -					 link_bpp_x16,
> +					 local_bw_bpp_x16,
>  					 &crtc_state->dp_m_n);

[Severity: High]
Does 128b/132b UHBR SST omit the SSC margin overhead when sizing
crtc_state->dp_m_n.tu and checking link bandwidth?

For UHBR SST (is_mst =3D=3D false), intel_dp_mtp_tu_compute_config() passes
ssc =3D false here and skips the is_mst remote_tu block that uses ssc =3D t=
rue.
Since fec_enable is false on UHBR, local_bw_overhead is 1000000 (0% margin),
and intel_dp_compute_link_config_wide() also passes bw_overhead_flags =3D 0.

When intel_panel_use_ssc() and sink DP_MAX_DOWNSPREAD_0_5 are set,
intel_dp_compute_symbol_tg() scales data_m[1] / data_n[1] up by +0.2506%
for 0.5% downspread, and intel_lt_phy_pll_is_ssc_enabled() enables SSC
under the same condition.  When the un-spread ratio falls within 0.25% of a
TU boundary or of 1.0, crtc_state->dp_m_n.tu is under-allocated for the
active SSC Data M/N (and programmed to the sink via
drm_dp_dpcd_write_payload()), or intel_dp_compute_symbol_tg() rejects the
symbol TG because data_m[1] > data_n[1].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D12
