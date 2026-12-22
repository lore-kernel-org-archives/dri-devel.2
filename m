Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3177D606A68A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tgzSJcLw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68BBE10FB78;
	Tue, 22 Dec 2026 16:47:23 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24A4010EAAE
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:47:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id D67334E41A4A;
 Tue, 22 Dec 2026 16:47:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A0B53602E5;
 Tue, 22 Dec 2026 16:47:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9218E103C1016; Tue, 22 Dec 2026 17:47:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797958025; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=RnLZzCewe89z2V8/rboaAAOvAF48HDP2t3Dzkvc6EYw=;
 b=tgzSJcLwpjwx8TJwVMfJ6VDoGK3YDfnQFruu0BX8ydjHfhOI/8NjYftr2zdbEpHC7jq1O0
 KtAXsmsKHZKjTequiUxn8YzWfx4qEaHKAfnj9Vq85B3qHnhTjAsZsybyi/COFAFqPnpb1j
 JNX7WFlXdOzXXT7DdfIv5qthckg5eE/7nSYjUm7GQ+DNaBEL0T13aQIDPeegJwZIPKlNu+
 zyXSPld1SIJw+1Hj8SgO0CMAxN9kJ9FwxDfcsoR6X+xdy81lvVTBNp4mRrGuMTRNWf7FVB
 LMnZKZS+7oNpoUFlGCU1b1gh0cgyCuYMrZQCDDJYBrSDC4hLXI7GwL7sVFmKMg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:53 +0100
Subject: [PATCH v4 20/22] phy: cadence-torrent: rework suspend/resume to
 restore link config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-20-5319a401a2e0@bootlin.com>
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

Rework the suspend/resume paths so the ref clocks are only torn down
when needed, and the PHY configuration is restored on resume if it was
lost.

On suspend, the ref clocks are now unprepared and the APB reset asserted
only when no link is still powered on (nb_phy_on == 0), i.e. when every
link went through phy_power_off() first. Links that were already
configured and that no consumer holds powered on (power_count == 0) are
put in reset and their already_configured flag is cleared, so they are
re-initialized through the normal startup path on resume; the torrent PHY
is also put in reset when such links were reset and no phy is powered on.
The other links keep their reset state during suspend: the per-link and
global reset states are left to the power transitions; previously all the
per-link and global resets were forced and the ref clocks unconditionally
unprepared.

On resume, after enabling the APB and re-initializing the ref clocks if
needed, the driver checks whether the PHY needs to be reconfigured. If
the PHY is in reset, no link is powered on, a reference clock frequency
was initialized or changed, or the configuration was lost, then all the
links and the PHY are put in reset, tp_configure_links() reprograms the
PHY, and the resets are restored to their previous states. Powered-on
links that are not held in reset are then started.

DisplayPort initialization is moved from phy_init() to phy_power_on():
phy_init() runs only once at probe time, while the DPTX registers have
to be (re)initialized whenever the link is powered on, as their state
may not survive suspend. tp_phy_init() is left with the sole task of
recovering the used lane count of links that were already configured.

To track the reset states, struct tp_link and struct tp_data gain
rst_asserted flags, updated by the new tp_control_link_reset() and
tp_control_phy_reset() helpers during normal reset transitions.

Since the reset states are now tracked, tp_dp_set_rate() skips the A3
power-state request and the PLL disable when the link is already held in
reset: there is no need to power the lanes down, the rate registers are
reconfigured directly. This allows phy_configure() to be called before
phy_power_on(), which previously failed because the PLL-disable step
waits for an acknowledgment that never comes while the lanes are in
reset.

Move CLK_ANY to zero in the cdns_torrent_ref_clk enum so that the
reference clock rates in a zero-initialized tp_data structure default
to CLK_ANY until they are determined.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 299 ++++++++++++++++++++++--------
 1 file changed, 221 insertions(+), 78 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 9785c453524a..915fdca3be7b 100644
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
@@ -349,6 +349,7 @@ struct tp_link {
 	u8 num_lanes;
 	u8 max_lanes;
 	u16 bit_rate; /* in Mb/s */
+	bool rst_asserted;
 	enum cdns_torrent_ssc_mode ssc_mode;
 };
 
@@ -369,6 +370,7 @@ struct tp_data {
 	enum cdns_torrent_ref_clk ref_clk1_rate;
 
 	bool ref_clks_initialized;
+	bool rst_asserted;
 	u8 mask_used_lanes;
 	u8 nb_phy_on;
 
@@ -1447,15 +1449,19 @@ static int tp_dp_set_rate(struct tp_data *tp_data, struct tp_link *link,
 {
 	int ret;
 
-	ret = tp_dptx_set_power_state(tp_data, link->mlane, link->max_lanes, POWERSTATE_A3);
-	if (ret)
-		return ret;
+	if (!link->rst_asserted) {
+		ret = tp_dptx_set_power_state(tp_data, link->mlane, link->max_lanes,
+					      POWERSTATE_A3);
+		if (ret)
+			return ret;
 
-	ret = tp_dptx_set_pll_en(tp_data, link->mlane, link->max_lanes, false);
-	if (ret)
-		return ret;
+		ret = tp_dptx_set_pll_en(tp_data, link->mlane, link->max_lanes, false);
+		if (ret)
+			return ret;
+
+		ndelay(200);
+	}
 
-	ndelay(200);
 	ret = tp_dp_configure_rate(tp_data, link, dp);
 	if (ret)
 		return ret;
@@ -1579,44 +1585,61 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 	return ret;
 }
 
-static int tp_phy_on(struct phy *phy)
+static int tp_control_phy_reset(struct tp_data *tp_data, bool assert_reset)
 {
-	struct tp_link *link = phy_get_drvdata(phy);
-	struct tp_data *tp_data = dev_get_drvdata(phy->dev.parent);
-	u16 val;
 	int ret;
 
-	mutex_lock(&tp_data->lock);
-
-	if (tp_data->nb_phy_on == 0) {
-		/* Take the PHY out of reset */
+	if (assert_reset)
+		ret = reset_control_assert(tp_data->phy_rst);
+	else
 		ret = reset_control_deassert(tp_data->phy_rst);
-		if (ret)
-			goto done;
-	}
-
-	/* Take the PHY lane group out of reset */
-	ret = reset_control_deassert(link->lnk_rst);
-	if (ret)
-		goto phy_reset;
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
+static int tp_start_link(const struct tp_data *tp_data, const struct tp_link *link,
+			 bool from_resume)
+{
+	u16 val;
+	int ret;
+
+	/* Wait for cmn_ready assertion PHY_PMA_CMN_CTRL1[0] == 1 */
 	ret = read_poll_timeout(tp_reg_read, val, val & 1, 1000, PLL_LOCK_TIMEOUT, false,
 				&tp_data->reg_phy_pma_common_cdb, PHY_PMA_CMN_CTRL1);
 	if (ret < 0) {
 		dev_err(tp_data->dev, "Timeout waiting for CMN ready\n");
-		goto reset_link;
+		return ret;
 	}
 
 	if (link->phy_type == TYPE_DP) {
-		if (!link->already_configured) {
+		/*
+		 * DPTX registers should not be accessed from resume_noirq. In practice this
+		 * should never happen, either phy_power_off() was called before going to
+		 * suspend, or the link does not need to be reconfigured/re-started.
+		 */
+		if (!link->already_configured && !from_resume) {
 			ret = tp_dp_run(tp_data, link);
 			if (ret < 0) {
 				dev_err(tp_data->dev, "Failed to start DisplayPort link\n");
-				goto reset_link;
+				return ret;
 			}
 		}
 	} else if (link->phy_type == TYPE_PCIE || link->phy_type == TYPE_USB) {
@@ -1627,23 +1650,60 @@ static int tp_phy_on(struct phy *phy)
 					PHY_PCS_ISO_LINK_CTRL);
 		if (ret < 0) {
 			dev_err(tp_data->dev, "Timeout waiting for PHY status ready\n");
-			goto reset_link;
+			return ret;
 		}
 	} else if (link->already_configured) {
 		/* Give 5ms to 10ms delay for the clock to be stable */
 		usleep_range(5000, 10000);
 	}
 
+	return 0;
+}
+
+static int tp_phy_on(struct phy *phy)
+{
+	struct tp_link *link = phy_get_drvdata(phy);
+	struct tp_data *tp_data = dev_get_drvdata(phy->dev.parent);
+	int ret;
+
+	mutex_lock(&tp_data->lock);
+
+	/*
+	 * Initialize the DPTX registers from phy_power_on() rather than phy_init():
+	 * their state may not survive suspend, and phy_init() only runs once at probe time.
+	 */
+	if (link->phy_type == TYPE_DP) {
+		ret = tp_dp_phy_init(tp_data, link);
+		if (ret)
+			goto done;
+	}
+
+	if (tp_data->nb_phy_on == 0) {
+		/* Take the PHY out of reset */
+		ret = tp_control_phy_reset(tp_data, false);
+		if (ret)
+			goto done;
+	}
+
+	/* Take the PHY lane group out of reset */
+	ret = tp_control_link_reset(link, false);
+	if (ret)
+		goto phy_reset;
+
+	ret = tp_start_link(tp_data, link, false);
+	if (ret)
+		goto reset_link;
+
 	/* After the first power on, use the normal startup path */
 	link->already_configured = false;
 	tp_data->nb_phy_on++;
 	goto done;
 
 reset_link:
-	reset_control_assert(link->lnk_rst);
+	tp_control_link_reset(link, true);
 phy_reset:
 	if (tp_data->nb_phy_on == 0)
-		reset_control_assert(tp_data->phy_rst);
+		tp_control_phy_reset(tp_data, true);
 done:
 	mutex_unlock(&tp_data->lock);
 	return ret;
@@ -1666,12 +1726,12 @@ static int tp_phy_off(struct phy *phy)
 
 	guard(mutex)(&tp_data->lock);
 
-	ret = reset_control_assert(link->lnk_rst);
+	ret = tp_control_link_reset(link, true);
 	if (ret)
 		return ret;
 
 	if (tp_data->nb_phy_on == 1 && !has_already_configured_link(tp_data)) {
-		ret = reset_control_assert(tp_data->phy_rst);
+		ret = tp_control_phy_reset(tp_data, true);
 		if (ret)
 			return ret;
 	}
@@ -1684,18 +1744,13 @@ static int tp_phy_init(struct phy *phy)
 {
 	struct tp_data *tp_data = dev_get_drvdata(phy->dev.parent);
 	struct tp_link *link = phy_get_drvdata(phy);
-	int ret = 0;
 
 	guard(mutex)(&tp_data->lock);
 
-	if (link->phy_type == TYPE_DP) {
-		if (link->already_configured)
-			tp_dp_find_used_lanes(tp_data, link);
-		else
-			ret = tp_dp_phy_init(tp_data, link);
-	}
+	if (link->phy_type == TYPE_DP && link->already_configured)
+		tp_dp_find_used_lanes(tp_data, link);
 
-	return ret;
+	return 0;
 }
 
 static const struct phy_ops cdns_torrent_phy_ops = {
@@ -2568,27 +2623,38 @@ static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *clk, const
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
@@ -2853,18 +2919,20 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 
 	already_configured = tp_is_already_configured(tp_data);
 	if (!already_configured) {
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
 
@@ -3081,7 +3149,7 @@ static void tp_refclk_driver_suspend(struct tp_data *tp_data)
 	refclk_driver->parent_index = tp_refclk_driver_get_parent(hw);
 }
 
-static int tp_refclk_driver_resume(struct tp_data *tp_data)
+static int tp_refclk_driver_resume(const struct tp_data *tp_data)
 {
 	struct clk_hw *hw = tp_data->clk_hw_data->hws[CDNS_TORRENT_REFCLK_DRIVER];
 	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
@@ -3091,56 +3159,131 @@ static int tp_refclk_driver_resume(struct tp_data *tp_data)
 
 static int tp_suspend_noirq(struct device *dev)
 {
+	int ret = 0;
+	bool already_config_link_reset = false;
 	struct tp_data *tp_data = dev_get_drvdata(dev);
-	int i;
 
 	guard(mutex)(&tp_data->lock);
 
 	tp_refclk_driver_suspend(tp_data);
 
-	reset_control_assert(tp_data->phy_rst);
-	reset_control_assert(tp_data->apb_rst);
-	for (i = 0; i < tp_data->nb_links; i++) {
-		reset_control_assert(tp_data->links[i].lnk_rst);
-		tp_data->links[i].already_configured = false;
+	/*
+	 * Put the already configured links into reset when no consumer is holding them
+	 * powered on, so they can be re-initialized properly on resume. Links with a
+	 * consumer are skipped: if the consumer powered them on, the already configured
+	 * flag was cleared, and if it left them powered on, they must not be reset here.
+	 */
+	for (u8 i = 0; i < tp_data->nb_links; i++) {
+		struct tp_link *link = &tp_data->links[i];
+
+		if (link->already_configured) {
+			ret = tp_control_link_reset(link, true);
+			if (ret)
+				return ret;
+
+			link->already_configured = false;
+			already_config_link_reset = true;
+		}
+	}
+
+	/* Put the torrent PHY in reset if all links are in reset */
+	if (already_config_link_reset && !tp_data->nb_phy_on) {
+		ret = tp_control_phy_reset(tp_data, true);
+		if (ret)
+			return ret;
+	}
+
+	if (!tp_data->nb_phy_on) {
+		tp_ref_clks_uninit(tp_data);
+		/* Ignore APB reset assertion error, it is optional anyway */
+		reset_control_assert(tp_data->apb_rst);
 	}
 
-	tp_ref_clks_uninit(tp_data);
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
 
 	mutex_lock(&tp_data->lock);
 
+	/* Enable APB unconditionally */
+	ret = reset_control_deassert(tp_data->apb_rst);
+	if (ret)
+		goto done;
+
 	ret = tp_refclk_driver_resume(tp_data);
 	if (ret)
-		goto done;
+		goto failed;
 
-	ret = tp_ref_clks_init(tp_data);
+	ret = tp_ref_clks_init(tp_data, &ref_clk_changed);
 	if (ret)
-		goto done;
+		goto failed;
 
-	/* Enable APB */
-	reset_control_deassert(tp_data->apb_rst);
+	/*
+	 * Check if the torrent PHY needs to be reconfigured:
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
+	/*
+	 * For each link, if it was powered on and not held in reset,
+	 * wait for the link to start up.
+	 */
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+
+		if (link->phy->power_count && !link->rst_asserted) {
+			ret = tp_start_link(tp_data, link, true);
+			if (ret)
+				goto done;
+		}
+	}
 
 	goto done;
 
-put_lnk_rst:
-	for (i = 0; i < node; i++)
-		reset_control_assert(tp_data->links[i].lnk_rst);
-	reset_control_assert(tp_data->apb_rst);
-
-	tp_ref_clks_uninit(tp_data);
-
+failed:
+	for (u8 i = 0; i < tp_data->nb_links; ++i)
+		tp_control_link_reset(&tp_data->links[i], true);
 done:
 	mutex_unlock(&tp_data->lock);
 	return ret;

-- 
2.56.1

