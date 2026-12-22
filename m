Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BE2606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=03qcFWY3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D809910E58E;
	Tue, 22 Dec 2026 16:47:10 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E43C10E58E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:46:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DB3AE4E41A65;
 Tue, 22 Dec 2026 16:46:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AE16F602E5;
 Tue, 22 Dec 2026 16:46:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8209F103C1A7E; Tue, 22 Dec 2026 17:46:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797958003; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=vskxz+PCP503NT0D4bgKkK8nnbSgXH9H3J58x0Fp5M0=;
 b=03qcFWY3d+yXKf8kTbE4CATDp3J/7JIKjWB9o1ofj5ZutmEWUdSQ5YRJbWPED7+5aV74So
 LeucgV30tD7nCUIHeYBaGBd34McY2TPQy/BQNETzhPjyNzosk/vsnPjIVO5ss7MR7hSuVZ
 Jymgbp2tTvcVcCMCO2pV/s/3rhOZhU0YzuWROcOrTEX/wUTWZ1+t6qyrHNoA5M0MxcL08q
 Fi6ShXQckUiKQCFxloIhgTOC1l9cqlCdH9PsxV/djyx4eFAfWq5bzmmep6ct9dj/8uFlrO
 Utpp0CxoPfBRJDFJr9x6PIJzIau3gRPqC4R+egJ01MaQ64kFtuXticAsOjNJJA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:50 +0100
Subject: [PATCH v4 17/22] phy: cadence-torrent: allow config on an
 already-configured DP link
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-17-5319a401a2e0@bootlin.com>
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

When the PHY is left configured by the bootloader, the driver used to
skip configuration requests, assume the device tree lane count, and
power the links on with a blind delay. Allow DisplayPort links to be
configured again and base the configuration on the actual hardware
state instead.

Track the already-configured state per link instead of per PHY: the
flag moves from tp_data to tp_link, is set at probe when the common
block is found ready, and is cleared on the first power on and on
suspend so the usual startup path is used afterwards.

When a DP link was already configured, tp_phy_init() no longer skips
initialization entirely: the new tp_dp_find_used_lanes() recovers the
lanes actually in use from the PHY_RESET register by examining the lane
reset and transmitter electrical-idle bits, so configuration applies to
the right lanes instead of assuming the device tree value.

tp_phy_configure() now processes configuration requests on
already-configured links instead of returning early, although rate
changes are still skipped when the reference clocks have not been
initialized and their frequency is unknown.

In tp_phy_on(), the DisplayPort start sequence is only executed when
the link was not already configured. For PCIe and USB links, the PIPE
clock readiness is always awaited by polling PHY_PCS_ISO_LINK_CTRL,
even when the link was already configured. The 5ms to 10ms delay for
the clock to stabilize is kept only for the remaining protocols, and
only when the link was already configured.

In tp_phy_off(), the PHY is not put in reset when a link still carries
the already-configured flag: such a link was never powered on through
the driver and is still running, so asserting the PHY reset would bring
it down. The torrent PHY is only reset when the last powered-on link is
powered off and no already-configured link remains.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 85 +++++++++++++++++++++----------
 1 file changed, 59 insertions(+), 26 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index cbd1de72468f..e657fdc0e1cd 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -344,6 +344,7 @@ struct tp_link {
 	struct phy *phy;
 	struct reset_control *lnk_rst;
 	enum cdns_torrent_phy_type phy_type;
+	bool already_configured;
 	u8 mlane;
 	u8 num_lanes;
 	u8 max_lanes;
@@ -367,7 +368,6 @@ struct tp_data {
 	enum cdns_torrent_ref_clk ref_clk_rate;
 	enum cdns_torrent_ref_clk ref_clk1_rate;
 
-	bool already_configured;
 	bool ref_clks_initialized;
 	u8 mask_used_lanes;
 	u8 nb_phy_on;
@@ -1344,6 +1344,27 @@ static int tp_dp_verify_config(const struct tp_link *link,
 	return 0;
 }
 
+static void tp_dp_find_used_lanes(const struct tp_data *tp_data, struct tp_link *link)
+{
+	u32 mlane = link->mlane;
+	u32 used_lanes_mask;
+	u32 all_lane_mask;
+	u32 value;
+
+	all_lane_mask = ((1U << link->max_lanes) - 1) << mlane;
+	value = tp_reg_dptx_read(tp_data, PHY_RESET);
+
+	/* only keep the lanes not in reset */
+	used_lanes_mask = value & all_lane_mask;
+
+	/* only keep the lanes with Tx differential output not into electrical idle */
+	used_lanes_mask &= (~(value >> PMA_TX_ELEC_IDLE_SHIFT)) & all_lane_mask;
+
+	/* update the number of used lanes */
+	used_lanes_mask >>= mlane;
+	link->num_lanes = __ffs(~used_lanes_mask);
+}
+
 /* Configure lane count as required. */
 static void tp_dp_set_lanes(const struct tp_data *tp_data, struct tp_link *link, u32 num_lanes)
 {
@@ -1500,9 +1521,6 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 
 	guard(mutex)(&tp_data->lock);
 
-	if (tp_data->already_configured)
-		return 0;
-
 	if (link->phy_type != TYPE_DP)
 		return -EINVAL;
 
@@ -1572,17 +1590,13 @@ static int tp_phy_on(struct phy *phy)
 		goto reset_link;
 	}
 
-	if (tp_data->already_configured) {
-		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
-		usleep_range(5000, 10000);
-		goto started;
-	}
-
 	if (link->phy_type == TYPE_DP) {
-		ret = tp_dp_run(tp_data, link);
-		if (ret < 0) {
-			dev_err(tp_data->dev, "Failed to start DisplayPort link\n");
-			goto reset_link;
+		if (!link->already_configured) {
+			ret = tp_dp_run(tp_data, link);
+			if (ret < 0) {
+				dev_err(tp_data->dev, "Failed to start DisplayPort link\n");
+				goto reset_link;
+			}
 		}
 	} else if (link->phy_type == TYPE_PCIE || link->phy_type == TYPE_USB) {
 		const struct tp_reg_base *reg_base = &tp_data->reg_phy_pcs_lane_cdb[link->mlane];
@@ -1594,9 +1608,13 @@ static int tp_phy_on(struct phy *phy)
 			dev_err(tp_data->dev, "Timeout waiting for PHY status ready\n");
 			goto reset_link;
 		}
+	} else if (link->already_configured) {
+		/* Give 5ms to 10ms delay for the clock to be stable */
+		usleep_range(5000, 10000);
 	}
 
-started:
+	/* After the first power on, use the normal startup path */
+	link->already_configured = false;
 	tp_data->nb_phy_on++;
 	goto done;
 
@@ -1610,6 +1628,15 @@ static int tp_phy_on(struct phy *phy)
 	return ret;
 }
 
+static bool has_already_configured_link(const struct tp_data *tp_data)
+{
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		if (tp_data->links[i].already_configured)
+			return true;
+	}
+	return false;
+}
+
 static int tp_phy_off(struct phy *phy)
 {
 	struct tp_link *link = phy_get_drvdata(phy);
@@ -1622,7 +1649,7 @@ static int tp_phy_off(struct phy *phy)
 	if (ret)
 		return ret;
 
-	if (tp_data->nb_phy_on == 1) {
+	if (tp_data->nb_phy_on == 1 && !has_already_configured_link(tp_data)) {
 		ret = reset_control_assert(tp_data->phy_rst);
 		if (ret)
 			return ret;
@@ -1640,11 +1667,12 @@ static int tp_phy_init(struct phy *phy)
 
 	guard(mutex)(&tp_data->lock);
 
-	if (tp_data->already_configured)
-		return 0;
-
-	if (link->phy_type == TYPE_DP)
-		ret = tp_dp_phy_init(tp_data, link);
+	if (link->phy_type == TYPE_DP) {
+		if (link->already_configured)
+			tp_dp_find_used_lanes(tp_data, link);
+		else
+			ret = tp_dp_phy_init(tp_data, link);
+	}
 
 	return ret;
 }
@@ -2734,6 +2762,7 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	struct phy_provider *phy_provider;
 	const struct cdns_torrent_data *data;
 	struct device_node *child = NULL;
+	bool already_configured;
 	int ret;
 
 	/* Get init data for this PHY */
@@ -2801,8 +2830,8 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
-	tp_data->already_configured = tp_is_already_configured(tp_data);
-	if (!tp_data->already_configured) {
+	already_configured = tp_is_already_configured(tp_data);
+	if (!already_configured) {
 		ret = tp_ref_clks_init(tp_data);
 		if (ret)
 			goto cleanup;
@@ -2822,6 +2851,10 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 		ret = tp_configure_links(tp_data);
 		if (ret)
 			goto cleanup;
+	} else {
+		dev_dbg(dev, "already configured\n");
+		for (u8 i = 0; i < tp_data->nb_links; i++)
+			tp_data->links[i].already_configured = true;
 	}
 
 	phy_provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
@@ -3046,12 +3079,12 @@ static int tp_suspend_noirq(struct device *dev)
 
 	reset_control_assert(tp_data->phy_rst);
 	reset_control_assert(tp_data->apb_rst);
-	for (i = 0; i < tp_data->nb_links; i++)
+	for (i = 0; i < tp_data->nb_links; i++) {
 		reset_control_assert(tp_data->links[i].lnk_rst);
+		tp_data->links[i].already_configured = false;
+	}
 
-	tp_data->already_configured = false;
 	tp_ref_clks_uninit(tp_data);
-
 	return 0;
 }
 

-- 
2.56.1

