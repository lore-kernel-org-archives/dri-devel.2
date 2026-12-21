Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11019606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm+CHiLf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7258710E082;
	Mon, 21 Dec 2026 06:28:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E629610E082;
 Mon, 21 Dec 2026 06:28:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 918A7403C1;
 Mon, 21 Dec 2026 06:28:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A531F000D9;
 Mon, 21 Dec 2026 06:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797834500;
 bh=MV2SRA8YXIzbQFm5myhxY7V+I1sCIhbXXG/LrArIOOI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gm+CHiLf+dcwgauQcj6I/btiDUhbgfjAFULt6YSNSBITKjoDiUwNR0ToushZLdrr1
 +EU4E/olv0oPnn4UmvoHHCmBBV6qVsxbFYfKtqWC1/YdMRSE336pKvtcuZAeLXTPXD
 hSXtMMJ2jRF2kxwrVkuypxyp8XwMmqebW3HZOJ+QIO3JFcBwshKguBPNtdnksMcc6g
 /uCvQvlOC8kEzK9JD+4yB/LWLlrH380bnDTQldkacdZmLjwZIOIyQgipgfWqZUlLt/
 NkzgU/qNSxYdNu3764VwGnBDEqbEZ98GM0p3k9raX7K5r20hgvXTsNFPMb6o0/skTa
 K2XZM0S2hxEkQ==
Message-ID: <sashiko-outbox-281019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <246787c22d95c32078e52030470a42b6bb826939.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
References: <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
 <246787c22d95c32078e52030470a42b6bb826939.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:28:19 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/i915/panel: anchor selection lacks fallback for
  atomic_check limits
- [Medium] drm/i915/panel: VRR anchor gated on EDID quirk breaks
  fastboot and power
- [Medium] drm/i915/panel: panel_anchor_fixed_mode() validates wrong
  fixed-mode clock
- [Medium] drm/i915/panel: seamless VRR switch bypasses
  VRR_ANCHOR_VTOTAL_MAX check
- [Medium] drm/i915/panel: 32-bit signed overflow in stretched VRR
  vtotal calculation
- [Medium] drm/i915/panel: fallback to
  intel_panel_fixed_mode_vrr_highest() bypasses checks
- [Medium] drm/i915/panel: VRR anchor mode_valid() allows joiner modes
  that disable VRR/LRR
- [Low] drm/i915/panel: redundant intel_panel_fixed_mode_vrr_highest()
  anchor path
--

commit f723772ea11ad60cff13e87176ca2dcaedfb80c0
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This patch anchors full modesets on quirked multi-refresh-rate panels to the
highest valid refresh rate fixed mode within the VRR range on HAS_LRR
platforms, and adds a highest-vrefresh selection path when no vrr_ref_mode
is provided.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..dfc58e8d6ecae 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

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
> +		status =3D connector->base.helper_private->mode_valid ?
> +			connector->base.helper_private->mode_valid(&connector->base,
> +								   fixed_mode) :
> +			MODE_OK;
> +		if (status !=3D MODE_OK) {

[Severity: Medium]
Can calling helper_private->mode_valid() on fixed_mode validate the wrong
clock when two fixed modes round to the same integer drm_mode_vrefresh()?

For eDP, intel_dp_mode_valid() calls intel_panel_mode_valid(), which looks
up intel_panel_fixed_mode(connector, mode) and overwrites target_clock with
that mode's clock.  Because is_best_fixed_mode() uses a strict less-than
comparison, ties on integer vrefresh always return the first matching entry
in connector->panel.fixed_modes.

If the first 120 Hz timing fails with MODE_CLOCK_HIGH, a lower-clock
alternate timing that also rounds to 120 Hz (such as 119.88 Hz or reduced
blanking) will be validated against the rejected timing's clock and falsely
rejected, losing the high-refresh anchor.

[Severity: Medium]
Can mode_valid() accept a high-refresh fixed mode that requires pipe joiner
and then break single-pipe modesets or disable VRR/LRR?

For eDP panels with VBT pipe_joiner_enable (or force_joined_pipes > 1),
intel_dp_mode_valid_format() iterates for_each_joiner_candidate() and
returns MODE_OK even when single-pipe operation is impossible.  Anchoring a
60 Hz request on such a mode causes intel_dp_compute_link_config() to fail
with -EINVAL if the CRTC cannot join pipes.

Even when pipe joiner succeeds, intel_vrr_compute_config() clears
crtc_state->vrr.in_range whenever crtc_state->joiner_pipes is set,
disabling both VRR and seamless LRR switching while consuming an extra pipe.

[ ... ]

> + * Modes the panel fitter would need to scale are not considered: the pi=
pe is
> + * always driven at the resolution of @mode, so @mode itself still gets =
picked
> + * when no unscaled fixed mode of its family can reach its vrefresh.
> + */
> +static const struct drm_display_mode *
> +intel_panel_fixed_mode_vrr_highest(struct intel_connector *connector,
> +				   const struct drm_display_mode *mode)
> +{

[ ... ]

> +		if (!is_vrr_compatible(fixed_mode, mode))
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
> +
> +	/*
> +	 * Modes the panel fitter would need to scale do not match any fixed
> +	 * mode family above, pick the closest fixed mode that can reach the
> +	 * requested vrefresh for them.
> +	 */
> +	if (best_mode)
> +		return best_mode;
> +
> +	list_for_each_entry(fixed_mode, &connector->panel.fixed_modes, head) {
> +		int fixed_mode_vrefresh =3D drm_mode_vrefresh(fixed_mode);
> +
> +		if (!intel_vrr_is_in_range(connector, fixed_mode_vrefresh))
> +			continue;
> +
> +		if (fixed_mode_vrefresh < vrefresh)
> +			continue;
> +
> +		if (is_best_fixed_mode(connector, vrefresh,
> +				       fixed_mode_vrefresh, best_mode))
> +			best_mode =3D fixed_mode;
> +	}
> +
> +	return best_mode;
> +}

[ ... ]

> @@ -97,6 +261,19 @@ intel_panel_fixed_mode_vrr(struct intel_connector *co=
nnector,
>  	    !intel_vrr_is_in_range(connector, drm_mode_vrefresh(vrr_ref_mode)))
>  		return NULL;
> =20
> +	/*
> +	 * Without a vrr_ref_mode anchor the pipe at the highest vrefresh mode
> +	 * of the family of the requested mode, so that a later seamless switch
> +	 * to a higher vrefresh does not need a full modeset. This is only done
> +	 * for the quirked MRR panels, keep the closest fixed mode selection
> +	 * otherwise.
> +	 */
> +	if (!vrr_ref_mode &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		return intel_panel_fixed_mode_vrr_highest(connector, mode);

[Severity: Low]
Is intel_panel_fixed_mode_vrr_highest() redundant with
panel_anchor_fixed_mode() and intel_panel_fixed_mode_vrr()?

Because is_vrr_compatible() requires matching clock, horizontal timings,
and vsync offsets, picking the highest vrefresh in mode's own family yields
the same stretched adjusted_mode in intel_panel_compute_config_vrr() as
picking the closest vrefresh, and cannot anchor a lower-clock mode onto a
higher-clock family.  The second loop also duplicates
intel_panel_fixed_mode_vrr(), the dispatch omits the HAS_LRR() guard used
in intel_panel_compute_config_vrr(), and the function comment claims scaled
modes are not considered and mode itself is picked, contradicting the
fallback loop that selects a panel fixed_mode.

[ ... ]

> @@ -246,11 +423,64 @@ static int intel_panel_compute_config_vrr(struct in=
tel_atomic_state *state,
>  	const struct drm_display_mode *fixed_mode =3D NULL;
>  	int vrefresh, fixed_mode_vrefresh;
> =20

[ ... ]

> +	if (state->base.allow_modeset &&
> +	    HAS_LRR(to_intel_display(connector)) &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: Medium]
Can unconditionally substituting the highest-refresh anchor here regress
valid lower-refresh-rate modesets when downstream atomic checks fail?

panel_anchor_fixed_mode() only runs single-connector mode_valid(), which
cannot see dynamic or multi-pipe constraints such as
crtc_state->bw_constrained / max_link_bpp_x16 in intel_modeset_pipe_config()
or global watermark, bandwidth, and CDCLK limits in intel_atomic_check().
Without checking crtc_state->bw_constrained or falling back to the requested
lower-refresh fixed mode on failure, a valid 60 Hz modeset can now fail with
-EINVAL.

[Severity: Medium]
Should generic VRR/LRR anchoring be gated on
DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE, and is overriding every
allow_modeset commit intended despite its fastboot and power impact?

Once commit "drm/edid: prefer the highest vrefresh native mode for adaptive
sync panels" promotes the highest refresh rate mode in drm_edid.c, quirked
panels are indistinguishable from compliant MRR/VRR panels, which remain
unfixed unless added to an EDID quirk table.

Forcing the highest-refresh clock on every allow_modeset commit also
reverses commit 4a2bdf0c87c7 ("drm/i915/panel: Attempt VRR based refresh
rate change for !allow_modeset"): userspace can no longer enter a
lower-dotclock 60 Hz power-saving mode with allow_modeset, and booting from
a 60 Hz BIOS/GOP state mismatches the inherited clock family and breaks
fastboot.

[ ... ]

> +	if (fixed_mode && drm_mode_vrefresh(fixed_mode) !=3D drm_mode_vrefresh(=
adjusted_mode)) {
> +		int vtotal =3D DIV_ROUND_CLOSEST(fixed_mode->clock * 1000,
> +					       fixed_mode->htotal *
> +					       drm_mode_vrefresh(adjusted_mode));
> +
> +		if (vtotal > VRR_ANCHOR_VTOTAL_MAX ||
> +		    vtotal - (fixed_mode->vtotal - fixed_mode->vsync_start) < 1) {
> +			drm_dbg_kms(connector->base.dev,
> +				    "[CONNECTOR:%d:%s] stretched VRR anchor vtotal %d over limit\n",
> +				    connector->base.base.id, connector->base.name,
> +				    vtotal);
> +			fixed_mode =3D NULL;
> +		}
> +	}

[Severity: Medium]
Can fixed_mode->clock * 1000 inside DIV_ROUND_CLOSEST() overflow 32-bit
signed int?

fixed_mode->clock is a signed 32-bit int in kHz, so multiplying by 1000
overflows above 2147483 kHz, which is reachable with pipe-joiner dotclocks
or DisplayID timings.  A negative wrap rejects the anchor and can then hit
the same overflow when computing u16 adjusted_mode->vtotal below, while a
positive wrap bypasses VRR_ANCHOR_VTOTAL_MAX; using
DIV_ROUND_CLOSEST_ULL(mul_u32_u32(...), ...) as in drm_mode_vrefresh()
would avoid the overflow.

[Severity: Medium]
When this check clears fixed_mode =3D NULL, does falling through to
intel_panel_fixed_mode_vrr(connector, adjusted_mode, NULL) bypass the
mode_valid(), VRR_ANCHOR_VTOTAL_MAX, and HAS_LRR() guards?

intel_panel_fixed_mode_vrr() dispatches quirked MRR panels to
intel_panel_fixed_mode_vrr_highest(), which checks none of those limits.
If panel_anchor_fixed_mode() rejects an undrivable 120 Hz mode and returns
60 Hz, a 90 Hz request clears fixed_mode and intel_panel_fixed_mode_vrr_hig=
hest()
re-selects the rejected 120 Hz mode; similarly, a stretched vtotal above
8192 (or overflowing u16) can still reach TRANS_VTOTAL.

Also, the underflow check only verifies that vsync_start >=3D 1 rather than
>=3D fixed_mode->vdisplay.

>  	/*
>  	 * Attempt a VRR based refresh rate change if possible
>  	 * when userspace has forbidden a full modeset.
>  	 */
> -	if (!state->base.allow_modeset) {
> +	if (!state->base.allow_modeset && !fixed_mode) {
>  		struct intel_crtc *crtc =3D to_intel_crtc(crtc_state->uapi.crtc);
>  		const struct intel_crtc_state *old_crtc_state =3D
>  			intel_atomic_get_old_crtc_state(state, crtc);

[Severity: Medium]
Does a seamless (!allow_modeset) refresh-rate drop bypass the
VRR_ANCHOR_VTOTAL_MAX check?

If a full modeset starts at the anchor's native refresh rate, the vtotal
check is skipped.  A later seamless commit with allow_modeset =3D=3D false
skips the allow_modeset anchor block and its vtotal check, re-selects the
high-clock anchor via vrr_ref_mode, and stretches adjusted_mode->vtotal
unconditionally.

Because intel_pipe_config_compare() skips crtc_vtotal checks when
update_lrr is set, a stretched crtc_vtotal exceeding 8192 is written
directly to TRANS_VTOTAL in intel_set_transcoder_timings_lrr(), which can
cause display blanking or pipe timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4361f6687ba52b1ec24=
8eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D2
