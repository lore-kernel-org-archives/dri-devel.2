Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940A1606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne2DcIns
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00DC510FDB5;
	Tue, 15 Dec 2026 11:28:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5607010E4A8;
 Tue, 15 Dec 2026 11:27:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7275260E2B;
 Tue, 15 Dec 2026 11:27:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3DDF1F00936;
 Tue, 15 Dec 2026 11:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797334072;
 bh=W9R2uzMfi2bE5bdHwu/rOvtW24OZ57h5JYWGinPK57k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ne2DcIns8Oz9bD4ue/6kRwIDMuQHDU9On4hl6FcuNiZx9DoRbPbZ90CVNJE9lRGIn
 Vl4gLQQqy55rdThJ6u79WC5UgJPn3H8Rfgub889Fg+OLWu1XWjllqWe1AlEeELxSFb
 IjpqdHuwEMGPkYn6S0Wg4lm00SnxyXHfBgKR2vg0mEu3sr2BScw24yayhst1AjYqf/
 +UBADsaCG0S9ldNVHvEsYEsLAnHLzk5vhqhup2/pTkFN7ei4E7jUGIRIQwIfhSo+hA
 OmYDR001jTIL69nThf+shZngKACMYedNunhjfAK1Uf+pyXuxzS21eXhOOidkKz2Y41
 2IukobnLKB7aw==
Message-ID: <sashiko-outbox-270489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of
 the eDP PLL differs
To: =?utf-8?b?QW5kcsOpIEplcmxla2U=?= <andre@nadox.se>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:27:51 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915: skl_edp_ssc_copy_state() runs too late in
  intel_atomic_check()
- [Medium] drm/i915: skl_edp_ssc_copy_state() leaves update_m_n stuck
  true on fastset
- [Medium] drm/i915: skl_edp_ssc_copy_state() leaves DRRS dp_m2_n2
  uncompensated
- [Medium] drm/i915: skl_edp_ssc_matches() breaks seamless DRRS
  refresh-rate fastset
--

commit b9135bec564e760dacdeac41bee23ae618911767
Author: Andr=C3=A9 Jerleke <andre@nadox.se>

drm/i915: Avoid a modeset at boot if only the SSC of the eDP PLL differs

This commit allows fastset on Gen9 non-Broxton eDP panels when the only
difference from the GOP state is that the DPLL has SSC enabled with M/N
values scaled up by 0.25%.  It preserves the GOP PLL and M/N state on
fastset, releases the DPLL if a late full modeset is forced, and sets
DP_SPREAD_AMP_0_5 in DPCD when retraining with that PLL.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 19caae633d29f..e24df22a8298c 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -5060,6 +5060,64 @@ intel_compare_link_m_n(const struct intel_link_m_n=
 *m_n,
>  		m_n->link_n =3D=3D m2_n2->link_n;
>  }
> =20
> +/*
> + * The GOP may enable the spread spectrum clock on eDP, and then scales =
M/N up
> + * to make up for the lower average link clock (0.5% downspread, so 0.25=
% on
> + * average). We never enable SSC with these PLLs. If that is the only
> + * difference, the panel already gets the dotclock we want and there's n=
o need
> + * to turn it off and on again.
> + */
> +static bool skl_edp_ssc_matches(const struct intel_crtc_state *old_crtc_=
state,
> +				const struct intel_crtc_state *new_crtc_state)
> +{

[ ... ]

> +	/* + 0.25% */
> +	link_m =3D new_m_n->link_m + new_m_n->link_m / 400;
> +	data_m =3D new_m_n->data_m + new_m_n->data_m / 400;
> +
> +	/* allow for rounding differences */
> +	return abs_diff(old_m_n->link_m, link_m) <=3D 16 &&
> +		abs_diff(old_m_n->data_m, data_m) <=3D 256;
> +}

[Severity: Medium]
Can this break seamless M/N refresh-rate fastsets on Gen9 eDP panels with
DRRS_TYPE_SEAMLESS?

After boot keeps DPLL_CTRL1_SSC(0) set, a later refresh-rate switch computes
different dp_m_n values with update_m_n set.  skl_edp_ssc_matches() then
returns false because old_m_n and new_m_n are for different refresh rates,
causing PIPE_CONF_CHECK_PLL(dpll_hw_state) to fail on DPLL_CTRL1_SSC(0) and
forcing a full modeset (or -EINVAL when modesets are not allowed).

> +
> +/* Keep the parts of the state that were ignored because of skl_edp_ssc_=
matches() */
> +static void skl_edp_ssc_copy_state(const struct intel_crtc_state *old_cr=
tc_state,
> +				   struct intel_crtc_state *new_crtc_state)
> +{
> +	new_crtc_state->dpll_hw_state =3D old_crtc_state->dpll_hw_state;
> +	new_crtc_state->dp_m_n =3D old_crtc_state->dp_m_n;

[Severity: Medium]
Does this leave new_crtc_state->update_m_n stuck true on fastsets for Gen9
DRRS_TYPE_SEAMLESS eDP panels?

intel_dp_drrs_compute_config() sets update_m_n =3D true, and
intel_crtc_check_fastset() only clears it when old and new dp_m_n already
match.  Because dp_m_n is copied here later, update_m_n remains true during
commit and triggers unnecessary synchronous PSR disable/re-enable in
intel_psr_pre_plane_update(), widened vblank evasion, and redundant M1/N1
writes.

> +	new_crtc_state->hw.pipe_mode.crtc_clock =3D
> +		old_crtc_state->hw.pipe_mode.crtc_clock;
> +	new_crtc_state->hw.adjusted_mode.crtc_clock =3D
> +		old_crtc_state->hw.adjusted_mode.crtc_clock;
> +
> +	/* derived from crtc_clock, but the panel fitter may have changed */
> +	intel_crtc_compute_pixel_rate(new_crtc_state);
> +}

[Severity: Medium]
Does keeping the SSC-enabled DPLL leave new_crtc_state->dp_m2_n2
uncompensated for automatic DRRS?

intel_dp_drrs_compute_config() computes dp_m2_n2 from the nominal non-SSC
port_clock, and intel_drrs_activate() loads both dp_m_n and dp_m2_n2.  When
idle DRRS downclocking programs dp_m2_n2 into M1/N1 while 0.5% downspread
SSC is still active, the panel is driven 0.25% below the downclock mode
pixel clock.

[ ... ]

> @@ -6789,6 +6857,10 @@ int intel_atomic_check(struct drm_device *dev,
>  		    !intel_crtc_needs_fastset(new_crtc_state))
>  			continue;
> =20
> +		if (intel_crtc_needs_fastset(new_crtc_state) &&
> +		    skl_edp_ssc_matches(old_crtc_state, new_crtc_state))
> +			skl_edp_ssc_copy_state(old_crtc_state, new_crtc_state);
> +
>  		intel_crtc_state_dump(new_crtc_state, state,
>  				      intel_crtc_needs_modeset(new_crtc_state) ?
>  				      "modeset" : "fastset");

[Severity: Medium]
Is skl_edp_ssc_copy_state() called too late in intel_atomic_check()?

It overwrites crtc_clock and recomputes pixel_rate and pixel_rate_cdclk
after intel_crtc_min_cdclk(), intel_compute_global_watermarks(),
intel_bw_atomic_check(), intel_cdclk_atomic_check(), and
intel_atomic_check_crtcs() have already run on the lower non-SSC clock.

As a result, intel_pipe_fastset() programs WM_LINETIME from the stale clock,
and on panels whose pixel_rate_cdclk sits just below a SKL CDCLK step, CDCLK
is under-provisioned so the next non-modeset plane flip fails with -EINVAL
when intel_cdclk_atomic_check() tries to raise CDCLK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-i915-edp-s=
sc-v1-1-24763ef7a783@nadox.se?part=3D1
