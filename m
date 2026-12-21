Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD5606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL0QmalK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42F5E10E29D;
	Mon, 21 Dec 2026 05:49:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF4F610E03E;
 Mon, 21 Dec 2026 05:49:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6D73144088;
 Mon, 21 Dec 2026 05:49:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2864D1F000D9;
 Mon, 21 Dec 2026 05:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797832164;
 bh=4cvus8eHJI5UMRyz02ia1D7sjvFlIKKl0RkRmd1II4o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kL0QmalKBq7l/fKHHvHrjrCKck4oUa2HqcudEnWxTGoPrCOUQZFzOdmEiREdF1A+R
 M3uMQI5rXtUKcH1GZK+YU9nl+9OWTHWrhZcFkCSaxFhhPN95j1Y0/XE0Y79D0S3zRW
 DQRyKuXWORSbCYA+8jgx/m4ngra99l4ZOsDrW7chCv3logdd8mPf5UuIktO611s5rg
 xx54EHGwqja0vefDALb2k7xaqxBcWsIjr82cuYj3ofN4VhjuvxMEDfakv5XUV/DlSs
 yO4xglHLN1AzcSjCbkWQBI20LyPsM799sB+j/8WB0P3dwhOulJXHmsW4TG5OxVe+sp
 eQdLKt8HISPpw==
Message-ID: <sashiko-outbox-280993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <7dbe79d710b1abb9229a8df48a32a4e9d5dfef18.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
References: <sashiko-outbox-268116@kernel.org>
 <7dbe79d710b1abb9229a8df48a32a4e9d5dfef18.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:49:22 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/i915/panel: panel_anchor_fixed_mode() skips valid
  lower-rate VRR anchors
- [Medium] drm/i915/panel: panel_anchor_fixed_mode() accepts
  joiner/unfeasible anchors
- [Medium] drm/i915/panel: missing intel_mode_valid() and vtotal_max
  check in VRR anchor
- [Medium] drm/i915/panel: VRR anchoring enabled on DISPLAY_VER =3D=3D 11
  without HAS_LRR
- [Medium] drm/i915/panel: intel_panel_fixed_mode_vrr() alters unquirked
  VRR panels
- [Low] drm/i915/panel: overloads core EDID preferred-mode quirk for VRR
  anchor policy
--

commit 8af318cbf39b7d30bfc25fb05bafb7fdc2ae17b8
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This patch adds VRR anchor mode selection for quirked multi-refresh-rate
panels on full modesets and updates intel_panel_fixed_mode_vrr() to pick
the highest vrefresh mode within the requested mode's VRR family when no
vrr_ref_mode is present.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..a7587e70e4afd 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

[ ... ]

> @@ -82,6 +83,166 @@ static bool is_vrr_compatible(const struct drm_displa=
y_mode *mode1,
>  			      DRM_MODE_MATCH_3D_FLAGS);
>  }

[ ... ]

> +static const struct drm_display_mode *
> +panel_anchor_fixed_mode(struct intel_connector *connector)
> +{
> +	const struct drm_display_mode *fixed_mode, *best_mode =3D NULL;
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
> +	enum drm_mode_status status;
> +
> +	status =3D connector->base.helper_private->mode_valid ?
> +		connector->base.helper_private->mode_valid(&connector->base, best_mode=
) :
> +		MODE_OK;
> +	if (status !=3D MODE_OK) {
> +		drm_dbg_kms(connector->base.dev,
> +			    "[CONNECTOR:%d:%s] VRR anchor mode " DRM_MODE_FMT
> +			    " rejected (%d)\n",
> +			    connector->base.base.id, connector->base.name,
> +			    DRM_MODE_ARG(best_mode), status);
> +		return NULL;
> +	}
> +
> +	return best_mode;
> +}

[Severity: Medium]
Should mode_valid() be checked inside the loop rather than only on the
single highest-vrefresh candidate?

On a quirked panel with three or more VRR-range fixed modes (for example
60 Hz, 120 Hz, and 165 Hz), if link training fallback causes only the
165 Hz mode to fail mode_valid(), this drops anchoring completely instead
of selecting 120 Hz and breaks seamless 60 Hz <-> 120 Hz switching.
Returning NULL also falls through to intel_panel_fixed_mode_vrr_highest(),
which does not call mode_valid() and can re-pick the rejected mode.

[Severity: Medium]
Is connector->base.helper_private->mode_valid() enough to ensure the
anchor mode will not fail downstream atomic checks or force pipe joiner?

For eDP, intel_dp_mode_valid_format() accepts multi-pipe joiner candidates
regardless of pipe availability and skips intel_dp_mode_valid_with_dsc()
link-bandwidth checks, while also ignoring dynamic limits such as
max_bpp_x16 or CDCLK/DBUF constraints.  Once adjusted_mode is overwritten
with the anchor, neither intel_dp_compute_config() nor the retry loop in
intel_atomic_check_config_and_link() falls back to the requested lower
refresh rate, so a valid 60 Hz modeset can fail with -EINVAL or, if joiner
is allocated, have intel_vrr_compute_config() clear crtc_state->vrr.in_range
and disable VRR and LRR.

[Severity: Medium]
Can panel_anchor_fixed_mode() and the subsequent vtotal stretching in
intel_panel_compute_config_vrr() bypass intel_mode_valid() and the Gen 11+
vtotal_max limit of 8192?

connector->panel.fixed_modes comes directly from raw EDID probed modes,
and helper_private->mode_valid() never calls intel_mode_valid().  Even if
the unstretched anchor is valid, stretching a high-refresh anchor (such as
2560x1600 at 240 Hz stretched down to 48 Hz) pushes adjusted_mode->vtotal
past 8192, which intel_set_transcoder_timings() then programs directly into
TRANS_VTOTAL and TRANS_VSYNC.

[ ... ]

> +static const struct drm_display_mode *
> +intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
> +				   const struct drm_display_mode *mode)
> +{
> +	const struct drm_display_mode *fixed_mode, *best_mode =3D NULL;
> +	int vrefresh =3D drm_mode_vrefresh(mode);
> +
> +	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
> +		int fixed_mode_vrefresh =3D drm_mode_vrefresh(fixed_mode);
> +
> +		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
> +			continue;
> +
> +		/*
> +		 * VRR can only stretch the vblank down, a fixed mode slower
> +		 * than the requested vrefresh can not reach it.
> +		 */
> +		if (fixed_mode_vrefresh < vrefresh)
> +			continue;
> +
> +		if (!is_vrr_compatible(fixed_mode, mode))
> +			continue;
> +
> +		if (fixed_mode->hdisplay !=3D mode->hdisplay ||
> +		    fixed_mode->vdisplay !=3D mode->vdisplay)
> +			continue;
> +
> +		/*
> +		 * An exact vrefresh match matches the requested mode, keep
> +		 * its exact timings instead of re-rounding them via the
> +		 * highest vrefresh mode of the family.
> +		 */
> +		if (fixed_mode_vrefresh =3D=3D vrefresh)
> +			return fixed_mode;
> +
> +		if (!best_mode ||
> +		    fixed_mode_vrefresh > drm_mode_vrefresh(best_mode))
> +			best_mode =3D fixed_mode;
> +	}

[ ... ]

> @@ -97,6 +258,14 @@ intel_panel_fixed_mode_vrr(struct intel_connector *co=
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
Does this unconditional dispatch to intel_panel_fixed_mode_vrr_highest()
change full-modeset selection on unquirked VRR panels, contradicting the
commit message claim that panels without the quirk are unaffected?

On an unquirked VRR panel with multiple pixel-clock families, an
allow_modeset=3Dtrue commit requesting a lower-refresh mode whose timings
match a higher-dotclock family (for example a virtual VRR mode with an
extended vertical front porch) now stays locked to that higher-dotclock
family instead of dropping to a closer lower-dotclock fixed mode for power
savings as intended by 4a2bdf0c87c7 ("drm/i915/panel: Attempt VRR based
refresh rate change for !allow_modeset").

Also, within a single is_vrr_compatible() family all modes share clock,
horizontal timings, and vsync offsets, so intel_panel_compute_config_vrr()
produces the same adjusted_mode whether the highest or closest vrefresh
fixed mode is chosen.  The hdisplay and vdisplay check in
intel_panel_fixed_mode_vrr_highest() is also redundant because
is_vrr_compatible() already compares them via drm_mode_match_timings_vrr().

[ ... ]

> @@ -246,11 +414,39 @@ static int intel_panel_compute_config_vrr(struct in=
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
> +	 */
> +	if (state->base.allow_modeset &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: Low]
Should i915 VRR dotclock anchoring be gated on the core EDID preferred-mode
quirk DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE?

Commit "drm/edid: prefer the highest vrefresh native mode for adaptive sync
panels" already adds CSOT MNE007QB5-2 to the core EDID quirk table
specifically to opt into i915 VRR anchoring.  Conversely, any panel later
added to that core quirk for another driver or purely to fix EDID
preferred-mode ordering will silently force i915 to run at the highest
dotclock on all full modesets, regressing power efficiency when userspace
requests a lower refresh rate.

[Severity: Medium]
Should VRR anchoring also require HAS_LRR(display) instead of running on
DISPLAY_VER =3D=3D 11?

intel_vrr_is_in_range() is true whenever HAS_VRR(display) holds
(DISPLAY_VER >=3D 11), but intel_vrr_compute_config() only sets
crtc_state->update_lrr when HAS_LRR(display) is true (DISPLAY_VER >=3D 12).
On DISPLAY_VER =3D=3D 11, intel_pipe_config_compare() therefore rejects
fastsets whenever crtc_vtotal or vertical sync timings change, so anchoring
increases pixel clock and link power with no seamless VRR switching
benefit and breaks existing seamless M/N DRRS fastsets because update_m_n
does not exempt crtc_vtotal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2dc04ed6ba30719b402=
05122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D2
