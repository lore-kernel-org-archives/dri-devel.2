Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DB4606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:30 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BD8210F4A1;
	Tue, 29 Dec 2026 10:20:23 +0000 (UTC)
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBFE110E1E5
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:52:38 +0000 (UTC)
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:52:19 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <khilman@baylibre.com>, <jbrunet@baylibre.com>,
 <martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v3 4/6] drm/meson: cvbs: switch to PHY consumer API
Date: Tue, 29 Dec 2026 08:50:37 +0000
Message-ID: <20261229-cvbs-community-v3-4-04e920cf14ea@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VPU driver currently hardcodes the initialization, power-on and
power-off sequences for the CVBS DAC by directly writing to the
HHI_VDAC_CNTL registers. As the CVBS DAC is a separate hardware block
it can be modelled as a PHY, which allows de-coupling the VPU driver
from the HHI register area (at least for this part of the
implementation).

Switch the CVBS encoder to the generic PHY consumer API so that all
SoC-specific VDAC register handling is moved into the dedicated
phy-meson-cvbs-dac driver.

The PHY is initialized once when the bridge is attached and exited
when it is detached, while power_on/power_off are called for each
enable/disable cycle. This matches the lifecycle of the CVBS DAC,
which only needs its reserved bits cleared once but must be powered
up for each display session.

The VDAC is now disabled by the PHY driver's power_off callback
instead of being directly written by meson_venc_init(). This is
part of the de-coupling effort.

For backwards compatibility with old .dtbs that don't have a CVBS DAC
PHY node, dynamically register a platform device (which creates a
lookup entry to compensate for the missing .dtb entry) so the PHY
driver can be probed via its platform_device_id table. If the PHY
cannot be obtained, CVBS support is disabled but the rest of the DRM
driver continues to work.

Make DRM_MESON select the PHY driver and depend on HAS_IOMEM so the
PHY provider cannot be missing from a valid configuration, which would
otherwise leave the VPU driver deferring indefinitely.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 drivers/gpu/drm/meson/Kconfig              |   2 +
 drivers/gpu/drm/meson/meson_encoder_cvbs.c | 233 ++++++++++++++++++++++++-----
 drivers/gpu/drm/meson/meson_venc.c         |  13 --
 3 files changed, 199 insertions(+), 49 deletions(-)

diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
index 417f79829cf8f..801a3fc448e9b 100644
--- a/drivers/gpu/drm/meson/Kconfig
+++ b/drivers/gpu/drm/meson/Kconfig
@@ -3,6 +3,7 @@ config DRM_MESON
 	tristate "DRM Support for Amlogic Meson Display Controller"
 	depends on DRM && OF && (ARM || ARM64 || COMPILE_TEST)
 	depends on ARCH_MESON || COMPILE_TEST
+	depends on HAS_IOMEM
 	select DRM_CLIENT_SELECTION
 	select DRM_KMS_HELPER
 	select DRM_DISPLAY_HELPER
@@ -13,6 +14,7 @@ config DRM_MESON
 	select REGMAP_MMIO
 	select MESON_CANVAS
 	select CEC_CORE if CEC_NOTIFIER
+	select PHY_MESON_CVBS_DAC
 
 config DRM_MESON_DW_HDMI
 	tristate "HDMI Synopsys Controller support for Amlogic Meson Display"
diff --git a/drivers/gpu/drm/meson/meson_encoder_cvbs.c b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
index f5de3d5c2dfb0..02f5300fe3de3 100644
--- a/drivers/gpu/drm/meson/meson_encoder_cvbs.c
+++ b/drivers/gpu/drm/meson/meson_encoder_cvbs.c
@@ -11,29 +11,27 @@
 
 #include <linux/export.h>
 #include <linux/of_graph.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_bridge_connector.h>
 #include <drm/drm_device.h>
 #include <drm/drm_edid.h>
-#include <drm/drm_encoder.h>
 #include <drm/drm_probe_helper.h>
+#include <drm/drm_encoder.h>
 
 #include "meson_registers.h"
 #include "meson_vclk.h"
 #include "meson_encoder_cvbs.h"
 
-/* HHI VDAC Registers */
-#define HHI_VDAC_CNTL0		0x2F4 /* 0xbd offset in data sheet */
-#define HHI_VDAC_CNTL0_G12A	0x2EC /* 0xbd offset in data sheet */
-#define HHI_VDAC_CNTL1		0x2F8 /* 0xbe offset in data sheet */
-#define HHI_VDAC_CNTL1_G12A	0x2F0 /* 0xbe offset in data sheet */
-
 struct meson_encoder_cvbs {
 	struct drm_encoder	encoder;
 	struct drm_bridge	bridge;
 	struct meson_drm	*priv;
+	struct phy		*phy;
+	bool			powered_on;
 };
 
 #define bridge_to_meson_encoder_cvbs(x) \
@@ -87,9 +85,40 @@ static int meson_encoder_cvbs_attach(struct drm_bridge *bridge,
 {
 	struct meson_encoder_cvbs *meson_encoder_cvbs =
 					bridge_to_meson_encoder_cvbs(bridge);
+	int ret;
 
-	return drm_bridge_attach(encoder, meson_encoder_cvbs->bridge.next_bridge,
+	if (meson_encoder_cvbs->phy) {
+		ret = phy_init(meson_encoder_cvbs->phy);
+		if (ret) {
+			dev_err(meson_encoder_cvbs->priv->dev,
+				"Failed to init CVBS PHY: %d\n", ret);
+			return ret;
+		}
+	} else {
+		dev_dbg(meson_encoder_cvbs->priv->dev, "No CVBS PHY available\n");
+	}
+
+	ret = drm_bridge_attach(encoder, meson_encoder_cvbs->bridge.next_bridge,
 				 &meson_encoder_cvbs->bridge, flags);
+	if (ret && meson_encoder_cvbs->phy)
+		phy_exit(meson_encoder_cvbs->phy);
+
+	return ret;
+}
+
+static void meson_encoder_cvbs_detach(struct drm_bridge *bridge)
+{
+	struct meson_encoder_cvbs *meson_encoder_cvbs =
+					bridge_to_meson_encoder_cvbs(bridge);
+	int ret;
+
+	if (!meson_encoder_cvbs->phy)
+		return;
+
+	ret = phy_exit(meson_encoder_cvbs->phy);
+	if (ret)
+		dev_warn(meson_encoder_cvbs->priv->dev,
+			"Failed to exit the CVBS DAC\n");
 }
 
 static int meson_encoder_cvbs_get_modes(struct drm_bridge *bridge,
@@ -141,6 +170,7 @@ static int meson_encoder_cvbs_atomic_check(struct drm_bridge *bridge,
 static void meson_encoder_cvbs_atomic_enable(struct drm_bridge *bridge,
 					     struct drm_atomic_commit *state)
 {
+	int ret;
 	struct meson_encoder_cvbs *encoder_cvbs = bridge_to_meson_encoder_cvbs(bridge);
 	struct meson_drm *priv = encoder_cvbs->priv;
 	const struct meson_cvbs_mode *meson_mode;
@@ -176,33 +206,27 @@ static void meson_encoder_cvbs_atomic_enable(struct drm_bridge *bridge,
 	writel_bits_relaxed(VENC_VDAC_SEL_ATV_DMD, 0,
 			    priv->io_base + _REG(VENC_VDAC_DACSEL0));
 
-	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB)) {
-		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 1);
-		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 0);
-	} else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
-		 meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL)) {
-		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0xf0001);
-		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 0);
-	} else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		regmap_write(priv->hhi, HHI_VDAC_CNTL0_G12A, 0x906001);
-		regmap_write(priv->hhi, HHI_VDAC_CNTL1_G12A, 0);
+	if (encoder_cvbs->phy) {
+		ret = phy_power_on(encoder_cvbs->phy);
+		if (ret) {
+			dev_err(encoder_cvbs->priv->dev,
+				"Failed to power on CVBS PHY: %d\n", ret);
+			return;
+		}
+		encoder_cvbs->powered_on = true;
 	}
 }
 
 static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
 					      struct drm_atomic_commit *state)
 {
-	struct meson_encoder_cvbs *meson_encoder_cvbs =
-					bridge_to_meson_encoder_cvbs(bridge);
-	struct meson_drm *priv = meson_encoder_cvbs->priv;
+	struct meson_encoder_cvbs *encoder_cvbs = bridge_to_meson_encoder_cvbs(bridge);
+	struct meson_drm *priv = encoder_cvbs->priv;
 
 	/* Disable CVBS VDAC */
-	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		regmap_write(priv->hhi, HHI_VDAC_CNTL0_G12A, 0);
-		regmap_write(priv->hhi, HHI_VDAC_CNTL1_G12A, 0);
-	} else {
-		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
-		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
+	if (encoder_cvbs->phy && encoder_cvbs->powered_on) {
+		phy_power_off(encoder_cvbs->phy);
+		encoder_cvbs->powered_on = false;
 	}
 
 	writel_relaxed(0, priv->io_base + _REG(ENCI_VIDEO_EN));
@@ -211,6 +235,7 @@ static void meson_encoder_cvbs_atomic_disable(struct drm_bridge *bridge,
 
 static const struct drm_bridge_funcs meson_encoder_cvbs_bridge_funcs = {
 	.attach = meson_encoder_cvbs_attach,
+	.detach = meson_encoder_cvbs_detach,
 	.mode_valid = meson_encoder_cvbs_mode_valid,
 	.get_modes = meson_encoder_cvbs_get_modes,
 	.atomic_enable = meson_encoder_cvbs_atomic_enable,
@@ -221,6 +246,119 @@ static const struct drm_bridge_funcs meson_encoder_cvbs_bridge_funcs = {
 	.atomic_create_state = drm_atomic_helper_bridge_create_state,
 };
 
+struct meson_encoder_cvbs_pdev_ctx {
+	struct platform_device *phy_pdev;
+	struct platform_device *consumer_pdev;
+	struct phy *phy;
+};
+
+static void meson_encoder_cvbs_phy_put(void *data)
+{
+	struct meson_encoder_cvbs_pdev_ctx *ctx = data;
+
+	phy_put(&ctx->consumer_pdev->dev, ctx->phy);
+}
+
+static void meson_encoder_cvbs_pdev_release(void *data)
+{
+	struct meson_encoder_cvbs_pdev_ctx *ctx = data;
+
+	if (ctx->consumer_pdev)
+		platform_device_unregister(ctx->consumer_pdev);
+	if (ctx->phy_pdev)
+		platform_device_unregister(ctx->phy_pdev);
+}
+
+static struct phy *meson_encoder_cvbs_get_pdev_phy(struct device *dev,
+						   const char *phy_name)
+{
+	struct phy *phy;
+	struct meson_encoder_cvbs_pdev_ctx *ctx;
+	int ret;
+
+	ctx = devm_kzalloc(dev, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return ERR_PTR(-ENOMEM);
+
+	ctx->phy_pdev = platform_device_register_data(dev, phy_name,
+						      PLATFORM_DEVID_NONE,
+						      NULL, 0);
+	if (IS_ERR(ctx->phy_pdev))
+		return ERR_CAST(ctx->phy_pdev);
+
+	ret = devm_add_action_or_reset(dev, meson_encoder_cvbs_pdev_release,
+				       ctx);
+	if (ret)
+		return ERR_PTR(ret);
+
+	ctx->consumer_pdev = platform_device_register_data(dev, "cvbs-dac",
+							   PLATFORM_DEVID_NONE,
+							   NULL, 0);
+	if (IS_ERR(ctx->consumer_pdev)) {
+		devm_release_action(dev, meson_encoder_cvbs_pdev_release, ctx);
+		return ERR_CAST(ctx->consumer_pdev);
+	}
+
+	phy = phy_get(&ctx->consumer_pdev->dev, "cvbs-dac");
+	if (IS_ERR(phy)) {
+		devm_release_action(dev, meson_encoder_cvbs_pdev_release, ctx);
+		return phy;
+	}
+
+	ctx->phy = phy;
+	ret = devm_add_action_or_reset(dev, meson_encoder_cvbs_phy_put, ctx);
+	if (ret) {
+		devm_release_action(dev, meson_encoder_cvbs_pdev_release, ctx);
+		return ERR_PTR(ret);
+	}
+
+	return phy;
+}
+
+static const char *meson_encoder_cvbs_get_pdev_phy_name(enum vpu_compatible compat)
+{
+	switch (compat) {
+	case VPU_COMPATIBLE_GXBB:
+		return "meson-gxbb-cvbs-dac";
+	case VPU_COMPATIBLE_GXL:
+	case VPU_COMPATIBLE_GXM:
+		return "meson-gxl-cvbs-dac";
+	case VPU_COMPATIBLE_G12A:
+		return "meson-g12a-cvbs-dac";
+	default:
+		return NULL;
+	}
+}
+
+static int meson_encoder_cvbs_get_phy(struct meson_encoder_cvbs *encoder_cvbs)
+{
+	const char *phy_name;
+	struct meson_drm *priv = encoder_cvbs->priv;
+
+	encoder_cvbs->phy = devm_phy_optional_get(priv->dev, "cvbs-dac");
+	if (IS_ERR(encoder_cvbs->phy))
+		return PTR_ERR(encoder_cvbs->phy);
+	if (encoder_cvbs->phy)
+		return 0;
+
+	phy_name = meson_encoder_cvbs_get_pdev_phy_name(priv->compat);
+	if (!phy_name) {
+		dev_info(priv->dev, "CVBS DAC PHY not supported, CVBS disabled\n");
+		return 0;
+	}
+
+	encoder_cvbs->phy = meson_encoder_cvbs_get_pdev_phy(priv->dev, phy_name);
+	if (IS_ERR(encoder_cvbs->phy)) {
+		if (PTR_ERR(encoder_cvbs->phy) == -EPROBE_DEFER)
+			return -EPROBE_DEFER;
+
+		dev_warn(priv->dev, "CVBS DAC PHY unavailable, CVBS disabled\n");
+		encoder_cvbs->phy = NULL;
+	}
+
+	return 0;
+}
+
 static const struct drm_encoder_funcs meson_encoder_cvbs_funcs = {
 	.destroy = drm_encoder_cleanup,
 };
@@ -259,17 +397,30 @@ int meson_encoder_cvbs_probe(struct meson_drm *priv)
 	meson_encoder_cvbs->bridge.ops = DRM_BRIDGE_OP_MODES;
 	meson_encoder_cvbs->bridge.interlace_allowed = true;
 
-	drm_bridge_add(&meson_encoder_cvbs->bridge);
-
 	meson_encoder_cvbs->priv = priv;
 
+	/* CVBS Connector DAC PHY */
+	ret = meson_encoder_cvbs_get_phy(meson_encoder_cvbs);
+	if (ret)
+		return dev_err_probe(priv->dev, ret, "Failed to get CVBS DAC PHY\n");
+
+	if (!meson_encoder_cvbs->phy) {
+		drm_bridge_put(meson_encoder_cvbs->bridge.next_bridge);
+		meson_encoder_cvbs->bridge.next_bridge = NULL;
+		dev_info(priv->dev, "CVBS DAC PHY unavailable, CVBS disabled\n");
+		return 0;
+	}
+
+	drm_bridge_add(&meson_encoder_cvbs->bridge);
+
 	/* Encoder */
 	ret = drm_encoder_init(priv->drm, &meson_encoder_cvbs->encoder,
 			       &meson_encoder_cvbs_funcs,
 			       DRM_MODE_ENCODER_TVDAC, NULL);
-	if (ret)
-		return dev_err_probe(priv->dev, ret,
-				     "Failed to init CVBS encoder\n");
+	if (ret) {
+		dev_err_probe(priv->dev, ret, "Failed to init CVBS encoder\n");
+		goto err_remove_bridge;
+	}
 
 	meson_encoder_cvbs->encoder.possible_crtcs = BIT(0);
 
@@ -278,18 +429,26 @@ int meson_encoder_cvbs_probe(struct meson_drm *priv)
 				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (ret) {
 		dev_err(priv->dev, "Failed to attach bridge: %d\n", ret);
-		return ret;
+		goto err_encoder_cleanup;
 	}
 
 	/* Initialize & attach Bridge Connector */
 	connector = drm_bridge_connector_init(priv->drm, &meson_encoder_cvbs->encoder);
-	if (IS_ERR(connector))
-		return dev_err_probe(priv->dev, PTR_ERR(connector),
-				     "Unable to create CVBS bridge connector\n");
+	if (IS_ERR(connector)) {
+		ret = dev_err_probe(priv->dev, PTR_ERR(connector),
+				    "Unable to create CVBS bridge connector\n");
+		goto err_encoder_cleanup;
+	}
 
 	priv->encoders[MESON_ENC_CVBS] = meson_encoder_cvbs;
 
 	return 0;
+
+err_encoder_cleanup:
+	drm_encoder_cleanup(&meson_encoder_cvbs->encoder);
+err_remove_bridge:
+	drm_bridge_remove(&meson_encoder_cvbs->bridge);
+	return ret;
 }
 
 void meson_encoder_cvbs_remove(struct meson_drm *priv)
@@ -301,3 +460,5 @@ void meson_encoder_cvbs_remove(struct meson_drm *priv)
 		drm_bridge_remove(&meson_encoder_cvbs->bridge);
 	}
 }
+
+MODULE_SOFTDEP("pre: phy-meson-cvbs-dac");
diff --git a/drivers/gpu/drm/meson/meson_venc.c b/drivers/gpu/drm/meson/meson_venc.c
index 4abd0c09b442e..502e04f8064f6 100644
--- a/drivers/gpu/drm/meson/meson_venc.c
+++ b/drivers/gpu/drm/meson/meson_venc.c
@@ -62,10 +62,6 @@
 
 /* HHI Registers */
 #define HHI_GCLK_MPEG2		0x148 /* 0x52 offset in data sheet */
-#define HHI_VDAC_CNTL0		0x2F4 /* 0xbd offset in data sheet */
-#define HHI_VDAC_CNTL0_G12A	0x2EC /* 0xbb offset in data sheet */
-#define HHI_VDAC_CNTL1		0x2F8 /* 0xbe offset in data sheet */
-#define HHI_VDAC_CNTL1_G12A	0x2F0 /* 0xbc offset in data sheet */
 #define HHI_HDMI_PHY_CNTL0	0x3a0 /* 0xe8 offset in data sheet */
 
 struct meson_cvbs_enci_mode meson_cvbs_enci_pal = {
@@ -1968,15 +1964,6 @@ void meson_venc_disable_vsync(struct meson_drm *priv)
 
 void meson_venc_init(struct meson_drm *priv)
 {
-	/* Disable CVBS VDAC */
-	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		regmap_write(priv->hhi, HHI_VDAC_CNTL0_G12A, 0);
-		regmap_write(priv->hhi, HHI_VDAC_CNTL1_G12A, 8);
-	} else {
-		regmap_write(priv->hhi, HHI_VDAC_CNTL0, 0);
-		regmap_write(priv->hhi, HHI_VDAC_CNTL1, 8);
-	}
-
 	/* Power Down Dacs */
 	writel_relaxed(0xff, priv->io_base + _REG(VENC_VDAC_SETTING));
 

-- 
2.49.0
