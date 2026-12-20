Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E44606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/YzICy/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0806A10E0F4;
	Sun, 20 Dec 2026 04:55:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29A7E10E1EB
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:55:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E540544E80;
 Sun, 20 Dec 2026 04:55:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797742516;
 b=mvDL+fbcmTXQ+c6QWG434A3HU0ISGCR9bWxSKSdcAgy8fUCjpq6rllWRujgtTIBFoCmr
 l2YYcwAmh2BWLB/ffKUiNJJv9Vt9RJADgcliT2ZbNJoVVhyBO/DXZ3tQg7BQBxAdr8B4c
 YkmGxBVwCS8iFB+8qh3fDdc6Z07/QH4P1EtkBksuGEsfbpI8TiuHt/QOUMvYSLCNMD2VS
 SYX1r/BcdU9LBwyCoMK7GazO8IIa/pWDEX9CaV6xe+cuh9uFYSQc+H5AjTLzOcesu1in/
 eEMi5P9OL0CgZr/GGvWqXZ7ZEe2UrVbbAgKC4GgRyiDw7IrC9Tkaliy3+3yRzPxP/bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797742516;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vMaRSGzOOOijd4hqSfdMeF52zQ4W6qWN2hPPtx/wR24=;
 b=UqEN7aip7JwiGWqOUL7F8qBydlpc3Ha4njSIpqpVK0wG8wJqNrPl/ewcqtm+VKtVE6zz
 t9GLzffup/umAx+t9YkZO2ZUdFcTNm1G/b51quwXfTdoCpCA7gGgBaNkYTLEyu6T2q1oG
 7ayIXs0yhDDMhYaaJVy2opqnkxB4cN9/oQ3TaxhhJmrFIK+IfZVbvaW+75eZcKC79g7kX
 pvMWh86jWwWzLP6nxAelApkgLe4F5R8kvINtVeZfb6Q2QDduZK2GVSuIAVcUuK+BVJOkq
 tXSoxPdQPbSC/LYcrqfQuZ0/rS+9oDkyuqDcEeTf2lt4QeyPrl6QnpSNEMHJ9uaKa8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BB0DD1F000DC;
 Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797742516;
 bh=vMaRSGzOOOijd4hqSfdMeF52zQ4W6qWN2hPPtx/wR24=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=P/YzICy/C7lv9bkWPqYHonhpz2mHP4g+3aS5yZN5VuLHq70UGSjS53QYmYfsr4phZ
 wLR9BNafTbZq+yDgU2v6mBSRcOT4AAgVfZJTF1kaK36gRYTWwTqCaSvu1afKKbbmYe
 /GV7JmxqNjvUPl1Fjt0jZhCnbOzsS/MJYaFLpHzgGEe2KKv4+Hpf5aKr7nbHItWWr6
 Dsh9dqIlzq1n9f91X0rDgS4nEw6qMnnF8WstSp+Rtlwsc1SVjzwZlEgXfLVBvoOdkG
 dScpE+GuUVIJeHLmwDy9r7N/T5qMdEBefg4powhqzmp3zLrNjB6gTXTnN0qxXLfCeO
 nb39meKw60mCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4D35755B0E;
 Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 11:55:14 +0700
Subject: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797742513; l=11535;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=xipbkvKsITs54uGZ5FVTVHY0s/r1NASq9NMJk4fdnZw=;
 b=08QRUiXH9oiJQYU2pug0iW5NkEm1YB+LL88mIojPHEiOJJ4Ow/+GuCrZzdzqjN7yWbTfcbBoP
 4iI+eT2OA53BlQM4bkrdEzSeCz32TWzMu9pr7YiJ7b29xYHvQJ3e07n
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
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
Reply-To: azkali.limited@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The LG LH500WX1-SD03 is the 5" 720x1280 DSI panel of the NVIDIA SHIELD
Portable. panel-simple only powers it up and relies on the bootloader
setup, so the picture is smeared after a reset or power cycle.

Add a driver with the init sequence from the NVIDIA downstream kernel,
both supplies and the reset line. The reset line is left as the
bootloader set it until prepare(), so the boot splash stays up.

Remove the panel-simple entry, the SHIELD Portable is its only user.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 drivers/gpu/drm/panel/Kconfig                  |  12 ++
 drivers/gpu/drm/panel/Makefile                 |   1 +
 drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c | 241 +++++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-simple.c           |  31 ----
 4 files changed, 254 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 40d186d41eae..30e62f70ff15 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -598,6 +598,18 @@ config DRM_PANEL_LG_LH400WV3
 	  To compile this driver as a module, choose M here: the module will
 	  be called panel-lg-lh400wv3.
 
+config DRM_PANEL_LG_LH500WX1_SD03
+	tristate "LG LH500WX1-SD03 DSI panel"
+	depends on OF
+	depends on DRM_MIPI_DSI
+	depends on BACKLIGHT_CLASS_DEVICE
+	help
+	  Say Y here if you want to enable support for the LG LH500WX1-SD03
+	  5.0" 720x1280 MIPI DSI panel found in the NVIDIA SHIELD Portable.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called panel-lg-lh500wx1-sd03.
+
 config DRM_PANEL_LG_SW43408
 	tristate "LG SW43408 panel"
 	depends on GPIOLIB
diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makefile
index 964d7c889c63..a73fe18cb7f9 100644
--- a/drivers/gpu/drm/panel/Makefile
+++ b/drivers/gpu/drm/panel/Makefile
@@ -57,6 +57,7 @@ obj-$(CONFIG_DRM_PANEL_LG_LB035Q02) += panel-lg-lb035q02.o
 obj-$(CONFIG_DRM_PANEL_LG_LD070WX3) += panel-lg-ld070wx3.o
 obj-$(CONFIG_DRM_PANEL_LG_LG4573) += panel-lg-lg4573.o
 obj-$(CONFIG_DRM_PANEL_LG_LH400WV3) += panel-lg-lh400wv3.o
+obj-$(CONFIG_DRM_PANEL_LG_LH500WX1_SD03) += panel-lg-lh500wx1-sd03.o
 obj-$(CONFIG_DRM_PANEL_LG_SW43408) += panel-lg-sw43408.o
 obj-$(CONFIG_DRM_PANEL_LXD_M9189A) += panel-lxd-m9189a.o
 obj-$(CONFIG_DRM_PANEL_MAGNACHIP_D53E6EA8966) += panel-magnachip-d53e6ea8966.o
diff --git a/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c b/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c
new file mode 100644
index 000000000000..cd889b344180
--- /dev/null
+++ b/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c
@@ -0,0 +1,241 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * LG LH500WX1-SD03 5.0" 720x1280 DSI panel, found in the NVIDIA SHIELD
+ * Portable. The initialization sequence comes from the NVIDIA downstream
+ * kernel (arch/arm/mach-tegra/board-roth-panel.c).
+ */
+
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/regulator/consumer.h>
+
+#include <video/mipi_display.h>
+
+#include <drm/drm_mipi_dsi.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_panel.h>
+#include <drm/drm_probe_helper.h>
+
+static const struct regulator_bulk_data lg_lh500wx1_supplies[] = {
+	{ .supply = "vdd" }, { .supply = "vcc" },
+};
+
+struct lg_lh500wx1 {
+	struct drm_panel panel;
+	struct mipi_dsi_device *dsi;
+	struct gpio_desc *reset_gpio;
+	struct regulator_bulk_data *supplies;
+};
+
+static inline struct lg_lh500wx1 *to_lg_lh500wx1(struct drm_panel *panel)
+{
+	return container_of(panel, struct lg_lh500wx1, panel);
+}
+
+static int lg_lh500wx1_init(struct lg_lh500wx1 *priv)
+{
+	struct mipi_dsi_multi_context ctx = { .dsi = priv->dsi };
+
+	/* DSI interface configuration */
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xe0, 0x43, 0x00, 0x80, 0x00, 0x00);
+
+	/* display control 1 and 2 */
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xb5, 0x34, 0x20, 0x40, 0x00, 0x20);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xb6, 0x04, 0x74, 0x0f, 0x16, 0x13);
+
+	/* internal clock */
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xc0, 0x01, 0x08);
+
+	/* power control 1, 3 and 4 */
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xc1, 0x00);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xc3, 0x00, 0x09, 0x10, 0x02, 0x00,
+					 0x66, 0x00, 0x13, 0x00);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xc4, 0x23, 0x24, 0x12, 0x12, 0x60);
+
+	/* positive and negative gamma for red, green and blue */
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xd0, 0x21, 0x25, 0x67, 0x36, 0x0a,
+					 0x06, 0x61, 0x23, 0x03);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xd1, 0x31, 0x25, 0x66, 0x36, 0x05,
+					 0x06, 0x61, 0x23, 0x03);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xd2, 0x41, 0x26, 0x56, 0x36, 0x0a,
+					 0x06, 0x61, 0x23, 0x03);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xd3, 0x51, 0x26, 0x55, 0x36, 0x05,
+					 0x06, 0x61, 0x23, 0x03);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xd4, 0x41, 0x26, 0x56, 0x36, 0x0a,
+					 0x06, 0x61, 0x23, 0x03);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xd5, 0x51, 0x26, 0x55, 0x36, 0x05,
+					 0x06, 0x61, 0x23, 0x03);
+
+	/* horizontal and vertical flip, BGR order */
+	mipi_dsi_dcs_write_seq_multi(&ctx, MIPI_DCS_SET_ADDRESS_MODE, 0x0b);
+
+	/* OTP 2 */
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xf9, 0x00);
+
+	/* power control 2, stepped up */
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xc2, 0x02);
+	mipi_dsi_msleep(&ctx, 20);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xc2, 0x06);
+	mipi_dsi_msleep(&ctx, 20);
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xc2, 0x4e);
+	mipi_dsi_msleep(&ctx, 100);
+
+	mipi_dsi_dcs_exit_sleep_mode_multi(&ctx);
+	mipi_dsi_msleep(&ctx, 140);
+
+	mipi_dsi_generic_write_seq_multi(&ctx, 0xf9, 0x80);
+	mipi_dsi_msleep(&ctx, 20);
+
+	mipi_dsi_dcs_set_display_on_multi(&ctx);
+
+	return ctx.accum_err;
+}
+
+static int lg_lh500wx1_prepare(struct drm_panel *panel)
+{
+	struct lg_lh500wx1 *priv = to_lg_lh500wx1(panel);
+	int ret;
+	struct device *dev = panel->dev;
+
+	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh500wx1_supplies), priv->supplies);
+	if (ret < 0) {
+		dev_err(dev, "failed to enable power supplies: %d\n", ret);
+		return ret;
+	}
+
+	msleep(20);
+
+	gpiod_direction_output(priv->reset_gpio, 1);
+	msleep(20);
+
+	gpiod_set_value_cansleep(priv->reset_gpio, 0);
+	msleep(20);
+
+	ret = lg_lh500wx1_init(priv);
+	if (ret) {
+		gpiod_set_value_cansleep(priv->reset_gpio, 1);
+		regulator_bulk_disable(ARRAY_SIZE(lg_lh500wx1_supplies), priv->supplies);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int lg_lh500wx1_unprepare(struct drm_panel *panel)
+{
+	struct lg_lh500wx1 *priv = to_lg_lh500wx1(panel);
+	struct mipi_dsi_multi_context ctx = { .dsi = priv->dsi };
+
+	mipi_dsi_dcs_set_display_off_multi(&ctx);
+	mipi_dsi_dcs_enter_sleep_mode_multi(&ctx);
+	msleep(100);
+
+	gpiod_set_value_cansleep(priv->reset_gpio, 1);
+	regulator_bulk_disable(ARRAY_SIZE(lg_lh500wx1_supplies), priv->supplies);
+
+	return 0;
+}
+
+static const struct drm_display_mode lg_lh500wx1_mode = {
+	.clock = 67000,
+	.hdisplay = 720,
+	.hsync_start = 720 + 12,
+	.hsync_end = 720 + 12 + 4,
+	.htotal = 720 + 12 + 4 + 112,
+	.vdisplay = 1280,
+	.vsync_start = 1280 + 8,
+	.vsync_end = 1280 + 8 + 4,
+	.vtotal = 1280 + 8 + 4 + 12,
+	.width_mm = 62,
+	.height_mm = 110,
+	.type = DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
+};
+
+static int lg_lh500wx1_get_modes(struct drm_panel *panel,
+				 struct drm_connector *connector)
+{
+	connector->display_info.bpc = 8;
+
+	return drm_connector_helper_get_modes_fixed(connector, &lg_lh500wx1_mode);
+}
+
+static const struct drm_panel_funcs lg_lh500wx1_panel_funcs = {
+	.prepare = lg_lh500wx1_prepare,
+	.unprepare = lg_lh500wx1_unprepare,
+	.get_modes = lg_lh500wx1_get_modes,
+};
+
+static int lg_lh500wx1_probe(struct mipi_dsi_device *dsi)
+{
+	struct device *dev = &dsi->dev;
+	struct lg_lh500wx1 *priv;
+	int ret;
+
+	priv = devm_drm_panel_alloc(dev, struct lg_lh500wx1, panel,
+				    &lg_lh500wx1_panel_funcs,
+				    DRM_MODE_CONNECTOR_DSI);
+	if (IS_ERR(priv))
+		return PTR_ERR(priv);
+
+	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(lg_lh500wx1_supplies),
+					    lg_lh500wx1_supplies, &priv->supplies);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to get supplies\n");
+
+	ret = drm_panel_of_backlight(&priv->panel);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get backlight\n");
+
+	/* keep the panel the bootloader left running until prepare() */
+	priv->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_ASIS);
+	if (IS_ERR(priv->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
+				     "failed to get reset gpio\n");
+
+	priv->dsi = dsi;
+	mipi_dsi_set_drvdata(dsi, priv);
+
+	dsi->lanes = 4;
+	dsi->format = MIPI_DSI_FMT_RGB888;
+	dsi->mode_flags = MIPI_DSI_MODE_VIDEO;
+
+	drm_panel_add(&priv->panel);
+
+	ret = mipi_dsi_attach(dsi);
+	if (ret < 0) {
+		drm_panel_remove(&priv->panel);
+		return dev_err_probe(dev, ret, "failed to attach to DSI host\n");
+	}
+
+	return 0;
+}
+
+static void lg_lh500wx1_remove(struct mipi_dsi_device *dsi)
+{
+	struct lg_lh500wx1 *priv = mipi_dsi_get_drvdata(dsi);
+
+	mipi_dsi_detach(dsi);
+	drm_panel_remove(&priv->panel);
+}
+
+static const struct of_device_id lg_lh500wx1_of_match[] = {
+	{ .compatible = "lg,lh500wx1-sd03" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, lg_lh500wx1_of_match);
+
+static struct mipi_dsi_driver lg_lh500wx1_driver = {
+	.probe = lg_lh500wx1_probe,
+	.remove = lg_lh500wx1_remove,
+	.driver = {
+		.name = "panel-lg-lh500wx1",
+		.of_match_table = lg_lh500wx1_of_match,
+	},
+};
+module_mipi_dsi_driver(lg_lh500wx1_driver);
+
+MODULE_AUTHOR("Alexandre Hamamdjian <azkali.limited@gmail.com>");
+MODULE_DESCRIPTION("LG LH500WX1-SD03 DSI panel driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 4455de340c34..00a8d51e888d 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -6424,34 +6424,6 @@ static const struct panel_desc_dsi boe_tv080wum_nl0 = {
 	.lanes = 4,
 };
 
-static const struct drm_display_mode lg_lh500wx1_sd03_mode = {
-	.clock = 67000,
-	.hdisplay = 720,
-	.hsync_start = 720 + 12,
-	.hsync_end = 720 + 12 + 4,
-	.htotal = 720 + 12 + 4 + 112,
-	.vdisplay = 1280,
-	.vsync_start = 1280 + 8,
-	.vsync_end = 1280 + 8 + 4,
-	.vtotal = 1280 + 8 + 4 + 12,
-};
-
-static const struct panel_desc_dsi lg_lh500wx1_sd03 = {
-	.desc = {
-		.modes = &lg_lh500wx1_sd03_mode,
-		.num_modes = 1,
-		.bpc = 8,
-		.size = {
-			.width = 62,
-			.height = 110,
-		},
-		.connector_type = DRM_MODE_CONNECTOR_DSI,
-	},
-	.flags = MIPI_DSI_MODE_VIDEO,
-	.format = MIPI_DSI_FMT_RGB888,
-	.lanes = 4,
-};
-
 static const struct drm_display_mode panasonic_vvx10f004b00_mode = {
 	.clock = 157200,
 	.hdisplay = 1920,
@@ -6583,9 +6555,6 @@ static const struct of_device_id dsi_of_match[] = {
 	}, {
 		.compatible = "boe,tv080wum-nl0",
 		.data = &boe_tv080wum_nl0
-	}, {
-		.compatible = "lg,lh500wx1-sd03",
-		.data = &lg_lh500wx1_sd03
 	}, {
 		.compatible = "panasonic,vvx10f004b00",
 		.data = &panasonic_vvx10f004b00

-- 
2.56.1


