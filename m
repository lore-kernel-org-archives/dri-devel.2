Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CC0606A334
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=TyEMSrZA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E64F810EE9A;
	Wed, 23 Dec 2026 08:45:28 +0000 (UTC)
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com
 [162.62.57.64])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D47E10E694
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797993102; bh=VJwoQidy6zbyMOS6MjQ1xkQP5PXHLFku/ST7rfqk714=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TyEMSrZAkpdhfJINuuoXQnRD4f+m+myv7n0kVduAi9x7zLhbxrryG8J4u2+PBAdXP
 Jb1ZapY5LqCwDR8g7XvRND3U3sZnuwYnsU63iH2LHKrQpMINJprtMMMsRKjurvRc2w
 QBhyBawNcw0wXwN7we2RN/a+cVaOXEuJJLm+pdJg=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 7D98BAF9; Wed, 23 Dec 2026 10:31:25 +0800
X-QQ-mid: xmsmtpt1797993099toavakful
Message-ID: <tencent_6159BC9DD00341DFF26D0AA3BB9CC832F205@qq.com>
X-QQ-XMAILINFO: M5EcYqi6AhOc5lZ+P02M6phrTmP5tNARtUzVJuiaQVHQS2Cexdy5XfvyqbXmlz
 FKPk5Y882qG/+eK+XAEoNO8Kk+d/mvuY+FlzDX92kICPdcACJVaxRWmDedwv++CCm2jkOS3h+bCM
 qDpG+/f27fhR+lim4TChGQbuM3z8+3Ph9lNbXipxKL3NjGpLbwaWqwcWPuYw/edCrAVYvwuF5iRU
 ybyzT78FlNz5O4V9rMxFSfZm460BJ8J7uEfVv5DkXMMABDILm2yvlAXOcEP5PdKi8wczbLiuk2aQ
 hS/2a1mBarGmrhSYFbAoQvUrsZH9UveMSS720cEgTkMzWxHA8owiy0OfGDxjbWi3KHHLNbiyZoYa
 3+DczOepfcFMU4nlAS1Hc0bwPDKKqVrGGPLIQ3diwrEAv828A8Bw9R8uz3qVkA+I4Vrv6ppQFJMA
 aAMJt0Q3rmYkeot1I0zKVN8/aKhHKMVxh9uzoY9BCTzeS+s3rehlpxy6+pt6zh6+PCxdG4yS83vf
 2Pte9wy1nRKbbjSfbA7fiCpmY61Wq9ceuABomuylBzn1pt/l3mzp8H/O6/Mm2zugzAQwqvZaxcOX
 ibQRmBgGz+QtpdDqugoS7n2AQHYrpADSFT2h7pQKolIx2MtSG4Pm9uTtGESwc4Mv52IPK/tRqGa9
 BzcZ72WwQVKKOZZ+FGfhjKnPAOYEd9Z5i0GkvMyPtjJbfIpM9lza3PtPR2vt/1OWNWJv3cpwcDjk
 HMhc8+vOo7qJmLNmzgYCCwTtV7kdBkXPMaIRoBtNIe+SERKmevI/ciQ5RByQiZUR0oewgZtAPboy
 dfoC6i7M5ubFkYvmMtmPVBZ0qyw4BIRfKYJTSri2/urQmVAryVcSe4e59h4/R7g24z7ZLpT0zqeS
 Wvw1JVvmP1xgfGTtI05RZho2aHg+hi9v7qYPo9g3LVhryZGgonWY03DOJ4kktrjxrU1kKs1u2HwR
 yqYmLf3VYbsX8qpQpL9ra1xSgTglccOYvwpQQZHyUAMrshJ4gnC+aGy3pnZmo+0yDKQ1xs/bizYF
 OnbuqGmYUQbZePAKTMOrHX7LV6GKD/s/VqhjDreIMQYQnviNOSAP0p/3pPArOxCI2fmzGz2MLRdV
 DebKjk2UWwiPe7i82LpW7JQ6C2B3ZP8qkv5kDsUdQ/B/PYSqrVBLqrjiMFp9T2/7FMl4I1WZebNP
 FKiQrYQxx4QOSLFR22TxN8ixIFyaz5rl+jObdhMrRZUB4PFQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH 6/6] drm/panel: Add Freenove EK79007 panel driver
Date: Wed, 23 Dec 2026 10:31:05 +0800
X-OQ-MSGID: <20261223023105.694-6-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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

Add a driver for the Freenove FNK0118C 7-inch 1024x600 MIPI-DSI panel.
The panel uses the EK79007 controller in video mode on two data lanes.
Power and reset are sequenced through the vdd and avdd regulators and
the reset GPIO.

The driver waits 5 ms after sleep-out and does not send display on, as
raised in review of the downstream version. Display off is not sent
either.

Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 MAINTAINERS                                   |   1 +
 drivers/gpu/drm/panel/Kconfig                 |  10 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 .../gpu/drm/panel/panel-freenove-ek79007.c    | 242 ++++++++++++++++++
 4 files changed, 254 insertions(+)
 create mode 100644 drivers/gpu/drm/panel/panel-freenove-ek79007.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ac0dcfbde..cc3e59e38 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8340,6 +8340,7 @@ DRM DRIVER FOR FREENOVE EK79007 PANELS
 M:	Zhentao Lin <173039613@qq.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
+F:	drivers/gpu/drm/panel/panel-freenove-ek79007.c
 
 DRM DRIVER FOR GENERIC EDP PANELS
 R:	Douglas Anderson <dianders@chromium.org>
diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 7a520b4d6..d8e7468de 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -190,6 +190,16 @@ config DRM_PANEL_FOCALTECH_OTA7290B
 	  to enable support for this panel. To compile this driver as a module,
 	  choose M here.
 
+config DRM_PANEL_FREENOVE_EK79007
+	tristate "Freenove FNK0118C EK79007 MIPI-DSI panel"
+	depends on OF
+	depends on DRM_MIPI_DSI
+	depends on BACKLIGHT_CLASS_DEVICE
+	help
+	  Say Y here if you want to enable support for the Freenove FNK0118C
+	  7" 1024x600 MIPI-DSI touch panel, which is based on the EK79007
+	  controller. To compile this driver as a module, choose M here.
+
 config DRM_PANEL_DSI_CM
 	tristate "Generic DSI command mode panels"
 	depends on OF
diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makefile
index da5175909..222543653 100644
--- a/drivers/gpu/drm/panel/Makefile
+++ b/drivers/gpu/drm/panel/Makefile
@@ -21,6 +21,7 @@ obj-$(CONFIG_DRM_PANEL_ELIDA_KD35T133) += panel-elida-kd35t133.o
 obj-$(CONFIG_DRM_PANEL_FEIXIN_K101_IM2BA02) += panel-feixin-k101-im2ba02.o
 obj-$(CONFIG_DRM_PANEL_FEIYANG_FY07024DI26A30D) += panel-feiyang-fy07024di26a30d.o
 obj-$(CONFIG_DRM_PANEL_FOCALTECH_OTA7290B) += panel-focaltech-ota7290b.o
+obj-$(CONFIG_DRM_PANEL_FREENOVE_EK79007) += panel-freenove-ek79007.o
 obj-$(CONFIG_DRM_PANEL_HIMAX_HX8279) += panel-himax-hx8279.o
 obj-$(CONFIG_DRM_PANEL_HIMAX_HX83102) += panel-himax-hx83102.o
 obj-$(CONFIG_DRM_PANEL_HIMAX_HX83112A) += panel-himax-hx83112a.o
diff --git a/drivers/gpu/drm/panel/panel-freenove-ek79007.c b/drivers/gpu/drm/panel/panel-freenove-ek79007.c
new file mode 100644
index 000000000..e5d699b7e
--- /dev/null
+++ b/drivers/gpu/drm/panel/panel-freenove-ek79007.c
@@ -0,0 +1,242 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Freenove FNK0118C 7" 1024x600 MIPI-DSI panel (EK79007)
+ */
+
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_connector.h>
+#include <drm/drm_mipi_dsi.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_of.h>
+#include <drm/drm_panel.h>
+
+struct freenove_panel {
+	struct drm_panel base;
+	struct mipi_dsi_device *dsi;
+	struct regulator *vdd;
+	struct regulator *avdd;
+	struct gpio_desc *reset;
+	enum drm_panel_orientation orientation;
+};
+
+static inline struct freenove_panel *to_freenove_panel(struct drm_panel *panel)
+{
+	return container_of(panel, struct freenove_panel, base);
+}
+
+static const struct drm_display_mode freenove_panel_mode = {
+	.clock = 51700,
+
+	.hdisplay = 1024,
+	.hsync_start = 1024 + 160,
+	.hsync_end = 1024 + 160 + 10,
+	.htotal = 1024 + 160 + 10 + 160,
+
+	.vdisplay = 600,
+	.vsync_start = 600 + 12,
+	.vsync_end = 600 + 12 + 1,
+	.vtotal = 600 + 12 + 1 + 23,
+};
+
+static int freenove_panel_init(struct freenove_panel *ctx)
+{
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x80, 0x8b);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x81, 0x78);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x82, 0x84);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x83, 0x88);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x84, 0xa8);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x85, 0xe3);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x86, 0x88);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x87, 0x5a);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x80);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb1, 0x30);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x50);
+
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_usleep_range(&dsi_ctx, 5000, 6000);
+
+	return dsi_ctx.accum_err;
+}
+
+static int freenove_panel_prepare(struct drm_panel *panel)
+{
+	struct freenove_panel *ctx = to_freenove_panel(panel);
+	int ret;
+
+	ret = regulator_enable(ctx->vdd);
+	if (ret)
+		return ret;
+
+	ret = regulator_enable(ctx->avdd);
+	if (ret)
+		goto err_disable_vdd;
+
+	gpiod_set_value_cansleep(ctx->reset, 1);
+	msleep(60);
+	gpiod_set_value_cansleep(ctx->reset, 0);
+	msleep(60);
+
+	ret = freenove_panel_init(ctx);
+	if (ret)
+		goto err_disable_avdd;
+
+	return 0;
+
+err_disable_avdd:
+	gpiod_set_value_cansleep(ctx->reset, 1);
+	regulator_disable(ctx->avdd);
+err_disable_vdd:
+	regulator_disable(ctx->vdd);
+	return ret;
+}
+
+static int freenove_panel_unprepare(struct drm_panel *panel)
+{
+	struct freenove_panel *ctx = to_freenove_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
+	msleep(120);
+
+	gpiod_set_value_cansleep(ctx->reset, 1);
+	msleep(20);
+
+	regulator_disable(ctx->avdd);
+	msleep(20);
+
+	regulator_disable(ctx->vdd);
+
+	return 0;
+}
+
+static int freenove_panel_get_modes(struct drm_panel *panel,
+				    struct drm_connector *connector)
+{
+	struct freenove_panel *ctx = to_freenove_panel(panel);
+	struct drm_display_mode *mode;
+
+	mode = drm_mode_duplicate(connector->dev, &freenove_panel_mode);
+	if (!mode)
+		return -ENOMEM;
+
+	mode->type |= DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED;
+	drm_mode_set_name(mode);
+	drm_mode_probed_add(connector, mode);
+
+	connector->display_info.width_mm = 154;
+	connector->display_info.height_mm = 86;
+
+	drm_connector_set_panel_orientation(connector, ctx->orientation);
+
+	return 1;
+}
+
+static enum drm_panel_orientation
+freenove_panel_get_orientation(struct drm_panel *panel)
+{
+	struct freenove_panel *ctx = to_freenove_panel(panel);
+
+	return ctx->orientation;
+}
+
+static const struct drm_panel_funcs freenove_panel_funcs = {
+	.prepare = freenove_panel_prepare,
+	.unprepare = freenove_panel_unprepare,
+	.get_modes = freenove_panel_get_modes,
+	.get_orientation = freenove_panel_get_orientation,
+};
+
+static int freenove_panel_probe(struct mipi_dsi_device *dsi)
+{
+	struct device *dev = &dsi->dev;
+	struct freenove_panel *ctx;
+	int ret;
+
+	ctx = devm_drm_panel_alloc(dev, struct freenove_panel, base,
+				   &freenove_panel_funcs,
+				   DRM_MODE_CONNECTOR_DSI);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	mipi_dsi_set_drvdata(dsi, ctx);
+	ctx->dsi = dsi;
+
+	ctx->vdd = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(ctx->vdd))
+		return dev_err_probe(dev, PTR_ERR(ctx->vdd),
+				     "failed to get vdd regulator\n");
+
+	ctx->avdd = devm_regulator_get(dev, "avdd");
+	if (IS_ERR(ctx->avdd))
+		return dev_err_probe(dev, PTR_ERR(ctx->avdd),
+				     "failed to get avdd regulator\n");
+
+	ctx->reset = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(ctx->reset))
+		return dev_err_probe(dev, PTR_ERR(ctx->reset),
+				     "failed to get reset GPIO\n");
+
+	ret = drm_of_get_panel_orientation(dev->of_node, &ctx->orientation);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get orientation\n");
+
+	ret = drm_panel_of_backlight(&ctx->base);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get backlight\n");
+
+	ctx->base.prepare_prev_first = true;
+
+	dsi->mode_flags = MIPI_DSI_MODE_VIDEO_HSE | MIPI_DSI_MODE_VIDEO |
+			  MIPI_DSI_MODE_LPM | MIPI_DSI_CLOCK_NON_CONTINUOUS;
+	dsi->format = MIPI_DSI_FMT_RGB888;
+	dsi->lanes = 2;
+
+	drm_panel_add(&ctx->base);
+
+	ret = mipi_dsi_attach(dsi);
+	if (ret < 0) {
+		drm_panel_remove(&ctx->base);
+		return dev_err_probe(dev, ret, "failed to attach to DSI host\n");
+	}
+
+	return 0;
+}
+
+static void freenove_panel_remove(struct mipi_dsi_device *dsi)
+{
+	struct freenove_panel *ctx = mipi_dsi_get_drvdata(dsi);
+	int ret;
+
+	ret = mipi_dsi_detach(dsi);
+	if (ret < 0)
+		dev_err(&dsi->dev, "failed to detach from DSI host: %d\n", ret);
+
+	drm_panel_remove(&ctx->base);
+}
+
+static const struct of_device_id freenove_panel_of_match[] = {
+	{ .compatible = "freenove,ek79007-7inch-c" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, freenove_panel_of_match);
+
+static struct mipi_dsi_driver freenove_panel_dsi_driver = {
+	.probe = freenove_panel_probe,
+	.remove = freenove_panel_remove,
+	.driver = {
+		.name = "panel-freenove-ek79007",
+		.of_match_table = freenove_panel_of_match,
+	},
+};
+module_mipi_dsi_driver(freenove_panel_dsi_driver);
+
+MODULE_AUTHOR("SuhaylZhao <895761900@qq.com>");
+MODULE_DESCRIPTION("DRM driver for the Freenove FNK0118C EK79007 MIPI-DSI panel");
+MODULE_LICENSE("GPL");
-- 
2.56.1.windows.1

