Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AE4606A325
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OybqM1Ig
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FD8510F5E5;
	Tue,  1 Dec 2026 08:00:54 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05D0D10E11D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:58:56 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so8552739f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796075934; x=1796680734;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FtNtE5Kf7PXWIuxI6Y8+c5V7ZFWDFFZ43HBpkljhwKU=;
 b=OybqM1IgqBBoZ+3zEpazUZietJcfe1pLvgXU2bkgDfNQYaj44WSXvK5FbpfG7Wl6dJ
 Kw5pyRYEW9DA1H+/rzyoQ5hS8Ya8USSJmzH314VdvqtUxf4lwO1ToArB2dDp+CyYtnPw
 ghNKNYtR8hFektQhyrtU+mQ0j/uTEAt2wlr5PHfvxMkVwq0ItG7NwV7isV2sPW+3fQyl
 mXDO74f5noV9lK42ghZMjiOSK4fMc5vpcxYygoSRk+s/uI38YagaN6z6lu7w7W+kCZQj
 qPY7SWW8vvXMthQSsZYtH5LgRS+UtH79zvquiciUumitBlSJEcuZbubJNTtcw6vfNvAM
 6oIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075934; x=1796680734;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FtNtE5Kf7PXWIuxI6Y8+c5V7ZFWDFFZ43HBpkljhwKU=;
 b=tYjbZ4YgiZciBEnRH0L+JfbRsmzc6T+zPwRw/zpXDVr0Ty4+Oj3SQAxCLsT+4aN+Rm
 1V2Ytziq3rwqD7A9lwcWj1yPEQjT2D+itjQen7TlT8Dz23PQifwX3CuZKOnRGkALenTs
 HyTyTXOasyR+nv0qsM0iDnxl70krBZbZUlwgusmnc5UOqzETyJHkUV4x4x/cI/6Z6vY0
 Jo2HQ6VBtTW7KaD0Ls+yuf8RNVynPN7ywlDd0FWr/BvSZNhCf4wpTbABZpoTEMvqLkoP
 TCZwaTJkMJJQQXXeBjQrc/tBwhZTgj6SEVQGYGihMhP2G1uDaG5ic9cla2GQSnRXD1Ky
 IeIg==
X-Gm-Message-State: APuU4Z+gYaO7GSG8p41qkmqFcBowzX/e0vCgtRzT6djp0hkc744DZSKF
 tttEeR3L25Ze/E5sGLPrn5cJnEb99qxUsOE2DJRCZUSOHQOcZgG4tX10rVk/UDYF02/YgibTXxu
 kFvkf
X-Gm-Gg: AZFdTZcpcg9asSy02shhILW7bUOVD7rGyo2UqJfDAJAlKsYlcBHXgjhWZoghUOiBcVV
 U7dGcFYtSoTI+mwk2sIqWoHMU0Fng+xy1Bxs979ZSLPsdOeKIRjgXv8eiBOyDlA3kUqAHWipWuI
 GvG9rBTzzx5ZNd8viddV8mOO/xv6mDT3p60Ni0vvIidDR8zyqSWsJq02soP4/G6lmVMjYztpHD3
 WQIbJB78rdTQUs6FlsJ/5UlDeja24YutW0NIUSVzM4sFuAAroFsn3GJxCwblw7v8FnebrmrrHxV
 YrpyZvKnlO7py/5VzYNW+m4jWkZWqLDxFjJdbKoWGbDHK8CyUskLc5edGpHDS+DdZwDZ47sv84k
 OMZobHqpbS7BetvY9ziq9smFaSBc7Lx0y8V0lNVToDCElsZIq+TfoCAezNc7ypQBI7E96PvpyBV
 A2QH2alfUBEU/Vifc3/p6yvoalHt6V/nMwdecYLcFmNKalIn/Z+aSVd68Almy3Mtf1vGLTAJIPQ
 wDiatRUaTmZspQCfzDelpdaw6bJGC5bJ1mMAWdCo0Te6C0jPX9GHabRifB+6GoR2iqwcWja8R3s
 5IKfez0yvDob5YKKsRvhLDGv5hQqC8+fdCBkitgjIOk39l8WFIg=
X-Received: by 2002:adf:e00f:0:20b0:48e:932:aefa with SMTP id
 ffacd0b85a97d-4abb27268e7mr48623982f8f.26.1796075934361; 
 Mon, 30 Nov 2026 13:58:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:58:54 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:55 +0100
Subject: [PATCH 6/8] drm/meson: select RGB plane registers by OSD index
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-6-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=8104;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=xTbBMu1SHM0qw2kZJXwrA+IdaqodCmDBIQc0FrTxLtk=;
 b=sV2Kr8SvTlVU62Eq5V2LJpW2mPIl/qz3OHZiqhJxpbs2nZHxHG+wCtxTspXPuYf3TE+x1e2a3
 f66mcQhB9f4A6//hN0cSHRsWJZrIVpNg6LmyfgEFGfuMZ+PnjeZfYuM
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pass the OSD index through plane creation and use it to select the scanout
cache, canvas and control registers. Move the common register writes to
meson_crtc_flush_osd() so OSD2 can reuse them.

Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
hardware programming order.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 35 +++++++++++++++++++++--------------
 drivers/gpu/drm/meson/meson_drv.c   |  2 +-
 drivers/gpu/drm/meson/meson_plane.c | 37 +++++++++++++++++++++++--------------
 drivers/gpu/drm/meson/meson_plane.h |  2 +-
 4 files changed, 46 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 27a10508c56e..55edb8e2e1af 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -145,6 +145,26 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
 	drm_crtc_vblank_on(crtc);
 }
 
+static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
+{
+	struct meson_osd_state *osd = &priv->viu.osd[index];
+	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
+	u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
+	u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
+	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
+	unsigned int i;
+
+	writel_relaxed(osd->ctrl_stat,
+		       priv->io_base + _REG(ctrl_stat));
+	writel_relaxed(osd->ctrl_stat2,
+		       priv->io_base + _REG(ctrl_stat2));
+	for (i = 0; i < 4; i++)
+		writel_relaxed(osd->blk0_cfg[i],
+			       priv->io_base + _REG(blk0_cfg + i));
+
+	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -317,20 +337,7 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
-		writel_relaxed(priv->viu.osd[0].ctrl_stat,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
-		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
-			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
-		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
-			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
+		meson_crtc_flush_osd(priv, 0);
 
 		if (priv->viu.osd1_afbcd) {
 			if (meson_crtc->enable_osd1_afbc)
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 94d100d8963c..1a3215bf239c 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 			goto exit_afbcd;
 	}
 
-	ret = meson_plane_create(priv);
+	ret = meson_plane_create(priv, 0);
 	if (ret)
 		goto exit_afbcd;
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 1c65aedd3926..dca295841728 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -66,6 +66,7 @@
 struct meson_plane {
 	struct drm_plane base;
 	struct meson_drm *priv;
+	unsigned int index;
 	bool enabled;
 };
 #define to_meson_plane(x) container_of(x, struct meson_plane, base)
@@ -251,11 +252,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 									   plane);
 	struct drm_rect dest = drm_plane_state_dest(new_state);
 	struct meson_drm *priv = meson_plane->priv;
-	struct meson_osd_state *osd = &priv->viu.osd[0];
 	struct drm_framebuffer *fb = new_state->fb;
 	struct drm_gem_dma_object *gem;
 	unsigned long flags;
-	u8 canvas_id_osd1;
+	unsigned int index = meson_plane->index;
+	struct meson_osd_state *osd = &priv->viu.osd[index];
+	bool afbcd;
 
 	/*
 	 * Update Coordinates
@@ -269,9 +271,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
 	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
 	    fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
-		priv->viu.osd1_afbcd = true;
+		afbcd = true;
 	else
-		priv->viu.osd1_afbcd = false;
+		afbcd = false;
+	priv->viu.osd1_afbcd = afbcd;
 
 	/* Enable OSD and BLK0, set max global alpha */
 	osd->ctrl_stat = OSD_ENABLE |
@@ -279,14 +282,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 				   OSD_BLK0_ENABLE;
 
 	osd->ctrl_stat2 = readl(priv->io_base +
-					  _REG(VIU_OSD1_CTRL_STAT2));
-
-	canvas_id_osd1 = priv->canvas_id_osd[0];
+					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
 
 	/* Set up BLK0 to point to the right canvas */
-	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
+	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 			/* This is the internal decoding memory address */
 			priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
@@ -310,7 +311,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
 		osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
 
-	if (priv->viu.osd1_afbcd &&
+	if (afbcd &&
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
 		osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
 			priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
@@ -385,7 +386,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	osd->height = fb->height;
 	osd->width = fb->width;
 
-	if (priv->viu.osd1_afbcd) {
+	if (afbcd) {
 		priv->afbcd.modifier = fb->modifier;
 		priv->afbcd.format = fb->format->format;
 
@@ -429,7 +430,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 				    priv->io_base + _REG(VPP_MISC));
 
 	meson_plane->enabled = false;
-	priv->viu.osd[0].enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
@@ -542,7 +543,14 @@ static const uint64_t format_modifiers_default[] = {
 	DRM_FORMAT_MOD_INVALID,
 };
 
-int meson_plane_create(struct meson_drm *priv)
+/**
+ * meson_plane_create - Register an RGB plane
+ * @priv: Meson DRM device
+ * @index: Zero-based OSD index
+ *
+ * Return: 0 on success or a negative error code.
+ */
+int meson_plane_create(struct meson_drm *priv, unsigned int index)
 {
 	struct meson_plane *meson_plane;
 	struct drm_plane *plane;
@@ -554,6 +562,7 @@ int meson_plane_create(struct meson_drm *priv)
 		return -ENOMEM;
 
 	meson_plane->priv = priv;
+	meson_plane->index = index;
 	plane = &meson_plane->base;
 
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
@@ -575,7 +584,7 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
 	if (ret) {
 		drm_plane_cleanup(plane);
 		return ret;
diff --git a/drivers/gpu/drm/meson/meson_plane.h b/drivers/gpu/drm/meson/meson_plane.h
index 1460e182cd22..6e891d54bb63 100644
--- a/drivers/gpu/drm/meson/meson_plane.h
+++ b/drivers/gpu/drm/meson/meson_plane.h
@@ -13,6 +13,6 @@
 
 #include "meson_drv.h"
 
-int meson_plane_create(struct meson_drm *priv);
+int meson_plane_create(struct meson_drm *priv, unsigned int index);
 
 #endif /* __MESON_PLANE_H */

-- 
2.34.1

