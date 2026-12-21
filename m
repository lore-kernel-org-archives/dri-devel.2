Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E04606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEgJKbtj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5039510E64E;
	Mon, 21 Dec 2026 07:22:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE25610E64E;
 Mon, 21 Dec 2026 07:22:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 217C4605F3;
 Mon, 21 Dec 2026 07:22:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E471F000D9;
 Mon, 21 Dec 2026 07:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797837746;
 bh=gesRcoqpSKrXvaaieD1bTq6AG/SNJCyZdPkUIN2TXlM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cEgJKbtjex1nRwbgdmfY/ymRk3EXUWJGwcOXZjGRJKT3aEt0Tf5PtQ0/79nccmDCx
 tRjrmqYGe9x3n2lSdydAMa5Exna3PPYDcVJkTVLNnXIrfba0PIGCIXQSXkVilMLlgq
 j6HcAsiAAkxnLfQFuVcwUuV1hmVL6yCLS10NzGEH8egmOf2Euuz9kaokV+cRtReUE2
 9Ncl9rBG8KQ+wCDWmjeX3QBgOD+qRaQvbcLi90gluk+vEzL4XaVbsqXtkesxSpLjf/
 N+3nHl6JPfDspxOvuokVqbZZ6GIaflV3VW/MKSmKEumS/9Af9cwB6UTSd6u6XBoWoD
 oAHX2eIBonotQ==
Message-ID: <sashiko-outbox-281087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <7457cbbb3b4f89a7004a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8c81d177a20c19497e223f6d42d354ec6c3217f6.1797835056.git.cengjianeng@huaqin.corp-partner.google.com>
 <7457cbbb3b4f89a7004a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:22:26 +0000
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
- [Medium] drm/edid: rewriting DRM_MODE_TYPE_PREFERRED via EDID quirks
  conflates VRR policy
- [Low] drm/edid: edid_fixup_preferred_max_vrefresh() replaces mode on
  vrefresh tie
- [Low] drm/edid: detailed timings skipped when DisplayID sets preferred
  mode
- [Low] drm/edid: edid_prefer_displayid_mode() ignores base_last_mode
  and duplicates
--

commit a1b6112cbcce56672ac66c6ecb5ead901b97fdd4
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE for five
eDP panels and updates EDID and DisplayID mode probing to promote the
highest refresh rate timing matching the preferred mode's resolution.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..b1b275cb579cf 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -312,6 +311,17 @@ static const struct edid_quirk {
> =20
>  	/* HP ZR24w DP AUX DPCD access requires probing to prevent corruption. =
*/
>  	EDID_QUIRK('H', 'W', 'P', 0x2869, BIT(DRM_EDID_QUIRK_DP_DPCD_PROBE)),
> +
> +	/* BOE NE140QD0-ML1: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('B', 'O', 'E', 0x390f, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* BOE NS140WU1-M62: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('B', 'O', 'E', 0x3921, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* CSOT MNE007DX1-3: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('C', 'S', 'W', 0x14a3, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* CSOT MNE007QB5-2: anchor VRR on the highest refresh rate fixed mode =
*/
> +	EDID_QUIRK('C', 'S', 'W', 0x14a6, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* TMA TM140ADXY03: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('T', 'M', 'A', 0x2174, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
>  };

[Severity: Medium]
Should driver VRR clock-family anchoring rewrite DRM_MODE_TYPE_PREFERRED
via per-panel EDID quirks?

Panels advertising a 60 Hz preferred detailed timing alongside
higher-refresh timings are valid per the EDID spec.  Mutating
DRM_MODE_TYPE_PREFERRED in _drm_edid_connector_add_modes() alters the
userspace-visible preferred mode across all DRM drivers, even on
configurations without VRR or LRR where running at the higher refresh
rate adds link and pixel clock power for no benefit.

Because this rewrite runs before driver mode_valid() pruning in
drm_helper_probe_single_connector_modes(), the connector can also end up
with no preferred mode if the promoted high-refresh timing is later
rejected by link or dotclock limits.

Drivers can select the highest refresh rate native mode internally
without touching DRM_MODE_TYPE_PREFERRED or maintaining a per-panel quirk
list.  For example, intel_panel_add_edid_alt_fixed_modes() already
collects all same-resolution timings into connector->panel.fixed_modes,
and amdgpu selects the highest refresh rate in
amdgpu_dm_get_highest_refresh_rate_mode().

[ ... ]

> +static void
> +edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
> +				  struct drm_display_mode *first)
> +{
> +	struct drm_display_mode *cur_mode =3D first, *preferred_mode =3D NULL, =
*candidate =3D NULL;

[ ... ]

> +	list_for_each_entry_from(cur_mode, &connector->probed_modes, head) {
> +		if (cur_mode->hdisplay !=3D preferred_mode->hdisplay ||
> +		    cur_mode->vdisplay !=3D preferred_mode->vdisplay)
> +			continue;
> +
> +		if (!mode_flags_match(cur_mode, preferred_mode))
> +			continue;
> +
> +		if (!mode_is_valid_timing(cur_mode))
> +			continue;
> +
> +		if (!candidate || mode_vrefresh_gt(cur_mode, candidate))
> +			candidate =3D cur_mode;
> +	}

[Severity: Low]
Can this loop replace preferred_mode with an earlier non-preferred mode
that has the exact same refresh rate?

On the second call after add_displayid_detailed_modes(), a non-preferred
DisplayID timing can precede preferred_mode.  Because candidate starts as
NULL, that earlier mode is selected via !candidate, and preferred_mode
then loses the strict mode_vrefresh_gt() check on a tie, stripping
DRM_MODE_TYPE_PREFERRED from the panel's designated DisplayID timing.
Initializing candidate to preferred_mode avoids replacing it on a tie.

[ ... ]

> +static void edid_prefer_displayid_mode(struct drm_connector *connector,
> +				       struct drm_display_mode *newmode)
> +{
> +	struct drm_display_mode *cur_mode, *preferred_mode =3D NULL;
> +
> +	if (!newmode)
> +		return;
> +
> +	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> +		if (cur_mode->type & DRM_MODE_TYPE_PREFERRED) {
> +			preferred_mode =3D cur_mode;
> +			break;
> +		}
> +	}

[Severity: Low]
Does edid_prefer_displayid_mode() break the base_last_mode probe boundary
when connector->probed_modes already holds modes from an earlier probe?

Callers such as psb_intel_lvds_init() -> psb_intel_lvds_get_modes()
re-enter _drm_edid_connector_add_modes() before probed_modes is drained.
On a second probe of a panel with a 60 Hz base timing and a 144 Hz
DisplayID timing, this scan matches the first probe's promoted 144 Hz
mode instead of the new 60 Hz mode.

Because 144 > 144 is false, the new 60 Hz mode keeps
DRM_MODE_TYPE_PREFERRED, and drm_connector_list_update() ends up with
both 60 Hz and 144 Hz marked preferred.

Both edid_fixup_preferred_max_vrefresh() and edid_prefer_displayid_mode()
also clear DRM_MODE_TYPE_PREFERRED across the entire probed_modes list
rather than from base_last_mode->next.

In addition, edid_prefer_displayid_mode() duplicates the lookup,
validation, comparison, logging, and flag clearing of
edid_fixup_preferred_max_vrefresh().  Consolidating both phases into a
single post-pass helper over the base and DisplayID descriptor ranges
would remove the duplication and keep the probe boundary consistent.

[ ... ]

> @@ -7293,13 +7527,45 @@ static int _drm_edid_connector_add_modes(struct d=
rm_connector *connector,

[ ... ]

> +	last_mode =3D connector->probed_modes.prev;
>  	num_modes +=3D add_displayid_detailed_modes(connector, drm_edid);
> +
> +	/*
> +	 * The DisplayID detailed timings are added after the CVT, standard,
> +	 * established and CEA modes, which do not come from the panel's own
> +	 * timing descriptors. Restrict the fixup to the modes added by
> +	 * add_displayid_detailed_modes() so that a non-descriptor mode can
> +	 * not be promoted to the preferred mode.
> +	 */
> +	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH=
_NATIVE) &&
> +	    !list_empty(&connector->probed_modes) &&
> +	    last_mode->next !=3D &connector->probed_modes)
> +		edid_fixup_preferred_max_vrefresh(connector,
> +			list_entry(last_mode->next, struct drm_display_mode, head));

[Severity: Low]
Does starting this second pass at last_mode->next skip valid higher
refresh rate detailed timings from add_detailed_modes() when DisplayID
provides the first valid preferred mode?

If the base EDID produces no valid preferred mode (for example, EDID 1.3
without DRM_EDID_FEATURE_PREFERRED_TIMING or an invalid first detailed
timing) but still adds a valid higher-refresh detailed timing, the first
edid_fixup_preferred_max_vrefresh() returns early.  When DisplayID later
supplies a lower-refresh preferred mode, this second pass only scans
DisplayID modes, so the higher-refresh detailed timing is never promoted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7457cbbb3b4f89a7004=
a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D1
