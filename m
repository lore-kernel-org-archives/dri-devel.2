Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC21606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDezXcR+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34BEE1120D7;
	Wed,  9 Dec 2026 09:49:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C3F81120D7;
 Wed,  9 Dec 2026 09:49:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 81799620D1;
 Wed,  9 Dec 2026 09:49:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D07B1F0092B;
 Wed,  9 Dec 2026 09:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796809773;
 bh=UpbAiX1H2v6lbq3yy1wDqZA78+QAR/jZELuIrGK4/ZQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mDezXcR+zaIWEVRtMmwoMfSs0PuTSIL/ncu2EY9bKgPdqGr1XRAodkgwjX/Gkxf2Q
 KNizNtzab0kChrr4fx2/4sVvhTaaUkECiTj2WxaxPFzEaWN6om2jghd5UQi4OyFH9B
 FO69QWzfYjnfvbBmZMyffMSm+sONQBBC7lGMr5zRD7RsobxrW2TXeCzfanZoLGh/yg
 nJgGVktbeA77r6XlqQ25m8QCLCfs+W51JqQ1yYxpSY2yWw6HucrMBXogv7DHtr4hkY
 JiP+2dNYN+Lh6b5gcmD5SGj9D3tGR/rvo1niEvlTR54yEgrVbQ9frzADgHW9OLesa1
 V+ML5JrBsxACQ==
Message-ID: <sashiko-outbox-258441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/edid: prefer the highest vrefresh native mode
 for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
In-Reply-To: <20261209093611.1839943-2-cengjianeng@huaqin.corp-partner.google.com>
References: <20261202120153.1051508-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261209093611.1839943-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261209093611.1839943-2-cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:49:32 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] drm/edid: EDID quirk overrides DRM_MODE_TYPE_PREFERRED before
  mode validation
- [Medium] drm/edid: edid_prefer_displayid_mode() clobbers
  higher-refresh preferred mode
- [Medium] drm/edid: edid_prefer_displayid_mode() skips timing checks on
  early branches
- [Low] drm/edid: mode_is_valid_timing() omits sync ordering and clock >
  0 checks
- [Low] drm/edid: edid_fixup_preferred_max_vrefresh() assumes first mode
  is preferred
- [Low] drm/edid: mode_vrefresh_gt() ignores interlace, doublescan, and
  vscan
- [Low] drm/edid: commit message misstates DisplayID parsing order vs
  base EDID
- [Low] drm/edid: public quirk entries misplaced in internal quirk
  section
- [Low] drm/edid: commit message contradicts DisplayID execution order
--

commit 5c755684fd73051427b863fc26af909f0b69b5b7
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds the DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE quirk
and entries for five eDP panels so EDID probing promotes the highest
refresh rate mode at the preferred resolution across detailed and
DisplayID timings.

> The DisplayID paths can also provide the preferred mode, and they run both
> before and after the base EDID block, depending on the block order.

[Severity: Low]
Is this description of DisplayID parsing order accurate?  In
_drm_edid_connector_add_modes(), add_detailed_modes() and
edid_fixup_preferred_max_vrefresh() always run before
add_displayid_detailed_modes(), regardless of EDID extension block order.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index 51e855d34adcf..a8af2c5bad4b8 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c
> @@ -196,6 +196,17 @@ static const struct edid_quirk {
>  	/* BOE model on HP Pavilion 15-n233sl reports 8 bpc, but is a 6 bpc pan=
el */
>  	EDID_QUIRK('B', 'O', 'E', 0x78b, BIT(EDID_QUIRK_FORCE_6BPC)),
> =20
> +	/* BOE NE140QD0-ML1: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('B', 'O', 'E', 0x390f, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* BOE NS140WU1-M62: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('B', 'O', 'E', 0x3921, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* CSOT MNE007DX1-1: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('C', 'S', 'W', 0x1481, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* CSOT MNE007QB5-1: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('C', 'S', 'W', 0x1491, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +	/* TMA TM140ADXY02: preferred timing is not the highest refresh rate */
> +	EDID_QUIRK('T', 'M', 'A', 0x2153, BIT(DRM_EDID_QUIRK_PREFER_HIGHEST_REF=
RESH_NATIVE)),
> +
>  	/* CPT panel of Asus UX303LA reports 8 bpc, but is a 6 bpc panel */
>  	EDID_QUIRK('C', 'P', 'T', 0x17df, BIT(EDID_QUIRK_FORCE_6BPC)),

[Severity: Low]
Should these five DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE entries
sit at the bottom of edid_quirk_list[] alongside
DRM_EDID_QUIRK_DP_DPCD_PROBE?  Placing them here contradicts the table
comment stating that drm_edid_internal_quirk entries end before the
drm_edid_quirk entries.

[ ... ]

> @@ -3139,6 +3150,147 @@ static void edid_fixup_preferred(struct drm_conne=
ctor *connector)
>  	preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
>  }
> =20
> +/* Returns true if @a has a strictly higher refresh rate than @b. */
> +static bool mode_vrefresh_gt(const struct drm_display_mode *a,
> +			     const struct drm_display_mode *b)
> +{
> +	/* Avoid integer truncation of the vrefresh computation. */
> +	return (u64)a->clock * b->htotal * b->vtotal >
> +	       (u64)b->clock * a->htotal * a->vtotal;
> +}

[Severity: Low]
Can mode_vrefresh_gt() misorder interlaced, doublescan, or vscan modes?
Unlike drm_mode_vrefresh(), it omits the DRM_MODE_FLAG_INTERLACE,
DRM_MODE_FLAG_DBLSCAN, and mode->vscan scaling factors, which can skew
the comparison by a factor of two or more, and candidate selection does
not filter out interlaced modes when replacing a progressive preferred
mode.

> +
> +static bool mode_is_valid_timing(const struct drm_display_mode *mode)
> +{
> +	return mode->clock && mode->htotal && mode->vtotal &&
> +	       mode->hdisplay && mode->vdisplay &&
> +	       mode->hdisplay <=3D mode->htotal &&
> +	       mode->vdisplay <=3D mode->vtotal &&
> +	       mode->hsync_start <=3D mode->htotal &&
> +	       mode->hsync_end <=3D mode->htotal &&
> +	       mode->hsync_start <=3D mode->hsync_end &&
> +	       mode->vsync_start <=3D mode->vtotal &&
> +	       mode->vsync_end <=3D mode->vtotal &&
> +	       mode->vsync_start <=3D mode->vsync_end;
> +}

[Severity: Low]
Could mode_is_valid_timing() reuse drm_mode_validate_basic() instead of
duplicating it with weaker checks?  This helper omits
mode->hdisplay <=3D mode->hsync_start, mode->vdisplay <=3D mode->vsync_star=
t,
and mode->clock > 0.

If a malformed DisplayID timing wraps u16 hsync_start below hdisplay, it
passes mode_is_valid_timing(), steals DRM_MODE_TYPE_PREFERRED, and is
then pruned by drm_mode_validate_basic(), leaving no preferred mode.  A
negative signed int mode->clock also passes mode->clock !=3D 0 and
sign-extends to a huge u64 in mode_vrefresh_gt().

[ ... ]

> +static void
> +edid_fixup_preferred_max_vrefresh(struct drm_connector *connector)
> +{
> +	struct drm_display_mode *cur_mode, *preferred_mode, *candidate =3D NULL;
> +
> +	if (list_empty(&connector->probed_modes))
> +		return;
> +
> +	preferred_mode =3D list_first_entry(&connector->probed_modes,
> +					  struct drm_display_mode, head);

[Severity: Low]
Can preferred_mode end up pointing to a non-preferred mode here?  On EDID
revision < 4 without DRM_EDID_FEATURE_PREFERRED_TIMING,
add_detailed_modes() does not set DRM_MODE_TYPE_PREFERRED, and if a
driver already added modes to connector->probed_modes, list_first_entry()
is not the EDID preferred timing.  Searching connector->probed_modes for
DRM_MODE_TYPE_PREFERRED and returning if none is found avoids both cases.

[ ... ]

> +	list_for_each_entry(cur_mode, &connector->probed_modes, head)
> +		cur_mode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +	candidate->type |=3D DRM_MODE_TYPE_PREFERRED;
> +}

[Severity: Medium]
Should drm_edid.c be overriding the UAPI-visible DRM_MODE_TYPE_PREFERRED
flag via a per-panel quirk list before mode validation runs?  Advertising
a lower-refresh native timing as preferred is valid EDID 1.4, and
mutating DRM_MODE_TYPE_PREFERRED forces every driver and userspace client
to default to the highest refresh rate even when VRR is unused.

Because __drm_helper_update_and_validate() runs drm_mode_validate_driver()
and drm_mode_validate_pipeline() after _drm_edid_connector_add_modes(),
pruning the promoted high-refresh mode leaves the connector with no
preferred mode at all.  Drivers such as amdgpu
(amdgpu_dm_get_highest_refresh_rate_mode()) and i915
(intel_panel_highest_mode()) already pick the highest-refresh native VRR
anchor in the driver without rewriting DRM_MODE_TYPE_PREFERRED or
maintaining a per-panel EDID allowlist.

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
> +
> +	if (!preferred_mode) {
> +		if (newmode->type & DRM_MODE_TYPE_PREFERRED)
> +			return;
> +
> +		newmode->type |=3D DRM_MODE_TYPE_PREFERRED;
> +		return;
> +	}
> +
> +	if (newmode->type & DRM_MODE_TYPE_PREFERRED) {
> +		list_for_each_entry(cur_mode, &connector->probed_modes, head)
> +			cur_mode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +		newmode->type |=3D DRM_MODE_TYPE_PREFERRED;
> +		return;
> +	}

[Severity: Medium]
Does this branch demote an already-promoted higher-refresh preferred mode?
Because add_displayid_detailed_modes() runs after
edid_fixup_preferred_max_vrefresh(), a DisplayID Type I or Type VII
descriptor flagged preferred (timings->flags & 0x80) at a lower refresh
rate strips DRM_MODE_TYPE_PREFERRED from the higher-refresh mode of the
same resolution without comparing refresh rates, defeating the quirk.

> +
> +	if (newmode->hdisplay !=3D preferred_mode->hdisplay ||
> +	    newmode->vdisplay !=3D preferred_mode->vdisplay)
> +		return;
> +
> +	if (!mode_is_valid_timing(newmode) || !mode_is_valid_timing(preferred_m=
ode))
> +		return;

[Severity: Medium]
Why does mode_is_valid_timing(newmode) run only after the two early
returns above?  drm_mode_displayid_detailed() copies raw descriptor
fields without clamping, so a malformed DisplayID preferred descriptor
strips DRM_MODE_TYPE_PREFERRED from a valid existing preferred mode and
is later pruned by drm_mode_validate_basic(), leaving no preferred mode.

In the !preferred_mode branch, edid_prefer_displayid_mode() also marks
unvalidated non-preferred detailed or Type IX/X formula timings as
preferred, and if that mode is invalid, !mode_is_valid_timing(preferred_mod=
e)
blocks later valid DisplayID modes from replacing it.

[ ... ]

> @@ -7292,6 +7450,14 @@ static int _drm_edid_connector_add_modes(struct dr=
m_connector *connector,
>  	 * XXX order for additional mode types in extension blocks?
>  	 */
>  	num_modes +=3D add_detailed_modes(connector, drm_edid);
> +
> +	/*
> +	 * Do this right after the detailed timings were added, so that the
> +	 * candidates are limited to the panel's own timing descriptors.
> +	 */
> +	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH=
_NATIVE))
> +		edid_fixup_preferred_max_vrefresh(connector);
> +
>  	num_modes +=3D add_cvt_modes(connector, drm_edid);
>  	num_modes +=3D add_standard_modes(connector, drm_edid);
>  	num_modes +=3D add_established_modes(connector, drm_edid);

[Severity: Low]
In _drm_edid_connector_add_modes(), add_detailed_modes() and
edid_fixup_preferred_max_vrefresh() always execute before
add_displayid_detailed_modes() (the only caller of
add_displayid_detailed_1_modes() and add_displayid_formula_modes()).
Should the commit message be updated so it does not claim DisplayID mode
parsing can run before the base EDID block?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209093611.1839=
943-1-cengjianeng@huaqin.corp-partner.google.com?part=3D1
