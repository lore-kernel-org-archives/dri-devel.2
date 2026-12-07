Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00257606A687
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eb69O1c1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70B8710F469;
	Mon,  7 Dec 2026 16:12:05 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AFEF10F469
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:55 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso22322115e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659913; x=1797264713;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
 b=eb69O1c1egCfXRZWILp0ucTUG1uZ78h8/EDdffKG78+GbzXoV2yF0p8DCKS9LfF34G
 9XyYrYLkAKv4FuYDEf8rb6OCCsxIi8oQSuSh58rnC8dacy35LLok1n25bd9qVNEQwr0k
 icLHSFbDebB+itFU5AoB1qvWF7+I4gxNN/EUd+4xlYJPuq81Nhg4YoWbMN1XKqIxw5QO
 GHuw65BkfLBSqW+8uISIgyX0U9s4oMt4z0kfPGQJZvFCKhxO6O6Gy5HqnZPZ+tLhB26E
 rtv/yN0JLFxIKAczjXjQzID53XSRiShfJ91ckQeCaZUOOrThBGDJ5o4Z33pi18GfIiyE
 a8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659913; x=1797264713;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h++gukVaqFh5cb2ZNJl/dz2QFzSrxpnggR1PDyTGGB0=;
 b=1O+mV+D8TocJVgVxl8yr3apcop0BqXcnqLUNPHXVGh5kewewBPwwwZas1GKMpq6SGP
 5szdY9LEV8K+xknKHSe3slcrth3TA++SLdGrfSZpG7yt37t30qnkkyIzcx6gDGOjG72R
 tEAgJPqGg4Tg+B5xFPzpLXBekYQlbL2bCO/4Xft/fuud1daXq/gjcy/wvf41snLAOJZA
 7gz/8NMB9HEomDFwtFPWdNZondwkvgjf4LLN/jVD5NyUb6lcVHGL3hPyCd6soTWXgLd2
 jburLx14flWD5d/ILRnErjSoflKjqXi0e1HNVF30nTeZMRc4Utb2GliRbdiooL3o9CLA
 waBA==
X-Gm-Message-State: APuU4Z+bM/acSQGCcoGDWOkeNbebRuWbAxAendB1F4hahmhV3MUk1+VJ
 PutmJ1yp8+nUwCkS+HGsCXBzRO7CloZ2tVNOG2CRL74nwlAQtK/GfGaQYwvCT0jTM2M=
X-Gm-Gg: AZFdTZc8mgQVJCu20gtXn/GjkT1X3hOkXXRMzyl+1FjsEMEG/vBrSDr1b9+RsdkXNhy
 KXceqeMLjN59lGuOP5Pl2tKC3dkeyaSaDhx65TfA8W2Y+WkHTTNdKwYHC0pIaHRX34/1yXLmsph
 scecKMT9+X8VZTWragwo1icqHZ4uPgBuh4PtwfLci80SvDXaij3JiBPIv/KUfYhNzN5n8MIVoqu
 HsmiNwzMxvevTnraQsFdCU118rVQW7266/XQ6soRHLoJ8A25dhRBeHlOZlqhFok2YayCZ+Shs+l
 CNbWiAcu1XQIMOO6iAEwI1s5pXhcjsPboQd8cBM07eo9J2CgFnD6NEQC4aKjn3P0WA9LC8XgIJo
 4eHAPyHol3hWtLDGwXBALAHEr9h9WNTDwMEmWFNU4mPzLMKJ7YpG1B0dz7MpOhSs1LjUQi5QhDx
 dEQZvOAisGFnvMLpWx9pyFfiZFXGugRJ6Bar1UG2VtsJupf/RYspn/WIMhMX6HJ6mXzTmPSevJ7
 YwftWIFbKltWt6XFirxFH5ydnkXdwL2UahOpCjCu263F2E5s4CE9gRtWE5t1nmEHicme8KQmGsb
 e1Ldw1E9dAJnZRyXgjvMjn/RB6gQ5q3Jh7T9dYId6tzocM/oHhw=
X-Received: by 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id
 5b1f17b1804b1-4bbfb6ebb72mr97622675e9.24.1796659913415; 
 Mon, 07 Dec 2026 08:11:53 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:52 +0100
Subject: [PATCH v5 08/11] drm/meson: publish pending plane updates with the
 flip event
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=11492;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=WRgUe76p2e213P+1rYAD8l1LsHDKcHLRGnKNHhmlB4g=;
 b=jcOU4/XYAMcopNWK5579UW0JE8JB4nMqqt4ZBJOTMtFus2v1ZvJh1vmqIMtpA1DkpxlZ8Cdxf
 jfNHHgz8DtQCd4WNauKg96U2xWgSNpwi1JVLrx8Vo8MruWNC4Olmv05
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

A vblank between atomic_begin and atomic_flush can send the flip event
while the hardware is still scanning out the old framebuffer.

Queue the event with the plane updates in atomic_flush and send it
after the IRQ programs OSD and VD1. Wait for flip completion before
reusing the register cache or releasing the old framebuffer. On CVBS
disable, stop ENCI before completing the pending flip.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c         | 70 +++++++++++++++++-------------
 drivers/gpu/drm/meson/meson_drv.c          | 47 +++++++++++++++++++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c |  3 ++
 drivers/gpu/drm/meson/meson_overlay.c      |  5 ++-
 drivers/gpu/drm/meson/meson_plane.c        |  1 +
 5 files changed, 93 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..b92fed015c39 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -52,7 +52,7 @@ static int meson_crtc_enable_vblank(struct drm_crtc *crtc)
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
 
-	meson_crtc->vsync_disabled = false;
+	WRITE_ONCE(meson_crtc->vsync_disabled, false);
 	meson_venc_enable_vsync(priv);
 
 	return 0;
@@ -64,7 +64,7 @@ static void meson_crtc_disable_vblank(struct drm_crtc *crtc)
 	struct meson_drm *priv = meson_crtc->priv;
 
 	if (!meson_crtc->vsync_forced) {
-		meson_crtc->vsync_disabled = true;
+		WRITE_ONCE(meson_crtc->vsync_disabled, true);
 		meson_venc_disable_vsync(priv);
 	}
 }
@@ -163,6 +163,18 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
 }
 
+static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
+{
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+
+	if (!meson_crtc->event)
+		return;
+
+	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
+	drm_crtc_vblank_put(crtc);
+	meson_crtc->event = NULL;
+}
+
 static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 					   struct drm_atomic_commit *state)
 {
@@ -177,10 +189,11 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
+	meson_crtc_send_pending_event(crtc);
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -213,6 +226,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	meson_crtc_send_pending_event(crtc);
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
@@ -224,44 +238,33 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 }
 
-static void meson_crtc_atomic_begin(struct drm_crtc *crtc,
+static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
 	unsigned long flags;
 
-	if (crtc->state->event) {
+	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
-		spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	priv->viu.vd1_commit = priv->viu.vd1_enabled;
+	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
-		spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 		crtc->state->event = NULL;
 	}
-}
-
-static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
-				    struct drm_atomic_commit *state)
-{
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].commit = true;
-	priv->viu.vd1_commit = true;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_crtc_atomic_enable,
 	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
 	.atomic_disable	= meson_g12a_crtc_atomic_disable,
@@ -340,7 +343,9 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	struct drm_pending_vblank_event *event = NULL;
 	unsigned long flags;
+	bool vsync_disabled;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 
@@ -400,11 +405,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
-
-		priv->viu.osd[0].commit = false;
 	}
-
-	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = false;
 
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
@@ -672,19 +674,27 @@ void meson_crtc_irq(struct meson_drm *priv)
 		if (meson_crtc->enable_vd1)
 			meson_crtc->enable_vd1(priv);
 
-		priv->viu.vd1_commit = false;
 	}
+	priv->viu.vd1_commit = false;
 
-	if (meson_crtc->vsync_disabled)
+	vsync_disabled = READ_ONCE(meson_crtc->vsync_disabled);
+	/* Complete only the event associated with the updates just applied. */
+	if (!vsync_disabled) {
+		event = meson_crtc->event;
+		meson_crtc->event = NULL;
+	}
+
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
+	if (vsync_disabled)
 		return;
 
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	if (meson_crtc->event) {
-		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
+	if (event) {
+		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
-		meson_crtc->event = NULL;
 	}
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 9a766993c201..0f1552cd1875 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -17,6 +17,7 @@
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/clients/drm_client_setup.h>
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -109,14 +110,56 @@ meson_fb_create(struct drm_device *dev, struct drm_file *file,
 	return ERR_PTR(ret);
 }
 
+static int meson_atomic_commit(struct drm_device *dev,
+			       struct drm_atomic_commit *state, bool nonblock)
+{
+	struct drm_crtc_state *old, *new;
+	struct drm_crtc *crtc;
+	int i, ret;
+
+	/* A running CRTC has one register cache and one pending event. */
+	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
+		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
+		    !old->commit || completion_done(&old->commit->flip_done))
+			continue;
+
+		if (nonblock)
+			return -EBUSY;
+
+		/* Input fences can delay programming the previous flip. */
+		ret = wait_for_completion_interruptible(&old->commit->hw_done);
+		if (ret)
+			return ret;
+
+		ret = drm_crtc_commit_wait(old->commit);
+		if (ret)
+			return ret;
+	}
+
+	return drm_atomic_helper_commit(dev, state, nonblock);
+}
+
 static const struct drm_mode_config_funcs meson_mode_config_funcs = {
 	.atomic_check        = drm_atomic_helper_check,
-	.atomic_commit       = drm_atomic_helper_commit,
+	.atomic_commit       = meson_atomic_commit,
 	.fb_create           = meson_fb_create,
 };
 
+static void meson_atomic_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+
+	drm_atomic_helper_commit_modeset_disables(dev, state);
+	drm_atomic_helper_commit_modeset_enables(dev, state);
+	drm_atomic_helper_commit_planes(dev, state, DRM_PLANE_COMMIT_ACTIVE_ONLY);
+	drm_atomic_helper_fake_vblank(state);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
 static const struct drm_mode_config_helper_funcs meson_mode_config_helpers = {
-	.atomic_commit_tail = drm_atomic_helper_commit_tail_rpm,
+	.atomic_commit_tail = meson_atomic_commit_tail,
 };
 
 static irqreturn_t meson_irq(int irq, void *arg)
diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
index cdb84d2283f8..f5de3d5c2dfb 100644
--- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
+++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
@@ -204,6 +204,9 @@ static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
 		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
 		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
 	}
+
+	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
+	priv->venc.current_mode = MESON_VENC_MODE_NONE;
 }
 
 static const struct drm_bridge_funcs meson_encoder_cvbs_bridge_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_overlay.c b/drivers/gpu/drm/meson/meson_overlay.c
index bb48cdf846bc..8a13b4ee3332 100644
--- a/drivers/gpu/drm/meson/meson_overlay.c
+++ b/drivers/gpu/drm/meson/meson_overlay.c
@@ -728,10 +728,13 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_overlay *meson_overlay = to_meson_overlay(plane);
 	struct meson_drm *priv = meson_overlay->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.vd1_enabled = false;
+	priv->viu.vd1_commit = false;
 
 	/* Disable VD1 */
 	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
@@ -742,7 +745,7 @@ static void meson_overlay_atomic_disable(struct drm_plane *plane,
 	} else
 		writel_bits_relaxed(VPP_VD1_POSTBLEND | VPP_VD1_PREBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_plane_helper_funcs meson_overlay_helper_funcs = {
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index ffefe5ee1ecf..a45255e6567d 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -432,6 +432,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
+	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {

-- 
2.34.1

