Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C06606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrFtf25A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A659210E78B;
	Thu,  3 Dec 2026 20:18:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 551E210EB3F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 20:18:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0806440BF7;
 Thu,  3 Dec 2026 20:18:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C451F0092B;
 Thu,  3 Dec 2026 20:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796329092;
 bh=9PTEOPHCW29xUkj7g95g/74USl7X159quxUsu04b37w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CrFtf25ArKbFGNxS5N55lTg6j3HdHpjq0uWHv6pGUwF2eESAlz1MZfoiO5gUOnAby
 FzZxlE8vAmy4BEXxNZhP2KBYAG2qgZ6ZY8/azyAEiMgzA2dDTUxNxYdfuAquGVR19C
 Xldmt2ZyXu5oBjgaPnZOnz8Ehu/XRS+JD//QsA/xLq1z8BuJy6xvdEK7MCS1sVMIsE
 74jyXVHGI623x8YEJQccNaCmegfV4RcSmrwT3lSX6Pw5+kv1X7YNrcwkXDdwYZzADs
 ErWL8xKrxSfXDqJjFtZ7If/fxLErMOP1AcvoJUMprrMMrfuUhXT81fMQbfciz1W+4W
 hEE5jz/Ca7PGA==
Message-ID: <sashiko-outbox-248614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
 <20261203-meson-g12a-osd2-v3-1-2cf76729b5d5@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:18:11 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/meson: unvalidated fb->offsets[0] alignment for OSD1
  scanout
--

commit a76c56c51bbe01c45cc0741259ad172d1e6ce025
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: honor framebuffer offsets for the primary plane

This commit adds fb->offsets[0] to gem->dma_addr when computing
priv->viu.osd1_addr in meson_plane_atomic_update() so primary plane scanout
honors the framebuffer plane offset.

> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/=
meson_plane.c
> index c17afe6712f93..7174093227fd7 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -363,7 +363,7 @@ static void meson_plane_atomic_update(struct drm_plan=
e *plane,
>  	/* Update Canvas with buffer address */
>  	gem =3D drm_fb_dma_get_gem_obj(fb, 0);
>
> -	priv->viu.osd1_addr =3D gem->dma_addr;
> +	priv->viu.osd1_addr =3D gem->dma_addr + fb->offsets[0];
>  	priv->viu.osd1_stride =3D fb->pitches[0];
>  	priv->viu.osd1_height =3D fb->height;
>  	priv->viu.osd1_width =3D fb->width;

[Severity: Medium]
Should meson_plane_atomic_check() validate the alignment of fb->offsets[0]
before adding it to gem->dma_addr?

Neither drm_gem_fb_create() nor meson_plane_atomic_check() checks offset
alignment.  In linear mode, meson_canvas_config() programs ((addr + 7) >> 3=
),
silently rounding a non-8-byte-aligned offset (such as a 4-byte XRGB8888
offset) up by up to 7 bytes.

That shifts the scanout start and can cause the Canvas DMA engine to read up
to 7 bytes past the end of a tightly sized GEM buffer.

In AFBC mode, meson_gxm_afbcd_setup() truncates bits [3:0] for
OSD1_AFBCD_HDR_PTR and OSD1_AFBCD_FRAME_PTR while keeping them in
OSD1_AFBCD_CHROMA_PTR, and meson_g12a_afbcd_setup() writes osd1_addr without
checking 64-byte AFBC header alignment.

Rejecting unaligned fb->offsets[0] with -EINVAL in meson_plane_atomic_check=
()
for linear (8-byte) and AFBC modes would avoid silent misprogramming.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-meson-g12a=
-osd2-v3-0-2cf76729b5d5@baylibre.com?part=3D1
