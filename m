Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12716606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPRMFf0D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69F6E10E40C;
	Thu, 24 Dec 2026 08:47:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5A7310E670
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:47:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A615144D10;
 Thu, 24 Dec 2026 08:47:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798102062;
 b=YH4f0+tB3ztKVk7Po8sXOgnavZldnmUTKg1tFE+7RuV/XliKwnqDik87EJ3S02jzEidw
 VGkekqB+0K8g7Ymfm+pwb73d6EqpztdR3dlqNWuTZX8QsKGztSM3HCP+yfV7+mwsRqbM9
 7fgL7Znt17aEYlEUAxzXFL+/Ss0ywjCe9hSFyFTKX/HnJZH03xQwn/73HVvTIkGzLRV6o
 53kwf/aIIi5KGWrkpB75YpD+EvghHhsV3c8pKVz8lTHxczFtr1b+vMi1FGfMGmyGOp2J9
 lV28m9kG91oJT9qNkGRhQUZIfFBDf0UCdAjxjOJWGmbVKXkQ8CA7FiW+WQw0XSwxEIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798102062;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=HgzimrTNDhHew4FtjC5mvsiiTyKDztZBDH5CP1unrws=;
 b=s7KcEWYT9EaWyCeYNutF8PwPQbnxgoQSL0XHdTgprpe3K2NvYUIvxvMZBb2XZkQMMMSF
 gbtvSfhalxxuNRKEdH1f3UKHraHJnNK5xU13UbhAp/7wqBQq96HLKZAW2hMr1JZ6cZJ4/
 QLZ9Zr1FzJ2I+0/UzEWbwoCb9eGFEe30mXZHR9Ip2/JRuGeh2fuqCoT6HNECGvCOxrrK1
 SdjCbfMfMqtPUzExJFMAW5RrRG+yN2yfm15zIg6tWxXofd17rH4N1Bjx60lS6p81scj1t
 Xu55olBVEXd4KL75qI6y8IElIn8b0bpBHA+9jnrLXLkPCM50VfwkGQiweP4Dz/WOp0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B55371F000DD;
 Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102062;
 bh=HgzimrTNDhHew4FtjC5mvsiiTyKDztZBDH5CP1unrws=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=NPRMFf0DigDtUuD2qn1XHE942pJZql1vcyZUtS8UpRPuHy948j/Qaqlv7V+0SIEw+
 Z1T9efG1WyGAxdlB7hRLptC6r76zV66JOjFRv87QNImdmXSySz1CPOJJGUs1x5IdID
 wGC787tUY2BvJ+ht1q5yF65a/MFS7vlMap7F9ANj03veS+oEa13vLadOlarK7fzkJQ
 BWRo7FnSzK2DAHTnR1DcC745NVjc/9ndmifhbcW5Q2RZk5bM9FdWW+gJEGoBh3+B+h
 ZDeEpnWPywgPUhXCprY8qVtA2QYkeEKEXNYV467gO1yjPQtIEX7WTpbiB/NcqlEfVn
 Aql80LjqVKy9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3C86757449;
 Thu, 24 Dec 2026 08:47:41 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 02:47:21 -0600
Subject: [PATCH 4/5] drm/panel: himax-hx83112a: Support power sequencing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-duolite-top-panel-v1-4-a06d7cbf8022@gmail.com>
References: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
In-Reply-To: <20261224-duolite-top-panel-v1-0-a06d7cbf8022@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102059; l=5021;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=LFOjgwqZWzLhkw6mDMSfvEITmISSt/AtV6PBcnRF5AY=;
 b=7ecbcXgaWzvoAdZyXD7dyD1FugRg9TlfjAeVOJrfb2Sa3g0cfvCwPME2Ua8lb4XU6e7mrgPZQ
 KbGAr7QuR/zCTbwT8neT8rLFiJk6VM7rRW/abbcpOryJWRrsLdDwiC8
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Kling <webgeek1234@gmail.com>

Some panels using the ddic are more picky about the power up order.
Since the existing config had no delays, this sets them all to 0. This
still does change the regulator enable to be sequential instead of
parallel.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/gpu/drm/panel/panel-himax-hx83112a.c | 66 +++++++++++++++++++++-------
 1 file changed, 50 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-himax-hx83112a.c b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
index 619a71da17e6d..61f1c5908b219 100644
--- a/drivers/gpu/drm/panel/panel-himax-hx83112a.c
+++ b/drivers/gpu/drm/panel/panel-himax-hx83112a.c
@@ -35,10 +35,18 @@
 #define HX83112A_SETTP1		0xe7
 #define HX83112A_UNKNOWN1	0xe9
 
+#define HX83112A_VREG_MAX	3
+
+struct hx83112a_supply_desc {
+	const char *name;
+	unsigned int post_enable_us;
+	unsigned int post_disable_us;
+};
+
 struct hx83112a_panel {
 	struct drm_panel panel;
 	struct mipi_dsi_device *dsi;
-	struct regulator_bulk_data supplies[3];
+	struct regulator_bulk_data supplies[HX83112A_VREG_MAX];
 	struct gpio_desc *reset_gpio;
 	enum drm_panel_orientation orientation;
 	struct hx83112a_desc *desc;
@@ -48,6 +56,8 @@ struct hx83112a_desc {
 	unsigned long mode_flags;
 
 	const struct drm_display_mode *mode;
+	const struct hx83112a_supply_desc *supplies_desc;
+	unsigned int num_supplies;
 	int (*init_sequence)(struct mipi_dsi_device *dsi);
 };
 
@@ -218,18 +228,30 @@ static int hx83112a_disable(struct drm_panel *panel)
 static int hx83112a_prepare(struct drm_panel *panel)
 {
 	struct hx83112a_panel *ctx = to_hx83112a_panel(panel);
-	int ret;
+	int ret, i;
 
-	ret = regulator_bulk_enable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
-	if (ret < 0)
-		return ret;
+	for (i = 0; i < ctx->desc->num_supplies; i++) {
+		ret = regulator_enable(ctx->supplies[i].consumer);
+		if (ret < 0)
+			goto fail;
+
+		fsleep(ctx->desc->supplies_desc[i].post_enable_us);
+	}
 
 	hx83112a_reset(ctx);
 
 	ret = ctx->desc->init_sequence(ctx->dsi);
 	if (ret < 0) {
 		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-		regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
+		goto fail;
+	}
+
+	return ret;
+
+fail:
+	while (--i >= 0) {
+		regulator_disable(ctx->supplies[i].consumer);
+		fsleep(ctx->desc->supplies_desc[i].post_disable_us);
 	}
 
 	return ret;
@@ -238,9 +260,14 @@ static int hx83112a_prepare(struct drm_panel *panel)
 static int hx83112a_unprepare(struct drm_panel *panel)
 {
 	struct hx83112a_panel *ctx = to_hx83112a_panel(panel);
+	int i;
 
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-	regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
+
+	for (i = ctx->desc->num_supplies - 1; i >= 0; i--) {
+		regulator_disable(ctx->supplies[i].consumer);
+		fsleep(ctx->desc->supplies_desc[i].post_disable_us);
+	}
 
 	return 0;
 }
@@ -260,11 +287,19 @@ static const struct drm_display_mode hx83112a_mode = {
 	.type = DRM_MODE_TYPE_DRIVER,
 };
 
+static const struct hx83112a_supply_desc hx83112a_supply_descs[] = {
+	{ .name = "vdd1",	.post_enable_us = 0,	.post_disable_us = 0	},
+	{ .name = "vsn",	.post_enable_us = 0,	.post_disable_us = 0	},
+	{ .name = "vsp",	.post_enable_us = 0,	.post_disable_us = 0	},
+};
+
 static struct hx83112a_desc hx83112a_panel_desc = {
 	.mode = &hx83112a_mode,
 	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
 		      MIPI_DSI_MODE_VIDEO_HSE |
 		      MIPI_DSI_CLOCK_NON_CONTINUOUS,
+	.supplies_desc = hx83112a_supply_descs,
+	.num_supplies = ARRAY_SIZE(hx83112a_supply_descs),
 	.init_sequence = hx83112a_on,
 };
 
@@ -295,7 +330,7 @@ static int hx83112a_probe(struct mipi_dsi_device *dsi)
 {
 	struct device *dev = &dsi->dev;
 	struct hx83112a_panel *ctx;
-	int ret;
+	int ret, i;
 
 	ctx = devm_drm_panel_alloc(dev, struct hx83112a_panel, panel,
 				   &hx83112a_panel_funcs,
@@ -303,10 +338,13 @@ static int hx83112a_probe(struct mipi_dsi_device *dsi)
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
-	ctx->supplies[0].supply = "vdd1";
-	ctx->supplies[1].supply = "vsn";
-	ctx->supplies[2].supply = "vsp";
-	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ctx->supplies),
+	ctx->desc = (struct hx83112a_desc *)of_device_get_match_data(dev);
+	if (!ctx->desc)
+		return -ENODEV;
+
+	for (i = 0; i < ctx->desc->num_supplies; i++)
+		ctx->supplies[i].supply = ctx->desc->supplies_desc[i].name;
+	ret = devm_regulator_bulk_get(dev, ctx->desc->num_supplies,
 				      ctx->supplies);
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "Failed to get regulators\n");
@@ -316,10 +354,6 @@ static int hx83112a_probe(struct mipi_dsi_device *dsi)
 		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
 				     "Failed to get reset-gpios\n");
 
-	ctx->desc = (struct hx83112a_desc *)of_device_get_match_data(dev);
-	if (!ctx->desc)
-		return -ENODEV;
-
 	ctx->dsi = dsi;
 	mipi_dsi_set_drvdata(dsi, ctx);
 

-- 
2.56.1


