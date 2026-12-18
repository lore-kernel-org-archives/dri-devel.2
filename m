Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D70606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyT1ZWip
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D9CD10E386;
	Fri, 18 Dec 2026 17:03:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 584C310E386
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:03:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1FDEE437A9;
 Fri, 18 Dec 2026 17:03:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D2B1F000DB;
 Fri, 18 Dec 2026 17:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797613406;
 bh=IkWpIlJeuYokb2KW4rgTpkjpDrFkIYhAVHB+kL1LV5s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VyT1ZWiphbayZfUquaxRZjlhedeiJrm3M6bkOo8CrliQ8JWZplBtqTJ5m9PZjJW7n
 ogNHVj3/vH6u72IjQ5Qn2UuHjXVfmGo3kOnHKEyOK9+EaH+rwez6Lc5vl38OChvHEL
 /JWiaOgUoY9oqwnVOkLsRj7NaGaefoY6EZVJW6a6XlRXsJHT1UUsqHmJbAJe7up445
 XzpWZc2/Sv1ApglKu4ZOu8NqdDOXpbasAZxqFvwt00IhWKtKjIljgwgJCAXTMJrDwe
 Jvlo9qExFK2HzuDrpKonm01SkbIYH3x44aUExdmnY9DXofKVdrfeeB2hLa/cHWDllw
 ndE/UEdYqil7Q==
Message-ID: <sashiko-outbox-278251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/omap: reassign hw overlays left stale by
 suspend/resume
To: =?utf-8?b?S2V2aW4gSGlsbWFuIChUSSk=?= <khilman@baylibre.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
References: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:03:25 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/omap: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] drm/omap: greedy overlay reassignment on resume swaps DISPC
  overlays
- [Medium] drm/omap: greedy resume overlay reallocation fails
  OMAP3/AM43xx with -ENOMEM
- [Low] drm/omap: omap_drm_resume() accesses internal
  mode_config.suspend_state
--

commit 7de1d4daa01c90d8d27e68a8c4c31ba2810e3fd4
Author: Kevin Hilman (TI) <khilman@baylibre.com>

> drm/omap: reassign hw overlays left stale by suspend/resume
>
> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> but not omapdrm's global state.  Suspend's disable commit releases the
> planes' hw overlays from the global overlay map; resume restores the
> saved plane states, which still point at those overlays, and
> omap_plane_atomic_check() keeps them since nothing seems to have
> changed.  The map now says the overlays are free while planes use them,
> and the next suspend warns when it releases them again:
>
>   WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomi=
c_check+0x3c4/0x470 [omapdrm]
>
> Drop the hw overlays from the saved plane states before resuming, so
> that the resume commit assigns overlays to the visible planes again.
>
> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> Reported-by: Andreas Kemnade <andreas@kemnade.info>
> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info

[Severity: High]
This commit message is missing a Signed-off-by trailer.

> diff --git a/drivers/gpu/drm/omapdrm/omap_drv.c b/drivers/gpu/drm/omapdrm=
/omap_drv.c
> index 89a6d3b4aa6f7..b2cd3b5f07653 100644
> --- a/drivers/gpu/drm/omapdrm/omap_drv.c
> +++ b/drivers/gpu/drm/omapdrm/omap_drv.c
> @@ -847,6 +847,9 @@ static int omap_drm_resume(struct device *dev)
>  	struct omap_drm_private *priv =3D dev_get_drvdata(dev);
>  	struct drm_device *drm_dev =3D priv->ddev;
> =20
> +	if (drm_dev->mode_config.suspend_state)
> +		omap_plane_drop_suspended_overlays(drm_dev->mode_config.suspend_state);
> +
>  	drm_mode_config_helper_resume(drm_dev);
> =20
>  	return omap_gem_resume(drm_dev);

[Severity: Low]
Should omap_drm_resume() reach directly into
drm_dev->mode_config.suspend_state?

struct drm_mode_config documents suspend_state as managed internally by
drm_mode_config_helper_suspend() and drm_mode_config_helper_resume(), and
no other DRM driver accesses it directly.

Drivers that need custom handling either keep their own pointer via
drm_atomic_helper_suspend() and drm_atomic_helper_resume(), or fix up
duplicated states in atomic_check using drm_atomic_commit.duplicated.

> diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapd=
rm/omap_plane.c
> index e3f60046afcc8..a75fb5bbc71db 100644
> --- a/drivers/gpu/drm/omapdrm/omap_plane.c
> +++ b/drivers/gpu/drm/omapdrm/omap_plane.c
> @@ -43,6 +43,25 @@ bool is_omap_plane_dual_overlay(struct drm_plane_state=
 *state)
>  	return !!omap_state->r_overlay;
>  }
> =20
> +/*
> + * drm_atomic_helper_suspend() saves the plane states but not the global
> + * state, whose hw overlay map the suspend commit has cleared.  Drop the
> + * saved planes' hw overlays so that the resume commit assigns them agai=
n.
> + */
> +void omap_plane_drop_suspended_overlays(struct drm_atomic_commit *state)
> +{
> +	struct drm_plane_state *plane_state;
> +	struct drm_plane *plane;
> +	int i;
> +
> +	for_each_new_plane_in_state(state, plane, plane_state, i) {
> +		struct omap_plane_state *omap_state =3D to_omap_plane_state(plane_stat=
e);
> +
> +		omap_state->overlay =3D NULL;
> +		omap_state->r_overlay =3D NULL;
> +	}
> +}

[Severity: Medium]
Can clearing the saved overlays swap DISPC overlays between active planes on
resume, inverting z-order and dropping alpha blending on OMAP2, OMAP3, and
AM43xx?

Before suspend, plane 1 can be enabled first on OMAP_DSS_GFX and plane 0
second on OMAP_DSS_VIDEO1.  After clearing both overlays, resume runs
omap_plane_atomic_check() in plane-index order and
omap_plane_find_free_overlay() gives GFX to plane 0 and VIDEO1 to plane 1.

On OMAP2, OMAP34xx, OMAP36xx, and AM43xx, overlays lack
OMAP_DSS_OVL_CAP_ZORDER so dispc_ovl_set_zorder() returns early and stacking
is fixed by physical overlay ID, inverting the planes' z-order.

On OMAP3 and AM43xx, VIDEO1 also lacks OMAP_DSS_OVL_CAP_GLOBAL_ALPHA and
OMAP_DSS_OVL_CAP_PRE_MULT_ALPHA, which omap_plane_atomic_check() does not
require in caps, so dispc_ovl_setup_global_alpha() and
dispc_ovl_set_pre_mult_alpha() become silent no-ops for plane 1.

Restoring the saved overlay mapping into omap_global_state on resume instead
of clearing and reallocating would preserve the pre-suspend assignments.

[Severity: Medium]
Does greedy overlay reallocation in plane-index order cause
drm_atomic_helper_resume() to fail with -ENOMEM on OMAP3 and AM43xx, leaving
displays blank after resume?

On OMAP3 and AM43xx, GFX supports ARGB8888 without scaling, VIDEO1 supports
scaling and XRGB8888 without ARGB8888, and VIDEO2 supports both.

Before suspend, a valid 3-plane layout can place plane 0 on VIDEO2 (ARGB8888
with src_h !=3D crtc_h, such as on interlaced VENC output), plane 1 on VIDE=
O1
(unscaled XRGB8888), and plane 2 on GFX (unscaled ARGB8888).

After dropping the saved overlays, omap_plane_find_free_overlay() scans from
index 0 without backtracking in plane-index order: plane 0 takes VIDEO2,
plane 1 greedily takes GFX, and plane 2 has no compatible overlay left
because VIDEO1 does not support ARGB8888.

omap_overlay_assign() returns -ENOMEM, drm_atomic_helper_resume() aborts,
and drm_mode_config_helper_resume() clears suspend_state, leaving all
outputs disabled.  Reclaiming the saved overlay pointers into
omap_global_state on resume would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-omapdrm-ov=
erlay-resume-v2-1-5a2ed1d7f3da@baylibre.com?part=3D1
