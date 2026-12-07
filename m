Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1348E606A339
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crom+ehF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 813A310E04A;
	Mon,  7 Dec 2026 17:32:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 208ED10E04A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:32:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 08F0441265;
 Mon,  7 Dec 2026 17:32:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BC71F00936;
 Mon,  7 Dec 2026 17:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796664744;
 bh=WsM4lX16gMHURZYRMVKIiDHv/vO/1FdCmmhJXIw7VCA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Crom+ehFfrSus7lqQbfKzcXdWziqS8lmhqyvgqP+u4gy4AkeWZTguOzcBVV0DN28p
 Q+SHavq4EdJfcJwkO59zNcEJ2AHK3DxbD8Wyx1M0SqYCee8ZK2x1ch5eSVhESyrryp
 mpVHycDw+ZXKvtZalDHJ3b9mEg0Qx1QYH3RfUPsA1oelH8b+namJoBxHJmjIA5/HP5
 Api6WOACp3TpcZutFhyh0uyZIf/qcArW+ZFZSZLYqEP3JkKRoqQXMVaQPRlbhfl68r
 VU2bOrreBQ73rYV4DJfbnhNshIegTjgOEMm9kYrtETY6JXbQ2Bzi0aqQAuPatDNDVf
 7iwfStufaZ7ZA==
Message-ID: <sashiko-outbox-254617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:32:24 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/meson: undocumented core drm_gem_fb_prepare() API bundled in
  driver fix
--

commit d0c351326ae12c7b8da333d5bb09b1cc23ae438d
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: honor framebuffer offsets for the primary plane

This commit adds framebuffer offset handling and alignment checks for the
Meson primary plane, validates AFBC buffer bounds before registering the
framebuffer, and programs the superblock-aligned height on G12A.

> diff --git a/drivers/gpu/drm/drm_gem_framebuffer_helper.c b/drivers/gpu/d=
rm/drm_gem_framebuffer_helper.c
> index 88808e972cc15..4468de3a94604 100644
> --- a/drivers/gpu/drm/drm_gem_framebuffer_helper.c
> +++ b/drivers/gpu/drm/drm_gem_framebuffer_helper.c

[ ... ]

> -int drm_gem_fb_init_with_funcs(struct drm_device *dev,
> -			       struct drm_framebuffer *fb,
> -			       struct drm_file *file,
> -			       const struct drm_format_info *info,
> -			       const struct drm_mode_fb_cmd2 *mode_cmd,
> -			       const struct drm_framebuffer_funcs *funcs)
> +int drm_gem_fb_prepare(struct drm_device *dev, struct drm_framebuffer *f=
b,
> +		       struct drm_file *file, const struct drm_format_info *info,
> +		       const struct drm_mode_fb_cmd2 *mode_cmd)

[ ... ]

> +EXPORT_SYMBOL_GPL(drm_gem_fb_prepare);

[Severity: Low]
Should the DRM core helper changes be split into a separate prerequisite
commit?

This patch is titled as a drm/meson fix with Fixes: bbbe775ec5b5 ("drm: Add
support for Amlogic Meson Graphic Controller"), yet it exports the new
drm_gem_fb_prepare() helper and changes drm_gem_fb_afbc_init() preconditions
without mentioning either in the changelog.

Bundling a new exported DRM core API into a driver fix reduces core review
visibility and complicates stable backports.

Also, meson_fb_create() checks afbc->offset + afbc->afbc_size locally rather
than handling afbc_fb->offset in drm_gem_fb_afbc_init().  A prerequisite
drm/gem-fb-helper commit could add drm_gem_fb_prepare() and that offset che=
ck,
keeping the drm/meson fix self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-meson-g12a=
-osd2-v5-0-b51b88720aa7@baylibre.com?part=3D1
