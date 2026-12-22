Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AD5606A687
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1/bay+3h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4E8810FB0A;
	Tue, 22 Dec 2026 16:45:58 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13A2F10FA43
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:45:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B1EB7C072B7;
 Tue, 22 Dec 2026 16:45:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 52601602E5;
 Tue, 22 Dec 2026 16:45:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 692B7103C1953; Tue, 22 Dec 2026 17:45:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797957946; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=ar2xxpgZFBUGz48Oynu10jUGFyi6mB8fMS3gvgBXhhg=;
 b=1/bay+3hMTNeC34RiNLVmo7PgUFz3NGiz0zyyBB2eUwNU4+5AAvstuV0BeTPYUBjV2CMhT
 wZ9dWxtHJaUNyR7hP8LxE9pkMqnhGnNBKD8orRqIzLAvoic6+QUJcsKE+oO3yiYhU4RXY/
 qMoAbzuxFo7Fxa8VR1RoQvj62n/gJ7ymu2mT00u9+VoV2Mjn/ja2p6sIeB7ZJnLO8HTYFA
 J2OvSGV2GIK7gjgQepbXZjilk2lfGa/2O/T+QOXVE31I4eDCOS5dE3OoekepULVULe5QYF
 XZuDMR3ZNNNzxYthSVhtfIfndo8/SCvDwgSbVNuExk6uN0H6A3d6W5nYjQl/Jw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:39 +0100
Subject: [PATCH v4 06/22] phy: cadence-torrent: replace regmap with
 readw/writew
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-6-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop the regmap and regmap_field abstractions in favour of direct
memory-mapped access to the PHY registers. The 16-bit CDB register
blocks and the 32-bit DisplayPort PHY registers are all placed at fixed
offsets (initialized from compatible configuration), so the regmap layer,
its configuration tables and the custom read/write callbacks only add
unnecessary indirection.

Introduce two helpers to describe the register map:

- struct tp_reg_base, describing a register block (its __iomem base,
  the register-offset shift and the block offset), used for whole
  register accesses;
- struct tp_reg_field, describing a single register bit-field (its
  address and mask), used for the read-modify-write field accesses.

Add the matching low-level helpers tp_reg_read()/tp_reg_write(),
tp_reg_set_bits()/tp_reg_clear_bits(), tp_reg_field_read()/
tp_reg_field_write() and tp_reg_dptx_read()/tp_reg_dptx_write(), which
use readl()/writel() for the 32-bit DisplayPort registers. Regmap-based
polling (regmap_field_read_poll_timeout) is replaced by
readl_poll_timeout() for DPTX registers, and by read_poll_timeout() for
16-bit CDB registers.

Each access is traced with dev_dbg to aid validation of the driver.

Set up the blocks and fields in tp_reg_bases_init() and
tp_reg_fields_init(), replacing the previous devm_regmap_* and
regmap_field_alloc() calls. The refclk clock structures are now embedded
in struct tp_data, removing the need to allocate regmap structures.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 1354 +++++++++++------------------
 1 file changed, 526 insertions(+), 828 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 331269834d17..3c65f8e35a2f 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -20,7 +20,6 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/reset.h>
-#include <linux/regmap.h>
 
 #define REF_CLK_19_2MHZ		19200000
 #define REF_CLK_25MHZ		25000000
@@ -238,6 +237,20 @@
 #define PHY_PMA_CMN_CTRL2		0x0001U
 #define PHY_PMA_PLL_RAW_CTRL		0x0003U
 
+struct tp_reg_base {
+	void __iomem *base;
+	u8 reg_offset_shift;
+	u32 block_off;
+	struct device *dev;
+};
+
+struct tp_reg_field {
+	void __iomem *reg_addr;
+	u16 mask;
+	u32 reg_off;
+	struct device *dev;
+};
+
 #define CDNS_TORRENT_OUTPUT_CLOCKS	3
 
 static const char *const tp_clk_names[] = {
@@ -246,29 +259,6 @@ static const char *const tp_clk_names[] = {
 	[CDNS_TORRENT_RECEIVED_REFCLK] = "refclk-rec",
 };
 
-static const struct reg_field phy_pll_cfg =
-				REG_FIELD(PHY_PLL_CFG, 0, 1);
-
-static const struct reg_field phy_pma_cmn_ctrl_1 =
-				REG_FIELD(PHY_PMA_CMN_CTRL1, 0, 0);
-
-static const struct reg_field phy_pma_cmn_ctrl_2 =
-				REG_FIELD(PHY_PMA_CMN_CTRL2, 0, 7);
-
-static const struct reg_field phy_pma_pll_raw_ctrl =
-				REG_FIELD(PHY_PMA_PLL_RAW_CTRL, 0, 1);
-
-static const struct reg_field phy_reset_ctrl =
-				REG_FIELD(PHY_RESET, 8, 8);
-
-static const struct reg_field phy_pcs_iso_link_ctrl_1 =
-				REG_FIELD(PHY_PCS_ISO_LINK_CTRL, 1, 1);
-
-static const struct reg_field phy_pipe_cmn_ctrl1_0 = REG_FIELD(PHY_PIPE_CMN_CTRL1, 0, 0);
-
-static const struct reg_field cmn_cdiag_refclk_ovrd_4 =
-				REG_FIELD(CMN_CDIAG_REFCLK_OVRD, 4, 4);
-
 enum tp_refclk_out_cmn {
 	CMN_CDIAG_REFCLK_DRV0_CTRL_1,
 	CMN_CDIAG_REFCLK_DRV0_CTRL_4,
@@ -277,13 +267,6 @@ enum tp_refclk_out_cmn {
 	TP_REFCLK_OUT_NUM_CMN_CONFIG
 };
 
-static const struct reg_field refclk_out_cmn_cfg[] = {
-	[CMN_CDIAG_REFCLK_DRV0_CTRL_1]	= REG_FIELD(CMN_CDIAG_REFCLK_DRV0_CTRL, 1, 1),
-	[CMN_CDIAG_REFCLK_DRV0_CTRL_4]	= REG_FIELD(CMN_CDIAG_REFCLK_DRV0_CTRL, 4, 4),
-	[CMN_CDIAG_REFCLK_DRV0_CTRL_5]  = REG_FIELD(CMN_CDIAG_REFCLK_DRV0_CTRL, 5, 5),
-	[CMN_CDIAG_REFCLK_DRV0_CTRL_6]	= REG_FIELD(CMN_CDIAG_REFCLK_DRV0_CTRL, 6, 6),
-};
-
 static const int tp_refclk_driver_parent_idx[] = {
 	CDNS_TORRENT_DERIVED_REFCLK, CDNS_TORRENT_RECEIVED_REFCLK
 };
@@ -292,7 +275,7 @@ static const u32 tp_refclk_driver_mux_table[] = { 1, 0 };
 
 struct tp_refclk_driver {
 	struct clk_hw hw;
-	struct regmap_field	*cmn_fields[TP_REFCLK_OUT_NUM_CMN_CONFIG];
+	struct tp_reg_field fields[TP_REFCLK_OUT_NUM_CMN_CONFIG];
 	struct clk_init_data clk_data;
 	u8 parent_index;
 };
@@ -302,8 +285,8 @@ struct tp_refclk_driver {
 
 struct cdns_torrent_derived_refclk {
 	struct clk_hw		hw;
-	struct regmap_field	*phy_pipe_cmn_ctrl1_0;
-	struct regmap_field	*cmn_cdiag_refclk_ovrd_4;
+	struct tp_reg_field	*phy_pipe_cmn_ctrl1_0;
+	struct tp_reg_field	*cmn_cdiag_refclk_ovrd_4;
 	struct clk_init_data	clk_data;
 };
 
@@ -312,8 +295,8 @@ struct cdns_torrent_derived_refclk {
 
 struct cdns_torrent_received_refclk {
 	struct clk_hw		hw;
-	struct regmap_field	*phy_pipe_cmn_ctrl1_0;
-	struct regmap_field	*cmn_cdiag_refclk_ovrd_4;
+	struct tp_reg_field	*phy_pipe_cmn_ctrl1_0;
+	struct tp_reg_field	*cmn_cdiag_refclk_ovrd_4;
 	struct clk_init_data	clk_data;
 };
 
@@ -398,22 +381,21 @@ struct tp_data {
 	int nb_links;
 	int already_configured;
 	const struct cdns_torrent_data *init_data;
-	struct regmap *regmap_common_cdb;
-	struct regmap *regmap_phy_pcs_common_cdb;
-	struct regmap *regmap_phy_pma_common_cdb;
-	struct regmap *regmap_tx_lane_cdb[MAX_NUM_LANES];
-	struct regmap *regmap_rx_lane_cdb[MAX_NUM_LANES];
-	struct regmap *regmap_phy_pcs_lane_cdb[MAX_NUM_LANES];
-	struct regmap *regmap_dptx_phy_reg;
-	struct regmap_field *phy_pll_cfg;
-	struct regmap_field *phy_pipe_cmn_ctrl1_0;
-	struct regmap_field *cmn_cdiag_refclk_ovrd_4;
-	struct regmap_field *phy_pma_cmn_ctrl_1;
-	struct regmap_field *phy_pma_cmn_ctrl_2;
-	struct regmap_field *phy_pma_pll_raw_ctrl;
-	struct regmap_field *phy_reset_ctrl;
-	struct regmap_field *phy_pcs_iso_link_ctrl_1[MAX_NUM_LANES];
+
+	struct tp_reg_base reg_common_cdb;
+	struct tp_reg_base reg_phy_pcs_common_cdb;
+	struct tp_reg_base reg_phy_pma_common_cdb;
+	struct tp_reg_base reg_tx_lane_cdb[MAX_NUM_LANES];
+	struct tp_reg_base reg_rx_lane_cdb[MAX_NUM_LANES];
+	struct tp_reg_base reg_phy_pcs_lane_cdb[MAX_NUM_LANES];
+	struct tp_reg_field phy_pll_cfg;
+	struct tp_reg_field phy_pipe_cmn_ctrl1_0;
+	struct tp_reg_field cmn_cdiag_refclk_ovrd_4;
+
 	struct clk_hw_onecell_data *clk_hw_data;
+	struct tp_refclk_driver refclk_driver;
+	struct cdns_torrent_derived_refclk derived_refclk;
+	struct cdns_torrent_received_refclk received_refclk;
 };
 
 enum phy_powerstate {
@@ -455,12 +437,6 @@ struct cdns_torrent_data {
 	struct cdns_torrent_vals_table rx_ln_vals_tbl;
 };
 
-struct cdns_regmap_cdb_context {
-	struct device *dev;
-	void __iomem *base;
-	u8 reg_offset_shift;
-};
-
 static const struct cdns_torrent_vals *cdns_torrent_get_tbl_vals(const struct cdns_torrent_vals_table *tbl,
 								 enum cdns_torrent_ref_clk refclk0,
 								 enum cdns_torrent_ref_clk refclk1,
@@ -479,156 +455,6 @@ static const struct cdns_torrent_vals *cdns_torrent_get_tbl_vals(const struct cd
 	return NULL;
 }
 
-static int cdns_regmap_write(void *context, unsigned int reg, unsigned int val)
-{
-	struct cdns_regmap_cdb_context *ctx = context;
-	u32 offset = reg << ctx->reg_offset_shift;
-
-	writew(val, ctx->base + offset);
-
-	return 0;
-}
-
-static int cdns_regmap_read(void *context, unsigned int reg, unsigned int *val)
-{
-	struct cdns_regmap_cdb_context *ctx = context;
-	u32 offset = reg << ctx->reg_offset_shift;
-
-	*val = readw(ctx->base + offset);
-	return 0;
-}
-
-static int cdns_regmap_dptx_write(void *context, unsigned int reg,
-				  unsigned int val)
-{
-	struct cdns_regmap_cdb_context *ctx = context;
-	u32 offset = reg;
-
-	writel(val, ctx->base + offset);
-
-	return 0;
-}
-
-static int cdns_regmap_dptx_read(void *context, unsigned int reg,
-				 unsigned int *val)
-{
-	struct cdns_regmap_cdb_context *ctx = context;
-	u32 offset = reg;
-
-	*val = readl(ctx->base + offset);
-	return 0;
-}
-
-#define TORRENT_TX_LANE_CDB_REGMAP_CONF(n) \
-{ \
-	.name = "torrent_tx_lane" n "_cdb", \
-	.reg_stride = 1, \
-	.fast_io = true, \
-	.reg_write = cdns_regmap_write, \
-	.reg_read = cdns_regmap_read, \
-}
-
-#define TORRENT_RX_LANE_CDB_REGMAP_CONF(n) \
-{ \
-	.name = "torrent_rx_lane" n "_cdb", \
-	.reg_stride = 1, \
-	.fast_io = true, \
-	.reg_write = cdns_regmap_write, \
-	.reg_read = cdns_regmap_read, \
-}
-
-static const struct regmap_config cdns_torrent_tx_lane_cdb_config[] = {
-	TORRENT_TX_LANE_CDB_REGMAP_CONF("0"),
-	TORRENT_TX_LANE_CDB_REGMAP_CONF("1"),
-	TORRENT_TX_LANE_CDB_REGMAP_CONF("2"),
-	TORRENT_TX_LANE_CDB_REGMAP_CONF("3"),
-};
-
-static const struct regmap_config cdns_torrent_rx_lane_cdb_config[] = {
-	TORRENT_RX_LANE_CDB_REGMAP_CONF("0"),
-	TORRENT_RX_LANE_CDB_REGMAP_CONF("1"),
-	TORRENT_RX_LANE_CDB_REGMAP_CONF("2"),
-	TORRENT_RX_LANE_CDB_REGMAP_CONF("3"),
-};
-
-static const struct regmap_config cdns_torrent_common_cdb_config = {
-	.name = "torrent_common_cdb",
-	.reg_stride = 1,
-	.fast_io = true,
-	.reg_write = cdns_regmap_write,
-	.reg_read = cdns_regmap_read,
-};
-
-#define TORRENT_PHY_PCS_LANE_CDB_REGMAP_CONF(n) \
-{ \
-	.name = "torrent_phy_pcs_lane" n "_cdb", \
-	.reg_stride = 1, \
-	.fast_io = true, \
-	.reg_write = cdns_regmap_write, \
-	.reg_read = cdns_regmap_read, \
-}
-
-static const struct regmap_config cdns_torrent_phy_pcs_lane_cdb_config[] = {
-	TORRENT_PHY_PCS_LANE_CDB_REGMAP_CONF("0"),
-	TORRENT_PHY_PCS_LANE_CDB_REGMAP_CONF("1"),
-	TORRENT_PHY_PCS_LANE_CDB_REGMAP_CONF("2"),
-	TORRENT_PHY_PCS_LANE_CDB_REGMAP_CONF("3"),
-};
-
-static const struct regmap_config cdns_torrent_phy_pcs_cmn_cdb_config = {
-	.name = "torrent_phy_pcs_cmn_cdb",
-	.reg_stride = 1,
-	.fast_io = true,
-	.reg_write = cdns_regmap_write,
-	.reg_read = cdns_regmap_read,
-};
-
-static const struct regmap_config cdns_torrent_phy_pma_cmn_cdb_config = {
-	.name = "torrent_phy_pma_cmn_cdb",
-	.reg_stride = 1,
-	.fast_io = true,
-	.reg_write = cdns_regmap_write,
-	.reg_read = cdns_regmap_read,
-};
-
-static const struct regmap_config cdns_torrent_dptx_phy_config = {
-	.name = "torrent_dptx_phy",
-	.reg_stride = 1,
-	.fast_io = true,
-	.reg_write = cdns_regmap_dptx_write,
-	.reg_read = cdns_regmap_dptx_read,
-};
-
-/* PHY mmr access functions */
-
-static void cdns_torrent_phy_write(struct regmap *regmap, u32 offset, u32 val)
-{
-	regmap_write(regmap, offset, val);
-}
-
-static u32 cdns_torrent_phy_read(struct regmap *regmap, u32 offset)
-{
-	unsigned int val;
-
-	regmap_read(regmap, offset, &val);
-	return val;
-}
-
-/* DPTX mmr access functions */
-
-static void cdns_torrent_dp_write(struct regmap *regmap, u32 offset, u32 val)
-{
-	regmap_write(regmap, offset, val);
-}
-
-static u32 cdns_torrent_dp_read(struct regmap *regmap, u32 offset)
-{
-	u32 val;
-
-	regmap_read(regmap, offset, &val);
-	return val;
-}
-
 /*
  * Structure used to store values of PHY registers for voltage-related
  * coefficients, for particular voltage swing and pre-emphasis level. Values
@@ -693,6 +519,110 @@ static const struct coefficients vltg_coeff[4][4] = {
 	}
 };
 
+/* ***************************************************************************
+ * Low-level helpers to access the PHY registers (read/write/field)
+ * and to get the standard, revision and technology string names.
+ * ***************************************************************************
+ */
+
+static void tp_reg_base_init(const struct tp_data *tp_data, u32 block_offset,
+			     struct tp_reg_base *ctx)
+{
+	ctx->base = tp_data->sd_base + block_offset;
+	ctx->reg_offset_shift = tp_data->init_data->reg_offset_shift;
+	ctx->block_off = block_offset;
+	ctx->dev = tp_data->dev;
+}
+
+static void tp_reg_write(const struct tp_reg_base *ctx, u32 reg, u16 val)
+{
+	u32 offset = reg << ctx->reg_offset_shift;
+
+	writew(val, ctx->base + offset);
+	dev_dbg(ctx->dev, "write: 0x%08X = 0x%04X\n", ctx->block_off + offset, val);
+}
+
+static u16 tp_reg_read(const struct tp_reg_base *ctx, u32 reg)
+{
+	u32 offset = reg << ctx->reg_offset_shift;
+	u16 val = readw(ctx->base + offset);
+
+	dev_dbg(ctx->dev, "read: 0x%08X = 0x%04X\n", ctx->block_off + offset, val);
+	return val;
+}
+
+static void tp_reg_set_bits(const struct tp_reg_base *ctx, u32 reg, u16 bits)
+{
+	u16 val = tp_reg_read(ctx, reg);
+
+	if ((val & bits) != bits) {
+		val |= bits;
+		tp_reg_write(ctx, reg, val);
+	}
+}
+
+static void tp_reg_clear_bits(const struct tp_reg_base *ctx, u32 reg, u16 bits)
+{
+	u16 val = tp_reg_read(ctx, reg);
+
+	if ((val & bits) != 0) {
+		val &= ~bits;
+		tp_reg_write(ctx, reg, val);
+	}
+}
+
+static void tp_reg_field_init(const struct tp_reg_base *ctx, u32 reg, u16 mask,
+			      struct tp_reg_field *field)
+{
+	u32 offset = reg << ctx->reg_offset_shift;
+
+	field->reg_addr = ctx->base + offset;
+	field->mask = mask;
+	field->reg_off = ctx->block_off + offset;
+	field->dev = ctx->dev;
+}
+
+static u16 tp_reg_field_read(const struct tp_reg_field *field)
+{
+	u16 val = readw(field->reg_addr);
+
+	dev_dbg(field->dev, "read (field): 0x%08X = 0x%04X\n", field->reg_off, val);
+	val &= field->mask;
+	return val >> __ffs(field->mask);
+}
+
+static void tp_reg_field_write(const struct tp_reg_field *field, u16 val)
+{
+	u16 reg_val = readw(field->reg_addr);
+
+	reg_val &= ~field->mask;
+	reg_val |= val << __ffs(field->mask);
+	dev_dbg(field->dev, "write (field): 0x%08X = 0x%04X\n", field->reg_off, reg_val);
+	writew(reg_val, field->reg_addr);
+}
+
+static void tp_reg_dptx_write(const struct tp_data *tp_data, u32 reg, u32 val)
+{
+	writel(val, tp_data->base + reg);
+	dev_dbg(tp_data->dev, "write (dptx): 0x%08X = 0x%08X\n", reg, val);
+}
+
+static u32 tp_reg_dptx_read(const struct tp_data *tp_data, u32 reg)
+{
+	u32 val = readl(tp_data->base + reg);
+
+	dev_dbg(tp_data->dev, "read (dptx): 0x%08X = 0x%08X\n", reg, val);
+	return val;
+}
+
+static void tp_dptx_deassert_phy_reset(const struct tp_data *tp_data)
+{
+	u32 val = tp_reg_dptx_read(tp_data, PHY_RESET);
+
+	if ((val & 0x0100) == 0)
+		tp_reg_dptx_write(tp_data, PHY_RESET, val | 0x0100);
+}
+
 static const char *cdns_torrent_get_phy_type(enum cdns_torrent_phy_type phy_type)
 {
 	switch (phy_type) {
@@ -730,39 +660,39 @@ static
 void cdns_torrent_dp_enable_ssc_19_2mhz(struct tp_data *tp_data,
 					u32 ctrl2_val, u32 ctrl3_val)
 {
-	struct regmap *regmap = tp_data->regmap_common_cdb;
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
 
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, 0x0001);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, ctrl2_val);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, ctrl3_val);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL4_M0, 0x0003);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, 0x0001);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, ctrl2_val);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, ctrl3_val);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL4_M0, 0x0003);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0001);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, ctrl2_val);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, ctrl3_val);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0003);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0001);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, ctrl2_val);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, ctrl3_val);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0003);
 }
 
 static
 void cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(struct tp_data *tp_data,
 					     u32 rate, bool ssc)
 {
-	struct regmap *regmap = tp_data->regmap_common_cdb;
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
 
 	/* Assumes 19.2 MHz refclock */
 	switch (rate) {
 	/* Setting VCO for 10.8GHz */
 	case 2700:
 	case 5400:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x0119);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x4000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x00BC);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0012);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x0119);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x4000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x00BC);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0012);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0119);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x4000);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x00BC);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0012);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0119);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x4000);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x00BC);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0012);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x033A, 0x006A);
 		break;
@@ -770,77 +700,77 @@ void cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(struct tp_data *tp_data,
 	case 1620:
 	case 2430:
 	case 3240:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x01FA);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x4000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x0152);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x01FA);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x4000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x0152);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01FA);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x4000);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0152);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01FA);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x4000);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0152);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x05DD, 0x0069);
 		break;
 	/* Setting VCO for 8.64GHz */
 	case 2160:
 	case 4320:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x01C2);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x012C);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x01C2);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x012C);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01C2);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x012C);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01C2);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x012C);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x0536, 0x0069);
 		break;
 	/* Setting VCO for 8.1GHz */
 	case 8100:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x01A5);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0xE000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x011A);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x01A5);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0xE000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x011A);
-		cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01A5);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0xE000);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x011A);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01A5);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0xE000);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x011A);
+		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x04D7, 0x006A);
 		break;
 	}
 
 	if (ssc) {
-		cdns_torrent_phy_write(regmap, CMN_PLL0_VCOCAL_PLLCNT_START, 0x025E);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_LOCK_PLLCNT_THR, 0x0005);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_VCOCAL_PLLCNT_START, 0x025E);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_LOCK_PLLCNT_THR, 0x0005);
+		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x025E);
+		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0005);
+		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x025E);
+		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0005);
 	} else {
-		cdns_torrent_phy_write(regmap, CMN_PLL0_VCOCAL_PLLCNT_START, 0x0260);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_VCOCAL_PLLCNT_START, 0x0260);
+		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x0260);
+		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x0260);
 		/* Set reset register values to disable SSC */
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL2_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL3_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL4_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_LOCK_PLLCNT_THR, 0x0003);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL2_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL3_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL4_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_LOCK_PLLCNT_THR, 0x0003);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL2_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL3_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0003);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL2_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL3_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0003);
 	}
 
-	cdns_torrent_phy_write(regmap, CMN_PLL0_LOCK_REFCNT_START, 0x0099);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_LOCK_PLLCNT_START, 0x0099);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_LOCK_REFCNT_START, 0x0099);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_LOCK_PLLCNT_START, 0x0099);
+	tp_reg_write(reg_base, CMN_PLL0_LOCK_REFCNT_START, 0x0099);
+	tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_START, 0x0099);
+	tp_reg_write(reg_base, CMN_PLL1_LOCK_REFCNT_START, 0x0099);
+	tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_START, 0x0099);
 }
 
 /*
@@ -850,37 +780,37 @@ void cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(struct tp_data *tp_data,
 static void cdns_torrent_dp_enable_ssc_25mhz(struct tp_data *tp_data,
 					     u32 ctrl2_val)
 {
-	struct regmap *regmap = tp_data->regmap_common_cdb;
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
 
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, 0x0001);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, ctrl2_val);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, 0x007F);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL4_M0, 0x0003);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, 0x0001);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, ctrl2_val);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, 0x007F);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL4_M0, 0x0003);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0001);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, ctrl2_val);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x007F);
+	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0003);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0001);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, ctrl2_val);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x007F);
+	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0003);
 }
 
 static
 void cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(struct tp_data *tp_data,
 					   u32 rate, bool ssc)
 {
-	struct regmap *regmap = tp_data->regmap_common_cdb;
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
 
 	/* Assumes 25 MHz refclock */
 	switch (rate) {
 	/* Setting VCO for 10.8GHz */
 	case 2700:
 	case 5400:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x01B0);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x0120);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x01B0);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x0120);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01B0);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0120);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01B0);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0120);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x0423);
 		break;
@@ -888,89 +818,81 @@ void cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(struct tp_data *tp_data,
 	case 1620:
 	case 2430:
 	case 3240:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x0184);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0xCCCD);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x0104);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x0184);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0xCCCD);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x0104);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0184);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0xCCCD);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0104);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0184);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0xCCCD);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0104);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x03B9);
 		break;
 	/* Setting VCO for 8.64GHz */
 	case 2160:
 	case 4320:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x0159);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x999A);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x00E7);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x0159);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x999A);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x00E7);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0159);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x999A);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x00E7);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0159);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x999A);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x00E7);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x034F);
 		break;
 	/* Setting VCO for 8.1GHz */
 	case 8100:
-		cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x0144);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x00D8);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x0144);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x00D8);
+		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0144);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x00D8);
+		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0144);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x00D8);
 		if (ssc)
 			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x031A);
 		break;
 	}
 
-	cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-	cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
+	tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
+	tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
 
 	if (ssc) {
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL0_VCOCAL_PLLCNT_START, 0x0315);
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL0_LOCK_PLLCNT_THR, 0x0005);
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL1_VCOCAL_PLLCNT_START, 0x0315);
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL1_LOCK_PLLCNT_THR, 0x0005);
+		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x0315);
+		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0005);
+		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x0315);
+		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0005);
 	} else {
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL0_VCOCAL_PLLCNT_START, 0x0317);
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL1_VCOCAL_PLLCNT_START, 0x0317);
+		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x0317);
+		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x0317);
 		/* Set reset register values to disable SSC */
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL1_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL2_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL3_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL0_SS_CTRL4_M0, 0x0000);
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL0_LOCK_PLLCNT_THR, 0x0003);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL1_M0, 0x0002);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL2_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL3_M0, 0x0000);
-		cdns_torrent_phy_write(regmap, CMN_PLL1_SS_CTRL4_M0, 0x0000);
-		cdns_torrent_phy_write(regmap,
-				       CMN_PLL1_LOCK_PLLCNT_THR, 0x0003);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL2_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL3_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0003);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0002);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL2_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL3_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0000);
+		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0003);
 	}
 
-	cdns_torrent_phy_write(regmap, CMN_PLL0_LOCK_REFCNT_START, 0x00C7);
-	cdns_torrent_phy_write(regmap, CMN_PLL0_LOCK_PLLCNT_START, 0x00C7);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_LOCK_REFCNT_START, 0x00C7);
-	cdns_torrent_phy_write(regmap, CMN_PLL1_LOCK_PLLCNT_START, 0x00C7);
+	tp_reg_write(reg_base, CMN_PLL0_LOCK_REFCNT_START, 0x00C7);
+	tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_START, 0x00C7);
+	tp_reg_write(reg_base, CMN_PLL1_LOCK_REFCNT_START, 0x00C7);
+	tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_START, 0x00C7);
 }
 
 static
 void cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(struct tp_data *tp_data,
 					    u32 rate, bool ssc)
 {
-	struct regmap *regmap = tp_data->regmap_common_cdb;
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
 
 	/* Assumes 100 MHz refclock */
 	switch (rate) {
@@ -978,12 +900,12 @@ void cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(struct tp_data *tp_data,
 	case 2700:
 	case 5400:
 		if (tp_data->dp_pll & DP_PLL0)
-			cdns_torrent_phy_write(regmap, CMN_PLL0_DSM_FBH_OVRD_M0, 0x0022);
+			tp_reg_write(reg_base, CMN_PLL0_DSM_FBH_OVRD_M0, 0x0022);
 
 		if (tp_data->dp_pll & DP_PLL1) {
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0028);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_DSM_FBH_OVRD_M0, 0x0022);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_DSM_FBL_OVRD_M0, 0x000C);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0028);
+			tp_reg_write(reg_base, CMN_PLL1_DSM_FBH_OVRD_M0, 0x0022);
+			tp_reg_write(reg_base, CMN_PLL1_DSM_FBL_OVRD_M0, 0x000C);
 		}
 		break;
 	/* Setting VCO for 9.72GHz */
@@ -991,75 +913,75 @@ void cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(struct tp_data *tp_data,
 	case 2430:
 	case 3240:
 		if (tp_data->dp_pll & DP_PLL0) {
-			cdns_torrent_phy_write(regmap, CMN_PLL0_DSM_DIAG_M0, 0x0004);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x0061);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x3333);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x0042);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL0_DSM_DIAG_M0, 0x0004);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
+			tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0061);
+			tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x3333);
+			tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0042);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
 		}
 		if (tp_data->dp_pll & DP_PLL1) {
-			cdns_torrent_phy_write(regmap, CMN_PLL1_DSM_DIAG_M0, 0x0004);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x0061);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x3333);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x0042);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL1_DSM_DIAG_M0, 0x0004);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
+			tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0061);
+			tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x3333);
+			tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0042);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
 		}
 		break;
 	/* Setting VCO for 8.64GHz */
 	case 2160:
 	case 4320:
 		if (tp_data->dp_pll & DP_PLL0) {
-			cdns_torrent_phy_write(regmap, CMN_PLL0_DSM_DIAG_M0, 0x0004);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x0056);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVL_M0, 0x6666);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x003A);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL0_DSM_DIAG_M0, 0x0004);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
+			tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0056);
+			tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x6666);
+			tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x003A);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
 		}
 		if (tp_data->dp_pll & DP_PLL1) {
-			cdns_torrent_phy_write(regmap, CMN_PLL1_DSM_DIAG_M0, 0x0004);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x0056);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVL_M0, 0x6666);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x003A);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL1_DSM_DIAG_M0, 0x0004);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
+			tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0056);
+			tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x6666);
+			tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x003A);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
 		}
 		break;
 	/* Setting VCO for 8.1GHz */
 	case 8100:
 		if (tp_data->dp_pll & DP_PLL0) {
-			cdns_torrent_phy_write(regmap, CMN_PLL0_DSM_DIAG_M0, 0x0004);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_INTDIV_M0, 0x0051);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_FRACDIVH_M0, 0x0002);
-			cdns_torrent_phy_write(regmap, CMN_PLL0_HIGH_THR_M0, 0x0036);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL0_DSM_DIAG_M0, 0x0004);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
+			tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0051);
+			tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0036);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
 		}
 		if (tp_data->dp_pll & DP_PLL1) {
-			cdns_torrent_phy_write(regmap, CMN_PLL1_DSM_DIAG_M0, 0x0004);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_INTDIV_M0, 0x0051);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_FRACDIVH_M0, 0x0002);
-			cdns_torrent_phy_write(regmap, CMN_PLL1_HIGH_THR_M0, 0x0036);
-			cdns_torrent_phy_write(regmap, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL1_DSM_DIAG_M0, 0x0004);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
+			tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0051);
+			tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
+			tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0036);
+			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
 		}
 		break;
 	}
@@ -1093,7 +1015,7 @@ static int cdns_torrent_dp_get_pll(struct tp_data *tp_data,
 static int tp_dptx_set_pll_en(struct tp_data *tp_data, struct tp_link *link,
 			      struct phy_configure_opts_dp *dp, bool enable)
 {
-	struct regmap *regmap = tp_data->regmap_dptx_phy_reg;
+	void __iomem *addr;
 	u32 rd_val, pll_ack_val;
 	int ret;
 
@@ -1106,7 +1028,7 @@ static int tp_dptx_set_pll_en(struct tp_data *tp_data, struct tp_link *link,
 	u32 pll_val;
 
 	/* Select values of registers and mask, depending on enabled lane count. */
-	pll_val = cdns_torrent_dp_read(regmap, PHY_PMA_XCVR_PLLCLK_EN);
+	pll_val = tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_PLLCLK_EN);
 
 	if (enable) {
 		pll_bits = ((1 << dp->lanes) - 1);
@@ -1118,14 +1040,12 @@ static int tp_dptx_set_pll_en(struct tp_data *tp_data, struct tp_link *link,
 		pll_ack_val = 0;
 	}
 
-	cdns_torrent_dp_write(regmap, PHY_PMA_XCVR_PLLCLK_EN, pll_val);
+	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_PLLCLK_EN, pll_val);
 
 	/* Wait for acknowledgment from PHY. */
-	ret = regmap_read_poll_timeout(regmap,
-				       PHY_PMA_XCVR_PLLCLK_EN_ACK,
-				       rd_val,
-				       (rd_val & pll_bits) == pll_ack_val,
-				       0, POLL_TIMEOUT_US);
+	addr = tp_data->base + PHY_PMA_XCVR_PLLCLK_EN_ACK;
+	ret = readl_poll_timeout(addr, rd_val, (rd_val & pll_bits) == pll_ack_val, 0,
+				 POLL_TIMEOUT_US);
 	ndelay(100);
 	return ret;
 }
@@ -1134,12 +1054,12 @@ static int tp_dptx_set_power_state(struct tp_data *tp_data, struct tp_link *link
 				   u32 num_lanes, enum phy_powerstate powerstate)
 {
 	/* Register value for power state for a single byte. */
+	void __iomem *addr;
 	u32 value_part, i;
 	u32 value = 0;
 	u32 mask = 0;
 	u32 read_val;
 	int ret;
-	struct regmap *regmap = tp_data->regmap_dptx_phy_reg;
 
 	switch (powerstate) {
 	case (POWERSTATE_A0):
@@ -1162,32 +1082,32 @@ static int tp_dptx_set_power_state(struct tp_data *tp_data, struct tp_link *link
 	}
 
 	/* Set power state A<n>. */
-	cdns_torrent_dp_write(regmap, PHY_PMA_XCVR_POWER_STATE_REQ, value);
+	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_POWER_STATE_REQ, value);
+
 	/* Wait, until PHY acknowledges power state completion. */
-	ret = regmap_read_poll_timeout(regmap, PHY_PMA_XCVR_POWER_STATE_ACK,
-				       read_val, (read_val & mask) == value, 0,
-				       POLL_TIMEOUT_US);
+	addr = tp_data->base + PHY_PMA_XCVR_POWER_STATE_ACK;
+	ret = readl_poll_timeout(addr, read_val, (read_val & mask) == value, 0,
+				 POLL_TIMEOUT_US);
 	if (ret)
 		return ret;
 
-	cdns_torrent_dp_write(regmap, PHY_PMA_XCVR_POWER_STATE_REQ, 0x00000000);
+	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_POWER_STATE_REQ, 0x00000000);
 	ndelay(100);
 
 	return ret;
 }
 
-static int tp_dptx_wait_pma_cmn_ready(struct tp_data *tp_data)
+static int tp_dptx_wait_pma_cmn_ready(const struct tp_data *tp_data)
 {
+	void __iomem *addr;
 	unsigned int reg;
 	int ret;
-	struct regmap *regmap = tp_data->regmap_dptx_phy_reg;
 
-	ret = regmap_read_poll_timeout(regmap, PHY_PMA_CMN_READY, reg,
-				       reg & 1, 0, POLL_TIMEOUT_US);
-	if (ret == -ETIMEDOUT) {
-		dev_err(tp_data->dev,
-			"timeout waiting for PMA common ready\n");
-		return -ETIMEDOUT;
+	addr = tp_data->base + PHY_PMA_CMN_READY;
+	ret = readl_poll_timeout(addr, reg, reg & 1, 0, POLL_TIMEOUT_US);
+	if (ret < 0) {
+		dev_err(tp_data->dev, "timeout waiting for PMA common ready\n");
+		return ret;
 	}
 
 	return 0;
@@ -1195,20 +1115,18 @@ static int tp_dptx_wait_pma_cmn_ready(struct tp_data *tp_data)
 
 static int tp_dp_run(struct tp_data *tp_data, struct tp_link *link, u32 num_lanes)
 {
+	void __iomem *addr;
 	unsigned int read_val;
 	int ret;
-	struct regmap *regmap = tp_data->regmap_dptx_phy_reg;
 
 	/*
 	 * waiting for ACK of pma_xcvr_pllclk_en_ln_*, only for the
 	 * master lane
 	 */
-	ret = regmap_read_poll_timeout(regmap, PHY_PMA_XCVR_PLLCLK_EN_ACK,
-				       read_val, read_val & 1,
-				       0, POLL_TIMEOUT_US);
-	if (ret == -ETIMEDOUT) {
-		dev_err(tp_data->dev,
-			"timeout waiting for link PLL clock enable ack\n");
+	addr = tp_data->base + PHY_PMA_XCVR_PLLCLK_EN_ACK;
+	ret = readl_poll_timeout(addr, read_val, read_val & 1, 0, POLL_TIMEOUT_US);
+	if (ret < 0) {
+		dev_err(tp_data->dev, "timeout waiting for link PLL clock enable ack\n");
 		return ret;
 	}
 
@@ -1258,17 +1176,15 @@ static void cdns_torrent_dp_pma_cmn_rate(struct tp_data *tp_data,
 	}
 
 	if (tp_data->dp_pll & DP_PLL0)
-		cdns_torrent_phy_write(tp_data->regmap_common_cdb,
-				       CMN_PDIAG_PLL0_CLK_SEL_M0, clk_sel_val);
+		tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLL0_CLK_SEL_M0, clk_sel_val);
 
 	if (tp_data->dp_pll & DP_PLL1)
-		cdns_torrent_phy_write(tp_data->regmap_common_cdb,
-				       CMN_PDIAG_PLL1_CLK_SEL_M0, clk_sel_val);
+		tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLL1_CLK_SEL_M0, clk_sel_val);
 
 	/* PMA lane configuration to deal with multi-link operation */
 	for (i = 0; i < num_lanes; i++)
-		cdns_torrent_phy_write(tp_data->regmap_tx_lane_cdb[link->mlane + i],
-				       XCVR_DIAG_HSCLK_DIV, hsclk_div_val);
+		tp_reg_write(&tp_data->reg_tx_lane_cdb[link->mlane + i],
+			     XCVR_DIAG_HSCLK_DIV, hsclk_div_val);
 }
 
 /*
@@ -1278,18 +1194,18 @@ static void cdns_torrent_dp_pma_cmn_rate(struct tp_data *tp_data,
 static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 				struct phy_configure_opts_dp *dp)
 {
-	u32 read_val, field_val;
+	struct tp_reg_base *reg_base = &tp_data->reg_phy_pma_common_cdb;
+	u16 pll_mask;
+	u16 val;
 	int ret;
 
+	pll_mask = tp_data->dp_pll;
+
 	/*
 	 * Disable the associated PLL (cmn_pll0_en or cmn_pll1_en) before
 	 * re-programming the new data rate.
 	 */
-	ret = regmap_field_read(tp_data->phy_pma_pll_raw_ctrl, &field_val);
-	if (ret)
-		return ret;
-	field_val &= ~(tp_data->dp_pll);
-	regmap_field_write(tp_data->phy_pma_pll_raw_ctrl, field_val);
+	tp_reg_clear_bits(reg_base, PHY_PMA_PLL_RAW_CTRL, pll_mask);
 
 	/*
 	 * Wait for PLL ready de-assertion.
@@ -1297,19 +1213,15 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	 * For PLL1 - PHY_PMA_CMN_CTRL2[3] == 1
 	 */
 	if (tp_data->dp_pll & DP_PLL0) {
-		ret = regmap_field_read_poll_timeout(tp_data->phy_pma_cmn_ctrl_2,
-						     read_val,
-						     ((read_val >> 2) & 0x01) != 0,
-						     0, POLL_TIMEOUT_US);
+		ret = read_poll_timeout(tp_reg_read, val, ((val >> 2) & 1) != 0, 0,
+					POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
 		if (ret)
 			return ret;
 	}
 
 	if ((tp_data->dp_pll & DP_PLL1) && tp_data->nb_links != 1) {
-		ret = regmap_field_read_poll_timeout(tp_data->phy_pma_cmn_ctrl_2,
-						     read_val,
-						     ((read_val >> 3) & 0x01) != 0,
-						     0, POLL_TIMEOUT_US);
+		ret = read_poll_timeout(tp_reg_read, val, ((val >> 3) & 1) != 0, 0,
+					POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
 		if (ret)
 			return ret;
 	}
@@ -1329,11 +1241,7 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	cdns_torrent_dp_pma_cmn_rate(tp_data, link, dp->link_rate, dp->lanes);
 
 	/* Enable the associated PLL (cmn_pll0_en or cmn_pll1_en) */
-	ret = regmap_field_read(tp_data->phy_pma_pll_raw_ctrl, &field_val);
-	if (ret)
-		return ret;
-	field_val |= tp_data->dp_pll;
-	regmap_field_write(tp_data->phy_pma_pll_raw_ctrl, field_val);
+	tp_reg_set_bits(reg_base, PHY_PMA_PLL_RAW_CTRL, pll_mask);
 
 	/*
 	 * Wait for PLL ready assertion.
@@ -1341,21 +1249,20 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	 * For PLL1 - PHY_PMA_CMN_CTRL2[1] == 1
 	 */
 	if (tp_data->dp_pll & DP_PLL0) {
-		ret = regmap_field_read_poll_timeout(tp_data->phy_pma_cmn_ctrl_2,
-						     read_val,
-						     (read_val & 0x01) != 0,
-						     0, POLL_TIMEOUT_US);
+		ret = read_poll_timeout(tp_reg_read, val, (val & 1) != 0, 0,
+					 POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
 		if (ret)
 			return ret;
 	}
 
-	if ((tp_data->dp_pll & DP_PLL1) && tp_data->nb_links != 1)
-		ret = regmap_field_read_poll_timeout(tp_data->phy_pma_cmn_ctrl_2,
-						     read_val,
-						     ((read_val >> 1) & 0x01) != 0,
-						     0, POLL_TIMEOUT_US);
+	if ((tp_data->dp_pll & DP_PLL1) && tp_data->nb_links != 1) {
+		ret = read_poll_timeout(tp_reg_read, val, (val & 2) != 0, 0,
+					POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
+		if (ret)
+			return ret;
+	}
 
-	return ret;
+	return 0;
 }
 
 /* Verify, that parameters to configure PHY with are correct. */
@@ -1422,11 +1329,8 @@ static void cdns_torrent_dp_set_a0_pll(struct tp_data *tp_data,
 				       struct tp_link *link,
 				       u32 num_lanes)
 {
-	struct regmap *regmap = tp_data->regmap_dptx_phy_reg;
-	u32 pwr_state = cdns_torrent_dp_read(regmap,
-					     PHY_PMA_XCVR_POWER_STATE_REQ);
-	u32 pll_clk_en = cdns_torrent_dp_read(regmap,
-					      PHY_PMA_XCVR_PLLCLK_EN);
+	u32 pwr_state = tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_POWER_STATE_REQ);
+	u32 pll_clk_en = tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_PLLCLK_EN);
 	u32 i;
 
 	for (i = 0; i < num_lanes; i++) {
@@ -1436,8 +1340,8 @@ static void cdns_torrent_dp_set_a0_pll(struct tp_data *tp_data,
 		pll_clk_en &= ~(0x01U << (link->mlane + i));
 	}
 
-	cdns_torrent_dp_write(regmap, PHY_PMA_XCVR_POWER_STATE_REQ, pwr_state);
-	cdns_torrent_dp_write(regmap, PHY_PMA_XCVR_PLLCLK_EN, pll_clk_en);
+	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_POWER_STATE_REQ, pwr_state);
+	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_PLLCLK_EN, pll_clk_en);
 }
 
 /* Configure lane count as required. */
@@ -1446,14 +1350,13 @@ static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
 {
 	u32 value, i;
 	int ret;
-	struct regmap *regmap = tp_data->regmap_dptx_phy_reg;
 	u8 lane_mask = (1 << dp->lanes) - 1;
 	u8 pma_tx_elec_idle_mask = 0;
 	u32 clane = link->mlane;
 
 	lane_mask <<= clane;
 
-	value = cdns_torrent_dp_read(regmap, PHY_RESET);
+	value = tp_reg_dptx_read(tp_data, PHY_RESET);
 	/* clear pma_tx_elec_idle_ln_* bits. */
 	pma_tx_elec_idle_mask = ((1 << link->num_lanes) - 1) << clane;
 
@@ -1465,10 +1368,10 @@ static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
 	value |= ((~lane_mask) << PMA_TX_ELEC_IDLE_SHIFT) &
 		 pma_tx_elec_idle_mask;
 
-	cdns_torrent_dp_write(regmap, PHY_RESET, value);
+	tp_reg_dptx_write(tp_data, PHY_RESET, value);
 
 	/* reset the link by asserting master lane phy_l0*_reset_n low */
-	cdns_torrent_dp_write(regmap, PHY_RESET,
+	tp_reg_dptx_write(tp_data, PHY_RESET,
 			      value & (~(1 << clane)));
 
 	/*
@@ -1481,7 +1384,7 @@ static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
 	for (i = 1; i < link->num_lanes; i++)
 		value |= ((1 << (clane + i)) & lane_mask);
 
-	cdns_torrent_dp_write(regmap, PHY_RESET, value);
+	tp_reg_dptx_write(tp_data, PHY_RESET, value);
 
 	cdns_torrent_dp_set_a0_pll(tp_data, link, dp->lanes);
 
@@ -1492,7 +1395,7 @@ static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
 	for (i = 0; i < link->num_lanes; i++)
 		value |= ((1 << (clane + i)) & lane_mask);
 
-	cdns_torrent_dp_write(regmap, PHY_RESET, value);
+	tp_reg_dptx_write(tp_data, PHY_RESET, value);
 
 	/* Wait, until PHY gets ready after releasing PHY reset signal. */
 	ret = tp_dptx_wait_pma_cmn_ready(tp_data);
@@ -1502,9 +1405,9 @@ static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
 	ndelay(100);
 
 	/* release pma_xcvr_pllclk_en_ln_*, only for the master lane */
-	value = cdns_torrent_dp_read(regmap, PHY_PMA_XCVR_PLLCLK_EN);
+	value = tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_PLLCLK_EN);
 	value |= (1 << clane);
-	cdns_torrent_dp_write(regmap, PHY_PMA_XCVR_PLLCLK_EN, value);
+	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_PLLCLK_EN, value);
 
 	ret = tp_dp_run(tp_data, link, dp->lanes);
 
@@ -1545,46 +1448,34 @@ static int tp_dp_set_rate(struct tp_data *tp_data, struct tp_link *link,
 }
 
 /* Configure voltage swing and pre-emphasis for all enabled lanes. */
-static void tp_dp_set_voltages(struct tp_data *tp_data, struct tp_link *link,
-			       struct phy_configure_opts_dp *dp)
+static void tp_dp_set_voltages(const struct tp_data *tp_data, const struct tp_link *link,
+			       const struct phy_configure_opts_dp *dp)
 {
-	u8 lane;
-	u16 val;
+	for (u32 lane = 0; lane < dp->lanes; ++lane) {
+		const struct tp_reg_base *reg_base;
+		u16 val;
+
+		reg_base = &tp_data->reg_tx_lane_cdb[link->mlane + lane];
 
-	for (lane = 0; lane < dp->lanes; lane++) {
-		val = cdns_torrent_phy_read(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-					    TX_DIAG_ACYA);
 		/*
 		 * Write 1 to register bit TX_DIAG_ACYA[0] to freeze the
 		 * current state of the analog TX driver.
 		 */
-		val |= TX_DIAG_ACYA_HBDC_MASK;
-		cdns_torrent_phy_write(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-				       TX_DIAG_ACYA, val);
+		tp_reg_set_bits(reg_base, TX_DIAG_ACYA, TX_DIAG_ACYA_HBDC_MASK);
 
-		cdns_torrent_phy_write(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-				       TX_TXCC_CTRL, 0x08A4);
+		tp_reg_write(reg_base, TX_TXCC_CTRL, 0x08A4);
 		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].diag_tx_drv;
-		cdns_torrent_phy_write(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-				       DRV_DIAG_TX_DRV, val);
+		tp_reg_write(reg_base, DRV_DIAG_TX_DRV, val);
 		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].mgnfs_mult;
-		cdns_torrent_phy_write(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-				       TX_TXCC_MGNFS_MULT_000,
-				       val);
+		tp_reg_write(reg_base, TX_TXCC_MGNFS_MULT_000, val);
 		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].cpost_mult;
-		cdns_torrent_phy_write(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-				       TX_TXCC_CPOST_MULT_00,
-				       val);
+		tp_reg_write(reg_base, TX_TXCC_CPOST_MULT_00, val);
 
-		val = cdns_torrent_phy_read(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-					    TX_DIAG_ACYA);
 		/*
 		 * Write 0 to register bit TX_DIAG_ACYA[0] to allow the state of
 		 * analog TX driver to reflect the new programmed one.
 		 */
-		val &= ~TX_DIAG_ACYA_HBDC_MASK;
-		cdns_torrent_phy_write(tp_data->regmap_tx_lane_cdb[link->mlane + lane],
-				       TX_DIAG_ACYA, val);
+		tp_reg_clear_bits(reg_base, TX_DIAG_ACYA, TX_DIAG_ACYA_HBDC_MASK);
 	}
 }
 
@@ -1629,7 +1520,7 @@ static int tp_phy_on(struct phy *phy)
 {
 	struct tp_link *link = phy_get_drvdata(phy);
 	struct tp_data *tp_data = dev_get_drvdata(phy->dev.parent);
-	u32 read_val;
+	u16 val;
 	int ret;
 
 	if (tp_data->already_configured) {
@@ -1652,18 +1543,19 @@ static int tp_phy_on(struct phy *phy)
 	 * Wait for cmn_ready assertion
 	 * PHY_PMA_CMN_CTRL1[0] == 1
 	 */
-	ret = regmap_field_read_poll_timeout(tp_data->phy_pma_cmn_ctrl_1,
-					     read_val, read_val, 1000,
-					     PLL_LOCK_TIMEOUT);
+	ret = read_poll_timeout(tp_reg_read, val, val & 1, 1000, PLL_LOCK_TIMEOUT, false,
+				&tp_data->reg_phy_pma_common_cdb, PHY_PMA_CMN_CTRL1);
 	if (ret) {
 		dev_err(tp_data->dev, "Timeout waiting for CMN ready\n");
 		return ret;
 	}
 
 	if (link->phy_type == TYPE_PCIE || link->phy_type == TYPE_USB) {
-		ret = regmap_field_read_poll_timeout(tp_data->phy_pcs_iso_link_ctrl_1[link->mlane],
-						     read_val, !read_val, 1000,
-						     PLL_LOCK_TIMEOUT);
+		const struct tp_reg_base *reg_base = &tp_data->reg_phy_pcs_lane_cdb[link->mlane];
+
+		ret = read_poll_timeout(tp_reg_read, val, (val & 2) == 0, 1000,
+					PLL_LOCK_TIMEOUT, false, reg_base,
+					PHY_PCS_ISO_LINK_CTRL);
 		if (ret == -ETIMEDOUT) {
 			dev_err(tp_data->dev, "Timeout waiting for PHY status ready\n");
 			return ret;
@@ -1692,11 +1584,10 @@ static int tp_phy_off(struct phy *phy)
 static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 					struct tp_link *link)
 {
-	struct regmap *regmap = tp_data->regmap_dptx_phy_reg;
 	unsigned char lane_bits;
 	u32 val;
 
-	cdns_torrent_dp_write(regmap, PHY_AUX_CTRL, 0x0003); /* enable AUX */
+	tp_reg_dptx_write(tp_data, PHY_AUX_CTRL, 0x0003); /* enable AUX */
 
 	/*
 	 * Set lines power state to A0
@@ -1710,15 +1601,15 @@ static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 	 */
 	lane_bits = (1 << link->num_lanes) - 1;
 
-	val = cdns_torrent_dp_read(regmap, PHY_RESET);
+	val = tp_reg_dptx_read(tp_data, PHY_RESET);
 	val |= (0xF & lane_bits);
 	val &= ~(lane_bits << 4);
-	cdns_torrent_dp_write(regmap, PHY_RESET, val);
+	tp_reg_dptx_write(tp_data, PHY_RESET, val);
 
 	/* release pma_xcvr_pllclk_en_ln_*, only for the master lane */
-	val = cdns_torrent_dp_read(regmap, PHY_PMA_XCVR_PLLCLK_EN);
+	val = tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_PLLCLK_EN);
 	val |= 1;
-	cdns_torrent_dp_write(regmap, PHY_PMA_XCVR_PLLCLK_EN, val);
+	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_PLLCLK_EN, val);
 
 	/*
 	 * PHY PMA registers configuration functions
@@ -1741,7 +1632,7 @@ static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 				     link->num_lanes);
 
 	/* take out of reset */
-	regmap_field_write(tp_data->phy_reset_ctrl, 0x1);
+	tp_dptx_deassert_phy_reset(tp_data);
 }
 
 static int cdns_torrent_dp_start(struct tp_data *tp_data, struct tp_link *link, struct phy *phy)
@@ -1811,8 +1702,8 @@ static int tp_derived_refclk_enable(struct clk_hw *hw)
 {
 	struct cdns_torrent_derived_refclk *derived_refclk = to_cdns_torrent_derived_refclk(hw);
 
-	regmap_field_write(derived_refclk->cmn_cdiag_refclk_ovrd_4, 1);
-	regmap_field_write(derived_refclk->phy_pipe_cmn_ctrl1_0, 1);
+	tp_reg_field_write(derived_refclk->cmn_cdiag_refclk_ovrd_4, 1);
+	tp_reg_field_write(derived_refclk->phy_pipe_cmn_ctrl1_0, 1);
 
 	return 0;
 }
@@ -1821,17 +1712,16 @@ static void tp_derived_refclk_disable(struct clk_hw *hw)
 {
 	struct cdns_torrent_derived_refclk *derived_refclk = to_cdns_torrent_derived_refclk(hw);
 
-	regmap_field_write(derived_refclk->phy_pipe_cmn_ctrl1_0, 0);
-	regmap_field_write(derived_refclk->cmn_cdiag_refclk_ovrd_4, 0);
+	tp_reg_field_write(derived_refclk->phy_pipe_cmn_ctrl1_0, 0);
+	tp_reg_field_write(derived_refclk->cmn_cdiag_refclk_ovrd_4, 0);
 }
 
 static int tp_derived_refclk_is_enabled(struct clk_hw *hw)
 {
 	struct cdns_torrent_derived_refclk *derived_refclk = to_cdns_torrent_derived_refclk(hw);
-	int val;
-
-	regmap_field_read(derived_refclk->cmn_cdiag_refclk_ovrd_4, &val);
+	u16 val;
 
+	val = tp_reg_field_read(derived_refclk->cmn_cdiag_refclk_ovrd_4);
 	return !!val;
 }
 
@@ -1852,9 +1742,7 @@ static int tp_derived_refclk_register(struct tp_data *tp_data)
 	struct clk *clk;
 	int ret;
 
-	derived_refclk = devm_kzalloc_obj(dev, *derived_refclk);
-	if (!derived_refclk)
-		return -ENOMEM;
+	derived_refclk = &tp_data->derived_refclk;
 
 	snprintf(clk_name, sizeof(clk_name), "%s_%s", dev_name(dev),
 		 tp_clk_names[CDNS_TORRENT_DERIVED_REFCLK]);
@@ -1876,8 +1764,8 @@ static int tp_derived_refclk_register(struct tp_data *tp_data)
 	init->flags = 0;
 	init->name = clk_name;
 
-	derived_refclk->phy_pipe_cmn_ctrl1_0 = tp_data->phy_pipe_cmn_ctrl1_0;
-	derived_refclk->cmn_cdiag_refclk_ovrd_4 = tp_data->cmn_cdiag_refclk_ovrd_4;
+	derived_refclk->phy_pipe_cmn_ctrl1_0 = &tp_data->phy_pipe_cmn_ctrl1_0;
+	derived_refclk->cmn_cdiag_refclk_ovrd_4 = &tp_data->cmn_cdiag_refclk_ovrd_4;
 
 	derived_refclk->hw.init = init;
 
@@ -1895,8 +1783,7 @@ static int tp_received_refclk_enable(struct clk_hw *hw)
 {
 	struct cdns_torrent_received_refclk *received_refclk = to_cdns_torrent_received_refclk(hw);
 
-	regmap_field_write(received_refclk->phy_pipe_cmn_ctrl1_0, 1);
-
+	tp_reg_field_write(received_refclk->phy_pipe_cmn_ctrl1_0, 1);
 	return 0;
 }
 
@@ -1904,16 +1791,16 @@ static void tp_received_refclk_disable(struct clk_hw *hw)
 {
 	struct cdns_torrent_received_refclk *received_refclk = to_cdns_torrent_received_refclk(hw);
 
-	regmap_field_write(received_refclk->phy_pipe_cmn_ctrl1_0, 0);
+	tp_reg_field_write(received_refclk->phy_pipe_cmn_ctrl1_0, 0);
 }
 
 static int tp_received_refclk_is_enabled(struct clk_hw *hw)
 {
 	struct cdns_torrent_received_refclk *received_refclk = to_cdns_torrent_received_refclk(hw);
-	int val, cmn_val;
+	u16 val, cmn_val;
 
-	regmap_field_read(received_refclk->phy_pipe_cmn_ctrl1_0, &val);
-	regmap_field_read(received_refclk->cmn_cdiag_refclk_ovrd_4, &cmn_val);
+	val = tp_reg_field_read(received_refclk->phy_pipe_cmn_ctrl1_0);
+	cmn_val = tp_reg_field_read(received_refclk->cmn_cdiag_refclk_ovrd_4);
 
 	return val && !cmn_val;
 }
@@ -1935,9 +1822,7 @@ static int tp_received_refclk_register(struct tp_data *tp_data)
 	struct clk *clk;
 	int ret;
 
-	received_refclk = devm_kzalloc_obj(dev, *received_refclk);
-	if (!received_refclk)
-		return -ENOMEM;
+	received_refclk = &tp_data->received_refclk;
 
 	snprintf(clk_name, sizeof(clk_name), "%s_%s", dev_name(dev),
 		 tp_clk_names[CDNS_TORRENT_RECEIVED_REFCLK]);
@@ -1959,8 +1844,8 @@ static int tp_received_refclk_register(struct tp_data *tp_data)
 	init->flags = 0;
 	init->name = clk_name;
 
-	received_refclk->phy_pipe_cmn_ctrl1_0 = tp_data->phy_pipe_cmn_ctrl1_0;
-	received_refclk->cmn_cdiag_refclk_ovrd_4 = tp_data->cmn_cdiag_refclk_ovrd_4;
+	received_refclk->phy_pipe_cmn_ctrl1_0 = &tp_data->phy_pipe_cmn_ctrl1_0;
+	received_refclk->cmn_cdiag_refclk_ovrd_4 = &tp_data->cmn_cdiag_refclk_ovrd_4;
 
 	received_refclk->hw.init = init;
 
@@ -1976,48 +1861,48 @@ static int tp_received_refclk_register(struct tp_data *tp_data)
 
 static int tp_refclk_driver_enable(struct clk_hw *hw)
 {
-	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
+	struct tp_refclk_driver *refclk = tp_refclk_driver_to_clk_data(hw);
 
-	regmap_field_write(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_6], 0);
-	regmap_field_write(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_5], 1);
-	regmap_field_write(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1], 0);
+	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_6], 0);
+	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_5], 1);
+	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1], 0);
 
 	return 0;
 }
 
 static void tp_refclk_driver_disable(struct clk_hw *hw)
 {
-	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
+	struct tp_refclk_driver *refclk = tp_refclk_driver_to_clk_data(hw);
 
-	regmap_field_write(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1], 1);
+	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1], 1);
 }
 
 static int tp_refclk_driver_is_enabled(struct clk_hw *hw)
 {
-	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
-	int val;
-
-	regmap_field_read(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1], &val);
+	struct tp_refclk_driver *refclk = tp_refclk_driver_to_clk_data(hw);
+	u16 val;
 
+	val = tp_reg_field_read(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1]);
 	return !val;
 }
 
 static u8 tp_refclk_driver_get_parent(struct clk_hw *hw)
 {
-	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
-	unsigned int val;
+	struct tp_refclk_driver *refclk = tp_refclk_driver_to_clk_data(hw);
+	u16 val;
 
-	regmap_field_read(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], &val);
+	val = tp_reg_field_read(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4]);
 	return clk_mux_val_to_index(hw, tp_refclk_driver_mux_table, 0, val);
 }
 
 static int tp_refclk_driver_set_parent(struct clk_hw *hw, u8 index)
 {
-	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
-	unsigned int val;
+	struct tp_refclk_driver *refclk = tp_refclk_driver_to_clk_data(hw);
+	u16 val;
 
 	val = tp_refclk_driver_mux_table[index];
-	return regmap_field_write(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], val);
+	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], val);
+	return 0;
 }
 
 static const struct clk_ops tp_refclk_driver_ops = {
@@ -2033,18 +1918,14 @@ static int tp_refclk_driver_register(struct tp_data *tp_data)
 {
 	struct tp_refclk_driver *refclk_driver;
 	struct device *dev = tp_data->dev;
-	struct regmap_field *field;
 	struct clk_init_data *init;
 	const char **parent_names;
 	unsigned int num_parents;
-	struct regmap *regmap;
 	char clk_name[100];
 	struct clk_hw *hw;
 	int i, ret;
 
-	refclk_driver = devm_kzalloc_obj(dev, *refclk_driver);
-	if (!refclk_driver)
-		return -ENOMEM;
+	refclk_driver = &tp_data->refclk_driver;
 
 	num_parents = ARRAY_SIZE(tp_refclk_driver_parent_idx);
 	parent_names = devm_kzalloc(dev, (sizeof(char *) * num_parents), GFP_KERNEL);
@@ -2071,19 +1952,8 @@ static int tp_refclk_driver_register(struct tp_data *tp_data)
 	init->num_parents = num_parents;
 	init->name = clk_name;
 
-	regmap = tp_data->regmap_common_cdb;
-
-	for (i = 0; i < TP_REFCLK_OUT_NUM_CMN_CONFIG; i++) {
-		field = devm_regmap_field_alloc(dev, regmap, refclk_out_cmn_cfg[i]);
-		if (IS_ERR(field)) {
-			dev_err(dev, "Refclk driver CMN reg field init failed\n");
-			return PTR_ERR(field);
-		}
-		refclk_driver->cmn_fields[i] = field;
-	}
-
 	/* Enable Derived reference clock as default */
-	regmap_field_write(refclk_driver->cmn_fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], 1);
+	tp_reg_field_write(&refclk_driver->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4], 1);
 
 	refclk_driver->hw.init = init;
 
@@ -2103,210 +1973,58 @@ static int tp_refclk_driver_register(struct tp_data *tp_data)
  * ***************************************************************************
  */
 
-static struct regmap *cdns_regmap_init(struct device *dev, void __iomem *base,
-				       u32 block_offset,
-				       u8 reg_offset_shift,
-				       const struct regmap_config *config)
+static void tp_reg_fields_init(struct tp_data *tp_data)
 {
-	struct cdns_regmap_cdb_context *ctx;
+	tp_reg_field_init(&tp_data->reg_phy_pcs_common_cdb, PHY_PLL_CFG, GENMASK_U16(1, 0),
+			  &tp_data->phy_pll_cfg);
 
-	ctx = devm_kzalloc_obj(dev, *ctx);
-	if (!ctx)
-		return ERR_PTR(-ENOMEM);
+	tp_reg_field_init(&tp_data->reg_phy_pcs_common_cdb, PHY_PIPE_CMN_CTRL1,
+			  GENMASK_U16(0, 0), &tp_data->phy_pipe_cmn_ctrl1_0);
 
-	ctx->dev = dev;
-	ctx->base = base + block_offset;
-	ctx->reg_offset_shift = reg_offset_shift;
+	tp_reg_field_init(&tp_data->reg_common_cdb, CMN_CDIAG_REFCLK_OVRD, GENMASK_U16(4, 4),
+			  &tp_data->cmn_cdiag_refclk_ovrd_4);
 
-	return devm_regmap_init(dev, NULL, ctx, config);
-}
-
-static int cdns_torrent_dp_regfield_init(struct tp_data *tp_data)
-{
-	struct device *dev = tp_data->dev;
-	struct regmap_field *field;
-	struct regmap *regmap;
-
-	regmap = tp_data->regmap_dptx_phy_reg;
-	field = devm_regmap_field_alloc(dev, regmap, phy_reset_ctrl);
-	if (IS_ERR(field)) {
-		dev_err(dev, "PHY_RESET reg field init failed\n");
-		return PTR_ERR(field);
-	}
-	tp_data->phy_reset_ctrl = field;
-
-	return 0;
-}
-
-static int cdns_torrent_regfield_init(struct tp_data *tp_data)
-{
-	struct device *dev = tp_data->dev;
-	struct regmap_field *field;
-	struct regmap *regmap;
-	int i;
-
-	regmap = tp_data->regmap_phy_pcs_common_cdb;
-	field = devm_regmap_field_alloc(dev, regmap, phy_pll_cfg);
-	if (IS_ERR(field)) {
-		dev_err(dev, "PHY_PLL_CFG reg field init failed\n");
-		return PTR_ERR(field);
-	}
-	tp_data->phy_pll_cfg = field;
-
-	regmap = tp_data->regmap_phy_pcs_common_cdb;
-	field = devm_regmap_field_alloc(dev, regmap, phy_pipe_cmn_ctrl1_0);
-	if (IS_ERR(field)) {
-		dev_err(dev, "phy_pipe_cmn_ctrl1_0 reg field init failed\n");
-		return PTR_ERR(field);
-	}
-	tp_data->phy_pipe_cmn_ctrl1_0 = field;
-
-	regmap = tp_data->regmap_common_cdb;
-	field = devm_regmap_field_alloc(dev, regmap, cmn_cdiag_refclk_ovrd_4);
-	if (IS_ERR(field)) {
-		dev_err(dev, "cmn_cdiag_refclk_ovrd_4 reg field init failed\n");
-		return PTR_ERR(field);
-	}
-	tp_data->cmn_cdiag_refclk_ovrd_4 = field;
-
-	regmap = tp_data->regmap_phy_pma_common_cdb;
-	field = devm_regmap_field_alloc(dev, regmap, phy_pma_cmn_ctrl_1);
-	if (IS_ERR(field)) {
-		dev_err(dev, "PHY_PMA_CMN_CTRL1 reg field init failed\n");
-		return PTR_ERR(field);
-	}
-	tp_data->phy_pma_cmn_ctrl_1 = field;
+	tp_reg_field_init(&tp_data->reg_common_cdb, CMN_CDIAG_REFCLK_DRV0_CTRL,
+			  GENMASK_U16(1, 1),
+			  &tp_data->refclk_driver.fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1]);
 
-	regmap = tp_data->regmap_phy_pma_common_cdb;
-	field = devm_regmap_field_alloc(dev, regmap, phy_pma_cmn_ctrl_2);
-	if (IS_ERR(field)) {
-		dev_err(dev, "PHY_PMA_CMN_CTRL2 reg field init failed\n");
-		return PTR_ERR(field);
-	}
-	tp_data->phy_pma_cmn_ctrl_2 = field;
+	tp_reg_field_init(&tp_data->reg_common_cdb, CMN_CDIAG_REFCLK_DRV0_CTRL,
+			  GENMASK_U16(4, 4),
+			  &tp_data->refclk_driver.fields[CMN_CDIAG_REFCLK_DRV0_CTRL_4]);
 
-	regmap = tp_data->regmap_phy_pma_common_cdb;
-	field = devm_regmap_field_alloc(dev, regmap, phy_pma_pll_raw_ctrl);
-	if (IS_ERR(field)) {
-		dev_err(dev, "PHY_PMA_PLL_RAW_CTRL reg field init failed\n");
-		return PTR_ERR(field);
-	}
-	tp_data->phy_pma_pll_raw_ctrl = field;
+	tp_reg_field_init(&tp_data->reg_common_cdb, CMN_CDIAG_REFCLK_DRV0_CTRL,
+			  GENMASK_U16(5, 5),
+			  &tp_data->refclk_driver.fields[CMN_CDIAG_REFCLK_DRV0_CTRL_5]);
 
-	for (i = 0; i < MAX_NUM_LANES; i++) {
-		regmap = tp_data->regmap_phy_pcs_lane_cdb[i];
-		field = devm_regmap_field_alloc(dev, regmap, phy_pcs_iso_link_ctrl_1);
-		if (IS_ERR(field)) {
-			dev_err(dev, "PHY_PCS_ISO_LINK_CTRL reg field init for ln %d failed\n", i);
-			return PTR_ERR(field);
-		}
-		tp_data->phy_pcs_iso_link_ctrl_1[i] = field;
-	}
-
-	return 0;
+	tp_reg_field_init(&tp_data->reg_common_cdb, CMN_CDIAG_REFCLK_DRV0_CTRL,
+			  GENMASK_U16(6, 6),
+			  &tp_data->refclk_driver.fields[CMN_CDIAG_REFCLK_DRV0_CTRL_6]);
 }
 
-static int cdns_torrent_dp_regmap_init(struct tp_data *tp_data)
+static void tp_reg_bases_init(struct tp_data *tp_data)
 {
-	void __iomem *base = tp_data->base;
-	struct device *dev = tp_data->dev;
-	struct regmap *regmap;
-	u8 reg_offset_shift;
 	u32 block_offset;
+	u8 block_shift = tp_data->init_data->block_offset_shift;
+	u8 reg_shift = tp_data->init_data->reg_offset_shift;
 
-	reg_offset_shift = tp_data->init_data->reg_offset_shift;
+	for (u32 i = 0; i < MAX_NUM_LANES; ++i) {
+		block_offset = TORRENT_TX_LANE_CDB_OFFSET(i, block_shift, reg_shift);
+		tp_reg_base_init(tp_data, block_offset, &tp_data->reg_tx_lane_cdb[i]);
 
-	block_offset = TORRENT_DPTX_PHY_OFFSET;
-	regmap = cdns_regmap_init(dev, base, block_offset,
-				  reg_offset_shift,
-				  &cdns_torrent_dptx_phy_config);
-	if (IS_ERR(regmap)) {
-		dev_err(dev, "Failed to init DPTX PHY regmap\n");
-		return PTR_ERR(regmap);
-	}
-	tp_data->regmap_dptx_phy_reg = regmap;
+		block_offset = TORRENT_RX_LANE_CDB_OFFSET(i, block_shift, reg_shift);
+		tp_reg_base_init(tp_data, block_offset, &tp_data->reg_rx_lane_cdb[i]);
 
-	return 0;
-}
-
-static int cdns_torrent_regmap_init(struct tp_data *tp_data)
-{
-	void __iomem *sd_base = tp_data->sd_base;
-	u8 block_offset_shift, reg_offset_shift;
-	struct device *dev = tp_data->dev;
-	struct regmap *regmap;
-	u32 block_offset;
-	int i;
-
-	block_offset_shift = tp_data->init_data->block_offset_shift;
-	reg_offset_shift = tp_data->init_data->reg_offset_shift;
-
-	for (i = 0; i < MAX_NUM_LANES; i++) {
-		block_offset = TORRENT_TX_LANE_CDB_OFFSET(i, block_offset_shift,
-							  reg_offset_shift);
-		regmap = cdns_regmap_init(dev, sd_base, block_offset,
-					  reg_offset_shift,
-					  &cdns_torrent_tx_lane_cdb_config[i]);
-		if (IS_ERR(regmap)) {
-			dev_err(dev, "Failed to init tx lane CDB regmap\n");
-			return PTR_ERR(regmap);
-		}
-		tp_data->regmap_tx_lane_cdb[i] = regmap;
-
-		block_offset = TORRENT_RX_LANE_CDB_OFFSET(i, block_offset_shift,
-							  reg_offset_shift);
-		regmap = cdns_regmap_init(dev, sd_base, block_offset,
-					  reg_offset_shift,
-					  &cdns_torrent_rx_lane_cdb_config[i]);
-		if (IS_ERR(regmap)) {
-			dev_err(dev, "Failed to init rx lane CDB regmap\n");
-			return PTR_ERR(regmap);
-		}
-		tp_data->regmap_rx_lane_cdb[i] = regmap;
-
-		block_offset = TORRENT_PHY_PCS_LANE_CDB_OFFSET(i, block_offset_shift,
-							       reg_offset_shift);
-		regmap = cdns_regmap_init(dev, sd_base, block_offset,
-					  reg_offset_shift,
-					  &cdns_torrent_phy_pcs_lane_cdb_config[i]);
-		if (IS_ERR(regmap)) {
-			dev_err(dev, "Failed to init PHY PCS lane CDB regmap\n");
-			return PTR_ERR(regmap);
-		}
-		tp_data->regmap_phy_pcs_lane_cdb[i] = regmap;
+		block_offset = TORRENT_PHY_PCS_LANE_CDB_OFFSET(i, block_shift, reg_shift);
+		tp_reg_base_init(tp_data, block_offset, &tp_data->reg_phy_pcs_lane_cdb[i]);
 	}
 
-	block_offset = TORRENT_COMMON_CDB_OFFSET;
-	regmap = cdns_regmap_init(dev, sd_base, block_offset,
-				  reg_offset_shift,
-				  &cdns_torrent_common_cdb_config);
-	if (IS_ERR(regmap)) {
-		dev_err(dev, "Failed to init common CDB regmap\n");
-		return PTR_ERR(regmap);
-	}
-	tp_data->regmap_common_cdb = regmap;
-
-	block_offset = TORRENT_PHY_PCS_COMMON_OFFSET(block_offset_shift);
-	regmap = cdns_regmap_init(dev, sd_base, block_offset,
-				  reg_offset_shift,
-				  &cdns_torrent_phy_pcs_cmn_cdb_config);
-	if (IS_ERR(regmap)) {
-		dev_err(dev, "Failed to init PHY PCS common CDB regmap\n");
-		return PTR_ERR(regmap);
-	}
-	tp_data->regmap_phy_pcs_common_cdb = regmap;
+	tp_reg_base_init(tp_data, TORRENT_COMMON_CDB_OFFSET, &tp_data->reg_common_cdb);
 
-	block_offset = TORRENT_PHY_PMA_COMMON_OFFSET(block_offset_shift);
-	regmap = cdns_regmap_init(dev, sd_base, block_offset,
-				  reg_offset_shift,
-				  &cdns_torrent_phy_pma_cmn_cdb_config);
-	if (IS_ERR(regmap)) {
-		dev_err(dev, "Failed to init PHY PMA common CDB regmap\n");
-		return PTR_ERR(regmap);
-	}
-	tp_data->regmap_phy_pma_common_cdb = regmap;
+	block_offset = TORRENT_PHY_PCS_COMMON_OFFSET(block_shift);
+	tp_reg_base_init(tp_data, block_offset, &tp_data->reg_phy_pcs_common_cdb);
 
-	return 0;
+	block_offset = TORRENT_PHY_PMA_COMMON_OFFSET(block_shift);
+	tp_reg_base_init(tp_data, block_offset, &tp_data->reg_phy_pma_common_cdb);
 }
 
 static int tp_phy_init(struct phy *phy)
@@ -2322,7 +2040,7 @@ static int tp_phy_init(struct phy *phy)
 	enum cdns_torrent_ssc_mode ssc = link->ssc_mode;
 	const struct cdns_torrent_vals *pcs_cmn_vals;
 	const struct cdns_reg_pairs *reg_pairs;
-	struct regmap *regmap;
+	struct tp_reg_base *reg_base;
 	u32 num_regs;
 	int i, j;
 
@@ -2350,17 +2068,16 @@ static int tp_phy_init(struct phy *phy)
 	if (link_cmn_vals) {
 		reg_pairs = link_cmn_vals->reg_pairs;
 		num_regs = link_cmn_vals->num_regs;
-		regmap = tp_data->regmap_common_cdb;
+		reg_base = &tp_data->reg_common_cdb;
 
 		/**
 		 * First array value in link_cmn_vals must be of
 		 * PHY_PLL_CFG register
 		 */
-		regmap_field_write(tp_data->phy_pll_cfg, reg_pairs[0].val);
+		tp_reg_field_write(&tp_data->phy_pll_cfg, reg_pairs[0].val);
 
 		for (i = 1; i < num_regs; i++)
-			regmap_write(regmap, reg_pairs[i].off,
-				     reg_pairs[i].val);
+			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
 	}
 
 	xcvr_diag_vals = cdns_torrent_get_tbl_vals(&init_data->xcvr_diag_vals_tbl,
@@ -2371,10 +2088,9 @@ static int tp_phy_init(struct phy *phy)
 		reg_pairs = xcvr_diag_vals->reg_pairs;
 		num_regs = xcvr_diag_vals->num_regs;
 		for (i = 0; i < link->num_lanes; i++) {
-			regmap = tp_data->regmap_tx_lane_cdb[i + link->mlane];
+			reg_base = &tp_data->reg_tx_lane_cdb[i + link->mlane];
 			for (j = 0; j < num_regs; j++)
-				regmap_write(regmap, reg_pairs[j].off,
-					     reg_pairs[j].val);
+				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
 		}
 	}
 
@@ -2386,10 +2102,9 @@ static int tp_phy_init(struct phy *phy)
 	if (pcs_cmn_vals) {
 		reg_pairs = pcs_cmn_vals->reg_pairs;
 		num_regs = pcs_cmn_vals->num_regs;
-		regmap = tp_data->regmap_phy_pcs_common_cdb;
+		reg_base = &tp_data->reg_phy_pcs_common_cdb;
 		for (i = 0; i < num_regs; i++)
-			regmap_write(regmap, reg_pairs[i].off,
-				     reg_pairs[i].val);
+			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
 	}
 
 	/* PHY PMA common registers configurations */
@@ -2400,10 +2115,9 @@ static int tp_phy_init(struct phy *phy)
 	if (phy_pma_cmn_vals) {
 		reg_pairs = phy_pma_cmn_vals->reg_pairs;
 		num_regs = phy_pma_cmn_vals->num_regs;
-		regmap = tp_data->regmap_phy_pma_common_cdb;
+		reg_base = &tp_data->reg_phy_pma_common_cdb;
 		for (i = 0; i < num_regs; i++)
-			regmap_write(regmap, reg_pairs[i].off,
-				     reg_pairs[i].val);
+			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
 	}
 
 	/* PMA common registers configurations */
@@ -2414,10 +2128,9 @@ static int tp_phy_init(struct phy *phy)
 	if (cmn_vals) {
 		reg_pairs = cmn_vals->reg_pairs;
 		num_regs = cmn_vals->num_regs;
-		regmap = tp_data->regmap_common_cdb;
+		reg_base = &tp_data->reg_common_cdb;
 		for (i = 0; i < num_regs; i++)
-			regmap_write(regmap, reg_pairs[i].off,
-				     reg_pairs[i].val);
+			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
 	}
 
 	/* PMA TX lane registers configurations */
@@ -2429,10 +2142,9 @@ static int tp_phy_init(struct phy *phy)
 		reg_pairs = tx_ln_vals->reg_pairs;
 		num_regs = tx_ln_vals->num_regs;
 		for (i = 0; i < link->num_lanes; i++) {
-			regmap = tp_data->regmap_tx_lane_cdb[i + link->mlane];
+			reg_base = &tp_data->reg_tx_lane_cdb[i + link->mlane];
 			for (j = 0; j < num_regs; j++)
-				regmap_write(regmap, reg_pairs[j].off,
-					     reg_pairs[j].val);
+				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
 		}
 	}
 
@@ -2445,10 +2157,9 @@ static int tp_phy_init(struct phy *phy)
 		reg_pairs = rx_ln_vals->reg_pairs;
 		num_regs = rx_ln_vals->num_regs;
 		for (i = 0; i < link->num_lanes; i++) {
-			regmap = tp_data->regmap_rx_lane_cdb[i + link->mlane];
+			reg_base = &tp_data->reg_rx_lane_cdb[i + link->mlane];
 			for (j = 0; j < num_regs; j++)
-				regmap_write(regmap, reg_pairs[j].off,
-					     reg_pairs[j].val);
+				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
 		}
 	}
 
@@ -2481,7 +2192,7 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 	int i, j, node, mlane, num_lanes, ret;
 	struct device *dev = tp_data->dev;
 	enum cdns_torrent_ssc_mode ssc;
-	struct regmap *regmap;
+	struct tp_reg_base *reg_base;
 	u32 num_regs, num_protocols, protocol;
 	u32 num_pcie_links = 0;
 
@@ -2612,17 +2323,16 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 			if (link_cmn_vals) {
 				reg_pairs = link_cmn_vals->reg_pairs;
 				num_regs = link_cmn_vals->num_regs;
-				regmap = tp_data->regmap_common_cdb;
+				reg_base = &tp_data->reg_common_cdb;
 
 				/**
 				 * First array value in link_cmn_vals must be of
 				 * PHY_PLL_CFG register
 				 */
-				regmap_field_write(tp_data->phy_pll_cfg,
-						   reg_pairs[0].val);
+				tp_reg_field_write(&tp_data->phy_pll_cfg, reg_pairs[0].val);
 
 				for (i = 1; i < num_regs; i++)
-					regmap_write(regmap, reg_pairs[i].off,
+					tp_reg_write(reg_base, reg_pairs[i].off,
 						     reg_pairs[i].val);
 			}
 
@@ -2633,9 +2343,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 				reg_pairs = xcvr_diag_vals->reg_pairs;
 				num_regs = xcvr_diag_vals->num_regs;
 				for (i = 0; i < num_lanes; i++) {
-					regmap = tp_data->regmap_tx_lane_cdb[i + mlane];
+					reg_base = &tp_data->reg_tx_lane_cdb[i + mlane];
 					for (j = 0; j < num_regs; j++)
-						regmap_write(regmap, reg_pairs[j].off,
+						tp_reg_write(reg_base, reg_pairs[j].off,
 							     reg_pairs[j].val);
 				}
 			}
@@ -2647,9 +2357,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 			if (pcs_cmn_vals) {
 				reg_pairs = pcs_cmn_vals->reg_pairs;
 				num_regs = pcs_cmn_vals->num_regs;
-				regmap = tp_data->regmap_phy_pcs_common_cdb;
+				reg_base = &tp_data->reg_phy_pcs_common_cdb;
 				for (i = 0; i < num_regs; i++)
-					regmap_write(regmap, reg_pairs[i].off,
+					tp_reg_write(reg_base, reg_pairs[i].off,
 						     reg_pairs[i].val);
 			}
 
@@ -2661,9 +2371,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 			if (phy_pma_cmn_vals) {
 				reg_pairs = phy_pma_cmn_vals->reg_pairs;
 				num_regs = phy_pma_cmn_vals->num_regs;
-				regmap = tp_data->regmap_phy_pma_common_cdb;
+				reg_base = &tp_data->reg_phy_pma_common_cdb;
 				for (i = 0; i < num_regs; i++)
-					regmap_write(regmap, reg_pairs[i].off,
+					tp_reg_write(reg_base, reg_pairs[i].off,
 						     reg_pairs[i].val);
 			}
 
@@ -2674,9 +2384,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 			if (cmn_vals) {
 				reg_pairs = cmn_vals->reg_pairs;
 				num_regs = cmn_vals->num_regs;
-				regmap = tp_data->regmap_common_cdb;
+				reg_base = &tp_data->reg_common_cdb;
 				for (i = 0; i < num_regs; i++)
-					regmap_write(regmap, reg_pairs[i].off,
+					tp_reg_write(reg_base, reg_pairs[i].off,
 						     reg_pairs[i].val);
 			}
 
@@ -2688,9 +2398,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 				reg_pairs = tx_ln_vals->reg_pairs;
 				num_regs = tx_ln_vals->num_regs;
 				for (i = 0; i < num_lanes; i++) {
-					regmap = tp_data->regmap_tx_lane_cdb[i + mlane];
+					reg_base = &tp_data->reg_tx_lane_cdb[i + mlane];
 					for (j = 0; j < num_regs; j++)
-						regmap_write(regmap, reg_pairs[j].off,
+						tp_reg_write(reg_base, reg_pairs[j].off,
 							     reg_pairs[j].val);
 				}
 			}
@@ -2703,9 +2413,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 				reg_pairs = rx_ln_vals->reg_pairs;
 				num_regs = rx_ln_vals->num_regs;
 				for (i = 0; i < num_lanes; i++) {
-					regmap = tp_data->regmap_rx_lane_cdb[i + mlane];
+					reg_base = &tp_data->reg_rx_lane_cdb[i + mlane];
 					for (j = 0; j < num_regs; j++)
-						regmap_write(regmap, reg_pairs[j].off,
+						tp_reg_write(reg_base, reg_pairs[j].off,
 							     reg_pairs[j].val);
 				}
 			}
@@ -2902,6 +2612,13 @@ static int cdns_torrent_clk(struct tp_data *tp_data)
 	return ret;
 }
 
+static bool tp_is_already_configured(const struct tp_data *tp_data)
+{
+	u16 val = tp_reg_read(&tp_data->reg_phy_pma_common_cdb, PHY_PMA_CMN_CTRL1);
+
+	return (val & 0x0001) != 0;
+}
+
 static int cdns_torrent_phy_probe(struct platform_device *pdev)
 {
 	struct tp_data *tp_data;
@@ -2911,7 +2628,6 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	struct device_node *child;
 	int ret, subnodes, node = 0, i;
 	u32 total_num_lanes = 0;
-	u8 init_dp_regmap = 0;
 	u32 phy_type;
 
 	/* Get init data for this PHY */
@@ -2938,13 +2654,8 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	ret = cdns_torrent_regmap_init(tp_data);
-	if (ret)
-		return ret;
-
-	ret = cdns_torrent_regfield_init(tp_data);
-	if (ret)
-		return ret;
+	tp_reg_bases_init(tp_data);
+	tp_reg_fields_init(tp_data);
 
 	ret = tp_clk_register(tp_data);
 	if (ret)
@@ -2958,8 +2669,7 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto clk_cleanup;
 
-	regmap_field_read(tp_data->phy_pma_cmn_ctrl_1, &tp_data->already_configured);
-
+	tp_data->already_configured = tp_is_already_configured(tp_data);
 	if (!tp_data->already_configured) {
 		ret = cdns_torrent_clk(tp_data);
 		if (ret)
@@ -3087,18 +2797,6 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 				goto put_child;
 			}
 
-			if (!init_dp_regmap) {
-				ret = cdns_torrent_dp_regmap_init(tp_data);
-				if (ret)
-					goto put_child;
-
-				ret = cdns_torrent_dp_regfield_init(tp_data);
-				if (ret)
-					goto put_child;
-
-				init_dp_regmap++;
-			}
-
 			dev_dbg(dev, "DP max bit rate %d.%03d Gbps\n",
 				tp_data->max_bit_rate / 1000,
 				tp_data->max_bit_rate % 1000);

-- 
2.56.1

