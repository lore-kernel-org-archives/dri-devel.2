Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A96A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obSTqXJf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78F7110FE31;
	Thu, 24 Dec 2026 09:19:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FF0110FE23;
 Thu, 24 Dec 2026 09:19:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 47DEC60D2E;
 Thu, 24 Dec 2026 09:19:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7BD61F000D9;
 Thu, 24 Dec 2026 09:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103940;
 bh=2fQwbKRjKAxlJ16MvD0Zxas5y6a2gHtZrI86V8cDeo4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=obSTqXJfucNsrOetY1LhAVWjSDrShvDD7CCcI1HAaNovFufYzqv1C6pUZYePgAxX2
 jejmasKEzjKmMvlZxhQOM/wZiPYo1EZaVdFBsMwfKaYexMsAjBGeNgRcWBM4QvjLKr
 grhprAV2CE1mG9kx9ckGu3JbOwe9w15dB+WL3NQ+Lm3st5AgK7KlqiXUVImk3L0MOH
 prOdhdT95pgZuMo0PkslWpEPSL2RFNxhKDH4adOYpbFTje1+Ol4d8lltzYXGPWUilt
 oZHXbSh1/7Vne4ZuqB75eezi8TZ6OTV1PEsP02oru02t8d/vh98xfJNykzgmSXj4g+
 gvtmmJoe90hcg==
Message-ID: <sashiko-outbox-287122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/19] drm/i915/dp: Check the symbol TG fit in the
 remaining SST BW paths
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-8-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-8-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:18:59 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/i915/dp: NULL intel_dp dereference for MST pipes in initial
  tunnel BW
- [Medium] drm/i915/dp: unadjusted YCbCr 4:2:0 bpp in
  intel_dp_config_required_rate()
- [Medium] drm/i915/dp: missing symbol TG check in eDP DSC mode
  validation shortcut
--

commit b4b09b46e8be64c25cb993b9f0f4c64413fcfa32
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Check the symbol TG fit in the remaining SST BW paths

This commit adds symbol timing generator fit and bandwidth checks to the
eDP DSC shortcut, the eDP link training fallback check, and
intel_dp_config_required_rate().

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 643261170ae6d..a06b98c917796 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -2418,6 +2418,35 @@ static int dsc_compute_compressed_bpp(struct intel=
_atomic_state *state,
>  		if (!intel_dp_get_connector_max_link_config(connector, limits, &max_li=
nk_config))
>  			return -EINVAL;
> =20
> +		/*
> +		 * The link config search is bypassed, so check here that the
> +		 * stream fits the symbol TG, if it is used with the max link
> +		 * config.
> +		 */
> +		if (intel_dp_use_symbol_tg(connector, false,
> +					   drm_dp_is_uhbr_rate(max_link_config.rate))) {
> +			const struct drm_display_mode *adjusted_mode =3D
> +				&pipe_config->hw.adjusted_mode;
> +			int num_joined_pipes =3D intel_crtc_num_joined_pipes(pipe_config);
> +			int dsc_slice_count =3D
> +				intel_dp_dsc_get_slice_count(connector,
> +							     adjusted_mode->crtc_clock,
> +							     adjusted_mode->crtc_hdisplay,
> +							     num_joined_pipes);
> +
> +			if (!dsc_slice_count ||
> +			    !is_bw_sufficient_for_dsc_config(connector, false,
> +							     max_link_config.rate,
> +							     max_link_config.lane_count,
> +							     adjusted_mode->crtc_clock,
> +							     adjusted_mode->hdisplay,
> +							     adjusted_mode->htotal,
> +							     dsc_slice_count,
> +							     pipe_config->output_format,
> +							     max_bpp_x16, 0))
> +				return -EINVAL;
> +		}

[Severity: Medium]
Does intel_dp_mode_valid_format() need the same symbol TG check in its eDP
DSC shortcut?

That path bypasses intel_dp_mode_valid_with_dsc() and sets dsc based only
on dsc_max_compressed_bpp and dsc_slice_count.  For a UHBR eDP mode that
does not fit uncompressed and also fails the symbol TG or bandwidth check
with DSC, mode validation still returns MODE_OK, advertising a mode that
dsc_compute_compressed_bpp() later rejects with -EINVAL.

[ ... ]

> @@ -3027,6 +3056,34 @@ int intel_dp_config_required_rate(struct intel_con=
nector *connector,
>  	int link_bpp_x16 =3D crtc_state->dsc.compression_enable ?
>  		crtc_state->dsc.compressed_bpp_x16 :
>  		fxp_q4_from_int(crtc_state->pipe_bpp);
> +	int dsc_slice_count =3D 0;
> +	bool is_mst =3D intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
> +	int required_rate;

[ ... ]

> +	required_rate =3D intel_dp_stream_link_required(connector, is_mst,
> +						      crtc_state->port_clock,
> +						      crtc_state->lane_count,
> +						      adjusted_mode->crtc_clock,
> +						      adjusted_mode->hdisplay,
> +						      adjusted_mode->htotal,
> +						      dsc_slice_count,
> +						      crtc_state->output_format,
> +						      link_bpp_x16, 0);

[Severity: High]
Can this cause a NULL pointer dereference in intel_dp_stream_link_required()
when allocating initial tunnel bandwidth for an active MST pipe?

allocate_initial_tunnel_bw_for_pipes() iterates over active pipes including
MST pipes and always passes intel_dp->attached_connector, where
connector->mst.dp is NULL.  With is_mst true, intel_dp_stream_link_required=
()
picks connector->mst.dp instead of intel_attached_dp(connector).

Once intel_dp_use_symbol_tg() returns true for MST,
intel_dp_symbol_tg_bw_params() -> intel_dp_symbol_tg_ssc_allowed()
dereferences that NULL intel_dp.  Using intel_attached_dp(connector)
unconditionally in intel_dp_stream_link_required() avoids this.

[Severity: Medium]
Should uncompressed link_bpp_x16 be computed with
intel_dp_output_format_link_bpp_x16() before passing crtc_state->output_for=
mat
to intel_dp_stream_link_required()?

intel_dp_symbol_tg_calc_cycles() expects link_bpp_x16 to already be halved
for uncompressed INTEL_OUTPUT_FORMAT_YCBCR420.  Passing unadjusted pipe_bpp
doubles the computed required rate, which can cause spurious -ENOSPC tunnel
bandwidth allocation failures in intel_dp_tunnel_atomic_compute_stream_bw().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D8
