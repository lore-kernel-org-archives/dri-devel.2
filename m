Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED672606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TMC7DAzL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B473410ED32;
	Mon, 28 Dec 2026 08:25:50 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BADE10EA6F;
 Mon, 28 Dec 2026 06:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QB
 A/SMLn3rdm9A35/GPDyUnceacjgeC9YEqTB21rYf0=; b=TMC7DAzLkH0YQlKLMA
 jqDNiwbHAWNUMC/AxV85gFKe/ljFoJLQDuFw4lbqeepX2N9vpForHOiWrLAUAhov
 gfis6Qjw2ZuoVfDhjSya46U/+yjo0lUB0QOVu+3PIugklfnEYU0kMMMOng1l6bR2
 O8Q40Cp8NoeDD3CLIKGjKHGrE=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S9;
 Mon, 28 Dec 2026 14:28:37 +0800 (CST)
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
Subject: [PATCH 7/13] drm/msm/dsi/phy: 7nm: configure slave PHY clock dividers
 before PLL start
Date: Mon, 28 Dec 2026 14:28:19 +0800
Message-ID: <20261228062827.1604-7-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <01-drm-msm-cover-20261228@163.com>
References: <01-drm-msm-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAniaCMATJrY0hnOQ--.52210S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1xAFy7GFy7XFyUur4xCrg_yoW5tr4DpF
 W8tw1jk3yqyF97WrsrXF4DZrZ5CF1SqFWxtF17Kw13Can3t345GrW5C3s5GFy3Cr97uFsr
 X3sFkayDXF1FvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jctxDUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BXM0GsyAZUVsAAA3N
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

In bonded dual-DSI mode, msm_dsi_phy_enable() resets both PHYs and then
explicitly skips msm_dsi_phy_pll_restore_state() for MSM_DSI_PHY_SLAVE.
In dsi_pll_7nm_vco_prepare(), the driver enables PLL bias, digital reset,
global clock, and RBUF_CTRL on the slave PHY, but never reprograms the
slave PHY's CMN_CLK_CFG0 divider or CMN_CLK_CFG1 DSICLK_SEL fields.

As a result, after PHY reset on a 7nm bonded C-PHY link (SM8250 / Lenovo
TB-9707F), the slave PHY remains at its reset defaults for these fields
(CMN_CLK_CFG0 = 0xf1, DSICLK_SEL = 0) while the master PHY runs with
CMN_CLK_CFG0 = 0x11 and DSICLK_SEL = 3.

Match the hardware programming sequence in dsi_pll_7nm_vco_prepare()
before asserting CMN_PLL_CNTRL: mirror the master PHY's pix_clk_div
(DIV_CTRL_7_4) with bit_clk_div = 1 (DIV_CTRL_3_0) to the slave PHY's
CMN_CLK_CFG0, and mirror the master PHY's DSICLK_SEL to the slave PHY's
CMN_CLK_CFG1. Mirroring the master's current DSICLK_SEL rather than
hardcoding a value keeps the sequence valid for both D-PHY and C-PHY
configurations.

After this change, both cold boot and suspend/resume converge cleanly to:
  dsi0_phy: CMN_CLK_CFG0 = 0x11, CMN_CLK_CFG1 = 0x33
  dsi1_phy: CMN_CLK_CFG0 = 0x11, CMN_CLK_CFG1 = 0x37

Fixes: 1ef7c99d145c ("drm/msm/dsi: add support for 7nm DSI PHY/PLL")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index 43f9182a3..59a740303 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -500,6 +500,20 @@ static int dsi_pll_7nm_vco_prepare(struct clk_hw *hw)
 	if (pll_7nm->slave)
 		dsi_pll_enable_pll_bias(pll_7nm->slave);
 
+	if (pll_7nm->slave) {
+		u32 cfg0 = readl(pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_CLK_CFG0);
+		u32 cfg1 = readl(pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_CLK_CFG1);
+
+		/* Mirror pix_clk_div (DIV_CTRL_7_4) and force slave bit_clk_div = 1 */
+		dsi_pll_cmn_clk_cfg0_write(pll_7nm->slave,
+					   (cfg0 & DSI_7nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4__MASK) |
+					   DSI_7nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(1));
+		dsi_pll_cmn_clk_cfg1_update(pll_7nm->slave,
+					    DSI_7nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK,
+					    cfg1);
+		wmb(); /* ensure slave clock divider/mux config lands before PLL start */
+	}
+
 	/* Start PLL */
 	writel(BIT(0), pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_PLL_CNTRL);
 
@@ -721,9 +735,9 @@ static int dsi_7nm_set_usecase(struct msm_dsi_phy *phy)
 
 /*
  * The post dividers and mux clocks are created using the standard divider and
- * mux API. Unlike the 14nm PHY, the slave PLL doesn't need its dividers/mux
- * state to follow the master PLL's divider/mux state. Therefore, we don't
- * require special clock ops that also configure the slave PLL registers
+ * mux API. In bonded mode, dsi_pll_7nm_vco_prepare() mirrors the master PHY's
+ * pixel divider and DSICLK_SEL (with bit_clk_div = 1) to the slave PHY before
+ * starting the PLL, so special slave-aware clock ops are not required here.
  */
 static int pll_7nm_register(struct dsi_pll_7nm *pll_7nm, struct clk_hw **provided_clocks)
 {
-- 
2.43.0

