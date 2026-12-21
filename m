Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A41A606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAKZdMza
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0240310F58B;
	Mon, 21 Dec 2026 11:43:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1F5810F58B;
 Mon, 21 Dec 2026 11:43:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA48661DF4;
 Mon, 21 Dec 2026 11:43:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 662FC1F000DE;
 Mon, 21 Dec 2026 11:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797853397;
 bh=xMewQH4a3EJRxE0JUsT1IDD4cyEjBDVmG3Y0c/3MzuM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nAKZdMzaPB/aSwfOUtdUcWXhWfsysvwSKMZ/GITLyUgW9/Gt/H09x2te+L0lNFfcA
 CNRhdXALk6Urhyln/6q2+Sx2gPHitMhSRmFand3AocoQvWMH8ol30B3iVdgRai1KyT
 7zDDi8BVZ1rfQoc1OXMfpa7CD0ErJ3RprRQhX4WG2VxwTBXuHazV+MEhwPvaKuO1fe
 YMEThYrEzUbmmHKCQGOyQl37TyK/a8Io0N+IzNHPV9JWvS/T81HaH06n/lCzQK2cnQ
 sPnFDmksNBtxOKuWE6kgjfL8YEaRmQSbt0PpRXMPfKuXQkllwj46mhIMwEmabPnYkO
 2vpE3m6DUInBA==
Message-ID: <sashiko-outbox-281568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <4e053b1147a442bc7da3c2c686c6107da7e2d722.1797846690.git.cengjianeng@huaqin.corp-partner.google.com>
References: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
 <4e053b1147a442bc7da3c2c686c6107da7e2d722.1797846690.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:43:15 +0000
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
- [Medium] drm/edid: promoted preferred mode stripped before
  mode_valid() pruning
- [Low] drm/edid: per-panel preferred-mode override conflates UAPI with
  VRR anchor
--

commit d489989ea5211f95cee7d5f544be72b8eec4d5c5
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds the DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE EDID
quirk and five panel entries to promote the highest refresh rate timing
descriptor matching the preferred resolution to DRM_MODE_TYPE_PREFERRED.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..c731cbe885836 100644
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

[Severity: Low]
Should DRM_MODE_TYPE_PREFERRED be overridden in drm_edid.c for VRR
anchoring via a per-panel allowlist?

Mutating DRM_MODE_TYPE_PREFERRED changes the default mode exposed to all
DRM drivers, fbcon, and compositors for spec-compliant multi-refresh eDP
panels.  This forces the highest refresh rate as the default even when
VRR or LRR is unsupported or disabled, increasing idle power draw.

Commit "drm/i915/panel: anchor VRR on the highest vrefresh mode of the
panel" already selects the anchor from connector->panel.fixed_modes
gated on HAS_LRR().

Selecting the highest-refresh native mode in the driver, as
amdgpu_dm_get_highest_refresh_rate_mode() does, avoids mutating
DRM_MODE_TYPE_PREFERRED and avoids an unbounded per-panel quirk table.

[ ... ]

> +static struct drm_display_mode *
> +edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
> +				  struct drm_display_mode *first,
> +				  struct list_head *end,
> +				  struct drm_display_mode *preferred_hint)
> +{

[ ... ]

> +	list_for_each_entry(cur_mode, &connector->probed_modes, head)
> +		cur_mode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +	preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
> +
> +	return preferred_mode;
> +}

[Severity: Medium]
Can clearing DRM_MODE_TYPE_PREFERRED here leave the connector with no
preferred mode if the promoted timing is later pruned?

edid_fixup_preferred_max_vrefresh() runs during
drm_helper_probe_get_modes(), before __drm_helper_update_and_validate()
and drm_mode_prune_invalid() apply driver and link mode_valid() checks.

If the promoted highest-refresh mode cannot be driven (for example, on
a degraded DP link or without DSC) and gets pruned, nothing restores
DRM_MODE_TYPE_PREFERRED on the panel's original lower-refresh timing,
leaving connector->modes without a preferred mode.

On i915, moving DRM_MODE_TYPE_PREFERRED also points
intel_panel_preferred_fixed_mode() at the higher-clock mode.  That can
cause intel_dp_can_link_train_fallback_for_edp() to reject fallback to a
link rate that still supports the original preferred timing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4e053b1147a442bc7da=
3c2c686c6107da7e2d722.1797846690.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D1
