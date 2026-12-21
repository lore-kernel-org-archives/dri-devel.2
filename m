Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7D1606A6A0
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCieJvuV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 957E810E2B0;
	Mon, 21 Dec 2026 07:57:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEB1110E8BA;
 Mon, 21 Dec 2026 07:57:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6FCE544662;
 Mon, 21 Dec 2026 07:57:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E5AF1F000D9;
 Mon, 21 Dec 2026 07:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797839867;
 bh=NS0gNUGVrX3VtUHgHJBf+7bYsckyUFbQ+yieQGh8EDc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kCieJvuVARKsFde5T/m2tT39UJJ0dDXSyZ9qEyTVECycJ5nrMR8vMOUy9LfTG7zCh
 vVc1JnLvUR/14dC7q1dTG/cLdY1mlCg8BL0aZfRLy/nkVmlxaa5d7rLdJozBSJxtou
 xTPZh/wKvgbG8tgroJ8BiGuDIi1COWRWWWeLiBvaaeEzY1uaphnrhAmO8RXngzob6h
 YDUltYtDrMQimBIOum/HKt8jSUyJfK3W5s8yxpMPHjrslxd4/aj4wxCLH+UWtmLyQ+
 sPW8XdkftMeeCnjTZul5Cd/XEx3CHBUN+TBVXlI3+ELV4cnggY1PrEUiCv11TV0PgG
 Ba3WfPkBxG7qA==
Message-ID: <sashiko-outbox-281158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
References: <7457cbbb3b4f89a7004a2d72b29926e0d2ed3d0d.1797836438.git.cengjianeng@huaqin.corp-partner.google.com>
 <8613e43fc3c2e4454bae0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:57:46 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/edid: post-DisplayID fixup scans non-descriptor modes
- [Medium] drm/edid: per-panel quirk mutates preferred mode for driver
  VRR policy
- [Low] drm/edid: DisplayID/vrefresh fixups ignore base_last_mode
  boundary
--

commit 3919861955b9ecdeac4a614e9e9d8fc6b6687fbb
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE for five eDP
panels so that EDID and DisplayID mode probing promotes the highest refresh
rate descriptor mode at the preferred resolution to DRM_MODE_TYPE_PREFERRED.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..52839dd892c55 100644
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
Should driver VRR anchor policy live in a per-panel quirk in drm_edid.c that
rewrites DRM_MODE_TYPE_PREFERRED?

Advertising a lower refresh rate as the first detailed timing and a higher
refresh rate as a secondary detailed timing is spec-compliant EDID behavior.
Mutating DRM_MODE_TYPE_PREFERRED in core EDID parsing changes the default
mode reported to userspace across all drivers, forcing the higher refresh
rate and link power even when VRR or LRR is unsupported or disabled.

Drivers can pick the highest refresh rate mode at the preferred resolution
as their VRR anchor directly without a per-panel quirk table or altering
DRM_MODE_TYPE_PREFERRED, as amdgpu_dm_get_highest_refresh_rate_mode() does.

[ ... ]

> @@ -3139,6 +3149,231 @@ static void edid_fixup_preferred(struct drm_conne=
ctor *connector)
>  	preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
>  }

[ ... ]

> +static bool
> +edid_fixup_preferred_max_vrefresh(struct drm_connector *connector,
> +				  struct drm_display_mode *first)

[ ... ]

> +	if (candidate =3D=3D preferred_mode)
> +		return true;
> +
> +	drm_dbg_kms(connector->dev,
> +		    "[CONNECTOR:%d:%s] preferred mode: " DRM_MODE_FMT
> +		    " replaced by " DRM_MODE_FMT "\n",
> +		    connector->base.id, connector->name,
> +		    DRM_MODE_ARG(preferred_mode), DRM_MODE_ARG(candidate));
> +
> +	list_for_each_entry(cur_mode, &connector->probed_modes, head)
> +		cur_mode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +	candidate->type |=3D DRM_MODE_TYPE_PREFERRED;
> +
> +	return true;
> +}
> +
> +/*
> + * Handle the preferred mode coming from DisplayID rather than the base =
EDID
> + * block. With the highest refresh rate fixup a DisplayID preferred flag=
 does
> + * not blindly override the previously picked preferred mode: the new mo=
de
> + * only becomes the preferred mode if it matches the resolution (ignoring
> + * sync polarity) and mode flags of the current preferred mode and has a
> + * higher refresh rate.
> + */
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
Can edid_prefer_displayid_mode() match a stale preferred mode left on
connector->probed_modes from an earlier probe?

_drm_edid_connector_add_modes() saves base_last_mode to skip pre-existing
entries, which can remain when a driver probes twice without draining
probed_modes (such as psb_intel_lvds_init() before
psb_intel_lvds_get_modes()).

Because edid_prefer_displayid_mode() walks from the list head rather than
base_last_mode->next, it can compare incoming DisplayID modes against a
stale preferred mode and drop DRM_MODE_TYPE_PREFERRED from a valid DisplayID
preferred mode.

Similarly, edid_fixup_preferred_max_vrefresh() clears
DRM_MODE_TYPE_PREFERRED from the whole probed_modes list on replacement, but
leaves pre-existing preferred flags before first intact when
candidate =3D=3D preferred_mode.

[ ... ]

> @@ -7293,13 +7536,52 @@ static int _drm_edid_connector_add_modes(struct d=
rm_connector *connector,
>  	 *
>  	 * XXX order for additional mode types in extension blocks?
>  	 */
> +	base_last_mode =3D connector->probed_modes.prev;
>  	num_modes +=3D add_detailed_modes(connector, drm_edid);
> +
> +	/*
> +	 * Do this right after the detailed timings were added, so that the
> +	 * candidates are limited to the panel's own timing descriptors.
> +	 * Start from the first mode added by add_detailed_modes(), so that
> +	 * modes already on probed_modes from an earlier probe are not
> +	 * scanned.
> +	 */
> +	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH=
_NATIVE) &&
> +	    !list_empty(&connector->probed_modes) &&
> +	    base_last_mode->next !=3D &connector->probed_modes)
> +		base_preferred =3D
> +			edid_fixup_preferred_max_vrefresh(connector,
> +				list_entry(base_last_mode->next,
> +					   struct drm_display_mode, head));
> +
>  	num_modes +=3D add_cvt_modes(connector, drm_edid);
>  	num_modes +=3D add_standard_modes(connector, drm_edid);
>  	num_modes +=3D add_established_modes(connector, drm_edid);
>  	num_modes +=3D add_cea_modes(connector, drm_edid);
>  	num_modes +=3D add_alternate_cea_modes(connector, drm_edid);
> +
> +	last_mode =3D connector->probed_modes.prev;
>  	num_modes +=3D add_displayid_detailed_modes(connector, drm_edid);
> +
> +	/*
> +	 * The DisplayID detailed timings are added after the CVT, standard,
> +	 * established and CEA modes, which do not come from the panel's own
> +	 * timing descriptors. Restrict the fixup to the modes added by
> +	 * add_displayid_detailed_modes() so that a non-descriptor mode can
> +	 * not be promoted to the preferred mode. If the base EDID block had
> +	 * no preferred mode at all, the base block detailed timings were
> +	 * never scanned either, so scan from the first descriptor mode
> +	 * instead of leaving a valid higher refresh rate detailed timing
> +	 * unpromoted.
> +	 */
> +	if (drm_edid_has_quirk(connector, DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH=
_NATIVE) &&
> +	    !list_empty(&connector->probed_modes) &&
> +	    last_mode->next !=3D &connector->probed_modes)
> +		edid_fixup_preferred_max_vrefresh(connector,
> +			list_entry(base_preferred ? last_mode->next :
> +				   base_last_mode->next,
> +				   struct drm_display_mode, head));

[Severity: Medium]
When base_preferred is false, can this second
edid_fixup_preferred_max_vrefresh() call promote a non-descriptor mode to
DRM_MODE_TYPE_PREFERRED?

Passing base_last_mode->next walks through the CVT, standard, established,
CEA, and alternate CEA modes added between add_detailed_modes() and
last_mode.  If DisplayID supplies a 59.94 Hz preferred timing, an
intermediate 60.00 Hz alternate CEA mode can be promoted over panel timings.

Recording the end of the add_detailed_modes() range and scanning the base
detailed and DisplayID ranges separately would exclude the non-descriptor
modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/8613e43fc3c2e4454ba=
e0f10f388fea68fc27e11.1797838830.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D1
