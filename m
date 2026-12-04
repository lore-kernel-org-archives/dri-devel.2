Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFEA606A33A
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RVBM9w4q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EA0E112DF0;
	Fri,  4 Dec 2026 08:48:39 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AF8C112D79
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:11:03 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so586618f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796371861; x=1796976661;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
 b=RVBM9w4qeU6D7BKbMA9mjOwiZitHIDhrftItJ8RQo2rpwf1n+KBQF+OgJ8gDPchAq6
 xzuW6hHDnq8colReLu8+JF7AWe0jc7iiiJ2C2bLefp6MYTwc/m10+b1DiXz5G1X5kI8W
 bX/HPXTqBG2atb6VQduz5S/dsCfEicjHh4AePnOsIu1ePE3LKQ1S1PKFHG60f/p+vv8T
 a0+cxDD6lre8HvxPS56SFblXDhK/1dEQltbxezLz5aFRJzEj3/Ypt8+tkIWQE6EAZLQL
 QtuMU5sldne65Pirn8iMcvv5P44yLnxG9DDNOod0f7IBy8+G2oKMNv0VZA+Nxj0+U9HA
 LGCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371861; x=1796976661;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3bpHDnJBnAHLOd7nA4nJRyBNPI3HfgDkhB8ZdePaqng=;
 b=ddT9Gqe7sYUF35M/wpbaBn+fyr1bIQrP7PtjygyQ55UgMKZYgSSgsDeDTEN5XPjE6W
 YG5OgbKbD3pKGzB2s3YSJu0V/NNLNIhisWy8GnqgYjwCDaqCGIsTxjh61W2V/TqWECIs
 6YZw6rSYwezOuOjOgqIMTYXcVAvo00Ec1cFGcwqcK8Bn+cy2r1cSLG/m310j//vY8mkw
 YW/TYLXEg5h8cW7b3mdbDZ8N1IVTG1W6afxXxieZRfAr6pskx/aPvp07u/zb9Fsun4JW
 zT1XMUsHtOWgolbwqCaldBvDxuLBXqJUzmwdZRWaqR8rRcpIrxeKwvQDtCECJQsmtxWI
 25NA==
X-Gm-Message-State: APuU4Z/CxoakI1a0Xw5c97Zw3/ekA77Zz/LIxkh3oxSisOjqGWU1lSVZ
 ZefiCyQAff4w/1zVk14a6Nh/CbqcTYuYeDMpe2GfB/G4hjYirH+aMszwo9dyS6OqwtA=
X-Gm-Gg: AZFdTZd3nk/gq8OjiILqbiDK8dZUx5sRARDyU7ygjbs0qmtP5NbO/ss60rFKnpuGJdW
 LNWc/oAwCu6fRKLLIGzOn7k/9Adugk1n6Mhliiu3cau9JhAntRmRuaCP3cER6OL+tI+NVlqnEFG
 wQ7ewY/ZXzzBU1aNvCTnOtwiyELHu5ByhLblZDSp+BpaGJllQ4P5zSfAU/h7JUzA8PD8dh1FcJD
 Fi8clIaSlM3/FnFSx+UoCOOW9EZRbOBGvQNlTlEh3uxr54M2QNIxmXqJhAQpInIQtZBZQfWUQCF
 1XHU7G5+Sem1BS5aidIJelwAtnY5EFCqzjguXPMztHiHtpQ3xlFoAkZWZuqI1TEWrf1n0QsgzXQ
 u2pn82nrgEgoKB0f6Gopfo5XFq0qxqDO7cFWKtkwa1V448K403CzS6G3MAgQi3RmbFUrF8sfD0L
 fLpH9BNlxvhoT1UwlMHGU3Zngcnr1MPzHbjUicnSEAlan3d6z0cmgpqm4mds9BAx/0YBw9cV+b2
 AGH1+at6CqF6oxdRDCVhUV5WgnZK/riMax/OAuV4h9+ftqOKATzexwG+zQiE/8DjKqp5CASmyTN
 UDFlUi6LmY+juEBuN5TaJdv271kleXT7v2x/nqZEjVIe4WtIxQo=
X-Received: by 2002:a05:6000:240f:b0:4ce:a021:2b5e with SMTP id
 ffacd0b85a97d-4d1ead4f8b9mr2518330f8f.38.1796371861627; 
 Fri, 04 Dec 2026 00:11:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 00:11:01 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:02 +0100
Subject: [PATCH v4 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=2590;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=3IbULi5BZthASJS7eKek8t7j+MRvPpSCr8G7p+qQBXE=;
 b=FIId/vPB43yQjFVCsZ7L7NQe39Oaa0towRZKjx0ONWtLjfaLWay1NPGg42a9CW3Ban22osYBn
 P2Ie+Tv0firAu+wVFRzFzScGxnD89qFQZbCLQruQ4Nli+9xBFwptVnc
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 08:48:38 +0000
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested offset
within the object.

Reject unaligned scanout addresses, since the canvas rounds them up and
the AFBC decoder requires aligned headers.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index c17afe6712f9..30afeadc7e01 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -77,7 +77,12 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 {
 	struct drm_plane_state *new_plane_state = drm_atomic_get_new_plane_state(state,
 										 plane);
+	struct meson_plane *meson_plane = to_meson_plane(plane);
+	struct drm_framebuffer *fb = new_plane_state->fb;
+	struct drm_gem_dma_object *gem;
 	struct drm_crtc_state *crtc_state;
+	u32 alignment = 8;
+	int ret;
 
 	if (!new_plane_state->crtc)
 		return 0;
@@ -92,11 +97,23 @@ static int meson_plane_atomic_check(struct drm_plane *plane,
 	 * - Upscaling up to 5x, vertical and horizontal
 	 * - Final coordinates must match crtc size
 	 */
-	return drm_atomic_helper_check_plane_state(new_plane_state,
-						   crtc_state,
-						   FRAC_16_16(1, 5),
-						   DRM_PLANE_NO_SCALING,
-						   false, true);
+	ret = drm_atomic_helper_check_plane_state(new_plane_state,
+						  crtc_state,
+						  FRAC_16_16(1, 5),
+						  DRM_PLANE_NO_SCALING,
+						  false, true);
+	if (ret || !new_plane_state->visible)
+		return ret;
+
+	if (fb->modifier != DRM_FORMAT_MOD_LINEAR)
+		alignment = meson_vpu_is_compatible(meson_plane->priv,
+						    VPU_COMPATIBLE_G12A) ? 64 : 16;
+
+	gem = drm_fb_dma_get_gem_obj(fb, 0);
+	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
+		return -EINVAL;
+
+	return 0;
 }
 
 #define MESON_MOD_AFBC_VALID_BITS (AFBC_FORMAT_MOD_BLOCK_SIZE_16x16 |	\
@@ -363,7 +380,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1

