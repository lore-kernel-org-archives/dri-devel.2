Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50DA606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=negJiLPf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B87A112734;
	Wed, 16 Dec 2026 10:41:14 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18D4D112736
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:41:01 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1273207f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797417659; x=1798022459; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rD6qxQMBcL4L2mkoPpp4q1YXO8PRh2P0Gv+oTQkos0E=;
 b=negJiLPfbcLSrSR7wgRQU+E6sOPffJ4efXc79ov8ji4b61mlVyDS0hR+LQWpZnIT1k
 M/5TJp96Huq7DGIbfN+4wMDkORkTRblxPjqF7EFEscVv+n59PwwFJqQbWr2Ed3lJxkmF
 hVTZXTzh0Eva68im70ZkksZ3IJ1Q36DAN/QyoIYy2Vq51t/+pHZqH/GCqbf2ZyS85SUu
 dE2dYfnCQsbk+VXcu5k0D2giOW4QSNkCZ63rsc983VlRBP9paofV3+J4sc1zqtnzgZMm
 K2y2M1vrgMQvss3ZJcJpahy9N2KMlNjjPD5DszU2dgLJL79JuGZATwP6FGC0SNgZQdXu
 k0Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417659; x=1798022459;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rD6qxQMBcL4L2mkoPpp4q1YXO8PRh2P0Gv+oTQkos0E=;
 b=rFzxYci75aDdeNfqql6RqU9mYfyapNrjJw8G4LcnyVOFLrjnZP8J+tI0IBwaEewF33
 Kgs+u7jmI9LnsHmXIKZWjKfXkH6fxjCkJo3oR384wAKTOG1r1LOMLRBRVz1cYE9JdEph
 PZJXYGreg5XMErFK42p51El/MxgWXxSzdqCSsfba0ci2jLSrU+h/6d2dHZJQZOJi2wbu
 HZm1ORS66t3eG6watbJNw4V0daQqW6eN6TwxuOIlYk98HR9NqWRKKmRx5YdN9XgGRl6p
 ZstuAqIioh+KkImnr8e2DK6o1Jlkwfg8QycfPkApRACx30xiOskjVyKKTNL7Sv38BZBq
 INzg==
X-Forwarded-Encrypted: i=1;
 AL+hErGMOhQhRg4VpSdEk1JQLyXBmbU96jVxggKXPx7r1YTQ+WqKT0k4yPmSZL1oIJEAuwbbFgv7DLBOwqg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFSOO/c0ykDQA2YhO0CS19fofG2JQT4YOFNyE0lwMM9oxutlYwn
 gDXNE7XTRwv2hIM3sJoFyiA/a0767RVvXbRiKnnX4WWEwVp4xU5uk6g7
X-Gm-Gg: AZFdTZexI3NbFSCUsCzclYY18a9/dmMRjPMsJmgmqa/UX52sQynWDEyBU+4ZHMNnP5h
 8j6uHOBsHGbc8iXzW7Qk4kPqIpN+gyXDm+q2eFN5ja9zzl9zvlL6l2TDeopYxbZ+Be7mPZ52r++
 zNwSWfBMrv9RKjYN33Dt0WHjyS050ebTVNhc24UJ69SwKTW8TWxVGmLGmOsskvIcYqxdCvtEjaK
 cJoH6OZeZpDtYNzrCm4WiYqyQjT3/UhHhwRlqOxLJJFn0rPneR1wj1iIb8EL6HzVJpc4/waD1Sf
 KBweW1O5qGNia6wK1bT280QqhtrIZ8054QWL/Rey4Uhx0bWuCZtVmGMrO5VlHymBxOc0l8omu2L
 rYAvVrZSBUcc4lD6qSb9vRjbgx0Bz08uMmWQttC4g/bEkuWrMQRqn7/H3YVKguOjJI73/x3JXXc
 2C83AfNL5di+CBfH/brAFYoH0Jn6SsAINrotjei/FTYJsrIlkOaE3x9QcfPefrYrSUHlf1N+uDL
 ChFZB7Cgpq3Q5/wMo6YjW/7ZMNZ/haQ/MaCntJE8+raJC6AoRu3KDrxnEGrVVJ0tVoh1XqDTgRm
 wdfbRSyJgChKuBXezZxW9dK7ecRnU3d8ofZF9NfFFfMjSERq0zuC1tLCVEeUbTcBf2h1LAE1Hd4
 w0pbl
X-Received: by 2002:a05:6000:4550:b0:48e:f47:273c with SMTP id
 ffacd0b85a97d-4ea597dd98bmr2887915f8f.8.1797417658121; 
 Wed, 16 Dec 2026 02:40:58 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e640sm4784380f8f.16.2026.12.16.02.40.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:40:57 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 2/3] drm/tilcdc: Implement state readout support
Date: Wed, 16 Dec 2026 11:40:52 +0100
Message-Id: <20261216104053.3457080-3-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216104053.3457080-1-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reconstruct the display mode from the LCDC raster registers and read out
the primary plane, to build the initial KMS state from what the bootloader
left scanning out instead of resetting the controller. A splash drawn
before Linux takes over stays on screen, and the first commit replaces it,
with no modeset if it keeps the mode.

Some of the state needs interpreting:
- The pixel clock is the functional clock rate divided by the LCDC
  divider. Since the clock tree rarely gives the exact rate a mode asks
  for, it is matched against the standard refresh rates with
  drm_atomic_helper_sro_find_refresh_rate(), and the mode gets the
  pixel clock of the matching one. If none matches, nothing is adopted.
- The registers only encode the pixel size, not the channel order. The
  order that displays correctly depends on the panel wiring, described by
  blue-and-red-wiring, which already selects the formats the driver
  exposes: the adopted framebuffer gets the one with that pixel size.
- tilcdc_crtc_mode_fixup() flips the HSYNC polarity of the adjusted mode,
  and the readout undoes it. A mode with DRM_MODE_FLAG_PHSYNC and one with
  no HSYNC flag program the same registers, so the latter is reported.

The adopted framebuffer is backed by a GEM object created with
drm_atomic_helper_sro_create_gem_dma_object() from the DMA address the
bootloader programmed, so that it can be scanned out again after the CRTC
is disabled and re-enabled.

If the raster isn't running there's nothing to adopt: the CRTC, the plane
and the encoder are read out as disabled.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/tilcdc/tilcdc_crtc.c    | 182 ++++++++++++++++++++++++
 drivers/gpu/drm/tilcdc/tilcdc_drv.c     |  12 ++
 drivers/gpu/drm/tilcdc/tilcdc_encoder.c |  33 ++++-
 drivers/gpu/drm/tilcdc/tilcdc_plane.c   | 133 +++++++++++++++++
 4 files changed, 357 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
index 1ca4a9c04bdd..255ac1c6f2ee 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
@@ -4,6 +4,7 @@
  * Author: Rob Clark <robdclark@gmail.com>
  */
 
+#include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
 #include <linux/of_graph.h>
@@ -11,6 +12,8 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout_helper.h>
+#include <drm/drm_atomic_uapi.h>
 #include <drm/drm_crtc.h>
 #include <drm/drm_fb_dma_helper.h>
 #include <drm/drm_fourcc.h>
@@ -708,10 +711,189 @@ static void tilcdc_crtc_hw_reset(struct drm_crtc *crtc)
 	pm_runtime_put_sync(dev->dev);
 }
 
+/*
+ * Reconstruct the adjusted mode from the LCDC raster registers. This is the
+ * inverse of the register programming done in tilcdc_crtc_set_mode(): the
+ * horizontal front/back porch and sync width are stored as (value - 1), the
+ * pixels-per-line and lines-per-panel as (value - 1) as well, while the
+ * vertical front/back porch are stored verbatim. On the V2 controller a few
+ * high order bits live in RASTER_TIMING_2.
+ *
+ * tilcdc_crtc_mode_fixup() always sets a HSYNC polarity and the skew, so they
+ * can be told from the registers. A positive VSYNC can't be told from a mode
+ * that doesn't specify it: the latter is assumed.
+ */
+static int tilcdc_crtc_readout_mode(struct drm_crtc *crtc,
+				    struct drm_display_mode *mode)
+{
+	struct drm_device *dev = crtc->dev;
+	struct tilcdc_drm_private *priv = ddev_to_tilcdc_priv(dev);
+	u32 t0, t1, t2, ctrl;
+	u32 ppl, hsw, hfp, hbp;
+	u32 lpp, vsw, vfp, vbp;
+	unsigned long clk_rate;
+	unsigned int clkdiv;
+
+	t0 = tilcdc_read(dev, LCDC_RASTER_TIMING_0_REG);
+	t1 = tilcdc_read(dev, LCDC_RASTER_TIMING_1_REG);
+	t2 = tilcdc_read(dev, LCDC_RASTER_TIMING_2_REG);
+	ctrl = tilcdc_read(dev, LCDC_CTRL_REG);
+
+	/* Horizontal fields, low bits in TIMING_0, V2 high bits in TIMING_2. */
+	ppl = (t0 >> 4) & 0x3f;
+	hsw = (t0 >> 10) & 0x3f;
+	hfp = (t0 >> 16) & 0xff;
+	hbp = (t0 >> 24) & 0xff;
+	if (priv->rev == 2) {
+		ppl |= ((t0 >> 3) & 0x1) << 6;
+		hsw |= ((t2 >> 27) & 0xf) << 6;
+		hfp |= (t2 & 0x3) << 8;
+		hbp |= ((t2 >> 4) & 0x3) << 8;
+	}
+	mode->hdisplay = (ppl + 1) << 4;
+	hsw += 1;
+	hfp += 1;
+	hbp += 1;
+
+	/* Vertical fields, LPP high bit in TIMING_2 on V2. */
+	lpp = t1 & 0x3ff;
+	if (priv->rev == 2 && (t2 & LCDC_LPP_B10))
+		lpp |= 0x400;
+	vsw = ((t1 >> 10) & 0x3f) + 1;
+	vfp = (t1 >> 16) & 0xff;
+	vbp = (t1 >> 24) & 0xff;
+	mode->vdisplay = lpp + 1;
+
+	mode->hsync_start = mode->hdisplay + hfp;
+	mode->hsync_end	  = mode->hsync_start + hsw;
+	mode->htotal	  = mode->hsync_end + hbp;
+
+	mode->vsync_start = mode->vdisplay + vfp;
+	mode->vsync_end	  = mode->vsync_start + vsw;
+	mode->vtotal	  = mode->vsync_end + vbp;
+
+	/*
+	 * The pixel clock is the functional clock divided by the CTRL divisor.
+	 * Match the functional clock against the standard refresh rates for a
+	 * line clkdiv times longer, which is the same as matching the pixel
+	 * clock, and report the pixel clock of the matching standard mode.
+	 */
+	clkdiv = (ctrl & LCDC_CLK_DIVISOR_MASK) >> 8;
+	if (!clkdiv)
+		return -EINVAL;
+	if (!drm_atomic_helper_sro_find_refresh_rate(dev, priv->clk,
+						     mode->htotal * clkdiv,
+						     mode->vtotal, &clk_rate))
+		return -EINVAL;
+	mode->clock = clk_rate / clkdiv / 1000;
+
+	mode->flags |= t2 & LCDC_INVERT_HSYNC ? DRM_MODE_FLAG_NHSYNC :
+						DRM_MODE_FLAG_PHSYNC;
+	if (t2 & LCDC_INVERT_VSYNC)
+		mode->flags |= DRM_MODE_FLAG_NVSYNC;
+
+	mode->hskew = hsw;
+	mode->flags |= DRM_MODE_FLAG_HSKEW;
+
+	mode->type |= DRM_MODE_TYPE_DRIVER;
+	drm_mode_set_name(mode);
+	drm_mode_set_crtcinfo(mode, 0);
+
+	return 0;
+}
+
+static int tilcdc_crtc_readout_state(struct drm_crtc *crtc,
+				     struct drm_atomic_sro_state *state,
+				     struct drm_crtc_state *crtc_state)
+{
+	struct drm_device *dev = crtc->dev;
+	struct drm_display_mode adjusted = {}, mode;
+	int ret;
+
+	pm_runtime_get_sync(dev->dev);
+
+	/* Nothing to adopt unless the bootloader left the raster running. */
+	if (!(tilcdc_read(dev, LCDC_RASTER_CTRL_REG) & LCDC_RASTER_ENABLE))
+		goto out;
+
+	ret = tilcdc_crtc_readout_mode(crtc, &adjusted);
+	if (ret)
+		goto err;
+
+	/* Undo tilcdc_crtc_mode_fixup(). */
+	drm_mode_init(&mode, &adjusted);
+	mode.hskew = 0;
+	mode.flags &= ~(DRM_MODE_FLAG_HSKEW | DRM_MODE_FLAG_NHSYNC |
+			DRM_MODE_FLAG_PHSYNC);
+	if (adjusted.flags & DRM_MODE_FLAG_PHSYNC)
+		mode.flags |= DRM_MODE_FLAG_NHSYNC;
+	drm_mode_set_crtcinfo(&mode, 0);
+
+	ret = drm_atomic_set_mode_for_crtc(crtc_state, &mode);
+	if (WARN_ON(ret))
+		goto err;
+
+	drm_mode_copy(&crtc_state->adjusted_mode, &adjusted);
+
+	crtc_state->active = true;
+	crtc_state->enable = true;
+
+	/* The active plane is filled in by tilcdc_plane_readout_state(). */
+
+out:
+	pm_runtime_put_sync(dev->dev);
+	return 0;
+
+err:
+	pm_runtime_put_sync(dev->dev);
+	return ret;
+}
+
+static void tilcdc_crtc_install_state(struct drm_crtc *crtc,
+				      struct drm_crtc_state *crtc_state)
+{
+	struct tilcdc_crtc *tilcdc_crtc = to_tilcdc_crtc(crtc);
+	struct drm_display_mode *mode = &crtc_state->adjusted_mode;
+	struct drm_device *dev = crtc->dev;
+	struct tilcdc_drm_private *priv = ddev_to_tilcdc_priv(dev);
+	unsigned long flags;
+
+	if (!crtc_state->active)
+		return;
+
+	/*
+	 * The display is already scanning out the bootloader's image. Do what
+	 * tilcdc_crtc_enable() and tilcdc_crtc_set_mode() would have done,
+	 * without touching the raster: take the runtime PM reference that
+	 * tilcdc_crtc_disable() drops, enable the interrupts and fill in the
+	 * software state derived from the mode.
+	 */
+	pm_runtime_get_sync(dev->dev);
+
+	guard(mutex)(&tilcdc_crtc->enable_lock);
+
+	tilcdc_crtc->hvtotal_us = tilcdc_mode_hvtotal(mode);
+	tilcdc_crtc->lcd_fck_rate = clk_get_rate(priv->clk);
+
+	spin_lock_irqsave(&tilcdc_crtc->irq_lock, flags);
+	tilcdc_crtc->last_vblank = ktime_get();
+	spin_unlock_irqrestore(&tilcdc_crtc->irq_lock, flags);
+
+	tilcdc_crtc_enable_irqs(dev);
+
+	drm_calc_timestamping_constants(crtc, mode);
+	drm_crtc_vblank_on(crtc);
+
+	tilcdc_crtc->enabled = true;
+}
+
 static const struct drm_crtc_funcs tilcdc_crtc_funcs = {
 	.set_config     = drm_atomic_helper_set_config,
 	.page_flip      = drm_atomic_helper_page_flip,
 	.atomic_create_state = drm_atomic_helper_crtc_create_state,
+	.atomic_sro_readout_state = tilcdc_crtc_readout_state,
+	.atomic_sro_install_state = tilcdc_crtc_install_state,
+	.atomic_sro_compare_state = drm_atomic_helper_crtc_compare_state,
 	.atomic_duplicate_state = drm_atomic_helper_crtc_duplicate_state,
 	.atomic_destroy_state = drm_atomic_helper_crtc_destroy_state,
 	.enable_vblank	= tilcdc_crtc_enable_vblank,
diff --git a/drivers/gpu/drm/tilcdc/tilcdc_drv.c b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
index da718d9cb1d6..09623c33906c 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_drv.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
@@ -12,6 +12,8 @@
 
 #include <drm/clients/drm_client_setup.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout.h>
+#include <drm/drm_atomic_state_readout_helper.h>
 #include <drm/drm_debugfs.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_fbdev_dma.h>
@@ -75,6 +77,13 @@ static const struct drm_mode_config_funcs mode_config_funcs = {
 	.fb_create = drm_gem_fb_create,
 	.atomic_check = tilcdc_atomic_check,
 	.atomic_commit = drm_atomic_helper_commit,
+	.atomic_sro_readout_state = drm_atomic_helper_sro_readout_state,
+	.hw_reset = drm_mode_config_helper_hw_reset,
+};
+
+static const struct drm_mode_config_helper_funcs mode_config_helper_funcs = {
+	.atomic_sro_build_state = drm_atomic_helper_sro_build_state,
+	.atomic_sro_install_state = drm_atomic_helper_sro_install_state,
 };
 
 static void modeset_init(struct drm_device *dev)
@@ -86,6 +95,7 @@ static void modeset_init(struct drm_device *dev)
 	dev->mode_config.max_width = priv->max_width;
 	dev->mode_config.max_height = 2048;
 	dev->mode_config.funcs = &mode_config_funcs;
+	dev->mode_config.helper_private = &mode_config_helper_funcs;
 }
 
 #ifdef CONFIG_CPU_FREQ
@@ -438,6 +448,8 @@ static int tilcdc_pdev_probe(struct platform_device *pdev)
 
 stop_poll:
 	drm_kms_helper_poll_fini(ddev);
+	/* A CRTC adopted from the bootloader holds a runtime PM reference */
+	tilcdc_crtc_shutdown(priv->crtc);
 	tilcdc_irq_uninstall(ddev);
 unregister_cpufreq_notif:
 #ifdef CONFIG_CPU_FREQ
diff --git a/drivers/gpu/drm/tilcdc/tilcdc_encoder.c b/drivers/gpu/drm/tilcdc/tilcdc_encoder.c
index ac4b5beb2dd5..f68900c6f4c0 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_encoder.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_encoder.c
@@ -5,15 +5,41 @@
  */
 
 #include <linux/of_graph.h>
+#include <linux/pm_runtime.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
+#include <drm/drm_crtc.h>
+#include <drm/drm_encoder.h>
 #include <drm/drm_of.h>
-#include <drm/drm_simple_kms_helper.h>
 
 #include "tilcdc_drv.h"
 #include "tilcdc_encoder.h"
+#include "tilcdc_regs.h"
+
+/*
+ * State readout needs to know which CRTC drives this encoder so the connector
+ * can be tied back to it. tilcdc has a single CRTC and a single encoder, so
+ * it's that CRTC, as long as the raster is running.
+ */
+static struct drm_crtc *
+tilcdc_encoder_get_current_crtc(struct drm_encoder *encoder)
+{
+	struct drm_device *dev = encoder->dev;
+	struct tilcdc_drm_private *priv = ddev_to_tilcdc_priv(dev);
+	u32 ctrl;
+
+	pm_runtime_get_sync(dev->dev);
+	ctrl = tilcdc_read(dev, LCDC_RASTER_CTRL_REG);
+	pm_runtime_put_sync(dev->dev);
+
+	return ctrl & LCDC_RASTER_ENABLE ? priv->crtc : NULL;
+}
+
+static const struct drm_encoder_funcs tilcdc_encoder_funcs = {
+	.atomic_sro_get_current_crtc = tilcdc_encoder_get_current_crtc,
+};
 
 static
 int tilcdc_attach_bridge(struct drm_device *ddev, struct drm_bridge *bridge)
@@ -51,8 +77,9 @@ int tilcdc_encoder_create(struct drm_device *ddev)
 	else if (IS_ERR(bridge))
 		return PTR_ERR(bridge);
 
-	encoder = drmm_simple_encoder_alloc(ddev, struct tilcdc_encoder,
-					    base, DRM_MODE_ENCODER_NONE);
+	encoder = drmm_encoder_alloc(ddev, struct tilcdc_encoder, base,
+				     &tilcdc_encoder_funcs,
+				     DRM_MODE_ENCODER_NONE, NULL);
 	if (IS_ERR(encoder)) {
 		drm_err(ddev, "drm_encoder_init() failed %pe\n", encoder);
 		return PTR_ERR(encoder);
diff --git a/drivers/gpu/drm/tilcdc/tilcdc_plane.c b/drivers/gpu/drm/tilcdc/tilcdc_plane.c
index eb0a5562421f..59ae4e074c74 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_plane.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_plane.c
@@ -4,17 +4,150 @@
  * Author: Jyri Sarha <jsarha@ti.com>
  */
 
+#include <linux/pm_runtime.h>
+
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
+#include <drm/drm_atomic_state_readout.h>
+#include <drm/drm_atomic_state_readout_helper.h>
+#include <drm/drm_crtc.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_framebuffer.h>
+#include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_gem_framebuffer_helper.h>
 
 #include "tilcdc_drv.h"
+#include "tilcdc_regs.h"
+
+static const struct drm_framebuffer_funcs tilcdc_plane_readout_fb_funcs = {
+	.destroy = drm_gem_fb_destroy,
+};
+
+/*
+ * The RASTER_CTRL format bits only encode the pixel size, not the channel
+ * order. The order that displays correctly depends on how the panel is wired
+ * (blue-and-red-wiring), which already selects the formats the driver
+ * exposes, so report the one with the size read back.
+ */
+static const struct drm_format_info *
+tilcdc_plane_readout_format(struct drm_device *dev)
+{
+	struct tilcdc_drm_private *priv = ddev_to_tilcdc_priv(dev);
+	u32 ctrl = tilcdc_read(dev, LCDC_RASTER_CTRL_REG);
+	const struct drm_format_info *info;
+	unsigned int cpp, i;
+
+	if (!(ctrl & LCDC_V2_TFT_24BPP_MODE))
+		cpp = 2;
+	else if (ctrl & LCDC_V2_TFT_24BPP_UNPACK)
+		cpp = 4;
+	else
+		cpp = 3;
+
+	for (i = 0; i < priv->num_pixelformats; i++) {
+		info = drm_format_info(priv->pixelformats[i]);
+		if (info->cpp[0] == cpp)
+			return info;
+	}
+
+	return NULL;
+}
+
+static int tilcdc_plane_atomic_readout_state(struct drm_plane *plane,
+					     struct drm_atomic_sro_state *state,
+					     struct drm_plane_state *plane_state)
+{
+	struct drm_device *dev = plane->dev;
+	const struct drm_format_info *info;
+	struct drm_crtc_state *crtc_state;
+	struct drm_gem_dma_object *dma_obj;
+	struct drm_framebuffer *fb;
+	dma_addr_t dma_addr;
+	struct drm_crtc *crtc;
+	unsigned int w, h;
+	int ret;
+
+	pm_runtime_get_sync(dev->dev);
+
+	if (!(tilcdc_read(dev, LCDC_RASTER_CTRL_REG) & LCDC_RASTER_ENABLE))
+		goto out;
+
+	if (dev->num_crtcs != 1) {
+		ret = -EINVAL;
+		goto err;
+	}
+	crtc = list_first_entry(&dev->mode_config.crtc_list, struct drm_crtc,
+				head);
+
+	crtc_state = drm_atomic_sro_get_crtc_state(state, crtc);
+	if (!crtc_state) {
+		ret = -ENODEV;
+		goto err;
+	}
+
+	/* The tilcdc primary plane always covers the whole active area. */
+	w = crtc_state->adjusted_mode.hdisplay;
+	h = crtc_state->adjusted_mode.vdisplay;
+
+	info = tilcdc_plane_readout_format(dev);
+	if (!info) {
+		ret = -EINVAL;
+		goto err;
+	}
+
+	fb = kzalloc_obj(*fb);
+	if (!fb) {
+		ret = -ENOMEM;
+		goto err;
+	}
+	fb->dev = dev;
+	fb->format = info;
+	fb->width = w;
+	fb->height = h;
+	fb->pitches[0] = w * (drm_format_info_bpp(info, 0) / 8);
+	fb->offsets[0] = 0;
+
+	dma_addr = tilcdc_read(dev, LCDC_DMA_FB_BASE_ADDR_0_REG);
+	dma_obj = drm_atomic_helper_sro_create_gem_dma_object(dev, dma_addr,
+							      (size_t)fb->pitches[0] * h);
+	if (IS_ERR(dma_obj)) {
+		kfree(fb);
+		ret = PTR_ERR(dma_obj);
+		goto err;
+	}
+	fb->obj[0] = &dma_obj->base;
+
+	ret = drm_framebuffer_init(dev, fb, &tilcdc_plane_readout_fb_funcs);
+	if (ret) {
+		drm_gem_object_put(fb->obj[0]);
+		kfree(fb);
+		goto err;
+	}
+
+	plane_state->fb = fb;
+	plane_state->crtc = crtc;
+	plane_state->src_w = w << 16;
+	plane_state->src_h = h << 16;
+	plane_state->crtc_w = w;
+	plane_state->crtc_h = h;
+
+	crtc_state->plane_mask |= drm_plane_mask(plane);
+
+out:
+	pm_runtime_put_sync(dev->dev);
+	return 0;
+
+err:
+	pm_runtime_put_sync(dev->dev);
+	return ret;
+}
 
 static const struct drm_plane_funcs tilcdc_plane_funcs = {
 	.update_plane	= drm_atomic_helper_update_plane,
 	.disable_plane	= drm_atomic_helper_disable_plane,
 	.atomic_create_state = drm_atomic_helper_plane_create_state,
+	.atomic_sro_readout_state = tilcdc_plane_atomic_readout_state,
+	.atomic_sro_compare_state = drm_atomic_helper_plane_compare_state,
 	.atomic_duplicate_state = drm_atomic_helper_plane_duplicate_state,
 	.atomic_destroy_state = drm_atomic_helper_plane_destroy_state,
 };
-- 
2.39.5

