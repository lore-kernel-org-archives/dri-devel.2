Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561CA606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+YuoI/P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53C9410F8FE;
	Tue,  8 Dec 2026 12:42:16 +0000 (UTC)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com
 [209.85.218.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CA8610E511
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:41:53 +0000 (UTC)
Received: by mail-ej1-f46.google.com with SMTP id
 a640c23a62f3a-c5336a723adso98990866b.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 04:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796733712; x=1797338512; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
 b=B+YuoI/P0IdHFVGhFfVa/udLZOXvvOHGag8psmkFXqyA+YL7NJEtjWdtNo5DusJHDU
 5JDT6wxnVGpKRWX26a+iLa48APju+UHiLeSl/OANFvkfae3adm+5va2D+z7w0lu+6I8X
 wFTP5J/eMdZss0hprlUnigdPq9crJtbXN2rhUVOqk3GWQPRlI6NLSgtJrwJ4QJU4X3rO
 EpTRrfQO/hC56BBGH5cdL3AGwmT0fkRQLcg+Lhz8T8Az/Qntgmcura1kqY2YLvt+rC8Z
 VfZ4h4o4qH3qaUpXdtQt0du218U2am+7NHGAtTFiRTMTRyH8kN1TwO19CqovlqmFGu34
 0+Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796733712; x=1797338512;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gHiiSrkEhnQSpV9IaTv1vtM7tLYXaaBZHf+tMgfOFbY=;
 b=dapZ3bCILGQZbha0AjHRxhrtG3vmaxx33KL/Gwf2w/5RdOpgySqCZ9vXR0mmjRpJKY
 qzImnzGJpUaM/XKxhm/+HFMcC64FcTJKsX4rExwo3TJsTo+bldTSf8M74nDFSgz9Sb/i
 2ZC/5VnBxfRjs1ixJavX5xM2ji2Ta2e6z82Sy+5MuCtZAhd1gC4gww/Wjj9GuP5jPrhF
 8ucUKlI0YJNX9R20H2Q7LxQ3M+Q3kEzZ6qd4szwJ4eavDXj/tnR2nJq24idm3LqVeaxh
 NoFiD9OLShBdt32iE47g5/7LZopgZ7ZfU6rPvd63DK/YMLR0wd1yGA/5qbMiJHDLnCtv
 yaZA==
X-Gm-Message-State: APuU4Z9qvTncJgEqEEMkQId8KjmfvK4zm4HQo7YdcwX1S2v5hqapscqH
 CxGRpTtbqkCVaOr74Ut+nmahtRlWsHcmm+fH4J4bJzEq4fdKqv2ozgGg
X-Gm-Gg: AZFdTZdLRn2IDsBJsH65SNkIrqE6cQ+3gVKLk5xYUxpYnRzhcXY+TF6e8IR0rdaq6TL
 BiIOlOmYZjgH0F1Q1ys1tiSkEULDtmXKyTtPYFuahWo+uqpCNBW37eMbi1MAB4O5mQbnFN1LPaA
 T/ToLezW2vboDiBvFtqFcrRbhCCtqUYRmi7StFOA79eaqoZSNx+WTZ+fWlwGOy+ToHtfCbdljU+
 Y7vI1Ds30hST2rmhIBMBNc2cz+ad2/PRsenshjAe6f6x2X98k7jFE5cV9AWoi9fAsra45SCy3qo
 LcRbm6K0mOusUSpqvRGbndepmQs1a/OMGL6vDVXYDeYlaoPseGiSJSmuDKSew6/9hA3cb9Ft1zx
 SlQNhS2T/m9EbVVZWQ1adsDcv6sYpIitPsqWIGa1OY3kgyhVSwV/k9vpv2B2FxQJ2GhbF9hheXp
 Q9TGX8V+jHwoAQymKfOoFXVanKXBVQmSFZTp1jUOVK8mqK1tZfmZ9p7On0NnHiz9KQ6hkUIb2+A
 hYCzRimUOvy9FJhOwY6NxEVVpWqNz3yXFcTgJLzq8km133jP/Iyfz5AnZ8J3wtFLRoz7djFzP0t
 LItiutwaCvO5RxqUd6q6dLGfN7q57xRCv7ICZYunMIFoGnESBmGzljBqNQjc0twzkdmSHXU6Yvl
 OEZI89bKlmQ==
X-Received: by 2002:a17:906:3b52:b0:c55:8c17:379f with SMTP id
 a640c23a62f3a-c558c173e0bmr47455266b.2.1796733711585; 
 Tue, 08 Dec 2026 04:41:51 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 04:41:51 -0800 (PST)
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
Subject: [PATCH v10 02/12] drm/panel: panel-hitachi-tx10d07vm0baa: Convert to
 use MIPI DBI bus
Date: Tue,  8 Dec 2026 14:41:31 +0200
Message-ID: <20261208124141.181932-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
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

