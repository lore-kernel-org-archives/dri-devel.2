Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2F6606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egnwdpKZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D06DC10E369;
	Mon, 30 Nov 2026 11:42:52 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 874E510EEE1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:42:21 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c50e26763a4so756309866b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038940; x=1796643740; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
 b=egnwdpKZrlaJJWCNn9XGi9v0CIakdecVmLXjH0XozEbBzcAYyV3QJAS5dWvheyGnNi
 5Iyle3OB2ilD/isxYRFdmQGa2gG0chIvFWTFU9pALBrQgBvSRA+Bqgx499Xz7Fk+GyS5
 SRmJ5yoRmuyJioTGvQmHKgtG5Pv4vCdHUu1fs1LM1Oa1VDJ4hKpoOgW/1zPS+W3tnwAC
 k8IYfO8bzByJPRc0B3HbRgjZcS0/OFLkrkqMqVFwF8jwLGSkSEDj1RhnuP23LAjJyPsR
 nWu11ATbK7wuzENFd1fCwedSGOzocaxhtd+6CRR9pkXZf6l9L/MEYFgSx9/eHKAxkjpX
 6mkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038940; x=1796643740;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V5VzmLHkPjNpNkaIRwE8oMnjk71GQQdTGk/Pd8k4Pxs=;
 b=Z9QQkMuYyfa/gK77cIekB2rF9kltj0YT098MyjaPzfqk21i+yLCKsP0xmqc/c09y1U
 69st7l8mnkpWZP/gYN+t7uUfjOCmeFh5yYJ5KMsgPh+C2Ypp38coaLNQaaiWbga8r8iY
 QZkNyuOkkjcZc7w9KL1jx/dRqsQjhMPbu5D1DGUhsNZ/J3R9deX3iEgXWX99jH9f6UHY
 8i4aQaWM+5jOQ7LSt9XG8yDOL1+JbAZxdzH/vrLkfibHbWI6chC2PfydPEhSfzLIsDdK
 uerDYDOED2kcH96q6LVeH6rvcVphRyhk5DP7+p4ZOOAmc0safSMsCRwOcHApyWXPfIZL
 OO1A==
X-Gm-Message-State: APuU4Z8rNSilGNEg9MqqLsm0TywlA5C4weKoC0aW//dUugMF40XF+DKD
 EZm8mcw2IZo48s4LSXkQfJDVAW7xnLXmuEILEzh3cdD0TOfrzok8WGYS
X-Gm-Gg: AZFdTZfXESqQeyMELJMStH4amZCSq4PVa03ru+MKp3xh10DizutZ0MIkx311utoLmKY
 J+QC30/yD90DtFaoNQJMnRJWFtXrSjYPs1ggunyjYod6DzdhqMKRaVResyJNhTEiHOJmPKdlZqG
 2LrOoPVWxSweoB4CGLYfp3rtTwRo/FJvjSkLvO46NV95z/XkWZgLLra8udqCvKY1RzphYbYWXdn
 /QePpjnfP+8dyiKAMUyo27+bjwQjVadIK7jyxeiQQK0Eq8LUJmvES+Ar4nmhztStCqK/bQ41XhU
 2sb+6hsZDbvDcvrv/G9iSVE2Gtv3W6PbUViWzkijwJivy+qxbYnkP0Gg93shFFj8xRanOh7VaZ4
 Gd0kPMPiUSHtebtOUabUh8VS8NY8FT4l/iKeVDYHa3ErtCQRLu1/KPP6ExrC5lr9rdUxKikNdKv
 G6F2ZUvCfcmHMKk6k8CVLBGLh1SvBoKVRhm/KOFE1X3WqP11xUB9rieyI+IBDuzqaqwPZCJDwAi
 MtXUU55GHw97REwpvow5WOC4AOfW/0Gm0+DTd0Godu6daoRlfjCXOugOOOTpGT+nK6deNzs7qcz
 ly5b2wThCaI2Gq/vAL4sApw++QnAoGXkbl4P/UWO0A3oW0D65LK4+/rAT1Gi4OyW3jOx+Ux1Elv
 Ezyc5tKuVQg==
X-Received: by 2002:a17:907:d1d:b0:c3f:8c92:3b51 with SMTP id
 a640c23a62f3a-c513a47e325mr2770971566b.4.1796038939866; 
 Mon, 30 Nov 2026 03:42:19 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:42:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v9 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to
 use MIPI DBI bus
Date: Mon, 30 Nov 2026 13:41:43 +0200
Message-ID: <20261130114155.72920-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
index 83c2af1be9755..8c17132728807 100644
--- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
+++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
@@ -6,16 +6,14 @@
 #include <linux/gpio/consumer.h>
 #include <linux/media-bus-format.h>
 #include <linux/module.h>
-#include <linux/of_platform.h>
-#include <linux/platform_device.h>
-#include <linux/property.h>
+#include <linux/of.h>
 #include <linux/regulator/consumer.h>
 
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dbi.h>
+#include <drm/drm_mipi_dbi_bus.h>
 #include <drm/drm_modes.h>
-#include <drm/drm_of.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data hitachi_tx10d07vm0baa_supplies[] = {
 
 struct hitachi_tx10d07vm0baa {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct hitachi_tx10d07vm0baa *to_hitachi_tx10d07vm0baa(struct drm_
 ({ \
 	const u8 d[] = { seq }; \
 	struct drm_panel *panel = &(priv)->panel; \
+	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
 	struct device *dev = panel->dev; \
 	int ret; \
-	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
+	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
 	if (ret) \
 		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
 	ret; \
@@ -54,10 +53,6 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(hitachi_tx10d07vm0baa_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)
 {
@@ -243,9 +238,9 @@ static const struct drm_panel_funcs hitachi_tx10d07vm0baa_panel_funcs = {
 	.get_modes = hitachi_tx10d07vm0baa_get_modes,
 };
 
-static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
+static int hitachi_tx10d07vm0baa_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct hitachi_tx10d07vm0baa *priv;
 	int ret;
 
@@ -264,6 +259,9 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -272,9 +270,7 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
@@ -283,14 +279,14 @@ static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, hitachi_tx10d07vm0baa_of_match);
 
-static struct platform_driver hitachi_tx10d07vm0baa_driver = {
+static struct mipi_dbi_driver hitachi_tx10d07vm0baa_driver = {
 	.driver = {
 		.name = "panel-hitachi-tx10d07vm0baa",
 		.of_match_table = hitachi_tx10d07vm0baa_of_match,
 	},
 	.probe = hitachi_tx10d07vm0baa_probe,
 };
-module_platform_driver(hitachi_tx10d07vm0baa_driver);
+module_mipi_dbi_driver(hitachi_tx10d07vm0baa_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("HITACHI TX10D07VM0BAA MIPI DBI Type B panel driver");
-- 
2.53.0

