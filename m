Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A440A606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:11 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4E6810F89D;
	Mon, 14 Dec 2026 17:24:08 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DCC910E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:43 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so12228885e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156281; x=1797761081;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=06PX/7XolVnggq2FR3iaOTp+AThWwxtTyA6PU/qrGWE=;
 b=nqiQyt+VGTaiGgi74RektyW+/PlXH7/5zlSMBClXzuu382JJkSKn1S101CXHBL+d6S
 61Gu8QELwgbBblvDW+AOhkoOFYXoJBSY8hTFeZwxqwM2cK74u1LPU7WM9Ig7cY8+U7Te
 2og2SD10iXmfPrEIvK8jhb5Tm6zOELpQrW7kRg1Wvqc3uNER6EpJjMjV7LrM1DoxODhw
 8+2m6Tm1Y96KkX8RtxOzNE4PVpkSbzGvdqTDivhNSlB16vBqa8MVDbBp6yPaURJFFoeU
 tMF3ZG9LeTYYQLwSWEi8u582h6EEkiJrPImXj9Ojh+ZrTbw/PSd2YLiJ+Ksx1bdP7hzr
 u2+w==
X-Forwarded-Encrypted: i=1;
 AL+hErHQXY+ao6fJkM/a84hunZYkKVKlOptAsdgIaK4pKN8CXLXAIAzHyahgWEtL5nB1Q9SzvM2hn/mm+/0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9xAlu/DRttTeE0fzEp0T/XTBIJg1HNIwFXNrBhX6fFdARMHIjL
 VnD3CMZ1470abtQc3ShvaMusAbpeIdkFQUvdVVa2n97pwLu8z17U2ac6
X-Gm-Gg: AZFdTZdDRyZbJwAm56IA5YeKpGXXR3tl6xZhdoVaNWq6nfL8Y3MAqdaWSo1Y4VC/jJA
 wAyXx3ta0O/O+uVZ4OFVIaeSTEUcuoWfVgEi1QmdTWEPB0HQC7mvHTpLxt99IumKVQ8OReRNu5p
 DNXtu0hAXpQxbHfyyFC2fem0o1/zNPIArXUitLM1BoyphcBkVrteVBqoLxrFZPU/1hoC1nhZ6nz
 crJziEhRden0yqVbRHsULeTikIYtjHe8tZ26VebkgWlFqYrLS/aEPAHVZb1YUjJSAc6cIQ6Frmb
 JWn+9OIwT9gWz1jPa2/dk10WAVrH3uzKXJybq5Zx+/GI3aNEaj76EVyiJV7vyJmqetiNTWkEHK2
 NDHZaJdjhdQfpfU50HHA5s9J8GYsMxpCJ7h2T9aPwdBygH8SlsD50se91wvE+IoE8L0RiFy4IG4
 uFPTqsELv8yTE3gXRwq3XehESqdHtMzjF4UVhMbVRbJNrQiC+yhQ0SKmXzye9HzJK9jA7Wx5VbV
 yuBCSdpogU8OoBWwJPVbu2yTCIgnwMr7guKm0AvrE4WuvuPeneLiL2OOiBO/wVxyFHCoQ8eisou
 0dV8kx08fmfptquoKaSPUy9wVlzDsasdCQCAyNk7OSlGB9o0md7oI6CZ71t7l8hNLDlq1tJ8ZWJ
 j0LvF88j8T4d4TQ/P5vftBtk3
X-Received: by 2002:a05:600c:c0c8:b0:4bc:36a1:e30e with SMTP id
 5b1f17b1804b1-4bc36a1e6c9mr40699055e9.31.1797156281006; 
 Sun, 13 Dec 2026 02:04:41 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:40 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 14/22] drm/meson: add a driver for the T7 VPU and HDMI TX
Date: Sun, 13 Dec 2026 10:04:13 +0000
Message-ID: <20261213100421.907799-15-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only the OSD register layout of the Amlogic T7 display is close to the
G12A: the HDMI transmitter, PLL and PHY are new, the firmware owns the
encoder routing, and each OSD layer has a colour matrix. So this is a
separate driver, not a second path in meson-drm.

It drives a primary plane on OSD1 and the HDMI output: modes up to
165 MHz, infoframes, hot plug, buffers above 4 GB and suspend.

The OSD registers are not latched at vsync, and a write after about
line 8 tears the frame: the vsync interrupt writes them and sends the
flip event, like meson_crtc_irq().

The transmitter core regmap allows only documented registers: reading
offsets such as 0x041 hangs the SoC.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/gpu/drm/meson/Kconfig         |   23 +
 drivers/gpu/drm/meson/Makefile        |    3 +
 drivers/gpu/drm/meson/meson_t7.h      |  318 +++++++
 drivers/gpu/drm/meson/meson_t7_drv.c  | 1222 +++++++++++++++++++++++++
 drivers/gpu/drm/meson/meson_t7_hdmi.c |  454 +++++++++
 5 files changed, 2020 insertions(+)
 create mode 100644 drivers/gpu/drm/meson/meson_t7.h
 create mode 100644 drivers/gpu/drm/meson/meson_t7_drv.c
 create mode 100644 drivers/gpu/drm/meson/meson_t7_hdmi.c

diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
index 417f79829cf8..ea8cb00b6d91 100644
--- a/drivers/gpu/drm/meson/Kconfig
+++ b/drivers/gpu/drm/meson/Kconfig
@@ -8,6 +8,7 @@ config DRM_MESON
 	select DRM_DISPLAY_HELPER
 	select DRM_BRIDGE_CONNECTOR
 	select DRM_GEM_DMA_HELPER
+	select REGMAP
 	select DRM_DISPLAY_CONNECTOR
 	select VIDEOMODE_HELPERS
 	select REGMAP_MMIO
@@ -27,3 +28,25 @@ config DRM_MESON_DW_MIPI_DSI
 	default y if DRM_MESON
 	select DRM_DW_MIPI_DSI
 	select GENERIC_PHY_MIPI_DPHY
+
+config DRM_MESON_T7
+	tristate "Amlogic T7 VPU and HDMI TX support"
+	depends on DRM && OF
+	depends on ARCH_MESON || COMPILE_TEST
+	depends on MESON_SM
+	select DRM_CLIENT_SELECTION
+	select DRM_KMS_HELPER
+	select DRM_DISPLAY_HDMI_HELPER
+	select DRM_DISPLAY_HDMI_STATE_HELPER
+	select DRM_DISPLAY_HELPER
+	select DRM_GEM_DMA_HELPER
+	select GENERIC_PHY
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	help
+	  Choose this option for the HDMI output of the Amlogic T7 SoC
+	  (A311D2), used on the Khadas VIM4. The driver handles the video
+	  processing unit, its OSD planes and the HDMI transmitter.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called meson-t7-drm.
diff --git a/drivers/gpu/drm/meson/Makefile b/drivers/gpu/drm/meson/Makefile
index 43071bdbd4b9..e1e156f2be6c 100644
--- a/drivers/gpu/drm/meson/Makefile
+++ b/drivers/gpu/drm/meson/Makefile
@@ -7,3 +7,6 @@ meson-drm-y += meson_encoder_hdmi.o meson_encoder_dsi.o
 obj-$(CONFIG_DRM_MESON) += meson-drm.o
 obj-$(CONFIG_DRM_MESON_DW_HDMI) += meson_dw_hdmi.o
 obj-$(CONFIG_DRM_MESON_DW_MIPI_DSI) += meson_dw_mipi_dsi.o
+
+meson-t7-drm-y := meson_t7_drv.o meson_t7_hdmi.o
+obj-$(CONFIG_DRM_MESON_T7) += meson-t7-drm.o
diff --git a/drivers/gpu/drm/meson/meson_t7.h b/drivers/gpu/drm/meson/meson_t7.h
new file mode 100644
index 000000000000..9a6aec48a381
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_t7.h
@@ -0,0 +1,318 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#ifndef __MESON_T7_H
+#define __MESON_T7_H
+
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/io.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#include <drm/drm_connector.h>
+#include <drm/drm_crtc.h>
+#include <drm/drm_device.h>
+#include <drm/drm_encoder.h>
+#include <drm/drm_plane.h>
+
+struct drm_edid;
+struct meson_sm_firmware;
+struct phy;
+struct regmap;
+
+#define T7_VPU_REG(x)			((x) << 2)
+
+/* VIU / OSD */
+#define VIU_OSD1_CTRL_STAT		0x1a10
+#define VIU_OSD1_CTRL_STAT2		0x1a2d
+#define VIU_OSD1_BLK0_CFG_W0		0x1a1b
+#define VIU_OSD1_BLK0_CFG_W1		0x1a1c
+#define VIU_OSD1_BLK0_CFG_W2		0x1a1d
+#define VIU_OSD1_BLK0_CFG_W3		0x1a1e
+#define VIU_OSD1_BLK0_CFG_W4		0x1a13
+#define VIU_OSD1_BLK1_CFG_W4		0x1a14
+#define VIU_OSD1_BLK2_CFG_W4		0x1a15
+#define VIU_OSD1_FIFO_CTRL_STAT		0x1a2b
+#define VIU_OSD1_MALI_UNPACK_CTRL	0x1a2f
+#define VIU_OSD2_CTRL_STAT		0x1a30
+#define VIU_OSD1_DIMM_CTRL		0x1adf
+#define VIU_OSD3_CTRL_STAT		0x3d80
+#define VIU_OSD4_CTRL_STAT		0x3dc0
+#define OSD_PATH_MISC_CTRL		0x1a0e
+#define MALI_AFBCD_TOP_CTRL		0x1a0f
+#define MALI_AFBCD1_TOP_CTRL		0x1a55
+#define MALI_AFBCD2_TOP_CTRL		0x1a56
+#define VPP_OSD1_SCALE_CTRL		0x1a73
+#define VPP_VD1_DSC_CTRL		0x1a83
+#define VPP_VD2_DSC_CTRL		0x1a84
+#define VPP_VD3_DSC_CTRL		0x1a85
+
+#define VIU_OSD_BLEND_CTRL		0x39b0
+#define VIU_OSD_BLEND_DIN0_SCOPE_H	0x39b1
+#define VIU_OSD_BLEND_DIN0_SCOPE_V	0x39b2
+#define VIU_OSD_BLEND_DUMMY_DATA0	0x39b9
+#define VIU_OSD_BLEND_DUMMY_ALPHA	0x39ba
+#define VIU_OSD_BLEND_BLEND0_SIZE	0x39bb
+#define VIU_OSD_BLEND_BLEND1_SIZE	0x39bc
+#define OSD1_HDR2_CTRL			0x38a0
+#define OSD1_HDR2_MATRIXI_EN_CTRL	0x38db
+#define OSD1_HDR2_MATRIXO_EN_CTRL	0x38dc
+
+#define T7_VPP_OSD_SC_CTRL0		0x5a08
+
+/* VPP */
+#define VPP_PREBLEND_H_SIZE		0x1d20
+#define VPP_POSTBLEND_H_SIZE		0x1d21
+#define VPP_HOLD_LINES			0x1d22
+#define VPP_MISC			0x1d26
+#define VPP_MATRIX_CTRL			0x1d5f
+#define VPP_OUT_H_V_SIZE		0x1da5
+#define VPP_OSD1_IN_SIZE		0x1df1
+#define VPP_OSD1_BLD_H_SCOPE		0x1df5
+#define VPP_OSD1_BLD_V_SCOPE		0x1df6
+#define VD1_BLEND_SRC_CTRL		0x1dfb
+#define VD2_BLEND_SRC_CTRL		0x1dfc
+#define OSD1_BLEND_SRC_CTRL		0x1dfd
+
+#define VPP_WRAP_OSD1_MATRIX		0x3d60
+#define WRAP_MATRIX_COEF00_01		0x0
+#define WRAP_MATRIX_COEF02_10		0x1
+#define WRAP_MATRIX_COEF11_12		0x2
+#define WRAP_MATRIX_COEF20_21		0x3
+#define WRAP_MATRIX_COEF22		0x4
+#define WRAP_MATRIX_OFFSET0_1		0x9
+#define WRAP_MATRIX_OFFSET2		0xa
+#define WRAP_MATRIX_PRE_OFFSET0_1	0xb
+#define WRAP_MATRIX_PRE_OFFSET2		0xc
+#define WRAP_MATRIX_EN_CTRL		0xd
+
+/* VENC */
+#define ENCI_VIDEO_EN			0x1b57
+#define VENC_INTCTRL			0x1b6e
+#define VPU_VENCP_STAT			0x1ced
+#define ENCP_VIDEO_EN			0x1b80
+#define ENCP_VIDEO_SYNC_MODE		0x1b81
+#define ENCP_VIDEO_MODE			0x1b8d
+#define ENCP_VIDEO_MODE_ADV		0x1b8e
+#define ENCP_VIDEO_MAX_PXCNT		0x1b97
+#define ENCP_VIDEO_HAVON_END		0x1ba3
+#define ENCP_VIDEO_HAVON_BEGIN		0x1ba4
+#define ENCP_VIDEO_VAVON_BLINE		0x1ba6
+#define ENCP_VIDEO_HSO_BEGIN		0x1ba7
+#define ENCP_VIDEO_HSO_END		0x1ba8
+#define ENCP_VIDEO_VSO_BEGIN		0x1ba9
+#define ENCP_VIDEO_VSO_END		0x1baa
+#define ENCP_VIDEO_VSO_BLINE		0x1bab
+#define ENCP_VIDEO_VSO_ELINE		0x1bac
+#define ENCP_VIDEO_MAX_LNCNT		0x1bae
+#define ENCP_VIDEO_VAVON_ELINE		0x1baf
+#define ENCP_DVI_HSO_BEGIN		0x1c30
+#define ENCP_DVI_HSO_END		0x1c31
+#define ENCP_DVI_VSO_BLINE_EVN		0x1c32
+#define ENCP_DVI_VSO_ELINE_EVN		0x1c34
+#define ENCP_DVI_VSO_BEGIN_EVN		0x1c36
+#define ENCP_DVI_VSO_END_EVN		0x1c38
+#define ENCP_DE_H_BEGIN			0x1c3a
+#define ENCP_DE_H_END			0x1c3b
+#define ENCP_DE_V_BEGIN_EVEN		0x1c3c
+#define ENCP_DE_V_END_EVEN		0x1c3d
+#define VPU_VENC_CTRL			0x1cef
+
+#define VPU_VIU_VENC_MUX_CTRL		0x271a
+#define VPU_HDMI_SETTING		0x271b
+#define VPU_HDMI_FMT_CTRL		0x2743
+#define VPU_HDMI_DITH_CNTL		0x27fc
+
+/* Clock controller, byte offsets */
+
+/* System controller, byte offsets */
+#define SYSCTRL_VPU_SECURE_REG0		(0x61 << 2)
+#define SYSCTRL_VPU_SECURE_ENC		BIT(16)
+
+#define T7_CONF_ENC_IDX			9
+
+/* HDMI TX top, 32-bit registers */
+#define HDMITX_TOP_SW_RESET		0x000
+#define HDMITX_TOP_CLK_CNTL		0x004
+#define HDMITX_TOP_CLK_AUD_MCLK_SPDIF	BIT(13)
+#define HDMITX_TOP_CLK_I2S_EN		BIT(3)
+#define HDMITX_TOP_CLK_TMDS_EN		(BIT(2) | BIT(1))
+#define HDMITX_TOP_CLK_PIXEL_EN		BIT(0)
+#define HDMITX_TOP_HPD_FILTER		0x008
+#define HDMITX_TOP_HPD_FILTER_RXSENSE_GLITCH	GENMASK(31, 28)
+#define HDMITX_TOP_HPD_FILTER_HPD_GLITCH	GENMASK(15, 12)
+#define HDMITX_TOP_INTR_MASKN		0x00c
+#define HDMITX_TOP_INTR_STAT		0x010
+#define HDMITX_TOP_INTR_STAT_CLR	0x014
+#define HDMITX_TOP_INTR_HPD_RISE	BIT(1)
+#define HDMITX_TOP_INTR_HPD_FALL	BIT(2)
+#define HDMITX_TOP_BIST_CNTL		0x018
+#define HDMITX_TOP_TMDS_CLK_PTTN_01	0x028
+#define HDMITX_TOP_TMDS_CLK_PTTN_23	0x02c
+#define HDMITX_TOP_TMDS_CLK_PTTN_CNTL	0x030
+#define HDMITX_TOP_STAT0		0x038
+#define HDMITX_TOP_STAT0_HPD		BIT(0)
+#define HDMITX_TOP_INFILTER		0x074
+#define HDMITX_TOP_INFILTER_DDC_CLK_DIV	GENMASK(26, 24)
+#define HDMITX_TOP_HS_INTR_CNTL		0x084
+#define HDMITX_TOP_HV_ACTIVE		0x08c
+#define HDMITX_TOP_I2C_BUSY_CNT_MAX	0x0a0
+#define HDMITX_TOP_SEC_VIDEO_OVR	0x0cc
+#define HDMITX_TOP_HDCP14_MIN_SIZE	0x0d0
+#define HDMITX_TOP_HDCP22_MIN_SIZE	0x0d4
+
+/* HDMI TX core, 8-bit registers */
+#define INTR3_MASK_IVCTX		0x0001
+#define DDC_ADDR_IVCTX			0x0003
+#define DDC_SEGM_IVCTX			0x0004
+#define DDC_OFFSET_IVCTX		0x0005
+#define DDC_DIN_CNT1_IVCTX		0x0006
+#define DDC_DIN_CNT2_IVCTX		0x0007
+#define DDC_STATUS_IVCTX		0x0008
+#define DDC_CMD_IVCTX			0x0009
+#define DDC_DATA_AON_IVCTX		0x000a
+#define AON_CYP_CTL_IVCTX		0x0018
+#define SOC_FUNC_SEL_IVCTX		0x010b
+#define CLKPWD_IVCTX			0x010d
+#define PWD_SRST_IVCTX			0x0110
+#define PCLK2TMDS_MISC0_IVCTX		0x012a
+#define PCLK2TMDS_MISC1_IVCTX		0x012b
+#define CLK_DIV_CNTRL_IVCTX		0x012f
+#define HDCP_CTRL_IVCTX			0x020f
+#define CLKRATIO_IVCTX			0x0235
+#define P2T_CTRL_IVCTX			0x0236
+#define HBLANK_REKEY_CONTROL_IVCTX	0x023c
+#define FRL_LINK_RATE_CONFIG_IVCTX	0x029d
+#define LM_DDC_IVCTX			0x029f
+#define TEST_TXCTRL_IVCTX		0x02ca
+#define SW_RST_IVCTX			0x0319
+#define TPI_SC_IVCTX			0x061a
+#define TPI_INFO_FSEL_IVCTX		0x06bf
+#define TPI_INFO_B0_IVCTX		0x06c0
+#define TPI_INFO_EN_IVCTX		0x06df
+#define GCP_CNTL_IVCTX			0x06e1
+#define GCP_AUTO_GEN_IVCTX		0x06e3
+#define VTEM_CTRL_IVCTX			0x06ed
+#define HDCP2X_TX_SRST_IVCTX		0x08b5
+#define SCRCTL_IVCTX			0x0900
+#define VP_INPUT_MASK_IVCTX		0x0b18
+#define VP_OUTPUT_MAPPING_IVCTX		0x0b44
+#define VP_OUTPUT_MASK_IVCTX		0x0b46
+#define VP_CMS_CSC0_MULTI_CSC_CONFIG_IVCTX 0x0d20
+#define VP_CMS_CSC1_MULTI_CSC_CONFIG_IVCTX 0x0da0
+
+struct t7_osd_state {
+	bool enable;
+	bool alpha;
+	bool premult;
+	u32 cfg_w0;
+	u32 cfg_w1;
+	u32 cfg_w2;
+	u32 cfg_w3;
+	u32 cfg_w4;
+	u32 addr;
+	u32 stride;
+	u32 scope_h;
+	u32 scope_v;
+};
+
+#define T7_NUM_OSD	1
+
+#define T7_NUM_VID_CLKS	5
+
+struct meson_t7_drm {
+	struct drm_device drm;
+	struct device *dev;
+
+	void __iomem *vpu;
+	struct phy *phy;
+
+	/*
+	 * HDMI TX: "top" holds the 32-bit glue registers, "cor" the 8-bit
+	 * controller registers. The secure monitor selects the video encoder
+	 * that feeds the TX.
+	 */
+	struct meson_sm_firmware *sm;
+	struct regmap *top;
+	struct regmap *cor;
+
+	/* System controller, for the VPU secure bit. */
+	struct regmap *sysctrl;
+
+	struct clk *hdmi_pll;
+	struct clk *vclk;
+	struct clk_bulk_data vid_clks[T7_NUM_VID_CLKS];
+	bool vid_clks_on;
+	int vsync_irq;
+	int hpd_irq;
+	struct delayed_work hpd_work;
+	u32 vsync_limit;
+
+	/*
+	 * Plane registers are latched in the vsync interrupt. atomic_update
+	 * fills osd_next, atomic_flush moves it to osd_pend, and the vsync
+	 * handler writes osd_pend to the hardware. All of these, and event
+	 * and vbl_held, are protected by drm.event_lock.
+	 */
+	struct t7_osd_state osd_next[T7_NUM_OSD];
+	struct t7_osd_state osd_pend[T7_NUM_OSD];
+	unsigned int osd_staged;
+	unsigned int osd_dirty;
+	unsigned int osd_hw_on;
+	struct drm_pending_vblank_event *event;
+	bool vbl_held;
+
+	struct drm_crtc crtc;
+	struct drm_encoder encoder;
+	struct drm_connector connector;
+
+	/*
+	 * Serialises multi-register sequences on the HDMI TX: DDC transfers,
+	 * infoframe bank writes and the interrupt status.
+	 */
+	struct mutex tx_lock;
+};
+
+#define to_t7(d) container_of(d, struct meson_t7_drm, drm)
+
+static inline u32 t7_vpu_read(struct meson_t7_drm *t7, u32 reg)
+{
+	return readl(t7->vpu + T7_VPU_REG(reg));
+}
+
+static inline void t7_vpu_write(struct meson_t7_drm *t7, u32 reg, u32 val)
+{
+	writel(val, t7->vpu + T7_VPU_REG(reg));
+}
+
+static inline void t7_vpu_bits(struct meson_t7_drm *t7, u32 reg, u32 val,
+			       u32 shift, u32 width)
+{
+	u32 mask = GENMASK(shift + width - 1, shift);
+	u32 v = t7_vpu_read(t7, reg);
+
+	v = (v & ~mask) | ((val << shift) & mask);
+	t7_vpu_write(t7, reg, v);
+}
+
+int meson_t7_hdmi_regmaps_init(struct meson_t7_drm *t7, void __iomem *top,
+			       void __iomem *cor);
+void meson_t7_hdmi_init(struct meson_t7_drm *t7);
+int meson_t7_hdmi_set_clk(struct meson_t7_drm *t7,
+			  const struct drm_display_mode *mode,
+			  unsigned long long tmds_rate);
+void meson_t7_hdmi_config(struct meson_t7_drm *t7,
+			  const struct drm_display_mode *mode, bool is_hdmi);
+int meson_t7_hdmi_phy_on(struct meson_t7_drm *t7);
+void meson_t7_hdmi_disable(struct meson_t7_drm *t7);
+enum drm_mode_status meson_t7_hdmi_clock_valid(struct meson_t7_drm *t7,
+					       unsigned long long tmds_rate);
+const struct drm_edid *meson_t7_hdmi_read_edid(struct meson_t7_drm *t7,
+					       struct drm_connector *connector);
+void meson_t7_hdmi_write_infoframe(struct meson_t7_drm *t7, u8 bank,
+				   const u8 *buf, size_t len);
+void meson_t7_hdmi_clear_infoframe(struct meson_t7_drm *t7, u8 bank);
+bool meson_t7_hdmi_hpd(struct meson_t7_drm *t7);
+u32 meson_t7_hdmi_hpd_irq_status(struct meson_t7_drm *t7);
+
+#endif
diff --git a/drivers/gpu/drm/meson/meson_t7_drv.c b/drivers/gpu/drm/meson/meson_t7_drv.c
new file mode 100644
index 000000000000..c55f32c646d4
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_t7_drv.c
@@ -0,0 +1,1222 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/clk.h>
+#include <linux/devm-helpers.h>
+#include <linux/dma-mapping.h>
+#include <linux/firmware/meson/meson_sm.h>
+#include <linux/interrupt.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+
+#include <drm/clients/drm_client_setup.h>
+#include <drm/display/drm_hdmi_helper.h>
+#include <drm/display/drm_hdmi_state_helper.h>
+#include <drm/drm_atomic.h>
+#include <drm/drm_atomic_helper.h>
+#include <drm/drm_blend.h>
+#include <drm/drm_drv.h>
+#include <drm/drm_edid.h>
+#include <drm/drm_fb_dma_helper.h>
+#include <drm/drm_fbdev_dma.h>
+#include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
+#include <drm/drm_gem_dma_helper.h>
+#include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_managed.h>
+#include <drm/drm_modeset_helper.h>
+#include <drm/drm_modeset_helper_vtables.h>
+#include <drm/drm_print.h>
+#include <drm/drm_probe_helper.h>
+#include <drm/drm_vblank.h>
+
+#include "meson_t7.h"
+
+#define OSD_ENABLE			BIT(21)
+#define OSD_MEM_LINEAR_ADDR		BIT(2)
+#define OSD_BLK0_ENABLE			BIT(0)
+#define OSD_GLOBAL_ALPHA_SHIFT		12
+#define OSD_REPLACE_EN			BIT(14)
+#define OSD_ENDIANNESS_LE		BIT(15)
+#define OSD_BLK_MODE_16			(0x04 << 8)
+#define OSD_BLK_MODE_32			(0x05 << 8)
+#define OSD_COLOR_MATRIX_32_ARGB	(0x01 << 2)
+#define OSD_COLOR_MATRIX_32_ABGR	(0x02 << 2)
+#define OSD_COLOR_MATRIX_16_RGB565	(0x04 << 2)
+/* OSD FIFO depth and burst settings, from the vendor kernel. */
+#define OSD_FIFO_CTRL_DEFAULT		0x82820501
+
+#define OSD_BLEND_DIN_MUX(din, osd)	((osd) << ((din) * 4))
+#define OSD_BLEND_DIN_NONE		4
+#define OSD_BLEND_DIN_EN_SHIFT		20
+#define OSD_BLEND2_PREMULT		(3U << 27)
+#define OSD_BLEND_HOLD_LINES(n)		((u32)(n) << 29)
+#define OSD_BLEND_SCOPE_NONE		0xffffffff
+
+#define VENC_INTCTRL_ENCP_VSYNC_EN	BIT(9)
+
+#define OSD1_HDR2_TOP_EN		BIT(13)
+#define OSD1_HDR2_ONLY_MAT		BIT(16)
+
+#define T7_INFOFRAME_BANK_AVI		0
+#define T7_INFOFRAME_BANK_SPD		3
+#define T7_INFOFRAME_BANK_VENDOR	5
+
+struct t7_osd {
+	u32 ctrl_stat;
+	u32 ctrl_stat2;
+	u32 blk0_cfg_w0;
+	u32 blk0_cfg_w1;
+	u32 blk0_cfg_w2;
+	u32 blk0_cfg_w3;
+	u32 blk0_cfg_w4;
+	u32 blk1_cfg_w4;
+	u32 blk2_cfg_w4;
+	u32 fifo_ctrl_stat;
+	u32 mali_unpack_ctrl;
+	u32 dimm_ctrl;
+	u32 wrap;
+	u32 scope_h;
+	u32 scope_v;
+	unsigned int din;
+	unsigned int id;
+};
+
+static const struct t7_osd t7_osd1 = {
+	.ctrl_stat = VIU_OSD1_CTRL_STAT,
+	.ctrl_stat2 = VIU_OSD1_CTRL_STAT2,
+	.blk0_cfg_w0 = VIU_OSD1_BLK0_CFG_W0,
+	.blk0_cfg_w1 = VIU_OSD1_BLK0_CFG_W1,
+	.blk0_cfg_w2 = VIU_OSD1_BLK0_CFG_W2,
+	.blk0_cfg_w3 = VIU_OSD1_BLK0_CFG_W3,
+	.blk0_cfg_w4 = VIU_OSD1_BLK0_CFG_W4,
+	.blk1_cfg_w4 = VIU_OSD1_BLK1_CFG_W4,
+	.blk2_cfg_w4 = VIU_OSD1_BLK2_CFG_W4,
+	.fifo_ctrl_stat = VIU_OSD1_FIFO_CTRL_STAT,
+	.mali_unpack_ctrl = VIU_OSD1_MALI_UNPACK_CTRL,
+	.dimm_ctrl = VIU_OSD1_DIMM_CTRL,
+	.wrap = VPP_WRAP_OSD1_MATRIX,
+	.scope_h = VIU_OSD_BLEND_DIN0_SCOPE_H,
+	.scope_v = VIU_OSD_BLEND_DIN0_SCOPE_V,
+	.din = 0,
+	.id = 0,
+};
+
+static const struct t7_osd *const t7_osds[T7_NUM_OSD] = { &t7_osd1 };
+
+static void t7_osd_disable(struct meson_t7_drm *t7, const struct t7_osd *osd)
+{
+	t7_vpu_bits(t7, osd->ctrl_stat, 0, 0, 1);
+	t7_vpu_bits(t7, VIU_OSD_BLEND_CTRL, 0,
+		    OSD_BLEND_DIN_EN_SHIFT + osd->din, 1);
+	t7_vpu_write(t7, osd->scope_h, OSD_BLEND_SCOPE_NONE);
+	t7_vpu_write(t7, osd->scope_v, OSD_BLEND_SCOPE_NONE);
+	t7->osd_hw_on &= ~BIT(osd->id);
+}
+
+static void t7_osd_write(struct meson_t7_drm *t7, const struct t7_osd *osd,
+			 const struct t7_osd_state *s, bool blend)
+{
+	t7_vpu_write(t7, osd->blk0_cfg_w0, s->cfg_w0);
+	t7_vpu_write(t7, osd->blk0_cfg_w1, s->cfg_w1);
+	t7_vpu_write(t7, osd->blk0_cfg_w2, s->cfg_w2);
+	t7_vpu_write(t7, osd->blk0_cfg_w3, s->cfg_w3);
+	t7_vpu_write(t7, osd->blk0_cfg_w4, s->cfg_w4);
+	t7_vpu_write(t7, osd->blk1_cfg_w4, s->addr);
+	t7_vpu_bits(t7, osd->blk2_cfg_w4, s->stride, 0, 12);
+
+	t7_vpu_bits(t7, osd->mali_unpack_ctrl, 0, 31, 1);
+	t7_vpu_bits(t7, osd->mali_unpack_ctrl, s->premult, 28, 1);
+
+	t7_vpu_bits(t7, osd->ctrl_stat2, 0xff, 6, 8);
+	t7_vpu_bits(t7, osd->ctrl_stat2, !s->alpha, 14, 1);
+	t7_vpu_bits(t7, osd->ctrl_stat2, 0, 1, 1);
+
+	t7_vpu_write(t7, osd->fifo_ctrl_stat, OSD_FIFO_CTRL_DEFAULT);
+	t7_vpu_write(t7, osd->dimm_ctrl, 0);
+
+	/* (7 << 24): vendor kernel default; global alpha 0x100 is opaque. */
+	t7_vpu_write(t7, osd->ctrl_stat,
+		     (7 << 24) | OSD_ENABLE | (0x100 << OSD_GLOBAL_ALPHA_SHIFT) |
+		     OSD_MEM_LINEAR_ADDR | OSD_BLK0_ENABLE);
+	t7->osd_hw_on |= BIT(osd->id);
+
+	if (!blend)
+		return;
+
+	t7_vpu_write(t7, osd->scope_h, s->scope_h);
+	t7_vpu_write(t7, osd->scope_v, s->scope_v);
+	t7_vpu_bits(t7, VIU_OSD_BLEND_CTRL, 1,
+		    OSD_BLEND_DIN_EN_SHIFT + osd->din, 1);
+}
+
+static void t7_osd_apply(struct meson_t7_drm *t7, bool two_step)
+{
+	unsigned int i;
+
+	for (i = 0; i < T7_NUM_OSD; i++) {
+		const struct t7_osd_state *s = &t7->osd_pend[i];
+
+		if (!(t7->osd_dirty & BIT(i)))
+			continue;
+
+		if (!s->enable) {
+			t7_osd_disable(t7, t7_osds[i]);
+			t7->osd_dirty &= ~BIT(i);
+		} else if (two_step && !(t7->osd_hw_on & BIT(i))) {
+			t7_osd_write(t7, t7_osds[i], s, false);
+		} else {
+			t7_osd_write(t7, t7_osds[i], s, true);
+			t7->osd_dirty &= ~BIT(i);
+		}
+	}
+}
+
+static void t7_osd_matrix_set(struct meson_t7_drm *t7, bool limited)
+{
+	u32 gain = limited ? 876 : 1024;
+	u32 offset = limited ? 64 : 0;
+	unsigned int i;
+
+	for (i = 0; i < T7_NUM_OSD; i++) {
+		u32 m = t7_osds[i]->wrap;
+
+		t7_vpu_write(t7, m + WRAP_MATRIX_PRE_OFFSET0_1, 0);
+		t7_vpu_write(t7, m + WRAP_MATRIX_PRE_OFFSET2, 0);
+		t7_vpu_write(t7, m + WRAP_MATRIX_COEF00_01, gain);
+		t7_vpu_write(t7, m + WRAP_MATRIX_COEF02_10, 0);
+		t7_vpu_write(t7, m + WRAP_MATRIX_COEF11_12, gain);
+		t7_vpu_write(t7, m + WRAP_MATRIX_COEF20_21, gain << 16);
+		t7_vpu_write(t7, m + WRAP_MATRIX_COEF22, 0);
+		t7_vpu_write(t7, m + WRAP_MATRIX_OFFSET0_1, (offset << 16) | offset);
+		t7_vpu_write(t7, m + WRAP_MATRIX_OFFSET2, offset);
+		t7_vpu_bits(t7, m + WRAP_MATRIX_EN_CTRL, 1, 0, 1);
+	}
+}
+
+static void t7_osd1_hdr2_bypass(struct meson_t7_drm *t7)
+{
+	u32 v = t7_vpu_read(t7, OSD1_HDR2_CTRL);
+
+	t7_vpu_write(t7, OSD1_HDR2_CTRL,
+		     v & ~(OSD1_HDR2_TOP_EN | OSD1_HDR2_ONLY_MAT));
+	t7_vpu_write(t7, OSD1_HDR2_MATRIXI_EN_CTRL, 0);
+	t7_vpu_write(t7, OSD1_HDR2_MATRIXO_EN_CTRL, 0);
+	drm_dbg_driver(&t7->drm, "OSD1 HDR2 ctrl %08x -> %08x\n", v,
+		       t7_vpu_read(t7, OSD1_HDR2_CTRL));
+}
+
+/*
+ * The firmware owns the routing of the video encoders to the HDMI TX. Ask
+ * it to connect ENCP, then select ENCP as the VIU source (0x3c, from the
+ * vendor kernel).
+ */
+static void t7_venc_route(struct meson_t7_drm *t7)
+{
+	int ret;
+
+	ret = meson_sm_call(t7->sm, SM_HDCPTX_IOOPR, NULL, T7_CONF_ENC_IDX, 1, 0, 0, 0);
+	if (ret)
+		drm_err(&t7->drm, "encoder routing failed: %d\n", ret);
+
+	ret = regmap_update_bits(t7->sysctrl, SYSCTRL_VPU_SECURE_REG0,
+				 SYSCTRL_VPU_SECURE_ENC, 0);
+	if (ret)
+		drm_err(&t7->drm, "VPU secure bit: %d\n", ret);
+	t7_vpu_write(t7, VPU_VIU_VENC_MUX_CTRL, 0x3c);
+}
+
+static void t7_vpp_init(struct meson_t7_drm *t7)
+{
+	t7_vpu_write(t7, VIU_OSD1_CTRL_STAT, 0);
+	t7_vpu_write(t7, VIU_OSD2_CTRL_STAT, 0);
+	t7_vpu_write(t7, VIU_OSD3_CTRL_STAT, 0);
+	t7_vpu_write(t7, VIU_OSD4_CTRL_STAT, 0);
+
+	/* Vendor U-Boot defaults: hold lines, and the matrix probe select. */
+	t7_vpu_write(t7, VPP_HOLD_LINES, 0x08080808);
+	t7_vpu_bits(t7, VPP_MATRIX_CTRL, 0xf, 11, 4);
+
+	t7_vpu_bits(t7, VPP_VD1_DSC_CTRL, 1, 4, 1);
+	t7_vpu_bits(t7, VPP_VD1_DSC_CTRL, 0, 5, 1);
+	t7_vpu_bits(t7, VPP_VD2_DSC_CTRL, 1, 4, 1);
+	t7_vpu_bits(t7, VPP_VD2_DSC_CTRL, 0, 5, 1);
+	t7_vpu_bits(t7, VPP_VD3_DSC_CTRL, 1, 4, 1);
+	t7_vpu_bits(t7, VPP_VD3_DSC_CTRL, 0, 5, 1);
+
+	/*
+	 * As the vendor U-Boot: OSD Dolby bypass on (bits 14 and 19), and the
+	 * 12-bit OSD input path (bits 15 and 20 clear).
+	 */
+	t7_vpu_bits(t7, MALI_AFBCD_TOP_CTRL, 1, 14, 1);
+	t7_vpu_bits(t7, MALI_AFBCD_TOP_CTRL, 0, 15, 1);
+	t7_vpu_bits(t7, MALI_AFBCD_TOP_CTRL, 0, 16, 1);
+	t7_vpu_bits(t7, MALI_AFBCD_TOP_CTRL, 1, 19, 1);
+	t7_vpu_bits(t7, MALI_AFBCD_TOP_CTRL, 0, 20, 1);
+	t7_vpu_bits(t7, MALI_AFBCD_TOP_CTRL, 0, 21, 1);
+	t7_vpu_bits(t7, MALI_AFBCD1_TOP_CTRL, 1, 19, 1);
+	t7_vpu_bits(t7, MALI_AFBCD1_TOP_CTRL, 0, 20, 1);
+	t7_vpu_bits(t7, MALI_AFBCD2_TOP_CTRL, 1, 19, 1);
+	t7_vpu_bits(t7, MALI_AFBCD2_TOP_CTRL, 0, 20, 1);
+
+	t7_vpu_bits(t7, VPP_OSD1_SCALE_CTRL, 2, 0, 3);
+	t7_vpu_write(t7, T7_VPP_OSD_SC_CTRL0, 0);
+
+	t7_osd1_hdr2_bypass(t7);
+	t7_osd_matrix_set(t7, false);
+
+	/* OSDn feeds blend input n (vendor kernel default). */
+	t7_vpu_write(t7, OSD_PATH_MISC_CTRL, 0x43210000);
+
+	t7_vpu_write(t7, VD1_BLEND_SRC_CTRL, 0);
+	t7_vpu_write(t7, VD2_BLEND_SRC_CTRL, 0);
+	t7_vpu_write(t7, OSD1_BLEND_SRC_CTRL, (4 << 8) | BIT(20));
+
+	t7_vpu_write(t7, VIU_OSD_BLEND_CTRL,
+		     OSD_BLEND_HOLD_LINES(4) | OSD_BLEND2_PREMULT |
+		     OSD_BLEND_DIN_MUX(0, 1) |
+		     OSD_BLEND_DIN_MUX(1, OSD_BLEND_DIN_NONE) |
+		     OSD_BLEND_DIN_MUX(2, OSD_BLEND_DIN_NONE) |
+		     OSD_BLEND_DIN_MUX(3, OSD_BLEND_DIN_NONE));
+	t7_osd_disable(t7, &t7_osd1);
+	t7_vpu_write(t7, VIU_OSD_BLEND_DUMMY_DATA0, 0);
+	t7_vpu_write(t7, VIU_OSD_BLEND_DUMMY_ALPHA, 0);
+
+	t7_vpu_write(t7, VENC_INTCTRL, 0);
+}
+
+static void t7_blend_setup(struct meson_t7_drm *t7, u32 w, u32 h)
+{
+	t7_vpu_write(t7, VIU_OSD_BLEND_BLEND0_SIZE, (h << 16) | w);
+	t7_vpu_write(t7, VIU_OSD_BLEND_BLEND1_SIZE, (h << 16) | w);
+
+	t7_vpu_write(t7, VPP_OSD1_IN_SIZE, (h << 16) | w);
+	t7_vpu_write(t7, VPP_OSD1_BLD_H_SCOPE, w - 1);
+	t7_vpu_write(t7, VPP_OSD1_BLD_V_SCOPE, h - 1);
+	t7_vpu_write(t7, VPP_PREBLEND_H_SIZE, (h << 16) | w);
+	t7_vpu_write(t7, VPP_POSTBLEND_H_SIZE, w);
+	t7_vpu_write(t7, VPP_OUT_H_V_SIZE, (w << 16) | h);
+	/* Enable the postblend and the OSD paths (vendor kernel value). */
+	t7_vpu_write(t7, VPP_MISC, t7_vpu_read(t7, VPP_MISC) | 0x488);
+}
+
+static const u32 t7_formats[] = {
+	DRM_FORMAT_XRGB8888,
+	DRM_FORMAT_ARGB8888,
+	DRM_FORMAT_XBGR8888,
+	DRM_FORMAT_ABGR8888,
+	DRM_FORMAT_RGB565,
+};
+
+struct t7_plane {
+	struct drm_plane base;
+	const struct t7_osd *osd;
+};
+
+static const struct t7_osd *t7_plane_osd(struct drm_plane *plane)
+{
+	return container_of(plane, struct t7_plane, base)->osd;
+}
+
+static int t7_plane_atomic_check(struct drm_plane *plane,
+				 struct drm_atomic_commit *state)
+{
+	struct drm_plane_state *ps = drm_atomic_get_new_plane_state(state, plane);
+	struct drm_crtc_state *cs = NULL;
+	int ret;
+
+	if (ps->crtc)
+		cs = drm_atomic_get_new_crtc_state(state, ps->crtc);
+
+	ret = drm_atomic_helper_check_plane_state(ps, cs, DRM_PLANE_NO_SCALING,
+						  DRM_PLANE_NO_SCALING, false,
+						  true);
+	if (ret || !ps->visible)
+		return ret;
+
+	/* The OSD takes the address and the line stride in 16-byte units. */
+	if (ps->fb->offsets[0] & 0xf || ps->fb->pitches[0] & 0xf)
+		return -EINVAL;
+
+	return 0;
+}
+
+static void t7_plane_atomic_update(struct drm_plane *plane,
+				   struct drm_atomic_commit *state)
+{
+	struct meson_t7_drm *t7 = to_t7(plane->dev);
+	const struct t7_osd *osd = t7_plane_osd(plane);
+	struct drm_plane_state *ps = drm_atomic_get_new_plane_state(state, plane);
+	struct t7_osd_state *s = &t7->osd_next[osd->id];
+	struct drm_framebuffer *fb = ps->fb;
+	struct drm_rect *d = &ps->dst;
+	u32 src_x = ps->src.x1 >> 16, src_y = ps->src.y1 >> 16;
+	u32 w = drm_rect_width(&ps->src) >> 16;
+	u32 h = drm_rect_height(&ps->src) >> 16;
+	u32 cfg0 = OSD_ENDIANNESS_LE;
+	dma_addr_t addr;
+
+	*s = (struct t7_osd_state){};
+	t7->osd_staged |= BIT(osd->id);
+
+	if (!ps->visible)
+		return;
+
+	s->alpha = fb->format->has_alpha &&
+		   ps->pixel_blend_mode != DRM_MODE_BLEND_PIXEL_NONE;
+	s->premult = s->alpha && ps->pixel_blend_mode == DRM_MODE_BLEND_PREMULTI;
+
+	addr = drm_fb_dma_get_gem_addr(fb, ps, 0);
+	addr -= src_y * fb->pitches[0] + src_x * fb->format->cpp[0];
+
+	switch (fb->format->format) {
+	case DRM_FORMAT_XBGR8888:
+	case DRM_FORMAT_ABGR8888:
+		cfg0 |= OSD_BLK_MODE_32 | OSD_COLOR_MATRIX_32_ABGR;
+		break;
+	case DRM_FORMAT_RGB565:
+		cfg0 |= OSD_BLK_MODE_16 | OSD_COLOR_MATRIX_16_RGB565;
+		break;
+	default:
+		cfg0 |= OSD_BLK_MODE_32 | OSD_COLOR_MATRIX_32_ARGB;
+		break;
+	}
+
+	s->enable = true;
+	s->cfg_w0 = cfg0;
+	s->cfg_w1 = ((src_x + w - 1) << 16) | src_x;
+	s->cfg_w2 = ((src_y + h - 1) << 16) | src_y;
+	s->cfg_w3 = ((d->x2 - 1) << 16) | d->x1;
+	s->cfg_w4 = ((d->y2 - 1) << 16) | d->y1;
+	s->addr = addr >> 4;
+	s->stride = fb->pitches[0] >> 4;
+	s->scope_h = s->cfg_w3;
+	s->scope_v = s->cfg_w4;
+}
+
+static void t7_plane_atomic_disable(struct drm_plane *plane,
+				    struct drm_atomic_commit *state)
+{
+	struct meson_t7_drm *t7 = to_t7(plane->dev);
+	const struct t7_osd *osd = t7_plane_osd(plane);
+
+	t7->osd_next[osd->id] = (struct t7_osd_state){};
+	t7->osd_staged |= BIT(osd->id);
+}
+
+static const struct drm_plane_helper_funcs t7_plane_helper_funcs = {
+	.atomic_check = t7_plane_atomic_check,
+	.atomic_update = t7_plane_atomic_update,
+	.atomic_disable = t7_plane_atomic_disable,
+};
+
+static const struct drm_plane_funcs t7_plane_funcs = {
+	.update_plane = drm_atomic_helper_update_plane,
+	.disable_plane = drm_atomic_helper_disable_plane,
+	.atomic_create_state = drm_atomic_helper_plane_create_state,
+	.atomic_duplicate_state = drm_atomic_helper_plane_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_plane_destroy_state,
+};
+
+static void t7_encp_set_timing(struct meson_t7_drm *t7,
+			       const struct drm_display_mode *m)
+{
+	u32 hact = m->hdisplay, htot = m->htotal;
+	u32 hfront = m->hsync_start - m->hdisplay;
+	u32 hsync = m->hsync_end - m->hsync_start;
+	u32 vact = m->vdisplay, vtot = m->vtotal;
+	u32 vfront = m->vsync_start - m->vdisplay;
+	u32 vsync = m->vsync_end - m->vsync_start;
+	u32 de_h_end = htot - (hfront - 5);
+	u32 de_h_begin = de_h_end - hact;
+	u32 de_v_end = vtot - (vfront - 1);
+	u32 de_v_begin = de_v_end - vact;
+
+	t7_vpu_write(t7, ENCP_VIDEO_EN, 0);
+	t7_vpu_write(t7, ENCI_VIDEO_EN, 0);
+	t7_vpu_write(t7, VPU_VENC_CTRL, 1);
+
+	t7_vpu_write(t7, ENCP_DVI_HSO_BEGIN, 5);
+	t7_vpu_write(t7, ENCP_DVI_HSO_END, 5 + hsync);
+	t7_vpu_write(t7, ENCP_DVI_VSO_BLINE_EVN, 1);
+	t7_vpu_write(t7, ENCP_DVI_VSO_ELINE_EVN, 1 + vsync);
+	t7_vpu_write(t7, ENCP_DVI_VSO_BEGIN_EVN, 5);
+	t7_vpu_write(t7, ENCP_DVI_VSO_END_EVN, 5);
+	t7_vpu_write(t7, ENCP_DE_H_BEGIN, de_h_begin);
+	t7_vpu_write(t7, ENCP_DE_H_END, de_h_end);
+	t7_vpu_write(t7, ENCP_DE_V_BEGIN_EVEN, de_v_begin);
+	t7_vpu_write(t7, ENCP_DE_V_END_EVEN, de_v_end);
+
+	/* ENCP progressive mode settings, from the vendor kernel. */
+	t7_vpu_write(t7, ENCP_VIDEO_MODE, 0x0040 | BIT(14));
+	t7_vpu_write(t7, ENCP_VIDEO_MODE_ADV, 0x18);
+	t7_vpu_write(t7, ENCP_VIDEO_HAVON_BEGIN, de_h_begin - 2);
+	t7_vpu_write(t7, ENCP_VIDEO_HAVON_END, de_h_end - 3);
+	t7_vpu_write(t7, ENCP_VIDEO_VAVON_BLINE, de_v_begin);
+	t7_vpu_write(t7, ENCP_VIDEO_VAVON_ELINE, de_v_end - 1);
+	t7_vpu_write(t7, ENCP_VIDEO_HSO_BEGIN, 3);
+	t7_vpu_write(t7, ENCP_VIDEO_HSO_END, 3 + hsync);
+	t7_vpu_write(t7, ENCP_VIDEO_VSO_BEGIN, 0);
+	t7_vpu_write(t7, ENCP_VIDEO_VSO_END, 0);
+	t7_vpu_write(t7, ENCP_VIDEO_VSO_BLINE, 1);
+	t7_vpu_write(t7, ENCP_VIDEO_VSO_ELINE, 1 + vsync);
+	t7_vpu_write(t7, ENCP_VIDEO_MAX_PXCNT, htot - 1);
+	t7_vpu_write(t7, ENCP_VIDEO_MAX_LNCNT, vtot - 1);
+
+	t7_venc_route(t7);
+}
+
+static void t7_crtc_atomic_enable(struct drm_crtc *crtc,
+				  struct drm_atomic_commit *state)
+{
+	struct meson_t7_drm *t7 = to_t7(crtc->dev);
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+	struct drm_display_mode *m = &crtc_state->adjusted_mode;
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	u32 hsel, vsel;
+
+	connector = drm_atomic_get_new_connector_for_encoder(state, &t7->encoder);
+	if (drm_WARN_ON(&t7->drm, !connector))
+		return;
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+
+	/*
+	 * Plane registers written after about line 8 of the frame tear
+	 * (measured on the VIM4), so the vsync handler only writes them up
+	 * to line 6, or to the end of the vsync pulse if that is earlier.
+	 */
+	t7->vsync_limit = min_t(u32, 6, 1 + m->vsync_end - m->vsync_start);
+
+	t7_blend_setup(t7, m->hdisplay, m->vdisplay);
+	t7_osd_matrix_set(t7, conn_state->hdmi.is_limited_range);
+
+	t7_vpu_write(t7, ENCP_VIDEO_EN, 0);
+	t7_vpu_write(t7, ENCI_VIDEO_EN, 0);
+	if (meson_t7_hdmi_set_clk(t7, m, conn_state->hdmi.tmds_char_rate))
+		drm_err(&t7->drm, "HDMI clocks failed\n");
+	t7_encp_set_timing(t7, m);
+
+	/* RGB 4:4:4, 8 bpc, from the vendor kernel. */
+	t7_vpu_write(t7, VPU_HDMI_FMT_CTRL, (2 << 2) | BIT(10) | (2 << 22));
+	t7_vpu_write(t7, VPU_HDMI_DITH_CNTL, 0);
+	meson_t7_hdmi_config(t7, m, connector->display_info.is_hdmi);
+	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
+
+	t7_vpu_bits(t7, ENCP_VIDEO_SYNC_MODE, 0, 4, 1);
+
+	hsel = !!(m->flags & DRM_MODE_FLAG_PHSYNC);
+	vsel = !!(m->flags & DRM_MODE_FLAG_PVSYNC);
+	t7_vpu_write(t7, VPU_HDMI_SETTING,
+		     1 | (hsel << 2) | (vsel << 3) | (3 << 16));
+
+	t7_vpu_write(t7, ENCP_VIDEO_EN, 1);
+	if (meson_t7_hdmi_phy_on(t7))
+		drm_err(&t7->drm, "HDMI PHY power on failed\n");
+
+	drm_crtc_vblank_on(crtc);
+}
+
+static void t7_crtc_atomic_disable(struct drm_crtc *crtc,
+				   struct drm_atomic_commit *state)
+{
+	struct meson_t7_drm *t7 = to_t7(crtc->dev);
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	t7->osd_dirty = 0;
+	if (t7->event) {
+		drm_crtc_send_vblank_event(crtc, t7->event);
+		t7->event = NULL;
+	}
+	if (t7->vbl_held) {
+		t7->vbl_held = false;
+		drm_crtc_vblank_put(crtc);
+	}
+	spin_unlock_irq(&crtc->dev->event_lock);
+
+	drm_crtc_vblank_off(crtc);
+
+	t7_osd_disable(t7, &t7_osd1);
+	t7_vpu_write(t7, VPU_HDMI_SETTING, 0);
+	t7_vpu_write(t7, ENCP_VIDEO_EN, 0);
+	meson_t7_hdmi_disable(t7);
+
+	/* Planes are not committed on an inactive CRTC: complete here. */
+	if (crtc_state->event && !crtc_state->active) {
+		spin_lock_irq(&crtc->dev->event_lock);
+		drm_crtc_send_vblank_event(crtc, crtc_state->event);
+		spin_unlock_irq(&crtc->dev->event_lock);
+		crtc_state->event = NULL;
+	}
+}
+
+static void t7_crtc_atomic_flush(struct drm_crtc *crtc,
+				 struct drm_atomic_commit *state)
+{
+	struct meson_t7_drm *t7 = to_t7(crtc->dev);
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+	struct drm_pending_vblank_event *event = crtc_state->event;
+	unsigned int i;
+
+	crtc_state->event = NULL;
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	for (i = 0; i < T7_NUM_OSD; i++)
+		if (t7->osd_staged & BIT(i))
+			t7->osd_pend[i] = t7->osd_next[i];
+	t7->osd_dirty |= t7->osd_staged;
+	t7->osd_staged = 0;
+
+	if (!crtc_state->active || drm_crtc_vblank_get(crtc)) {
+		t7_osd_apply(t7, false);
+		if (event)
+			drm_crtc_send_vblank_event(crtc, event);
+		spin_unlock_irq(&crtc->dev->event_lock);
+		return;
+	}
+
+	if (t7->vbl_held)
+		drm_crtc_vblank_put(crtc);
+	t7->vbl_held = true;
+
+	if (event)
+		t7->event = event;
+	spin_unlock_irq(&crtc->dev->event_lock);
+}
+
+static enum drm_mode_status t7_crtc_mode_valid(struct drm_crtc *crtc,
+					       const struct drm_display_mode *m)
+{
+	if (m->flags & DRM_MODE_FLAG_INTERLACE)
+		return MODE_NO_INTERLACE;
+	if (m->flags & DRM_MODE_FLAG_DBLSCAN)
+		return MODE_NO_DBLESCAN;
+	if (m->flags & DRM_MODE_FLAG_DBLCLK)
+		return MODE_BAD;
+	/* t7_encp_set_timing() needs these minimum front porches. */
+	if (m->hsync_start - m->hdisplay < 6)
+		return MODE_HBLANK_NARROW;
+	if (m->vsync_start - m->vdisplay < 1)
+		return MODE_VBLANK_NARROW;
+
+	return MODE_OK;
+}
+
+static const struct drm_crtc_helper_funcs t7_crtc_helper_funcs = {
+	.mode_valid = t7_crtc_mode_valid,
+	.atomic_enable = t7_crtc_atomic_enable,
+	.atomic_disable = t7_crtc_atomic_disable,
+	.atomic_flush = t7_crtc_atomic_flush,
+};
+
+static int t7_enable_vblank(struct drm_crtc *crtc)
+{
+	struct meson_t7_drm *t7 = to_t7(crtc->dev);
+
+	t7_vpu_write(t7, VENC_INTCTRL, VENC_INTCTRL_ENCP_VSYNC_EN);
+	return 0;
+}
+
+static void t7_disable_vblank(struct drm_crtc *crtc)
+{
+	struct meson_t7_drm *t7 = to_t7(crtc->dev);
+
+	t7_vpu_write(t7, VENC_INTCTRL, 0);
+}
+
+static const struct drm_crtc_funcs t7_crtc_funcs = {
+	.set_config = drm_atomic_helper_set_config,
+	.page_flip = drm_atomic_helper_page_flip,
+	.atomic_create_state = drm_atomic_helper_crtc_create_state,
+	.atomic_duplicate_state = drm_atomic_helper_crtc_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_crtc_destroy_state,
+	.enable_vblank = t7_enable_vblank,
+	.disable_vblank = t7_disable_vblank,
+};
+
+static irqreturn_t t7_vsync_irq(int irq, void *arg)
+{
+	struct meson_t7_drm *t7 = arg;
+	struct drm_crtc *crtc = &t7->crtc;
+	struct drm_pending_vblank_event *event = NULL;
+	bool put = false;
+	u32 line;
+
+	spin_lock(&t7->drm.event_lock);
+	/*
+	 * A late interrupt leaves the planes for the next frame: see
+	 * vsync_limit. A plane is switched on in two frames, fetch first and
+	 * blend next, or its first frame shows garbage.
+	 */
+	line = (t7_vpu_read(t7, VPU_VENCP_STAT) >> 16) & 0x1fff;
+	if (t7->osd_dirty && line <= t7->vsync_limit)
+		t7_osd_apply(t7, true);
+	if (!t7->osd_dirty) {
+		event = t7->event;
+		t7->event = NULL;
+		put = t7->vbl_held;
+		t7->vbl_held = false;
+	}
+	spin_unlock(&t7->drm.event_lock);
+
+	drm_crtc_handle_vblank(crtc);
+
+	if (event || put) {
+		spin_lock(&t7->drm.event_lock);
+		if (event)
+			drm_crtc_send_vblank_event(crtc, event);
+		if (put)
+			drm_crtc_vblank_put(crtc);
+		spin_unlock(&t7->drm.event_lock);
+	}
+
+	return IRQ_HANDLED;
+}
+
+static int t7_connector_get_modes(struct drm_connector *connector)
+{
+	return drm_edid_connector_add_modes(connector);
+}
+
+static int t7_connector_detect_ctx(struct drm_connector *connector,
+				   struct drm_modeset_acquire_ctx *ctx,
+				   bool force)
+{
+	struct meson_t7_drm *t7 = to_t7(connector->dev);
+	enum drm_connector_status status;
+	int ret, idx;
+
+	if (!drm_dev_enter(&t7->drm, &idx))
+		return connector_status_disconnected;
+
+	status = meson_t7_hdmi_hpd(t7) ? connector_status_connected :
+					 connector_status_disconnected;
+	drm_dev_exit(idx);
+
+	/*
+	 * Always run the hotplug helper: a monitor can be replaced within
+	 * the debounce time, with no visible status change.
+	 */
+	ret = drm_atomic_helper_connector_hdmi_hotplug(connector, ctx, status);
+	return ret == -EDEADLK ? ret : status;
+}
+
+static const struct drm_edid *t7_connector_read_edid(struct drm_connector *connector)
+{
+	return meson_t7_hdmi_read_edid(to_t7(connector->dev), connector);
+}
+
+static enum drm_mode_status
+t7_connector_tmds_char_rate_valid(const struct drm_connector *connector,
+				  const struct drm_display_mode *mode,
+				  unsigned long long tmds_rate)
+{
+	return meson_t7_hdmi_clock_valid(to_t7(connector->dev), tmds_rate);
+}
+
+static int t7_write_infoframe(struct drm_connector *connector, u8 bank,
+			      const u8 *buffer, size_t len)
+{
+	if (len > 31)
+		return -EINVAL;
+
+	meson_t7_hdmi_write_infoframe(to_t7(connector->dev), bank, buffer, len);
+	return 0;
+}
+
+static int t7_clear_infoframe(struct drm_connector *connector, u8 bank)
+{
+	meson_t7_hdmi_clear_infoframe(to_t7(connector->dev), bank);
+	return 0;
+}
+
+static int t7_avi_write(struct drm_connector *connector, const u8 *buffer,
+			size_t len)
+{
+	return t7_write_infoframe(connector, T7_INFOFRAME_BANK_AVI, buffer, len);
+}
+
+static int t7_avi_clear(struct drm_connector *connector)
+{
+	return t7_clear_infoframe(connector, T7_INFOFRAME_BANK_AVI);
+}
+
+static int t7_vendor_write(struct drm_connector *connector, const u8 *buffer,
+			   size_t len)
+{
+	return t7_write_infoframe(connector, T7_INFOFRAME_BANK_VENDOR, buffer, len);
+}
+
+static int t7_vendor_clear(struct drm_connector *connector)
+{
+	return t7_clear_infoframe(connector, T7_INFOFRAME_BANK_VENDOR);
+}
+
+static int t7_spd_write(struct drm_connector *connector, const u8 *buffer,
+			size_t len)
+{
+	return t7_write_infoframe(connector, T7_INFOFRAME_BANK_SPD, buffer, len);
+}
+
+static int t7_spd_clear(struct drm_connector *connector)
+{
+	return t7_clear_infoframe(connector, T7_INFOFRAME_BANK_SPD);
+}
+
+static const struct drm_connector_hdmi_funcs t7_connector_hdmi_funcs = {
+	.vendor = "Amlogic",
+	.product = "T7",
+	.supported_hdmi_ver = HDMI_VERSION_1_4,
+	.supported_formats = BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
+	.max_bpc = 8,
+	.tmds_char_rate_valid = t7_connector_tmds_char_rate_valid,
+	.read_edid = t7_connector_read_edid,
+	.avi = {
+		.clear_infoframe = t7_avi_clear,
+		.write_infoframe = t7_avi_write,
+	},
+	.hdmi = {
+		.clear_infoframe = t7_vendor_clear,
+		.write_infoframe = t7_vendor_write,
+	},
+	.spd = {
+		.clear_infoframe = t7_spd_clear,
+		.write_infoframe = t7_spd_write,
+	},
+};
+
+static const struct drm_connector_helper_funcs t7_connector_helper_funcs = {
+	.detect_ctx = t7_connector_detect_ctx,
+	.force_ctx = drm_atomic_helper_connector_hdmi_force_ctx,
+	.get_modes = t7_connector_get_modes,
+	.atomic_check = drm_atomic_helper_connector_hdmi_check,
+	.mode_valid = drm_hdmi_connector_mode_valid,
+};
+
+static struct drm_connector_state *
+t7_connector_create_state(struct drm_connector *connector)
+{
+	struct drm_connector_state *conn_state;
+
+	conn_state = drm_atomic_helper_connector_create_state(connector);
+	if (IS_ERR(conn_state))
+		return conn_state;
+
+	__drm_atomic_helper_connector_hdmi_state_init(conn_state, connector);
+	return conn_state;
+}
+
+static const struct drm_connector_funcs t7_connector_funcs = {
+	.debugfs_init = drm_hdmi_connector_debugfs_init,
+	.fill_modes = drm_helper_probe_single_connector_modes,
+	.atomic_create_state = t7_connector_create_state,
+	.atomic_duplicate_state = drm_atomic_helper_connector_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_connector_destroy_state,
+};
+
+static const struct drm_mode_config_funcs t7_mode_config_funcs = {
+	.fb_create = drm_gem_fb_create,
+	.atomic_check = drm_atomic_helper_check,
+	.atomic_commit = drm_atomic_helper_commit,
+};
+
+/*
+ * As drm_atomic_helper_commit_tail_rpm(): the CRTC, and with it the vsync
+ * interrupt, is on before the planes are committed. The plane registers
+ * are written by the vsync handler, which sends the event when they are
+ * on the screen, so wait for flip_done rather than for one more vblank.
+ */
+static void t7_atomic_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+
+	drm_atomic_helper_commit_modeset_disables(dev, state);
+	drm_atomic_helper_commit_modeset_enables(dev, state);
+	drm_atomic_helper_commit_planes(dev, state,
+					DRM_PLANE_COMMIT_ACTIVE_ONLY);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
+static const struct drm_mode_config_helper_funcs t7_mode_config_helpers = {
+	.atomic_commit_tail = t7_atomic_commit_tail,
+};
+
+DEFINE_DRM_GEM_DMA_FOPS(t7_fops);
+
+static const struct drm_driver t7_drm_driver = {
+	.driver_features = DRIVER_GEM | DRIVER_MODESET | DRIVER_ATOMIC,
+	.fops = &t7_fops,
+	DRM_GEM_DMA_DRIVER_OPS_WITH_DUMB_CREATE(drm_gem_dma_dumb_create),
+	DRM_FBDEV_DMA_DRIVER_OPS,
+	/* Same name as meson-drm: Mesa pairs "meson" with the Mali GPU. */
+	.name = "meson",
+	.desc = "Amlogic T7 VPU",
+	.major = 1,
+	.minor = 0,
+};
+
+static struct drm_plane *t7_plane_create(struct meson_t7_drm *t7,
+					 const struct t7_osd *osd,
+					 enum drm_plane_type type,
+					 unsigned int blend_modes)
+{
+	struct t7_plane *plane;
+	int ret;
+
+	plane = drmm_universal_plane_alloc(&t7->drm, struct t7_plane, base, 1,
+					   &t7_plane_funcs, t7_formats,
+					   ARRAY_SIZE(t7_formats), NULL, type,
+					   osd->id ? "osd2" : "osd1");
+	if (IS_ERR(plane))
+		return ERR_CAST(plane);
+
+	plane->osd = osd;
+	drm_plane_helper_add(&plane->base, &t7_plane_helper_funcs);
+	ret = drm_plane_create_blend_mode_property(&plane->base, blend_modes);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return &plane->base;
+}
+
+static int t7_kms_init(struct meson_t7_drm *t7)
+{
+	struct drm_device *drm = &t7->drm;
+	struct drm_plane *primary;
+	int ret;
+
+	ret = drmm_mode_config_init(drm);
+	if (ret)
+		return ret;
+
+	drm->mode_config.min_width = 64;
+	drm->mode_config.min_height = 64;
+	drm->mode_config.max_width = 4096;
+	drm->mode_config.max_height = 4096;
+	drm->mode_config.funcs = &t7_mode_config_funcs;
+	drm->mode_config.helper_private = &t7_mode_config_helpers;
+
+	primary = t7_plane_create(t7, &t7_osd1, DRM_PLANE_TYPE_PRIMARY,
+				  BIT(DRM_MODE_BLEND_PIXEL_NONE) |
+				  BIT(DRM_MODE_BLEND_PREMULTI));
+	if (IS_ERR(primary))
+		return PTR_ERR(primary);
+
+	ret = drmm_crtc_init_with_planes(drm, &t7->crtc, primary, NULL,
+					 &t7_crtc_funcs, "venc0");
+	if (ret)
+		return ret;
+	drm_crtc_helper_add(&t7->crtc, &t7_crtc_helper_funcs);
+
+	ret = drmm_encoder_init(drm, &t7->encoder, NULL,
+				DRM_MODE_ENCODER_TMDS, "hdmitx");
+	if (ret)
+		return ret;
+	t7->encoder.possible_crtcs = drm_crtc_mask(&t7->crtc);
+
+	drm_connector_helper_add(&t7->connector, &t7_connector_helper_funcs);
+	ret = drmm_connector_hdmi_init(drm, &t7->connector, &t7_connector_funcs,
+				       &t7_connector_hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA, NULL);
+	if (ret)
+		return ret;
+
+	ret = drm_connector_attach_broadcast_rgb_property(&t7->connector);
+	if (ret)
+		return ret;
+	t7->connector.polled = DRM_CONNECTOR_POLL_HPD;
+
+	ret = drm_connector_attach_encoder(&t7->connector, &t7->encoder);
+	if (ret)
+		return ret;
+
+	ret = drm_vblank_init(drm, 1);
+	if (ret)
+		return ret;
+
+	return drm_mode_config_create_initial_state(drm);
+}
+
+static void t7_hpd_work(struct work_struct *work)
+{
+	struct meson_t7_drm *t7 = container_of(to_delayed_work(work),
+					       struct meson_t7_drm, hpd_work);
+	int idx;
+
+	if (!drm_dev_enter(&t7->drm, &idx))
+		return;
+
+	drm_connector_helper_hpd_irq_event(&t7->connector);
+	drm_dev_exit(idx);
+}
+
+static irqreturn_t t7_hpd_irq(int irq, void *arg)
+{
+	struct meson_t7_drm *t7 = arg;
+
+	if (!meson_t7_hdmi_hpd_irq_status(t7))
+		return IRQ_NONE;
+
+	/*
+	 * HDMITX_TOP_HPD_FILTER removes glitches of a few microseconds only.
+	 * The HPD line can toggle for a few hundred milliseconds while a
+	 * plug is inserted, so read the EDID when it is stable.
+	 */
+	mod_delayed_work(system_dfl_wq, &t7->hpd_work, msecs_to_jiffies(500));
+	return IRQ_HANDLED;
+}
+
+static const char * const t7_clks[] = {
+	"vpu_intr", "hdmitx_apb", "vpu", "vapb",
+	"hdmitx_sys", "hdmitx_prif", "hdmitx_200m",
+};
+
+static void t7_hw_init(struct meson_t7_drm *t7)
+{
+	t7_vpp_init(t7);
+	meson_t7_hdmi_init(t7);
+}
+
+static int t7_hdmitx_regs_init(struct platform_device *pdev,
+			       struct meson_t7_drm *t7)
+{
+	struct device *dev = &pdev->dev;
+	void __iomem *top, *cor;
+	struct device_node *np;
+
+	np = of_parse_phandle(dev->of_node, "amlogic,secure-monitor", 0);
+	if (!np)
+		return dev_err_probe(dev, -ENODEV, "no secure monitor\n");
+
+	t7->sm = meson_sm_get(np);
+	of_node_put(np);
+	if (!t7->sm)
+		return -EPROBE_DEFER;
+
+	top = devm_platform_ioremap_resource_byname(pdev, "hdmitx_top");
+	if (IS_ERR(top))
+		return PTR_ERR(top);
+
+	cor = devm_platform_ioremap_resource_byname(pdev, "hdmitx_cor");
+	if (IS_ERR(cor))
+		return PTR_ERR(cor);
+
+	return meson_t7_hdmi_regmaps_init(t7, top, cor);
+}
+
+static void t7_rpm_put(void *data)
+{
+	pm_runtime_put_sync(data);
+}
+
+static const char * const t7_pd_names[] = { "vpu", "vi_clk1", "vi_clk2" };
+
+static int t7_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct dev_pm_domain_attach_data pd_data = {
+		.pd_names = t7_pd_names,
+		.num_pd_names = ARRAY_SIZE(t7_pd_names),
+		.pd_flags = PD_FLAG_DEV_LINK_ON,
+	};
+	struct dev_pm_domain_list *pd_list;
+	struct clk *clk;
+	struct meson_t7_drm *t7;
+	unsigned int i;
+	int ret;
+
+	t7 = devm_drm_dev_alloc(dev, &t7_drm_driver, struct meson_t7_drm, drm);
+	if (IS_ERR(t7))
+		return PTR_ERR(t7);
+	t7->dev = dev;
+	platform_set_drvdata(pdev, t7);
+
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(36));
+	if (ret)
+		return dev_err_probe(dev, ret, "DMA mask\n");
+
+	ret = drmm_mutex_init(&t7->drm, &t7->tx_lock);
+	if (ret)
+		return ret;
+
+	t7->vpu = devm_platform_ioremap_resource_byname(pdev, "vpu");
+	if (IS_ERR(t7->vpu))
+		return PTR_ERR(t7->vpu);
+
+	t7->phy = devm_phy_get(dev, NULL);
+	if (IS_ERR(t7->phy))
+		return dev_err_probe(dev, PTR_ERR(t7->phy), "HDMI PHY\n");
+
+	t7->sysctrl = syscon_regmap_lookup_by_phandle(dev->of_node,
+						      "amlogic,sysctrl");
+	if (IS_ERR(t7->sysctrl))
+		return dev_err_probe(dev, PTR_ERR(t7->sysctrl),
+				     "system controller\n");
+
+	ret = t7_hdmitx_regs_init(pdev, t7);
+	if (ret)
+		return ret;
+
+	t7->vsync_irq = platform_get_irq_byname(pdev, "vsync");
+	if (t7->vsync_irq < 0)
+		return t7->vsync_irq;
+
+	t7->hpd_irq = platform_get_irq_byname(pdev, "hpd");
+	if (t7->hpd_irq < 0)
+		return t7->hpd_irq;
+
+	ret = devm_pm_domain_attach_list(dev, &pd_data, &pd_list);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "power domains\n");
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	/*
+	 * The VPU and HDMI TX state is not saved, so the power domains stay
+	 * on while the driver is bound. Runtime PM only powers them on
+	 * through the device links of PD_FLAG_DEV_LINK_ON.
+	 */
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, t7_rpm_put, dev);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < ARRAY_SIZE(t7_clks); i++) {
+		clk = devm_clk_get_enabled(dev, t7_clks[i]);
+		if (IS_ERR(clk))
+			return dev_err_probe(dev, PTR_ERR(clk), "clock %s\n", t7_clks[i]);
+	}
+
+	t7->hdmi_pll = devm_clk_get(dev, "hdmi_pll");
+	if (IS_ERR(t7->hdmi_pll))
+		return dev_err_probe(dev, PTR_ERR(t7->hdmi_pll), "HDMI PLL\n");
+
+	t7->vclk = devm_clk_get(dev, "vclk");
+	if (IS_ERR(t7->vclk))
+		return dev_err_probe(dev, PTR_ERR(t7->vclk), "video clock\n");
+
+	t7->vid_clks[0].id = "cts_encp";
+	t7->vid_clks[1].id = "cts_encl";
+	t7->vid_clks[2].id = "hdmi_tx";
+	t7->vid_clks[3].id = "hdmi_tx_fe";
+	t7->vid_clks[4].id = "hdmi_tx_pnx";
+	ret = devm_clk_bulk_get(dev, T7_NUM_VID_CLKS, t7->vid_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "video clocks\n");
+
+	t7_hw_init(t7);
+
+	ret = t7_kms_init(t7);
+	if (ret)
+		return ret;
+
+	ret = devm_request_irq(dev, t7->vsync_irq, t7_vsync_irq, 0,
+			       "meson-t7-vsync", t7);
+	if (ret)
+		return ret;
+
+	drmm_kms_helper_poll_init(&t7->drm);
+
+	ret = devm_delayed_work_autocancel(dev, &t7->hpd_work, t7_hpd_work);
+	if (ret)
+		return ret;
+
+	ret = devm_request_threaded_irq(dev, t7->hpd_irq, NULL, t7_hpd_irq,
+					IRQF_ONESHOT, "meson-t7-hpd", t7);
+	if (ret)
+		return ret;
+
+	ret = drm_dev_register(&t7->drm, 0);
+	if (ret)
+		return ret;
+
+	drm_client_setup(&t7->drm, NULL);
+	return 0;
+}
+
+static void t7_remove(struct platform_device *pdev)
+{
+	struct meson_t7_drm *t7 = platform_get_drvdata(pdev);
+
+	drm_dev_unplug(&t7->drm);
+	drm_atomic_helper_shutdown(&t7->drm);
+}
+
+static void t7_shutdown(struct platform_device *pdev)
+{
+	struct meson_t7_drm *t7 = platform_get_drvdata(pdev);
+
+	drm_atomic_helper_shutdown(&t7->drm);
+}
+
+static int t7_pm_suspend(struct device *dev)
+{
+	struct meson_t7_drm *t7 = dev_get_drvdata(dev);
+	int ret;
+
+	disable_irq(t7->hpd_irq);
+	cancel_delayed_work_sync(&t7->hpd_work);
+
+	ret = drm_mode_config_helper_suspend(&t7->drm);
+	if (ret)
+		enable_irq(t7->hpd_irq);
+
+	return ret;
+}
+
+static int t7_pm_resume(struct device *dev)
+{
+	struct meson_t7_drm *t7 = dev_get_drvdata(dev);
+	int ret;
+
+	/* The VPU and HDMI TX lose their state in system suspend. */
+	t7_hw_init(t7);
+	enable_irq(t7->hpd_irq);
+
+	ret = drm_mode_config_helper_resume(&t7->drm);
+
+	/* A monitor can be changed while the system sleeps. */
+	mod_delayed_work(system_dfl_wq, &t7->hpd_work, 0);
+
+	return ret;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(t7_pm_ops, t7_pm_suspend, t7_pm_resume);
+
+static const struct of_device_id t7_of_match[] = {
+	{ .compatible = "amlogic,t7-vpu-hdmi" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, t7_of_match);
+
+static struct platform_driver t7_platform_driver = {
+	.probe = t7_probe,
+	.remove = t7_remove,
+	.shutdown = t7_shutdown,
+	.driver = {
+		.name = "meson-t7-drm",
+		.of_match_table = t7_of_match,
+		.pm = pm_sleep_ptr(&t7_pm_ops),
+	},
+};
+module_platform_driver(t7_platform_driver);
+
+MODULE_AUTHOR("Lucas Tanure <tanure@linux.com>");
+MODULE_DESCRIPTION("Amlogic T7 VPU and HDMI TX DRM driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/gpu/drm/meson/meson_t7_hdmi.c b/drivers/gpu/drm/meson/meson_t7_hdmi.c
new file mode 100644
index 000000000000..e9eeb4c0f420
--- /dev/null
+++ b/drivers/gpu/drm/meson/meson_t7_hdmi.c
@@ -0,0 +1,454 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/math.h>
+#include <linux/mutex.h>
+#include <linux/phy/phy.h>
+#include <linux/regmap.h>
+
+#include <drm/drm_edid.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_print.h>
+
+#include "meson_t7.h"
+
+#define T7_TMDS_MIN_HZ		25000000ULL
+#define T7_TMDS_MAX_HZ		165000000ULL
+#define T7_VID_PLL_DIV		5
+
+/*
+ * The video path is 12 bits per component. VP_INPUT_MASK drops low bits
+ * of each component: 2 drops 4 bits, for 8-bit input.
+ */
+#define VP_INPUT_MASK_CR		GENMASK(5, 4)
+#define VP_INPUT_MASK_CB		GENMASK(3, 2)
+#define VP_INPUT_MASK_Y			GENMASK(1, 0)
+#define VP_INPUT_MASK_8BIT		2
+
+/* VP_OUTPUT_MAPPING selects the input component of each output. */
+#define VP_OUTPUT_MAP_CR		GENMASK(11, 9)
+#define VP_OUTPUT_MAP_CB		GENMASK(8, 6)
+#define VP_OUTPUT_MAP_Y			GENMASK(5, 3)
+#define VP_MAP_Y			0
+#define VP_MAP_CB			1
+#define VP_MAP_CR			2
+
+#define DDC_STATUS_BUSY			BIT(4)
+#define LM_DDC_SEL_EDID			0x80
+#define DDC_ADDR_EDID			0xa0
+#define DDC_CMD_EDID_READ		0x04
+#define DDC_CMD_CLEAR_FIFO		0x09
+
+#define TPI_INFO_EN_ALL			0xe0
+#define TEST_TXCTRL_HDMI		BIT(1)
+
+/* All nine interrupt sources of HDMITX_TOP_INTR_STAT. */
+#define HDMITX_TOP_INTR_ALL		GENMASK(8, 0)
+
+/* Filter out HPD and RX sense glitches (vendor U-Boot values). */
+#define T7_HPD_FILTER	(FIELD_PREP(HDMITX_TOP_HPD_FILTER_RXSENSE_GLITCH, 8) | \
+			 FIELD_PREP(HDMITX_TOP_HPD_FILTER_HPD_GLITCH, 7))
+
+/*
+ * Most register values below come from the Amlogic vendor kernel. Their
+ * fields are not documented beyond the register names.
+ */
+
+/* Only the TOP registers that the driver uses. */
+static const struct regmap_range t7_top_ranges[] = {
+	regmap_reg_range(HDMITX_TOP_SW_RESET, HDMITX_TOP_BIST_CNTL),
+	regmap_reg_range(HDMITX_TOP_TMDS_CLK_PTTN_01,
+			 HDMITX_TOP_TMDS_CLK_PTTN_CNTL),
+	regmap_reg_range(HDMITX_TOP_STAT0, HDMITX_TOP_STAT0),
+	regmap_reg_range(HDMITX_TOP_INFILTER, HDMITX_TOP_INFILTER),
+	regmap_reg_range(HDMITX_TOP_HS_INTR_CNTL, HDMITX_TOP_HS_INTR_CNTL),
+	regmap_reg_range(HDMITX_TOP_HV_ACTIVE, HDMITX_TOP_HV_ACTIVE),
+	regmap_reg_range(HDMITX_TOP_I2C_BUSY_CNT_MAX,
+			 HDMITX_TOP_I2C_BUSY_CNT_MAX),
+	regmap_reg_range(HDMITX_TOP_SEC_VIDEO_OVR, HDMITX_TOP_HDCP22_MIN_SIZE),
+};
+
+static const struct regmap_access_table t7_top_access = {
+	.yes_ranges = t7_top_ranges,
+	.n_yes_ranges = ARRAY_SIZE(t7_top_ranges),
+};
+
+static const struct regmap_config t7_top_regmap_config = {
+	.name = "hdmitx_top",
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.rd_table = &t7_top_access,
+	.wr_table = &t7_top_access,
+	.max_register = HDMITX_TOP_HDCP22_MIN_SIZE,
+};
+
+static const struct regmap_range t7_cor_ranges[] = {
+	regmap_reg_range(INTR3_MASK_IVCTX, INTR3_MASK_IVCTX),
+	regmap_reg_range(DDC_ADDR_IVCTX, DDC_DATA_AON_IVCTX),
+	regmap_reg_range(AON_CYP_CTL_IVCTX, AON_CYP_CTL_IVCTX),
+	regmap_reg_range(SOC_FUNC_SEL_IVCTX, SOC_FUNC_SEL_IVCTX),
+	regmap_reg_range(CLKPWD_IVCTX, CLKPWD_IVCTX),
+	regmap_reg_range(PWD_SRST_IVCTX, PWD_SRST_IVCTX),
+	regmap_reg_range(PCLK2TMDS_MISC0_IVCTX, PCLK2TMDS_MISC1_IVCTX),
+	regmap_reg_range(CLK_DIV_CNTRL_IVCTX, CLK_DIV_CNTRL_IVCTX),
+	regmap_reg_range(HDCP_CTRL_IVCTX, HDCP_CTRL_IVCTX),
+	regmap_reg_range(CLKRATIO_IVCTX, P2T_CTRL_IVCTX),
+	regmap_reg_range(HBLANK_REKEY_CONTROL_IVCTX, HBLANK_REKEY_CONTROL_IVCTX),
+	regmap_reg_range(FRL_LINK_RATE_CONFIG_IVCTX, FRL_LINK_RATE_CONFIG_IVCTX),
+	regmap_reg_range(LM_DDC_IVCTX, LM_DDC_IVCTX),
+	regmap_reg_range(TEST_TXCTRL_IVCTX, TEST_TXCTRL_IVCTX),
+	regmap_reg_range(SW_RST_IVCTX, SW_RST_IVCTX),
+	regmap_reg_range(TPI_SC_IVCTX, TPI_SC_IVCTX),
+	regmap_reg_range(TPI_INFO_FSEL_IVCTX, TPI_INFO_EN_IVCTX),
+	regmap_reg_range(GCP_CNTL_IVCTX, GCP_CNTL_IVCTX),
+	regmap_reg_range(GCP_AUTO_GEN_IVCTX, GCP_AUTO_GEN_IVCTX),
+	regmap_reg_range(VTEM_CTRL_IVCTX, VTEM_CTRL_IVCTX),
+	regmap_reg_range(HDCP2X_TX_SRST_IVCTX, HDCP2X_TX_SRST_IVCTX),
+	regmap_reg_range(SCRCTL_IVCTX, SCRCTL_IVCTX),
+	regmap_reg_range(VP_INPUT_MASK_IVCTX, VP_INPUT_MASK_IVCTX),
+	regmap_reg_range(VP_OUTPUT_MAPPING_IVCTX, VP_OUTPUT_MASK_IVCTX),
+	regmap_reg_range(VP_CMS_CSC0_MULTI_CSC_CONFIG_IVCTX,
+			 VP_CMS_CSC0_MULTI_CSC_CONFIG_IVCTX + 1),
+	regmap_reg_range(VP_CMS_CSC1_MULTI_CSC_CONFIG_IVCTX,
+			 VP_CMS_CSC1_MULTI_CSC_CONFIG_IVCTX + 1),
+};
+
+static const struct regmap_access_table t7_cor_access = {
+	.yes_ranges = t7_cor_ranges,
+	.n_yes_ranges = ARRAY_SIZE(t7_cor_ranges),
+};
+
+static const struct regmap_config t7_cor_regmap_config = {
+	.name = "hdmitx_cor",
+	.reg_bits = 32,
+	.val_bits = 8,
+	.reg_stride = 1,
+	.rd_table = &t7_cor_access,
+	.wr_table = &t7_cor_access,
+	.max_register = VP_CMS_CSC1_MULTI_CSC_CONFIG_IVCTX + 1,
+};
+
+int meson_t7_hdmi_regmaps_init(struct meson_t7_drm *t7, void __iomem *top,
+			       void __iomem *cor)
+{
+	t7->top = devm_regmap_init_mmio(t7->dev, top, &t7_top_regmap_config);
+	if (IS_ERR(t7->top))
+		return PTR_ERR(t7->top);
+
+	t7->cor = devm_regmap_init_mmio(t7->dev, cor, &t7_cor_regmap_config);
+	return PTR_ERR_OR_ZERO(t7->cor);
+}
+
+static u32 top_rd(struct meson_t7_drm *t7, u32 reg)
+{
+	unsigned int val = 0;
+
+	regmap_read(t7->top, reg, &val);
+	return val;
+}
+
+static void top_wr(struct meson_t7_drm *t7, u32 reg, u32 val)
+{
+	regmap_write(t7->top, reg, val);
+}
+
+static u8 cor_rd(struct meson_t7_drm *t7, u32 reg)
+{
+	unsigned int val = 0;
+
+	regmap_read(t7->cor, reg, &val);
+	return val;
+}
+
+static void cor_wr(struct meson_t7_drm *t7, u32 reg, u8 val)
+{
+	regmap_write(t7->cor, reg, val);
+}
+
+static void cor_bits(struct meson_t7_drm *t7, u32 reg, u8 val, u32 shift,
+		     u32 width)
+{
+	u8 mask = GENMASK(shift + width - 1, shift);
+
+	regmap_write_bits(t7->cor, reg, mask, (val << shift) & mask);
+}
+
+static void t7_hdmi_hwp_init(struct meson_t7_drm *t7)
+{
+	top_wr(t7, HDMITX_TOP_SW_RESET, 0);
+	cor_wr(t7, INTR3_MASK_IVCTX, 0xff);
+	top_wr(t7, HDMITX_TOP_CLK_CNTL,
+	       HDMITX_TOP_CLK_AUD_MCLK_SPDIF | HDMITX_TOP_CLK_I2S_EN |
+	       HDMITX_TOP_CLK_TMDS_EN | HDMITX_TOP_CLK_PIXEL_EN);
+	top_wr(t7, HDMITX_TOP_INTR_MASKN,
+	       HDMITX_TOP_INTR_HPD_RISE | HDMITX_TOP_INTR_HPD_FALL);
+	top_wr(t7, HDMITX_TOP_INFILTER,
+	       FIELD_PREP(HDMITX_TOP_INFILTER_DDC_CLK_DIV, 1));
+
+	cor_wr(t7, AON_CYP_CTL_IVCTX, 2);
+	cor_bits(t7, PCLK2TMDS_MISC0_IVCTX, 0, 0, 2);
+	cor_bits(t7, HBLANK_REKEY_CONTROL_IVCTX, 1, 6, 1);
+	cor_bits(t7, GCP_CNTL_IVCTX, 1, 0, 1);
+	cor_bits(t7, GCP_AUTO_GEN_IVCTX, 2, 2, 2);
+	cor_bits(t7, TPI_SC_IVCTX, 0, 3, 1);
+	cor_bits(t7, TPI_SC_IVCTX, 1, 7, 1);
+}
+
+int meson_t7_hdmi_set_clk(struct meson_t7_drm *t7,
+			  const struct drm_display_mode *mode,
+			  unsigned long long tmds_rate)
+{
+	unsigned long pixel = mode->clock * 1000UL;
+	unsigned long pll = tmds_rate * T7_VID_PLL_DIV;
+	int ret;
+
+	mutex_lock(&t7->tx_lock);
+	t7_hdmi_hwp_init(t7);
+	mutex_unlock(&t7->tx_lock);
+
+	if (t7->vid_clks_on) {
+		clk_bulk_disable_unprepare(T7_NUM_VID_CLKS, t7->vid_clks);
+		t7->vid_clks_on = false;
+	}
+
+	ret = clk_set_rate(t7->hdmi_pll, pll);
+	if (ret)
+		return ret;
+
+	ret = clk_set_rate(t7->vclk, pixel);
+	if (ret)
+		return ret;
+
+	ret = clk_bulk_prepare_enable(T7_NUM_VID_CLKS, t7->vid_clks);
+	if (ret)
+		return ret;
+	t7->vid_clks_on = true;
+
+	drm_dbg(&t7->drm, "HDMI PLL %lu Hz, video clock %lu Hz\n",
+		clk_get_rate(t7->hdmi_pll), clk_get_rate(t7->vclk));
+	return 0;
+}
+
+static void t7_cor_pulse(struct meson_t7_drm *t7, u32 reg, u32 bit)
+{
+	cor_bits(t7, reg, 1, bit, 1);
+	cor_bits(t7, reg, 0, bit, 1);
+}
+
+/*
+ * The order and the values of this sequence follow the T7 HDMI TX code of
+ * the Amlogic vendor U-Boot (hdmitx21), for RGB 4:4:4 at 8 bpc.
+ */
+void meson_t7_hdmi_config(struct meson_t7_drm *t7,
+			  const struct drm_display_mode *mode, bool is_hdmi)
+{
+	u32 map = FIELD_PREP(VP_OUTPUT_MAP_CR, VP_MAP_CR) |
+		  FIELD_PREP(VP_OUTPUT_MAP_CB, VP_MAP_CB) |
+		  FIELD_PREP(VP_OUTPUT_MAP_Y, VP_MAP_Y);
+
+	mutex_lock(&t7->tx_lock);
+
+	cor_bits(t7, GCP_CNTL_IVCTX, 0, 0, 1);
+
+	top_wr(t7, HDMITX_TOP_I2C_BUSY_CNT_MAX, 30);
+	top_wr(t7, HDMITX_TOP_HDCP14_MIN_SIZE,
+	       BIT(31) | (240 << 16) | BIT(15) | 640);
+	top_wr(t7, HDMITX_TOP_HDCP22_MIN_SIZE,
+	       BIT(31) | (1080 << 16) | BIT(15) | 1920);
+
+	t7_cor_pulse(t7, PWD_SRST_IVCTX, 0);
+	t7_cor_pulse(t7, HDCP_CTRL_IVCTX, 2);
+	t7_cor_pulse(t7, AON_CYP_CTL_IVCTX, 3);
+	t7_cor_pulse(t7, HDCP2X_TX_SRST_IVCTX, 5);
+	cor_bits(t7, PCLK2TMDS_MISC1_IVCTX, 0, 4, 1);
+
+	top_wr(t7, HDMITX_TOP_SW_RESET, 0);
+	top_wr(t7, HDMITX_TOP_TMDS_CLK_PTTN_01, 0x001f001f);
+	top_wr(t7, HDMITX_TOP_TMDS_CLK_PTTN_23, 0x001f001f);
+	top_wr(t7, HDMITX_TOP_TMDS_CLK_PTTN_CNTL, 1);
+	top_wr(t7, HDMITX_TOP_BIST_CNTL, BIT(12));
+	top_wr(t7, HDMITX_TOP_HPD_FILTER, T7_HPD_FILTER);
+
+	cor_wr(t7, P2T_CTRL_IVCTX, 0);
+	cor_wr(t7, SCRCTL_IVCTX, BIT(5));
+	cor_bits(t7, FRL_LINK_RATE_CONFIG_IVCTX, 0, 0, 4);
+	cor_wr(t7, SW_RST_IVCTX, 0);
+	cor_wr(t7, CLK_DIV_CNTRL_IVCTX, 1);
+	cor_wr(t7, CLKPWD_IVCTX, 0xf4);
+	cor_wr(t7, SOC_FUNC_SEL_IVCTX, 1);
+	cor_wr(t7, TEST_TXCTRL_IVCTX, TEST_TXCTRL_HDMI);
+	cor_wr(t7, CLKRATIO_IVCTX, 0x8a);
+
+	cor_wr(t7, VP_CMS_CSC0_MULTI_CSC_CONFIG_IVCTX, 0x00);
+	cor_wr(t7, VP_CMS_CSC0_MULTI_CSC_CONFIG_IVCTX + 1, 0x08);
+	cor_wr(t7, VP_CMS_CSC1_MULTI_CSC_CONFIG_IVCTX, 0x00);
+	cor_wr(t7, VP_CMS_CSC1_MULTI_CSC_CONFIG_IVCTX + 1, 0x08);
+
+	cor_wr(t7, VP_INPUT_MASK_IVCTX,
+	       FIELD_PREP(VP_INPUT_MASK_CR, VP_INPUT_MASK_8BIT) |
+	       FIELD_PREP(VP_INPUT_MASK_CB, VP_INPUT_MASK_8BIT) |
+	       FIELD_PREP(VP_INPUT_MASK_Y, VP_INPUT_MASK_8BIT));
+	cor_wr(t7, VP_OUTPUT_MAPPING_IVCTX, map & 0xff);
+	cor_wr(t7, VP_OUTPUT_MAPPING_IVCTX + 1, map >> 8);
+	cor_wr(t7, VP_OUTPUT_MASK_IVCTX, 0);
+	cor_wr(t7, VTEM_CTRL_IVCTX, 0x04);
+
+	top_wr(t7, HDMITX_TOP_HS_INTR_CNTL, 0x10);
+	top_wr(t7, HDMITX_TOP_SEC_VIDEO_OVR,
+	       (0xef << 22) | (0xcd << 12) | (0xab << 2));
+	top_wr(t7, HDMITX_TOP_HDCP14_MIN_SIZE, 0);
+	top_wr(t7, HDMITX_TOP_HDCP22_MIN_SIZE, 0);
+	top_wr(t7, HDMITX_TOP_HV_ACTIVE,
+	       (mode->vdisplay << 16) | mode->hdisplay);
+
+	cor_bits(t7, PWD_SRST_IVCTX, 3, 1, 2);
+	cor_bits(t7, PWD_SRST_IVCTX, 0, 1, 2);
+
+	cor_bits(t7, TPI_SC_IVCTX, is_hdmi, 0, 1);
+
+	mutex_unlock(&t7->tx_lock);
+}
+
+void meson_t7_hdmi_write_infoframe(struct meson_t7_drm *t7, u8 bank,
+				   const u8 *buf, size_t len)
+{
+	unsigned int i;
+
+	mutex_lock(&t7->tx_lock);
+	cor_wr(t7, TPI_INFO_FSEL_IVCTX, bank);
+	for (i = 0; i < 31; i++)
+		cor_wr(t7, TPI_INFO_B0_IVCTX + i, i < len ? buf[i] : 0);
+	cor_wr(t7, TPI_INFO_EN_IVCTX, TPI_INFO_EN_ALL);
+	mutex_unlock(&t7->tx_lock);
+}
+
+void meson_t7_hdmi_clear_infoframe(struct meson_t7_drm *t7, u8 bank)
+{
+	mutex_lock(&t7->tx_lock);
+	cor_wr(t7, TPI_INFO_FSEL_IVCTX, bank);
+	cor_wr(t7, TPI_INFO_EN_IVCTX, 0);
+	mutex_unlock(&t7->tx_lock);
+}
+
+int meson_t7_hdmi_phy_on(struct meson_t7_drm *t7)
+{
+	return phy_power_on(t7->phy);
+}
+
+void meson_t7_hdmi_disable(struct meson_t7_drm *t7)
+{
+	phy_power_off(t7->phy);
+	if (t7->vid_clks_on) {
+		clk_bulk_disable_unprepare(T7_NUM_VID_CLKS, t7->vid_clks);
+		t7->vid_clks_on = false;
+	}
+}
+
+enum drm_mode_status meson_t7_hdmi_clock_valid(struct meson_t7_drm *t7,
+					       unsigned long long tmds_rate)
+{
+	unsigned long pll;
+	long rate;
+
+	if (tmds_rate < T7_TMDS_MIN_HZ || tmds_rate > T7_TMDS_MAX_HZ)
+		return MODE_CLOCK_RANGE;
+
+	/* The HDMI PLL must make the rate within 0.5%. */
+	pll = tmds_rate * T7_VID_PLL_DIV;
+	rate = clk_round_rate(t7->hdmi_pll, pll);
+	if (rate <= 0 || abs_diff((unsigned long)rate, pll) > pll / 200)
+		return MODE_CLOCK_RANGE;
+
+	return MODE_OK;
+}
+
+bool meson_t7_hdmi_hpd(struct meson_t7_drm *t7)
+{
+	return top_rd(t7, HDMITX_TOP_STAT0) & HDMITX_TOP_STAT0_HPD;
+}
+
+/* Wait for the DDC engine to start, then to finish the transfer. */
+static int t7_ddc_wait(struct meson_t7_drm *t7)
+{
+	unsigned int st;
+
+	/*
+	 * A short transfer can end before the first read, so a timeout
+	 * while waiting for the start is not an error.
+	 */
+	regmap_read_poll_timeout(t7->cor, DDC_STATUS_IVCTX, st,
+				 st & DDC_STATUS_BUSY, 20, 4000);
+	return regmap_read_poll_timeout(t7->cor, DDC_STATUS_IVCTX, st,
+					!(st & DDC_STATUS_BUSY), 50, 100000);
+}
+
+static int t7_read_edid_block(void *data, u8 *buf, unsigned int block,
+			      size_t len)
+{
+	struct meson_t7_drm *t7 = data;
+	unsigned int start = block * EDID_LENGTH;
+	unsigned int off, i;
+	int ret = 0;
+
+	mutex_lock(&t7->tx_lock);
+
+	cor_wr(t7, LM_DDC_IVCTX, LM_DDC_SEL_EDID);
+	cor_wr(t7, DDC_CMD_IVCTX, DDC_CMD_CLEAR_FIFO);
+	cor_wr(t7, DDC_ADDR_IVCTX, DDC_ADDR_EDID);
+	cor_wr(t7, DDC_SEGM_IVCTX, start >> 8);
+
+	for (off = 0; off < len; off += 8) {
+		unsigned int pos = start + off;
+
+		cor_wr(t7, DDC_OFFSET_IVCTX, pos & 0xff);
+		cor_wr(t7, DDC_DIN_CNT1_IVCTX, 8);
+		cor_wr(t7, DDC_DIN_CNT2_IVCTX, 0);
+		cor_wr(t7, DDC_CMD_IVCTX, DDC_CMD_EDID_READ);
+
+		ret = t7_ddc_wait(t7);
+		if (ret)
+			break;
+
+		for (i = 0; i < 8 && off + i < len; i++)
+			buf[off + i] = cor_rd(t7, DDC_DATA_AON_IVCTX);
+	}
+
+	mutex_unlock(&t7->tx_lock);
+	return ret;
+}
+
+const struct drm_edid *meson_t7_hdmi_read_edid(struct meson_t7_drm *t7,
+					       struct drm_connector *connector)
+{
+	return drm_edid_read_custom(connector, t7_read_edid_block, t7);
+}
+
+void meson_t7_hdmi_init(struct meson_t7_drm *t7)
+{
+	mutex_lock(&t7->tx_lock);
+	t7_hdmi_hwp_init(t7);
+	top_wr(t7, HDMITX_TOP_HPD_FILTER, T7_HPD_FILTER);
+	/*
+	 * Clear stale interrupts only here: a modeset must not drop a hot
+	 * plug event that is still pending.
+	 */
+	top_wr(t7, HDMITX_TOP_INTR_STAT_CLR, HDMITX_TOP_INTR_ALL);
+	mutex_unlock(&t7->tx_lock);
+}
+
+u32 meson_t7_hdmi_hpd_irq_status(struct meson_t7_drm *t7)
+{
+	u32 st;
+
+	mutex_lock(&t7->tx_lock);
+	st = top_rd(t7, HDMITX_TOP_INTR_STAT) &
+	     (HDMITX_TOP_INTR_HPD_RISE | HDMITX_TOP_INTR_HPD_FALL);
+	if (st)
+		top_wr(t7, HDMITX_TOP_INTR_STAT_CLR, st);
+	mutex_unlock(&t7->tx_lock);
+
+	return st;
+}
-- 
2.56.1

