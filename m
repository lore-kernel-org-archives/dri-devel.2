Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6C4606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N8UBIcAa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02D2E10E299;
	Mon, 28 Dec 2026 08:25:15 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5AAA10ED10;
 Mon, 28 Dec 2026 06:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ue
 O1/rl1G5spYrmTfbPKGHDRjFqr5fiGV7m2Ml4D/7w=; b=N8UBIcAaj08GssEp4s
 m+jqQctdhn13WMzjM8J1q/oj2ktSGUucgrkk5178IZawXXWy9s2P0YLYSnV5idsS
 b+rSrgfcY/KZYeozQzwbA5BRtn8kc/7Iwx+98X+cG6ErtibMT0irGOWnTMrsSES1
 Bh6otfFPenQvoNM1eBRwi6ec8=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S3;
 Mon, 28 Dec 2026 14:28:30 +0800 (CST)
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
Subject: [PATCH 1/13] drm/msm/dsi: phy 7nm: program the lane config for C-PHY
 and start the PLL
Date: Mon, 28 Dec 2026 14:28:13 +0800
Message-ID: <20261228062827.1604-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAniaCMATJrY0hnOQ--.52210S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr18ur48XFyxXr1kKF1rJFb_yoW5GrW5pF
 y8Ka10yr98AF9rXa97Za45Ca4rA392q3ZayFnFgF95u3Z8Z348JrWY9a93K34Yy34fKF4j
 yrWxAFZ8uF1qyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkeOJUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A7KzmsyAY4UqwAA3P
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

From: ShioUmiusi <i@seaslug.moe>

Two register writes are missing for a three-lane C-PHY link.

LANE_CFG1 is hardcoded to 0x84, which is a four-lane D-PHY mapping; the
comment above it admits the value should be calculated. In C-PHY mode the
bootloader programs 0x04, and with 0x84 only the leftmost part of the panel
updates. Select by cphy_mode, leaving D-PHY on the existing value. This still
does not derive the mapping from phy->lanes, but it stops actively breaking
the mode the rest of the function already branches on.

PLL_SYSTEM_MUXES is left at whatever the bootloader programmed. For a bonded
dual-link setup it has to be 0xc0 before the PLL comes out of shutdown, with a
short settle delay; leaving it alone leaves the bonded PLL unconfigured.

Signed-off-by: ShioUmiusi <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index 5d805a797..43f9182a3 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -1096,7 +1096,9 @@ static int dsi_7nm_phy_enable(struct msm_dsi_phy *phy,
 	data = DSI_7nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
 	       DSI_7nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, base + REG_DSI_7nm_PHY_CMN_CTRL_0);
+	writel(0xc0, phy->pll_base + REG_DSI_7nm_PHY_PLL_SYSTEM_MUXES);
 	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+	ndelay(250);
 
 	/* Assert PLL core reset */
 	writel(0x00, base + REG_DSI_7nm_PHY_CMN_PLL_CNTRL);
@@ -1110,9 +1112,17 @@ static int dsi_7nm_phy_enable(struct msm_dsi_phy *phy,
 	    (readl(base + REG_DSI_7nm_PHY_CMN_REVISION_ID0) & (0xf0)) == 0x20)
 		writel(0x04, base + REG_DSI_7nm_PHY_CMN_CTRL_4);
 
-	/* Configure PHY lane swap (TODO: we need to calculate this) */
+	/*
+	 * Configure PHY lane swap (TODO: we need to calculate this)
+	 *
+	 * The 0x84 below is a four-lane D-PHY mapping. This controller runs
+	 * three lanes in C-PHY mode, where the bootloader programs 0x04, and
+	 * with 0x84 no data reaches the panel. Until the value is actually
+	 * derived from phy->lanes and phy->cphy_mode, pick it by mode.
+	 */
 	writel(0x21, base + REG_DSI_7nm_PHY_CMN_LANE_CFG0);
-	writel(0x84, base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
+	writel(phy->cphy_mode ? 0x04 : 0x84,
+	       base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
 
 	if (phy->cphy_mode)
 		writel(BIT(6), base + REG_DSI_7nm_PHY_CMN_GLBL_CTRL);
-- 
2.43.0

