Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D9B606A339
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a3zk7iiN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEE9A10F8C6;
	Mon, 14 Dec 2026 17:24:53 +0000 (UTC)
X-Greylist: delayed 23431 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 20:37:06 UTC
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E970310EB24;
 Sun, 13 Dec 2026 20:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zH
 NEWBydNT2GNM93J+if0JBYySHB2xPwFF+gi/DDM9w=; b=a3zk7iiNdB6ROmjaED
 d6+1mDJky5Iamoaxv5kvpxZdsTTrLxa1fbrkJxOtBcxB5EHDCYIJ9QS4A2cmCu40
 b9NHKH+B7PcLjEc3G53nochKqBmeZPmYeoTrwx5F+A6Yn2VQc2ViMXL3WrfIJrmC
 4l6OXkM/w11eCs3oJ0ovJ6R8A=
Received: from localhost (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3vxbXAR9rGr7rOQ--.38669S2; 
 Mon, 14 Dec 2026 04:36:40 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] drm/msm/dsi: reparent the DISPCC link clocks at runtime
Date: Mon, 14 Dec 2026 04:36:38 +0800
Message-ID: <20261213203638.30074-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3vxbXAR9rGr7rOQ--.38669S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3Kw1UAw48uryrtr1kZw45GFg_yoW8GF4kKo
 WrXw1xXw18GF1kAayvvwn7tFnrWw17uwn3Grs8Wr4DuF4qvw1DtryxtFZxZw43Xwn8GFWk
 XrZ2qanxJrW3W3W5n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTR9a9VDUUUU
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RgZHmsfAdjz+AAA3Q
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
PLLs while the PLLs are running, and the PLLs are held in reset until
they are prepared.  The device tree assigns the parents at probe time,
when the PHY is still off, so the mux update cannot complete and the RCG
keeps its previous parent.  Rate changes then fail with:

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.

Move the reparenting to dsi_link_clk_set_rate_6g(), prepare the PHY PLL
clocks for the reparent and for the rate changes, and release them again
before returning.  The clocks are fetched optionally, so platforms that
still use assigned-clock-parents are not affected.

A bonded DSI slave is clocked by the PLLs of the clock master.  Record
the clock master while the components are set up, clear it when a host
is unregistered, and reparent a slave to the master's PLLs.

Tested on the Xiaomi Pad 6S Pro (sm8550), which uses bonded DSI: the
display comes up and the RCG update messages are gone.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi.h         |   5 +-
 drivers/gpu/drm/msm/dsi/dsi_cfg.c     |  15 +--
 drivers/gpu/drm/msm/dsi/dsi_host.c    | 142 +++++++++++++++++---------
 drivers/gpu/drm/msm/dsi/dsi_manager.c |  20 ++++
 4 files changed, 119 insertions(+), 63 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.h b/drivers/gpu/drm/msm/dsi/dsi.h
index 93c028a12..faba1b87d 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.h
+++ b/drivers/gpu/drm/msm/dsi/dsi.h
@@ -85,6 +85,9 @@ int msm_dsi_host_register(struct mipi_dsi_host *host);
 void msm_dsi_host_unregister(struct mipi_dsi_host *host);
 void msm_dsi_host_set_phy_mode(struct mipi_dsi_host *host,
 			struct msm_dsi_phy *src_phy);
+void msm_dsi_host_set_clock_master(struct mipi_dsi_host *host,
+				   struct mipi_dsi_host *master);
+void msm_dsi_host_clear_clock_master(struct mipi_dsi_host *host);
 int msm_dsi_host_set_src_pll(struct mipi_dsi_host *host,
 			struct msm_dsi_phy *src_phy);
 void msm_dsi_host_reset_phy(struct mipi_dsi_host *host);
@@ -98,7 +101,6 @@ int msm_dsi_host_init(struct msm_dsi *msm_dsi);
 int msm_dsi_runtime_suspend(struct device *dev);
 int msm_dsi_runtime_resume(struct device *dev);
 int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host);
-int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host);
 int dsi_link_clk_set_rate_v2(struct msm_dsi_host *msm_host);
 int dsi_link_clk_enable_6g(struct msm_dsi_host *msm_host);
 int dsi_link_clk_enable_v2(struct msm_dsi_host *msm_host);
@@ -116,7 +118,6 @@ int dsi_dma_base_get_6g(struct msm_dsi_host *msm_host, uint64_t *iova);
 int dsi_dma_base_get_v2(struct msm_dsi_host *msm_host, uint64_t *iova);
 int dsi_clk_init_v2(struct msm_dsi_host *msm_host);
 int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host);
-int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_host);
 int dsi_calc_clk_rate_v2(struct msm_dsi_host *msm_host, bool is_bonded_dsi);
 int dsi_calc_clk_rate_6g(struct msm_dsi_host *msm_host, bool is_bonded_dsi);
 void msm_dsi_host_snapshot(struct msm_disp_state *disp_state, struct mipi_dsi_host *host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi_cfg.c b/drivers/gpu/drm/msm/dsi/dsi_cfg.c
index da3fe6824..d46cca57a 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_cfg.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_cfg.c
@@ -284,17 +284,6 @@ static const struct msm_dsi_host_cfg_ops msm_dsi_6g_v2_host_ops = {
 	.calc_clk_rate = dsi_calc_clk_rate_6g,
 };
 
-static const struct msm_dsi_host_cfg_ops msm_dsi_6g_v2_9_host_ops = {
-	.link_clk_set_rate = dsi_link_clk_set_rate_6g_v2_9,
-	.link_clk_enable = dsi_link_clk_enable_6g,
-	.link_clk_disable = dsi_link_clk_disable_6g,
-	.clk_init_ver = dsi_clk_init_6g_v2_9,
-	.tx_buf_alloc = dsi_tx_buf_alloc_6g,
-	.tx_buf_get = dsi_tx_buf_get_6g,
-	.tx_buf_put = dsi_tx_buf_put_6g,
-	.dma_base_get = dsi_dma_base_get_6g,
-	.calc_clk_rate = dsi_calc_clk_rate_6g,
-};
 
 static const struct msm_dsi_cfg_handler dsi_cfg_handlers[] = {
 	{MSM_DSI_VER_MAJOR_V2, MSM_DSI_V2_VER_MINOR_8064,
@@ -342,9 +331,9 @@ static const struct msm_dsi_cfg_handler dsi_cfg_handlers[] = {
 	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_8_0,
 		&sm8650_dsi_cfg, &msm_dsi_6g_v2_host_ops},
 	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_9_0,
-		&sm8650_dsi_cfg, &msm_dsi_6g_v2_9_host_ops},
+		&sm8650_dsi_cfg, &msm_dsi_6g_v2_host_ops},
 	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_10_0,
-		&kaanapali_dsi_cfg, &msm_dsi_6g_v2_9_host_ops},
+		&kaanapali_dsi_cfg, &msm_dsi_6g_v2_host_ops},
 };
 
 const struct msm_dsi_cfg_handler *msm_dsi_cfg_get(u32 major, u32 minor)
diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 78f0fd259..ac9cfd32f 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -128,6 +128,9 @@ struct msm_dsi_host {
 	struct clk *dsi_pll_byte_clk;
 	struct clk *dsi_pll_pixel_clk;
 
+	/* For bonded DSI, the host whose PHY PLLs clock this link */
+	struct msm_dsi_host *clock_master;
+
 	unsigned long byte_clk_rate;
 	bool byte_intf_clk_div_2;
 	unsigned long pixel_clk_rate;
@@ -267,6 +270,7 @@ int dsi_clk_init_v2(struct msm_dsi_host *msm_host)
 int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
 {
 	struct platform_device *pdev = msm_host->pdev;
+	struct device *dev = &pdev->dev;
 	int ret = 0;
 
 	msm_host->byte_intf_clk = msm_clk_get(pdev, "byte_intf");
@@ -274,41 +278,36 @@ int dsi_clk_init_6g_v2(struct msm_dsi_host *msm_host)
 		ret = PTR_ERR(msm_host->byte_intf_clk);
 		pr_err("%s: can't find byte_intf clock. ret=%d\n",
 			__func__, ret);
-	}
-
-	return ret;
-}
-
-int dsi_clk_init_6g_v2_9(struct msm_dsi_host *msm_host)
-{
-	struct device *dev = &msm_host->pdev->dev;
-	int ret;
-
-	ret = dsi_clk_init_6g_v2(msm_host);
-	if (ret)
 		return ret;
+	}
 
-	msm_host->byte_src_clk = devm_clk_get(dev, "byte_src");
+	/*
+	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
+	 * PLLs while the PLLs run, so platforms that reparent them at runtime
+	 * provide these clocks explicitly.  Older platforms rely on
+	 * assigned-clock-parents and do not have them.
+	 */
+	msm_host->byte_src_clk = devm_clk_get_optional(dev, "byte_src");
 	if (IS_ERR(msm_host->byte_src_clk))
 		return dev_err_probe(dev, PTR_ERR(msm_host->byte_src_clk),
-				     "can't get byte_src clock\n");
+				     "failed to get byte_src clock\n");
 
-	msm_host->dsi_pll_byte_clk = devm_clk_get(dev, "dsi_pll_byte");
-	if (IS_ERR(msm_host->dsi_pll_byte_clk))
-		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
-				     "can't get dsi_pll_byte clock\n");
-
-	msm_host->pixel_src_clk = devm_clk_get(dev, "pixel_src");
+	msm_host->pixel_src_clk = devm_clk_get_optional(dev, "pixel_src");
 	if (IS_ERR(msm_host->pixel_src_clk))
 		return dev_err_probe(dev, PTR_ERR(msm_host->pixel_src_clk),
-				     "can't get pixel_src clock\n");
+				     "failed to get pixel_src clock\n");
+
+	msm_host->dsi_pll_byte_clk = devm_clk_get_optional(dev, "dsi_pll_byte");
+	if (IS_ERR(msm_host->dsi_pll_byte_clk))
+		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_byte_clk),
+				     "failed to get dsi_pll_byte clock\n");
 
-	msm_host->dsi_pll_pixel_clk = devm_clk_get(dev, "dsi_pll_pixel");
+	msm_host->dsi_pll_pixel_clk = devm_clk_get_optional(dev, "dsi_pll_pixel");
 	if (IS_ERR(msm_host->dsi_pll_pixel_clk))
 		return dev_err_probe(dev, PTR_ERR(msm_host->dsi_pll_pixel_clk),
-				     "can't get dsi_pll_pixel clock\n");
+				     "failed to get dsi_pll_pixel clock\n");
 
-	return 0;
+	return ret;
 }
 
 static int dsi_clk_init(struct msm_dsi_host *msm_host)
@@ -382,16 +381,62 @@ int msm_dsi_runtime_resume(struct device *dev)
 
 int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 {
+	struct msm_dsi_host *clk_master = msm_host->clock_master;
 	unsigned long byte_intf_clk_rate;
 	long rounded_byte_clk_rate;
+	bool byte_pll_on = false;
+	bool pixel_pll_on = false;
 	int ret;
 
+	if (!clk_master)
+		clk_master = msm_host;
+
+	/*
+	 * The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
+	 * PLLs while the PLLs are running, and the PLLs are held in reset until
+	 * they are prepared.  Prepare them for the reparent and for the rate
+	 * changes below.  A bonded DSI slave is clocked by the PLLs of the
+	 * clock master.
+	 */
+	if (msm_host->byte_src_clk && clk_master->dsi_pll_byte_clk) {
+		ret = clk_prepare_enable(clk_master->dsi_pll_byte_clk);
+		if (ret) {
+			dev_err(&msm_host->pdev->dev,
+				"Failed to enable dsi_pll_byte: %d\n", ret);
+		} else {
+			byte_pll_on = true;
+			ret = clk_set_parent(msm_host->byte_src_clk,
+					     clk_master->dsi_pll_byte_clk);
+			if (ret)
+				dev_err(&msm_host->pdev->dev,
+					"Failed to parent byte_src -> dsi_pll_byte: %d\n",
+					ret);
+		}
+	}
+
+	if (msm_host->pixel_src_clk && clk_master->dsi_pll_pixel_clk) {
+		ret = clk_prepare_enable(clk_master->dsi_pll_pixel_clk);
+		if (ret) {
+			dev_err(&msm_host->pdev->dev,
+				"Failed to enable dsi_pll_pixel: %d\n", ret);
+		} else {
+			pixel_pll_on = true;
+			ret = clk_set_parent(msm_host->pixel_src_clk,
+					     clk_master->dsi_pll_pixel_clk);
+			if (ret)
+				dev_err(&msm_host->pdev->dev,
+					"Failed to parent pixel_src -> dsi_pll_pixel: %d\n",
+					ret);
+		}
+	}
+
 	rounded_byte_clk_rate = clk_round_rate(msm_host->byte_clk,
 					       msm_host->byte_clk_rate);
 	if (rounded_byte_clk_rate < 0) {
 		pr_err("%s: failed to round byte clock rate, %ld\n",
 		       __func__, rounded_byte_clk_rate);
-		return rounded_byte_clk_rate;
+		ret = rounded_byte_clk_rate;
+		goto out;
 	}
 
 	msm_host->byte_clk_rate = rounded_byte_clk_rate;
@@ -403,13 +448,13 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 				  msm_host->byte_clk_rate);
 	if (ret) {
 		pr_err("%s: dev_pm_opp_set_rate failed %d\n", __func__, ret);
-		return ret;
+		goto out;
 	}
 
 	ret = clk_set_rate(msm_host->pixel_clk, msm_host->pixel_clk_rate);
 	if (ret) {
 		pr_err("%s: Failed to set rate pixel clk, %d\n", __func__, ret);
-		return ret;
+		goto out;
 	}
 
 	if (msm_host->byte_intf_clk) {
@@ -421,31 +466,17 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 		if (ret) {
 			pr_err("%s: Failed to set rate byte intf clk, %d\n",
 			       __func__, ret);
-			return ret;
+			goto out;
 		}
 	}
 
-	return 0;
-}
-
-int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host)
-{
-	struct device *dev = &msm_host->pdev->dev;
-	int ret;
-
-	/*
-	 * DSI PHY PLLs have to be enabled to allow reparenting to them, so
-	 * cannot use assigned-clock-parents.
-	 */
-	ret = clk_set_parent(msm_host->byte_src_clk, msm_host->dsi_pll_byte_clk);
-	if (ret)
-		dev_err(dev, "Failed to parent byte_src -> dsi_pll_byte: %d\n", ret);
-
-	ret = clk_set_parent(msm_host->pixel_src_clk, msm_host->dsi_pll_pixel_clk);
-	if (ret)
-		dev_err(dev, "Failed to parent pixel_src -> dsi_pll_pixel: %d\n", ret);
+out:
+	if (pixel_pll_on)
+		clk_disable_unprepare(clk_master->dsi_pll_pixel_clk);
+	if (byte_pll_on)
+		clk_disable_unprepare(clk_master->dsi_pll_byte_clk);
 
-	return dsi_link_clk_set_rate_6g(msm_host);
+	return ret;
 }
 
 int dsi_link_clk_enable_6g(struct msm_dsi_host *msm_host)
@@ -2384,6 +2415,21 @@ void msm_dsi_host_set_phy_mode(struct mipi_dsi_host *host,
 	msm_host->cphy_mode = src_phy->cphy_mode;
 }
 
+void msm_dsi_host_set_clock_master(struct mipi_dsi_host *host,
+				   struct mipi_dsi_host *master)
+{
+	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
+
+	msm_host->clock_master = master ? to_msm_dsi_host(master) : msm_host;
+}
+
+void msm_dsi_host_clear_clock_master(struct mipi_dsi_host *host)
+{
+	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
+
+	msm_host->clock_master = NULL;
+}
+
 void msm_dsi_host_reset_phy(struct mipi_dsi_host *host)
 {
 	struct msm_dsi_host *msm_host = to_msm_dsi_host(host);
diff --git a/drivers/gpu/drm/msm/dsi/dsi_manager.c b/drivers/gpu/drm/msm/dsi/dsi_manager.c
index 531d4ff78..630d7193c 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_manager.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_manager.c
@@ -80,6 +80,7 @@ static int dsi_mgr_setup_components(int id)
 		 */
 		msm_dsi_phy_set_usecase(msm_dsi->phy, MSM_DSI_PHY_STANDALONE);
 		msm_dsi_host_set_phy_mode(msm_dsi->host, msm_dsi->phy);
+		msm_dsi_host_set_clock_master(msm_dsi->host, msm_dsi->host);
 
 		ret = msm_dsi_host_register(msm_dsi->host);
 		if (ret)
@@ -103,6 +104,15 @@ static int dsi_mgr_setup_components(int id)
 		msm_dsi_host_set_phy_mode(msm_dsi->host, msm_dsi->phy);
 		msm_dsi_host_set_phy_mode(other_dsi->host, other_dsi->phy);
 
+		/*
+		 * A bonded DSI slave is clocked by the PHY PLLs of the clock
+		 * master, so both hosts have to reparent to it.
+		 */
+		msm_dsi_host_set_clock_master(master_link_dsi->host,
+					      clk_master_dsi->host);
+		msm_dsi_host_set_clock_master(slave_link_dsi->host,
+					      clk_master_dsi->host);
+
 		/* Register slave host first, so that slave DSI device
 		 * has a chance to probe, and do not block the master
 		 * DSI device's probe.
@@ -597,6 +607,16 @@ int msm_dsi_manager_register(struct msm_dsi *msm_dsi)
 void msm_dsi_manager_unregister(struct msm_dsi *msm_dsi)
 {
 	struct msm_dsi_manager *msm_dsim = &msm_dsim_glb;
+	int i;
+
+	/*
+	 * The other host may reparent its clocks through this one, drop the
+	 * reference before the host goes away.
+	 */
+	for (i = 0; i < DSI_MAX; i++) {
+		if (msm_dsim->dsi[i] && msm_dsim->dsi[i] != msm_dsi)
+			msm_dsi_host_clear_clock_master(msm_dsim->dsi[i]->host);
+	}
 
 	if (msm_dsi->host)
 		msm_dsi_host_unregister(msm_dsi->host);
-- 
2.56.1

