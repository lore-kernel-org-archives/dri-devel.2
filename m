Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B59606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=U8yYfykq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D1CA10EC0A;
	Fri, 11 Dec 2026 03:25:07 +0000 (UTC)
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com
 [203.205.221.221])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BA6210EC0A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796959485; bh=WGoIlPGvdK8PMZebQQ03HJzRnbwLw7z+GxxTAGgbHTs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=U8yYfykqE7/whVH+Kd5K2ZSL6RpkUAIzs6DGXrRzeiHZYU5ruZE3j4H5n5n8aVbuJ
 6furiVEbshcQGvD6DSmWSC250QZ8oo4nceUglHf6Q/ZJzcCarbvGShXm14EQjXx0Ko
 NCuSpn+Yvcmvo5702FvDtvFTogxL7GEV7CphdW28=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959481tioelgecy
Message-ID: <tencent_85D4D8F1BC0F442B816F7DC2ABA7AADF3707@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLLMgMDXEblziZQqwgVRNDBF+jIjO1B0GhdbQVTxmFg61QxxQogn
 EFMxIdsKVx8S8ezUVUlTNkC3ieKLQLkjV19HEstfslchetnGupeVRTL38vFNjfK8wuMKxMhbausM
 CIH1a4OaoSJZ9jjiWBbYoWxe1QgTaXn16y8nWeSGfpF/+6nLyS026ORGA6i7oS7ok/RxifJVTw/q
 onmNkYiQNsNFMTikZ/ukzyWA1MwXOheznSYkAV221WgI0A+s5bP33sDxCaqYCH6ga3rzZYfxo7/0
 Na10FxlsBEmuFAU1fwJmqTcBEuiXG3WsINzsLtcW/VWs7N62K85vZsagTGqYIkJLMy5w42uAB6TP
 1afmDFZD3MreH5Cwrva7uP8mtEIdtjYoOHTXfSgnNKalUQsyG/CX1gX0XfUOhfD8UNFMct49Equn
 /APFYlOxwnwwdSg4GGUlR9kgazG7FmGEl/UXVUeGqKlTAHbFvO3wDMxA/BHwQsnwWIy9H+1+0jMM
 4blBEz7PVMXFyMKRwjtJ9u+QnZKdtXdqwgsDPMA8icyQcp/hgKMnvUnClPZOHrcb4bksxQUh5oU1
 KbgBNyFPbhjbnRraJR1oiAPU3/8JpQTc4XY1COwETQvfeNtv+rck54BDvFfLS7bk5lbdiZ9cyL0m
 xWxapGNg0bOdr3cPBEYaFPkZPO0reDiV0GEYsPsRziS07zYFLfZzeDIHx1a6aWAAF3YpK9hEZqPv
 VxlA+VR1gmoa6QpJcwpt/4NvyzOgisLVjImsipPugRLYGJMlTAqEpok1ZVg+JETxV9ZvBl+JjRJT
 y0DCqbS6XicVtjrPA0yYC59VxwwlG6FZ7N8QFPCHqE/7Q2aiWOUB9mOxiAL5NpFs8RoowEUjaiBc
 /V+0I5NRCEm5DGHA4Pxyx/KwytjsPQCww3lJVClsYFpd0JhKu71TtIqIIlTSIy2MTMYfSS1pn+JB
 HcDs6x7l6Bt2s3Px+pLLFgZ9jH1nMHEKWTVHmRRX4iNBGfbVkebRrFrTjzq51J3tQWypnnAMVk9f
 SrSDGTbz1ZeAnWd3v+FoDFmH4+7NxDu0T2awaVi7xs/BCceTTC
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, airlied@gmail.com,
 simona@ffwll.ch, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, rydberg@bitmath.org, deller@gmx.de, 3066883572@qq.com
Subject: [PATCH v7 4/6] drm/panel: add VIEWE JD9365TX 7 inch DSI panel
Date: Fri, 11 Dec 2026 11:24:29 +0800
X-OQ-MSGID: <20261211032431.586-4-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261211032431.586-1-3066883572@qq.com>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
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

Add a DRM panel driver for the VIEWE 7KF82 720x1280 Jadard JD9365TX
2-lane MIPI-DSI module. The TX command set differs from JD9365DA
(page select 0xDE, unlock 0xDF, lane config 0xCC).

Use drm_of_get_panel_orientation(). The v3 series failed to build on
drm-misc-next because it called the downstream of_drm_* helper.

Signed-off-by: Hefei <3066883572@qq.com>
---
 MAINTAINERS                                  |   1 +
 drivers/gpu/drm/panel/Kconfig                |  11 +
 drivers/gpu/drm/panel/Makefile               |   1 +
 drivers/gpu/drm/panel/panel-viewe-jd9365tx.c | 359 +++++++++++++++++++
 4 files changed, 372 insertions(+)
 create mode 100644 drivers/gpu/drm/panel/panel-viewe-jd9365tx.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 56135e1..fcfe563 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8826,6 +8826,7 @@ M:	Hefei <3066883572@qq.com>
 L:	dri-devel@lists.freedesktop.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
+F:	drivers/gpu/drm/panel/panel-viewe-jd9365tx.c
 
 DRM DRIVER FOR VIRTUAL KERNEL MODESETTING (VKMS)
 M:	Louis Chauvet <louis.chauvet@bootlin.com>
diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 7a520b4..c6b004a 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -1395,6 +1395,17 @@ config DRM_PANEL_TRULY_NT35597_WQXGA
 	  Say Y here if you want to enable support for Truly NT35597 WQXGA Dual DSI
 	  Video Mode panel
 
+config DRM_PANEL_VIEWE_JD9365TX
+	tristate "VIEWE 7\" JD9365TX DSI panel"
+	depends on OF
+	depends on DRM_MIPI_DSI
+	depends on BACKLIGHT_CLASS_DEVICE
+	help
+	  Say Y here to enable the VIEWE 7" 720x1280 Jadard JD9365TX
+	  MIPI-DSI panel.
+
+	  If unsure, say N.
+
 config DRM_PANEL_VISIONOX_G2647FB105
 	tristate "Visionox G2647FB105"
 	depends on OF
diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makefile
index da51759..22372b7 100644
--- a/drivers/gpu/drm/panel/Makefile
+++ b/drivers/gpu/drm/panel/Makefile
@@ -134,6 +134,7 @@ obj-$(CONFIG_DRM_PANEL_TPO_TD028TTEC1) += panel-tpo-td028ttec1.o
 obj-$(CONFIG_DRM_PANEL_TPO_TD043MTEA1) += panel-tpo-td043mtea1.o
 obj-$(CONFIG_DRM_PANEL_TPO_TPG110) += panel-tpo-tpg110.o
 obj-$(CONFIG_DRM_PANEL_TRULY_NT35597_WQXGA) += panel-truly-nt35597.o
+obj-$(CONFIG_DRM_PANEL_VIEWE_JD9365TX) += panel-viewe-jd9365tx.o
 obj-$(CONFIG_DRM_PANEL_VISIONOX_G2647FB105) += panel-visionox-g2647fb105.o
 obj-$(CONFIG_DRM_PANEL_VISIONOX_RM69299) += panel-visionox-rm69299.o
 obj-$(CONFIG_DRM_PANEL_VISIONOX_RM692E5) += panel-visionox-rm692e5.o
diff --git a/drivers/gpu/drm/panel/panel-viewe-jd9365tx.c b/drivers/gpu/drm/panel/panel-viewe-jd9365tx.c
new file mode 100644
index 0000000..9bd2641
--- /dev/null
+++ b/drivers/gpu/drm/panel/panel-viewe-jd9365tx.c
@@ -0,0 +1,359 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 VIEWE
+ *
+ * DRM panel driver for VIEWE 7" 720x1280 Jadard JD9365TX (module 7KF82).
+ * 2-lane MIPI-DSI video mode. Optional reset-gpios; many FPCs use POR only.
+ */
+
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regulator/consumer.h>
+
+#include <video/mipi_display.h>
+
+#include <drm/drm_mipi_dsi.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_of.h>
+#include <drm/drm_panel.h>
+#include <drm/drm_probe_helper.h>
+
+#define JD9365TX_DISPOFF_DELAY_MS	80
+#define JD9365TX_SLPIN_DELAY_MS		200
+#define JD9365TX_DISPON_DELAY_MS	20
+
+struct jd9365tx_panel {
+	struct drm_panel panel;
+	struct mipi_dsi_device *dsi;
+	struct gpio_desc *reset;
+	struct regulator *vdd;
+	struct regulator *iovcc;
+	enum drm_panel_orientation orientation;
+};
+
+static inline struct jd9365tx_panel *to_jd9365tx(struct drm_panel *panel)
+{
+	return container_of(panel, struct jd9365tx_panel, panel);
+}
+
+static void jd9365tx_panel_reset(struct jd9365tx_panel *ctx)
+{
+	if (!ctx->reset)
+		return;
+
+	gpiod_set_value_cansleep(ctx->reset, 1);
+	usleep_range(20000, 21000);
+	gpiod_set_value_cansleep(ctx->reset, 0);
+	usleep_range(20000, 21000);
+}
+
+static void jd9365tx_init_sequence(struct mipi_dsi_multi_context *dsi_ctx)
+{
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xdf, 0x90, 0x84, 0x14);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb, 0x46, 0x55, 0xb5, 0x22, 0x22,
+				     0x55);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x02);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb7, 0x16, 0x00, 0x6e, 0x44, 0x77);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb3, 0x00, 0x01, 0x50, 0x50, 0x3c,
+				     0x3c, 0xa0, 0x00, 0x20, 0xb6);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbc, 0x0c, 0x28, 0x88);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbd, 0x00, 0x5c, 0x56);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbf, 0x10, 0x35, 0xc3);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc0, 0xbd, 0xbd);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc3, 0x03, 0x09, 0x00, 0x04, 0x2b,
+				     0xe2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc4, 0x05, 0xe3, 0x0d, 0xd1, 0x05,
+				     0x2c, 0x06, 0x51, 0x06, 0x51, 0x06, 0x51,
+				     0x00, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc5, 0x01, 0x00, 0x8c, 0x00, 0x5e,
+				     0x01, 0x7d, 0x09, 0x60, 0x02, 0xd0, 0x05,
+				     0x00, 0x00, 0x00, 0x02, 0x00, 0x02, 0x00,
+				     0x00, 0x00, 0x00, 0x01, 0x0e, 0x01, 0x92,
+				     0x02, 0x00, 0x02, 0xb0, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc6, 0x00, 0xe4, 0x00, 0xc8, 0x00,
+				     0x1d, 0x28, 0x82, 0x00, 0x00, 0x00, 0x01,
+				     0x00, 0x01, 0x00, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc8, 0x20, 0x80, 0xb4);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcb, 0x7c, 0x66, 0x57, 0x42, 0x32,
+				     0x2a, 0x1b, 0x1f, 0x0a, 0x26, 0x27, 0x25,
+				     0x44, 0x32, 0x41, 0x35, 0x35, 0x2b, 0x1e,
+				     0x14, 0x06, 0x7c, 0x66, 0x57, 0x42, 0x32,
+				     0x2a, 0x1b, 0x1f, 0x0a, 0x26, 0x27, 0x2d,
+				     0x4c, 0x3a, 0x41, 0x35, 0x35, 0x2b, 0x1e,
+				     0x14, 0x06);
+	/* 2-lane: 0x31, 4-lane: 0x33 */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcc, 0x31);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcd, 0x23, 0x0e, 0x23, 0x0e, 0x23,
+				     0x0e, 0x23, 0x0e, 0x23, 0x23, 0x22, 0x22);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xce, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0xaa, 0xaa,
+				     0xaa, 0xaa, 0xaa, 0xaa, 0xaa, 0xaa, 0xaa,
+				     0xaa, 0xaa);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcf, 0x40, 0x00, 0x00, 0x3f, 0xff,
+				     0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x3f, 0xff, 0xff, 0x00, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd0, 0x00, 0x3f, 0x3f, 0x64, 0x64,
+				     0x3f, 0x3f, 0x3e, 0x3e, 0x2a, 0x2b, 0x3f,
+				     0x3f, 0x1f, 0x1d, 0x1b, 0x19, 0x17, 0x15,
+				     0x13, 0x11, 0x01, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd1, 0x00, 0x3f, 0x3f, 0x64, 0x64,
+				     0x3f, 0x3f, 0x3e, 0x3e, 0x2a, 0x2b, 0x3f,
+				     0x3f, 0x1e, 0x1c, 0x1a, 0x18, 0x16, 0x14,
+				     0x12, 0x10, 0x00, 0x02);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd2, 0x00, 0x3f, 0x3f, 0x24, 0x24,
+				     0x3f, 0x3f, 0x3e, 0x3e, 0x2a, 0x2b, 0x3f,
+				     0x3f, 0x10, 0x12, 0x14, 0x16, 0x18, 0x1a,
+				     0x1c, 0x1e, 0x02, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd3, 0x00, 0xbf, 0xbf, 0xa4, 0xa4,
+				     0xbf, 0x3f, 0x3e, 0x3e, 0x2a, 0x2b, 0x3f,
+				     0x3f, 0x11, 0x13, 0x15, 0x17, 0x19, 0x1b,
+				     0x1d, 0x1f, 0x03, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd4, 0x00, 0x60, 0x0c, 0x01, 0x03,
+				     0x20, 0x04, 0x00, 0x00, 0x00, 0x07, 0x00,
+				     0x05, 0x1d, 0x01, 0x23, 0x45, 0x60, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x01, 0x05, 0x20,
+				     0x05, 0x22, 0x01, 0x03, 0x80, 0x0a, 0x00,
+				     0x0a, 0x05, 0x24, 0x05, 0x24, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x10,
+				     0x00, 0x00, 0x00, 0x40, 0x00, 0x00, 0x00,
+				     0x20, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd5, 0x00, 0x00, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x00, 0x00, 0x3e, 0x00, 0x00,
+				     0x00, 0x0a, 0x78, 0x00, 0x00, 0x05, 0xe6,
+				     0xf7, 0xa0, 0x0f, 0x08, 0x08, 0x10, 0x00,
+				     0x2f, 0x04);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd7, 0x00, 0x09, 0x7d, 0x09, 0x7d,
+				     0x09, 0x7d, 0x09, 0x7d, 0x09, 0x7d, 0x09,
+				     0x7d, 0x09, 0x7d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc7, 0x14, 0x14, 0x04, 0x04, 0x47);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcd, 0x30, 0x53);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xce, 0x09, 0x00, 0xe0, 0x00, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x02);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb3, 0x4a, 0xa3, 0xe2, 0x2f, 0x43);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb4, 0x7f);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb, 0x00, 0x7d, 0x00, 0x00, 0x00,
+				     0x00, 0x00, 0x41, 0x40, 0x43, 0x04);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbd, 0x1b);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbf, 0x0f, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc1, 0x50, 0x40, 0x00, 0x00, 0x00,
+				     0x02, 0x02, 0x02, 0x02, 0x00, 0x00, 0x00,
+				     0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc2, 0x02, 0x42, 0x50, 0x00, 0x02,
+				     0xe0, 0x31);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc3, 0x20, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc4, 0x00, 0x11, 0x07, 0x00, 0x0e,
+				     0x01, 0x08);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc6, 0x4a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe5, 0x00, 0x70, 0x70, 0x19, 0xc8,
+				     0x09, 0x00, 0x42, 0x01, 0x30, 0x05, 0x00,
+				     0x00, 0x05, 0x07);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe6, 0x10, 0x0f, 0x88, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe9, 0x10, 0xa0, 0xa0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xec, 0x10, 0x77, 0x0d);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x03);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd1, 0x00, 0x00, 0x39, 0xff, 0x08);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xed, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x00);
+	/* TEAR_ON; Sleep Out / Display On follow in prepare() */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_TEAR_ON);
+	mipi_dsi_msleep(dsi_ctx, 30);
+}
+
+static int jd9365tx_prepare(struct drm_panel *panel)
+{
+	struct jd9365tx_panel *ctx = to_jd9365tx(panel);
+	struct mipi_dsi_device *dsi = ctx->dsi;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
+	int ret;
+
+	ret = regulator_enable(ctx->iovcc);
+	if (ret)
+		return ret;
+
+	ret = regulator_enable(ctx->vdd);
+	if (ret) {
+		regulator_disable(ctx->iovcc);
+		return ret;
+	}
+
+	msleep(150);
+
+	jd9365tx_panel_reset(ctx);
+
+	jd9365tx_init_sequence(&dsi_ctx);
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 120);
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, JD9365TX_DISPON_DELAY_MS);
+	if (dsi_ctx.accum_err)
+		goto err_power;
+
+	return 0;
+
+err_power:
+	gpiod_set_value_cansleep(ctx->reset, 1);
+	regulator_disable(ctx->vdd);
+	regulator_disable(ctx->iovcc);
+	return dsi_ctx.accum_err;
+}
+
+static int jd9365tx_disable(struct drm_panel *panel)
+{
+	struct jd9365tx_panel *ctx = to_jd9365tx(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, JD9365TX_DISPOFF_DELAY_MS);
+	return 0;
+}
+
+static int jd9365tx_unprepare(struct drm_panel *panel)
+{
+	struct jd9365tx_panel *ctx = to_jd9365tx(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, JD9365TX_SLPIN_DELAY_MS);
+
+	if (ctx->reset) {
+		gpiod_set_value_cansleep(ctx->reset, 1);
+		usleep_range(20000, 21000);
+	}
+
+	regulator_disable(ctx->vdd);
+	regulator_disable(ctx->iovcc);
+	usleep_range(20000, 21000);
+
+	return 0;
+}
+
+/* 800 * 1510 * 50 / 1000 = 60400 */
+static const struct drm_display_mode jd9365tx_7kf82_mode = {
+	.clock		= 60400,
+	.hdisplay	= 720,
+	.hsync_start	= 720 + 20,
+	.hsync_end	= 720 + 20 + 20,
+	.htotal		= 720 + 20 + 20 + 40,
+	.vdisplay	= 1280,
+	.vsync_start	= 1280 + 200,
+	.vsync_end	= 1280 + 200 + 2,
+	.vtotal		= 1280 + 200 + 2 + 28,
+	.width_mm	= 87,
+	.height_mm	= 155,
+	.type		= DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
+};
+
+static int jd9365tx_get_modes(struct drm_panel *panel,
+			      struct drm_connector *connector)
+{
+	return drm_connector_helper_get_modes_fixed(connector,
+						    &jd9365tx_7kf82_mode);
+}
+
+static enum drm_panel_orientation
+jd9365tx_get_orientation(struct drm_panel *panel)
+{
+	struct jd9365tx_panel *ctx = to_jd9365tx(panel);
+
+	return ctx->orientation;
+}
+
+static const struct drm_panel_funcs jd9365tx_funcs = {
+	.prepare = jd9365tx_prepare,
+	.disable = jd9365tx_disable,
+	.unprepare = jd9365tx_unprepare,
+	.get_modes = jd9365tx_get_modes,
+	.get_orientation = jd9365tx_get_orientation,
+};
+
+static int jd9365tx_probe(struct mipi_dsi_device *dsi)
+{
+	struct device *dev = &dsi->dev;
+	struct jd9365tx_panel *ctx;
+	int ret;
+
+	ctx = devm_drm_panel_alloc(dev, struct jd9365tx_panel, panel,
+				   &jd9365tx_funcs, DRM_MODE_CONNECTOR_DSI);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	ctx->dsi = dsi;
+	mipi_dsi_set_drvdata(dsi, ctx);
+
+	dsi->lanes = 2;
+	dsi->format = MIPI_DSI_FMT_RGB888;
+	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+			  MIPI_DSI_MODE_LPM;
+
+	ctx->reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(ctx->reset))
+		return PTR_ERR(ctx->reset);
+
+	ctx->vdd = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(ctx->vdd))
+		return PTR_ERR(ctx->vdd);
+
+	ctx->iovcc = devm_regulator_get(dev, "iovcc");
+	if (IS_ERR(ctx->iovcc))
+		return PTR_ERR(ctx->iovcc);
+
+	ret = drm_of_get_panel_orientation(dev->of_node, &ctx->orientation);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to get orientation\n");
+
+	ctx->panel.prepare_prev_first = true;
+
+	ret = drm_panel_of_backlight(&ctx->panel);
+	if (ret)
+		return ret;
+
+	drm_panel_add(&ctx->panel);
+
+	ret = mipi_dsi_attach(dsi);
+	if (ret < 0) {
+		drm_panel_remove(&ctx->panel);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void jd9365tx_remove(struct mipi_dsi_device *dsi)
+{
+	struct jd9365tx_panel *ctx = mipi_dsi_get_drvdata(dsi);
+
+	mipi_dsi_detach(dsi);
+	drm_panel_remove(&ctx->panel);
+}
+
+static const struct of_device_id jd9365tx_of_match[] = {
+	{ .compatible = "viewe,7kf82" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, jd9365tx_of_match);
+
+static struct mipi_dsi_driver jd9365tx_driver = {
+	.probe = jd9365tx_probe,
+	.remove = jd9365tx_remove,
+	.driver = {
+		.name = "panel-viewe-jd9365tx",
+		.of_match_table = jd9365tx_of_match,
+	},
+};
+module_mipi_dsi_driver(jd9365tx_driver);
+
+MODULE_AUTHOR("Hefei <3066883572@qq.com>");
+MODULE_DESCRIPTION("VIEWE 7\" JD9365TX MIPI-DSI panel");
+MODULE_LICENSE("GPL");
-- 
2.55.0.windows.5

