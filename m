Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380AF606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WJqFYcFc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BAB810F21F;
	Tue, 22 Dec 2026 08:34:16 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DE5610E3E0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 23:00:40 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f74b3a1c2bso1700575ad.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797894040; x=1798498840; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=igIZwyNoJGRJjGxdv4SEbA1WL6rB1+E2LHQ8Z91D5rY=;
 b=WJqFYcFcP2gYbayGFb3CBzpeGXi+d+WOHietprAIFlW0awbXr4wEEIKVturv2tkbOJ
 VO4/XiPLESldgFL8hkl8sfEEKylATOsbUBfyaChwPQzQ5uPrKCbhv9G4Q6VNvgcdWkcc
 qGqviyRG+2DAuSGKcAmf7fPQlebcWsq54+puYtrcpi2NcyzYF3fd+p7JJM+1fXoC11uF
 yOu8gI1w26wwJLGKg7rItRHTZQOnRqyBAnQP2q2GkASFXe/9Cao90UYnck7m1bh/1wbv
 XRnKOSDx3ZeLw1dHKToeF47Q/yX9jCQNYUS11EVs5TeXV6ZGNEpp/pj/aRJF8wbOOpUS
 QRJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797894040; x=1798498840;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=igIZwyNoJGRJjGxdv4SEbA1WL6rB1+E2LHQ8Z91D5rY=;
 b=P544+WiEmbUdybWWDlhSuPlPggDpO3uG1BybX94a81yNrTuSiXln3M0VjbOhaabWQu
 L3iLwmQXJbpbfKiudTQ3AWT8pjCd/LnakhCWOmKp228UJG9Fn2Hp/JJjCunq3DZBQOGj
 8wO8Cs6tc++2MJxj2pfQb86LABzDZa5bFn7ns62OQ5PyQ/dAcbm+ffOd6AdaxUr1elkW
 2M8P+2GL62sqr6Cf7Ax1MPWbyygFupQ+VO4s4txj/scIWndbIsguZWXZbPSF3/iGaDRI
 q6L0X/BbwZmlqw/he651L4ZUwj1oAowENPAGkZYH3HGPVOT0azo67WDG0VDrnHjKVbV+
 66Eg==
X-Forwarded-Encrypted: i=1;
 AL+hErHdCZ5Ns2ine2hw7/urbGUpu07cnJOC3q+gjl3dTAyZFCZFfGzZW+C/4G72vGCUOUAQskjbH9H8D1k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEC7a22flExbC3dV6fDumE0LWBAqvo/F3jtm9fRF2+P6P81AYUX
 VtVP6Q1joAH1lllCumHUMlX+AyWVpc/nZUFkly58OoqM5h8r+B0YtrIh
X-Gm-Gg: AZFdTZcs3qyFh+00m7/yH+Ma0lF6c6HSAc84BitOQKNQIKxRnuDmHrRyYOVtwkRxZWU
 Ht07Rul09k1dsLtvaAd9H8Vh24SFQC+ArFNppahOyg3OJbzo1iPnqRHnQ3VktdkdlPG/wjCsgjd
 FPKGiSKDsQCQFzEBxYFEGHo8hUEgy16PTXf9m8ymHxhQ+0UTsvY0PEkPbrMMCH+PvnQu/NeKBlK
 kKXa+j8mrQPBi0gb13txPD1/KO592tiHiOI4Fsj2ZETzhHAWYTO2ObrWBe3g07hTX0YnX5u1K0o
 56+dbJwfoQ8qa+T0O7pIyzuvb/osM9DRfzZ53BligrQUV3qxgM19CTUj43YSyCoJ8umn/N16yvU
 GTDWWzkCaIdJLE7kSQeo9tUt+vZC1GRT7t1yy5ZmbcniaBiMJUOLNLE3ZpASxiKV14shqmD6Zg2
 DpgNB3dWeYxx5zzM1v8QdQPkg0AarJFuDstaVpApstFPKpeOujvR9qle36mM2XeeuSHDVJFPztl
 jhfVhv39ekpdjdGFdt7Yp4HogKINnZLoxOviRhkeG2Rrf9Q6RyTXeU1YmL/0+9qbKecq708V4YD
 0S3kfKmRwAg3wSBYUopALx+YVlBBMX1BcpZpk/Z2kcI2aW8IDZ0Cw4GK4ncvmVPIOnMfAzWFgMy
 sQSXzf7jtX+tmL5U8eUzm9O8iKKdXzYg3mshooV2JZxc1XvrhTuYCjWHmR3kPjjjUOgjwdjlbtk
 nYpchozyKt4UygkKxVHU5MQfm89PLMBKz5GPRPJbdld7fsibJEbHfAzDNfuK3XbAf0xdOB6i3HF
 w75bBwt9b6YezSz6nlYB4P3YRqP
X-Received: by 2002:a17:903:2391:b0:2f7:6c4b:e07b with SMTP id
 d9443c01a7336-2f77237335dmr325955ad.52.1797894038211; 
 Mon, 21 Dec 2026 15:00:38 -0800 (PST)
Received: from dev-linux (aipl-202-179-69-146.static.ankhnet.net.
 [202.179.69.146]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19d09asm54927945ad.7.2026.12.21.15.00.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:00:37 -0800 (PST)
From: Aarav Maloo <aaravmaloo06@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Douglas Anderson <dianders@chromium.org>,
 Thierry Reding <treding@nvidia.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Aarav Maloo <aaravmaloo06@gmail.com>
Subject: [PATCH] drm/panel: sharp-lq101r1sx01: Transition to
 mipi_dsi_*_multi() functions
Date: Tue, 22 Dec 2026 04:30:22 +0530
Message-ID: <20261221230022.561-1-aaravmaloo06@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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

Convert the Sharp LQ101R1SX01 panel driver from deprecated MIPI DSI
helpers to the mipi_dsi_*_multi() variants as described in
Documentation/gpu/todo.rst. Errors are now logged by the core MIPI DSI
helpers, simplifying error handling across the write, split-setup,
prepare, and unprepare paths.

In sharp_panel_unprepare(), reset dsi_ctx.accum_err before entering
sleep mode and keep the unconditional msleep(120) so power-down
continues even if display-off fails, matching previous behavior.

Compile-tested only (arm64, W=1).

Signed-off-by: Aarav Maloo <aaravmaloo06@gmail.com>
---
 .../gpu/drm/panel/panel-sharp-lq101r1sx01.c   | 120 +++++-------------
 1 file changed, 33 insertions(+), 87 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c b/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c
index d159b0e4f..9b4f56104 100644
--- a/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c
+++ b/drivers/gpu/drm/panel/panel-sharp-lq101r1sx01.c
@@ -42,28 +42,14 @@ static void sharp_wait_frames(struct sharp_panel *sharp, unsigned int frames)
 	msleep(1000 / (refresh / frames));
 }
 
-static int sharp_panel_write(struct sharp_panel *sharp, u16 offset, u8 value)
+static void sharp_panel_write(struct mipi_dsi_multi_context *dsi_ctx,
+			      u16 offset, u8 value)
 {
 	u8 payload[3] = { offset >> 8, offset & 0xff, value };
-	struct mipi_dsi_device *dsi = sharp->link1;
-	ssize_t err;
-
-	err = mipi_dsi_generic_write(dsi, payload, sizeof(payload));
-	if (err < 0) {
-		dev_err(&dsi->dev, "failed to write %02x to %04x: %zd\n",
-			value, offset, err);
-		return err;
-	}
-
-	err = mipi_dsi_dcs_nop(dsi);
-	if (err < 0) {
-		dev_err(&dsi->dev, "failed to send DCS nop: %zd\n", err);
-		return err;
-	}
 
-	usleep_range(10, 20);
-
-	return 0;
+	mipi_dsi_generic_write_multi(dsi_ctx, payload, sizeof(payload));
+	mipi_dsi_dcs_nop_multi(dsi_ctx);
+	mipi_dsi_usleep_range(dsi_ctx, 10, 20);
 }
 
 static __maybe_unused int sharp_panel_read(struct sharp_panel *sharp,
@@ -85,17 +71,15 @@ static __maybe_unused int sharp_panel_read(struct sharp_panel *sharp,
 static int sharp_panel_unprepare(struct drm_panel *panel)
 {
 	struct sharp_panel *sharp = to_sharp_panel(panel);
-	int err;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = sharp->link1 };
 
 	sharp_wait_frames(sharp, 4);
 
-	err = mipi_dsi_dcs_set_display_off(sharp->link1);
-	if (err < 0)
-		dev_err(panel->dev, "failed to set display off: %d\n", err);
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	err = mipi_dsi_dcs_enter_sleep_mode(sharp->link1);
-	if (err < 0)
-		dev_err(panel->dev, "failed to enter sleep mode: %d\n", err);
+	/* Reset error to continue power-down even if display off failed */
+	dsi_ctx.accum_err = 0;
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	msleep(120);
 
@@ -104,43 +88,30 @@ static int sharp_panel_unprepare(struct drm_panel *panel)
 	return 0;
 }
 
-static int sharp_setup_symmetrical_split(struct mipi_dsi_device *left,
-					 struct mipi_dsi_device *right,
-					 const struct drm_display_mode *mode)
+static void sharp_setup_symmetrical_split(struct mipi_dsi_multi_context *dsi_ctx,
+					  struct mipi_dsi_device *right,
+					  const struct drm_display_mode *mode)
 {
-	int err;
+	struct mipi_dsi_multi_context right_ctx = { .dsi = right };
 
-	err = mipi_dsi_dcs_set_column_address(left, 0, mode->hdisplay / 2 - 1);
-	if (err < 0) {
-		dev_err(&left->dev, "failed to set column address: %d\n", err);
-		return err;
-	}
+	mipi_dsi_dcs_set_column_address_multi(dsi_ctx, 0,
+					      mode->hdisplay / 2 - 1);
+	mipi_dsi_dcs_set_page_address_multi(dsi_ctx, 0, mode->vdisplay - 1);
 
-	err = mipi_dsi_dcs_set_page_address(left, 0, mode->vdisplay - 1);
-	if (err < 0) {
-		dev_err(&left->dev, "failed to set page address: %d\n", err);
-		return err;
-	}
+	if (dsi_ctx->accum_err)
+		return;
 
-	err = mipi_dsi_dcs_set_column_address(right, mode->hdisplay / 2,
+	mipi_dsi_dcs_set_column_address_multi(&right_ctx, mode->hdisplay / 2,
 					      mode->hdisplay - 1);
-	if (err < 0) {
-		dev_err(&right->dev, "failed to set column address: %d\n", err);
-		return err;
-	}
-
-	err = mipi_dsi_dcs_set_page_address(right, 0, mode->vdisplay - 1);
-	if (err < 0) {
-		dev_err(&right->dev, "failed to set page address: %d\n", err);
-		return err;
-	}
+	mipi_dsi_dcs_set_page_address_multi(&right_ctx, 0, mode->vdisplay - 1);
 
-	return 0;
+	dsi_ctx->accum_err = right_ctx.accum_err;
 }
 
 static int sharp_panel_prepare(struct drm_panel *panel)
 {
 	struct sharp_panel *sharp = to_sharp_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = sharp->link1 };
 	u8 format = MIPI_DCS_PIXEL_FMT_24BIT;
 	int err;
 
@@ -156,11 +127,7 @@ static int sharp_panel_prepare(struct drm_panel *panel)
 	 */
 	msleep(150);
 
-	err = mipi_dsi_dcs_exit_sleep_mode(sharp->link1);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to exit sleep mode: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
 	/*
 	 * The MIPI DCS specification mandates this delay only between the
@@ -172,24 +139,12 @@ static int sharp_panel_prepare(struct drm_panel *panel)
 	*/
 
 	/* set left-right mode */
-	err = sharp_panel_write(sharp, 0x1000, 0x2a);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set left-right mode: %d\n", err);
-		goto poweroff;
-	}
+	sharp_panel_write(&dsi_ctx, 0x1000, 0x2a);
 
 	/* enable command mode */
-	err = sharp_panel_write(sharp, 0x1001, 0x01);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to enable command mode: %d\n", err);
-		goto poweroff;
-	}
+	sharp_panel_write(&dsi_ctx, 0x1001, 0x01);
 
-	err = mipi_dsi_dcs_set_pixel_format(sharp->link1, format);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set pixel format: %d\n", err);
-		goto poweroff;
-	}
+	mipi_dsi_dcs_set_pixel_format_multi(&dsi_ctx, format);
 
 	/*
 	 * TODO: The device supports both left-right and even-odd split
@@ -198,28 +153,19 @@ static int sharp_panel_prepare(struct drm_panel *panel)
 	 * put in place to communicate the configuration back to the DSI host
 	 * controller.
 	 */
-	err = sharp_setup_symmetrical_split(sharp->link1, sharp->link2,
-					    sharp->mode);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set up symmetrical split: %d\n",
-			err);
-		goto poweroff;
-	}
+	sharp_setup_symmetrical_split(&dsi_ctx, sharp->link2, sharp->mode);
 
-	err = mipi_dsi_dcs_set_display_on(sharp->link1);
-	if (err < 0) {
-		dev_err(panel->dev, "failed to set display on: %d\n", err);
-		goto poweroff;
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+
+	if (dsi_ctx.accum_err) {
+		regulator_disable(sharp->supply);
+		return dsi_ctx.accum_err;
 	}
 
 	/* wait for 6 frames before continuing */
 	sharp_wait_frames(sharp, 6);
 
 	return 0;
-
-poweroff:
-	regulator_disable(sharp->supply);
-	return err;
 }
 
 static const struct drm_display_mode default_mode = {
-- 
2.56.1

