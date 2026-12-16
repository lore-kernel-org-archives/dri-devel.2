Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EFB606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5Pv4hVf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 214D4112AD6;
	Wed, 16 Dec 2026 16:41:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0061D112AD6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:41:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D95EE41708;
 Wed, 16 Dec 2026 16:41:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891341F00936;
 Wed, 16 Dec 2026 16:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797439285;
 bh=J1NT6uZ1HSfk1EOeePHUHgS16c2PLLMHvzT6WoRslSA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q5Pv4hVf61QDrMzO/ApWVKGLKh9A5PF0fcseZI34bNErzdzT4xC3r1GAWvkBGEZo8
 szyH65oy3Ufy4MvGVRWlfWs7KQPpn+sZSTDHJrfKQcwihWgJWD8iz2JFig1Y9Mmy22
 JVareYjTfQfFEL7oHotbqgPiB9QfF82mTIK0LjlathOfqxRnhbipQmPks/fuHSCdCi
 iECZj5w3PlPdyCrCE2OJpAH8lkZBsr4sptwMQqM7920x89I7lJ08qhZ6RxqYyEozZj
 L5PxnaVtHQZKlKMokna8GrSMZFkm5wUh+nCqGnD5gKXJ1g1jEQi7U+BoVo5sIRjChT
 IZCsca8dCL65A==
Message-ID: <sashiko-outbox-273500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] drm/mgag200: Use framebuffer damage iterator
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160334.63561-9-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
 <20261216160334.63561-9-tzimmermann@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:41:25 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] drm/mgag200: out-of-bounds VRAM/BAR0 write from unclipped
  FB damage
- [Medium] drm/mgag200: missing visibility check uploads VRAM on
  invisible planes
- [Medium] drm/mgag200: off-screen MMIO copy amplification without
  hardware panning
- [Medium] drm/mgag200: stale VRAM on pitch and src change with
  FB_DAMAGE_CLIPS
--

commit fdf023088502af135717ed7e22355d5da5585d36
Author: Thomas Zimmermann <tzimmermann@suse.de>

drm/mgag200: Use framebuffer damage iterator

This commit replaces the plane damage iterator with the framebuffer damage
iterator in mgag200_primary_plane_helper_atomic_update() so that all
framebuffer damage regions are copied to video memory regardless of plane
state.

> The plane damage iterator therefore reports the entire plane as damaged
> when the plane changes its source area. This triggers an update of the
> video memory, but breaks fast hardware panning.

[Severity: Medium]
Does mgag200 implement hardware panning?  plane_state->src_x and src_y are
unused in the driver, and mgag200_primary_plane_helper_atomic_update()
always calls mgag200_set_startadd(mdev, (u32)0).  G200SE A rev 01 and 02
also set bug_no_startadd, which prevents non-zero start addresses there.

Without panning, copying unclipped off-screen damage into mdev->vram adds
slow MMIO traffic for framebuffers larger than the active mode.  This also
extends mdev->rmmio_lock hold time during commit_tail and stalls concurrent
DDC/I2C transfers in mgag200_ddc_algo_bit_data_pre_xfer().

> diff --git a/drivers/gpu/drm/mgag200/mgag200_mode.c b/drivers/gpu/drm/mga=
g200/mgag200_mode.c
> index 4e952655e4f51..019ee7314db15 100644
> --- a/drivers/gpu/drm/mgag200/mgag200_mode.c
> +++ b/drivers/gpu/drm/mgag200/mgag200_mode.c
> @@ -503,15 +503,14 @@ void mgag200_primary_plane_helper_atomic_update(str=
uct drm_plane *plane,
>  	struct drm_device *dev =3D plane->dev;
>  	struct mga_device *mdev =3D to_mga_device(dev);
>  	struct drm_plane_state *plane_state =3D plane->state;
> -	struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_st=
ate(old_state, plane);
>  	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(plane_state);
>  	struct drm_framebuffer *fb =3D plane_state->fb;
> -	struct drm_atomic_helper_damage_iter iter;
> +	struct drm_atomic_helper_fb_damage_iter iter;
>  	struct drm_rect damage;
> =20
>  	mgag200_set_datasiz(mdev, fb->format->format);
> -	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
> -	drm_atomic_for_each_plane_damage(&iter, &damage) {
> +	drm_atomic_helper_fb_damage_iter_init(&iter, plane_state);
> +	drm_atomic_for_each_fb_damage(&iter, &damage) {
>  		mgag200_handle_damage(mdev, shadow_plane_state->data, fb, &damage);
>  	}

[Severity: Critical]
Can this overflow mdev->vram when a framebuffer is larger than physical
VRAM?  mgag200_mode_config_init() allows shmem framebuffers up to 4096x4096
(64 MiB at 32 bpp), while mdev->vram only maps PCI BAR 0 and
mdev->vram_available can be smaller still (G200EW3 reserves 4 MiB for BMC).

Previously, drm_atomic_helper_damage_iter_init() clipped damage to
plane_state->src, and atomic_check never checks new_fb->height *
new_fb->pitches[0] against mdev->vram_available.  Iterating over the full
framebuffer can write past BAR 0, causing BMC corruption or a page fault.

Validating the framebuffer size against mdev->vram_available in
mgag200_primary_plane_helper_atomic_check() would prevent this.

[Severity: Medium]
Will this overwrite VRAM for invisible planes and disabled CRTCs?
drm_atomic_helper_damage_iter_init() returned early when
!plane_state->visible, whereas drm_atomic_helper_fb_damage_iter_init() only
checks plane_state and plane_state->fb.

Because mgag200_primary_plane_helper_atomic_check() permits disabled CRTC
updates and returns 0 early on !new_plane_state->visible before format
checks, an off-screen plane commit still runs atomic_update and overwrites
scanout VRAM at offset 0.

Returning early when !plane_state->visible would avoid this.

[Severity: Medium]
Can dropping old_plane_state leave stale scanlines in VRAM when switching
to a framebuffer with a different pitch?  Previously, a change in
plane_state->src forced a full update in
drm_atomic_helper_damage_iter_init().

If a commit changes plane_state->src and fb->pitches[0] with the same format
and partial FB_DAMAGE_CLIPS, atomic_check leaves mode_changed false.
mgag200_set_offset() then programs the new stride while untouched VRAM rows
stay at the old pitch, corrupting the displayed image.

Forcing a full update when fb->pitches[0] changes would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160334.6356=
1-1-tzimmermann@suse.de?part=3D8
