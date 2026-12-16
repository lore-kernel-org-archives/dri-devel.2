Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6F0606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXu9FTcm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76E9410E9C5;
	Wed, 16 Dec 2026 16:22:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73ADA10E9C5
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:22:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 27925402A8;
 Wed, 16 Dec 2026 16:22:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D01AA1F00936;
 Wed, 16 Dec 2026 16:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797438149;
 bh=BZEWlSpUfCBx4Z74gvsFJHK0zcaoZucRQh2UQ1aJvnE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LXu9FTcmzPvh7Q1slb2lUM77aBpZgON2l+fzQshLilYIR5vcmE0yH6AcxVOSBb+Kk
 JFBj5VkxILAEmJQ5mp9cnuD+lw9LVt4aUwK655YsftcSFlRK6rdKcIkZZLWhD+Izzp
 n8gwzcofLqfdxX/th7QuXmM0A8jQ625LUQ0YFFTfSRZBeYqPRiI7tx7xEfM3TOOrQp
 aC8VJ4jqUpjAO9PVaG6djKygsadWabzlgtA+nEZ4Au9dmvS6r1mnMlx8cgjLM1MqhW
 q+/0lr+CM4sggGhiP8dfMdcw62WMWm0j+4G/i3wiU6TK2t0Ckqji8kLUwi+2dxAqCi
 TpCpbVREfCZRQ==
Message-ID: <sashiko-outbox-273458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/8] drm/ast: Use framebuffer damage iterator
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160334.63561-5-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
 <20261216160334.63561-5-tzimmermann@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:22:28 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] drm/ast: heap overflow in
  ast_cursor_plane_helper_atomic_update()
- [Critical] drm/ast: VRAM ioremap overflow in
  ast_primary_plane_helper_atomic_update()
- [Medium] drm/ast: cursor enable skips image and base setup with empty
  damage clips
- [Medium] drm/ast: unnecessary cursor conversion and MMIO upload when
  invisible
- [Medium] drm/ast: primary plane copies off-screen fb over MMIO without
  panning
--

commit 418e1926500b16084a4bd255ab828f1082436a47
Author: Thomas Zimmermann <tzimmermann@suse.de>

drm/ast: Use framebuffer damage iterator

This commit replaces the plane damage iterator with the framebuffer damage
iterator in the ast cursor and primary plane atomic_update helpers so that
all framebuffer damage areas are transferred to video memory regardless of
plane state.

> diff --git a/drivers/gpu/drm/ast/ast_cursor.c b/drivers/gpu/drm/ast/ast_c=
ursor.c
> index 690d4cd1db5ee..c55ae2a595f4a 100644
> --- a/drivers/gpu/drm/ast/ast_cursor.c
> +++ b/drivers/gpu/drm/ast/ast_cursor.c
> @@ -252,7 +252,6 @@ static void ast_cursor_plane_helper_atomic_update(str=
uct drm_plane *plane,
>  	struct drm_plane_state *plane_state =3D drm_atomic_get_new_plane_state(=
state, plane);
>  	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(plane_state);
>  	struct drm_framebuffer *fb =3D plane_state->fb;
> -	struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_st=
ate(state, plane);
>  	struct ast_device *ast =3D to_ast_device(plane->dev);
>  	struct drm_rect damage;
>  	u64 dst_off =3D ast_plane->offset;
> @@ -267,7 +266,7 @@ static void ast_cursor_plane_helper_atomic_update(str=
uct drm_plane *plane,
>  	 * engine to the offset.
>  	 */
> =20
> -	if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &dama=
ge)) {
> +	if (drm_atomic_helper_fb_damage_merged(plane_state, &damage)) {
>  		const u8 *argb4444 =3D ast_cursor_plane_get_argb4444(ast_cursor_plane,
>  								   shadow_plane_state,
>  								   &damage);

[Severity: Critical]
Can this overflow ast_cursor_plane->argb4444 when the cursor plane is not
visible?

ast_cursor_plane_helper_atomic_check() returns early before validating the
cursor framebuffer dimensions when !new_plane_state->visible:

drivers/gpu/drm/ast/ast_cursor.c:ast_cursor_plane_helper_atomic_check() {
    ...
	if (ret || !new_plane_state->visible)
		return ret;

	if (new_fb->width > AST_MAX_HWC_WIDTH || new_fb->height > AST_MAX_HWC_HEIG=
HT)
		return -EINVAL;
    ...
}

Since drm_atomic_helper_commit_planes() is called with flags=3D0,
ast_cursor_plane_helper_atomic_update() still runs for an off-screen cursor
or disabled CRTC.  drm_atomic_helper_fb_damage_merged() ignores
plane_state->visible and returns damage covering the full framebuffer.

ast_cursor_plane_get_argb4444() then writes past the fixed 8192-byte
ast_cursor_plane->argb4444 array inside struct ast_device, causing a heap
buffer overflow.  Immediately after, ast_cursor_calculate_checksum()
underflows (AST_MAX_HWC_WIDTH - width) * sizeof(u16) and reads out of bound=
s.

[Severity: Medium]
Can enabling or resizing the cursor plane with empty FB_DAMAGE_CLIPS skip
ast_set_cursor_image() and ast_set_cursor_base()?

Previously, drm_atomic_helper_damage_merged() compared plane_state->src
against old_plane_state->src and forced a full update on enable or resize.
Without that check, enabling the cursor on an active CRTC with an empty clip
such as {0, 0, 0, 0} makes drm_atomic_helper_fb_damage_merged() return fals=
e.

ast_set_cursor_enabled(ast, true) then enables the hardware cursor with
unprogrammed base address registers and stale cursor data.  Partial clips on
enable or resize similarly leave the rest of ast_cursor_plane->argb4444
stale.

[Severity: Medium]
Does ignoring plane_state->visible here cause unnecessary format conversion
and MMIO uploads on invisible cursor updates?

When an off-screen cursor plane is updated with fb_damage_clips left NULL
(for example via legacy cursor moves), drm_atomic_helper_fb_damage_merged()
now requests a full framebuffer update instead of returning false.

Even for valid cursor framebuffers, every invisible cursor update then runs
software conversion, checksum calculation, and an 8 KiB PCIe MMIO upload
while holding ast->modeset_lock.

> diff --git a/drivers/gpu/drm/ast/ast_mode.c b/drivers/gpu/drm/ast/ast_mod=
e.c
> index efecc11938874..78bc3130aa1d9 100644
> --- a/drivers/gpu/drm/ast/ast_mode.c
> +++ b/drivers/gpu/drm/ast/ast_mode.c
> @@ -569,7 +569,7 @@ static void ast_primary_plane_helper_atomic_update(st=
ruct drm_plane *plane,
>  	struct drm_crtc *crtc =3D plane_state->crtc;
>  	struct drm_crtc_state *crtc_state =3D drm_atomic_get_new_crtc_state(sta=
te, crtc);
>  	struct drm_rect damage;
> -	struct drm_atomic_helper_damage_iter iter;
> +	struct drm_atomic_helper_fb_damage_iter iter;
> =20
>  	if (!old_fb || (fb->format !=3D old_fb->format) || crtc_state->mode_cha=
nged) {
>  		struct ast_crtc_state *ast_crtc_state =3D to_ast_crtc_state(crtc_state=
);
> @@ -580,8 +580,8 @@ static void ast_primary_plane_helper_atomic_update(st=
ruct drm_plane *plane,
> =20
>  	/* if the buffer comes from another device */
>  	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE) =3D=3D 0) {
> -		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state=
);
> -		drm_atomic_for_each_plane_damage(&iter, &damage) {
> +		drm_atomic_helper_fb_damage_iter_init(&iter, plane_state);
> +		drm_atomic_for_each_fb_damage(&iter, &damage) {
>  			ast_handle_damage(ast_plane, shadow_plane_state->data, fb, &damage,
>  					  &shadow_plane_state->fmtcnv_state);
>  		}

[Severity: Critical]
Can this overflow ast->vram when the framebuffer is larger than
ast_plane->size?

mode_config allows framebuffers up to 1920x2048 (about 15 MiB at XRGB8888),
while ast_mm_init() maps as little as 4 MiB of VRAM depending on the card
and BMC reservation.  ast_primary_plane_helper_atomic_check() does not check
that fb->height * fb->pitches[0] fits in ast_plane->size.

Previously, plane damage iteration clipped copies to plane_state->src (the
active mode), keeping non-panned standard-pitch framebuffers within VRAM.
This change copies the full framebuffer via ast_handle_damage(), overwriting
cursor VRAM and writing past the devm_ioremap_wc() mapping.

[Severity: Medium]
Should the primary plane copy off-screen framebuffer regions over PCIe MMIO
when ast does not support hardware panning?

When an attached framebuffer is larger than the active mode (such as a shar=
ed
multi-monitor framebuffer), this copies off-screen pixels and damage clips
into ast->vram on every update while holding ast->modeset_lock, increasing
PCIe MMIO writes and contention with DDC and DP polling.

ast never reads plane_state->src and intentionally programs
ast_set_start_address_crt1() only once in
ast_primary_plane_helper_atomic_enable() with fixed offset 0 to avoid BMC
scanout stalls, so the primary plane gets no fast panning benefit here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160334.6356=
1-1-tzimmermann@suse.de?part=3D4
