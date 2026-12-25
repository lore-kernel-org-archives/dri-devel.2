Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4882606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ALeCyfbN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9A1510ECA2;
	Fri, 25 Dec 2026 09:33:18 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0250A10E231
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798163226; bh=tiZuJZPsmECOLgM3iNR3l1w2UbhHiugndjuVdKNdv5E=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ALeCyfbNdzye0gcVUIBO8Z8I29VCMLQC3FW0ZciESIYJ0cCqYNVdCJ5HGMwLXLkM6
 2CkQsQVr5f5DISUZsIjBtZt/tYkgsUqq5a4jlYZhcHQQHT5j+ueCHm/dvktDvVDcJT
 elPUsqK6LPp+pkxKGEp0TU5O6mNN2KR2kh3Fu0QM=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163222trzzp3k4i
Message-ID: <tencent_FA8CA4F22D4B83E7AFF6360F5F7D84370D07@qq.com>
X-QQ-XMAILINFO: Nki1zOO0UTlFiXa0h3eMcxhEjZelvu9KliDIW1Gba9IZzEaaJPIAevt2bz1qk2
 EpN9dkW3HikENtxwDPKlrfCzIs9dlRfwqI3vlOtLwja04csc5IWcK16ck3XU1hjuBimCAIjW9gmn
 1xInjrUxwtBD90HgJ/X5KIbwQoqEzlOGJpFD+3kkKZ1K+/NA0B+LktT0LbwgQWBMGe1Ak7djE9E2
 yIKWGnVw1hvkAN1cNxRZZH3biTNPLoftRHnVQT/ZOBZ4mBowpXY1J8CaoWLGeSUjzIHZFru4LUfb
 Szdxvlks4fPpijSMq4vB+eOQTbawk+IH0DCJUCf0IlIA/YoQ9WvCH7uu/OVEDrHQwAWb5pjIuES1
 s6Ylc+KSJhz3IIUp0t+hca7AB3XiiFalFlJnDU/89LyqVqaXR7Eu5ACa085+x4E+Ss30VB63bjqO
 Oe1l4/HC3Du5aeB4gNm7pdoDIb7XHxVQoASuNuZDi9ffT0qQLQAUv4WrMGlWqLbsiGk8zV3D6kt9
 82Du7jZKPTjROQBLIsHY4uJkxpw2Gu691D48Le7Wc/8kHQu14j9UQ82XpsIQmPkTVUU9cUSi39Iy
 mk0WjyEojR28gp1Vpg5siGOj69y45ONjEn3UXv7s2jswTsLIL6M57nw5bGeIMy5DlH1oFFZxmrLO
 FKSufBGtHiHk1Utovr6Xfx6xWrMhcyovAwXkSM2PJagb41kuyPVM6sNLqt063MDti8kym/b5iWvA
 ZgeygB8m6parVjjMGyrueoT8wSeLZijHKcLh7I83e3rXV+xVZ253y736WCVgj5ajPBiSN4zIvHRb
 h3eLkmMZxBK5DsoO2lMm6panHpZvWXg1UHAt3ZBw8PzxL1U6zFzJSz7MIEPn1VvOlK0wdB+0maKb
 kdeaXehllp9VXVx2G/w/4Ij0DZAf+45LkNbUgSDaHvTyY73sxjzjYdcgDOf3kZt4qxI8itEigs6t
 6eRx7Qr9PIi9rJp5aVnZeAdKrapI+Qgio/rTCxmzL6SWLCK7ZU0RoOJ9uwOjp/ZmSyMTqUJUK7Wx
 8wM1BGXCVTVockCw/QvrR54j//A1oAj7LLxZrGxGsDDEyALkvRx7pkNN6uk0Ij9DO239RXmHJMci
 erpY2RqfFsIlEX3van3srQ2Kw9eQZkH8SPDAzjXkAm2PNIMeHlI1OLtrShcDwjYN78CVHGX0lyb0
 wt9AFIoO7GGp5weEXy56nXV9vwJEXgd7day/fmuU9Cfd2lDA==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH v2 6/6] drm/panel: Add Freenove EK79007 panel driver
Date: Fri, 25 Dec 2026 09:46:28 +0800
X-OQ-MSGID: <20261225014629.197-6-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

Co-developed-by: SuhaylZhao <895761900@qq.com>
Signed-off-by: SuhaylZhao <895761900@qq.com>
Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 MAINTAINERS                                   |   1 +
 drivers/gpu/drm/panel/Kconfig                 |  12 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 .../gpu/drm/panel/panel-freenove-ek79007.c    | 217 ++++++++++++++++++
 4 files changed, 231 insertions(+)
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
index 7a520b4d6..a98842f6e 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -190,6 +190,18 @@ config DRM_PANEL_FOCALTECH_OTA7290B
 	  to enable support for this panel. To compile this driver as a module,
 	  choose M here.
 
+config DRM_PANEL_FREENOVE_EK79007
+	tristate "Freenove FNK0118C EK79007 MIPI-DSI panel"
+	depends on OF
+	depends on GPIOLIB
+	depends on DRM_MIPI_DSI
+	depends on BACKLIGHT_CLASS_DEVICE
+	select DRM_KMS_HELPER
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
index 000000000..b02e854a9
--- /dev/null
+++ b/drivers/gpu/drm/panel/panel-freenove-ek79007.c
@@ -0,0 +1,217 @@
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
+#include <drm/drm_probe_helper.h>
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
+
+	.width_mm = 154,
+	.height_mm = 86,
+	.type = DRM_MODE_TYPE_DRIVER,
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
+	mipi_dsi_msleep(&dsi_ctx, 120);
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
+	return drm_connector_helper_get_modes_fixed(connector, &freenove_panel_mode);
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
+	ret = devm_drm_panel_add(dev, &ctx->base);
+	if (ret)
+		return ret;
+
+	ret = devm_mipi_dsi_attach(dev, dsi);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to attach to DSI host\n");
+
+	return 0;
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

