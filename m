Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33307606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEtAik39
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A20610E695;
	Mon, 21 Dec 2026 05:42:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40B3210E55B;
 Mon, 21 Dec 2026 05:42:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 38D1D602C4;
 Mon, 21 Dec 2026 05:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9CED1F000D9;
 Mon, 21 Dec 2026 05:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797831762;
 bh=z9v9okOruwh8GLu3oh04psFg5YHPveW510q+9SYWeXs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jEtAik399hxLjzxE9vlBTV69kSuUXE4NzwQEJccSm3bU11L7vzV8zwURHMuxbJZA0
 k2rQgW9wDRr4anfHC/D++jid+4TDn3YLCO6Zrtj9XS17boy1a5GRYIkEAe5M1vK6Jw
 WKhYaHoIGTswpFMP42wRahGjTauPJGVlzaFFPQGwWglh9YoyfSWSE9aNIGj0OGrKkW
 oqsH9b205H+sPPMNMAADO9LhyxERFIJdoNJmrKPpfKw5NyEQakxF2SgXVv0Divb/cd
 q6NoBlq5K111Y0vkxP0JzKcCemfF02ZtmRsduVgUxCzF3cbKo/F0kt/Zxcb5Vh+jbs
 My2VVwn4jtumw==
Message-ID: <sashiko-outbox-280986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] drm/edid: prefer the highest vrefresh native
 mode for adaptive sync panels
To: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
References: <sashiko-outbox-268116@kernel.org>
 <2dc04ed6ba30719b40205122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:42:42 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/edid: commit message contradicts
  edid_prefer_displayid_mode() behavior
- [Medium] drm/edid: exact mode->flags check rejects sync polarity
  differences
- [Low] drm/edid: inverted DRM_MODE_FLAG_INTERLACE scaling in
  mode_vrefresh_gt()
- [Low] drm/edid: edid_prefer_displayid_mode() drops valid DisplayID
  preferred flag
- [Low] drm/edid: edid_prefer_displayid_mode() misses earlier
  higher-refresh modes
--

commit 011af078bb682e8c3ff84c3d8e02d4e8caa1ef87
Author: cengjianeng <cengjianeng@huaqin.corp-partner.google.com>

drm/edid: prefer the highest vrefresh native mode for adaptive sync panels

This commit adds DRM_EDID_QUIRK_PREFER_HIGHEST_REFRESH_NATIVE for five eDP
panels so mode probing promotes the highest refresh rate native mode to
preferred across base EDID detailed timings and DisplayID timing blocks.

> The DisplayID paths can also provide the preferred mode, and they run
> after the base EDID block has been parsed. Handle them as well: a
> DisplayID mode that is flagged preferred overrides the earlier pick, and
> otherwise it can become the preferred mode when it has the same resolution
> and a higher refresh rate.

[Severity: Medium]
Does this match what edid_prefer_displayid_mode() implements?  When a
preferred mode already exists in connector->probed_modes,
edid_prefer_displayid_mode() unconditionally clears DRM_MODE_TYPE_PREFERRED
from the incoming DisplayID mode and only promotes it when its resolution
and mode->flags match and its refresh rate is strictly higher.

Either the commit message should be updated to match the code, or
edid_prefer_displayid_mode() should be changed if a DisplayID preferred
flag is meant to override the earlier pick.

> diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
> index b57a193df391e..6c81fa9854865 100644
> --- a/drivers/gpu/drm/drm_edid.c
> +++ b/drivers/gpu/drm/drm_edid.c

[ ... ]

> @@ -3139,6 +3149,177 @@ static void edid_fixup_preferred(struct drm_conne=
ctor *connector)
>  	preferred_mode->type |=3D DRM_MODE_TYPE_PREFERRED;
>  }
> =20
> +/* Returns true if @a has a strictly higher refresh rate than @b. */
> +static bool mode_vrefresh_gt(const struct drm_display_mode *a,
> +			     const struct drm_display_mode *b)
> +{
> +	u64 a_vtotal =3D a->vtotal, b_vtotal =3D b->vtotal;
> +
> +	/* Match drm_mode_vrefresh() semantics for interlaced, doublescan and
> +	 * multi-frame (vscan > 1) timings.
> +	 */
> +	if (a->flags & DRM_MODE_FLAG_INTERLACE)
> +		a_vtotal *=3D 2;
> +	if (a->flags & DRM_MODE_FLAG_DBLSCAN)
> +		a_vtotal *=3D 2;
> +	if (a->vscan > 1)
> +		a_vtotal *=3D a->vscan;
> +
> +	if (b->flags & DRM_MODE_FLAG_INTERLACE)
> +		b_vtotal *=3D 2;
> +	if (b->flags & DRM_MODE_FLAG_DBLSCAN)
> +		b_vtotal *=3D 2;
> +	if (b->vscan > 1)
> +		b_vtotal *=3D b->vscan;
> +
> +	/* Avoid integer truncation of the vrefresh computation. */
> +	return (u64)a->clock * b->htotal * b_vtotal >
> +	       (u64)b->clock * a->htotal * a_vtotal;
> +}

[Severity: Low]
Doesn't multiplying a_vtotal and b_vtotal by 2 for DRM_MODE_FLAG_INTERLACE
halve an interlaced mode's refresh rate instead of doubling it?  In
drm_mode_vrefresh(), DRM_MODE_FLAG_INTERLACE doubles the numerator (clock),
while only DRM_MODE_FLAG_DBLSCAN and vscan > 1 scale the denominator.

Today the factor of 2 cancels out because callers require matching flags,
but it will invert the comparison if progressive and interlaced modes are
ever compared.

[ ... ]

> +	list_for_each_entry(cur_mode, &connector->probed_modes, head) {
> +		if (cur_mode->hdisplay !=3D preferred_mode->hdisplay ||
> +		    cur_mode->vdisplay !=3D preferred_mode->vdisplay)
> +			continue;
> +
> +		if (cur_mode->flags !=3D preferred_mode->flags)
> +			continue;

[Severity: Medium]
Will this exact mode->flags comparison (and the matching check in
edid_prefer_displayid_mode()) reject valid higher-refresh modes that differ
only in sync polarity?

add_displayid_formula_modes() creates modes via drm_cvt_mode(), which
always sets +hsync -vsync (reduced blanking) or -hsync +vsync (standard
blanking), so any DisplayID formula mode is skipped whenever the base EDID
preferred timing uses another polarity such as -hsync -vsync.  Detailed
timings on eDP panels can also vary in sync polarity; masking out the four
sync polarity flags as in intel_panel.c:is_alt_fixed_mode() from commit
2bd0db4b3f0b ("drm/i915: Allow panel fixed modes to have differing sync
polarities") avoids rejecting them.

[ ... ]

> +	if (!preferred_mode) {
> +		/* Honour a valid DisplayID preferred flag, but never fabricate
> +		 * a preferred mode the EDID did not ask for.
> +		 */
> +		if (!(newmode->type & DRM_MODE_TYPE_PREFERRED) ||
> +		    !mode_is_valid_timing(newmode))
> +			newmode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +		return;
> +	}

[Severity: Low]
Can this miss an earlier higher-refresh mode when the base EDID has no
preferred timing?  If a higher-refresh timing appears before the first
DisplayID descriptor flagged DRM_MODE_TYPE_PREFERRED, it is added while
preferred_mode is still NULL, and returning here leaves the lower-refresh
DisplayID mode preferred without revisiting earlier modes in
connector->probed_modes.

> +	/* The quirk overrides the DisplayID preferred flag with the highest
> +	 * refresh rate fixup, drop the flag from the incoming mode.
> +	 */
> +	newmode->type &=3D ~DRM_MODE_TYPE_PREFERRED;
> +
> +	if (newmode->hdisplay !=3D preferred_mode->hdisplay ||
> +	    newmode->vdisplay !=3D preferred_mode->vdisplay)
> +		return;
> +
> +	if (newmode->flags !=3D preferred_mode->flags)
> +		return;
> +
> +	if (!mode_is_valid_timing(newmode) || !mode_is_valid_timing(preferred_m=
ode))
> +		return;

[Severity: Low]
Can clearing DRM_MODE_TYPE_PREFERRED before checking
mode_is_valid_timing(preferred_mode) leave the connector with no preferred
mode at all?

drm_mode_detailed() can add a base EDID preferred timing with
hsync_start > hsync_end (when hsync_offset > hblank clamps hsync_end to
htotal), which edid_fixup_preferred_max_vrefresh() leaves marked preferred.
This path then strips DRM_MODE_TYPE_PREFERRED from a valid DisplayID
preferred mode and returns early, after which drm_mode_validate_basic()
prunes the invalid base mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2dc04ed6ba30719b402=
05122d13629357c3df75c.1797831054.git.cengjianeng@huaqin.corp-partner.google=
.com?part=3D1
