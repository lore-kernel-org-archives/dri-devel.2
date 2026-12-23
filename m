Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96792606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6qb1QUM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03C9A10E676;
	Wed, 23 Dec 2026 04:32:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC97210E676;
 Wed, 23 Dec 2026 04:32:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C69656013B;
 Wed, 23 Dec 2026 04:32:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5771B1F000D9;
 Wed, 23 Dec 2026 04:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798000361;
 bh=Y7iAIEJEtSNCyJFebPuxLja55UwtSOtfyCTxmrtGivc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=e6qb1QUMb5RZNHjSSrr3whiRVFPoYxDiO2A39Vuui2Kul6vqH/hGNMumfBCXRIbYO
 sq2MD3Pa7Eb9TuFm+4Uvi6rBbPpXAD6Zp9R3lXiFmCpnSBqd3Dx4dq5dyCLvyI0Rq+
 t0GoCbsd4U8CyEJKOwsgxN8K1bITjFvxQAILFzK6li+EnQ4cY4QPIRJNsOxnXOMcHX
 /8SbEOnZWjQgYDO7JCKmxXEVdM7gPG0PZrNMNVzSSbT4mWUebG8Sy2W0N6q4K8fxIo
 9jU+ygcV7uavos5/1j79yEHybH+VaR9QtdPaSHJ7jQpyeAV6fndDfVJpc4TFepHpoS
 vowulZHCpgWYQ==
Message-ID: <sashiko-outbox-285498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 35+
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-uhbr13-v2-3-b75b5c02e0bf@intel.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
 <20261223-uhbr13-v2-3-b75b5c02e0bf@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:32:40 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: intel_dp_set_source_rates() exposes UHBR13.5 on
  LT PHY eDP
- [Medium] drm/i915/dp: UHBR13.5 TBT-alt reset hits
  intel_mtl_tbt_clock_select()
--

commit 6f9d15ac292f15105755fed304bfa3bdaa7a83ed
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Add UHBR13.5 to the source rates on display version 35+

This commit adds a xe3p_rates array including UHBR13.5 (1350000 kHz) to
intel_dp_set_source_rates() and selects it for display version 35 and later.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index e144b567e6af0..5ba582b28638f 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -602,7 +606,11 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
>  	drm_WARN_ON(display->drm,
>  		    intel_dp->source_rates || intel_dp->num_source_rates);
> =20
> -	if (DISPLAY_VER(display) >=3D 14) {
> +	if (DISPLAY_VER(display) >=3D 35) {
> +		source_rates =3D xe3p_rates;
> +		size =3D ARRAY_SIZE(xe3p_rates);
> +		max_rate =3D mtl_max_source_rate(intel_dp);
> +	} else if (DISPLAY_VER(display) >=3D 14) {

[Severity: Medium]
Does this expose 1350000 kHz on LT PHY eDP ports where the PLL table stops =
at
810000 kHz?

mtl_max_source_rate() only caps C10 PHY and Wildcat Lake, so on display
version 35+ it returns 2000000 kHz even for eDP.  If an eDP panel advertises
UHBR13.5 via DPCD without a VBT rate cap, intel_lt_phy_pll_calc_state() fai=
ls
modeset with -EINVAL because xe3plpd_lt_edp_tables[] ends at 810000 kHz.

Should mtl_max_source_rate() cap LT PHY eDP to 810000 kHz, or should
xe3plpd_lt_edp_tables[] include UHBR entries if the hardware supports them?

[Severity: Medium]
As reported by Kandpal, Suraj on v1 [1], can exposing 1350000 kHz on Type-C
ports hit MISSING_CASE(1350000) in intel_mtl_tbt_clock_select()?

If a DP-alt display running at UHBR13.5 is unplugged while the CRTC stays
active, intel_tc_port_link_reset_work() -> reset_link_commit() triggers a
modeset with 1350000 still in crtc_state->port_clock while tc_phy_connect()
falls back to TC_PORT_TBT_ALT.

intel_ddi_pre_pll_enable() then selects DPLL_ID_ICL_TBTPLL and
intel_mtl_tbt_clock_select() has no case for 1350000, so it warns and falls
back to XELPDP_DDI_CLOCK_SELECT_TBT_162.  Post-commit verification in
intel_pipe_config_compare() then fails on the port_clock mismatch.

[1] https://lore.kernel.org/r/DS4PPFE901A304FA3BA7439BF2C2091C3E1E35D2@DS4P=
PFE901A304F.namprd11.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-uhbr13-v2-=
0-b75b5c02e0bf@intel.com?part=3D3
