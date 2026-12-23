Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FF2606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEjkoFGf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAAF910E0DB;
	Wed, 23 Dec 2026 20:27:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C72210E5B2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 20:27:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F7B8416DB;
 Wed, 23 Dec 2026 20:27:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71AE91F000D9;
 Wed, 23 Dec 2026 20:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798057658;
 bh=xM9rCFqLf45/NwZcfMCMaFgNBm/K/OIPScO5xNkSufY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NEjkoFGfMrzf0CP/xR0HVcPXJ2beBVdiLyEpi5Kh37gA9Hc64zeye1H0ULEjQT9uT
 fgMvNUe+/mKhiZKtXzUmqIinilo6dVJJkWNtdM+MIb7st7Tx23nkXDXw5DscWkAao+
 uSTTCdM/fxybpYyzVEgYROSPK+rEhbqQyrdkH9QZnzcBuFk8DAKyG1UHRKnaf3uESw
 ch8drUB+hptLZHCM2RvTISvEOxsSGkXiAp+5uoKGorbk2ZccG6Z8ft/gZBbctnDWEk
 Eg5AhZ/LXKBnRh9K1Z1yuhtNBXLHTKpx3+9mJHstrhjVvdd180xwrkU5hquBhcLSaT
 mM8Xp7LbDwBIQ==
Message-ID: <sashiko-outbox-286571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/mipi-dbi: Send the damaged areas separately
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 20:27:38 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/mipi-dbi: per-clip updates corrupt pixels in
  waveshare_command()
- [Medium] drm/mipi-dbi: unbounded damage clip loop risks hang and SPI
  amplification
- [Medium] drm/mipi-dbi: per-clip DMA-BUF CPU access syncs in
  mipi_dbi_buf_copy()
--

commit 970db6c64b36bc612c59e034d4e09babc89c4aad
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

drm/mipi-dbi: Send the damaged areas separately

This commit changes drm_mipi_dbi_plane_helper_atomic_update() to iterate
over individual plane damage clips instead of merging them into a single
bounding rectangle.

> diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_db=
i.c
> index 1583f7248573b..81a185cedbcb8 100644
> --- a/drivers/gpu/drm/drm_mipi_dbi.c
> +++ b/drivers/gpu/drm/drm_mipi_dbi.c
> @@ -357,6 +357,7 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct d=
rm_plane *plane,
>  	struct drm_shadow_plane_state *shadow_plane_state =3D to_drm_shadow_pla=
ne_state(plane_state);
>  	struct drm_framebuffer *fb =3D plane_state->fb;
>  	struct drm_plane_state *old_plane_state =3D drm_atomic_get_old_plane_st=
ate(state, plane);
> +	struct drm_atomic_helper_damage_iter iter;
>  	struct drm_rect rect;
>  	int idx;
> =20
> @@ -364,7 +365,8 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct d=
rm_plane *plane,
>  		return;
> =20
>  	if (drm_dev_enter(plane->dev, &idx)) {
> -		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rec=
t))
> +		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state=
);
> +		drm_atomic_for_each_plane_damage(&iter, &rect)
>  			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
>  					  &shadow_plane_state->fmtcnv_state);
>  		drm_dev_exit(idx);

[Severity: Medium]
Can sending damage clips individually corrupt pixels on ili9486 panels?

With merged damage, multi-clip updates whose bounding box exceeded 16
RGB565 pixels (32 bytes) bypassed the 8-bit parameter check in
waveshare_command().  Sending clips separately calls mipi_dbi_fb_dirty()
with len <=3D 32 whenever a clip has 16 or fewer pixels (such as 4x4 areas):

drivers/gpu/drm/tiny/ili9486.c:waveshare_command() {
    ...
	/* 8-bit configuration data, not 16-bit pixel data */
	if (num <=3D 32) {
		for (i =3D 0; i < num; i++)
			buf[i] =3D cpu_to_be16(par[i]);
		num *=3D 2;
		data =3D buf;
	}

	/*
	 * Check whether pixel data bytes needs to be swapped or not
	 */
	if (*cmd =3D=3D MIPI_DCS_WRITE_MEMORY_START && !mipi->swap_bytes)
		bpw =3D 16;
    ...
}

Because that branch does not check *cmd !=3D MIPI_DCS_WRITE_MEMORY_START,
waveshare_command() widens each pixel byte to 16 bits, doubles num, and
still sets bpw =3D 16, writing twice as many corrupted bytes to GRAM.

Guarding the num <=3D 32 branch with *cmd !=3D MIPI_DCS_WRITE_MEMORY_START
would avoid this regression.

[Severity: Medium]
Should this loop cap the clip count or fall back to a merged update?

DRM does not limit the number of rects in FB_DAMAGE_CLIPS or reject
overlapping clips, whereas drm_atomic_helper_damage_merged() previously
capped each commit to one mipi_dbi_fb_dirty() call.

A local DRM master submitting a large FB_DAMAGE_CLIPS blob can now keep
this loop running uninterruptible SPI transfers for hours while holding
drm_dev_enter() (the global drm_unplug_srcu read lock), stalling
drm_dev_unplug() system-wide and blocking modeset locks or commit workers.

Even on benign overlapping or tiled updates, each clip repeats
window-address SPI setup and loses the zero-copy tr =3D src->vaddr path in
mipi_dbi_fb_dirty() because full is false.

Falling back to a merged or full-screen update when the clip count or
combined area exceeds a threshold would bound both the SPI work and the
drm_unplug_srcu hold time.

[Severity: Medium]
Does calling mipi_dbi_fb_dirty() per clip now repeat full-framebuffer
DMA-BUF CPU access syncs for every damage rect?

Every partial clip has full =3D=3D false and enters mipi_dbi_buf_copy(), wh=
ich
calls drm_gem_fb_begin_cpu_access() and drm_gem_fb_end_cpu_access() on each
iteration instead of once per plane update.

For PRIME-imported framebuffers (such as buffers exported by panfrost),
each begin/end pair locks obj->resv and syncs the entire framebuffer BO,
turning one full-buffer cache sync per frame into one per damage clip.

Hoisting drm_gem_fb_begin_cpu_access() and drm_gem_fb_end_cpu_access()
outside the damage loop via an internal copy helper (preserving the
exported mipi_dbi_buf_copy() for callers like ili9225) would avoid the
repeated syncs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223201438.1149=
639-1-angelo.compagnucci@gmail.com?part=3D1
