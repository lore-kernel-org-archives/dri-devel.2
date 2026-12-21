Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7406606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyKGf3oa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 389B410E188;
	Mon, 21 Dec 2026 06:53:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B97BC10E188;
 Mon, 21 Dec 2026 06:53:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6264061381;
 Mon, 21 Dec 2026 06:53:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71751F000DA;
 Mon, 21 Dec 2026 06:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797836017;
 bh=psaLmmog2KD4Utz/QsHKemJUOlGKOt04mZX5/yO1tIk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HyKGf3oawCL14muPoK1UR5fduiyFCA7dyGxshIvHFoeJgbg6rjD7P2IrX42PNJudv
 7Z7kKuFe0xnq9bOl8XjxI3dVDHZzBOat1wYQpguVm/6MxEQzkjL2U0sv9G7G5nDzAk
 9LeGESEXHJdCgCoYJANLlu8s+fUBRZozUDHfZS/ZshAeo5TRPINsk5UFL7+2Tlymru
 BP3GbmqAa0ETh66m4n7GdlUWyQKNrUoKi5kz3a4Y1/gOakbRV/u7e1P7M71nfnErdz
 4TE+tgZC2VC+hZwvTwa7SmuXI8FOeI0Vnu+UTXzWdTom8ExfQk6rpYe5BERREP1c/X
 SKvLczEMJVGyg==
Message-ID: <sashiko-outbox-281039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <e3e7d6a3164f0c616ad42e983927eda923cde4f1.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
References: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
 <e3e7d6a3164f0c616ad42e983927eda923cde4f1.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:53:36 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/panel: checking new crtc_state->inherited breaks
  BIOS fastboot
- [Medium] drm/i915/panel: mode_valid() anchor check ignores joiner,
  DSC, commit limits
- [Low] drm/i915/panel: commit message contradicts anchor selection
  implementation
- [Low] drm/i915/panel: panel_vrr_stretch_ok() comment contradicts
  vsync_start check
--

commit 6c7311d997ec050369ef6c30ace15e72e73c934b
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This patch anchors full modesets on quirked MRR eDP panels to the highest
refresh rate fixed mode within the VRR range so subsequent refresh rate
changes can stay seamless via LRR.

> Each candidate is validated, starting
> from the highest vrefresh one: if the highest refresh rate mode can not be
> driven, the next lower refresh rate mode which can still drives the pipe
> and keeps the seamless switching within the remaining modes.
>
> [ ... ]
>
> the anchor is decided in one place for
> both the seamless switch and the first full modeset. Without a
> vrr_ref_mode, the fixed mode picked is the highest vrefresh one of the
> family of the requested mode, so that a later seamless switch to a higher
> vrefresh stays in the same clock family. The highest-vrefresh pick without
> a vrr_ref_mode is limited to the quirked MRR panels, panels without the
> quirk keep the closest fixed mode selection and are otherwise unaffected.

[Severity: Low]
Does the commit message match how the anchor selection is implemented?

panel_anchor_fixed_mode() does not take the requested mode or restrict
selection to its clock family; it picks the highest-vrefresh valid mode
across all of connector->panel.fixed_modes in list order rather than
descending vrefresh order.  Anchoring is also gated on
state->base.allow_modeset, so a !allow_modeset commit without a compatible
vrr_ref_mode still falls back to closest-vrefresh selection in
intel_panel_fixed_mode_vrr(..., NULL).

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..2ea44fc1874f5 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

[ ... ]

> +/*
> + * Stretching the vblank of @fixed_mode down to @vrefresh must stay with=
in
> + * the transcoder vtotal limit, and the vsync start must stay inside the
> + * active area.
> + */
> +static bool panel_vrr_stretch_ok(const struct drm_display_mode *fixed_mo=
de,
> +				 int vrefresh)
> +{
> +	u64 vtotal;
> +
> +	if (drm_mode_vrefresh(fixed_mode) =3D=3D vrefresh)
> +		return true;
> +
> +	vtotal =3D DIV_ROUND_CLOSEST_ULL(mul_u32_u32(fixed_mode->clock, 1000),
> +				       fixed_mode->htotal * vrefresh);
> +
> +	return vtotal <=3D VRR_STRETCH_VTOTAL_MAX &&
> +	       vtotal >=3D fixed_mode->vtotal - fixed_mode->vsync_start +
> +			 fixed_mode->vdisplay;
> +}

[Severity: Low]
Should this comment say "outside the active area"?  The check enforces
vtotal - (fixed_mode->vtotal - fixed_mode->vsync_start) >=3D vdisplay,
keeping vsync_start at or after vdisplay in vertical blanking.

[ ... ]

> +static const struct drm_display_mode *
> +panel_anchor_fixed_mode(struct intel_connector *connector)
> +{
> +	const struct drm_display_mode *fixed_mode, *best_mode =3D NULL;
> +
> +	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
> +		enum drm_mode_status status;
> +
> +		if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(fixed_mode)))
> +			continue;
> +
> +		if (best_mode &&
> +		    drm_mode_vrefresh(fixed_mode) <=3D drm_mode_vrefresh(best_mode))
> +			continue;
> +
> +		/*
> +		 * The connector mode_valid() resolves the mode to the closest
> +		 * fixed mode by integer vrefresh; if that is not this mode,
> +		 * the validation would be for a different timing. Skip the
> +		 * candidate instead of trusting the verdict.
> +		 */
> +		if (intel_panel_fixed_mode(connector, fixed_mode) !=3D fixed_mode)
> +			continue;
> +
> +		status =3D connector->base.helper_private->mode_valid ?
> +			connector->base.helper_private->mode_valid(&connector->base,
> +								   fixed_mode) :
> +			MODE_OK;

[Severity: Medium]
Can relying only on connector mode_valid() break valid lower-vrefresh
modesets or disable LRR?

For eDP, intel_dp_mode_valid_format() loops over for_each_joiner_candidate(=
),
so a high-vrefresh fixed mode that requires pipe joiner returns MODE_OK.
Replacing a single-pipe lower-vrefresh request with that anchor either fails
if no secondary pipe is free or allocates an extra joined pipe, which causes
intel_vrr_compute_config() to clear crtc_state->vrr.in_range and disable
both VRR and LRR.

For eDP DSC, intel_dp_mode_valid_format() only checks
dsc_max_compressed_bpp && dsc_slice_count without checking compressed link
bandwidth or per-pipe DSC support.  Stateless mode_valid() also ignores
per-commit limits such as bw_constrained, max_link_bpp_x16, and
multi-display CDCLK/bandwidth limits, and intel_dp_compute_config() has no
fallback to retry the requested lower-vrefresh mode if the anchor fails.

[ ... ]

> @@ -246,11 +366,49 @@ static int intel_panel_compute_config_vrr(struct in=
tel_atomic_state *state,
>  	const struct drm_display_mode *fixed_mode =3D NULL;
>  	int vrefresh, fixed_mode_vrefresh;
> =20
> +	/*
> +	 * On panels whose EDID preferred timing is not the highest refresh
> +	 * rate one, anchor the pipe on the highest refresh rate fixed mode
> +	 * on a full modeset. This keeps the pipe on the same clock family as
> +	 * the seamless switches that follow, including after a suspend/resume
> +	 * cycle which re-enables the pipe with a full modeset. Seamless
> +	 * updates keep the previous behaviour, an anchor switch there would
> +	 * not pass the !allow_modeset fastset checks anyway.
> +	 *
> +	 * Seamless refresh rate switching needs LRR, without it the anchor
> +	 * would only add link and pixel clock power for no benefit.
> +	 *
> +	 * A state inherited from the BIOS is not anchored either: keeping the
> +	 * clock family the firmware set up lets the initial fastset based
> +	 * commits keep the pipe running without a full modeset.
> +	 */
> +	if (state->base.allow_modeset &&
> +	    !crtc_state->inherited &&
> +	    HAS_LRR(to_intel_display(connector)) &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: Medium]
Should this check old_crtc_state->inherited instead of
crtc_state->inherited?

In intel_atomic_check(), new_crtc_state->inherited is cleared for every
non-internal commit before intel_atomic_check_config_and_link() calls
intel_panel_compute_config_vrr():

drivers/gpu/drm/i915/display/intel_display.c:intel_atomic_check() {
	...
	if (!state->internal)
		new_crtc_state->inherited =3D false;

	if (new_crtc_state->inherited !=3D old_crtc_state->inherited)
		new_crtc_state->uapi.mode_changed =3D true;
	...
}

As a result, !crtc_state->inherited is always true on the first client or
compositor commit after BIOS readout, so anchoring switches adjusted_mode
to the higher-vrefresh clock family and forces a full modeset with boot
flicker instead of a fastset.  Other fastboot checks like
allow_vblank_delay_fastset() inspect old_crtc_state->inherited.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8c81d177a20c19497e2=
23f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D2
