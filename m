Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD31C606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mHCPBzCs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FA5010E5CD;
	Tue, 22 Dec 2026 16:46:10 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D01D10E5CD
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:46:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 1F815C072A7;
 Tue, 22 Dec 2026 16:46:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C0BFB602E5;
 Tue, 22 Dec 2026 16:46:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 92EC8103C1953; Tue, 22 Dec 2026 17:45:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797957960; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=nEGKQIjml1l0+YaX6rSBI8UAxdTXg8XzMA07NMtX2jg=;
 b=mHCPBzCsKiFq2dmiGnYCdfhPcWcXk6gwUSoaj0jOWYrDftdenk+9seKSruXn4YX8swRvO6
 zQ4uNmSvu25gTm51ru5OHFw35Rugp7W9p2UI0QdRj4tK8M2hkQWsBRz+j9Z7OfL3zTpv2i
 8oyh9V32eiJtsN3I+fdKlhKR3TAjXNeh3CnMhPwU9FxkXEzbo+B+iZV8y1PBYuOxCzDx3T
 G7CHpmY3nSwIOQ8Bt+VQA4qKZNu29lzc31VPfitNETaCf/+ewK9nUMpl9TwpYNyZgk/gl9
 At9bV6T+3LMeOM27gj2SQ4JsccXQv2BtEJRqAjmrBBV8rXjhXmUY+TB92390zw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:42 +0100
Subject: [PATCH v4 09/22] phy: cadence-torrent: use link lane count and
 mlane for DP config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-9-5319a401a2e0@bootlin.com>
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

The dp->lanes field of struct phy_configure_opts_dp is only valid when
dp->set_lanes is set, but it was used unconditionally when programming
the PLL clock enable, the PCS lane count, the power-state registers and
the lane-reset bits. A rate-only or voltage-only reconfiguration could
be realized based on an invalid lane count.

Split the link lane count into two fields of struct tp_link:

  - max_lanes: the number of lanes available on the link (from
    cdns,num-lanes, defaulted to DEFAULT_NUM_LANES);
  - num_lanes: the number of lanes currently in use.

Also reorder the fields of struct tp_link, and change the types of `mlane`,
`num_lanes`, and `max_lanes` to u8, to reduce padding holes and the
overall structure size.

Per-lane registers are programmed for all of a link's lanes (max_lanes),
even when fewer are currently in use, so that they are already
configured when more lanes are activated later.

tp_dp_verify_config() now validates dp->lanes against max_lanes only
when dp->set_lanes or dp->set_voltages is set.
tp_dp_set_lanes() receives the requested lane count, updates
link->num_lanes once the lanes are programmed.

All outgoing per-lane register values are also shifted by the link
master lane: the PLL enable bits, the PHY_PMA_XCVR_POWER_STATE_REQ lane
fields, the pma_tx_elec_idle mask and the PHY_RESET lane-reset bits are
now relative to link->mlane instead of lane 0. The per-lane loops in
tp_dp_set_lanes() are replaced with single mask compute/apply steps.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 234 +++++++++++++++---------------
 1 file changed, 118 insertions(+), 116 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index c033d214ae5e..f468e2a58d35 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -342,10 +342,11 @@ enum cdns_torrent_ssc_mode {
 
 struct tp_link {
 	struct phy *phy;
-	u32 mlane;
-	enum cdns_torrent_phy_type phy_type;
-	u32 num_lanes;
 	struct reset_control *lnk_rst;
+	enum cdns_torrent_phy_type phy_type;
+	u8 mlane;
+	u8 num_lanes;
+	u8 max_lanes;
 	enum cdns_torrent_ssc_mode ssc_mode;
 };
 
@@ -623,6 +624,25 @@ static const char *cdns_torrent_get_phy_type(enum cdns_torrent_phy_type phy_type
  * ***************************************************************************
  */
 
+static bool tp_dp_is_valid_bit_rate(u32 bit_rate)
+{
+	switch (bit_rate) {
+	case 1620:
+	case 2430:
+	case 3240:
+	case 2160:
+	case 4320:
+	case 2700:
+	case 5400:
+	case 8100:
+		return true;
+	default:
+		break;
+	}
+
+	return false;
+}
+
 /*
  * Set registers responsible for enabling and configuring SSC, with second and
  * third register values provided by parameters.
@@ -983,30 +1003,26 @@ static int cdns_torrent_dp_get_pll(struct tp_data *tp_data,
 }
 
 /* Enable or disable PLL for selected lanes */
-static int tp_dptx_set_pll_en(struct tp_data *tp_data, struct tp_link *link,
-			      struct phy_configure_opts_dp *dp, bool enable)
+static int tp_dptx_set_pll_en(const struct tp_data *tp_data, u32 mlane, u32 num_lanes,
+			      bool enable)
 {
 	void __iomem *addr;
-	u32 rd_val, pll_ack_val;
+	u32 rd_val;
 	int ret;
 
-	/*
-	 * Used to determine, which bits to check for or enable in
-	 * PHY_PMA_XCVR_PLLCLK_EN register.
-	 */
-	u32 pll_bits;
+	/* Used to determine which bits to check for or enable in PHY_PMA_XCVR_PLLCLK_EN reg */
+	u32 pll_bits = ((1U << num_lanes) - 1) << mlane;
 	/* Used to enable or disable lanes. */
 	u32 pll_val;
+	u32 pll_ack_val;
 
-	/* Select values of registers and mask, depending on enabled lane count. */
+	/* Select reg value and mask, depending on enabled lane count. */
 	pll_val = tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_PLLCLK_EN);
 
 	if (enable) {
-		pll_bits = ((1 << dp->lanes) - 1);
 		pll_val |= pll_bits;
 		pll_ack_val = pll_bits;
 	} else {
-		pll_bits = ((1 << link->num_lanes) - 1);
 		pll_val &= (~pll_bits);
 		pll_ack_val = 0;
 	}
@@ -1017,39 +1033,42 @@ static int tp_dptx_set_pll_en(struct tp_data *tp_data, struct tp_link *link,
 	addr = tp_data->base + PHY_PMA_XCVR_PLLCLK_EN_ACK;
 	ret = readl_poll_timeout(addr, rd_val, (rd_val & pll_bits) == pll_ack_val, 0,
 				 POLL_TIMEOUT_US);
+	if (ret < 0) {
+		dev_err(tp_data->dev, "timeout waiting for link PLL clock enable ack\n");
+		return ret;
+	}
+
 	ndelay(100);
-	return ret;
+	return 0;
 }
 
-static int tp_dptx_set_power_state(struct tp_data *tp_data, struct tp_link *link,
-				   u32 num_lanes, enum phy_powerstate powerstate)
+static int tp_dptx_set_power_state(const struct tp_data *tp_data, u32 mlane, u32 num_lanes,
+				   enum phy_powerstate powerstate)
 {
-	/* Register value for power state for a single byte. */
 	void __iomem *addr;
-	u32 value_part, i;
+	u32 value_part;
 	u32 value = 0;
 	u32 mask = 0;
 	u32 read_val;
 	int ret;
 
 	switch (powerstate) {
-	case (POWERSTATE_A0):
+	case POWERSTATE_A0:
 		value_part = 0x01U;
 		break;
-	case (POWERSTATE_A2):
+	case POWERSTATE_A2:
 		value_part = 0x04U;
 		break;
+	case POWERSTATE_A3:
 	default:
-		/* Powerstate A3 */
 		value_part = 0x08U;
 		break;
 	}
 
 	/* Select values of registers and mask, depending on enabled lane count. */
-
-	for (i = 0; i < num_lanes; i++) {
-		value |= (value_part << PHY_POWER_STATE_LN(i));
-		mask |= (PMA_XCVR_POWER_STATE_REQ_LN_MASK << PHY_POWER_STATE_LN(i));
+	for (u32 i = 0; i < num_lanes; ++i) {
+		value |= value_part << PHY_POWER_STATE_LN(mlane + i);
+		mask |= PMA_XCVR_POWER_STATE_REQ_LN_MASK << PHY_POWER_STATE_LN(mlane + i);
 	}
 
 	/* Set power state A<n>. */
@@ -1084,7 +1103,7 @@ static int tp_dptx_wait_pma_cmn_ready(const struct tp_data *tp_data)
 	return 0;
 }
 
-static int tp_dp_run(struct tp_data *tp_data, struct tp_link *link, u32 num_lanes)
+static int tp_dp_run(struct tp_data *tp_data, struct tp_link *link)
 {
 	void __iomem *addr;
 	unsigned int read_val;
@@ -1103,11 +1122,11 @@ static int tp_dp_run(struct tp_data *tp_data, struct tp_link *link, u32 num_lane
 
 	ndelay(100);
 
-	ret = tp_dptx_set_power_state(tp_data, link, num_lanes, POWERSTATE_A2);
+	ret = tp_dptx_set_power_state(tp_data, link->mlane, link->num_lanes, POWERSTATE_A2);
 	if (ret)
 		return ret;
 
-	ret = tp_dptx_set_power_state(tp_data, link, num_lanes, POWERSTATE_A0);
+	ret = tp_dptx_set_power_state(tp_data, link->mlane, link->num_lanes, POWERSTATE_A0);
 
 	return ret;
 }
@@ -1209,7 +1228,7 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 		/* PMA common configuration 100MHz */
 		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, dp->link_rate, dp->ssc);
 
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, dp->link_rate, dp->lanes);
+	cdns_torrent_dp_pma_cmn_rate(tp_data, link, dp->link_rate, link->max_lanes);
 
 	/* Enable the associated PLL (cmn_pll0_en or cmn_pll1_en) */
 	tp_reg_set_bits(reg_base, PHY_PMA_PLL_RAW_CTRL, pll_mask);
@@ -1237,56 +1256,40 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 }
 
 /* Verify, that parameters to configure PHY with are correct. */
-static int tp_dp_verify_config(struct tp_link *link, struct phy_configure_opts_dp *dp)
+static int tp_dp_verify_config(const struct tp_link *link,
+			       const struct phy_configure_opts_dp *dp)
 {
-	u8 i;
-
 	/* If changing link rate was required, verify it's supported. */
 	if (dp->set_rate) {
-		switch (dp->link_rate) {
-		case 1620:
-		case 2160:
-		case 2430:
-		case 2700:
-		case 3240:
-		case 4320:
-		case 5400:
-		case 8100:
-			/* valid bit rate */
-			break;
-		default:
+		if (!tp_dp_is_valid_bit_rate(dp->link_rate))
 			return -EINVAL;
-		}
 	}
 
 	/* Verify lane count. */
-	switch (dp->lanes) {
-	case 1:
-	case 2:
-	case 4:
-		/* valid lane count. */
-		break;
-	default:
-		return -EINVAL;
+	if (dp->set_lanes || dp->set_voltages) {
+		switch (dp->lanes) {
+		case 1:
+		case 2:
+		case 4:
+			/* valid lane count. */
+			break;
+		default:
+			return -EINVAL;
+		}
+
+		/* Check against actual number of PHY's lanes. */
+		if (dp->lanes > link->max_lanes)
+			return -EINVAL;
 	}
 
-	/* Check against actual number of PHY's lanes. */
-	if (dp->lanes > link->num_lanes)
-		return -EINVAL;
-
-	/*
-	 * If changing voltages is required, check swing and pre-emphasis
-	 * levels, per-lane.
-	 */
+	/* If changing voltages is required, check swing and pre-emphasis levels, per-lane. */
 	if (dp->set_voltages) {
 		/* Lane count verified previously. */
-		for (i = 0; i < dp->lanes; i++) {
+		for (u32 i = 0; i < dp->lanes; ++i) {
 			if (dp->voltage[i] > 3 || dp->pre[i] > 3)
 				return -EINVAL;
 
-			/* Sum of voltage swing and pre-emphasis levels cannot
-			 * exceed 3.
-			 */
+			/* Sum of voltage swing and pre-emphasis levels cannot exceed 3. */
 			if (dp->voltage[i] + dp->pre[i] > 3)
 				return -EINVAL;
 		}
@@ -1316,58 +1319,53 @@ static void cdns_torrent_dp_set_a0_pll(struct tp_data *tp_data,
 }
 
 /* Configure lane count as required. */
-static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
-			   struct phy_configure_opts_dp *dp)
+static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link, u32 num_lanes)
 {
-	u32 value, i;
+	u32 pma_tx_elec_idle_mask;
+	u32 used_lane_mask;
+	u32 all_lane_mask;
+	u32 value;
+	u32 mlane = link->mlane;
 	int ret;
-	u8 lane_mask = (1 << dp->lanes) - 1;
-	u8 pma_tx_elec_idle_mask = 0;
-	u32 clane = link->mlane;
 
-	lane_mask <<= clane;
+	used_lane_mask = ((1U << num_lanes) - 1) << mlane;
+	all_lane_mask = ((1U << link->max_lanes) - 1) << mlane;
 
 	value = tp_reg_dptx_read(tp_data, PHY_RESET);
+
 	/* clear pma_tx_elec_idle_ln_* bits. */
-	pma_tx_elec_idle_mask = ((1 << link->num_lanes) - 1) << clane;
-
+	pma_tx_elec_idle_mask = ((1U << link->max_lanes) - 1) << mlane;
 	pma_tx_elec_idle_mask <<= PMA_TX_ELEC_IDLE_SHIFT;
 
 	value &= ~pma_tx_elec_idle_mask;
 
 	/* Assert pma_tx_elec_idle_ln_* for disabled lanes. */
-	value |= ((~lane_mask) << PMA_TX_ELEC_IDLE_SHIFT) &
-		 pma_tx_elec_idle_mask;
+	value |= ((~used_lane_mask) << PMA_TX_ELEC_IDLE_SHIFT) & pma_tx_elec_idle_mask;
 
 	tp_reg_dptx_write(tp_data, PHY_RESET, value);
 
 	/* reset the link by asserting master lane phy_l0*_reset_n low */
-	tp_reg_dptx_write(tp_data, PHY_RESET,
-			      value & (~(1 << clane)));
+	value &= ~(1U << mlane);
+	tp_reg_dptx_write(tp_data, PHY_RESET, value);
 
 	/*
-	 * Assert lane reset on unused lanes and master lane so they remain in reset
-	 * and powered down when re-enabling the link
+	 * Assert lane reset on unused lanes and master lane so they remain in
+	 * reset and powered down when re-enabling the link
 	 */
-	for (i = 0; i < link->num_lanes; i++)
-		value &= (~(1 << (clane + i)));
-
-	for (i = 1; i < link->num_lanes; i++)
-		value |= ((1 << (clane + i)) & lane_mask);
-
+	value &= ~all_lane_mask;
+	value |= used_lane_mask;
+	value &= ~(1U << mlane);
 	tp_reg_dptx_write(tp_data, PHY_RESET, value);
 
-	cdns_torrent_dp_set_a0_pll(tp_data, link, dp->lanes);
-
-	/* release phy_l0*_reset_n based on used laneCount */
-	for (i = 0; i < link->num_lanes; i++)
-		value &= (~(1 << (clane + i)));
-
-	for (i = 0; i < link->num_lanes; i++)
-		value |= ((1 << (clane + i)) & lane_mask);
+	cdns_torrent_dp_set_a0_pll(tp_data, link, link->max_lanes);
 
+	/* release master lane reset */
+	value |= 1 << mlane;
 	tp_reg_dptx_write(tp_data, PHY_RESET, value);
 
+	/* update the number of used lanes */
+	link->num_lanes = num_lanes;
+
 	/* Wait, until PHY gets ready after releasing PHY reset signal. */
 	ret = tp_dptx_wait_pma_cmn_ready(tp_data);
 	if (ret)
@@ -1377,10 +1375,10 @@ static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *link,
 
 	/* release pma_xcvr_pllclk_en_ln_*, only for the master lane */
 	value = tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_PLLCLK_EN);
-	value |= (1 << clane);
+	value |= 1 << mlane;
 	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_PLLCLK_EN, value);
 
-	ret = tp_dp_run(tp_data, link, dp->lanes);
+	ret = tp_dp_run(tp_data, link);
 
 	return ret;
 }
@@ -1391,10 +1389,10 @@ static int tp_dp_set_rate(struct tp_data *tp_data, struct tp_link *link,
 {
 	int ret;
 
-	ret = tp_dptx_set_power_state(tp_data, link, dp->lanes, POWERSTATE_A3);
+	ret = tp_dptx_set_power_state(tp_data, link->mlane, link->num_lanes, POWERSTATE_A3);
 	if (ret)
 		return ret;
-	ret = tp_dptx_set_pll_en(tp_data, link, dp, false);
+	ret = tp_dptx_set_pll_en(tp_data, link->mlane, link->max_lanes, false);
 	if (ret)
 		return ret;
 	ndelay(200);
@@ -1404,13 +1402,13 @@ static int tp_dp_set_rate(struct tp_data *tp_data, struct tp_link *link,
 		return ret;
 	ndelay(200);
 
-	ret = tp_dptx_set_pll_en(tp_data, link, dp, true);
+	ret = tp_dptx_set_pll_en(tp_data, link->mlane, link->num_lanes, true);
 	if (ret)
 		return ret;
-	ret = tp_dptx_set_power_state(tp_data, link, dp->lanes, POWERSTATE_A2);
+	ret = tp_dptx_set_power_state(tp_data, link->mlane, link->num_lanes, POWERSTATE_A2);
 	if (ret)
 		return ret;
-	ret = tp_dptx_set_power_state(tp_data, link, dp->lanes, POWERSTATE_A0);
+	ret = tp_dptx_set_power_state(tp_data, link->mlane, link->num_lanes, POWERSTATE_A0);
 	if (ret)
 		return ret;
 	ndelay(900);
@@ -1465,7 +1463,7 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 	}
 
 	if (opts->dp.set_lanes) {
-		ret = tp_dp_set_lanes(tp_data, link, &opts->dp);
+		ret = tp_dp_set_lanes(tp_data, link, opts->dp.lanes);
 		if (ret) {
 			dev_err(&phy->dev, "tp_dp_set_lanes failed\n");
 			return ret;
@@ -1563,7 +1561,7 @@ static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 	 * Set lines power state to A0
 	 * Set lines pll clk enable to 0
 	 */
-	cdns_torrent_dp_set_a0_pll(tp_data, link, link->num_lanes);
+	cdns_torrent_dp_set_a0_pll(tp_data, link, link->max_lanes);
 
 	/*
 	 * release phy_l0*_reset_n and pma_tx_elec_idle_ln_* based on
@@ -1599,7 +1597,7 @@ static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 						       false);
 
 	cdns_torrent_dp_pma_cmn_rate(tp_data, link, tp_data->max_bit_rate,
-				     link->num_lanes);
+				     link->max_lanes);
 
 	/* take out of reset */
 	tp_dptx_deassert_phy_reset(tp_data);
@@ -1617,7 +1615,7 @@ static int cdns_torrent_dp_start(struct tp_data *tp_data, struct tp_link *link,
 	if (ret)
 		return ret;
 
-	ret = tp_dp_run(tp_data, link, link->num_lanes);
+	ret = tp_dp_run(tp_data, link);
 
 	return ret;
 }
@@ -2030,7 +2028,7 @@ static int tp_phy_init(struct phy *phy)
 	if (xcvr_diag_vals) {
 		reg_pairs = xcvr_diag_vals->reg_pairs;
 		num_regs = xcvr_diag_vals->num_regs;
-		for (i = 0; i < link->num_lanes; i++) {
+		for (i = 0; i < link->max_lanes; i++) {
 			reg_base = &tp_data->reg_tx_lane_cdb[i + link->mlane];
 			for (j = 0; j < num_regs; j++)
 				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
@@ -2084,7 +2082,7 @@ static int tp_phy_init(struct phy *phy)
 	if (tx_ln_vals) {
 		reg_pairs = tx_ln_vals->reg_pairs;
 		num_regs = tx_ln_vals->num_regs;
-		for (i = 0; i < link->num_lanes; i++) {
+		for (i = 0; i < link->max_lanes; i++) {
 			reg_base = &tp_data->reg_tx_lane_cdb[i + link->mlane];
 			for (j = 0; j < num_regs; j++)
 				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
@@ -2099,7 +2097,7 @@ static int tp_phy_init(struct phy *phy)
 	if (rx_ln_vals) {
 		reg_pairs = rx_ln_vals->reg_pairs;
 		num_regs = rx_ln_vals->num_regs;
-		for (i = 0; i < link->num_lanes; i++) {
+		for (i = 0; i < link->max_lanes; i++) {
 			reg_base = &tp_data->reg_rx_lane_cdb[i + link->mlane];
 			for (j = 0; j < num_regs; j++)
 				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
@@ -2248,7 +2246,7 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 
 			mlane = tp_data->links[node].mlane;
 			ssc = tp_data->links[node].ssc_mode;
-			num_lanes = tp_data->links[node].num_lanes;
+			num_lanes = tp_data->links[node].max_lanes;
 
 			/**
 			 * PHY configuration specific registers:
@@ -2623,7 +2621,9 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	}
 
 	for_each_available_child_of_node(dev->of_node, child) {
+		u32 num_lanes = DEFAULT_NUM_LANES;
 		struct phy *gphy;
+		u32 mlane;
 
 		/* PHY subnode name must be 'phy'. */
 		if (!(of_node_name_eq(child, "phy")))
@@ -2638,14 +2638,15 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 			goto put_lnk_rst;
 		}
 
-		if (of_property_read_u32(child, "reg",
-					 &tp_data->links[node].mlane)) {
+		if (of_property_read_u32(child, "reg", &mlane)) {
 			dev_err(dev, "%s: No \"reg\"-property.\n",
 				child->full_name);
 			ret = -EINVAL;
 			goto put_child;
 		}
 
+		tp_data->links[node].mlane = mlane;
+
 		if (of_property_read_u32(child, "cdns,phy-type", &phy_type)) {
 			dev_err(dev, "%s: No \"cdns,phy-type\"-property.\n",
 				child->full_name);
@@ -2681,10 +2682,11 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 			goto put_child;
 		}
 
-		tp_data->links[node].num_lanes = DEFAULT_NUM_LANES;
-		of_property_read_u32(child, "cdns,num-lanes", &tp_data->links[node].num_lanes);
+		of_property_read_u32(child, "cdns,num-lanes", &num_lanes);
+		tp_data->links[node].num_lanes = num_lanes;
+		tp_data->links[node].max_lanes = num_lanes;
 
-		total_num_lanes += tp_data->links[node].num_lanes;
+		total_num_lanes += num_lanes;
 
 		/* Get SSC mode */
 		tp_data->links[node].ssc_mode = NO_SSC;
@@ -2783,7 +2785,7 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	for (i = 0; i < tp_data->nb_links; i++)
 		dev_dbg(dev, "%s (%d lanes)",
 			cdns_torrent_get_phy_type(tp_data->links[i].phy_type),
-			tp_data->links[i].num_lanes);
+			tp_data->links[i].max_lanes);
 
 	return 0;
 

-- 
2.56.1

