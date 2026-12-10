Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C06606A6B0
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uZFW/Nsk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DDF5112BC6;
	Thu, 10 Dec 2026 15:00:03 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A89D2112BC6
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:59:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 5DDB8C08CBF;
 Thu, 10 Dec 2026 15:00:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CA7B8604ED;
 Thu, 10 Dec 2026 14:59:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A1B0211ED12D7; Thu, 10 Dec 2026 15:59:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796914792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=QExzC0/tdOHy+bHkRmje74+gLteeEqsxTTyiKgpTefc=;
 b=uZFW/Nsk1J2G4Gbzf0Bhjt9RxKnHpmyT35zCXfmJUvAB0TZLu+YbimiIt3VVD7Q/D8Z6+c
 UvWwMLNGWmEZ1wZgMj/Oci6wcJVtHvFkvoA/SC8uBbwjAoOjfRy19dx+rd0MX1PiycX5rJ
 f1PTKwnHsWF/LNb88tQwrX+6hGz6muDggxnDlRYLxgT726ZtpErmPjSfk2Mcir6+eNjPgM
 Id5327pALabP4cOB8CMdwqo4ya0fnYh+mNUzuaoOuFTpG8SwzwZC6qavQyg/hkkwrLTjIZ
 ybmDMLwHNb+fATiwNRMbD30Kg84miwudEyZ0Qt0dl1VrsY7Z6d2dWaNYMXA7Ew==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:26 +0100
Subject: [PATCH v3 18/21] phy: cadence-torrent: rework suspend/resume to
 restore link config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phy-cadence-torrent-ng-v3-18-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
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

Rework the suspend/resume paths so the ref clocks are only torn down
when needed, and the PHY configuration is restored on resume if it was
lost.

On suspend, the ref clocks are now unprepared and the APB reset asserted
only when no link is still powered on (nb_phy_on == 0), i.e. when every
link went through phy_power_off() first. The per-link and global reset
states are left to the power transitions; previously the ref clocks were
unconditionally unprepared and all the resets forced.

On resume, after enabling the APB and re-initializing the ref clocks if
needed, the driver checks whether the PHY needs to be reconfigured. If
the PHY is in reset, no link is powered on, a reference clock frequency
was initialized or changed, or the configuration was lost, then all the
links and the PHY are put in reset, tp_configure_links() reprograms the
PHY, and the resets are restored to their previous states. Powered-on
links that are not held in reset are then started.

To track the reset states, struct tp_link and struct tp_data gain
rst_asserted flags, updated by the new tp_control_link_reset() and
tp_control_phy_reset() helpers during normal reset transitions.

Move CLK_ANY to zero in the cdns_torrent_ref_clk enum so that the
reference clock rates in a zero-initialized tp_data structure default
to CLK_ANY until they are determined.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 226 +++++++++++++++++++++---------
 1 file changed, 163 insertions(+), 63 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 6e36a19053df..5b159aa15633 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -301,11 +301,11 @@ enum cdns_torrent_phy_type {
 };
 
 enum cdns_torrent_ref_clk {
+	CLK_ANY,
 	CLK_19_2_MHZ,
 	CLK_25_MHZ,
 	CLK_100_MHZ,
 	CLK_156_25_MHZ,
-	CLK_ANY,
 };
 
 enum cdns_torrent_ssc_mode {
@@ -348,6 +348,7 @@ struct tp_link {
 	u8 num_lanes;
 	u8 max_lanes;
 	u16 bit_rate; /* in Mb/s */
+	bool rst_asserted;
 	enum cdns_torrent_ssc_mode ssc_mode;
 };
 
@@ -369,6 +370,7 @@ struct tp_data {
 
 	bool already_configured;
 	bool ref_clks_initialized;
+	bool rst_asserted;
 	u8 mask_used_lanes;
 	u8 nb_phy_on;
 
@@ -1523,49 +1525,60 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 	return ret;
 }
 
-static int tp_phy_on(struct phy *phy)
+static int tp_control_phy_reset(struct tp_data *tp_data, bool assert_reset)
 {
-	struct tp_link *link = phy_get_drvdata(phy);
-	struct tp_data *tp_data = dev_get_drvdata(phy->dev.parent);
-	u16 val;
 	int ret;
 
-	guard(mutex)(&tp_data->lock);
-
-	if (tp_data->nb_phy_on == 0) {
-		/* Take the PHY out of reset */
+	if (assert_reset)
+		ret = reset_control_assert(tp_data->phy_rst);
+	else
 		ret = reset_control_deassert(tp_data->phy_rst);
-		if (ret)
-			return ret;
-	}
-
-	/* Take the PHY lane group out of reset */
-	ret = reset_control_deassert(link->lnk_rst);
-	if (ret)
-		goto failed;
-
-	/*
-	 * Wait for cmn_ready assertion
-	 * PHY_PMA_CMN_CTRL1[0] == 1
-	 */
+
+	if (!ret)
+		tp_data->rst_asserted = assert_reset;
+
+	return ret;
+}
+
+static int tp_control_link_reset(struct tp_link *link, bool assert_reset)
+{
+	int ret;
+
+	if (assert_reset)
+		ret = reset_control_assert(link->lnk_rst);
+	else
+		ret = reset_control_deassert(link->lnk_rst);
+
+	if (!ret)
+		link->rst_asserted = assert_reset;
+
+	return ret;
+}
+
+static int tp_start_link(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	u16 val;
+	int ret;
+
+	/* Wait for cmn_ready assertion PHY_PMA_CMN_CTRL1[0] == 1 */
 	ret = read_poll_timeout(tp_reg_read, val, val & 1, 1000, PLL_LOCK_TIMEOUT, false,
 				&tp_data->reg_phy_pma_common_cdb, PHY_PMA_CMN_CTRL1);
 	if (ret < 0) {
 		dev_err(tp_data->dev, "Timeout waiting for CMN ready\n");
-		goto failed;
+		return ret;
 	}
 
 	if (tp_data->already_configured) {
 		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
 		usleep_range(5000, 10000);
-		goto started;
+		return 0;
 	}
 
 	if (link->phy_type == TYPE_DP) {
 		ret = tp_dp_run(tp_data, link);
 		if (ret < 0) {
 			dev_err(tp_data->dev, "Failed to start DisplayPort link\n");
-			goto failed;
+			return ret;
 		}
 	} else if (link->phy_type == TYPE_PCIE || link->phy_type == TYPE_USB) {
 		const struct tp_reg_base *reg_base = &tp_data->reg_phy_pcs_lane_cdb[link->mlane];
@@ -1575,18 +1588,44 @@ static int tp_phy_on(struct phy *phy)
 					PHY_PCS_ISO_LINK_CTRL);
 		if (ret < 0) {
 			dev_err(tp_data->dev, "Timeout waiting for PHY status ready\n");
-			goto failed;
+			return ret;
 		}
 	}
 
-started:
+	return 0;
+}
+
+static int tp_phy_on(struct phy *phy)
+{
+	struct tp_link *link = phy_get_drvdata(phy);
+	struct tp_data *tp_data = dev_get_drvdata(phy->dev.parent);
+	int ret;
+
+	guard(mutex)(&tp_data->lock);
+
+	if (tp_data->nb_phy_on == 0) {
+		/* Take the PHY out of reset */
+		ret = tp_control_phy_reset(tp_data, false);
+		if (ret)
+			return ret;
+	}
+
+	/* Take the PHY lane group out of reset */
+	ret = tp_control_link_reset(link, false);
+	if (ret)
+		goto failed;
+
+	ret = tp_start_link(tp_data, link);
+	if (ret)
+		goto failed;
+
 	tp_data->nb_phy_on++;
 	return 0;
 
 failed:
-	reset_control_assert(link->lnk_rst);
+	tp_control_link_reset(link, true);
 	if (tp_data->nb_phy_on == 0)
-		reset_control_assert(tp_data->phy_rst);
+		tp_control_phy_reset(tp_data, true);
 
 	return ret;
 }
@@ -1599,12 +1638,12 @@ static int tp_phy_off(struct phy *phy)
 
 	guard(mutex)(&tp_data->lock);
 
-	ret = reset_control_assert(link->lnk_rst);
+	ret = tp_control_link_reset(link, true);
 	if (ret)
 		return ret;
 
 	if (tp_data->nb_phy_on == 1) {
-		ret = reset_control_assert(tp_data->phy_rst);
+		ret = tp_control_phy_reset(tp_data, true);
 		if (ret)
 			return ret;
 	}
@@ -2535,27 +2574,38 @@ static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *clk, const
 	return ret;
 }
 
-static int tp_ref_clks_init(struct tp_data *tp_data)
+static int tp_ref_clks_init(struct tp_data *tp_data, bool *changed)
 {
+	enum cdns_torrent_ref_clk ref_clk_rate;
 	int ret;
 
 	if (tp_data->ref_clks_initialized)
 		return 0;
 
-	ret = tp_ref_clk_init(tp_data, tp_data->clk, "main", &tp_data->ref_clk_rate);
+	ret = tp_ref_clk_init(tp_data, tp_data->clk, "main", &ref_clk_rate);
 	if (ret)
 		return ret;
 
+	if (ref_clk_rate != tp_data->ref_clk_rate) {
+		tp_data->ref_clk_rate = ref_clk_rate;
+		*changed = true;
+	}
+
 	if (!tp_data->clk1) {
-		tp_data->ref_clk1_rate = tp_data->ref_clk_rate;
+		ref_clk_rate = tp_data->ref_clk_rate;
 	} else {
-		ret = tp_ref_clk_init(tp_data, tp_data->clk1, "PLL1", &tp_data->ref_clk1_rate);
+		ret = tp_ref_clk_init(tp_data, tp_data->clk1, "PLL1", &ref_clk_rate);
 		if (ret) {
 			clk_disable_unprepare(tp_data->clk);
 			return ret;
 		}
 	}
 
+	if (ref_clk_rate != tp_data->ref_clk1_rate) {
+		tp_data->ref_clk1_rate = ref_clk_rate;
+		*changed = true;
+	}
+
 	tp_data->ref_clks_initialized = true;
 	return 0;
 }
@@ -2817,18 +2867,20 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 
 	tp_data->already_configured = tp_is_already_configured(tp_data);
 	if (!tp_data->already_configured) {
-		ret = tp_ref_clks_init(tp_data);
+		bool ref_clk_changed = false;
+
+		ret = tp_ref_clks_init(tp_data, &ref_clk_changed);
 		if (ret)
 			goto cleanup;
 
 		/* First be sure that all the links and the torrent PHY are in reset */
 		for (u8 i = 0; i < tp_data->nb_links; ++i) {
-			ret = reset_control_assert(tp_data->links[i].lnk_rst);
+			ret = tp_control_link_reset(&tp_data->links[i], true);
 			if (ret)
 				goto cleanup;
 		}
 
-		ret = reset_control_assert(tp_data->phy_rst);
+		ret = tp_control_phy_reset(tp_data, true);
 		if (ret)
 			goto cleanup;
 
@@ -3044,7 +3096,7 @@ static void tp_refclk_driver_suspend(struct tp_data *tp_data)
 	refclk_driver->parent_index = tp_refclk_driver_get_parent(hw);
 }
 
-static int tp_refclk_driver_resume(struct tp_data *tp_data)
+static int tp_refclk_driver_resume(const struct tp_data *tp_data)
 {
 	struct clk_hw *hw = tp_data->clk_hw_data->hws[CDNS_TORRENT_REFCLK_DRIVER];
 	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
@@ -3054,52 +3106,100 @@ static int tp_refclk_driver_resume(struct tp_data *tp_data)
 
 static int tp_suspend_noirq(struct device *dev)
 {
+	int ret = 0;
 	struct tp_data *tp_data = dev_get_drvdata(dev);
-	int i;
 
 	tp_refclk_driver_suspend(tp_data);
 
-	reset_control_assert(tp_data->phy_rst);
-	reset_control_assert(tp_data->apb_rst);
-	for (i = 0; i < tp_data->nb_links; i++)
-		reset_control_assert(tp_data->links[i].lnk_rst);
-
 	tp_data->already_configured = false;
-	tp_ref_clks_uninit(tp_data);
+	if (!tp_data->nb_phy_on) {
+		tp_ref_clks_uninit(tp_data);
+		ret = reset_control_assert(tp_data->apb_rst);
+	}
 
-	return 0;
+	return ret;
 }
 
 static int tp_resume_noirq(struct device *dev)
 {
+	int ret;
+	bool ref_clk_changed = false;
 	struct tp_data *tp_data = dev_get_drvdata(dev);
-	int node = tp_data->nb_links;
-	int ret, i;
+
+	/* Enable APB unconditionally */
+	ret = reset_control_deassert(tp_data->apb_rst);
+	if (ret)
+		return ret;
 
 	ret = tp_refclk_driver_resume(tp_data);
 	if (ret)
-		return ret;
+		goto failed;
 
-	ret = tp_ref_clks_init(tp_data);
+	ret = tp_ref_clks_init(tp_data, &ref_clk_changed);
 	if (ret)
-		return ret;
+		goto failed;
 
-	/* Enable APB */
-	reset_control_deassert(tp_data->apb_rst);
+	/* Check if the torrent PHY needs to be reconfigured:
+	 *  - If the PHY are in reset, it is safer to force a re-configuration in this case,
+	 *  - If the reference clock frequency was initialized or changed,
+	 *  - If the configuration was lost.
+	 */
+	if (tp_data->rst_asserted || !tp_data->nb_phy_on || ref_clk_changed ||
+	    !tp_is_already_configured(tp_data)) {
+		/* First be sure that all the links and the torrent PHY are in reset */
+		for (u8 i = 0; i < tp_data->nb_links; ++i) {
+			ret = reset_control_assert(tp_data->links[i].lnk_rst);
+			if (ret)
+				goto failed;
+		}
 
-	ret = tp_configure_links(tp_data);
-	if (ret)
-		goto put_lnk_rst;
+		ret = reset_control_assert(tp_data->phy_rst);
+		if (ret)
+			goto failed;
+
+		/* Then configure all the registers */
+		ret = tp_configure_links(tp_data);
+		if (ret)
+			goto failed;
+
+		/* Restore resets in previous state */
+		if (!tp_data->rst_asserted) {
+			ret = reset_control_deassert(tp_data->phy_rst);
+			if (ret)
+				goto failed;
+		}
+
+		for (u8 i = 0; i < tp_data->nb_links; ++i) {
+			struct tp_link *link = &tp_data->links[i];
+
+			if (!link->rst_asserted) {
+				ret = reset_control_deassert(link->lnk_rst);
+				if (ret)
+					goto failed;
+			}
+		}
+	}
+
+	/* For each link, if it was powered on and not held in reset,
+	 * wait for the link to start up.
+	 */
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+
+		if (link->phy->power_count && !link->rst_asserted) {
+			ret = tp_start_link(tp_data, link);
+			if (ret)
+				goto failed;
+		}
+	}
 
 	return 0;
 
-put_lnk_rst:
-	for (i = 0; i < node; i++)
-		reset_control_assert(tp_data->links[i].lnk_rst);
-	reset_control_assert(tp_data->apb_rst);
-
-	tp_ref_clks_uninit(tp_data);
+failed:
+	for (u8 i = 0; i < tp_data->nb_links; ++i)
+		tp_control_link_reset(&tp_data->links[i], true);
 
+	tp_control_phy_reset(tp_data, true);
 	return ret;
 }
 

-- 
2.56.1

