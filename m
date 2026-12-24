Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6643606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeoXErUW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A10710FE4E;
	Thu, 24 Dec 2026 09:25:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C55410FE4E;
 Thu, 24 Dec 2026 09:24:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3263260D75;
 Thu, 24 Dec 2026 09:24:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92921F000D9;
 Thu, 24 Dec 2026 09:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798104296;
 bh=AKfpiJhEKNiWHmqL87n/Y0AaBoc85WFneBzEc7XAuGs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TeoXErUW+bMlb2e0wmS9dnOyonVVsn1OaJrAFIsD3Iwh1kiwcaATlQzcY2DN001cN
 0CDcR9CvfpC1FSprw3wTXcmYZEyq45q3Zy5R/65sYT9OW6DQUMcCVQfFaTJaeI3sDp
 yF+OdLlbX2iZFDFf11ZBHOCIuIj1M5YFGgGElwOfLWJ1n6LnY28ZL1HP4Qi4jrfbEq
 b4+KLp6mYLXMuRba0q4DNDe5wmW42/RWoNOYxUCv4hj+dwwBaJJoRlXvzuOEuqmvEN
 E2d2NRgVGNDRc82Sy3HLtfM5oZzOM1owcyGFO+Nhq1PoMAHIrW1U1BQYr5wLLE/T9o
 t6s6AsBjbWezA==
Message-ID: <sashiko-outbox-287134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/19] drm/i915/dp: Account for the symbol TG in the
 MST BW calculations
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-9-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-9-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:24:56 +0000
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
- [Medium] drm/i915/dp: data_m truncation wraps TU in
  intel_dp_mtp_tu_compute_config()
- [Low] drm/i915/dp: commit message misstates local link SSC margin
  behavior
- [Low] drm/i915/dp: signed left-shift overflow in dfixed_const() for
  large MST PBN
--

commit 079860585be3a45cfcbe414bbf0842604bbbb2b4
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Account for the symbol TG in the MST BW calculations

This commit updates MST bandwidth and TU calculations to use the symbol
based timing generator effective bpp and overhead, uses crtc_clock and
crtc_hdisplay for DSC slice count lookup, and widens the PBN calculation
to 64 bits.

> Use the same SSC margin for the local link as for the payload, as the
> Data M/N has to fit with the SSC spread too.

[Severity: Low]
Is this description accurate for the local link?

In intel_dp_mtp_tu_compute_config(), the local link calls
intel_dp_mst_bw_params() with ssc =3D false, while the remote payload passes
ssc =3D true.

On the symbol TG path, intel_dp_symbol_tg_bw_params() only adds
DRM_DP_BW_OVERHEAD_SSC_REF_CLK when
intel_dp_symbol_tg_ssc_allowed(intel_dp) is true.  When local SSC is
disallowed (or without symbol TG), the local link omits the SSC margin.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/dr=
m/i915/display/intel_dp_mst.c
> index c85b060a1dad7..f40e2f3d1f6dd 100644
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
> +		ret =3D intel_dp_mst_bw_params(intel_dp, connector, crtc_state, false,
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

[Severity: Medium]
Can passing a large local_bw_bpp_x16 to intel_dp_mst_compute_m_n()
truncate data_m and wrap dp_m_n.tu below 64?

intel_dp_symbol_tg_bw_params() allows effective bpp values up to U16_MAX,
and intel_dp_mtp_tu_compute_config() passes it to compute_m_n() without
checking that the effective data rate fits the link.  With constant_n =3D
0x8000000, compute_m_n() truncates u32 *ret_m when data_m >=3D 32 * data_n.

With a tiny-htotal mode (e.g. hdisplay =3D 4, htotal =3D 4) and high dotclo=
ck
on a 1-lane UHBR10 SST DSC link, dsc_compute_link_config() relies solely
on this function to reject insufficient configs.  The wrapped dp_m_n.tu
passes tu <=3D 64, later hitting drm_WARN in intel_dp_compute_symbol_tg().

Checking that the effective data rate fits the link data rate before
calling intel_dp_mst_compute_m_n() would prevent the truncation.

[ ... ]

> @@ -371,7 +426,7 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomi=
c_state *state,
>  			 * enable SSC on the corresponding link.
>  			 */
>  			pbn.full =3D dfixed_const(intel_dp_mst_calc_pbn(adjusted_mode->crtc_c=
lock,
> -								      link_bpp_x16,
> +								      remote_bw_bpp_x16,
>  								      remote_bw_overhead));
>  			remote_tu =3D DIV_ROUND_UP(pbn.full, mst_state->pbn_div.full);

[Severity: Low]
Can intel_dp_mst_calc_pbn() return a PBN large enough to overflow the
signed left shift in dfixed_const()?

Although intel_dp_mst_calc_pbn() now widens the intermediate
multiplication to 64 bits for large remote_bw_bpp_x16, its signed int
result is still passed to dfixed_const(), which shifts signed int left by
12 before casting to u32.

On DISPLAY_VER >=3D 35 with a 2-pipe 3D frame-packing mode, tiny htotal,
and a DP compliance 12 bpc override, PBN can reach 600,689 (>=3D 2^19),
triggering UBSAN signed-shift overflow; on future platforms with PBN >=3D
2^20, dfixed_const() would silently truncate upper bits and wrap pbn.full.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D9
