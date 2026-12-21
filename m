Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB143606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgTJlgu8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E0D410F45F;
	Mon, 21 Dec 2026 09:18:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D57F510F450;
 Mon, 21 Dec 2026 09:18:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E85B860CBB;
 Mon, 21 Dec 2026 09:18:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799471F000D9;
 Mon, 21 Dec 2026 09:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797844695;
 bh=d59RdIvw11y3KZqBoaUkR8u4vwJ25gAyV5RzSY9uJAg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mgTJlgu8O355+koXriEVLF/02ZdDn1UGKFoQVoALG1mTHZouhVY0nWB/gq8SAwCh5
 7dW0n93KqBzSsJHp9QKVuMvgBOLuRIFFzMW0KRZSLWFIlkAzQpuoWcqiygmC3rH/V1
 ledJLrlnP9S+2vnvtsoxjzauyFWRmUc0iqXFxhYIkv27fB0V3dnSfrT18/O1I3M3Qx
 xbVIvXIoDznCx51TuGM4gHblpi1gjTCOIRZCXzvSY08WoKZTzfIxYJo5D4Ss9g0sNA
 aS9+awI4d77v1zhJ8QMRWPPl75dE2bzYh1pfsKRwvfrJLmt0d9oVBkRqEdDVdX2NkU
 i8HKuVVqE6q5A==
Message-ID: <sashiko-outbox-281323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <c42f0e6ec1d8a5063879014ead8acb4c5d6240d4.1797842983.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
 <c42f0e6ec1d8a5063879014ead8acb4c5d6240d4.1797842983.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:18:15 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/panel: panel_vrr_stretch_ok() mishandles unstretched
  fixed modes
- [Medium] drm/i915/panel: panel_anchor_fixed_mode() ignores joiner, BW,
  and DSC limits
- [Medium] drm/i915/panel: anchoring demotes post-fastboot fastsets to
  full modesets
- [Low] drm/i915/panel: missing encoder_mask check in inherited fastboot
  anchor guard
--

commit a7111f5c536a92f6c0ee2269314ae0520a1a8a24
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This commit anchors VRR fixed-mode selection on the highest refresh rate
fixed mode during full modesets for quirked MRR panels with LRR support,
and adds vblank stretch bounds checking in intel_panel_fixed_mode_vrr().

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..5f4f2d38e5430 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

[ ... ]

> @@ -82,6 +84,126 @@ static bool is_vrr_compatible(const struct drm_displa=
y_mode *mode1,
>  			      DRM_MODE_MATCH_3D_FLAGS);
>  }

[ ... ]

> +static bool panel_vrr_stretch_ok(const struct drm_display_mode *fixed_mo=
de,
> +				 int vrefresh)
> +{
> +	u64 vtotal;
> +
> +	vtotal =3D DIV_ROUND_CLOSEST_ULL(mul_u32_u32(fixed_mode->clock, 1000),
> +				       fixed_mode->htotal * vrefresh);
> +
> +	return vtotal <=3D VRR_STRETCH_VTOTAL_MAX &&
> +	       vtotal >=3D fixed_mode->vtotal - fixed_mode->vsync_start +
> +			 fixed_mode->vdisplay;
> +}

[Severity: High]
Can panel_vrr_stretch_ok() reject a panel's own fixed mode at its native
refresh rate?

intel_panel_compute_config_vrr() keeps vtotal and vsync_start unchanged
when fixed_mode_vrefresh =3D=3D vrefresh, yet panel_vrr_stretch_ok() always
recomputes vtotal from integer vrefresh.  A mode whose rate rounds up
(e.g. 59.80 Hz to 60 Hz) with a 3-line front porch drops below the bound.

Because intel_panel_fixed_mode_vrr() runs this for all VRR panels, valid
native modes are skipped, breaking seamless !allow_modeset VRR switches.
Conversely, an unstretched mode with fixed_mode->vtotal above
VRR_STRETCH_VTOTAL_MAX can bypass the upper bound if its rate rounds up.

Checking fixed_mode->vtotal <=3D VRR_STRETCH_VTOTAL_MAX and
fixed_mode->vsync_start >=3D fixed_mode->vdisplay directly when vrefresh
matches drm_mode_vrefresh(fixed_mode) would match the programmed timings.

[ ... ]

> +		status =3D connector->base.helper_private->mode_valid ?
> +			connector->base.helper_private->mode_valid(&connector->base,
> +								   fixed_mode) :
> +			MODE_OK;
> +		if (status =3D=3D MODE_OK &&
> +		    connector->base.dev->mode_config.funcs->mode_valid)
> +			status =3D connector->base.dev->mode_config.funcs->mode_valid(connect=
or->base.dev,
> +										    fixed_mode);
> +		if (status !=3D MODE_OK) {

[Severity: Medium]
Is static mode_valid() validation sufficient to prevent an anchor mode
from breaking valid lower-refresh modesets?

intel_dp_mode_valid_format() accepts high-refresh eDP modes that require
pipe joiner.  Anchoring a 60 Hz modeset onto such a mode either fails with
-EINVAL in intel_atomic_check_joiner() when the adjacent CRTC is busy, or
engages joiner_pipes and disables VRR and LRR in intel_vrr_compute_config().

Without a fallback to the requested mode, anchoring still forces the
high-refresh clock under bw_constrained retries or multi-display bandwidth
and CDCLK limits.  For eDP DSC, intel_dp_mode_valid_format() skips
compressed link bandwidth checks, so an anchor can still fail link config.

[ ... ]

> @@ -243,18 +368,60 @@ static int intel_panel_compute_config_vrr(struct in=
tel_atomic_state *state,

[ ... ]

> +	if (state->base.allow_modeset &&
> +	    !(old_crtc_state->inherited && old_crtc_state->hw.enable) &&
> +	    HAS_LRR(to_intel_display(connector)) &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: Medium]
Does checking only old_crtc_state->inherited demote post-fastboot fastsets
to full modesets?

When BIOS boots at 60 Hz, the first non-internal commit clears inherited
in intel_atomic_check() and completes as a fastset on the 60 Hz clock
family.

On the next allow_modeset commit at 60 Hz that changes a fastset property
(such as VRR_ENABLED), old_crtc_state->inherited is false.  Switching to
the 120 Hz anchor clock family then fails intel_pipe_config_compare() in
intel_crtc_check_fastset(), turning a fastset into a full modeset.

[Severity: Low]
Should the inherited fastboot guard also check that
old_crtc_state->uapi.encoder_mask matches crtc_state->uapi.encoder_mask,
like the !allow_modeset branch below?

If firmware drives an external display on a CRTC and the first userspace
commit reassigns that CRTC to the quirked eDP panel, inherited and
hw.enable are both true even though a full modeset is unavoidable.
Skipping anchoring leaves the panel unanchored until a later full modeset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e1392fa1b2badfec611=
424d9cd151689eeb0e28d.1797842983.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D2
