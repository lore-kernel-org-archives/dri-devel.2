Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0780606A6A6
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcPauQRC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89962113864;
	Fri, 18 Dec 2026 16:25:56 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E664113840
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:25:44 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3bc37829faeso14091631fa.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797611143; x=1798215943; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
 b=rcPauQRC680yW+9f81M4qQQy1Hh7g/W6FZaPdPTkFr7hvRMha38AsrPgiy54/RILXx
 5Kp9VLJpp+eqLvrzFn0SA6ab76J5CiLS3mUPyb2Tk58J2mJ7opQfFYIq/PsIhW6ZuzdM
 3GCunPWJIjeNu2oxpAgZMtwd0b0CbPmznvcJAo83OwSfWnM/rFF57K+AacdSfZ3CF5h9
 tzyujAQCNE4zGPLck9Bj3bJmVAaBC2jpZ313QUiNWRCxnhhN6AcUv9Cm2miY7+9A0G2x
 pIDkBWEnnqNopsjoGkkYp03vHaQUSihzHxoHa1OW127VDINZynHVbSox4WTjFliFaQ/n
 kJoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611143; x=1798215943;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YXLtC/oejyCZdMmMzGXmVJbbT00sgINHVoVH3pP+Psw=;
 b=Bp8rxceQxNMmjOoCoLbEHjQjiW8WtW/a42sESV0zfO9gyinFMheUeoXhgXtb/cHzPk
 HL3R41kCEUY7yh6vZXbGcIVrjWQgWYjzesKd/7RIwUUFFVOI746AL9beoyfIw7DJVP0t
 2rzRsPdSfwIJAsX91V+S5gWIvLc1R0Tg64Bx+KmhcxL946u25dfrtenB50GcdPKMKOZq
 LwlPVWDhV2HjWlLjolb4a7Alu4XYh0CTu5TFBL92X9hVeFJPs5TchjCJf+8lavdE1kHU
 PFbSfyamR50McuhFDGmlttIwbH35b3TcZOkWhkDoWoutBJzJBwAeNNRNU3f8ADz/5QQq
 oviQ==
X-Gm-Message-State: AB4q+uEdFu4VsckaUGQX46OBSYHMwA6IhBlBhe5UsTUsbHiTel35ZEBN
 GaVHjdr4uF1mNisreumQiJee3SofpV+Wnr/xfLKac/gZ7cqtoHj7SGTd
X-Gm-Gg: AZFdTZc7q/LE3wtqs0Kgr6zKSQsj4KHlZprx/FI2gFk/WwxSRmrtAbz50bIzEqwWJ2g
 cDu+hfKW6fvMmiWw2YN6SVXCfYByuegPmetKOFoOyalUfuKNcArgomvQe4Zwe6hif0wPlDjQ6MV
 baYVNsjSZtH+lYRfVftdtqeudYZ+VB2fuYwWXnoCyMR+YVTKF8AarzBr5+8aTpQSOlNBiJ2+2Mp
 feY+ioDnRb/m3EiiiVDbxSHEaeh5CdgVT4j2QcgM9wOLoftkaVb5ZfKnoca+SXqGtKQ9mCkdvfR
 cb+uB+eR3nVzZZIaQiGpq69S1e3QGkTlYkyOqWtiR03Gud3kLRW9vaZBsGcShA2Bikrkvl64Jvp
 2jzc82lt5amk3Jrbb40up9aoIBX33sEvLsxoQp8oJdOQAewwlXuKjmES3KpWQAo57PcS2YGGTMY
 zbsLv4rqrJfItAuCZdjh2p4yFU/RhcFixJJNb9LB3BL5U3h/tSp4q62eIKaIKWk/mK2wVaygt8A
 Vrir0Rw31L71GZCnCuRUc9CGEa+rB4F+PYmQp4pW9+xmScVsbcTwfQ/yZO/m5gUlTIRdQ3TVRQW
 luhhLQeZWajVRrptSGz6VEYqs4URKuWQZRxd4jkmwvmQSV/GQ/Pu36pXOrCFsUeOmRrrH3q9F95
 78Pz4Et2RlQSwkmgr0dTuqp/3Pg2khn8=
X-Received: by 2002:a2e:a802:0:b0:3b0:2508:20bc with SMTP id
 38308e7fff4ca-3bba5cf3dfemr13281391fa.15.1797611142500; 
 Fri, 18 Dec 2026 08:25:42 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:25:40 -0800 (PST)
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
Subject: [PATCH v12 04/13] drm/panel: panel-lg-lh400wv3: Convert to use MIPI
 DBI bus
Date: Fri, 18 Dec 2026 18:24:58 +0200
Message-ID: <20261218162507.144870-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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
 drivers/gpu/drm/panel/Kconfig             |  2 +-
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
 2 files changed, 16 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index a156341c86817..d040b0985df9d 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -588,8 +588,8 @@ config DRM_PANEL_LG_LG4573
 config DRM_PANEL_LG_LH400WV3
 	tristate "LG LH400WV3 MIPI DBI Type B panel"
 	depends on OF
+	depends on DRM_MIPI_DBI_BUS
 	depends on BACKLIGHT_CLASS_DEVICE
-	select DRM_MIPI_DBI
 	select VIDEOMODE_HELPERS
 	help
 	  Say Y here if you want to enable support for the LG LH400WV3 MIPI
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

