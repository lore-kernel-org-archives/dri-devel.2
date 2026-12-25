Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4B5606A320
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:25 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EA8510ECDE;
	Fri, 25 Dec 2026 09:33:19 +0000 (UTC)
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE49410E008
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:47:17 +0000 (UTC)
Received: from [127.0.1.1] (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:42:12 -0800
From: Cheng Li <cheng.li@amlogic.com>
Date: Fri, 25 Dec 2026 04:41:54 +0000
Subject: [PATCH 2/6] phy: amlogic: Add a new driver for the CVBS DAC (CVBS PHY)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261225-cvbs-community-v1-2-d672929ce26f@amlogic.com>
References: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
In-Reply-To: <20261225-cvbs-community-v1-0-d672929ce26f@amlogic.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>, Cheng Li
 <cheng.li@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798173722; l=17756;
 i=cheng.li@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=ufSQ8/Ixn0qe6ljwpX5OCMBgg/B9jjnJYwp4vmvcppw=;
 b=XkzxMtAaoTTEd2hccI926QbI89QGI3OezdwjsY0zr4Sqd24uR7DbH8LEAp6htFDKJy6bl9M6k
 mST8gDZHBX5Ac0XXGm2fD/BeYfJs1afmNL5PZ74jKnGpci18TFCc5De
X-Developer-Key: i=cheng.li@amlogic.com; a=ed25519;
 pk=aGSOUsaIf18Sbfp4kxgJ0e38kjTNc5/OEzdkoGNMvyM=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

Amlogic Meson SoCs embed a CVBS DAC which converts the signal from the
VPU to analog. The IP has evolved over time with the SoC generations:
- Meson8/8b/8m2 has per-chip calibrated data for the CDAC_GSW register
- GXBB is overall similar to Meson8/8b/8m2 except that it doesn't have
  per-chip calibration data and uses 0x0 in CDAC_GSW always
- GXL/GXM are overall similar to GXBB but require a CDAC_VREF_ADJ value
  of 0xf (of which the actual meaning is unknown)
- G12A/G12B/SM1 use different register offsets and different values for
  CDAC_CTRL_RESV2, CDAC_VREF_ADJ and CDAC_RL_ADJ. Like other SoCs from
  GXBB onwards they don't need any per-chip data.
- S4 uses the G12A style programming interface with its own compatible.

For backwards compatibility with old .dtbs the driver gets
platform_device_id's so the VPU driver can register the PHY as platform
device if not provided via .dtb.

The platform_device path does not provide a "reg" property, so use
the register offset from the per-SoC data table directly instead
of trying to read it from the device properties.

Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 drivers/phy/amlogic/Kconfig              |  15 ++
 drivers/phy/amlogic/Makefile             |   1 +
 drivers/phy/amlogic/phy-meson-cvbs-dac.c | 444 +++++++++++++++++++++++++++++++
 3 files changed, 460 insertions(+)

diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
index ce7ba3eb2a8e5..2555a40890751 100644
--- a/drivers/phy/amlogic/Kconfig
+++ b/drivers/phy/amlogic/Kconfig
@@ -25,6 +25,21 @@ config PHY_MESON8B_USB2
 	  Meson8b and GXBB SoCs.
 	  If unsure, say N.
 
+config PHY_MESON_CVBS_DAC
+	tristate "Amlogic Meson CVBS DAC PHY driver"
+	depends on ARCH_MESON || COMPILE_TEST
+	depends on OF
+	select MFD_SYSCON
+	help
+	  Enable this to support the CVBS DAC (PHY) found in Amlogic
+	  Meson SoCs. The CVBS DAC converts the digital video signal
+	  from the VPU encoder into the analog composite video signal
+	  (CVBS) and is controlled through the HHI register area. This
+	  driver exposes it as a generic PHY so that the DRM CVBS
+	  encoder can manage its power state through the PHY
+	  consumer API instead of writing the registers directly.
+	  If unsure, say N.
+
 config PHY_MESON_GXL_USB2
 	tristate "Meson GXL and GXM USB2 PHY drivers"
 	default ARCH_MESON
diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
index 91e3b9790c03e..f6c38f7386a67 100644
--- a/drivers/phy/amlogic/Makefile
+++ b/drivers/phy/amlogic/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+= phy-meson8-hdmi-tx.o
 obj-$(CONFIG_PHY_MESON8B_USB2)			+= phy-meson8b-usb2.o
+obj-$(CONFIG_PHY_MESON_CVBS_DAC)		+= phy-meson-cvbs-dac.o
 obj-$(CONFIG_PHY_MESON_GXL_USB2)		+= phy-meson-gxl-usb2.o
 obj-$(CONFIG_PHY_MESON_G12A_USB2)		+= phy-meson-g12a-usb2.o
 obj-$(CONFIG_PHY_MESON_G12A_USB3_PCIE)		+= phy-meson-g12a-usb3-pcie.o
diff --git a/drivers/phy/amlogic/phy-meson-cvbs-dac.c b/drivers/phy/amlogic/phy-meson-cvbs-dac.c
new file mode 100644
index 0000000000000..db3531212748e
--- /dev/null
+++ b/drivers/phy/amlogic/phy-meson-cvbs-dac.c
@@ -0,0 +1,444 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2016 BayLibre, SAS
+ * Copyright (C) 2021-2025 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
+ * Copyright (C) 2026 Amlogic, Inc.
+ */
+
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/mod_devicetable.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/property.h>
+#include <linux/mfd/syscon.h>
+#include <linux/nvmem-consumer.h>
+
+enum phy_meson_cvbs_dac_reg {
+	MESON_CDAC_CTRL_RESV1,
+	MESON_CDAC_CTRL_RESV2,
+	MESON_CDAC_VREF_ADJ,
+	MESON_CDAC_RL_ADJ,
+	MESON_CDAC_CLK_PHASE_SEL,
+	MESON_CDAC_DRIVER_ADJ,
+	MESON_CDAC_EXT_VREF_EN,
+	MESON_CDAC_BIAS_C,
+	MESON_VDAC_CNTL0_RESERVED,
+	MESON_CDAC_GSW,
+	MESON_CDAC_PWD,
+	MESON_VDAC_CNTL1_RESERVED,
+	MESON_CVBS_DAC_NUM_REGS
+};
+
+struct phy_meson_cvbs_dac_data {
+	const struct reg_field	*reg_fields;
+	u8	cdac_ctrl_resv1_enable_val;
+	u8	cdac_ctrl_resv2_enable_val;
+	u8	cdac_vref_adj_enable_val;
+	u8	cdac_rl_adj_enable_val;
+	u8	cdac_pwd_disable_val;
+	u8	cdac_gsw_enable_val;
+	u8	cdac_pwd_enable_val;
+	u8	cdac_vdac_cntl1_reserved_val;
+	bool	needs_cvbs_trimming_nvmem_cell;
+	bool	own_regmap;
+};
+
+struct phy_meson_cvbs_dac_priv {
+	struct regmap_field			*regs[MESON_CVBS_DAC_NUM_REGS];
+	const struct phy_meson_cvbs_dac_data	*data;
+	u8					cdac_gsw_enable_val;
+};
+
+#define MESON_CVBS_DAC_REG_FIELDS(base)\
+	[MESON_CDAC_CTRL_RESV1] =	REG_FIELD(base + 0, 0, 7),	\
+	[MESON_CDAC_CTRL_RESV2] =	REG_FIELD(base + 0, 8, 15),	\
+	[MESON_CDAC_VREF_ADJ] =		REG_FIELD(base + 0, 16, 20),	\
+	[MESON_CDAC_RL_ADJ] =		REG_FIELD(base + 0, 21, 23),	\
+	[MESON_CDAC_CLK_PHASE_SEL] =	REG_FIELD(base + 0, 24, 24),	\
+	[MESON_CDAC_DRIVER_ADJ] =	REG_FIELD(base + 0, 25, 25),	\
+	[MESON_CDAC_EXT_VREF_EN] =	REG_FIELD(base + 0, 26, 26),	\
+	[MESON_CDAC_BIAS_C] =		REG_FIELD(base + 0, 27, 27),	\
+	[MESON_VDAC_CNTL0_RESERVED] =	REG_FIELD(base + 0, 28, 31),	\
+	[MESON_CDAC_GSW] =		REG_FIELD(base + 4, 0, 2),	\
+	[MESON_CDAC_PWD] =		REG_FIELD(base + 4, 3, 3),	\
+	[MESON_VDAC_CNTL1_RESERVED] =	REG_FIELD(base + 4, 4, 31)
+
+static const struct reg_field phy_meson_cvbs_dac_reg_fields_2f4[MESON_CVBS_DAC_NUM_REGS] = {
+	MESON_CVBS_DAC_REG_FIELDS(0x2f4),
+};
+
+static const struct reg_field phy_meson_cvbs_dac_reg_fields_2ec[MESON_CVBS_DAC_NUM_REGS] = {
+	MESON_CVBS_DAC_REG_FIELDS(0x2ec),
+};
+
+/*
+ * The S4 VDAC registers live in the ANACTRL register area, outside of the
+ * HHI register block. The node describes the two VDAC registers directly
+ * (CTRL0 at 0xfe0082c0, CTRL1 at 0xfe0082c4). The CTRL0 layout matches
+ * G12A, but the power down bit moved from CTRL1 bit 3 to CTRL1 bit 7.
+ */
+static const struct reg_field phy_meson_cvbs_dac_reg_fields_s4[MESON_CVBS_DAC_NUM_REGS] = {
+	[MESON_CDAC_CTRL_RESV1] =	REG_FIELD(0x0, 0, 7),
+	[MESON_CDAC_CTRL_RESV2] =	REG_FIELD(0x0, 8, 15),
+	[MESON_CDAC_VREF_ADJ] =		REG_FIELD(0x0, 16, 20),
+	[MESON_CDAC_RL_ADJ] =		REG_FIELD(0x0, 21, 23),
+	[MESON_CDAC_CLK_PHASE_SEL] =	REG_FIELD(0x0, 24, 24),
+	[MESON_CDAC_DRIVER_ADJ] =	REG_FIELD(0x0, 25, 25),
+	[MESON_CDAC_EXT_VREF_EN] =	REG_FIELD(0x0, 26, 26),
+	[MESON_CDAC_BIAS_C] =		REG_FIELD(0x0, 27, 27),
+	[MESON_VDAC_CNTL0_RESERVED] =	REG_FIELD(0x0, 28, 31),
+	[MESON_CDAC_GSW] =		REG_FIELD(0x4, 0, 2),
+	[MESON_CDAC_PWD] =		REG_FIELD(0x4, 7, 7),
+	[MESON_VDAC_CNTL1_RESERVED] =	REG_FIELD(0x4, 3, 6),
+};
+
+static const struct regmap_config phy_meson_cvbs_dac_regmap_config = {
+	.reg_bits	= 32,
+	.val_bits	= 32,
+	.max_register	= 0x4,
+};
+
+static const struct phy_meson_cvbs_dac_data phy_meson8_cvbs_dac_data = {
+	.reg_fields			= phy_meson_cvbs_dac_reg_fields_2f4,
+	.cdac_ctrl_resv1_enable_val	= 0x1,
+	.cdac_ctrl_resv2_enable_val	= 0x0,
+	.cdac_vref_adj_enable_val	= 0x0,
+	.cdac_rl_adj_enable_val		= 0x0,
+	.cdac_pwd_disable_val		= 0x1,
+	.needs_cvbs_trimming_nvmem_cell	= true,
+};
+
+static const struct phy_meson_cvbs_dac_data phy_meson_gxbb_cvbs_dac_data = {
+	.reg_fields			= phy_meson_cvbs_dac_reg_fields_2f4,
+	.cdac_ctrl_resv1_enable_val	= 0x1,
+	.cdac_ctrl_resv2_enable_val	= 0x0,
+	.cdac_vref_adj_enable_val	= 0x0,
+	.cdac_rl_adj_enable_val		= 0x0,
+	.cdac_pwd_disable_val		= 0x1,
+	.needs_cvbs_trimming_nvmem_cell	= false,
+};
+
+static const struct phy_meson_cvbs_dac_data phy_meson_gxl_cvbs_dac_data = {
+	.reg_fields			= phy_meson_cvbs_dac_reg_fields_2f4,
+	.cdac_ctrl_resv1_enable_val	= 0x1,
+	.cdac_ctrl_resv2_enable_val	= 0x0,
+	.cdac_vref_adj_enable_val	= 0xf,
+	.cdac_rl_adj_enable_val		= 0x0,
+	.cdac_pwd_disable_val		= 0x1,
+	.needs_cvbs_trimming_nvmem_cell	= false,
+};
+
+static const struct phy_meson_cvbs_dac_data phy_meson_g12a_cvbs_dac_data = {
+	.reg_fields			= phy_meson_cvbs_dac_reg_fields_2ec,
+	.cdac_ctrl_resv1_enable_val	= 0x1,
+	.cdac_ctrl_resv2_enable_val	= 0x60,
+	.cdac_vref_adj_enable_val	= 0x10,
+	.cdac_rl_adj_enable_val		= 0x4,
+	.cdac_pwd_disable_val		= 0x0,
+	.needs_cvbs_trimming_nvmem_cell	= false,
+};
+
+/*
+ * Vendor enable sequence (vdac_config.c): byp_bias = 1 (CTRL_RESV2),
+ * clk_delay_adj = 2 (CTRL_RESV1), power down released by writing 0 to
+ * the PWD bit. No vref/rl trimming is applied.
+ */
+static const struct phy_meson_cvbs_dac_data phy_meson_s4_cvbs_dac_data = {
+	.reg_fields			= phy_meson_cvbs_dac_reg_fields_s4,
+	.cdac_ctrl_resv1_enable_val	= 0x2,
+	.cdac_ctrl_resv2_enable_val	= 0x68,
+	.cdac_vref_adj_enable_val	= 0x0,
+	.cdac_rl_adj_enable_val		= 0x2,
+	.cdac_gsw_enable_val		= 0x6,
+	.cdac_pwd_enable_val		= 0x1,
+	.cdac_vdac_cntl1_reserved_val	= 0xa,
+	.cdac_pwd_disable_val		= 0x0,
+	.needs_cvbs_trimming_nvmem_cell	= false,
+	.own_regmap			= true,
+};
+
+static int phy_meson_cvbs_dac_power_on(struct phy *phy)
+{
+	struct phy_meson_cvbs_dac_priv *priv = phy_get_drvdata(phy);
+	u8 gsw = priv->data->cdac_gsw_enable_val;
+
+	regmap_field_write(priv->regs[MESON_CDAC_CTRL_RESV1],
+			   priv->data->cdac_ctrl_resv1_enable_val);
+	regmap_field_write(priv->regs[MESON_CDAC_CTRL_RESV2],
+			   priv->data->cdac_ctrl_resv2_enable_val);
+	regmap_field_write(priv->regs[MESON_CDAC_VREF_ADJ],
+			   priv->data->cdac_vref_adj_enable_val);
+	regmap_field_write(priv->regs[MESON_CDAC_RL_ADJ],
+			   priv->data->cdac_rl_adj_enable_val);
+	if (!gsw)
+		gsw = priv->cdac_gsw_enable_val;
+	regmap_field_write(priv->regs[MESON_CDAC_GSW], gsw);
+	regmap_field_write(priv->regs[MESON_VDAC_CNTL1_RESERVED],
+			   priv->data->cdac_vdac_cntl1_reserved_val);
+	regmap_field_write(priv->regs[MESON_CDAC_PWD],
+			   priv->data->cdac_pwd_enable_val);
+
+	return 0;
+}
+
+static int phy_meson_cvbs_dac_power_off(struct phy *phy)
+{
+	struct phy_meson_cvbs_dac_priv *priv = phy_get_drvdata(phy);
+
+	regmap_field_write(priv->regs[MESON_CDAC_CTRL_RESV1], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_CTRL_RESV2], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_VREF_ADJ], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_RL_ADJ], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_GSW], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_PWD],
+			   priv->data->cdac_pwd_disable_val);
+
+	return 0;
+}
+
+static int phy_meson_cvbs_dac_init(struct phy *phy)
+{
+	struct phy_meson_cvbs_dac_priv *priv = phy_get_drvdata(phy);
+
+	regmap_field_write(priv->regs[MESON_CDAC_CLK_PHASE_SEL], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_DRIVER_ADJ], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_EXT_VREF_EN], 0x0);
+	regmap_field_write(priv->regs[MESON_CDAC_BIAS_C], 0x0);
+	regmap_field_write(priv->regs[MESON_VDAC_CNTL0_RESERVED], 0x0);
+	regmap_field_write(priv->regs[MESON_VDAC_CNTL1_RESERVED], 0x0);
+
+	return phy_meson_cvbs_dac_power_off(phy);
+}
+
+static const struct phy_ops phy_meson_cvbs_dac_ops = {
+	.init		= phy_meson_cvbs_dac_init,
+	.power_on	= phy_meson_cvbs_dac_power_on,
+	.power_off	= phy_meson_cvbs_dac_power_off,
+	.owner		= THIS_MODULE,
+};
+
+static u8 phy_meson_cvbs_trimming_version(u8 trimming1)
+{
+	if ((trimming1 & 0xf0) == 0xa0)
+		return 5;
+	else if ((trimming1 & 0xf0) == 0x40)
+		return 2;
+	else if ((trimming1 & 0xc0) == 0x80)
+		return 1;
+	else if ((trimming1 & 0xc0) == 0x00)
+		return 0;
+	else
+		return 0xff;
+}
+
+static int phy_meson_cvbs_read_trimming(struct device *dev,
+					struct phy_meson_cvbs_dac_priv *priv)
+{
+	struct nvmem_cell *cell;
+	u8 *trimming;
+	size_t len;
+
+	cell = devm_nvmem_cell_get(dev, "cvbs_trimming");
+	if (IS_ERR(cell))
+		return dev_err_probe(dev, PTR_ERR(cell),
+				     "Failed to get the 'cvbs_trimming' nvmem-cell\n");
+
+	trimming = nvmem_cell_read(cell, &len);
+	if (IS_ERR(trimming)) {
+		/*
+		 * TrustZone firmware may block access to the CVBS trimming
+		 * data stored in the eFuse. On those devices the trimming data
+		 * is stored in the u-boot environment. However, the known
+		 * examples of trimming data in the u-boot environment are all
+		 * zero.
+		 */
+		dev_dbg(dev,
+			"Failed to read the 'cvbs_trimming' nvmem-cell - falling back to a default value\n");
+		priv->cdac_gsw_enable_val = 0x0;
+		return 0;
+	}
+
+	if (len != 2) {
+		kfree(trimming);
+		return dev_err_probe(dev, -EINVAL,
+				     "Read the 'cvbs_trimming' nvmem-cell with invalid length\n");
+	}
+
+	switch (phy_meson_cvbs_trimming_version(trimming[1])) {
+	case 1:
+	case 2:
+	case 5:
+		priv->cdac_gsw_enable_val = trimming[0] & 0x7;
+		break;
+	default:
+		priv->cdac_gsw_enable_val = 0x0;
+		break;
+	}
+
+	kfree(trimming);
+
+	return 0;
+}
+
+static int phy_meson_cvbs_dac_probe(struct platform_device *pdev)
+{
+	struct device_node *np = pdev->dev.of_node;
+	struct phy_meson_cvbs_dac_priv *priv;
+	struct phy_provider *phy_provider;
+	struct device *dev = &pdev->dev;
+	struct regmap *hhi;
+	struct phy *phy;
+	int ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	if (np) {
+		priv->data = device_get_match_data(dev);
+		if (!priv->data)
+			return dev_err_probe(dev, -EINVAL,
+					     "Could not find the OF match data\n");
+
+		if (priv->data->own_regmap) {
+			void __iomem *base;
+
+			base = devm_platform_ioremap_resource(pdev, 0);
+			if (IS_ERR(base))
+				return dev_err_probe(dev, PTR_ERR(base),
+						     "Failed to map the CVBS DAC registers\n");
+
+			hhi = devm_regmap_init_mmio(dev, base,
+						    &phy_meson_cvbs_dac_regmap_config);
+			if (IS_ERR(hhi))
+				return dev_err_probe(dev, PTR_ERR(hhi),
+						     "Failed to create the regmap\n");
+		} else {
+			hhi = syscon_node_to_regmap(np->parent);
+			if (IS_ERR(hhi))
+				return dev_err_probe(dev, PTR_ERR(hhi),
+						     "Failed to get the parent syscon\n");
+		}
+	} else {
+		const struct platform_device_id *pdev_id;
+
+		pdev_id = platform_get_device_id(pdev);
+		if (!pdev_id)
+			return dev_err_probe(dev, -EINVAL,
+					     "Failed to find platform device ID\n");
+
+		priv->data = (void *)pdev_id->driver_data;
+		if (!priv->data)
+			return dev_err_probe(dev, -EINVAL,
+					     "Could not find the platform driver data\n");
+
+		hhi = syscon_regmap_lookup_by_compatible("amlogic,meson-gx-hhi-sysctrl");
+		if (IS_ERR(hhi))
+			return dev_err_probe(dev, PTR_ERR(hhi),
+					     "Failed to get the \"amlogic,meson-gx-hhi-sysctrl\" syscon\n");
+	}
+
+	ret = devm_regmap_field_bulk_alloc(dev, hhi, priv->regs,
+					   priv->data->reg_fields,
+					   MESON_CVBS_DAC_NUM_REGS);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to create regmap fields\n");
+
+	if (priv->data->needs_cvbs_trimming_nvmem_cell) {
+		ret = phy_meson_cvbs_read_trimming(dev, priv);
+		if (ret)
+			return ret;
+	}
+
+	phy = devm_phy_create(dev, np, &phy_meson_cvbs_dac_ops);
+	if (IS_ERR(phy))
+		return PTR_ERR(phy);
+
+	phy_set_drvdata(phy, priv);
+
+	if (np) {
+		phy_provider = devm_of_phy_provider_register(dev,
+							     of_phy_simple_xlate);
+		ret = PTR_ERR_OR_ZERO(phy_provider);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to register PHY provider\n");
+	} else {
+		platform_set_drvdata(pdev, phy);
+	}
+
+	return 0;
+}
+
+static const struct of_device_id phy_meson_cvbs_dac_of_match[] = {
+	{
+		.compatible = "amlogic,meson8-cvbs-dac",
+		.data = &phy_meson8_cvbs_dac_data,
+	},
+	{
+		.compatible = "amlogic,meson8b-cvbs-dac",
+		.data = &phy_meson8_cvbs_dac_data,
+	},
+	{
+		.compatible = "amlogic,meson-gxbb-cvbs-dac",
+		.data = &phy_meson_gxbb_cvbs_dac_data,
+	},
+	{
+		.compatible = "amlogic,meson-gxl-cvbs-dac",
+		.data = &phy_meson_gxl_cvbs_dac_data,
+	},
+	{
+		.compatible = "amlogic,meson-g12a-cvbs-dac",
+		.data = &phy_meson_g12a_cvbs_dac_data,
+	},
+	{
+		.compatible = "amlogic,meson-s4-cvbs-dac",
+		.data = &phy_meson_s4_cvbs_dac_data,
+	},
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, phy_meson_cvbs_dac_of_match);
+
+/*
+ * The platform_device_id table is used for backwards compatibility with old
+ * .dtbs which don't have a CVBS DAC node (where the VPU DRM driver registers
+ * this as a platform device. Support for additional SoCs should only be added
+ * to the of_device_id table above.
+ */
+static const struct platform_device_id phy_meson_cvbs_dac_device_ids[] = {
+	{
+		.name = "meson-gxbb-cvbs-dac",
+		.driver_data = (kernel_ulong_t)&phy_meson_gxbb_cvbs_dac_data,
+	},
+	{
+		.name = "meson-gxl-cvbs-dac",
+		.driver_data = (kernel_ulong_t)&phy_meson_gxl_cvbs_dac_data,
+	},
+	{
+		.name = "meson-g12a-cvbs-dac",
+		.driver_data = (kernel_ulong_t)&phy_meson_g12a_cvbs_dac_data,
+	},
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(platform, phy_meson_cvbs_dac_device_ids);
+
+static struct platform_driver phy_meson_cvbs_dac_driver = {
+	.driver = {
+		.name		= "phy-meson-cvbs-dac",
+		.of_match_table	= phy_meson_cvbs_dac_of_match,
+	},
+	.id_table = phy_meson_cvbs_dac_device_ids,
+	.probe = phy_meson_cvbs_dac_probe,
+};
+module_platform_driver(phy_meson_cvbs_dac_driver);
+
+MODULE_AUTHOR("Martin Blumenstingl <martin.blumenstingl@googlemail.com>");
+MODULE_DESCRIPTION("Amlogic Meson CVBS DAC driver");
+MODULE_LICENSE("GPL");

-- 
2.49.0

