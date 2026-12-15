Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA7606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzgVqhwN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0111711221D;
	Tue, 15 Dec 2026 19:15:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3605211221D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:15:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C961625DB;
 Tue, 15 Dec 2026 19:15:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3FDA1F00936;
 Tue, 15 Dec 2026 19:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797362128;
 bh=YJTQMRGFQkGtPglj2L3keepj3Ml2TbdMyVLvUm9efbo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dzgVqhwN/3J4hG97Nkpevwalvpegl9MSH4dyixYv1xvF6n83pbni3hNjx+wt9nz3K
 IbyyGW8J209p62zlFtg8fKP8PtRXjS0aG00b8P8fMwLybvKR0LDl7yfyz/wLfg4HE2
 BYzryi9QwthugYdKctx6R+cHReZtmNIPCmGJLJdRbNPvKiSNfD1Qn7B+kgGTwwRAIg
 mYOoB8M5uHX3X5/fsilPFDLuP9Pb4za5L2VFg2o4Iy7BU2hn6qF/zWYD5H07spiTn4
 77Vn7gFatBUYq7xWfOrPKbw8tkCt6SBWP53l8aSFaK+n0PC9MkfH4GKAtKl+qpQbIi
 EB2DOvTpe4WRQ==
Message-ID: <sashiko-outbox-271319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
To: "Kevin Hilman" <khilman@baylibre.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <7hld5ql626.fsf@baylibre.com>
References: <20261111224015.2003c9ba@kemnade.info>
 <7hld5ql626.fsf@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:15:27 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/omap: greedy overlay reassignment breaks OMAP3
  multi-plane resume
- [Medium] drm/omap: greedy overlay reassignment on resume swaps DISPC
  overlays
- [Low] drm/omap: unconditional overlay drop in
  omap_plane_atomic_check() masks desync
--

commit f81195737b4f50531935e46e2b63bcf6cc7c725a
Author: Kevin Hilman <khilman@baylibre.com>

drm/omap: reassign hw overlays left stale by suspend/resume

This commit clears a plane state's overlay and r_overlay pointers in
omap_plane_atomic_check() when the global overlay map no longer assigns
them to that plane, so visible planes reassign overlays on resume.

> diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapd=
rm/omap_plane.c
> index e3f60046afcc8..ba0008660e58a 100644
> --- a/drivers/gpu/drm/omapdrm/omap_plane.c
> +++ b/drivers/gpu/drm/omapdrm/omap_plane.c

[ ... ]

> @@ -250,6 +251,19 @@ static int omap_plane_atomic_check(struct drm_plane =
*plane,
>  	DBG("%s: visible %d -> %d", plane->name,
>  	    old_plane_state->visible, new_plane_state->visible);
> =20
> +	/*
> +	 * drm_atomic_helper_suspend() saves the plane states but not the
> +	 * global state, so after resume the plane state can still hold hw
> +	 * overlays that the global overlay map no longer assigns to this
> +	 * plane.  Drop them: a visible plane then gets overlays assigned
> +	 * again, and they are not released a second time.
> +	 */
> +	overlay_map =3D omap_overlay_global_state->hwoverlay_to_plane;
> +	if (omap_state->overlay && overlay_map[omap_state->overlay->idx] !=3D p=
lane)
> +		omap_state->overlay =3D NULL;
> +	if (omap_state->r_overlay && overlay_map[omap_state->r_overlay->idx] !=
=3D plane)
> +		omap_state->r_overlay =3D NULL;
> +
>  	if (!new_plane_state->visible) {
>  		omap_overlay_release(state, omap_state->overlay);
>  		omap_overlay_release(state, omap_state->r_overlay);

[Severity: Medium]
Can dropping the saved overlay pointers here cause resume to fail with
-ENOMEM on OMAP3 when all three planes were active before suspend?

On OMAP3, GFX supports ARGB8888 without scaling, VIDEO1 supports scaling
and XRGB8888 without ARGB8888, and VIDEO2 supports both.  Before suspend,
plane 0 can validly hold VIDEO2 (scaled ARGB8888), plane 1 VIDEO1
(unscaled XRGB8888), and plane 2 GFX (unscaled ARGB8888).

On resume, drm_atomic_helper_check_planes() checks planes in index order
and omap_plane_find_free_overlay() picks the lowest free index.  Plane 0
gets VIDEO2, plane 1 takes GFX, and plane 2 fails with -ENOMEM since
VIDEO1 lacks ARGB8888, aborting drm_atomic_helper_resume().

Reclaiming the saved overlay pointers into overlay_map for duplicated
states (or saving and restoring omap_global_state across suspend/resume)
would avoid this starvation.

[Severity: Medium]
Could reassigning overlays from scratch on resume swap physical DISPC
overlays between planes and invert z-order or drop alpha blending?

If plane 0 held VIDEO1 and plane 1 held GFX before suspend (both unscaled
XRGB8888), resume checks plane 0 first and gives it GFX, moving plane 1
to VIDEO1.

On OMAP2, OMAP3, and AM43xx, OMAP_DSS_OVL_CAP_ZORDER is absent so
stacking order is fixed to physical overlay ID; swapping GFX and VIDEO1
inverts plane stacking.

On OMAP3 and AM43xx, VIDEO1 also lacks alpha caps while GFX supports
them, so moving plane 1 to VIDEO1 turns dispc_ovl_setup_global_alpha()
and dispc_ovl_set_pre_mult_alpha() into silent no-ops.

[Severity: Low]
Should this fixup be gated on state->duplicated (or warn when
!state->duplicated)?

Every caller of omap_overlay_release() runs after these lines, so
unconditionally clearing mismatched overlays makes
WARN_ON(!overlay_map[overlay->idx]) in omap_overlay_release() unreachable
and silently masks any overlay-map desync during normal atomic commits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7hld5ql626.fsf@bayl=
ibre.com?part=3D1
