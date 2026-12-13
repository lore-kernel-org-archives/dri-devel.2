Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B8606A688
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pTFFQ+Ve
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DC8C10F8DC;
	Mon, 14 Dec 2026 17:26:06 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 877AC10E646;
 Sun, 13 Dec 2026 14:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mm
 3vKXmO9KnmIkt1TSsiPcbXkCTFoQZtRNQiGvhpWHw=; b=pTFFQ+VeSQfqCEUkui
 eG5Q7ju861RZAcZqgL5mwcvYz+Ax/Xbj7eh6aE1QnKIc5lfz0pT+dSKKxamSQcih
 1AbQvU5bMaEizTX2+KNjD6eZ9/FTc4BIYycpIgyNKdr48Rpl89a1lVSd7QOmaa/G
 tnC8rAtzCict2VOPI5NuW71qc=
Received: from localhost (unknown [])
 by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id
 _____wD310xXph5r+yqFPQ--.4809S2; 
 Sun, 13 Dec 2026 22:06:16 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, Yong Zhang <zy349931@163.com>
Subject: [PATCH] drm/msm/dsi: keep the pixel clock on while the RCG changes
Date: Sun, 13 Dec 2026 22:06:14 +0800
Message-ID: <20261213140614.10280-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD310xXph5r+yqFPQ--.4809S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCrW3ZFyDZw1xKF1DCF43trb_yoWrXr13p3
 43Krn8tanrAwsFkw43t3WrAr1rtF40qayfJa43G347Awn8J3yvqrs2kw1Yqay5tr97Xa15
 KayagrnxuFy0yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEGYLDUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hgiJ2sepliAvwAA3D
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

The dispcc pixel RCG uses clk_pixel_ops, whose set_rate always writes
the hardware update bit and waits for it to clear.  That update only
completes while the RCG is running, but the pixel clock is normally only
enabled later, in dsi_link_clk_enable():

  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.

The timed-out update happens inside dev_pm_opp_set_rate(): changing the
byte clock rate changes the shared DSI PHY VCO, and clk_change_rate()
then re-rates the pixel RCG as a side effect, while the pixel clock is
still off.

Set the pixel output divider to the requested rate and enable the pixel
clock for the whole dsi_link_clk_set_rate_6g() call.  The link is not
transmitting yet, and dsi_link_clk_enable() still performs the real
enable afterwards.

Tested on the Xiaomi Pad 6S Pro (sm8550): the pclk0/pclk1 messages are
gone, no PLL lock failure occurs, and the display keeps working.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 40 ++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index 78f0fd259..996eeb989 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -384,14 +384,38 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 {
 	unsigned long byte_intf_clk_rate;
 	long rounded_byte_clk_rate;
+	struct clk *pclk_src, *pixel_pll = NULL;
+	bool pixel_enabled = false;
 	int ret;
 
+	/*
+	 * The pixel RCG uses clk_pixel_ops, which always writes the hardware
+	 * update bit.  That update only completes while the RCG is running, but
+	 * the pixel clock is normally only enabled later, in
+	 * dsi_link_clk_enable().  dev_pm_opp_set_rate() below changes the shared
+	 * DSI PHY VCO and therefore re-rates the pixel RCG as a side effect, so
+	 * set the pixel output divider to the requested rate and keep the pixel
+	 * clock enabled for the whole function.
+	 */
+	pclk_src = clk_get_parent(msm_host->pixel_clk);
+	if (pclk_src)
+		pixel_pll = clk_get_parent(pclk_src);
+	if (pixel_pll)
+		clk_set_rate(pixel_pll, msm_host->pixel_clk_rate);
+
+	if (!clk_prepare_enable(msm_host->pixel_clk))
+		pixel_enabled = true;
+	else
+		dev_warn(&msm_host->pdev->dev,
+			 "failed to enable pixel clk for the rate change\n");
+
 	rounded_byte_clk_rate = clk_round_rate(msm_host->byte_clk,
 					       msm_host->byte_clk_rate);
 	if (rounded_byte_clk_rate < 0) {
 		pr_err("%s: failed to round byte clock rate, %ld\n",
 		       __func__, rounded_byte_clk_rate);
-		return rounded_byte_clk_rate;
+		ret = rounded_byte_clk_rate;
+		goto out_disable;
 	}
 
 	msm_host->byte_clk_rate = rounded_byte_clk_rate;
@@ -403,13 +427,13 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 				  msm_host->byte_clk_rate);
 	if (ret) {
 		pr_err("%s: dev_pm_opp_set_rate failed %d\n", __func__, ret);
-		return ret;
+		goto out_disable;
 	}
 
 	ret = clk_set_rate(msm_host->pixel_clk, msm_host->pixel_clk_rate);
 	if (ret) {
 		pr_err("%s: Failed to set rate pixel clk, %d\n", __func__, ret);
-		return ret;
+		goto out_disable;
 	}
 
 	if (msm_host->byte_intf_clk) {
@@ -421,11 +445,17 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *msm_host)
 		if (ret) {
 			pr_err("%s: Failed to set rate byte intf clk, %d\n",
 			       __func__, ret);
-			return ret;
+			goto out_disable;
 		}
 	}
 
-	return 0;
+	ret = 0;
+
+out_disable:
+	if (pixel_enabled)
+		clk_disable_unprepare(msm_host->pixel_clk);
+
+	return ret;
 }
 
 int dsi_link_clk_set_rate_6g_v2_9(struct msm_dsi_host *msm_host)
-- 
2.56.1

