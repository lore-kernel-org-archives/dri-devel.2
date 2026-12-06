Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB25F606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 22:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTvGCvMu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABE5210EA84;
	Sun,  6 Dec 2026 22:15:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0F5610E437
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 22:15:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AB25605DC;
 Sun,  6 Dec 2026 22:15:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54611F0092B;
 Sun,  6 Dec 2026 22:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796595343;
 bh=1gHZBk2ccJO4dxzGIrXk7C/UIMhqX5rJtOsliTKUZPk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FTvGCvMuUjA93jjyjeNXyoE/pdJ3AXT7hniOnqUXNuyOu29lA49PjDgSRYeYYJcbr
 zo+KYkCBN7KVNjY4b8XBWhnXjFDUWkQelqOGqY+5YOMEBZsc0iEkKXpfgjbMKxlvuu
 S4wyBSSTkBwVdhMeYVfnsvqG/1gfijon9wTzpve3YBb28QZrZMjsM25DIpOltrCdBi
 ZDDziFj4wAfB9TjkwzoPcXH+RkL3BNq16xU1LSW9Ybzw2iIsLO1NpY5eUNrzUoYPuS
 TLJnmZbHmZ90ZLf9QRsgiqTGeCzG586JJe5rWNKejSFx6/txHBef6xc5HIr3HFh4Bo
 64E2Tpq8ArJWw==
Message-ID: <sashiko-outbox-252951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
To: "Anush Veeranala" <j@gnu.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <877bhm3wyi.fsf@gnu.org>
References: <877bhm3wyi.fsf@gnu.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:15:43 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/fb-helper: pan_display_atomic() skips atomic check when
  blanked
- [Low] drm/fb-helper: hotplug restore inherits sticky
  FB_ACTIVATE_KD_TEXT flag
--

commit c4d38e1dd5147815a7e22c57038068141ba26ca7
Author: Anush Veeranala <j@gnu.org>

drm/fb-helper: Keep blanked outputs off across restore, hotplug and pan

This patch tracks the last DPMS mode in struct drm_fb_helper so unforced
restores and hotplugs on atomic drivers keep blanked outputs off via
drm_client_modeset_dpms(), while pans skip their commit until unblank. Forc=
ed
restores still light the outputs and reset dpms_mode to DRM_MODE_DPMS_ON.

> diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm=
/clients/drm_fbdev_helper.c
> index 415764ee086a8..51ed7da977445 100644
> --- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
> +++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
> @@ -105,6 +105,22 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct d=
rm_fb_helper *fb_helper,
>  		 * racing here, see drm_fb_helper_set_par().
>  		 */
>  		ret =3D drm_client_modeset_commit_locked(&fb_helper->client);
> +		/*
> +		 * Forced restores light the outputs, blanked or not: fbcon
> +		 * forces one when switching back to text mode and then
> +		 * unblanks, and sysrq forces one to show the console. Later
> +		 * restores, such as the delayed hotplug's below, keep them on.
> +		 */
> +		fb_helper->dpms_mode =3D DRM_MODE_DPMS_ON;
> +	} else if (fb_helper->dpms_mode !=3D DRM_MODE_DPMS_ON &&
> +		   drm_drv_uses_atomic_modeset(fb_helper->dev)) {
> +		/*
> +		 * Keep blanked outputs off. Legacy DPMS doesn't commit the
> +		 * configuration, so legacy drivers keep committing it with the
> +		 * outputs on.
> +		 */
> +		ret =3D drm_client_modeset_dpms(&fb_helper->client,
> +					      fb_helper->dpms_mode);
>  	} else {
>  		ret =3D drm_client_modeset_commit(&fb_helper->client);
>  	}

[Severity: Low]
Can a hotplug event while blanked still take the force branch here and turn
the outputs back on?

drm_fb_helper_hotplug_event() calls drm_fb_helper_set_par(), which reads
force from info->var.activate & FB_ACTIVATE_KD_TEXT. That flag is only
cleared by update_screen() -> fbcon_switch(), which fbcon_unblank() skips
when fbcon_is_active() is false (e.g. while info->state is suspended).

If the VT switches to KD_GRAPHICS before fbcon_resumed() runs,
FB_ACTIVATE_KD_TEXT stays set in info->var.activate, so a later hotplug whi=
le
blanked lights the outputs and resets dpms_mode to DRM_MODE_DPMS_ON.

Calling __drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false)
directly from drm_fb_helper_hotplug_event() (or clearing FB_ACTIVATE_KD_TEXT
once consumed) would keep hotplug restores unforced.

[ ... ]

> @@ -1251,7 +1276,14 @@ static int pan_display_atomic(struct fb_var_screen=
info *var,
>  	dy =3D var->yoffset - info->var.yoffset;
>  	pan_set(fb_helper, dx, dy);
> =20
> -	ret =3D drm_client_modeset_commit_locked(&fb_helper->client);
> +	/*
> +	 * Keep blanked outputs off: the next commit, such as the one that
> +	 * unblanks them, applies the new offsets.
> +	 */
> +	if (fb_helper->dpms_mode =3D=3D DRM_MODE_DPMS_ON)
> +		ret =3D drm_client_modeset_commit_locked(&fb_helper->client);
> +	else
> +		ret =3D 0;
>  	if (!ret) {
>  		info->var.xoffset =3D var->xoffset;
>  		info->var.yoffset =3D var->yoffset;

[Severity: Medium]
Can skipping atomic validation here latch invalid offsets in client.modesets
and prevent the display from unblanking?

On a mixed-resolution multi-head setup, __drm_fb_helper_find_sizes() sets
xres_virtual/yres_virtual to the largest display and xres/yres to the
smallest, so fb_pan_display() accepts offsets that push the larger CRTC past
the framebuffer bounds.

Previously, drm_client_modeset_commit_locked() failed in
drm_atomic_plane_check() with -ENOSPC and rolled back pan_set(). With
ret =3D 0 when blanked, those out-of-bounds mode_set->{x,y} values stay sto=
red.

Later commits on fb_helper->client, including unblanking via
drm_fb_helper_dpms() (which ignores commit errors) and restores, then fail
with -ENOSPC, leaving all outputs stuck off until a hotplug reprobes the
modesets or offsets are panned back in range.

Calling drm_client_modeset_check(&fb_helper->client) in the else branch wou=
ld
validate the new offsets without lighting the outputs and preserve the
pan_set() rollback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/877bhm3wyi.fsf@gnu.=
org?part=3D1
