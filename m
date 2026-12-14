Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C93606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7jWlLfw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7259D10F361;
	Mon, 14 Dec 2026 08:38:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C11D710F359;
 Mon, 14 Dec 2026 08:38:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 64F5142224;
 Mon, 14 Dec 2026 08:38:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19D541F01563;
 Mon, 14 Dec 2026 08:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797237483;
 bh=HpGOaGFND+BuMniGB7Lk6CIBxqctMeRzT4QJFW72Yno=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l7jWlLfwVRfXsaO9ZBzAW4dm2HbXCxCU3W++JKqBsRNUkNF9ZE6tKBq95fE6U6zNE
 x0sqAnVYbS8mWYJEvM7iMjjqwOj3VoUJl3gg87APpt5FOmSPLkNENz6wgTtIGr5KrP
 zYqzvntLm+oYPEIyhQmG3F2GOA/ZbHq/TNmuKDSpGdbboeOc3jTs+wrazBZjLMCipp
 XzCiySr0+WZ/WVUbO4af0bS+Fk7mX0gVNhwAITzNI+XE1bCvBEd4i1k0pCv9VXbDav
 M6BCtrjsKRnIPxJ5HzbeKjtcwfO0YgftLiKVbmHTskh/IaDhbwKEfm1UZfVL8yQvkL
 jyd+xgxvqzQvA==
Message-ID: <sashiko-outbox-268130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214081631.1543137-3-cengjianeng@huaqin.corp-partner.google.com>
References: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261214081631.1543137-3-cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:38:02 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/i915: intel_panel_fixed_mode_vrr_highest() drops vrefresh
  and VRR checks
- [High] drm/i915/panel: intel_panel_compute_config_vrr() skips vrefresh
  range checks
- [Medium] drm/i915: intel_panel_fixed_mode_vrr() breaks scaled-mode VRR
  fastsets
- [Medium] drm/i915: panel_anchor_fixed_mode() bypasses allow_modeset
  VRR fastset check
- [Medium] drm/i915/panel: panel_anchor_fixed_mode() bypasses DP link
  and clock checks
- [Medium] drm/i915/panel: intel_panel_fixed_mode_vrr_highest() alters
  fractional timings
- [Low] drm/i915/panel: tautological validation in
  panel_anchor_fixed_mode()
- [Low] drm/i915/panel: panel_has_mrr_fixed_modes() ignores refresh rate
  equality
- [Low] drm/i915/panel: duplicate intel_panel_fixed_mode() prototype in
  intel_panel.c
--

commit 9ddd2535f9d899cc999a0631e3f13a3f5097f641
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This commit adds helpers in intel_panel.c to select the highest refresh rate
VRR fixed mode as the anchor on quirked MRR panels and when no vrr_ref_mode
is available, and adds a resolution check when matching against vrr_ref_mod=
e.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..a6f83dac9bc81 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c
> @@ -72,6 +72,10 @@ static bool is_best_fixed_mode(struct intel_connector =
*connector,
>  		abs(drm_mode_vrefresh(best_mode) - vrefresh);
>  }
> =20
> +const struct drm_display_mode *
> +intel_panel_fixed_mode(struct intel_connector *connector,
> +		       const struct drm_display_mode *mode);
> +

[Severity: Low]
intel_panel_fixed_mode() is already declared in intel_panel.h, which is
included by this file, so this forward declaration is redundant and can be
dropped.

[ ... ]

> +static bool panel_has_mrr_fixed_modes(struct intel_connector *connector)
> +{
> +	const struct drm_display_mode *mode1;
> +
> +	list_for_each_entry(mode1, &connector->panel.fixed_modes, head) {
> +		const struct drm_display_mode *mode2 =3D mode1;
> +
> +		list_for_each_entry_continue(mode2, &connector->panel.fixed_modes, hea=
d) {
> +			if (mode1->hdisplay !=3D mode2->hdisplay ||
> +			    mode1->vdisplay !=3D mode2->vdisplay)
> +				continue;
> +
> +			if (intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode1)) &&
> +			    intel_vrr_is_in_range(connector, drm_mode_vrefresh(mode2)))
> +				return true;
> +		}
> +	}
> +
> +	return false;
> +}

[Severity: Low]
Should this check drm_mode_vrefresh(mode1) !=3D drm_mode_vrefresh(mode2)?

is_alt_fixed_mode() allows multiple fixed modes with the same resolution and
refresh rate (differing in blanking or sync polarity), so a panel with two
same-rate modes in the VRR range will trigger anchoring even though it does
not expose different refresh rates.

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

[Severity: Low]
Can this rejection branch ever be reached?

The loop above selects best_mode from connector->panel.fixed_modes using
strict >, so no earlier entry in the list has the same vrefresh.
intel_panel_mode_valid() calls intel_panel_fixed_mode(), which scans the
same list with strict < on vrefresh distance, so it always maps best_mode
back to itself and returns MODE_OK with target_clock =3D=3D best_mode->cloc=
k.

> +
> +	return best_mode;
> +}

[Severity: Medium]
Can panel_anchor_fixed_mode() force a pixel clock that exceeds DP link, DSC,
or dotclock limits?

connector->panel.fixed_modes is populated directly from the EDID without
filtering by link or clock constraints; intel_dp_mode_valid() enforces
intel_dp_mode_valid_m_n() and intel_dp_mode_valid_format() only after
intel_panel_mode_valid(). On a quirked panel where 120Hz exceeds current
link limits (for example after a link training fallback) while 60Hz is
valid, anchoring on 120Hz causes intel_dp_compute_formats() to reject a
valid 60Hz modeset with -EINVAL with no fallback.

[ ... ]

> +static const struct drm_display_mode *
> +intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
> +				   const struct drm_display_mode *mode)
> +{
> +	const struct drm_display_mode *fixed_mode, *best_mode =3D NULL;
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

[Severity: Medium]
Does replacing a lower-refresh VRR-compatible fixed mode with the highest
refresh mode in the same clock family alter exact fractional timings on
non-quirked panels?

If a panel exposes 120.00Hz and 59.94Hz in the same pixel clock family,
requesting 59.94Hz now picks the 120Hz fixed mode. Because
fixed_mode_vrefresh (120) differs from vrefresh (60),
intel_panel_compute_config_vrr() recomputes vtotal and vsync from
integer-rounded drm_mode_vrefresh(), overwriting the exact 59.94Hz EDID
timings with a rounded 60.00Hz timing. This path runs on all VRR panels,
contradicting the commit message claim that unquirked panels are unaffected.

> +
> +	return best_mode ?: intel_panel_fixed_mode(connector, mode);
> +}

[Severity: High]
Can intel_panel_fixed_mode_vrr_highest() return a fixed mode slower than
requested or outside the panel VRR range?

The loop omits a fixed_mode_vrefresh < drm_mode_vrefresh(mode) check, and
the fallback to intel_panel_fixed_mode() drops both intel_vrr_is_in_range()
and fixed_mode_vrefresh >=3D vrefresh. On a 48-120Hz VRR panel with 60Hz and
120Hz fixed modes, requesting a panel-fitted 1280x720@75Hz mode falls back
to the 60Hz mode, causing intel_panel_compute_config_vrr() to shrink
adjusted_mode->vtotal below vdisplay and program illegal VTOTAL < VACTIVE
timings and a wrapped negative guardband into TRANS_VRR_CTL.

Because intel_panel_fixed_mode_vrr() delegates here unconditionally when
vrr_ref_mode is NULL, this regression affects all VRR panels, not just
quirked ones.

[ ... ]

> @@ -97,6 +213,23 @@ intel_panel_fixed_mode_vrr(struct intel_connector *co=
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
Does this resolution check break seamless VRR refresh-rate switches whenever
panel-fitter scaling is active?

When intel_panel_compute_config_vrr() runs, adjusted_mode still holds the
userspace-requested scaled resolution (for example 1280x720), while
old_crtc_state->hw.adjusted_mode holds the native panel fixed mode (for
example 1920x1080). This check rejects every scaled mode, dropping the
vrr_ref_mode clock-family constraint and causing !allow_modeset fastsets to
fail with -EINVAL on panels whose refresh rates use different pixel clocks.

The comment above is also inaccurate: is_vrr_compatible() uses
DRM_MODE_MATCH_TIMINGS_VRR, and drm_mode_match_timings_vrr() already
requires hdisplay and vdisplay to match.

[ ... ]

> @@ -246,11 +378,24 @@ static int intel_panel_compute_config_vrr(struct in=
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
Can bypassing intel_panel_fixed_mode_vrr() here let an unvalidated userspace
refresh rate reach the vtotal division in intel_panel_compute_config_vrr()?

Because panel_anchor_fixed_mode() does not check
intel_vrr_is_in_range(connector, vrefresh) or fixed_mode_vrefresh >=3D vref=
resh
on adjusted_mode, out-of-range modes no longer fall back to
intel_panel_compute_config_fixed_rr(). A crafted mode submitted via
DRM_IOCTL_MODE_ATOMIC (even with TEST_ONLY, using e.g. htotal =3D 37,
vtotal =3D 1, DRM_MODE_FLAG_INTERLACE, which intel_dp_compute_config() reje=
cts
only after intel_panel_compute_config()) can overflow 32-bit
adjusted_mode->htotal * vrefresh to 0 when the anchor htotal is a multiple
of 128, triggering a divide-by-zero oops in DIV_ROUND_CLOSEST().

For ordinary out-of-range modes, requesting a rate above the anchor (such as
240Hz on a 120Hz panel) shrinks vtotal below vdisplay and programs illegal
VTOTAL < VACTIVE timings and a wrapped negative guardband into TRANS_VRR_CT=
L,
while a very low rate (such as 2Hz) silently truncates u16
adjusted_mode->vtotal.

> +
>  	/*
>  	 * Attempt a VRR based refresh rate change if possible
>  	 * when userspace has forbidden a full modeset.
>  	 */
> -	if (!state->base.allow_modeset) {
> +	if (!state->base.allow_modeset && !fixed_mode) {

[Severity: Medium]
Does anchoring before the !state->base.allow_modeset path break fastboot
takeover and seamless commits on quirked panels?

intel_atomic_check_config() only calls intel_modeset_pipe_config() when
new_crtc_state->hw.enable is true, so crtc_state->hw.enable is always true
here and does not gate anchoring on pipe enable or resume transitions. When
firmware boots on the lower-clock EDID preferred timing,
panel_anchor_fixed_mode() overrides fixed_mode before the vrr_ref_mode
lookup runs, changing crtc_clock/port_clock and causing
intel_pipe_config_compare() to reject !allow_modeset fastsets with -EINVAL
or force a full modeset blink.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081631.1543=
137-1-cengjianeng@huaqin.corp-partner.google.com?part=3D2
