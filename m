Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAC9606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJZme4Gn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBF3010FC33;
	Tue, 22 Dec 2026 18:56:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A0C010FC11;
 Tue, 22 Dec 2026 18:55:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2F45D60E88;
 Tue, 22 Dec 2026 18:55:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B44621F000D9;
 Tue, 22 Dec 2026 18:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965753;
 bh=E1xyTX6jeC35+NxVqo2vwSn4efx1AnNqu6zWkEq9IVg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cJZme4GncX7Z9DFNsoJ7BWGx6IfvZEg1HOI2PPr8c3sj36wPhCVqkwt+NvEYlrajO
 v0MyWu3gnocSOdLItWf/FWo3lwJKb+cyjKTaaDqm1PdDGuJLNqlRe6ad+DGkKyQwCp
 HgVQmCKJX3FoFKL17edsQnPDIOoQY9CiSKNlqgHZi814WxkjYQGwZdeOIZlcCkJzOz
 DyREndGAbadSx/UqqxcSe6ykWPPvXdJCLx6OMZOZWyPbCAE1Vji0YnPTxhDjm9fYet
 QOeDEUGc1Iys0Kw4coofePMSaG3Nj3mekU3iTqfvCCYmUFnd/mHt1t9p1vLjkMROcn
 jXd10aooPPlVA==
Message-ID: <sashiko-outbox-284855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 19/20] drm/i915/alpm: Introduce has_alpm to decouple
 from pr/psr2/lobf
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-20-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-20-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:55:53 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/alpm: fastset toggling has_alpm skips port and PHY
  LFPS setup
- [High] drm/i915/alpm: DP_RECEIVER_ALPM_CONFIG and PR_ALPM_CTL not
  cleared on DP PR disable
- [Medium] drm/i915/psr: sink DP_RECEIVER_ALPM_CONFIG left set on DP PR
  ALPM disable
- [Medium] drm/i915/psr: intel_psr_min_guardband() inflates guardband
  when DP ALPM cannot fit
--

commit bf27c05b28d376d7e1abbcbe91fb992940d83059
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Introduce has_alpm to decouple from pr/psr2/lobf

This commit introduces crtc_state->has_alpm in
intel_alpm_compute_config_late() to track ALPM enablement separately from
Panel Replay, PSR2, and LOBF, allowing DP2.1 Panel Replay to run with or
without AUX-less ALPM.

> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/=
i915/display/intel_alpm.c
> index b9f729dc1a69e..0b17f24549566 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -37,11 +37,12 @@ bool intel_alpm_aux_less_wake_supported(struct intel_=
dp *intel_dp)
>  	return intel_dp->alpm_dpcd & DP_ALPM_AUX_LESS_CAP;
>  }
> =20
> -bool intel_alpm_is_alpm_aux_less(struct intel_dp *intel_dp,
> -				 const struct intel_crtc_state *crtc_state)
> +bool intel_alpm_is_aux_less(struct intel_dp *intel_dp,
> +			    const struct intel_crtc_state *crtc_state)
>  {
> -	return intel_psr_needs_alpm_aux_less(intel_dp, crtc_state) ||
> -		(crtc_state->has_lobf && intel_alpm_aux_less_wake_supported(intel_dp));
> +	return crtc_state->has_alpm &&
> +	       (crtc_state->has_panel_replay ||
> +		(crtc_state->has_lobf && intel_alpm_aux_less_wake_supported(intel_dp))=
);
>  }

[Severity: High]
Can a fastset transition has_alpm from false to true without programming
the port and PHY LFPS registers?

intel_alpm_port_configure() and PHY MAC_TRANSMIT_LFPS setup only run on
full modesets in mtl_ddi_prepare_link_retrain(), while
intel_pipe_config_compare() does not compare has_alpm.

On DISPLAY_VER >=3D 30 with an AUX-less ALPM sink, an initial VRR modeset
leaves has_alpm false and zeroes PORT_ALPM_CTL and PORT_ALPM_LFPS_CTL.
Disabling VRR later keeps vrr.guardband unchanged, passes fastset checks,
and enables AUX-less ALPM in ALPM_CTL and DP_RECEIVER_ALPM_CONFIG.

Without port and PHY LFPS setup, the link cannot transmit LFPS wake
signals, causing main-link wake failures or a blank display.  Comparing
has_alpm in intel_pipe_config_compare() would force a full modeset when
ALPM state changes.

[ ... ]

> @@ -906,13 +918,12 @@ void intel_alpm_enable_sink(struct intel_dp *intel_=
dp,
>  {
>  	u8 val;
> =20
> -	if (!intel_psr_needs_alpm(intel_dp, crtc_state) && !crtc_state->has_lob=
f)
> +	if (!crtc_state->has_alpm)
>  		return;
> =20
>  	val =3D DP_ALPM_ENABLE | DP_ALPM_LOCK_ERROR_IRQ_HPD_ENABLE;
> =20
> -	if (crtc_state->has_panel_replay || (crtc_state->has_lobf &&
> -					     intel_alpm_aux_less_wake_supported(intel_dp)))
> +	if (intel_alpm_is_aux_less(intel_dp, crtc_state))
>  		val |=3D DP_ALPM_MODE_AUX_LESS;
> =20
>  	drm_dp_dpcd_write_byte(&intel_dp->aux, DP_RECEIVER_ALPM_CONFIG, val);

[Severity: Medium]
Does returning early here leave DP_RECEIVER_ALPM_CONFIG enabled on an
external DP sink when switching to Panel Replay without ALPM?

intel_psr_disable_locked() only clears DP_RECEIVER_ALPM_CONFIG when
!intel_dp->psr.panel_replay_enabled.  Because an external DP monitor is
not power-cycled across modesets, switching to a UHBR or short-vblank
Panel Replay mode without ALPM leaves sink and source ALPM state mismatched.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index 35825f637cdf0..147c6b24cfd89 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -2392,7 +2392,8 @@ static void intel_psr_disable_locked(struct intel_d=
p *intel_dp)
>  	if (intel_dp_is_edp(intel_dp))
>  		intel_snps_phy_update_psr_power_state(&dp_to_dig_port(intel_dp)->base,=
 false);
> =20
> -	if (intel_dp->psr.panel_replay_enabled && intel_dp_is_edp(intel_dp))
> +	/* DP Panel Replay may use ALPM as well, see intel_psr_needs_alpm() */
> +	if (intel_dp->psr.panel_replay_enabled)
>  		intel_alpm_disable(intel_dp);
> =20
>  	/* Disable PSR on Sink */

[Severity: High]
Does intel_alpm_disable() here leave PR_ALPM_CTL stale on the source and
DP_RECEIVER_ALPM_CONFIG enabled on the sink for DP Panel Replay?

intel_alpm_disable() only clears ALPM_CTL_ALPM_ENABLE and
ALPM_CTL_LOBF_ENABLE in ALPM_CTL, and the sink DP_RECEIVER_ALPM_CONFIG
clear below is skipped when panel_replay_enabled is true.

When an external DP2.1 sink switches to Panel Replay without ALPM (such as
at a UHBR link rate), lnl_alpm_configure() and intel_alpm_enable_sink()
both return early on !crtc_state->has_alpm, leaving stale PR_ALPM_CTL bits
and an active sink ALPM configuration mismatched with the source.

[ ... ]

> @@ -4782,15 +4802,18 @@ void intel_psr_compute_config_late(struct intel_d=
p *intel_dp,
>  int intel_psr_min_guardband(struct intel_crtc_state *crtc_state)
>  {
>  	struct intel_display *display =3D to_intel_display(crtc_state);
> +	bool is_edp =3D intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP);
>  	int psr_min_guardband;
>  	int wake_lines;
> =20
> -	if (!intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP))
> -		return 0;
> -
> -	if (crtc_state->has_panel_replay)
> +	/*
> +	 * ALPM is optional for DP Panel Replay. Reserve the AUX-less wake
> +	 * lines if AUX-less ALPM is possible, so that ALPM can be used.
> +	 */
> +	if (crtc_state->has_panel_replay &&
> +	    (is_edp || crtc_state->alpm_state.aux_less_possible))
>  		wake_lines =3D crtc_state->alpm_state.aux_less_wake_lines;
> -	else if (crtc_state->has_sel_update)
> +	else if (is_edp && crtc_state->has_sel_update)
>  		wake_lines =3D DISPLAY_VER(display) < 20 ?
>  			     psr2_block_count_lines(crtc_state->alpm_state.io_wake_lines,
>  						    crtc_state->alpm_state.fast_wake_lines) :

[Severity: Medium]
Can this inflate vrr.guardband to the maximum when aux_less_wake_lines
does not fit in the mode's vblank?

For DP Panel Replay, _panel_replay_compute_config() does not verify that
aux_less_wake_lines fits in vblank.  On a short-vblank mode exceeding
intel_vrr_max_guardband(), vrr.guardband is clamped to the maximum even
though intel_psr_needs_alpm() later disables ALPM.

That ties vrr.guardband to vrr.vmin, causing seamless LRR refresh-rate
transitions on DISPLAY_VER >=3D 30 to fail PIPE_CONF_CHECK_I(vrr.guardband)
and fall back to full modesets for no ALPM benefit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D19
