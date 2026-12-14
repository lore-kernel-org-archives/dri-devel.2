Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02816606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXkxS1kP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5993310F350;
	Mon, 14 Dec 2026 08:32:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB3A10F326;
 Mon, 14 Dec 2026 08:32:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9D86344139;
 Mon, 14 Dec 2026 08:32:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5A51F01563;
 Mon, 14 Dec 2026 08:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797237148;
 bh=WkO2E3ZHucX9Wh3J2Y/wERhyMC5pg71UIWzVkhdgcYE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FXkxS1kPa1P+1fGoG8EhHjltlPH2pl14lEHF+ojx9EOTysVecdh+kzxcpJsUVae9Q
 BHXigth5fPz9ewnKANfGhGzOfY7SWcTfpxmE0k/lx9jr2nDzYup84iJtuSWSe0rvGl
 ZtqLgGgKgSFgUTAqDd03MOGSuvDmY1k87/seIstToyuACKWvikopR5oG57yUXxphkX
 mrF/dGnpz7MYx89c8LzoHSG/c7MXs/AEU4kXbVllswFEaXBpjU8eaKUxeQqJ2WZA7b
 agyoxv7yeDjXTs9Krvjaa8CPmfYinjM+CRg5gv52q/6IhEUuEGwYKjUqlgz8wn9jAk
 dhZDzKX3FSW7g==
Message-ID: <sashiko-outbox-268116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261214081631.1543137-2-cengjianeng@huaqin.corp-partner.google.com>
References: <20261214081631.1543137-1-cengjianeng@huaqin.corp-partner.google.com>
 <20261214081631.1543137-2-cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:32:27 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/edid: DisplayID preferred override demotes high-vrefresh
  modes
- [Medium] drm/edid: edid_prefer_displayid_mode() promotes arbitrary
  DisplayID mode
- [Medium] drm/edid: per-panel quirk mutates userspace preferred mode
  for VRR policy
- [Low] drm/edid: mode_vrefresh_gt() ignores interlace and scan timing
  factors
- [Low] drm/edid: vrefresh fixup ignores non-sync mode flags
  compatibility
- [Low] drm/edid: mode_is_valid_timing() omits sync_start >=3D display
  checks
- [Low] drm/edid: edid_fixup_preferred_max_vrefresh() assumes first mode
  is preferred
- [Low] drm/edid: public quirk entries placed in internal section of
  edid_quirk_list
--

commit ad4eec32a399ee6cda6493b68d4158cf2b2ad2e0
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds a new EDID quirk,
DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE, for five adaptive-sync eDP
panels and promotes the highest refresh rate detailed or DisplayID timing
matching the preferred resolution to be the preferred mode.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..f7f6428769c3d 100644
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
> +

[Severity: Low]
Should these five entries be placed in the public @drm_edid_quirk section at
the end of edid_quirk_list[]?  They use a bit from enum drm_edid_quirk, but
sit above the comment marking where @drm_edid_internal_quirk entries end and
@drm_edid_quirk entries begin alongside DRM_EDID_QUIRK_DP_DPCD_PROBE.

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
Does mode_vrefresh_gt() misorder interlaced modes against progressive modes?
Unlike drm_mode_vrefresh(), it omits the 2x numerator for
DRM_MODE_FLAG_INTERLACE (as well as DRM_MODE_FLAG_DBLSCAN and vscan > 1).

Because drm_mode_do_interlace_quirk() doubles vdisplay and vtotal for CEA
interlaced formats such as 1920x1080i while keeping the field pixel clock,
comparing 1920x1080p@50Hz against 1920x1080i@60Hz evaluates as 50 Hz > 60 Hz
and picks the lower refresh rate.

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
Can mode_is_valid_timing() accept malformed DisplayID timings that
drm_mode_validate_basic() will later prune?  It duplicates
drm_mode_validate_basic() but omits hdisplay <=3D hsync_start,
vdisplay <=3D vsync_start, and clock > 0.

In drm_mode_displayid_detailed(), u16 addition can wrap hsync_start below
hdisplay while still satisfying hsync_start <=3D hsync_end <=3D htotal.  Th=
at
mode would pass mode_is_valid_timing(), strip DRM_MODE_TYPE_PREFERRED from
the valid mode, and then be pruned by drm_mode_validate_basic(), leaving no
preferred mode.  Reusing drm_mode_validate_basic() avoids this divergence.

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
Can list_first_entry() pick a mode that is not actually the EDID preferred
mode?  On EDID revisions below 4 without DRM_EDID_FEATURE_PREFERRED_TIMING,
add_detailed_modes() does not mark any mode preferred, yet this treats the
first mode as preferred and can fabricate DRM_MODE_TYPE_PREFERRED on a
higher-refresh candidate.

The same happens if connector->probed_modes already contains modes before
drm_edid_connector_add_modes() runs: list_first_entry() anchors on a
pre-existing mode and can strip DRM_MODE_TYPE_PREFERRED from the true EDID
preferred mode.  Scanning probed_modes for DRM_MODE_TYPE_PREFERRED and
returning early if none is found avoids both cases.

[ ... ]

> +	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> +		if (cur_mode->hdisplay !=3D preferred_mode->hdisplay ||
> +		    cur_mode->vdisplay !=3D preferred_mode->vdisplay)
> +			continue;

[Severity: Low]
Should candidate matching also check that non-sync mode flags (such as
DRM_MODE_FLAG_INTERLACE) match preferred_mode?  Both
edid_fixup_preferred_max_vrefresh() and edid_prefer_displayid_mode() compare
only hdisplay and vdisplay.

If an interlaced detailed timing replaces a progressive preferred mode,
downstream fixed-mode matching such as is_alt_fixed_mode() in
drivers/gpu/drm/i915/display/intel_panel.c rejects modes whose non-sync
flags differ, dropping all progressive alternate fixed modes from
connector->panel.fixed_modes.

[ ... ]

> +	list_for_each_entry(cur_mode, &connector->probed_modes, head)
> +		cur_mode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +	candidate->type |=3D DRM_MODE_TYPE_PREFERRED;
> +}

[Severity: Medium]
Should VRR anchor selection be handled by mutating DRM_MODE_TYPE_PREFERRED
in core drm_edid.c via a per-panel quirk table?

Advertising a lower-refresh preferred timing followed by a higher-refresh
native detailed timing is valid for adaptive-sync eDP panels, so tracking
them in edid_quirk_list[] creates an unbounded quirk list.  Changing
DRM_MODE_TYPE_PREFERRED also changes drmModeModeInfo.type globally for
userspace and default mode selection across all DRM drivers, forcing higher
refresh rates and power draw even when VRR is disabled or unsupported.

VRR-capable drivers already receive all native-resolution detailed timings
in connector->probed_modes (for example, intel_panel_add_edid_fixed_modes()
collects them into connector->panel.fixed_modes regardless of which timing
is preferred) and can pick the highest refresh rate VRR anchor directly
without altering DRM_MODE_TYPE_PREFERRED.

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

[Severity: Medium]
When connector->probed_modes has no preferred mode yet, does this
unconditionally promote the first DisplayID mode to DRM_MODE_TYPE_PREFERRED
even when it was not flagged preferred?

Because add_displayid_formula_modes() also calls
edid_prefer_displayid_mode(), a panel without a base preferred DTD can end
up promoting a Type IX/X formula timing or a Type VII rev >=3D 2 YCbCr 4:2:0
timing.  This branch also skips mode_is_valid_timing(newmode): if that first
mode has invalid timings, it becomes preferred_mode, blocks later valid
higher-refresh DisplayID modes at the !mode_is_valid_timing(preferred_mode)
check, and leaves no preferred mode once drm_mode_validate_basic() prunes
it.

> +
> +	if (newmode->type & DRM_MODE_TYPE_PREFERRED) {
> +		list_for_each_entry(cur_mode, &connector->probed_modes, head)
> +			cur_mode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +		newmode->type |=3D DRM_MODE_TYPE_PREFERRED;
> +		return;
> +	}

[Severity: Medium]
Can a DisplayID preferred timing demote a higher-refresh native mode that
was already promoted?  In _drm_edid_connector_add_modes(),
add_displayid_detailed_modes() always runs after add_detailed_modes() and
edid_fixup_preferred_max_vrefresh() (contrary to the commit message claim
that DisplayID paths run both before and after the base EDID block).

If edid_fixup_preferred_max_vrefresh() promoted a 120 Hz native mode and a
DisplayID Type I or Type VII (rev < 2) descriptor flags the 60 Hz native
mode as preferred, this branch strips DRM_MODE_TYPE_PREFERRED from the
120 Hz mode and demotes the connector back to 60 Hz.

Two related issues in the same branch: if the DisplayID preferred mode has a
different resolution, returning immediately skips checking earlier modes in
probed_modes that match that resolution at a higher refresh rate.  It also
skips mode_is_valid_timing(newmode), so a malformed DisplayID preferred
descriptor (whose sync bounds drm_mode_displayid_detailed() does not clamp)
wipes the valid preferred mode and leaves no preferred mode after pruning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214081631.1543=
137-1-cengjianeng@huaqin.corp-partner.google.com?part=3D1
