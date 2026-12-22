Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6AF606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J5o0fzGR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26C6510FB6E;
	Tue, 22 Dec 2026 16:46:49 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71AF710FB69
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:46:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 42CB01A1B87;
 Tue, 22 Dec 2026 16:46:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0EF49602E5;
 Tue, 22 Dec 2026 16:46:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 88DC4103C1016; Tue, 22 Dec 2026 17:46:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797957984; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=vQHZMYdetKsVVTiLv6UD9ZSGPBNvRWTqewf1VL8bWno=;
 b=J5o0fzGR5++0HZnvoRzK673FFHjIu8uBBAduMthvWxPzdspCsqkv16E4z4fjQqMdc5iKFL
 uWCwtqVHWMH1SoBrlGhsiaCAN9Jqgw3co2MgtXyh1RawAtHbl2wZbDSb4eitA++f8CoMft
 O+vnIeOOcaUH5UoeguX9jmlcAzERJrmDJh4Dzoa1eUD68B/oyJ9fJeO9DJbs5LdFHnyKKi
 kPS4KmJaZLsKz3xsBanTdPVSrwGxGRZcg5QN0FYUMW1VUURaygOg9vf9mp+E7LrBgqFJJq
 el/UL44YuEgKVin05Hv8mBQsQQsDvd14+Igcz4H7oWiLCA/YykJjxuNeucJIJA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:47 +0100
Subject: [PATCH v4 14/22] phy: cadence-torrent: rework ref clock init and
 probe cleanup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-14-5319a401a2e0@bootlin.com>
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

Rework the reference clock setup and simplify the probe error handling.

Reference clock initialization is factored into tp_ref_clk_init(),
which enables a single ref clock and validates its rate, called twice
from tp_ref_clks_init(). The helper takes the clock name ("main" or
"PLL1") so it can be reported in error messages. A ref_clks_initialized
flag tracks whether the clocks are currently enabled, letting
tp_ref_clks_uninit() disable them only when they were previously set up.

The ref clocks are now initialized only after the phy subnodes have been
parsed successfully, since they are not needed when no subnode is
present. This also sets up a later step, since the set of allowed
reference clock frequencies will depend on the selected standards.

All the probe error paths are folded into a single cleanup label that
uninitializes the ref clocks. The resets are left in their default state
except for the APB reset, which the probe leaves deasserted.

Finally, the APB reset is now deasserted before tp_is_already_configured()
reads the registers, so the check runs on a block that is not held in
reset.

cdns_torrent_phy_remove() first asserts the link resets, then the Torrent
PHY and APB resets, and finally uninitializes the ref clocks. The order
matters: the links must be in reset before the Torrent PHY is put in
reset.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 174 +++++++++++++++---------------
 1 file changed, 85 insertions(+), 89 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 9fa904c2c550..25bbafd14660 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -363,11 +363,13 @@ struct tp_data {
 	struct clk *clk1;
 	enum cdns_torrent_ref_clk ref_clk_rate;
 	enum cdns_torrent_ref_clk ref_clk1_rate;
+
+	bool already_configured;
+	bool ref_clks_initialized;
 	u8 mask_used_lanes;
 
 	struct tp_link links[MAX_NUM_LANES];
 	int nb_links;
-	int already_configured;
 	const struct cdns_torrent_data *init_data;
 
 	struct tp_reg_base reg_common_cdb;
@@ -1473,7 +1475,11 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 		}
 	}
 
-	if (opts->dp.set_rate) {
+	/*
+	 * ignore rate configuration if the reference clock frequency is unknown
+	 * since the clock was not initialized
+	 */
+	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
 		ret = tp_dp_set_rate(tp_data, link, &opts->dp);
 		if (ret) {
 			dev_err(&phy->dev, "tp_dp_set_rate failed\n");
@@ -2470,89 +2476,86 @@ static int tp_of_get_clk(struct tp_data *tp_data)
 	return 0;
 }
 
-static int cdns_torrent_clk(struct tp_data *tp_data)
+static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *clk, const char *name,
+			   enum cdns_torrent_ref_clk *p_ref_clk_rate)
 {
-	unsigned long ref_clk1_rate;
+	struct device *dev = tp_data->dev;
 	unsigned long ref_clk_rate;
 	int ret;
 
-	ret = clk_prepare_enable(tp_data->clk);
+	ret = clk_prepare_enable(clk);
 	if (ret) {
-		dev_err(tp_data->dev, "Failed to prepare ref clock: %d\n", ret);
+		dev_err(dev, "Failed to prepare %s ref clock: %d\n", name, ret);
 		return ret;
 	}
 
-	ref_clk_rate = clk_get_rate(tp_data->clk);
+	ref_clk_rate = clk_get_rate(clk);
 	if (!ref_clk_rate) {
-		dev_err(tp_data->dev, "Failed to get ref clock rate\n");
+		dev_err(dev, "Failed to get %s ref clock rate\n", name);
 		ret = -EINVAL;
 		goto disable_clk;
 	}
 
 	switch (ref_clk_rate) {
 	case REF_CLK_19_2MHZ:
-		tp_data->ref_clk_rate = CLK_19_2_MHZ;
+		*p_ref_clk_rate = CLK_19_2_MHZ;
 		break;
 	case REF_CLK_25MHZ:
-		tp_data->ref_clk_rate = CLK_25_MHZ;
+		*p_ref_clk_rate = CLK_25_MHZ;
 		break;
 	case REF_CLK_100MHZ:
-		tp_data->ref_clk_rate = CLK_100_MHZ;
+		*p_ref_clk_rate = CLK_100_MHZ;
 		break;
 	case REF_CLK_156_25MHZ:
-		tp_data->ref_clk_rate = CLK_156_25_MHZ;
+		*p_ref_clk_rate = CLK_156_25_MHZ;
 		break;
 	default:
-		dev_err(tp_data->dev, "Invalid ref clock rate\n");
+		dev_err(dev, "Invalid %s ref clock rate: %lu Hz\n", name, ref_clk_rate);
 		ret = -EINVAL;
 		goto disable_clk;
 	}
 
-	if (tp_data->clk1) {
-		ret = clk_prepare_enable(tp_data->clk1);
-		if (ret) {
-			dev_err(tp_data->dev, "Failed to prepare PLL1 ref clock: %d\n", ret);
-			goto disable_clk;
-		}
-
-		ref_clk1_rate = clk_get_rate(tp_data->clk1);
-		if (!ref_clk1_rate) {
-			dev_err(tp_data->dev, "Failed to get PLL1 ref clock rate\n");
-			ret = -EINVAL;
-			goto disable_clk1;
-		}
-
-		switch (ref_clk1_rate) {
-		case REF_CLK_19_2MHZ:
-			tp_data->ref_clk1_rate = CLK_19_2_MHZ;
-			break;
-		case REF_CLK_25MHZ:
-			tp_data->ref_clk1_rate = CLK_25_MHZ;
-			break;
-		case REF_CLK_100MHZ:
-			tp_data->ref_clk1_rate = CLK_100_MHZ;
-			break;
-		case REF_CLK_156_25MHZ:
-			tp_data->ref_clk1_rate = CLK_156_25_MHZ;
-			break;
-		default:
-			dev_err(tp_data->dev, "Invalid PLL1 ref clock rate\n");
-			ret = -EINVAL;
-			goto disable_clk1;
-		}
-	} else {
-		tp_data->ref_clk1_rate = tp_data->ref_clk_rate;
-	}
-
 	return 0;
 
-disable_clk1:
-	clk_disable_unprepare(tp_data->clk1);
 disable_clk:
-	clk_disable_unprepare(tp_data->clk);
+	clk_disable_unprepare(clk);
 	return ret;
 }
 
+static int tp_ref_clks_init(struct tp_data *tp_data)
+{
+	int ret;
+
+	if (tp_data->ref_clks_initialized)
+		return 0;
+
+	ret = tp_ref_clk_init(tp_data, tp_data->clk, "main", &tp_data->ref_clk_rate);
+	if (ret)
+		return ret;
+
+	if (!tp_data->clk1) {
+		tp_data->ref_clk1_rate = tp_data->ref_clk_rate;
+	} else {
+		ret = tp_ref_clk_init(tp_data, tp_data->clk1, "PLL1", &tp_data->ref_clk1_rate);
+		if (ret) {
+			clk_disable_unprepare(tp_data->clk);
+			return ret;
+		}
+	}
+
+	tp_data->ref_clks_initialized = true;
+	return 0;
+}
+
+static void tp_ref_clks_uninit(struct tp_data *tp_data)
+{
+	if (tp_data->ref_clks_initialized) {
+		clk_disable_unprepare(tp_data->clk1);
+		clk_disable_unprepare(tp_data->clk);
+		tp_data->ref_clks_initialized = false;
+	}
+}
+
 static int tp_set_used_lanes(struct tp_data *tp_data, u32 mlane, u32 num_lanes)
 {
 	u8 mask_available_lanes;
@@ -2769,21 +2772,11 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 
 	ret = tp_of_get_reset(tp_data);
 	if (ret)
-		return ret;
+		goto cleanup;
 
 	ret = tp_of_get_clk(tp_data);
 	if (ret)
-		return ret;
-
-	tp_data->already_configured = tp_is_already_configured(tp_data);
-	if (!tp_data->already_configured) {
-		ret = cdns_torrent_clk(tp_data);
-		if (ret)
-			return ret;
-
-		/* Enable APB */
-		reset_control_deassert(tp_data->apb_rst);
-	}
+		goto cleanup;
 
 	for_each_available_child_of_node(dev->of_node, child) {
 		/* PHY subnode name must be 'phy'. */
@@ -2792,29 +2785,41 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 
 		ret = tp_add_phy_from_of_subnode(tp_data, child);
 		if (ret)
-			goto put_lnk_rst;
+			goto cleanup;
 	}
 	child = NULL;
 
 	if (tp_data->nb_links == 0) {
 		ret = -ENODEV;
-		goto put_lnk_rst;
+		goto cleanup;
 	}
 
 	ret = tp_dp_reg_base_init(pdev, tp_data);
 	if (ret)
-		goto put_lnk_rst;
+		goto cleanup;
+
+	/* Enable APB */
+	ret = reset_control_deassert(tp_data->apb_rst);
+	if (ret)
+		goto cleanup;
+
+	tp_data->already_configured = tp_is_already_configured(tp_data);
+	if (!tp_data->already_configured) {
+		ret = tp_ref_clks_init(tp_data);
+		if (ret)
+			goto cleanup;
+	}
 
 	if (tp_data->nb_links > 1 && !tp_data->already_configured) {
 		ret = cdns_torrent_phy_configure_multilink(tp_data);
 		if (ret)
-			goto put_lnk_rst;
+			goto cleanup;
 	}
 
 	phy_provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(phy_provider)) {
 		ret = PTR_ERR(phy_provider);
-		goto put_lnk_rst;
+		goto cleanup;
 	}
 
 	if (tp_data->nb_links > 1)
@@ -2829,33 +2834,29 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 
 	return 0;
 
-put_lnk_rst:
+cleanup:
 	if (child)
 		of_node_put(child);
 
-	for (u8 i = 0; i < tp_data->nb_links; i++)
+	for (u8 i = 0; i < tp_data->nb_links; ++i)
 		reset_control_put(tp_data->links[i].lnk_rst);
 
-	reset_control_assert(tp_data->apb_rst);
-	clk_disable_unprepare(tp_data->clk1);
-	clk_disable_unprepare(tp_data->clk);
+	tp_ref_clks_uninit(tp_data);
 	return ret;
 }
 
 static void cdns_torrent_phy_remove(struct platform_device *pdev)
 {
 	struct tp_data *tp_data = platform_get_drvdata(pdev);
-	int i;
 
-	reset_control_assert(tp_data->phy_rst);
-	reset_control_assert(tp_data->apb_rst);
-	for (i = 0; i < tp_data->nb_links; i++) {
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
 		reset_control_assert(tp_data->links[i].lnk_rst);
 		reset_control_put(tp_data->links[i].lnk_rst);
 	}
 
-	clk_disable_unprepare(tp_data->clk1);
-	clk_disable_unprepare(tp_data->clk);
+	reset_control_assert(tp_data->phy_rst);
+	reset_control_assert(tp_data->apb_rst);
+	tp_ref_clks_uninit(tp_data);
 }
 
 /* Multilink PCIe and USB Same SSC link configuration */
@@ -3038,12 +3039,8 @@ static int tp_suspend_noirq(struct device *dev)
 	for (i = 0; i < tp_data->nb_links; i++)
 		reset_control_assert(tp_data->links[i].lnk_rst);
 
-	if (tp_data->already_configured)
-		tp_data->already_configured = 0;
-	else {
-		clk_disable_unprepare(tp_data->clk1);
-		clk_disable_unprepare(tp_data->clk);
-	}
+	tp_data->already_configured = false;
+	tp_ref_clks_uninit(tp_data);
 
 	return 0;
 }
@@ -3058,7 +3055,7 @@ static int tp_resume_noirq(struct device *dev)
 	if (ret)
 		return ret;
 
-	ret = cdns_torrent_clk(tp_data);
+	ret = tp_ref_clks_init(tp_data);
 	if (ret)
 		return ret;
 
@@ -3078,8 +3075,7 @@ static int tp_resume_noirq(struct device *dev)
 		reset_control_assert(tp_data->links[i].lnk_rst);
 	reset_control_assert(tp_data->apb_rst);
 
-	clk_disable_unprepare(tp_data->clk1);
-	clk_disable_unprepare(tp_data->clk);
+	tp_ref_clks_uninit(tp_data);
 
 	return ret;
 }

-- 
2.56.1

