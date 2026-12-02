Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92364606A684
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=azQB0S0o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE6BB1122D9;
	Wed,  2 Dec 2026 15:11:37 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A01641122D9
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 15:11:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6487C4E4184C;
 Wed,  2 Dec 2026 15:11:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2E4136075F;
 Wed,  2 Dec 2026 15:11:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2717211EA05D1; Wed, 02 Dec 2026 16:11:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796224287; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=GQYB8gWfPjnz4Vb4mnqVSXs/zkTWaFhUQXozV1NJtoM=;
 b=azQB0S0oW5vXcz+MVgt24nkDYKBBqeXD2qhFLDBde3g7oXQ325v1j4ls0ctv12WQpMjy8y
 NndGrCT//M0Yti30/gGd3pZjffGFxa0O/vK0+yyVSHOnF/LR64XHvYai2foPkK23I7DXO0
 LDMbC4R16t7fKyXMCmNlRLVOx7s186Rw1E3WVxXA7/Q7NZ374UJfgGeoNe2cQgJJoeyP/E
 +7nMUC9pWAvOfmAwejTJW9jlOgUc/7zM92z/Sw5+5N7xeHqS+3/M/cD3zTyRLrmrr1NBQp
 S9PnRwdHu8UMIRmi3TyKfd8hPXqee/stji/dZI6Gwq8ucCqb5gCOmC3MoDpQmw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:09:05 +0100
Subject: [PATCH v2 20/22] phy: cadence-torrent: rework suspend/resume to
 restore link config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-phy-cadence-torrent-ng-v2-20-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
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
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
needed, the driver checks whether the PHY kept its configuration using
tp_is_already_configured(). If no link was powered on, or the
configuration was lost while links are still powered, all the links and
the PHY are put in reset, tp_configure_links() re-programs the PHY, and
the resets are restored to their previous state.

To track that state, struct tp_link gains an rst_asserted flag, updated
by the new tp_control_link_reset() helper that every link-reset
transition (power_on, power_off, cleanup, resume) goes through.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 99 ++++++++++++++++++++++---------
 1 file changed, 72 insertions(+), 27 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 02e3c91316d5..7c4c20b005a9 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -348,6 +348,7 @@ struct tp_link {
 	u8 num_lanes;
 	u8 max_lanes;
 	u16 bit_rate; /* in Mb/s */
+	bool rst_asserted;
 	enum cdns_torrent_ssc_mode ssc_mode;
 };
 
@@ -1492,6 +1493,21 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 	return ret;
 }
 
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
 static int tp_phy_on(struct phy *phy)
 {
 	struct tp_link *link = phy_get_drvdata(phy);
@@ -1516,7 +1532,7 @@ static int tp_phy_on(struct phy *phy)
 	}
 
 	/* Take the PHY lane group out of reset */
-	ret = reset_control_deassert(link->lnk_rst);
+	ret = tp_control_link_reset(link, false);
 	if (ret)
 		goto failed;
 
@@ -1553,7 +1569,7 @@ static int tp_phy_on(struct phy *phy)
 	return 0;
 
 failed:
-	reset_control_assert(link->lnk_rst);
+	tp_control_link_reset(link, true);
 	if (tp_data->nb_phy_on == 0)
 		reset_control_assert(tp_data->phy_rst);
 
@@ -1568,7 +1584,7 @@ static int tp_phy_off(struct phy *phy)
 
 	guard(mutex)(&tp_data->lock);
 
-	ret = reset_control_assert(link->lnk_rst);
+	ret = tp_control_link_reset(link, true);
 	if (ret)
 		return ret;
 
@@ -2694,7 +2710,7 @@ static int tp_dp_reg_base_init(struct platform_device *pdev, struct tp_data *tp_
 static void tp_cleanup_remove(struct tp_data *tp_data)
 {
 	for (u8 i = 0; i < tp_data->nb_links; ++i) {
-		reset_control_assert(tp_data->links[i].lnk_rst);
+		tp_control_link_reset(&tp_data->links[i], true);
 		reset_control_put(tp_data->links[i].lnk_rst);
 	}
 
@@ -2984,7 +3000,7 @@ static void tp_refclk_driver_suspend(struct tp_data *tp_data)
 	refclk_driver->parent_index = tp_refclk_driver_get_parent(hw);
 }
 
-static int tp_refclk_driver_resume(struct tp_data *tp_data)
+static int tp_refclk_driver_resume(const struct tp_data *tp_data)
 {
 	struct clk_hw *hw = tp_data->clk_hw_data->hws[CDNS_TORRENT_REFCLK_DRIVER];
 	struct tp_refclk_driver *refclk_driver = tp_refclk_driver_to_clk_data(hw);
@@ -2994,51 +3010,80 @@ static int tp_refclk_driver_resume(struct tp_data *tp_data)
 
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
+	bool config_needed = false;
+	bool restore_resets = false;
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
 
 	ret = tp_ref_clks_init(tp_data);
 	if (ret)
-		return ret;
+		goto failed;
 
-	/* Enable APB */
-	reset_control_deassert(tp_data->apb_rst);
+	/* Check if we have lost the configuration */
+	if (!tp_data->nb_phy_on) {
+		/* All the links are in reset, and the torrent PHY is in reset */
+		config_needed = true;
 
-	ret = tp_configure_links(tp_data);
-	if (ret)
-		goto put_lnk_rst;
+	} else if (!tp_is_already_configured(tp_data)) {
+		/* First put all the links in reset, and the PHY in reset */
+		for (u8 i = 0; i < tp_data->nb_links; ++i)
+			reset_control_assert(tp_data->links[i].lnk_rst);
+
+		reset_control_assert(tp_data->phy_rst);
+		config_needed = true;
+		restore_resets = true;
+	}
+
+	if (config_needed) {
+		ret = tp_configure_links(tp_data);
+		if (ret)
+			goto failed;
+	}
+
+	if (restore_resets) {
+		/* Restore resets in previous state */
+		reset_control_deassert(tp_data->phy_rst);
+
+		for (u8 i = 0; i < tp_data->nb_links; ++i) {
+			struct tp_link *link = &tp_data->links[i];
+
+			if (!link->rst_asserted)
+				reset_control_deassert(link->lnk_rst);
+		}
+	}
 
 	return 0;
 
-put_lnk_rst:
-	for (i = 0; i < node; i++)
-		reset_control_assert(tp_data->links[i].lnk_rst);
-	reset_control_assert(tp_data->apb_rst);
+failed:
+	for (u8 i = 0; i < tp_data->nb_links; ++i)
+		tp_control_link_reset(&tp_data->links[i], true);
 
-	tp_ref_clks_uninit(tp_data);
+	reset_control_assert(tp_data->phy_rst);
 
 	return ret;
 }

-- 
2.56.1

