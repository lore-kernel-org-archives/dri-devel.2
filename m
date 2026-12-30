Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B63606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBfN2yPM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5144910E2A9;
	Wed, 30 Dec 2026 12:27:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17AFC10E20A;
 Wed, 30 Dec 2026 12:27:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DAB5A6023C;
 Wed, 30 Dec 2026 12:27:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798633653;
 b=eSEpsrIpbkSs+AwcWBROmMIJDqyhyT/k7SL3SirdMs3SCvScPCd0f1eNqClq2t4bVsoM
 SFTCncdxaeEDDUM1FLLq75cGtd5md+mgLt0QFyEv+xnM81281z6w+dUk7RRXj61tmzLqA
 o8KmnIsI04SsZgBUjhnPN12hBpWcNqwI4l+0ks5FVbNmGtrOvQZY58NUAHtZIwPjNSb//
 wsQahXYc0h8XzG6JJZetqfpYvY2e/zLnPf76awm1IZlF73qxZDGtpSW72Zp3bnXolSTT+
 d1vx9DYRiWnL9PLFaz2Cx8U2rcgTBzhMNpm4ScIAWQNO9fj0gB9WEYXsSNc8vjKC/9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798633653;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=cg5poz5p8rk6TRaXwGQIdoGd3F8n1yqVxA0bU9z4AYI=;
 b=3QdIzFxbbLsp2wjrGrqbGyBNnRAF20ni8afGr5ix6p8oSBwzFjtqtmrbimWNIdfK258G
 h0Ph0j3Lf8mFx9R3ZqEe72XffOc0q1QOhSGVPFVtg9AvJXq9y1AMnKXi2ed925NNNAZfn
 pZ2YwUwneBQUvAqyvMWdODi79QHacwWynhEb7Cf8jYxomXE1ieLimtJs5OU3GvhPFTYJB
 vMktOBK+BWNUu5SDdL0UZnwGSUh1nATauMW5KXNduzSvGvlRCmGqOG1R9jCqmFc0H2XKn
 LOk+KczR3BmmZowE2Qo6mVHS/cCjoYlcLgvsCkALple8VXTsP7bRprkyUw84nu78kDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0E20C1F000DA;
 Wed, 30 Dec 2026 12:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798633653;
 bh=cg5poz5p8rk6TRaXwGQIdoGd3F8n1yqVxA0bU9z4AYI=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=OBfN2yPMBXiWcTg5IJb9hTyKI5hSt/iww0JTt0efd5W+R2DqvaoYOYmouzbQYaVRw
 s0viZXqUNQUSZxDoLCGaTEr1t2qugY4Vkpi6aWk/WlUPsVBh9072SULPXhYDiEZebY
 07nSt6dSv3cnh2EuLrCmqraqYEuuoQ2RCePW2QMvVxP3HRWlLQbRjcmo5yqZPXtjZc
 y5JUoEXr6UPLLLD3bqwEXuMC83moI4HOhGGTEsX8OA0JKeKYBKQP+FFCqptJ4W3Llv
 d6+dSoJ3sLqthLNH0J4eTGOBrozRRN6p24OUfCTjXK6blSh34qiCqHi2W0uKlArLv0
 btYHa4qG53T4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7470258AE7;
 Wed, 30 Dec 2026 12:27:32 +0000 (UTC)
From: Sirius Crimson via B4 Relay <devnull+crimson1984.foxmail.com@kernel.org>
Date: Wed, 30 Dec 2026 20:27:23 +0800
Subject: [PATCH] drm/msm/dsi: balance the PHY interface clock across runtime PM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-drm-msm-dsi-phy-pm-v1-1-ae44dbc7e50b@foxmail.com>
X-B4-Tracking: v=1; b=H4sIAKv4NGsC/x3MMQqAMAxA0atIZgNtRRGvIg6xjZqhWhoQRby7x
 fEN/z+gnIUVhuqBzKeoHHuBrSvwG+0ro4RicMZ11jUGQ44YNWJQwbTdmCLafvHkybQ0E5QwZV7
 k+qfj9L4faxn1qWQAAAA=
X-Change-ID: 20261230-drm-msm-dsi-phy-pm-18fcaca05aba
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Sirius Crimson <crimson1984@foxmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798633650; l=4375;
 i=crimson1984@foxmail.com; s=20261230; h=from:subject:message-id;
 bh=8jIsMShG4TQTm5CGchmgFWSxNYw7NXGD+9MIjqgsW3Q=;
 b=IWn0qIEz4JyXjQRc8BZPYJ9azMYqfwAx40nkHyvBAdhCqOm7kNkh42RB4KZ/CnCMAfqEyuajq
 KdcZKGuu2tYCP/Yg7j9c0atOfuVgrLx2pDqYIHx9FRGpcovzLtYod6E
X-Developer-Key: i=crimson1984@foxmail.com; a=ed25519;
 pk=Vh5nVWrfRy/LcI5rN1cHSVP6EOgYk0snlrCyp5JKRIo=
X-Endpoint-Received: by B4 Relay for crimson1984@foxmail.com/20261230 with
 auth_id=2052
X-Original-From: Sirius Crimson <crimson1984@foxmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: crimson1984@foxmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sirius Crimson <crimson1984@foxmail.com>

The DSI PHY driver relies on pm_clk_suspend()/pm_clk_resume() to manage
its "iface" clock. However, pm_clk gates the clock only with
clk_disable() without unpreparing it, which keeps the display clock
controller's MMCX power domain pinned even after the DSI PHY is runtime
suspended. On Qualcomm SM8650 (tested on Xiaomi MIX Flip), this
prevents MMCX from powering down when the displays are off.

Manage the "iface" clock explicitly through devm_clk_get() and
RUNTIME_PM_OPS() callbacks (wired via pm_ptr()) calling
clk_prepare_enable() and clk_disable_unprepare(). Also hold a runtime
PM reference around phy->cfg->ops.pll_init(phy) during probe so reading
bootloader PLL state runs with the interface clock prepared and
enabled.

Tested on Xiaomi MIX Flip (SM8650, dual DSC DSI panels).

Codex was used to assist with drafting the patch and commit message
based on SM8650 Xiaomi MIX Flip testing; the changes were reviewed and
verified by the author.

Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c | 42 ++++++++++++++++++++++++++---------
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.h |  1 +
 2 files changed, 32 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
index 1fb3899b88bf2638ff4075fffa867a3d33a0fac1..3c961a98d546b13a402f76f2f8ca436c1fc7b0ca 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
@@ -3,9 +3,9 @@
  * Copyright (c) 2015, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/clk.h>
 #include <linux/clk-provider.h>
 #include <linux/platform_device.h>
-#include <linux/pm_clock.h>
 #include <linux/pm_runtime.h>
 #include <dt-bindings/phy/phy.h>
 
@@ -681,22 +681,25 @@ static int dsi_phy_driver_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	phy->iface_clk = devm_clk_get(dev, "iface");
+	if (IS_ERR(phy->iface_clk))
+		return dev_err_probe(dev, PTR_ERR(phy->iface_clk),
+				     "Unable to get iface clk\n");
+
 	platform_set_drvdata(pdev, phy);
 
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return ret;
 
-	ret = devm_pm_clk_create(dev);
-	if (ret)
-		return ret;
-
-	ret = pm_clk_add(dev, "iface");
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "Unable to get iface clk\n");
-
 	if (phy->cfg->ops.pll_init) {
+		/* PLL initialization also reads the bootloader's PLL state. */
+		ret = pm_runtime_resume_and_get(dev);
+		if (ret < 0)
+			return ret;
+
 		ret = phy->cfg->ops.pll_init(phy);
+		pm_runtime_put_sync(dev);
 		if (ret)
 			return dev_err_probe(dev, ret,
 					     "PLL init failed; need separate clk driver\n");
@@ -711,8 +714,25 @@ static int dsi_phy_driver_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static int dsi_phy_runtime_suspend(struct device *dev)
+{
+	struct msm_dsi_phy *phy = dev_get_drvdata(dev);
+
+	clk_disable_unprepare(phy->iface_clk);
+
+	return 0;
+}
+
+static int dsi_phy_runtime_resume(struct device *dev)
+{
+	struct msm_dsi_phy *phy = dev_get_drvdata(dev);
+
+	/* Preparing iface pins the display clock controller's power domain. */
+	return clk_prepare_enable(phy->iface_clk);
+}
+
 static const struct dev_pm_ops dsi_phy_pm_ops = {
-	SET_RUNTIME_PM_OPS(pm_clk_suspend, pm_clk_resume, NULL)
+	RUNTIME_PM_OPS(dsi_phy_runtime_suspend, dsi_phy_runtime_resume, NULL)
 };
 
 static struct platform_driver dsi_phy_platform_driver = {
@@ -720,7 +740,7 @@ static struct platform_driver dsi_phy_platform_driver = {
 	.driver     = {
 		.name   = "msm_dsi_phy",
 		.of_match_table = dsi_phy_dt_match,
-		.pm = &dsi_phy_pm_ops,
+		.pm = pm_ptr(&dsi_phy_pm_ops),
 	},
 };
 
diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h
index f5d3e806f8fd5146601e2a46fd38992c0ff1e21b..bbe66a0ce975efbb4cd0795c8df0964d007290c1 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.h
@@ -117,6 +117,7 @@ struct msm_dsi_phy {
 	bool regulator_ldo_mode;
 	bool cphy_mode;
 
+	struct clk *iface_clk;
 	struct clk_hw *vco_hw;
 	bool pll_on;
 

---
base-commit: cdc466fd769b9f29887f5921d2db5b7205120973
change-id: 20261230-drm-msm-dsi-phy-pm-18fcaca05aba

Best regards,
-- 
Sirius Crimson <crimson1984@foxmail.com>


