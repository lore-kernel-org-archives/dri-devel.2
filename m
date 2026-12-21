Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55495606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixToykeq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD60F10ECBD;
	Mon, 21 Dec 2026 08:18:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4148D10E08F;
 Mon, 21 Dec 2026 08:18:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E59B60629;
 Mon, 21 Dec 2026 08:18:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01D91F000DA;
 Mon, 21 Dec 2026 08:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797841093;
 bh=szDddVQD/R64FIJJiiRTCiILJ6kQRRwZgmPMQ3a41W0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ixToykeqbkCi0GUzOC/ylWMR/xAyFSTodyiQgaBvzcn5fe1nuYYoAQnnPgLqXorRM
 m3aVYAZl9Jf5dUovot6nSPut0F+SSMt/RK8IUxFok+vVZrIOfhAsoF3siQQCJte2Je
 axZo9sGZ0NAk3Xv+QVQhfyT/KLXdsZIMxnHR+PwGSo/o5g2HRKyvtdCl4sqqXO5C0q
 /y90sFyGNhGuXMZNVszv1xfCgxIU7A19sOMDT9bb19BbNVcC0hBP/lS/5TzWpB6TjQ
 VCvFz0DLtJFq5ySRfAZeLIwAwiLQMIERCWf5tmBz7re+7fn3WZTBln3LOYFDIbxRz9
 tThZqqCZ1qdYw==
Message-ID: <sashiko-outbox-281194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <2f7aea45e22177abe6cbc809f4f5df6265c442d2.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
References: <7457cbbb3b4f89a7004a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
 <2f7aea45e22177abe6cbc809f4f5df6265c442d2.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:18:12 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/i915/panel: no fallback if VRR anchor fails atomic check
- [Medium] drm/i915/panel: VRR anchor allows joiner modes that disable
  VRR/LRR
- [Medium] drm/i915: panel_anchor_fixed_mode() bypasses
  intel_mode_valid() checks
- [Medium] drm/i915: VRR anchor check breaks post-fastboot fastsets and
  resume
- [Low] drm/i915/panel: VRR anchoring policy overloaded onto DRM EDID
  quirk
- [Low] drm/i915/panel: panel_vrr_stretch_ok() applied to non-quirked
  panels
--

commit f02c3d6467b3e24048d360a2f291ad3e289f90c0
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This commit anchors full modesets on quirked MRR eDP panels to the highest
refresh rate fixed mode that passes connector mode validation, and adds a
vblank stretch bounds check in VRR mode selection.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..2a36609806de5 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

[ ... ]

> @@ -82,6 +84,121 @@ static bool is_vrr_compatible(const struct drm_displa=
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

[ ... ]

> +		status =3D connector->base.helper_private->mode_valid ?
> +			connector->base.helper_private->mode_valid(&connector->base,
> +								   fixed_mode) :
> +			MODE_OK;
> +		if (status !=3D MODE_OK) {

[Severity: Medium]
Can an anchor that passes connector->base.helper_private->mode_valid() still
fail later in intel_dp_compute_config() or intel_atomic_check(), breaking a
valid lower-refresh-rate modeset?

intel_dp_mode_valid_format() is a stateless pre-filter: for eDP with DSC it
sets dsc without checking compressed link bandwidth against max_rate, and it
cannot check atomic constraints such as max_requested_bpc, HDR min_bpp,
global CDCLK, or DBuf/memory bandwidth.

Because intel_panel_compute_config_vrr() overwrites adjusted_mode with the
anchor and returns before those checks run, a subsequent failure aborts the
atomic commit with -EINVAL instead of falling back to the requested fixed
mode.

[Severity: Medium]
Can panel_anchor_fixed_mode() pick a high-refresh fixed mode that requires
pipe joining, breaking VRR/LRR or failing a single-pipe modeset?

For eDP panels with panel.vbt.edp.pipe_joiner_enable set,
intel_dp_mode_valid_format() iterates for_each_joiner_candidate() and can
return MODE_OK for a mode that only fits with num_joined_pipes > 1.

Replacing a single-pipe lower-refresh request with such an anchor either
fails in intel_dp_compute_link_config() when the CRTC cannot act as a joiner
primary or the adjacent pipe is busy, or sets crtc_state->joiner_pipes and
forces crtc_state->vrr.in_range =3D false in intel_vrr_compute_config(),
disabling VRR and seamless LRR switching.

[Severity: Medium]
Does panel_anchor_fixed_mode() bypass device-level limits enforced by
intel_mode_valid()?

connector->panel.fixed_modes holds raw EDID modes before DRM probing runs
dev->mode_config.funcs->mode_valid, and intel_dp_mode_valid() only calls
intel_cpu_transcoder_mode_valid() for minimum blanking.  An anchor candidate
can therefore skip transcoder upper bounds (htotal_max, vtotal_max), the
64 us WM_LINETIME check, vscan > 1, and unsupported flags.

In addition, panel_vrr_stretch_ok() returns true early when
drm_mode_vrefresh(fixed_mode) =3D=3D vrefresh, leaving an unstretched anchor
with vtotal > VRR_STRETCH_VTOTAL_MAX unchecked.

[ ... ]

> @@ -115,6 +232,9 @@ intel_panel_fixed_mode_vrr(struct intel_connector *co=
nnector,
>  		    !is_vrr_compatible(fixed_mode, vrr_ref_mode))
>  			continue;
> =20
> +		if (!panel_vrr_stretch_ok(fixed_mode, vrefresh))
> +			continue;
> +
>  		if (is_best_fixed_mode(connector, vrefresh,
>  				       fixed_mode_vrefresh, best_mode))
>  			best_mode =3D fixed_mode;

[Severity: Low]
Does the commit message accurately describe the scope of
panel_vrr_stretch_ok()?

The commit message states that panels without the quirk keep the closest
fixed mode selection and are otherwise unaffected, and describes the vtotal
limit only as a fallback guard on the anchor path.  However, this check in
intel_panel_fixed_mode_vrr() and the 64-bit vtotal calculation in
intel_panel_compute_config_vrr() apply unconditionally to all VRR panels.

On a non-quirked panel where stretching to a lower in-range refresh rate
exceeds VRR_STRETCH_VTOTAL_MAX or violates vsync_start >=3D vdisplay,
intel_panel_fixed_mode_vrr() now skips that candidate and can reject the
modeset or break a !allow_modeset fastset.  Either the commit message should
document this change for all VRR panels (or split it out), or the check
should be scoped as described.

[ ... ]

> @@ -243,18 +363,60 @@ static int intel_panel_compute_config_vrr(struct in=
tel_atomic_state *state,
>  					  struct intel_connector *connector)
>  {

[ ... ]

> +	if (state->base.allow_modeset &&
> +	    !(old_crtc_state->inherited && old_crtc_state->hw.enable) &&
> +	    HAS_LRR(to_intel_display(connector)) &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: Medium]
Can this condition break subsequent fastsets after BIOS fastboot, and skip
anchoring on resume when firmware re-enables eDP?

After the first non-internal commit preserves the BIOS-booted clock family
(e.g. 60Hz), intel_atomic_check() clears new_crtc_state->inherited.  Any
later allow_modeset commit that stays at 60Hz while toggling a
fastset-capable property (such as VRR_ENABLED, scaling_filter, or
broadcast_rgb) sets mode_changed =3D true and now anchors to the higher clo=
ck
family, turning a fastset into an unexpected full modeset.

Conversely, during __intel_display_driver_resume(), if firmware re-enables
eDP before intel_modeset_setup_hw_state() runs, readout marks the active
pipe with both hw.enable and inherited set, so resume skips anchoring and
leaves the pipe on the firmware clock family.

[Severity: Low]
Should i915 VRR clock-family anchoring policy be gated on the DRM core
DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE quirk?

That quirk was introduced in commit "drm/edid: prefer the highest vrefresh
native mode for adaptive sync panels" for EDID preferred-mode parsing, and
reusing it here turns the shared drm_edid.c quirk table into an i915-specif=
ic
anchoring opt-in list (as seen with CSOT MNE007QB5-2).  Compliant MRR+VRR
panels whose EDID already prefers the highest refresh rate hit the same
60Hz full-modeset and post-resume clock-family issue without getting
anchoring, while quirked panels lose the ability to pick a lower-dotclock
fixed mode via allow_modeset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8613e43fc3c2e4454ba=
e0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D2
