Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDAC606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRYVYxxU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17ED410EED6;
	Mon, 30 Nov 2026 11:42:38 +0000 (UTC)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com
 [209.85.218.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EE9010E369
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:42:24 +0000 (UTC)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c516a1623d0so1263474566b.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038943; x=1796643743; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
 b=BRYVYxxUbh4xSJv+5Y8uINNwNQch1dDOYscBjC0qP3ANJ4Dwn/oXZKVawoic/qIbmg
 HQQjy5hZWfvVnRzuBfBeoLLvl4qMM3Dj55tr/cVxOp4r0yPjuCzStq4tLsGGmaPrlExj
 8JjYTGCFN67WRBegx1leSCDOrRlxUQUCsWAWOqM+wEEe0HFhP2iOhiYM3n4rjwdU7FVh
 RZSZvQ36NkMVAoH33girGU/jvN41U1BpGgTQCuVZe9WWNSJdNeclujbysgh4W8KTuKvh
 GD/AxY4deuIh7NqBCbIEMpQYOrmsoldXJDj0Gl3JGX2P989micwjkqTIufZIUKN5L6BE
 KW0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038943; x=1796643743;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zk35XQqLuKwwcsgeCMoX+XXihrQcIaE5/Eyz4bwd/bQ=;
 b=Y0yTpovAiLbV/RrL6NyXeMYMTIn1bi8b97cXJp2R/pTBuEl6GO2zvBXRAsNWijhCPv
 OvE83FcjILjNu5EeZ0HAuZVRvs+ISW4aX9Zp2cSY1HOQ1vx52Y0UySRt94IUcL5hghQb
 SeToD7toc2kLsKSFzvjFGscY1egqCh0skQdPEBkAgKn360IzNXgNBStQQ2dGN/didOeJ
 NUTTflFVt81FYkNSxnsixBoXAqfK2cotRa5QNM8BAzuY8GSasXmy5sHVEE0uHRP6l7VQ
 2f+wkI8H4Ji36v8U/6zrLaxoClqTr/hO/ZaSJENV128HNwnr19tHpZERbd2A+z9wICsY
 EPdw==
X-Gm-Message-State: APuU4Z/ZXFlpA9akQ8Eim6/7gmr7Ow1K8tst+MaSZQ4ncv02WX3kfOaT
 FbVz5UiRCb0pv7XfwavPs38u2MQiVqhGeiWJRasOetQKPs54RyHWjcqw
X-Gm-Gg: AZFdTZdhiXMpXgUjRdvLE7jdWvgBPyK/a9edK01rcAWP8HhMCbz2V0BgtmEaFp7860N
 P96oK1TTzw7WLttPWgKnCv55TcNdnrCxW8r64wu+z0sAL5iNlQtBRjepQGk8CwkwYpP2GKX9t3e
 BW9Alk1UHA9T1nC+eRmX2K/BMRZcdusyAXnHy1SbSoJscQa8P9swti4sfZEAiFP68SqfDmxbfER
 5SG1uVRpGdod5YTBUEWXu9TkfZFYjFWOIMkwCaUKlR7LlvtwZ/6NbW8msdrPbX1aq4IHyV1gKQo
 fmlRCyMVb3SqO7T1RLTj+XjSl18fori0xwjm7jCfZ8LdsHR0fUoDgdecZL/7wnNKVvtAUvEjtsO
 zvgfkPUU1LkUXPf7m4kv6WvHNlUXYzW70bg+85UeU125iCI07TrbX2xMHN+mVAYVZH0H4mr4rVq
 HOgrbPHYbaX2cB8hFoMRWpEj9EGVAVZrNzKLiUokYce/01jIQXNi7WICtsV2vp6bhb8xQ8BoJg5
 63R/0KNrYfaBYXsaZWBgINWufGgTqMh4zoUt6Yh8rZ4lez8HQmRhFtpuf5QuIkUVDTZD92tgfHY
 bxyJoWp51MuCj8AnFGk2ha70zxA6KuB7j/YK4vfE5Z8tx6Zl5VzQQyP9syd9f0t2hMOWroG8EoI
 W28FcoiZgsg==
X-Received: by 2002:a17:907:7403:b0:c51:36d6:d96d with SMTP id
 a640c23a62f3a-c513a39efcemr1967582166b.4.1796038942724; 
 Mon, 30 Nov 2026 03:42:22 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:42:22 -0800 (PST)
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
Subject: [PATCH v9 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI
 DBI bus
Date: Mon, 30 Nov 2026 13:41:45 +0200
Message-ID: <20261130114155.72920-5-clamor95@gmail.com>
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
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
index 557bcb6f2ca70..6fe9654a7c3e8 100644
--- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
+++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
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
 
@@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
 
 struct lg_lh400wv3 {
 	struct drm_panel panel;
-	struct mipi_dbi *dbi;
+	struct mipi_dbi_device *dbidev;
 
 	struct regulator_bulk_data *supplies;
 	struct gpio_desc *reset_gpio;
@@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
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
@@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	struct device *dev = panel->dev;
 	int ret;
 
-	priv->dbi = dev_get_drvdata(dev->parent);
-	if (!priv->dbi)
-		return -ENODEV;
-
 	gpiod_set_value_cansleep(priv->reset_gpio, 1);
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
@@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_enable(struct drm_panel *panel)
 {
@@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
 	usleep_range(10000, 11000);
 
 	return 0;
-};
+}
 
 static int lg_lh400wv3_unprepare(struct drm_panel *panel)
 {
@@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
 	.get_modes = lg_lh400wv3_get_modes,
 };
 
-static int lg_lh400wv3_probe(struct platform_device *pdev)
+static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
 {
-	struct device *dev = &pdev->dev;
+	struct device *dev = &dbidev->dev;
 	struct lg_lh400wv3 *priv;
 	int ret;
 
@@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
 				     "Failed to get reset gpio\n");
 
+	priv->dbidev = dbidev;
+	mipi_dbi_set_drvdata(dbidev, priv);
+
 	ret = drm_panel_of_backlight(&priv->panel);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get backlight\n");
@@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add panel\n");
 
-	platform_set_drvdata(pdev, priv);
-
-	return 0;
+	return devm_mipi_dbi_attach(dev, dbidev);
 }
 
 static const struct of_device_id lg_lh400wv3_of_match[] = {
@@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
 
-static struct platform_driver lg_lh400wv3_driver = {
+static struct mipi_dbi_driver lg_lh400wv3_driver = {
 	.driver = {
 		.name = "panel-lg-lh400wv3",
 		.of_match_table = lg_lh400wv3_of_match,
 	},
 	.probe = lg_lh400wv3_probe,
 };
-module_platform_driver(lg_lh400wv3_driver);
+module_mipi_dbi_driver(lg_lh400wv3_driver);
 
 MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
 MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");
-- 
2.53.0

