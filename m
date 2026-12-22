Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29C4606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HXhXN+6F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D98310F037;
	Tue, 22 Dec 2026 20:07:20 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B6D210F03D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:06:46 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so746095f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797970005; x=1798574805;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IrnFRrpgzI0GfIRotnKdEL1UO1458JZebx7CRy9Mprs=;
 b=HXhXN+6FAPyQVvQMNZZQvUa2XIzsiS/9lsD9J2OE1gFBDKDW+gjhiQ4CxQveE7n5+I
 289VWrSLkK/HUt3pQRmYy2KlyXl8lKOf1nmDAgR8c2u+ozIlsi1IflIYEVphDsAhmBy6
 ARewuNdJP22u7UIbLDWU93FSLHkbEZdnsQP49dQh5nxeVaaP+fZ6HFcXfaywICSFGF7T
 HpRELblA2+k4ciHHXpSHpcSa1vxJYqNr6pmiqYHoqTFnQ4QZ31JAqVbeynxAWgVWF3ih
 pVYeOo9+2WpXwnYjOAXfkTEJo5zpFsRwATIcaTvXGO29trWyFoOOEjP7H4yqYktoiAPA
 6P4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797970005; x=1798574805;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IrnFRrpgzI0GfIRotnKdEL1UO1458JZebx7CRy9Mprs=;
 b=gc6sygBwmtpBTScyQt37Ddt7MfyonwqLMvCEWHOF26fITNp6rbEgLnSxepiE5jA4KY
 eKenRbmNAzA0ullu0GsPShAfBvfIfmERAS8mR+EJ0qfuTpqgY45iRHjWKF1B4n7LqH1/
 ccZkhEjDOJy1gPqk65M02AD+l7DUktipTjb9o398wxMxtez5uouLpta8lHuwYgOOC/04
 aSMarCjteptgLHDOdfFwzhHuHqSAiTZcpadj49Nh7zldVR4g733AJZ5TkRYLcUI4CFAt
 LezdGR2HZqxUH6dxX+bp+zf8BaSi/Asndru1AvWUMNs8/Q+kN0yEUiZyy6qW6bemQyZh
 N7yQ==
X-Gm-Message-State: AB4q+uFBzGL4BE2QopRd4USbMZMlYSapApeyxnV1ZHsAYuZ3AQtXsaj/
 9uDSoHZSQ6TuQBT7z47h2DSnv6d/DaFg0fN3m0OzBQUIpoNBbplX1O2bYg5xYZifl08=
X-Gm-Gg: AZFdTZeQiLJxJMGM5xf44rBV7GX/zygOgJunUJIppVKRZolt+l2djzC42FI7ljZNt07
 4J4Q0YMAIJSQ8HCtwPKGPrYKYGkn6xXLeKRD3gW319GIi3YV3OO/4hS+u1gTrqxw8GwpN1YpvYT
 Kb0K8tDJ0+WJha7k38mpafOiuJjNAo03vWS7Eq2tBawXJX2BJ0eqG1jBXMinkGGxa+oapwlz1O6
 GTpeot9ZG/emKdxsQCAXDAFOqnSnalxuIRCG/xHUcEpkjvIZhFOlY2IXafgCQNRHzsVBVWevDvi
 fAWJqictMQsYAGSjHcLnP++zOrhb4aM/c9sVgsSXexYoGDivP1mngGSJNCxoP3ICiec83+HOjJy
 K3OqJFj52ALFmQbnXyHg9wgpdZbeuJ5f/4aCXOKU+mS4/vnVyS29D5e992Kp7JOcetRXb1TZzR7
 KZV43ZnaIE3xwaVzX/ImJyvSpNrs8uA25NpH63Ght095p8sGZqVOZrru3YWoOuVDXmxNxydnrxQ
 vPvG8+uor7Bvd7aR0n9AXpke5eQQM2XAuGqtDkK5ihtYFBzZP7vRhgwyloHoZYFYziG/uH1LFgt
 M+ciGlJQ2Xrx+7ESFxXBUVCoROgJYIGIQlFUQDxgMdcAFxnqv0rQhyKNpo0Y+S2ukzNlvG0l+w=
 =
X-Received: by 2002:a05:6000:d83:b0:4ef:d9c8:f795 with SMTP id
 ffacd0b85a97d-4f00def0ceemr5010914f8f.33.1797970004732; 
 Tue, 22 Dec 2026 12:06:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:06:44 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:51 +0100
Subject: [PATCH 7/8] drm/meson: serialize commit programming with IRQ removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-7-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=11677;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=ojfFtCReaMWwE01I9taQUH1fGTSUqyhk6rt9c9bs1mI=;
 b=4OaviE6Or6XL+E6w0XcVQktKyLBXABQE+bfvC2JYc6Qhr/xlIMByapZ5KTw7TdisP5kXzYqtc
 9nRpjAV2K6OB5x95w7L9esH5PZ6h6IWwiczOXt7YTOQMYkdtUOvKnfq
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

An input fence can delay a commit past unbind. If atomic shutdown
fails, the commit can then program the VPU after the IRQ is gone.

Serialize the commit tail with IRQ removal. Reject new commits with
-ENODEV and complete delayed ones without touching the hardware.

Drain and free the IRQ on shutdown as well as unbind. If scanout is
still active, stop it before completing the pending flip. Use a devm
action to cover the direct probe path without components too.

Share the postblend shutdown code with the CRTC disable path. G12A
still skips the VPP_MISC write, so it can use the same disable hook.
Use the same helper to send the CRTC state event on disable and when
a delayed commit finds the IRQ gone.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 131 ++++++++++++++++++++++++++++---------
 drivers/gpu/drm/meson/meson_crtc.h |   5 ++
 drivers/gpu/drm/meson/meson_drv.c  |  46 +++++++------
 3 files changed, 126 insertions(+), 56 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 6cd0b9eed6c8..6f2d93332273 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -37,12 +37,16 @@
 struct meson_crtc {
 	struct drm_crtc base;
 	struct drm_pending_vblank_event *event;
+	/* Serialize commit programming with IRQ removal. */
+	struct mutex hw_lock;
 	struct meson_drm *priv;
 	void (*enable_osd1)(struct meson_drm *priv);
 	void (*enable_vd1)(struct meson_drm *priv);
 	void (*enable_osd1_afbc)(struct meson_drm *priv);
 	void (*disable_osd1_afbc)(struct meson_drm *priv);
 	unsigned int viu_offset;
+	bool hw_active;
+	bool irq_removed;
 	bool vsync_forced;
 	bool vsync_disabled;
 };
@@ -225,6 +229,54 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
+static void meson_crtc_send_state_event(struct drm_crtc_state *state)
+{
+	struct drm_crtc *crtc = state->crtc;
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	if (state->event) {
+		drm_crtc_send_vblank_event(crtc, state->event);
+		state->event = NULL;
+	}
+	spin_unlock_irq(&crtc->dev->event_lock);
+}
+
+void meson_crtc_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+	struct drm_crtc_state *new;
+	struct drm_crtc *crtc;
+	int i;
+
+	/* Meson has one CRTC. A fence can delay this commit past removal. */
+	for_each_new_crtc_in_state(state, crtc, new, i) {
+		struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+
+		mutex_lock(&meson_crtc->hw_lock);
+		if (meson_crtc->irq_removed) {
+			meson_crtc_send_state_event(new);
+		} else {
+			drm_atomic_helper_commit_modeset_disables(dev, state);
+			drm_atomic_helper_commit_modeset_enables(dev, state);
+			drm_atomic_helper_commit_planes(dev, state,
+							DRM_PLANE_COMMIT_ACTIVE_ONLY |
+							DRM_PLANE_COMMIT_NO_DISABLE_AFTER_MODESET);
+			meson_crtc->hw_active = new->active;
+		}
+		mutex_unlock(&meson_crtc->hw_lock);
+	}
+
+	drm_atomic_helper_fake_vblank(state);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
+bool meson_crtc_is_removed(struct drm_crtc *crtc)
+{
+	return READ_ONCE(to_meson_crtc(crtc)->irq_removed);
+}
+
 static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
@@ -296,29 +348,52 @@ static void meson_crtc_stop_vsync(struct drm_crtc *crtc)
 	}
 }
 
-static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
-					   struct drm_atomic_commit *state)
+static void meson_crtc_disable_postblend(struct meson_drm *priv)
 {
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	DRM_DEBUG_DRIVER("\n");
-
-	meson_crtc_stop_vsync(crtc);
-	meson_crtc_reset_planes(crtc, state);
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	meson_crtc_send_pending_event(crtc);
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
+		return;
 
-	if (crtc->state->event && !crtc->state->active) {
-		spin_lock_irq(&crtc->dev->event_lock);
-		drm_crtc_send_vblank_event(crtc, crtc->state->event);
-		spin_unlock_irq(&crtc->dev->event_lock);
+	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
+			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
+			    priv->io_base + _REG(VPP_MISC));
+}
 
-		crtc->state->event = NULL;
+void meson_crtc_free_irq(void *data)
+{
+	struct meson_drm *priv = data;
+	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	void __iomem *vd = priv->io_base + meson_crtc->viu_offset;
+
+	mutex_lock(&meson_crtc->hw_lock);
+	WRITE_ONCE(meson_crtc->irq_removed, true);
+	if (meson_crtc->hw_active)
+		meson_crtc_stop_vsync(priv->crtc);
+	free_irq(priv->vsync_irq, priv->drm);
+
+	/* Atomic shutdown may have failed before disabling the planes. */
+	if (meson_crtc->hw_active) {
+		meson_venc_init(priv);
+		if (priv->afbcd.ops) {
+			priv->afbcd.ops->reset(priv);
+			priv->afbcd.ops->disable(priv);
+		}
+		priv->viu.osd[0].enabled = false;
+		meson_crtc_flush_osd(priv, 0);
+		if (priv->osd2_plane) {
+			priv->viu.osd[1].enabled = false;
+			meson_crtc_flush_osd(priv, 1);
+		}
+		writel_relaxed(0, priv->io_base + _REG(AFBC_ENABLE));
+		writel_relaxed(0, vd + _REG(VD1_IF0_GEN_REG));
+		writel_relaxed(0, vd + _REG(VD2_IF0_GEN_REG));
+		meson_crtc_disable_postblend(priv);
+		readl(vd + _REG(VD2_IF0_GEN_REG));
 	}
+
+	spin_lock_irq(&priv->drm->event_lock);
+	meson_crtc_send_pending_event(priv->crtc);
+	spin_unlock_irq(&priv->drm->event_lock);
+	mutex_unlock(&meson_crtc->hw_lock);
 }
 
 static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -335,20 +410,12 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
-	/* Disable VPP Postblend */
-	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
-			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
-			    priv->io_base + _REG(VPP_MISC));
+	meson_crtc_disable_postblend(priv);
 	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
-	if (crtc->state->event && !crtc->state->active) {
-		spin_lock_irq(&crtc->dev->event_lock);
-		drm_crtc_send_vblank_event(crtc, crtc->state->event);
-		spin_unlock_irq(&crtc->dev->event_lock);
-
-		crtc->state->event = NULL;
-	}
+	if (!crtc->state->active)
+		meson_crtc_send_state_event(crtc->state);
 }
 
 static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
@@ -394,7 +461,7 @@ static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
-	.atomic_disable	= meson_g12a_crtc_atomic_disable,
+	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static void meson_crtc_enable_osd1(struct meson_drm *priv)
@@ -840,7 +907,7 @@ int meson_crtc_alloc(struct meson_drm *priv)
 	meson_crtc->priv = priv;
 	priv->crtc = &meson_crtc->base;
 
-	return 0;
+	return drmm_mutex_init(priv->drm, &meson_crtc->hw_lock);
 }
 
 int meson_crtc_create(struct meson_drm *priv)
diff --git a/drivers/gpu/drm/meson/meson_crtc.h b/drivers/gpu/drm/meson/meson_crtc.h
index 4ae35690d446..2a8af8bab437 100644
--- a/drivers/gpu/drm/meson/meson_crtc.h
+++ b/drivers/gpu/drm/meson/meson_crtc.h
@@ -13,9 +13,14 @@
 
 #include "meson_drv.h"
 
+struct drm_atomic_commit;
+
 int meson_crtc_alloc(struct meson_drm *priv);
 int meson_crtc_create(struct meson_drm *priv);
 
+void meson_crtc_commit_tail(struct drm_atomic_commit *state);
 void meson_crtc_irq(struct meson_drm *priv);
+bool meson_crtc_is_removed(struct drm_crtc *crtc);
+void meson_crtc_free_irq(void *data);
 
 #endif /* __MESON_CRTC_H */
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index dbf5c75b5168..620c47ed18bb 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -119,6 +119,9 @@ static int meson_atomic_commit(struct drm_device *dev,
 
 	/* A running CRTC has one register cache and one pending event. */
 	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
+		if (meson_crtc_is_removed(crtc))
+			return -ENODEV;
+
 		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
 		    !old->commit || completion_done(&old->commit->flip_done))
 			continue;
@@ -145,23 +148,8 @@ static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.fb_create           = meson_fb_create,
 };
 
-static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
-{
-	struct drm_device *dev = state->dev;
-
-	drm_atomic_helper_commit_modeset_disables(dev, state);
-	drm_atomic_helper_commit_modeset_enables(dev, state);
-	drm_atomic_helper_commit_planes(dev, state,
-					DRM_PLANE_COMMIT_ACTIVE_ONLY |
-					DRM_PLANE_COMMIT_NO_DISABLE_AFTER_MODESET);
-	drm_atomic_helper_fake_vblank(state);
-	drm_atomic_helper_commit_hw_done(state);
-	drm_atomic_helper_wait_for_flip_done(dev, state);
-	drm_atomic_helper_cleanup_planes(dev, state);
-}
-
 static const struct drm_mode_config_helper_funcs meson_mode_config_helpers = {
-	.atomic_commit_tail = meson_atomic_commit_tail,
+	.atomic_commit_tail = meson_crtc_commit_tail,
 };
 
 static irqreturn_t meson_irq(int irq, void *arg)
@@ -455,6 +443,10 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	if (ret)
 		goto exit_afbcd;
 
+	ret = devm_add_action_or_reset(dev, meson_crtc_free_irq, priv);
+	if (ret)
+		goto exit_afbcd;
+
 	ret = drm_mode_config_create_initial_state(drm);
 	if (ret)
 		goto uninstall_irq;
@@ -471,7 +463,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	return 0;
 
 uninstall_irq:
-	free_irq(priv->vsync_irq, drm);
+	devm_release_action(dev, meson_crtc_free_irq, priv);
 exit_afbcd:
 	if (priv->afbcd.ops)
 		priv->afbcd.ops->exit(priv);
@@ -507,6 +499,16 @@ static int meson_drv_bind(struct device *dev)
 /* Serialize shutdown with component unbind until drvdata is cleared. */
 static DEFINE_MUTEX(meson_shutdown_lock);
 
+static void meson_drv_stop(struct meson_drm *priv)
+{
+	if (meson_crtc_is_removed(priv->crtc))
+		return;
+
+	drm_kms_helper_poll_fini(priv->drm);
+	drm_atomic_helper_shutdown(priv->drm);
+	devm_release_action(priv->dev, meson_crtc_free_irq, priv);
+}
+
 static void meson_drv_unbind(struct device *dev)
 {
 	struct meson_drm *priv = dev_get_drvdata(dev);
@@ -514,9 +516,7 @@ static void meson_drv_unbind(struct device *dev)
 
 	mutex_lock(&meson_shutdown_lock);
 	drm_dev_unregister(drm);
-	drm_kms_helper_poll_fini(drm);
-	drm_atomic_helper_shutdown(drm);
-	free_irq(priv->vsync_irq, drm);
+	meson_drv_stop(priv);
 	dev_set_drvdata(dev, NULL);
 	mutex_unlock(&meson_shutdown_lock);
 
@@ -579,10 +579,8 @@ static void meson_drv_shutdown(struct platform_device *pdev)
 
 	mutex_lock(&meson_shutdown_lock);
 	priv = platform_get_drvdata(pdev);
-	if (priv) {
-		drm_kms_helper_poll_fini(priv->drm);
-		drm_atomic_helper_shutdown(priv->drm);
-	}
+	if (priv)
+		meson_drv_stop(priv);
 	mutex_unlock(&meson_shutdown_lock);
 }
 

-- 
2.34.1

