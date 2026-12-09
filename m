Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7B5606A33F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORVH1jQU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B91031120B8;
	Wed,  9 Dec 2026 10:11:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 618901120B8;
 Wed,  9 Dec 2026 10:11:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8AF52611DD;
 Wed,  9 Dec 2026 10:11:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275161F00936;
 Wed,  9 Dec 2026 10:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796811085;
 bh=I7HKxHEs6w+3ru7t+Qy69MlIHMhO11kBjD8+BtJvMco=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ORVH1jQUHxjfX0AIvkqjPlmb+g6WGu22ymdsLna3uQWOjL4APTRLzCcoN5SaCDNr8
 5uCOeI7ytFx6SwmWvDrGLoX06JtZpRxaeaxiS5SkTPx601xzsRZazmfUFGwgsncpiD
 j0c+U6JRJhr9Co6mmHvYJ/23OwfuSq+nAVqIrVfmBh563EK+GzIqYXJqOpHTK5mcSb
 qo5kgiZdqR+nM1qkZssUCGgslTkxc5Be++gGIQaIhX0jQWzJdlnMJGxTbphq77DRUO
 4FhOe8bsSMcKxnNUQIMrviXVhJyAUv0AS9/1zpheWIdoCpE+efdSawTC4SLOvH7dTI
 UJFrky+Ljvr4A==
Message-ID: <sashiko-outbox-258477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/i915/panel: anchor VRR on the highest vrefresh
 mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261209093611.1839943-3-cengjianeng@huaqin.corp-partner.google.com>
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261209093611.1839943-3-cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:11:24 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/i915/panel: VRR mode selection shrinks vtotal on all VRR
  panels
- [High] drm/i915/panel: unchecked vrefresh in anchor path causes
  div-by-zero
- [Medium] drm/i915/panel: unused vrefresh in
  intel_panel_fixed_mode_vrr_highest()
- [Medium] drm/i915/panel: panel_anchor_fixed_mode() breaks
  !allow_modeset fastsets
- [Medium] drm/i915/panel: resolution check breaks seamless VRR on
  scaled modes
- [Medium] drm/i915/panel: no-op mode check in panel_anchor_fixed_mode()
- [Medium] drm/i915/panel: intel_panel_fixed_mode_vrr() alters
  non-quirked panels
- [Low] drm/i915: couple VRR anchoring to EDID quirk with overlapping
  helper
--

commit 462199b6fd0ce54c33a06603cab8dd8dca1f50ba
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This patch adds helpers to select the highest refresh rate in-range fixed
mode as a VRR anchor on panels quirked with
DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE, and changes
intel_panel_fixed_mode_vrr() to pick the highest vrefresh mode in the
requested mode's family when no vrr_ref_mode is provided.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..35e3241ac596f 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

[ ... ]

> +static const struct drm_display_mode *
> +panel_anchor_fixed_mode(struct intel_connector *connector)
> +{
> +	const struct drm_display_mode *fixed_mode, *best_mode =3D NULL;
> +	int target_clock =3D 0;
> +	enum drm_mode_status status;
> +
> +	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
> +		if (!intel_vrr_is_in_range(connector, drm_mode_vrefresh(fixed_mode)))
> +			continue;
> +
> +		if (!best_mode ||
> +		    drm_mode_vrefresh(fixed_mode) > drm_mode_vrefresh(best_mode))
> +			best_mode =3D fixed_mode;
> +	}
> +
> +	if (!best_mode)
> +		return NULL;
> +
> +	status =3D intel_panel_mode_valid(connector, best_mode, &target_clock);
> +	if (status !=3D MODE_OK || target_clock !=3D best_mode->clock) {
> +		drm_dbg_kms(connector->base.dev,
> +			    "[CONNECTOR:%d:%s] VRR anchor mode " DRM_MODE_FMT
> +			    " rejected (%d, clock %d)\n",
> +			    connector->base.base.id, connector->base.name,
> +			    DRM_MODE_ARG(best_mode), status, target_clock);
> +		return NULL;
> +	}

[Severity: Medium]
Can this intel_panel_mode_valid() check ever reject best_mode?

The loop picks the first entry in connector->panel.fixed_modes with the
highest in-range vrefresh using strict >.  intel_panel_mode_valid() only
remaps through intel_panel_fixed_mode(), which walks the same list with
strict < on vrefresh distance and therefore always returns best_mode
itself with target_clock =3D=3D best_mode->clock and MODE_OK.

Because no dotclock or DP link bandwidth check is performed, the
rejection branch is dead code and an unusable highest-vrefresh mode will
still be forced instead of falling back to a lower-vrefresh fixed mode.

[ ... ]

> +static const struct drm_display_mode *
> +intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
> +				   const struct drm_display_mode *mode)
> +{
> +	const struct drm_display_mode *fixed_mode, *best_mode =3D NULL;
> +	int vrefresh =3D drm_mode_vrefresh(mode);

[Severity: Medium]
Is vrefresh supposed to be used here?  It is never read in
intel_panel_fixed_mode_vrr_highest(), which triggers -Wunused-variable
and fails builds with CONFIG_DRM_I915_WERROR=3Dy.

> +
> +	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
> +		int fixed_mode_vrefresh =3D drm_mode_vrefresh(fixed_mode);
> +
> +		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
> +			continue;
> +
> +		if (!is_vrr_compatible(fixed_mode, mode))
> +			continue;
> +
> +		if (fixed_mode->hdisplay !=3D mode->hdisplay ||
> +		    fixed_mode->vdisplay !=3D mode->vdisplay)
> +			continue;
> +
> +		if (!best_mode ||
> +		    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
> +			best_mode =3D fixed_mode;
> +	}
> +
> +	return best_mode ?: intel_panel_fixed_mode(connector, mode);
> +}

[Severity: High]
Can intel_panel_fixed_mode_vrr_highest() return a fixed mode slower than
the requested mode or outside the VRR range?

The loop omits the fixed_mode_vrefresh < vrefresh filter, and the
intel_panel_fixed_mode() fallback picks the closest vrefresh without
checking fixed_mode_vrefresh >=3D vrefresh or intel_vrr_is_in_range().

On a 1920x1080 VRR panel with 60 Hz and 120 Hz fixed modes, a scaled
1280x720@75Hz request fails is_vrr_compatible() and falls back to 60 Hz.

intel_panel_compute_config_vrr() then shrinks vtotal below vdisplay and
shifts vsync_start and vsync_end below vdisplay (or underflows u16),
programming invalid timings in intel_set_transcoder_timings().

> @@ -97,6 +214,23 @@ intel_panel_fixed_mode_vrr(struct intel_connector *co=
nnector,
>  	    !intel_vrr_is_in_range(connector, drm_mode_vrefresh(vrr_ref_mode)))
>  		return NULL;
> =20
> +	/*
> +	 * Without a vrr_ref_mode anchor the pipe at the highest vrefresh mode
> +	 * of the family of the requested mode, so that a later seamless switch
> +	 * to a higher vrefresh does not need a full modeset.
> +	 */
> +	if (!vrr_ref_mode)
> +		return intel_panel_fixed_mode_vrr_highest(connector, mode);

[Severity: Medium]
The commit message states that panels without the quirk are unaffected,
but intel_panel_fixed_mode_vrr() has no quirk check, so both this
!vrr_ref_mode branch and the resolution check below run on every
VRR-capable eDP panel.

On non-quirked panels, requesting a lower fixed mode such as 59.94 Hz
when a VRR-compatible 119.88 Hz mode exists now picks the higher mode
and recomputes vtotal from the rounded integer vrefresh instead of
keeping the exact fixed-mode timings.

> +
> +	/*
> +	 * A seamless update cannot change the resolution, that would need a
> +	 * full modeset. Modes of another resolution are still compatible when
> +	 * the sync polarity flags differ only, so filter them out explicitly.
> +	 */
> +	if (mode->hdisplay !=3D vrr_ref_mode->hdisplay ||
> +	    mode->vdisplay !=3D vrr_ref_mode->vdisplay)
> +		return NULL;

[Severity: Medium]
Does this resolution check break seamless VRR refresh-rate changes when
panel fitting is active?

When intel_panel_compute_config_vrr() calls intel_panel_fixed_mode_vrr(),
mode is still the unadjusted userspace resolution (for example 1280x720)
while vrr_ref_mode is old_crtc_state->hw.adjusted_mode at the panel's
native resolution (1920x1080).

This always returns NULL on scaled modes, discarding vrr_ref_mode even
though intel_pipe_fastset() supports panel-fitter updates.  The comment
is also inaccurate: is_vrr_compatible() already enforces exact hdisplay
and vdisplay equality via DRM_MODE_MATCH_TIMINGS_VRR.

[ ... ]

> @@ -246,11 +379,24 @@ static int intel_panel_compute_config_vrr(struct in=
tel_atomic_state *state,
>  	const struct drm_display_mode *fixed_mode =3D NULL;
>  	int vrefresh, fixed_mode_vrefresh;
> =20
> +	/*
> +	 * On panels whose EDID preferred timing is not the highest refresh
> +	 * rate one, anchor the pipe on the highest refresh rate fixed mode
> +	 * whenever it is (re)enabled. This keeps the pipe on the same clock
> +	 * family as the seamless switches that follow, including after a
> +	 * suspend/resume cycle which re-enables the pipe with a full modeset.
> +	 */
> +	if (crtc_state->hw.enable &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: High]
Can bypassing intel_panel_fixed_mode_vrr() here cause a divide-by-zero
in the vtotal calculation below?

When panel_anchor_fixed_mode() returns a mode, neither
intel_vrr_is_in_range(connector, vrefresh) nor
fixed_mode_vrefresh >=3D vrefresh is checked for the requested mode.

A local DRM master can submit a mode with htotal=3D1, vtotal=3D1, and
clock=3D262144 (yielding vrefresh=3D262144000) before intel_dp_compute_conf=
ig()
rejects invalid flags.  With an anchor htotal of 2048, 32-bit
adjusted_mode->htotal * vrefresh overflows to 0 in DIV_ROUND_CLOSEST(),
crashing the kernel.

Out-of-VRR-range requests also stop falling back to
intel_panel_compute_config_fixed_rr(): rates below min_vfreq stretch
vtotal outside the VRR range (and can truncate u16 vtotal), while rates
above the anchor shrink vtotal or underflow vsync_start and vsync_end.

[Severity: Low]
Should cross-clock-family anchoring be tied to
DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE while also adding
intel_panel_fixed_mode_vrr_highest()?

That EDID quirk only covers five panels whose preferred timing is not
the highest refresh rate, so non-quirked MRR VRR panels still hit the
same clock-family mismatch when __intel_display_driver_resume() restores
a 60 Hz mode with allow_modeset=3Dtrue and no old hardware state.

At the same time, intel_panel_fixed_mode_vrr_highest() adds a second
anchoring path that cannot cross clock families (since
is_vrr_compatible() requires matching clock and timings), contradicting
the commit message claim that anchoring is decided in one place.

>  	/*
>  	 * Attempt a VRR based refresh rate change if possible
>  	 * when userspace has forbidden a full modeset.
>  	 */
> -	if (!state->base.allow_modeset) {
> +	if (!state->base.allow_modeset && !fixed_mode) {

[Severity: Medium]
Does running panel_anchor_fixed_mode() before this check break
!allow_modeset fastsets on quirked panels?

intel_atomic_check_config() skips intel_modeset_pipe_config() whenever
!new_crtc_state->hw.enable, so crtc_state->hw.enable is always true here
and the !allow_modeset vrr_ref_mode lookup is skipped whenever
panel_anchor_fixed_mode() succeeds.

If BIOS fastboot starts the pipe on the 60 Hz clock family, a later
!allow_modeset commit is forced onto the 120 Hz anchor instead of
staying on old_crtc_state->hw.adjusted_mode, causing
drm_atomic_check_only() to reject it with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209093611.1839=
943-1-cengjianeng@huaqin.corp-partner.google.com?part=3D2
