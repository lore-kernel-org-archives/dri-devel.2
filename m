Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8F3606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D10P/87s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FA1410ED5B;
	Mon, 28 Dec 2026 08:26:33 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4DF110E476;
 Mon, 28 Dec 2026 06:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/l
 wILlND8JfJHFmBwpfF87/uRMwxS0bYPAkJB7OpFpY=; b=D10P/87sAiFw9weaAC
 hhNHrKzB6uKTzVsTaePEULCCYauPGWMERkONFMzEsYN+vpobT/CQ41QUZdpUs8Jk
 Kd6jqXe/n3g7KukJOUDhTFDrudf5JI6Jm8CzsXNfC5cEdTzHsParKsXhtbxVi1JF
 fSthAaoWCEWaz+oRBJPsBE2/4=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S11;
 Mon, 28 Dec 2026 14:28:39 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, gregkh@linuxfoundation.org,
 sakari.ailus@linux.intel.com, j@metarealtyinc.ca, i@seaslug.moe,
 arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 9/13] drm/msm/dsi: toggle 7nm PHY resync FIFO before panel init
Date: Mon, 28 Dec 2026 14:28:21 +0800
Message-ID: <20261228062827.1604-9-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAniaCMATJrY0hnOQ--.52210S11
X-Coremail-Antispam: 1Uf129KBjvJXoWxtrW8Cr4kKr1fAw4fKF4Uurg_yoW7Kw4kpF
 WUt34jyrWjyFZaqwsrC3W7C3W5C3WSqayxK3W7K343Z3Zrt34UWFs8AryYgFy5tas7tr17
 t3Z7AFZxWF1xtrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcEfOUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BfM0GsyAZcWDQAA3z
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiekai He <i@seaslug.moe>

Add toggle_resync_fifo() PHY op for 7nm DSI PHYs and invoke it in
dsi_mgr_bridge_power_on() once both bonded link HS clocks are running,
before panel prepare/enable and video-engine start. Keep CLK_EN_SEL set
in C-PHY mode.

Verified on Lenovo Legion Y700 (TB-9707F, SM8250) in #19/#20/#21
(records/display/2026-12-10-cphy-sync-k19-verify.md).

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/dsi.h             |  1 +
 drivers/gpu/drm/msm/dsi/dsi_manager.c     | 15 ++++++++++++---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c     |  8 ++++++++
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.h     |  1 +
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c | 17 ++++++++++++++++-
 5 files changed, 38 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 06401fc00..d63a7bede 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -141,6 +141,7 @@ struct msm_dsi_phy_clk_request {
 
 void msm_dsi_phy_driver_register(void);
 void msm_dsi_phy_driver_unregister(void);
+void msm_dsi_phy_toggle_resync_fifo(struct msm_dsi_phy *phy);
 int msm_dsi_phy_enable(struct msm_dsi_phy *phy,
 			struct msm_dsi_phy_clk_request *clk_req,
 			struct msm_dsi_phy_shared_timings *shared_timings);
diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/dsi/dsi_manager.c
index 1e59c6b32..082b1cf83 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c
@@ -240,6 +240,15 @@ static int dsi_mgr_bridge_power_on(struct drm_bridge *bridge)
 		}
 	}
 
+	/*
+	 * Both link HS clocks (byte0/byte1) are now running with CLK_EN_SEL
+	 * set; toggle PHY resync FIFO before panel init and video-engine start
+	 * instead of after VID_MODE_EN is already running.
+	 */
+	msm_dsi_phy_toggle_resync_fifo(msm_dsi->phy);
+	if (is_bonded_dsi && msm_dsi1)
+		msm_dsi_phy_toggle_resync_fifo(msm_dsi1->phy);
+
 	/*
 	 * Enable before preparing the panel, disable after unpreparing, so
 	 * that the panel can communicate over the DSI link.
@@ -570,9 +579,9 @@ bool msm_dsi_manager_cmd_xfer_trigger(int id, u32 dma_base, u32 len,
 	/*
 	 * The bonded-sync skip applies to writes only: cmd_xfer() already
 	 * exempts reads, and a read has to be triggered on whichever link
-	 * issued it. A write on the slave link is also started by the
-	 * master's trigger, so commit both; on DSI_0 the two pointers are
-	 * the same host and committing twice would restart the transfer.
+	 * issued it. A write on the slave link is started by the master's
+	 * trigger as well, so commit both; on DSI_0 the two pointers are the
+	 * same host and committing twice would restart the transfer.
 	 */
 	if (!is_read && IS_SYNC_NEEDED()) {
 		if (id == DSI_0)
diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
index 1fb3899b8..e7815d69a 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
@@ -734,6 +734,14 @@ void __exit msm_dsi_phy_driver_unregister(void)
 	platform_driver_unregister(&dsi_phy_platform_driver);
 }
 
+void msm_dsi_phy_toggle_resync_fifo(struct msm_dsi_phy *phy)
+{
+	if (!phy)
+		return;
+	if (phy->cfg->ops.toggle_resync_fifo)
+		phy->cfg->ops.toggle_resync_fifo(phy);
+}
+
 int msm_dsi_phy_enable(struct msm_dsi_phy *phy,
 			struct msm_dsi_phy_clk_request *clk_req,
 			struct msm_dsi_phy_shared_timings *shared_timings)
diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h
index f5d3e806f..d2277a976 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h
@@ -21,6 +21,7 @@ struct msm_dsi_phy_ops {
 	void (*save_pll_state)(struct msm_dsi_phy *phy);
 	int (*restore_pll_state)(struct msm_dsi_phy *phy);
 	bool (*set_continuous_clock)(struct msm_dsi_phy *phy, bool enable);
+	void (*toggle_resync_fifo)(struct msm_dsi_phy *phy);
 	int (*parse_dt_properties)(struct msm_dsi_phy *phy);
 };
 
diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index 59a740303..319e4e94f 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -472,8 +472,13 @@ static void dsi_pll_disable_global_clk(struct dsi_pll_7nm *pll)
 
 static void dsi_pll_enable_global_clk(struct dsi_pll_7nm *pll)
 {
-	u32 cfg_1 = DSI_7nm_PHY_CMN_CLK_CFG1_CLK_EN | DSI_7nm_PHY_CMN_CLK_CFG1_CLK_EN_SEL;
+	u32 cfg_1 = DSI_7nm_PHY_CMN_CLK_CFG1_CLK_EN |
+		    DSI_7nm_PHY_CMN_CLK_CFG1_CLK_EN_SEL;
 
+	/*
+	 * Vendor sets CLK_EN | CLK_EN_SEL prior to resync FIFO toggle on both
+	 * master and slave PHYs, and keeps CLK_EN_SEL set in C-PHY mode.
+	 */
 	writel(0x04, pll->phy->base + REG_DSI_7nm_PHY_CMN_CTRL_3);
 	dsi_pll_cmn_clk_cfg1_update(pll, cfg_1, cfg_1);
 }
@@ -1298,6 +1303,15 @@ static const struct regulator_bulk_data dsi_phy_7nm_98400uA_regulators[] = {
 	{ .supply = "vdds", .init_load_uA = 98400 },
 };
 
+static void dsi_phy_7nm_toggle_resync_fifo(struct msm_dsi_phy *phy)
+{
+	/* Toggle RBUF 0->1; mirrors vendor dsi_phy_hw_v4_0_toggle_resync_fifo. C-PHY: no clk_en_sel clear. */
+	writel(0x0, phy->base + REG_DSI_7nm_PHY_CMN_RBUF_CTRL);
+	wmb();
+	writel(0x1, phy->base + REG_DSI_7nm_PHY_CMN_RBUF_CTRL);
+	wmb();
+}
+
 const struct msm_dsi_phy_cfg dsi_phy_7nm_cfgs = {
 	.has_phy_lane = true,
 	.regulator_data = dsi_phy_7nm_36mA_regulators,
@@ -1309,6 +1323,7 @@ const struct msm_dsi_phy_cfg dsi_phy_7nm_cfgs = {
 		.save_pll_state = dsi_7nm_pll_save_state,
 		.restore_pll_state = dsi_7nm_pll_restore_state,
 		.set_continuous_clock = dsi_7nm_set_continuous_clock,
+		.toggle_resync_fifo = dsi_phy_7nm_toggle_resync_fifo,
 	},
 	.min_pll_rate = 600000000UL,
 #ifdef CONFIG_64BIT
-- 
2.43.0

