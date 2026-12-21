Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF858606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntRA0ruk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9819C10E1C9;
	Mon, 21 Dec 2026 06:16:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8ADC10E012;
 Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85FD7404A1;
 Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445701F000DC;
 Mon, 21 Dec 2026 06:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797833795;
 bh=w3FRWVSth0PFmynEICv2Yo2wM5xIeKM8uEcKqw+nDqI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ntRA0rukNA8fsZWaUB6zUP37pGn6WTc6WtpI9B0IF39LZEWR0vf1rMgzMbhBixgJQ
 gg9vtNTi1IqMYCuzDZArSGUCd6f1CjmGG/bLo/J4X8Hfa3YDOwwQ1Y/FAoDlIlDfeL
 JLI/Z34lqrb6TCEh7gC6auJ1EF+ul7c36Q4zYxuEncqR8CihQy86ECqXu2yb/iWDhF
 G26pMoXHNStws0noUEfnlCHEmhtJ/zadvYvuaFMQSa4fAsVegcbFMIS2aMosFEP3mW
 o3FiqA5bncW4yLMkqtb2Yuz/8VZUY8Pv+lTy0U+A0TscgFiD4qm6S1NOwfujOcnJat
 BWNYdCFEgCfzw==
Message-ID: <sashiko-outbox-281011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
References: <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
 <4361f6687ba52b1ec248eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:16:34 +0000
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
- [Medium] drm/edid: edid_prefer_displayid_mode() scans non-descriptor
  modes
- [Medium] drm/edid: invalid preferred mode short-circuits
  edid_prefer_displayid_mode()
--

commit ab2115e62e35f8b59532d3bc8dcd5687632cb7d1
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds the DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE EDID
quirk for several eDP panels so that mode probing promotes the highest
refresh rate mode matching the preferred mode's resolution to be
preferred, covering both base EDID detailed timings and DisplayID
timings.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..193003ce8c472 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -3139,6 +3149,236 @@ static void edid_fixup_preferred(struct drm_conne=
ctor *connector)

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
> +		struct drm_display_mode *best =3D NULL;
> +
> +		/* Honour a valid DisplayID preferred flag, but never fabricate
> +		 * a preferred mode the EDID did not ask for.
> +		 */
> +		if (!(newmode->type & DRM_MODE_TYPE_PREFERRED) ||
> +		    !mode_is_valid_timing(newmode)) {
> +			newmode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +			return;
> +		}
> +
> +		/* Modes added before this one may include a higher refresh
> +		 * rate timing of the same resolution; prefer the highest one
> +		 * instead of the first DisplayID preferred flag.
> +		 */
> +		list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> +			if (cur_mode->hdisplay !=3D newmode->hdisplay ||
> +			    cur_mode->vdisplay !=3D newmode->vdisplay)
> +				continue;
> +
> +			if (!mode_flags_match(cur_mode, newmode))
> +				continue;
> +
> +			if (!mode_is_valid_timing(cur_mode))
> +				continue;
> +
> +			if (!best || mode_vrefresh_gt(cur_mode, best))
> +				best =3D cur_mode;
> +		}
> +
> +		if (best && mode_vrefresh_gt(best, newmode)) {
> +			newmode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +			best->type |=3D DRM_MODE_TYPE_PREFERRED;
> +		}
> +		return;
> +	}

[Severity: Medium]
Can this loop promote a non-descriptor mode over a DisplayID detailed
timing descriptor?

By the time add_displayid_detailed_modes() runs in
_drm_edid_connector_add_modes(), connector->probed_modes already holds
CVT, standard, established, CEA, and alternate CEA modes.

If the base EDID block marked no preferred mode, scanning all of
probed_modes here can strip DRM_MODE_TYPE_PREFERRED from the DisplayID
timing and promote a higher-refresh non-descriptor mode (such as an
alternate CEA mode) with incompatible blanking for a fixed-mode eDP panel.

> +	if (!mode_is_valid_timing(preferred_mode)) {
> +		/* The current preferred mode is invalid and will be pruned
> +		 * later; keep a valid DisplayID preferred flag so that the
> +		 * connector does not end up without a preferred mode.
> +		 */
> +		if (!mode_is_valid_timing(newmode))
> +			newmode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +		return;
> +	}
> +
> +	/* The quirk overrides the DisplayID preferred flag with the highest
> +	 * refresh rate fixup, drop the flag from the incoming mode.
> +	 */
> +	newmode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +	if (newmode->hdisplay !=3D preferred_mode->hdisplay ||
> +	    newmode->vdisplay !=3D preferred_mode->vdisplay)
> +		return;
> +
> +	if (!mode_flags_match(newmode, preferred_mode))
> +		return;
> +
> +	if (!mode_is_valid_timing(newmode) || !mode_is_valid_timing(preferred_m=
ode))
> +		return;

[Severity: Medium]
Does leaving DRM_MODE_TYPE_PREFERRED on an invalid preferred_mode
short-circuit every subsequent DisplayID timing?

Because edid_prefer_displayid_mode() stops at the first
DRM_MODE_TYPE_PREFERRED entry in connector->probed_modes, an invalid base
EDID mode (e.g. hsync_start > hsync_end after drm_mode_detailed() clamps
hsync_end) stays at the head and hits this early return for every timing.

As a result, higher-refresh DisplayID modes are never promoted, multiple
DisplayID modes can keep DRM_MODE_TYPE_PREFERRED, and drivers that read
probed_modes before basic validation prunes invalid modes (such as
intel_panel_add_edid_preferred_mode()) still select the invalid base mode.

Also, the !mode_is_valid_timing(preferred_mode) check below is dead code
because this branch already returned on the same condition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/4361f6687ba52b1ec24=
8eff891417c957290062b.1797832747.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D1
