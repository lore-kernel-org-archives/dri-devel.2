Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2938F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F17w1FhL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EFF210F585;
	Mon, 21 Dec 2026 11:44:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 676FE10E732;
 Mon, 21 Dec 2026 11:43:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DC48E60579;
 Mon, 21 Dec 2026 11:43:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3681F000D9;
 Mon, 21 Dec 2026 11:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797853435;
 bh=uSsM7CjGtw8dpaQPwAesJdSwld0ocLgY503g+mlGpr8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F17w1FhLIkjKPPvapQYQCvvY24MhuakkZl/vDWg1jbAXp7H8i7StIZyzxgid1Y+O+
 n7ICFp3LqZPqKcos/tV8OodAIEF0Ai5Z8lzvXvYAV4hKjeJ77APrP2aHRFcwwwOFW7
 R2C9wXNfFBX5Mu63xbZ3BHXJOIlSvlMFwyFA4F+3utSfrGvINdW3vZUaTs7KJAS1Kw
 MuL37ghkjx4ik5SdYuH/djrR7nd9Ivf8B4fyZWx4D6gM8s9UIBJPr1QJv7wdHW8m6C
 4v+gqL1RTGHwKO9LV4DLwId+dxP6Xn619SdRC6/KnS8WQVOblVJniXi+86JJvNO/l1
 M3+70n+7iraUw==
Message-ID: <sashiko-outbox-281571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] drm/i915/panel: anchor VRR on the highest
 vrefresh mode of the panel
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <586c19a0f097a44ca405c878673d9db52de9e1ce.1797846690.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
 <586c19a0f097a44ca405c878673d9db52de9e1ce.1797846690.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:43:55 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915: VRR anchor mode_valid() check misses joiner and
  atomic limits
- [Low] drm/i915: VRR anchoring overloads EDID quirk and blocks
  low-clock modesets
--

commit 9121569d587e7f52064f09fc7250a6b66a2e0887
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/i915/panel: anchor VRR on the highest vrefresh mode of the panel

This commit anchors allow_modeset commits on quirked MRR panels to the
highest refresh rate fixed mode that passes mode validation, and bounds
VRR vblank stretching to the transcoder vtotal limit.

> diff --git a/drivers/gpu/drm/i915/display/intel_panel.c b/drivers/gpu/drm=
/i915/display/intel_panel.c
> index 81e638d0c7b33..b9d8e2a58fc0c 100644
> --- a/drivers/gpu/drm/i915/display/intel_panel.c
> +++ b/drivers/gpu/drm/i915/display/intel_panel.c

[ ... ]

> @@ -82,6 +84,133 @@ static bool is_vrr_compatible(const struct drm_displa=
y_mode *mode1,
>  			      DRM_MODE_MATCH_3D_FLAGS);
>  }

[ ... ]

> +static const struct drm_display_mode *
> +panel_anchor_fixed_mode(struct intel_connector *connector)
> +{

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

[Severity: Medium]
Can relying on mode_valid() alone pick a VRR anchor that breaks valid
lower-refresh modesets or disables VRR and LRR?

intel_dp_mode_valid_format() accepts modes that require pipe joiner
(num_joined_pipes > 1).  Replacing a single-pipe 60 Hz request with a
joiner anchor fails with -EINVAL in intel_dp_compute_link_config() if the
pipe cannot be a joiner primary or the adjacent pipe is busy.

Even when a joined pipe is available, enabling crtc_state->joiner_pipes
makes intel_vrr_compute_config() clear crtc_state->vrr.in_range,
disabling both VRR and LRR.

For eDP DSC, intel_dp_mode_valid_format() also omits checking compressed
bandwidth against max_rate.  Stateless mode_valid() cannot see atomic
limits like crtc_state->bw_constrained or multi-pipe bandwidth either,
and intel_panel_compute_config_vrr() never falls back to a lower mode.

[ ... ]

> @@ -243,18 +375,65 @@ static int intel_panel_compute_config_vrr(struct in=
tel_atomic_state *state,
>  					  struct intel_connector *connector)
>  {

[ ... ]

> +	if (state->base.allow_modeset &&
> +	    !(old_crtc_state->inherited && old_crtc_state->hw.enable &&
> +	      old_crtc_state->uapi.encoder_mask =3D=3D
> +	      crtc_state->uapi.encoder_mask) &&
> +	    HAS_LRR(to_intel_display(connector)) &&
> +	    drm_edid_has_quirk(&connector->base,
> +			       DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE) &&
> +	    panel_has_mrr_fixed_modes(connector))
> +		fixed_mode =3D panel_anchor_fixed_mode(connector);

[Severity: Low]
Should i915's runtime VRR anchoring policy be gated on
DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE and override every
allow_modeset commit?

Commit "drm/edid: prefer the highest vrefresh native mode for adaptive
sync panels" adds that quirk for panels with a lower-refresh EDID
preferred timing.

Compliant MRR VRR panels hit the same anchor loss on resume or
allow_modeset at 60 Hz, forcing them into the global drm_edid.c quirk
table just to opt into i915 anchoring (as edid_quirk_list already does
for CSOT MNE007QB5-2).

Overriding every non-inherited allow_modeset commit also reverses commit
4a2bdf0c87c7 ("drm/i915/panel: Attempt VRR based refresh rate change for
!allow_modeset"), leaving userspace on quirked panels with no way to
select a lower-dotclock fixed mode for power savings even with VRR off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4e053b1147a442bc7da=
3c2c686c6107da7e2d722.1797846690.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D2
