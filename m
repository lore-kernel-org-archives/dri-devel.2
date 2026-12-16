Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A5160A2616
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jnn4amMy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03BD2112A3B;
	Wed, 16 Dec 2026 15:50:34 +0000 (UTC)
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com
 [209.85.208.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B441C112A3B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:50:28 +0000 (UTC)
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3b4f6cc712fso19537451fa.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436227; x=1798041027; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
 b=Jnn4amMyRAN8OeGHpbKAMeF2wlBpUd+sfJJEZD3Q4LTWZJtd5WZDMh8CaLmBQywglL
 dXnmKux+kjoSq7zPjfS3lmAJWVA6crPGm2D36KPv10BMZpfGucABd5jvMJln61I7wFom
 oHAiFV7Iz18UnxG4CNU1W6VC4BkOLnlDwtOxqDz2CNTGuIuLi3gK8JlHlio0AWiVMd8s
 Tl7SOkCYjht4MHi+ui9tBpGaILRy9zvvSI1vMBFxVp0SvUNdZYXNshsYKr9OINVmRxVz
 kCyH04zigd6ufvYo9mw/1E4m7GcnVaaMa70m2CexuPe/bmZr+3ZNvAxr5hJK91Ac6tRN
 9u6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436227; x=1798041027;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b9Gwm2YQJQO9pNF8F0/iCgF3GCpKU0JSC09B8+3Q+eE=;
 b=F4gIr/lqhNXcTjTMQ86brQ4bJfluj0u1fv0A3I/hea65DkkkONOHqlnGq+V8YxBdwU
 nmZEg0SqQy8E5Te2VSN3+FQUMzbdNaV+bVSnj2+HiabveEMUujMDspgU7YXVseSfgjcq
 KFX2YQIK3MOQWiILChBTqOIAIWQvghYjwXevNqjUAFQgAOxryAvv9dGK3/d39aNL4BxQ
 dkm5RhAqeSqne30Y1HX+2zs0IPwbcWk1cfl3wcRfEWH5kLTJTk7vURES31lTOxCbkiV9
 TflkbsP9LgoJth1ej3sR9RyrE8POqOk5Vi5CcCKyhGazwCjXaWts4jRpS8zmnc3g6fIr
 X9Ng==
X-Gm-Message-State: AB4q+uET0EJCMjr0ERr/ntsqHRgB24LLPkpal15R/WxkmMJrf1ClpJfw
 1KPqgHaJLaEZPC5FggXpr5loLCppV9I5vxEgVs4IKJUObUYk2275PYvW
X-Gm-Gg: AZFdTZeqL0/nYRFP9vblQ66Y/regwNz/v3DEeyELlJlFhPBRvLx1SGcwgSkxeOOmnfB
 F0V3ftjooxZZLOd5nLaOdPxID4hozJSS1yVr9QVIWAn6tWI/y6srrIXMvOLOp5awNAyO5aXPVnG
 SFVKuLC+qjnnq4EERm6ss+nPO+xR7i5ancr7tFppUbHSQFwyz2sumEIYBQMbb267OoWkYC4Kd17
 0oPZU9bMKoMiDn8OXx5qkrbe5a3Zx0JAeqHLwlKhmSBKEFovoqbzJb97MAWrJIZ8gc/NWPQtV6g
 xcDm5+LYLY2yPxcK1V5IYUvxw6UY7if38LbG3Z4w4oFv98bKMB7r2HSIu/jZ3byVphxjIlBNgXH
 RFX3Z61M1r5Z2yClYHV98ailL5rfY5ducKT/9gbS8j7+CepBJWoheQ7YNPq73M42mzD3E7AAL6V
 mOKhFX7bwVhPowRarCOkoEs6hp2guovUxt600yzakea5iR73zN3e5M/5KiqdFTHuxSh1PpOE9Xl
 i25mPyuVoemT5l0fMJ/8H/cVB2VDCHOhmNfDOKFgXtmXM4JhjXdkzaWWAgkYyv1Vb8MwY5nh44G
 L+G4Cr6oahWlsXk4eHh3UOPY/7GOAOozTgRm84xaZExf6jFY8g32oTGl96wXfcFLMX6KsR5/INS
 tDPSUTbZ+fyzyPWNOHLApRBb3znbkgeVe14Qa27uNAmX3rXpCMper
X-Received: by 2002:ac2:4c52:0:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c54dd3ceb7mr889723e87.57.1797436226800; 
 Wed, 16 Dec 2026 07:50:26 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:50:26 -0800 (PST)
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
Subject: [PATCH v11 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI
 DBI bus
Date: Wed, 16 Dec 2026 17:49:47 +0200
Message-ID: <20261216154956.405944-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch from a generic platform driver to a dedicated MIPI DBI Type B
driver.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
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

