Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD58A606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=niLb1JSM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E13E110EE31;
	Wed, 23 Dec 2026 08:45:28 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BC8410EEB4
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:47:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C270F4E41A65;
 Tue, 22 Dec 2026 16:47:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8A424602E5;
 Tue, 22 Dec 2026 16:47:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B5E20103C196E; Tue, 22 Dec 2026 17:47:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797958029; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=iF1bJq7MZ5lRPbJZHAGUDXfqQx+HhzA3Mbv33navCTc=;
 b=niLb1JSMQAJZ1Xm1NoNtSI887NGB6kQIBHcuyJZJDi6KiHP8L+S7OGijO/JgpL9JIXQdFo
 b6b98Oc2LftRYLbRP/Kvd1AHyl3Oy46SNnBPwcgtkkgMCCahY7/QtO5Oq8Kno6gbCHDMeP
 nGOym9Leci48yFo5G2VXdtqGQ5ckEdEywEOh4l/VnjHQnLiC9tmSmH72whgr7nU+hzm2Lw
 i9t/zdi6mHfd1YRJFQVSnkn8eaHXCvHX60RnnmvIAYwEOm2BdvsfPtjC2p3tGIz1L4nytT
 AipdMWINEIQpNpbvWJlRYPc6IrPzSKkOJtcvdVl+sH4v2SVyvIeKsW395TPeig==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:54 +0100
Subject: [PATCH v4 21/22] phy: cadence-torrent: rewrite Torrent PHY driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phy-cadence-torrent-ng-v4-21-5319a401a2e0@bootlin.com>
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
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:21 +0000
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

The Cadence Torrent PHY (sd0801) is a multi-protocol SerDes used in
several SoCs, among them the Texas Instruments J72xx family. Its
programming depends on many parameters: the selected protocol (each
associated PLL has to be set to a different frequency), the DisplayPort
bit rate, the reference clock frequency, whether spread-spectrum
clocking (SSC) is enabled, the number of lanes, and the PHY revision
and technology (process node).

The current phy-cadence-torrent driver hard-codes, for every supported
configuration, the set of register values to program. Because this
configuration space is large, adding a new board or a new combination
of standards requires duplicating dozens of opaque register values,
which is inflexible and hard to maintain.

This new driver version computes the register values instead:

  - registers that depend on the reference clock frequency or on a PLL
    frequency are computed at run time, from the reference clock
    obtained through the clock framework and from the PLL frequency
    derived from the selected standard;
  - the other registers, which only depend on the standard type, the
    PHY revision and the technology, are handled by one function per
    register, using an internal table selected through a
    standard/revision/technology key.

The PHY revision and technology are detected automatically from the
PHY identification registers.

Compared with the existing driver, this rewrite provides:

  - support for all the reference clock frequencies supported by the
    Cadence Torrent PHY;
  - support for multiple links per standard without restriction, as
    described in the "Supported PHY configurations" table of the user
    guide;
  - the ability to reconfigure the DisplayPort link rate dynamically,
    regardless of the reference clock frequency, which also allows the
    spread-spectrum clocking (SSC) to be enabled or disabled at run
    time;
  - the ability to reconfigure the SerDes link rate dynamically (for
    example, to switch between SGMII and 2500BASE-X), which would rely
    on the PHY set_mode() operation, not implemented yet.

The register calculations were initially derived from the Cadence
"Torrent Programmers Guide" spreadsheet in versions 0.28, then the
driver was partially updated by using the version 0.30 of this
spreadsheet.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 7220 ++++++++++++++---------------
 1 file changed, 3463 insertions(+), 3757 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 915fdca3be7b..70bc6952e7ac 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -21,11 +21,6 @@
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 
-#define REF_CLK_19_2MHZ		19200000
-#define REF_CLK_25MHZ		25000000
-#define REF_CLK_100MHZ		100000000
-#define REF_CLK_156_25MHZ	156250000
-
 #define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		4
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
@@ -33,30 +28,20 @@
 #define POLL_TIMEOUT_US		5000
 #define PLL_LOCK_TIMEOUT	100000
 
-#define DP_PLL0			BIT(0)
-#define DP_PLL1			BIT(1)
-
 #define TORRENT_COMMON_CDB_OFFSET	0x0
 
-#define TORRENT_TX_LANE_CDB_OFFSET(ln, block_offset, reg_offset)	\
-				((0x4000 << (block_offset)) +		\
-				(((ln) << 9) << (reg_offset)))
+#define TORRENT_TX_LANE_CDB_OFFSET(ln, block_offset, reg_offset) \
+	((0x4000U << (block_offset)) + (((ln) << 9) << (reg_offset)))
 
-#define TORRENT_RX_LANE_CDB_OFFSET(ln, block_offset, reg_offset)	\
-				((0x8000 << (block_offset)) +		\
-				(((ln) << 9) << (reg_offset)))
+#define TORRENT_RX_LANE_CDB_OFFSET(ln, block_offset, reg_offset) \
+	((0x8000U << (block_offset)) + (((ln) << 9) << (reg_offset)))
 
-#define TORRENT_PHY_PCS_COMMON_OFFSET(block_offset)	\
-				(0xC000 << (block_offset))
+#define TORRENT_PHY_PCS_COMMON_OFFSET(block_offset) (0xC000U << (block_offset))
 
-#define TORRENT_PHY_PCS_LANE_CDB_OFFSET(ln, block_offset, reg_offset)	\
-				((0xD000 << (block_offset)) +		\
-				(((ln) << 8) << (reg_offset)))
+#define TORRENT_PHY_PCS_LANE_CDB_OFFSET(ln, block_offset, reg_offset) \
+	((0xD000U << (block_offset)) + (((ln) << 8) << (reg_offset)))
 
-#define TORRENT_PHY_PMA_COMMON_OFFSET(block_offset)	\
-				(0xE000 << (block_offset))
-
-#define TORRENT_DPTX_PHY_OFFSET		0x0
+#define TORRENT_PHY_PMA_COMMON_OFFSET(block_offset) (0xE000U << (block_offset))
 
 /*
  * register offsets from DPTX PHY register block base (i.e MHDP
@@ -77,6 +62,12 @@
  * register offsets from SD0801 PHY register block base (i.e MHDP
  * register base + 0x500000)
  */
+#define CMN_PID_TYPE			0x0000U
+#define CMN_PID_NUM			0x0003U
+#define CMN_PID_REV			0x0004U
+#define CMN_PID_MFG			0x0008U
+#define CMN_PID_NODE			0x0009U
+
 #define CMN_SSM_BANDGAP_TMR		0x0021U
 #define CMN_SSM_BIAS_TMR		0x0022U
 #define CMN_PLLSM0_PLLPRE_TMR		0x002AU
@@ -90,52 +81,29 @@
 #define CMN_BGCAL_INIT_TMR		0x0064U
 #define CMN_BGCAL_ITER_TMR		0x0065U
 #define CMN_IBCAL_INIT_TMR		0x0074U
-#define CMN_PLL0_VCOCAL_TCTRL		0x0082U
-#define CMN_PLL0_VCOCAL_INIT_TMR	0x0084U
-#define CMN_PLL0_VCOCAL_ITER_TMR	0x0085U
-#define CMN_PLL0_VCOCAL_REFTIM_START	0x0086U
-#define CMN_PLL0_VCOCAL_PLLCNT_START	0x0088U
-#define CMN_PLL0_INTDIV_M0		0x0090U
-#define CMN_PLL0_FRACDIVL_M0		0x0091U
-#define CMN_PLL0_FRACDIVH_M0		0x0092U
-#define CMN_PLL0_HIGH_THR_M0		0x0093U
-#define CMN_PLL0_DSM_DIAG_M0		0x0094U
-#define CMN_PLL0_DSM_FBH_OVRD_M0	0x0095U
-#define CMN_PLL0_DSM_FBL_OVRD_M0	0x0096U
-#define CMN_PLL0_SS_CTRL1_M0		0x0098U
-#define CMN_PLL0_SS_CTRL2_M0            0x0099U
-#define CMN_PLL0_SS_CTRL3_M0            0x009AU
-#define CMN_PLL0_SS_CTRL4_M0            0x009BU
-#define CMN_PLL0_LOCK_REFCNT_START      0x009CU
-#define CMN_PLL0_LOCK_PLLCNT_START	0x009EU
-#define CMN_PLL0_LOCK_PLLCNT_THR        0x009FU
-#define CMN_PLL0_INTDIV_M1		0x00A0U
-#define CMN_PLL0_FRACDIVH_M1		0x00A2U
-#define CMN_PLL0_HIGH_THR_M1		0x00A3U
-#define CMN_PLL0_DSM_DIAG_M1		0x00A4U
-#define CMN_PLL0_SS_CTRL1_M1		0x00A8U
-#define CMN_PLL0_SS_CTRL2_M1		0x00A9U
-#define CMN_PLL0_SS_CTRL3_M1		0x00AAU
-#define CMN_PLL0_SS_CTRL4_M1		0x00ABU
-#define CMN_PLL1_VCOCAL_TCTRL		0x00C2U
-#define CMN_PLL1_VCOCAL_INIT_TMR	0x00C4U
-#define CMN_PLL1_VCOCAL_ITER_TMR	0x00C5U
-#define CMN_PLL1_VCOCAL_REFTIM_START	0x00C6U
-#define CMN_PLL1_VCOCAL_PLLCNT_START	0x00C8U
-#define CMN_PLL1_INTDIV_M0		0x00D0U
-#define CMN_PLL1_FRACDIVL_M0		0x00D1U
-#define CMN_PLL1_FRACDIVH_M0		0x00D2U
-#define CMN_PLL1_HIGH_THR_M0		0x00D3U
-#define CMN_PLL1_DSM_DIAG_M0		0x00D4U
-#define CMN_PLL1_DSM_FBH_OVRD_M0	0x00D5U
-#define CMN_PLL1_DSM_FBL_OVRD_M0	0x00D6U
-#define CMN_PLL1_SS_CTRL1_M0		0x00D8U
-#define CMN_PLL1_SS_CTRL2_M0            0x00D9U
-#define CMN_PLL1_SS_CTRL3_M0            0x00DAU
-#define CMN_PLL1_SS_CTRL4_M0            0x00DBU
-#define CMN_PLL1_LOCK_REFCNT_START      0x00DCU
-#define CMN_PLL1_LOCK_PLLCNT_START	0x00DEU
-#define CMN_PLL1_LOCK_PLLCNT_THR        0x00DFU
+
+#define CMN_PLLx_Mx_REG_OFFSET(o, x)   ({ u32 __x = (x); (o) + 16U * (__x) * (__x); })
+
+#define CMN_PLLx_VCOCAL_TCTRL(x)	(0x0082U + 32U * (x))
+#define CMN_PLLx_VCOCAL_INIT_TMR(x)	(0x0084U + 32U * (x))
+#define CMN_PLLx_VCOCAL_ITER_TMR(x)	(0x0085U + 32U * (x))
+#define CMN_PLLx_VCOCAL_REFTIM_START(x)	(0x0086U + 32U * (x))
+#define CMN_PLLx_VCOCAL_PLLCNT_START(x)	(0x0088U + 32U * (x))
+#define CMN_PLLx_INTDIV_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x0090U, x)
+#define CMN_PLLx_FRACDIVL_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x0091U, x)
+#define CMN_PLLx_FRACDIVH_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x0092U, x)
+#define CMN_PLLx_HIGH_THR_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x0093U, x)
+#define CMN_PLLx_DSM_DIAG_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x0094U, x)
+#define CMN_PLLx_DSM_FBH_OVRD_Mx(x)	CMN_PLLx_Mx_REG_OFFSET(0x0095U, x)
+#define CMN_PLLx_DSM_FBL_OVRD_Mx(x)	CMN_PLLx_Mx_REG_OFFSET(0x0096U, x)
+#define CMN_PLLx_SS_CTRL1_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x0098U, x)
+#define CMN_PLLx_SS_CTRL2_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x0099U, x)
+#define CMN_PLLx_SS_CTRL3_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x009AU, x)
+#define CMN_PLLx_SS_CTRL4_Mx(x)		CMN_PLLx_Mx_REG_OFFSET(0x009BU, x)
+#define CMN_PLLx_LOCK_REFCNT_START(x)	(0x009CU + 32U * (x))
+#define CMN_PLLx_LOCK_PLLCNT_START(x)	(0x009EU + 32U * (x))
+#define CMN_PLLx_LOCK_PLLCNT_THR(x)	(0x009FU + 32U * (x))
+
 #define CMN_TXPUCAL_TUNE		0x0103U
 #define CMN_TXPUCAL_INIT_TMR		0x0104U
 #define CMN_TXPUCAL_ITER_TMR		0x0105U
@@ -148,21 +116,14 @@
 #define CMN_SD_CAL_ITER_TMR		0x0125U
 #define CMN_SD_CAL_REFTIM_START		0x0126U
 #define CMN_SD_CAL_PLLCNT_START		0x0128U
-#define CMN_PDIAG_PLL0_CTRL_M0		0x01A0U
-#define CMN_PDIAG_PLL0_CLK_SEL_M0	0x01A1U
-#define CMN_PDIAG_PLL0_CP_PADJ_M0	0x01A4U
-#define CMN_PDIAG_PLL0_CP_IADJ_M0	0x01A5U
-#define CMN_PDIAG_PLL0_FILT_PADJ_M0	0x01A6U
-#define CMN_PDIAG_PLL0_CTRL_M1		0x01B0U
-#define CMN_PDIAG_PLL0_CLK_SEL_M1	0x01B1U
-#define CMN_PDIAG_PLL0_CP_PADJ_M1	0x01B4U
-#define CMN_PDIAG_PLL0_CP_IADJ_M1	0x01B5U
-#define CMN_PDIAG_PLL0_FILT_PADJ_M1	0x01B6U
-#define CMN_PDIAG_PLL1_CTRL_M0		0x01C0U
-#define CMN_PDIAG_PLL1_CLK_SEL_M0	0x01C1U
-#define CMN_PDIAG_PLL1_CP_PADJ_M0	0x01C4U
-#define CMN_PDIAG_PLL1_CP_IADJ_M0	0x01C5U
-#define CMN_PDIAG_PLL1_FILT_PADJ_M0	0x01C6U
+
+#define CMN_PDIAG_PLLx_CTRL_Mx(x)	(0x01A0U + 16U * (x))
+#define CMN_PDIAG_PLLx_CLK_SEL_Mx(x)	(0x01A1U + 16U * (x))
+#define CMN_PDIAG_PLLx_ITRIM_Mx(x)      (0x01A3U + 16U * (x))
+#define CMN_PDIAG_PLLx_CP_PADJ_Mx(x)	(0x01A4U + 16U * (x))
+#define CMN_PDIAG_PLLx_CP_IADJ_Mx(x)	(0x01A5U + 16U * (x))
+#define CMN_PDIAG_PLLx_FILT_PADJ_Mx(x)	(0x01A6U + 16U * (x))
+
 #define CMN_DIAG_BIAS_OVRD1		0x01E1U
 
 /* PMA TX Lane registers */
@@ -288,95 +249,252 @@ struct tp_refclk_driver {
 #define tp_received_refclk_to_tp_data(_hw) \
 	container_of(_hw, struct tp_data, received_refclk)
 
-enum cdns_torrent_phy_type {
-	TYPE_NONE,
-	TYPE_DP,
-	TYPE_PCIE,
-	TYPE_SGMII,
-	TYPE_QSGMII,
-	TYPE_USB,
-	TYPE_USXGMII,
-	TYPE_PCIE_ML,
-	TYPE_XAUI,
-};
-
-enum cdns_torrent_ref_clk {
-	CLK_ANY,
-	CLK_19_2_MHZ,
-	CLK_25_MHZ,
-	CLK_100_MHZ,
-	CLK_156_25_MHZ,
-};
-
-enum cdns_torrent_ssc_mode {
-	NO_SSC,
-	EXTERNAL_SSC,
-	INTERNAL_SSC,
-	ANY_SSC,
-};
-
-/* Unique key id for vals table entry
- * REFCLK0_RATE | REFCLK1_RATE | LINK0_TYPE | LINK1_TYPE | SSC_TYPE
- */
-#define REFCLK0_SHIFT	15
-#define REFCLK0_MASK	GENMASK(18, 15)
-#define REFCLK1_SHIFT	11
-#define REFCLK1_MASK	GENMASK(14, 11)
-#define LINK0_SHIFT	7
-#define LINK0_MASK	GENMASK(10, 7)
-#define LINK1_SHIFT	3
-#define LINK1_MASK	GENMASK(6, 3)
-#define SSC_SHIFT	0
-#define SSC_MASK	GENMASK(2, 0)
-
-#define CDNS_TORRENT_KEY(refclk0, refclk1, link0, link1, ssc) \
-			((((refclk0) << REFCLK0_SHIFT) & REFCLK0_MASK) | \
-			(((refclk1) << REFCLK1_SHIFT) & REFCLK1_MASK) | \
-			(((link0) << LINK0_SHIFT) & LINK0_MASK) | \
-			(((link1) << LINK1_SHIFT) & LINK1_MASK) | \
-			(((ssc) << SSC_SHIFT) & SSC_MASK))
-
-#define CDNS_TORRENT_KEY_ANYCLK(link0, link1) \
-			CDNS_TORRENT_KEY(CLK_ANY, CLK_ANY, \
-					 (link0), (link1), ANY_SSC)
+/* Revisions and revision masks */
+enum tp_revision {
+	REV_R100,
+	REV_R110,
+	REV_R120,
+	REV_R130,
+	REV_R140,
+	REV_R150,
+	REV_R200,
+	REV_R210,
+	REV_R220,
+};
+
+#define REV_MSK_R220		BIT(REV_R220)
+#define REV_MSK_R210		BIT(REV_R210)
+#define REV_MSK_R210P		(REV_MSK_R210 | REV_MSK_R220)
+#define REV_MSK_R200		BIT(REV_R200)
+#define REV_MSK_R200P		(REV_MSK_R200 | REV_MSK_R210P)
+#define REV_MSK_R150		BIT(REV_R150)
+#define REV_MSK_R150P		(REV_MSK_R150 | REV_MSK_R200P)
+#define REV_MSK_R140		BIT(REV_R140)
+#define REV_MSK_R140P		(REV_MSK_R140 | REV_MSK_R150P)
+#define REV_MSK_R130		BIT(REV_R130)
+#define REV_MSK_R130P		(REV_MSK_R130 | REV_MSK_R140P)
+#define REV_MSK_R120		BIT(REV_R120)
+#define REV_MSK_R120P		(REV_MSK_R120 | REV_MSK_R130P)
+#define REV_MSK_R110		BIT(REV_R110)
+#define REV_MSK_R110P		(REV_MSK_R110 | REV_MSK_R120P)
+#define REV_MSK_R100		BIT(REV_R100)
+#define REV_MSK_R100P		(REV_MSK_R100 | REV_MSK_R110P)
+
+/* Technology tags */
+#define TECH_TSMC_16		BIT(0)
+#define TECH_TSMC_16_0805	BIT(1)
+#define TECH_TSMC_12		BIT(2)
+#define TECH_TSMC_7		BIT(3)
+#define TECH_TSMC_5		BIT(4)
+#define TECH_TSMC_5A		BIT(5)
+#define TECH_TSMC_5_0806	BIT(6)
+#define TECH_TSMC_4		BIT(7)
+#define TECH_TSMC_3		BIT(8)
+#define TECH_SS_7		BIT(9)
+#define TECH_SS_5		BIT(10)
+#define TECH_IN_16		BIT(11)
+#define TECH_IN_I18A_0801	BIT(12)
+#define TECH_IN_I18A_0807	BIT(13)
+#define TECH_UMC_14		BIT(14)
+
+#define TECH_SS_ALL		(TECH_SS_7 | TECH_SS_5)
+
+#define TECH_TSMC_ALL		(TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 | \
+				 TECH_TSMC_7 | TECH_TSMC_5 | TECH_TSMC_5A | \
+				 TECH_TSMC_5_0806 | TECH_TSMC_4 | TECH_TSMC_3)
+
+#define TECH_INTEL_ALL		(TECH_IN_16 | TECH_IN_I18A_0801 | TECH_IN_I18A_0807)
+
+#define TECH_UMC_ALL		(TECH_UMC_14)
+
+#define TECH_ALL		(TECH_SS_ALL | TECH_TSMC_ALL | TECH_INTEL_ALL | TECH_UMC_ALL)
+
+/* PHY standards */
+enum tp_std_type {
+	STD_TYPE_NONE,
+	STD_TYPE_PCIE,
+	STD_TYPE_USB_TXRX,
+	STD_TYPE_DP,
+	STD_TYPE_XAUI,
+	STD_TYPE_SGMII,
+	STD_TYPE_SATA,
+	STD_TYPE_USXGMII,
+};
+
+#define STD_FLAG_NONE		0
+#define STD_FLAG_USB_G1		BIT(1)
+#define STD_FLAG_USB_IO_11V	BIT(2)
+#define STD_FLAG_XAUI_LP	BIT(3)
+#define STD_FLAG_SATA_LP	BIT(4)
+#define STD_FLAG_SGMIIP		BIT(5)
+#define STD_FLAG_QSGMII		BIT(6)
+#define STD_FLAG_PCIE_ML	BIT(7)
+#define STD_FLAG_S_SSC		BIT(8) /* Same SSC */
+#define STD_FLAG_U_SSC		BIT(9) /* No SSC for PCIe */
+
+#define STD_FLAG_FIND_CFG_MASK	(STD_FLAG_USB_G1 | STD_FLAG_XAUI_LP | STD_FLAG_SATA_LP | \
+				 STD_FLAG_SGMIIP | STD_FLAG_PCIE_ML)
+
+#define STD_FLAGS_FROM_ID(std_id)	((std_id) >> 4)
+#define STD_TYPE_FROM_ID(std_id)	((std_id) & 0x0F)
+#define STD_ID(std_type, std_flags)	((std_flags) << 4 | (std_type))
+
+enum tp_standard0 {
+	STD0_NONE = STD_ID(STD_TYPE_NONE, STD_FLAG_NONE),
+	/* PCIe Gen 1,2,3 Single Link */
+	STD0_PCIE_SL = STD_ID(STD_TYPE_PCIE, STD_FLAG_NONE),
+	/* PCIe Gen 1,2,3 Multiple Links */
+	STD0_PCIE_ML = STD_ID(STD_TYPE_PCIE, STD_FLAG_PCIE_ML),
+	/* USB 3.0 / 3.1 (Gen 1 Only) */
+	STD0_USB_G1 = STD_ID(STD_TYPE_USB_TXRX, STD_FLAG_USB_G1),
+	/* USB 3.0 / 3.1 */
+	STD0_USB = STD_ID(STD_TYPE_USB_TXRX, STD_FLAG_NONE),
+	/* Display Port / eDP */
+	STD0_DP = STD_ID(STD_TYPE_DP, STD_FLAG_NONE),
+	/* XAUI (1X Only) */
+	STD0_XAUI_LP = STD_ID(STD_TYPE_XAUI, STD_FLAG_XAUI_LP),
+	/* XAUI */
+	STD0_XAUI = STD_ID(STD_TYPE_XAUI, STD_FLAG_NONE),
+	/* SGMII / QSGMII */
+	STD0_SGMII_1G_5G = STD_ID(STD_TYPE_SGMII, STD_FLAG_NONE),
+	/* SGMII 2.5 Gbps */
+	STD0_SGMII_2P5G = STD_ID(STD_TYPE_SGMII, STD_FLAG_SGMIIP),
+	/* SATA (1.5 and 3.0 Only) */
+	STD0_SATA_LP = STD_ID(STD_TYPE_SATA, STD_FLAG_SATA_LP),
+	/* SATA */
+	STD0_SATA = STD_ID(STD_TYPE_SATA, STD_FLAG_NONE),
+	/* USXGMII */
+	STD0_USXGMII = STD_ID(STD_TYPE_USXGMII, STD_FLAG_NONE),
+};
+
+enum tp_standard1 {
+	STD1_NONE = STD_ID(STD_TYPE_NONE, STD_FLAG_NONE),
+	/* USB 3.0 / 3.1 */
+	STD1_USB = STD_ID(STD_TYPE_USB_TXRX, STD_FLAG_NONE),
+	/* USB 3.0 / 3.1 Same SSC */
+	STD1_USB_SS = STD_ID(STD_TYPE_USB_TXRX, STD_FLAG_S_SSC),
+	/* USB 3.0 / 3.1 Unique SSC */
+	STD1_USB_US = STD_ID(STD_TYPE_USB_TXRX, STD_FLAG_U_SSC),
+	/* Display Port / eDP */
+	STD1_DP = STD_ID(STD_TYPE_DP, STD_FLAG_NONE),
+	/* XAUI */
+	STD1_XAUI = STD_ID(STD_TYPE_XAUI, STD_FLAG_NONE),
+	/* XAUI Same SSC since sharing PLL0 */
+	STD1_XAUI_SS = STD_ID(STD_TYPE_XAUI, STD_FLAG_S_SSC),
+	/* SGMII / QSGMII */
+	STD1_SGMII_1G_5G = STD_ID(STD_TYPE_SGMII, STD_FLAG_NONE),
+	/* SGMII 2.5 Gbps */
+	STD1_SGMII_2P5G = STD_ID(STD_TYPE_SGMII, STD_FLAG_SGMIIP),
+	/* SGMII Same SSC */
+	STD1_SGMII_1G_5G_SS = STD_ID(STD_TYPE_SGMII, STD_FLAG_S_SSC),
+	/* SGMII Unique SSC */
+	STD1_SGMII_1G_5G_US = STD_ID(STD_TYPE_SGMII, STD_FLAG_U_SSC),
+	/* SATA */
+	STD1_SATA = STD_ID(STD_TYPE_SATA, STD_FLAG_NONE),
+	/* USXGMII */
+	STD1_USXGMII = STD_ID(STD_TYPE_USXGMII, STD_FLAG_NONE),
+};
+
+enum tp_pll_freq {
+	PLL_UNUSED,
+	PLL_DP,
+	PLL_6_00_GHZ,
+	PLL_6_25_GHZ,
+	PLL_8_00_GHZ,
+	PLL_10_00_GHZ,
+	PLL_10_31_GHZ,
+};
+
+enum tp_pll_fb_div_mode {
+	PLL_FB_DIV_MODE_FBR,
+	PLL_FB_DIV_MODE_DR,
+	PLL_FB_DIV_MODE_D32,
+};
+
+union tp_reg_cfg_key {
+	struct {
+		u16 std;
+		u16 rev;
+		u32 tech;
+	};
+	u64 key;
+};
+
+struct tp_reg_cfg {
+	union tp_reg_cfg_key cfg;
+	u32 std_flags;
+	u16 val;
+};
 
 struct tp_link {
 	struct phy *phy;
 	struct reset_control *lnk_rst;
-	enum cdns_torrent_phy_type phy_type;
-	bool already_configured;
+	enum tp_std_type type;
+	u32 flags;
+	u8 std_idx;
 	u8 mlane;
 	u8 num_lanes;
 	u8 max_lanes;
 	u16 bit_rate; /* in Mb/s */
 	bool rst_asserted;
-	enum cdns_torrent_ssc_mode ssc_mode;
+	bool already_configured;
+};
+
+struct tp_standard {
+	enum tp_std_type type : 16;
+	u8 ssc_mode; /* CDNS_SERDES_NO_SSC, ... */
+	u32 flags; /* Common flags shared between all links using this standard */
+};
+
+#define MAX_NUM_STANDARDS 2
+
+enum tp_pll_id { PLL0_MODE0, PLL0_MODE1, PLL1_MODE0, TP_NB_PLLS };
+
+struct tp_pll_data {
+	u32 freq_khz;
+	u32 ref_clk_khz;
+	bool ssc;
+	bool fractional_mode;
+	enum tp_pll_fb_div_mode fb_div_mode : 8;
+};
+
+struct tp_init_data {
+	u8 block_offset_shift;
+	u8 reg_offset_shift;
+	u8 mask_available_lanes;
+	bool usxgmii_refclk_rcv_out_en : 1;
+	bool rxda_des_clk_2x_en : 1;
 };
 
 struct tp_data {
 	void __iomem *base; /* DPTX registers base */
 	void __iomem *sd_base; /* SD0801 registers base */
+
 	/* Protect `nb_phy_on` and concurrent register writes */
 	struct mutex lock;
-
-	u32 dp_pll;
-	u32 protocol_bitmask;
 	struct reset_control *phy_rst;
 	struct reset_control *apb_rst;
 	struct device *dev;
 	struct clk *clk;
 	struct clk *clk1;
-	enum cdns_torrent_ref_clk ref_clk_rate;
-	enum cdns_torrent_ref_clk ref_clk1_rate;
+	u32 ref_clk_khz;
+	u32 ref_clk1_khz;
+
+	u32 tech_tag;
+	enum tp_revision rev;
 
 	bool ref_clks_initialized;
 	bool rst_asserted;
 	u8 mask_used_lanes;
 	u8 nb_phy_on;
+	u8 nb_links;
 
+	struct tp_standard standards[MAX_NUM_STANDARDS];
+	struct tp_pll_data plls[TP_NB_PLLS];
 	struct tp_link links[MAX_NUM_LANES];
-	int nb_links;
-	const struct cdns_torrent_data *init_data;
+
+	const struct tp_link_cfg *link_cfg;
+	const struct tp_init_data *init_data;
 
 	struct tp_reg_base reg_common_cdb;
 	struct tp_reg_base reg_phy_pcs_common_cdb;
@@ -401,57 +519,462 @@ enum phy_powerstate {
 	POWERSTATE_A3 = 3,
 };
 
-struct cdns_reg_pairs {
-	u32 val;
-	u32 off;
-};
-
-struct cdns_torrent_vals {
-	const struct cdns_reg_pairs *reg_pairs;
-	u32 num_regs;
-};
-
-struct cdns_torrent_vals_entry {
-	u32 key;
-	const struct cdns_torrent_vals *vals;
-};
+#define REG_COMPUTED 0xFFFF
 
-struct cdns_torrent_vals_table {
-	const struct cdns_torrent_vals_entry *entries;
-	u32 num_entries;
+struct tp_link_cfg {
+	enum tp_standard0 std0;
+	enum tp_standard1 std1;
+	enum tp_pll_freq pll_freq[TP_NB_PLLS];
+	u16 phy_pll_cfg;
+	u16 pll_clk_sel[TP_NB_PLLS];
+	u16 xcvr_diag_plldrc_ctrl[MAX_NUM_STANDARDS];
+	u16 xcvr_diag_hsclk_sel[MAX_NUM_STANDARDS];
+	u16 xcvr_diag_hsclk_div[MAX_NUM_STANDARDS];
 };
 
-struct cdns_torrent_data {
-	u8 block_offset_shift;
-	u8 reg_offset_shift;
-	u8 mask_available_lanes;
-	struct cdns_torrent_vals_table link_cmn_vals_tbl;
-	struct cdns_torrent_vals_table xcvr_diag_vals_tbl;
-	struct cdns_torrent_vals_table pcs_cmn_vals_tbl;
-	struct cdns_torrent_vals_table phy_pma_cmn_vals_tbl;
-	struct cdns_torrent_vals_table cmn_vals_tbl;
-	struct cdns_torrent_vals_table tx_ln_vals_tbl;
-	struct cdns_torrent_vals_table rx_ln_vals_tbl;
+static const struct tp_link_cfg tp_link_cfgs[] = {
+	{
+		/* PLL 0 M0: PCIe, PLL 0 M1: PCIe, PLL 1: None */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0001,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: PCIe (No SSC), PLL 0 M1: PCIe (No SSC), PLL 1: USB */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_USB_US,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_10_00_GHZ },
+		.phy_pll_cfg = 0x0003,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x8600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x00C9 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: PCIe, PLL 0 M1: PCIe, PLL 1: DP */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_DP,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_DP },
+		.phy_pll_cfg = 0x0003,
+		.pll_clk_sel = { 0x0601, 0x0400, REG_COMPUTED },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0019 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0001 },
+		.xcvr_diag_hsclk_div = { 0x0001, REG_COMPUTED },
+	},
+	{
+		/* PLL 0 M0: PCIe, PLL 0 M1: PCIe, PLL 1: XAUI */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_XAUI,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_6_25_GHZ },
+		.phy_pll_cfg = 0x0003,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: PCIe (No SSC), PLL 0 M1: PCIe (No SSC), PLL 1: SGMII */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_SGMII_1G_5G_US,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_10_00_GHZ },
+		.phy_pll_cfg = 0x0003,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0601 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x091B },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0101 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0003 },
+	},
+	{
+		/* PLL 0 M0: PCIe, PLL 0 M1: PCIe, PLL 1: SGMII 2.5 */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_SGMII_2P5G,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_6_25_GHZ },
+		.phy_pll_cfg = 0x0003,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0601 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0092 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0010 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: PCIe, PLL 0 M1: PCIe, PLL 1: USXGMII */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_USXGMII,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_10_31_GHZ },
+		.phy_pll_cfg = 0x0003,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: PCIe, PLL 0 M1: PCIe, PLL 1: SATA */
+		.std0 = STD0_PCIE_SL,	.std1 = STD1_SATA,
+		.pll_freq = { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_6_00_GHZ },
+		.phy_pll_cfg = 0x0003,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x089A },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0111 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0013 },
+	},
+	{
+		/* PLL 0 M0: PCIe, PLL 0 M1: Unused, PLL 1: PCIe */
+		.std0 = STD0_PCIE_ML,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0812, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0100, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: PCIe / USB, PLL 0 M1: Unused, PLL 1: PCIe */
+		.std0 = STD0_PCIE_ML,	.std1 = STD1_USB_SS,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x8600, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0812, 0x0041 },
+		.xcvr_diag_hsclk_sel = { 0x0100, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0013, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: PCIe / SGMII, PLL 0 M1: Unused, PLL 1: PCIe */
+		.std0 = STD0_PCIE_ML,	.std1 = STD1_SGMII_1G_5G_SS,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0812, 0x0113 },
+		.xcvr_diag_hsclk_sel = { 0x0100, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0003 },
+	},
+	{
+		/* PLL 0 M0: USB, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_USB_G1,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0011, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0000, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: USB, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_USB,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x8600, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0041, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: USB, PLL 0 M1: Unused, PLL 1: DP */
+		.std0 = STD0_USB,	.std1 = STD1_DP,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_DP },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x8600, 0x0400, REG_COMPUTED },
+		.xcvr_diag_plldrc_ctrl = { 0x0041, 0x0019 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0001 },
+		.xcvr_diag_hsclk_div = { 0x0001, REG_COMPUTED },
+	},
+	{
+		/* PLL 0 M0: USB, PLL 0 M1: Unused, PLL 1: XAUI */
+		.std0 = STD0_USB,	.std1 = STD1_XAUI,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_6_25_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x8600, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0041, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: USB, PLL 0 M1: Unused, PLL 1: SATA */
+		.std0 = STD0_USB,	.std1 = STD1_SATA,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_6_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x8600, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0041, 0x089A },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0111 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0013 },
+	},
+	{
+		/* PLL 0 M0: USB, PLL 0 M1: Unused, PLL 1: USXGMII */
+		.std0 = STD0_USB,	.std1 = STD1_USXGMII,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_10_31_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x8600, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0041, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: DP, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_DP,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_DP, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { REG_COMPUTED, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0011, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { REG_COMPUTED, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: DP, PLL 0 M1: Unused, PLL 1: DP */
+		.std0 = STD0_DP,	.std1 = STD1_DP,
+		.pll_freq = { PLL_DP, PLL_UNUSED, PLL_DP },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { REG_COMPUTED, 0x0400, REG_COMPUTED },
+		.xcvr_diag_plldrc_ctrl = { 0x0011, 0x0019 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0001 },
+		.xcvr_diag_hsclk_div = { REG_COMPUTED, REG_COMPUTED },
+	},
+	{
+		/* PLL 0 M0: DP, PLL 0 M1: Unused, PLL 1: XAUI */
+		.std0 = STD0_DP,	.std1 = STD1_XAUI,
+		.pll_freq = { PLL_DP, PLL_UNUSED, PLL_6_25_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { REG_COMPUTED, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0011, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { REG_COMPUTED, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: DP, PLL 0 M1: Unused, PLL 1: USXGMII */
+		.std0 = STD0_DP,	.std1 = STD1_USXGMII,
+		.pll_freq = { PLL_DP, PLL_UNUSED, PLL_10_31_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { REG_COMPUTED, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0011, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { REG_COMPUTED, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: XAUI, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_XAUI_LP,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0001, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0000, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: XAUI, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_XAUI,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0600, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0001, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: XAUI / XAUI, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_XAUI,	.std1 = STD1_XAUI_SS,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0600, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0001, 0x0001 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII, PLL 0 M1: Unused, PLL 1: SGMII 2.5 */
+		.std0 = STD0_SGMII_1G_5G,	.std1 = STD1_SGMII_2P5G,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_6_25_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0601 },
+		.xcvr_diag_plldrc_ctrl = { 0x0113, 0x0092 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0010 },
+		.xcvr_diag_hsclk_div = { 0x0003, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_SGMII_1G_5G,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0113, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0003, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII 2.5, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_SGMII_2P5G,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII, PLL 0 M1: Unused, PLL 1: DP */
+		.std0 = STD0_SGMII_1G_5G,	.std1 = STD1_DP,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_DP },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, REG_COMPUTED },
+		.xcvr_diag_plldrc_ctrl = { 0x0113, 0x0019 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0001 },
+		.xcvr_diag_hsclk_div = { 0x0003, REG_COMPUTED },
+	},
+	{
+		/* PLL 0 M0: SGMII 2.5, PLL 0 M1: Unused, PLL 1: DP */
+		.std0 = STD0_SGMII_2P5G,	.std1 = STD1_DP,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_DP },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, REG_COMPUTED },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0019 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0001 },
+		.xcvr_diag_hsclk_div = { 0x0001, REG_COMPUTED },
+	},
+	{
+		/* PLL 0 M0: SGMII, PLL 0 M1: Unused, PLL 1: XAUI */
+		.std0 = STD0_SGMII_1G_5G,	.std1 = STD1_XAUI,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_6_25_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0113, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0003, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII 2.5, PLL 0 M1: Unused, PLL 1: XAUI */
+		.std0 = STD0_SGMII_2P5G,	.std1 = STD1_XAUI,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0001 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII, PLL 0 M1: Unused, PLL 1: USB */
+		.std0 = STD0_SGMII_1G_5G,	.std1 = STD1_USB,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_10_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x8600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0113, 0x00C9 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0003, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII 2.5, PLL 0 M1: Unused, PLL 1: USB */
+		.std0 = STD0_SGMII_2P5G,	.std1 = STD1_USB,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_10_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x8600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x00C9 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII, PLL 0 M1: Unused, PLL 1: SATA */
+		.std0 = STD0_SGMII_1G_5G,	.std1 = STD1_SATA,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_6_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0113, 0x089A },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0111 },
+		.xcvr_diag_hsclk_div = { 0x0003, 0x0013 },
+	},
+	{
+		/* PLL 0 M0: SGMII 2.5, PLL 0 M1: Unused, PLL 1: SATA */
+		.std0 = STD0_SGMII_2P5G,	.std1 = STD1_SATA,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_6_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x089A },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0111 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0013 },
+	},
+	{
+		/* PLL 0 M0: SGMII, PLL 0 M1: Unused, PLL 1: USXGMII */
+		.std0 = STD0_SGMII_1G_5G,	.std1 = STD1_USXGMII,
+		.pll_freq = { PLL_10_00_GHZ, PLL_UNUSED, PLL_10_31_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0113, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0003, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SGMII 2.5, PLL 0 M1: Unused, PLL 1: USXGMII */
+		.std0 = STD0_SGMII_2P5G,	.std1 = STD1_USXGMII,
+		.pll_freq = { PLL_6_25_GHZ, PLL_UNUSED, PLL_10_31_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SATA, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_SATA_LP,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_6_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0601, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SATA, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_SATA,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_6_00_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0600, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0013, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SATA, PLL 0 M1: Unused, PLL 1: DP */
+		.std0 = STD0_SATA,	.std1 = STD1_DP,
+		.pll_freq = { PLL_6_00_GHZ, PLL_UNUSED, PLL_DP },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0600, 0x0400, REG_COMPUTED },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0019 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0001 },
+		.xcvr_diag_hsclk_div = { 0x0013, REG_COMPUTED },
+	},
+	{
+		/* PLL 0 M0: SATA, PLL 0 M1: Unused, PLL 1: XAUI */
+		.std0 = STD0_SATA,	.std1 = STD1_XAUI,
+		.pll_freq = { PLL_6_00_GHZ, PLL_UNUSED, PLL_6_25_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0600, 0x0400, 0x0600 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0013, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: SATA, PLL 0 M1: Unused, PLL 1: USXGMII */
+		.std0 = STD0_SATA,	.std1 = STD1_USXGMII,
+		.pll_freq = { PLL_6_00_GHZ, PLL_UNUSED, PLL_10_31_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0600, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0012, 0x0089 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0011 },
+		.xcvr_diag_hsclk_div = { 0x0013, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: USXGMII, PLL 0 M1: Unused, PLL 1: Unused */
+		.std0 = STD0_USXGMII,	.std1 = STD1_NONE,
+		.pll_freq = { PLL_10_31_GHZ, PLL_UNUSED, PLL_8_00_GHZ },
+		.phy_pll_cfg = 0x0000,
+		.pll_clk_sel = { 0x0400, 0x0400, 0x0400 },
+		.xcvr_diag_plldrc_ctrl = { 0x0001, 0x0012 },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0000 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0001 },
+	},
+	{
+		/* PLL 0 M0: USXGMII, PLL 0 M1: Unused, PLL 1: SGMII */
+		.std0 = STD0_USXGMII,	.std1 = STD1_SGMII_1G_5G,
+		.pll_freq = { PLL_10_31_GHZ, PLL_UNUSED, PLL_10_00_GHZ },
+		.phy_pll_cfg = 0x0002,
+		.pll_clk_sel = { 0x0400, 0x0400, 0x0601 },
+		.xcvr_diag_plldrc_ctrl = { 0x0001, 0x0A9B },
+		.xcvr_diag_hsclk_sel = { 0x0000, 0x0111 },
+		.xcvr_diag_hsclk_div = { 0x0001, 0x0103 },
+	},
 };
 
-static const struct cdns_torrent_vals *cdns_torrent_get_tbl_vals(const struct cdns_torrent_vals_table *tbl,
-								 enum cdns_torrent_ref_clk refclk0,
-								 enum cdns_torrent_ref_clk refclk1,
-								 enum cdns_torrent_phy_type link0,
-								 enum cdns_torrent_phy_type link1,
-								 enum cdns_torrent_ssc_mode ssc)
-{
-	int i;
-	u32 key = CDNS_TORRENT_KEY(refclk0, refclk1, link0, link1, ssc);
-
-	for (i = 0; i < tbl->num_entries; i++) {
-		if (tbl->entries[i].key == key)
-			return tbl->entries[i].vals;
-	}
-
-	return NULL;
-}
-
 /*
  * Structure used to store values of PHY registers for voltage-related
  * coefficients, for particular voltage swing and pre-emphasis level. Values
@@ -606,421 +1129,2402 @@ static void tp_dptx_deassert_phy_reset(const struct tp_data *tp_data)
 		tp_reg_dptx_write(tp_data, PHY_RESET, val | 0x0100);
 }
 
-static const char *cdns_torrent_get_phy_type(enum cdns_torrent_phy_type phy_type)
+static const char *tp_get_std_name(enum tp_std_type std_type, u32 std_flags)
 {
-	switch (phy_type) {
-	case TYPE_DP:
-		return "DisplayPort";
-	case TYPE_PCIE:
-	case TYPE_PCIE_ML:
+	switch (std_type) {
+	case STD_TYPE_PCIE:
 		return "PCIe";
-	case TYPE_SGMII:
-		return "SGMII";
-	case TYPE_QSGMII:
-		return "QSGMII";
-	case TYPE_USB:
+	case STD_TYPE_USB_TXRX:
 		return "USB";
-	case TYPE_USXGMII:
-		return "USXGMII";
-	case TYPE_XAUI:
+	case STD_TYPE_DP:
+		return "DisplayPort";
+	case STD_TYPE_XAUI:
 		return "XAUI";
+	case STD_TYPE_SGMII:
+		if (std_flags & STD_FLAG_QSGMII)
+			return "QSGMII";
+		if (std_flags & STD_FLAG_SGMIIP)
+			return "SGMII-2.5";
+		return "SGMII";
+	case STD_TYPE_SATA:
+		return "SATA";
+	case STD_TYPE_USXGMII:
+		return "USXGMII";
 	default:
 		return "None";
 	}
 }
 
+static const char *tp_get_revision_desc(enum tp_revision rev)
+{
+	switch (rev) {
+	case REV_R100: return "100";
+	case REV_R110: return "110";
+	case REV_R120: return "120";
+	case REV_R130: return "130";
+	case REV_R140: return "140";
+	case REV_R150: return "150";
+	case REV_R200: return "200";
+	case REV_R210: return "210";
+	case REV_R220: return "220";
+	default:
+		break;
+	}
+	return "?";
+}
+
+static const char *tp_get_tech_desc(u32 tech_tag)
+{
+	switch (tech_tag) {
+	case TECH_TSMC_16: return "TSMC-16";
+	case TECH_TSMC_16_0805: return "TSMC-16-0805";
+	case TECH_TSMC_12: return "TSMC-12";
+	case TECH_TSMC_7: return "TSMC-7";
+	case TECH_TSMC_5: return "TSMC-5";
+	case TECH_SS_7: return "SS-7";
+	case TECH_SS_5: return "SS-5";
+	default:
+		break;
+	}
+	return "?";
+}
+
+/* ***************************************************************************
+ * Compute and program the PLL, the reference clock and the TX/RX
+ * lane registers (values, calibration and tuning).
+ * ***************************************************************************
+ */
+
+static enum tp_pll_fb_div_mode tp_calc_pcie_pll_fb_div_mode(const struct tp_data *tp_data)
+{
+	u32 tech_tag = tp_data->tech_tag;
+	enum tp_revision rev = tp_data->rev;
+	enum tp_pll_fb_div_mode div_mode;
+
+	if ((tech_tag & (TECH_TSMC_12 | TECH_TSMC_16)) && rev == REV_R100) {
+		if (tp_data->standards[1].type == STD_TYPE_NONE)
+			div_mode = PLL_FB_DIV_MODE_FBR;
+		else
+			div_mode = PLL_FB_DIV_MODE_D32;
+	} else if (tech_tag & (TECH_TSMC_12 | TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_UMC_14)) {
+		if (tp_data->plls[PLL0_MODE0].ref_clk_khz == 100000U)
+			div_mode = PLL_FB_DIV_MODE_FBR;
+		else
+			div_mode = PLL_FB_DIV_MODE_DR;
+	} else {
+		div_mode = PLL_FB_DIV_MODE_DR;
+	}
+
+	return div_mode;
+}
+
+static void tp_calc_pll_fb_div_modes(struct tp_data *tp_data)
+{
+	enum tp_pll_fb_div_mode div_mode;
+	const struct tp_standard *std0 = &tp_data->standards[0];
+	const struct tp_standard *std1 = &tp_data->standards[1];
+
+	if (std0->type == STD_TYPE_PCIE) {
+		div_mode = tp_calc_pcie_pll_fb_div_mode(tp_data);
+
+		tp_data->plls[PLL0_MODE0].fb_div_mode = div_mode;
+		tp_data->plls[PLL0_MODE1].fb_div_mode = div_mode;
+
+		if ((std0->flags & STD_FLAG_PCIE_ML) || std1->type == STD_TYPE_NONE)
+			tp_data->plls[PLL1_MODE0].fb_div_mode = div_mode;
+		else
+			tp_data->plls[PLL1_MODE0].fb_div_mode = PLL_FB_DIV_MODE_FBR;
+	} else {
+		tp_data->plls[PLL0_MODE0].fb_div_mode = PLL_FB_DIV_MODE_FBR;
+		tp_data->plls[PLL0_MODE1].fb_div_mode = PLL_FB_DIV_MODE_FBR;
+		tp_data->plls[PLL1_MODE0].fb_div_mode = PLL_FB_DIV_MODE_FBR;
+	}
+}
+
+static u16 tp_get_pll_lock_cnt_subtract(const struct tp_data *tp_data,
+					const struct tp_pll_data *pll)
+{
+	bool t = (tp_data->tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12)) ||
+		 ((tp_data->tech_tag & TECH_TSMC_7) && (tp_data->rev <= REV_R110));
+
+	return (pll->ref_clk_khz != 100000U || pll->ssc || !t) ? 1 : 0;
+}
+
+static bool tp_is_pll_fractional_mode_required(const struct tp_pll_data *pll)
+{
+	if (!pll->freq_khz)
+		return false;
+
+	if (pll->ssc)
+		return true;
+
+	return (pll->freq_khz % (pll->ref_clk_khz * 2U)) != 0;
+}
+
+static u32 tp_dp_pll_freq_from_bit_rate(u32 bit_rate)
+{
+	/* provide the PLL frequency in kHz */
+	switch (bit_rate) {
+	case 1620:
+	case 2430:
+	case 3240:
+		return 9720000;
+	case 2160:
+	case 4320:
+		return 8640000;
+	case 2700:
+	case 5400:
+		return 10800000;
+	case 8100:
+		return 8100000;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
+static u16 tp_dp_pll_clk_sel_from_bit_rate(u32 bit_rate)
+{
+	/* calculates the CMN_PDIAG_PLL{0,1}_CLK_SEL_M{0,1} register value */
+	switch (bit_rate) {
+	case 1620:
+		return 0x0F01;
+	case 3240:
+		return 0x0B00;
+	case 2160:
+	case 2430:
+	case 2700:
+		return 0x0701;
+	case 4320:
+	case 5400:
+		return 0x0301;
+	case 8100:
+		return 0x0200;
+	default:
+		__WARN();
+		break;
+	}
+
+	return 0;
+}
+
+static u16 tp_dp_xcvr_diag_hsclk_div_from_bit_rate(u32 bit_rate)
+{
+	/* calculates the XCVR_DIAG_HSCLK_DIV register value */
+	switch (bit_rate) {
+	case 1620:
+	case 3240:
+		return 0x0002;
+	case 2160:
+	case 2430:
+	case 2700:
+		return 0x0001;
+	case 4320:
+	case 5400:
+	case 8100:
+		return 0x0000;
+	default:
+		__WARN();
+		break;
+	}
+
+	return 0;
+}
+
+static const struct tp_link *tp_dp_link_from_pll_id(const struct tp_data *tp_data,
+						    enum tp_pll_id pll_id)
+{
+	u8 std_idx;
+
+	if (pll_id == PLL0_MODE0)
+		std_idx = 0;
+	else if (pll_id == PLL1_MODE0)
+		std_idx = 1;
+	else
+		return NULL;
+
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+
+		if (link->type == STD_TYPE_DP && link->std_idx == std_idx)
+			return link;
+	}
+
+	return NULL;
+}
+
+static u32 tp_dp_get_default_pll_freq(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	const struct tp_link *link;
+	u32 freq_khz = 0;
+
+	link = tp_dp_link_from_pll_id(tp_data, pll_id);
+	if (link)
+		freq_khz = tp_dp_pll_freq_from_bit_rate(link->bit_rate);
+
+	WARN(freq_khz == 0, "failed to get DP PLL frequency");
+	return freq_khz;
+}
+
+static int tp_init_plls_data(struct tp_data *tp_data)
+{
+	const struct tp_link_cfg *link_cfg = tp_data->link_cfg;
+	const struct tp_standard *std0 = &tp_data->standards[0];
+	const struct tp_standard *std1 = &tp_data->standards[1];
+	bool has_std1 = std1->type != STD_TYPE_NONE;
+	struct device *dev = tp_data->dev;
+	bool std0_ssc;
+	bool std1_ssc;
+
+	tp_data->plls[PLL0_MODE0].ref_clk_khz = tp_data->ref_clk_khz;
+	tp_data->plls[PLL0_MODE1].ref_clk_khz = tp_data->ref_clk_khz;
+	tp_data->plls[PLL1_MODE0].ref_clk_khz = tp_data->ref_clk1_khz;
+
+	for (u32 i = 0; i < TP_NB_PLLS; ++i) {
+		u32 pll_freq_khz = 0;
+
+		switch (link_cfg->pll_freq[i]) {
+		case PLL_DP:
+			pll_freq_khz = tp_dp_get_default_pll_freq(tp_data, i);
+			break;
+		case PLL_6_00_GHZ:
+			pll_freq_khz = 6000000;
+			break;
+		case PLL_6_25_GHZ:
+			pll_freq_khz = 6250000;
+			break;
+		case PLL_8_00_GHZ:
+			pll_freq_khz = 8000000;
+			break;
+		case PLL_10_00_GHZ:
+			pll_freq_khz = 10000000;
+			break;
+		case PLL_10_31_GHZ:
+			pll_freq_khz = 10312500;
+			break;
+		default:
+			break;
+		}
+
+		tp_data->plls[i].freq_khz = pll_freq_khz;
+	}
+
+	/* Check if both standards should share the same SSC since sharing PLL0 */
+	if (has_std1 && (std1->flags & STD_FLAG_S_SSC) && std0->ssc_mode != std1->ssc_mode) {
+		dev_err(dev, "Both standards must share the same SSC");
+		return -EINVAL;
+	}
+
+	/* Configure SSC for PLLs */
+	std0_ssc = (std0->ssc_mode == CDNS_SERDES_INTERNAL_SSC);
+	std1_ssc = (std1->ssc_mode == CDNS_SERDES_INTERNAL_SSC);
+	tp_data->plls[PLL0_MODE0].ssc = std0_ssc;
+	tp_data->plls[PLL0_MODE1].ssc = std0_ssc;
+	tp_data->plls[PLL1_MODE0].ssc = has_std1 ? std1_ssc : std0_ssc;
+
+	tp_calc_pll_fb_div_modes(tp_data);
+
+	for (u32 i = 0; i < TP_NB_PLLS; ++i) {
+		struct tp_pll_data *pll = &tp_data->plls[i];
+
+		pll->fractional_mode = tp_is_pll_fractional_mode_required(pll);
+	}
+
+	return 0;
+}
+
+static void tp_write_lanes_reg(const struct tp_reg_base reg_base[MAX_NUM_LANES],
+			       u32 mlane, u32 num_lanes, u16 reg, u16 val)
+{
+	for (u32 i = 0; i < num_lanes; ++i)
+		tp_reg_write(&reg_base[mlane + i], reg, val);
+}
+
+static void tp_write_links_lanes_reg(const struct tp_data *tp_data,
+				     const struct tp_reg_base reg_base[MAX_NUM_LANES],
+				     u16 reg, u16 val)
+{
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+
+		tp_write_lanes_reg(reg_base, link->mlane, link->max_lanes, reg, val);
+	}
+}
+
+static void tp_find_cfg_write_lanes_reg(const struct tp_data *tp_data, const struct tp_link *link,
+					const struct tp_reg_base reg_base[MAX_NUM_LANES],
+					u16 reg, const struct tp_reg_cfg cfg[], u32 nb_cfg)
+{
+	union tp_reg_cfg_key key = {
+		.std = BIT(link->type),
+		.tech = tp_data->tech_tag,
+		.rev = BIT(tp_data->rev),
+	};
+	u32 std_flags = link->flags;
+	bool found = false;
+	u16 val = 0;
+
+	for (u32 i = 0U; i < nb_cfg; ++i) {
+		const struct tp_reg_cfg *p_cfg = &cfg[i];
+
+		if (((p_cfg->cfg.key & key.key) == key.key) &&
+		    ((p_cfg->std_flags & std_flags) == p_cfg->std_flags)) {
+			val = p_cfg->val;
+			found = true;
+			break;
+		}
+	}
+
+	if (found)
+		tp_write_lanes_reg(reg_base, link->mlane, link->max_lanes, reg, val);
+}
+
+static void tp_write_tx_lane_reg(const struct tp_data *tp_data, const struct tp_link *link,
+				 u16 reg, const struct tp_reg_cfg cfg[], u32 nb_cfg)
+{
+	tp_find_cfg_write_lanes_reg(tp_data, link, tp_data->reg_tx_lane_cdb, reg, cfg, nb_cfg);
+}
+
+static void tp_write_rx_lane_reg(const struct tp_data *tp_data, const struct tp_link *link,
+				 u16 reg, const struct tp_reg_cfg cfg[], u32 nb_cfg)
+{
+	tp_find_cfg_write_lanes_reg(tp_data, link, tp_data->reg_rx_lane_cdb, reg, cfg, nb_cfg);
+}
+
+static void tp_write_tx_txcc_ctrl(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	/* For DP, this is also handled by tp_dp_set_voltages() */
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x2A84,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x2A82,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x2AA0,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x08A4,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_TXCC_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_tx_txcc_cpost_mult_00(const struct tp_data *tp_data,
+					   const struct tp_link *link)
+{
+	/* For DP, this is also handled by tp_dp_set_voltages() */
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_12,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x001C,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII) | BIT(STD_TYPE_SATA) | BIT(STD_TYPE_DP) |
+				   BIT(STD_TYPE_USXGMII) | BIT(STD_TYPE_XAUI),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_TXCC_CPOST_MULT_00, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_tx_txcc_cpost_mult_01(const struct tp_data *tp_data,
+					   const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0014,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_TXCC_CPOST_MULT_01, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_tx_txcc_mgnfs_mult_000(const struct tp_data *tp_data,
+					    const struct tp_link *link)
+{
+	/* For DP, this is also handled by tp_dp_set_voltages() */
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_7,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0007,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_7 | TECH_TSMC_5 | TECH_SS_7 | TECH_SS_5,
+			.cfg.rev = REV_MSK_R100P,
+			.std_flags = STD_FLAG_USB_IO_11V,
+			.val = 0x0002,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_7 | TECH_TSMC_5 | TECH_SS_7 | TECH_SS_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0007,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0011,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x002A,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_TXCC_MGNFS_MULT_000, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_tx_txcc_mgnfs_mult_100(const struct tp_data *tp_data,
+					    const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_7 | TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0019,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12,
+			.cfg.rev = REV_MSK_R100P,
+			.std_flags = STD_FLAG_QSGMII,
+			.val = 0x0011,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_TXCC_MGNFS_MULT_100, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_drv_diag_tx_drv(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	/* For DP, this is also handled by tp_dp_set_voltages() */
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_12,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x00A3,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.std_flags = STD_FLAG_QSGMII,
+			.val = 0x0003,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x00B3,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0003,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, DRV_DIAG_TX_DRV, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_xcvr_diag_rxclk_ctrl(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII) | BIT(STD_TYPE_XAUI),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x4000,
+		},
+	};
+
+	if (!tp_data->init_data->rxda_des_clk_2x_en)
+		return;
+
+	tp_write_tx_lane_reg(tp_data, link, XCVR_DIAG_RXCLK_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_xcvr_diag_bidi_ctrl(const struct tp_data *tp_data,
+					 const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x000F,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, XCVR_DIAG_BIDI_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_xcvr_diag_psc_ovrd(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0003,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0002,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0004,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, XCVR_DIAG_PSC_OVRD, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_tx_psc_a0(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.std_flags = STD_FLAG_USB_G1,
+			.val = 0x02FB,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x02FF,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP) | BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x00FB,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x00F3,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_PSC_A0, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_tx_psc_a1(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.std_flags = STD_FLAG_USB_G1,
+			.val = 0x06AB,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x06AF,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x04BB,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_PSC_A1, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_tx_psc_a2_a3(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.std_flags = STD_FLAG_USB_G1,
+			.val = 0x06AA,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x06AE,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP) | BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x04AA,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x04A2,
+		},
+	};
+
+	tp_write_tx_lane_reg(tp_data, link, TX_PSC_A2, cfg, ARRAY_SIZE(cfg));
+	tp_write_tx_lane_reg(tp_data, link, TX_PSC_A3, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_psc_a0(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0D1D,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII) | BIT(STD_TYPE_SATA) |
+				   BIT(STD_TYPE_USXGMII) | BIT(STD_TYPE_XAUI),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x091D,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_PSC_A0, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_psc_a1(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0D1D,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x091D,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_PSC_A1, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_psc_a2(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0D00,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA) | BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0900,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_PSC_A2, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_psc_a3(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0500,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA) | BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0100,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_PSC_A3, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_psc_cal(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_PSC_CAL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_cdrlf_cnfg(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x018E,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_12 | TECH_TSMC_7 | TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x010A,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX) | BIT(STD_TYPE_XAUI) |
+				   BIT(STD_TYPE_SGMII) | BIT(STD_TYPE_SATA) |
+				   BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x018C,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_CDRLF_CNFG, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_cdrlf_cnfg2(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_SS_7 | TECH_SS_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0E39,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x2E33,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_CDRLF_CNFG2, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_cdrlf_cnfg3(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0003,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0007,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_CDRLF_CNFG3, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_sigdet_hl_filt_tmr(const struct tp_data *tp_data,
+					   const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0013,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0005,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_SIGDET_HL_FILT_TMR, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_gcsm1_ctrl(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_GCSM1_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_gcsm1_eqenm_ph1(const struct tp_data *tp_data,
+					    const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x03E7,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA) | BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x03C7,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_GCSM1_EQENM_PH1, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_gcsm1_eqenm_ph2(const struct tp_data *tp_data,
+					    const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x01E7,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA) | BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x01C7,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_GCSM1_EQENM_PH2, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_gcsm2_ctrl(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_GCSM2_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_pergcsm_ctrl(const struct tp_data *tp_data,
+					 const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_DP),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_PERGCSM_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_peak_uthr(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x0008,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x0000,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_16_0805,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_PEAK_UTHR, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_peak_lthr(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x01F5,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_16_0805,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x01F5,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x01F2,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_PEAK_LTHR, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_atten_thr(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0C02,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_ATTEN_THR, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_tap_clip(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE) | BIT(STD_TYPE_USB_TXRX) |
+				   BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 |
+				    TECH_TSMC_7,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0019,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0019,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_TAP1_CLIP, cfg, ARRAY_SIZE(cfg));
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_TAP2TON_CLIP, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_smgm_ctrl1(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0330,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0474,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0030,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_SMGM_CTRL1, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_ree_smgm_ctrl2(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0300,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_REE_SMGM_CTRL2, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_dfe_ctrl(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R100,
+			.val = 0x0004,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_12,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE) | BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_7,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0006,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA) | BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_DFE_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_dfe_amp_tune_2(const struct tp_data *tp_data,
+					    const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x0C21,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_SS_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0CA1,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX) | BIT(STD_TYPE_XAUI) |
+				   BIT(STD_TYPE_SGMII) | BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0C01,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 | TECH_TSMC_7,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0C21,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R200P,
+			.val = 0x0C01,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_DFE_AMP_TUNE_2, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_dfe_amp_tune_3(const struct tp_data *tp_data,
+					    const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x0002,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100,
+			.val = 0x4005,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 |
+				    TECH_TSMC_7 | TECH_SS_7 | TECH_SS_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0002,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x3113,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 | TECH_TSMC_7,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0002,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0022,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_DFE_AMP_TUNE_3, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_ree_dac_ctrl(const struct tp_data *tp_data,
+					  const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16,
+			.cfg.rev = REV_MSK_R130P,
+			.val = 0x0005,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_REE_DAC_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_nqst_ctrl(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x00F9,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0098,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0988,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x00B9,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_NQST_CTRL, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_sigdet_tune(const struct tp_data *tp_data,
+					 const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_12 | TECH_TSMC_7,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x1002,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 |
+				    TECH_TSMC_7 | TECH_SS_7 | TECH_SS_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x1004,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX),
+			.cfg.tech = TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x1003,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_SIGDET_TUNE, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_pi_rate(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE),
+			.cfg.tech = TECH_TSMC_5,
+			.cfg.rev = REV_MSK_R100,
+			.val = 0x0310,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX) | BIT(STD_TYPE_XAUI),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0031,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0010,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0310,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0033,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_PI_RATE, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_pi_cap(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_USB_TXRX) | BIT(STD_TYPE_XAUI) |
+				   BIT(STD_TYPE_SGMII) | BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0000,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_PI_CAP, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_rx_diag_acya(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	static const struct tp_reg_cfg cfg[] = {
+		{
+			.cfg.std = BIT(STD_TYPE_PCIE) | BIT(STD_TYPE_USB_TXRX) |
+				   BIT(STD_TYPE_XAUI) | BIT(STD_TYPE_SGMII) |
+				   BIT(STD_TYPE_SATA),
+			.cfg.tech = TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 |
+				    TECH_TSMC_7,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0001,
+		},
+		{
+			.cfg.std = BIT(STD_TYPE_USXGMII),
+			.cfg.tech = TECH_ALL,
+			.cfg.rev = REV_MSK_R100P,
+			.val = 0x0001,
+		},
+	};
+
+	tp_write_rx_lane_reg(tp_data, link, RX_DIAG_ACYA, cfg, ARRAY_SIZE(cfg));
+}
+
+static void tp_write_phy_pipe_usb3_gen2_cfg(const struct tp_data *tp_data,
+					    const struct tp_link *link)
+{
+	const struct tp_reg_base *reg_base = &tp_data->reg_phy_pcs_common_cdb;
+
+	if (link->type != STD_TYPE_USB_TXRX)
+		return;
+
+	tp_reg_write(reg_base, PHY_PIPE_USB3_GEN2_PRE_CFG0, 0x0A0A);
+	tp_reg_write(reg_base, PHY_PIPE_USB3_GEN2_POST_CFG0, 0x1000);
+	tp_reg_write(reg_base, PHY_PIPE_USB3_GEN2_POST_CFG1, 0x0010);
+}
+
+static void tp_write_cmn_cdiag_pwri_ovrd(const struct tp_data *tp_data,
+					 const struct tp_link *link)
+{
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
+
+	if (link->type != STD_TYPE_USB_TXRX)
+		return;
+
+	tp_reg_write(reg_base, CMN_CDIAG_CDB_PWRI_OVRD, 0x8200);
+	tp_reg_write(reg_base, CMN_CDIAG_XCVRC_PWRI_OVRD, 0x8200);
+}
+
+static void tp_write_refclk_rcv_out_en(const struct tp_data *tp_data)
+{
+	bool has_usxgmii = false;
+
+	if (!tp_data->init_data->usxgmii_refclk_rcv_out_en)
+		return;
+
+	/* USXGMII configuration: Enable cmn_refclk_rcv_out_en */
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+
+		if (link->type == STD_TYPE_USXGMII) {
+			has_usxgmii = true;
+			break;
+		}
+	}
+
+	if (has_usxgmii)
+		tp_reg_write(&tp_data->reg_phy_pma_common_cdb, PHY_PMA_CMN_CTRL1, 0x0040);
+}
+
+static void tp_write_ana_cfg(const struct tp_data *tp_data)
+{
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
+	const struct tp_standard *std0 = &tp_data->standards[0];
+	const struct tp_standard *std1 = &tp_data->standards[1];
+
+	/* TX pull-down and pull-up resistors calibration tune register */
+	if (std1->type != STD_TYPE_NONE && std0->type != std1->type) {
+		tp_reg_write(reg_base, CMN_TXPDCAL_TUNE, 0x007F);
+		tp_reg_write(reg_base, CMN_TXPUCAL_TUNE, 0x007F);
+	}
+
+	/* Bias override register */
+	if (tp_data->tech_tag & TECH_TSMC_7)
+		tp_reg_write(reg_base, CMN_DIAG_BIAS_OVRD1, 0x7400);
+	else if (tp_data->tech_tag & TECH_TSMC_5)
+		tp_reg_write(reg_base, CMN_DIAG_BIAS_OVRD1, 0x5400);
+}
+
+static __always_inline u16 tp_calc_refclk_reg(u32 ref_clk_hz, u32 clk_div_shift, u32 val_ns)
+{
+	/* Compute ceiling of: refclk(Hz) * val(seconds) / clk_div */
+	u32 den = DIV_ROUND_UP(1000000000U, val_ns) << clk_div_shift;
+
+	return DIV_ROUND_UP(ref_clk_hz, den);
+}
+
+static u32 tp_calc_refclk_div_shift(u32 ref_clk_hz)
+{
+	if (ref_clk_hz <= 32000000U)
+		return 0;
+	if (ref_clk_hz <= 64000000U)
+		return 1;
+	if (ref_clk_hz <= 128000000U)
+		return 2;
+	return 3;
+}
+
+static u16 tp_calc_pll_lock_tmr(const struct tp_data *tp_data, u32 ref_clk_hz, u32 clk_div_shift,
+				enum tp_pll_id pll_id)
+{
+	u32 tech_tag = tp_data->tech_tag;
+	enum tp_pll_id pll_id_m1 = (pll_id == PLL0_MODE0) ? PLL0_MODE1 : PLL1_MODE0;
+
+	if (tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12)) {
+		/* PLL lock delay timer (normal exit time) */
+		return tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 8360);
+	}
+
+	if (tp_data->plls[pll_id].fractional_mode || tp_data->plls[pll_id_m1].fractional_mode) {
+		/* PLL lock delay timer (Special case: 7nm fractional mode only) */
+		return tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 10000);
+	}
+
+	/* PLL lock delay timer (reduced exit time) */
+	return tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 1500);
+}
+
+static void tp_write_pll_lock_tmr(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	u32 ref_clk_hz = tp_data->ref_clk_khz * 1000U;
+	u32 clk_div_shift = tp_calc_refclk_div_shift(ref_clk_hz);
+	u16 val = tp_calc_pll_lock_tmr(tp_data, ref_clk_hz, clk_div_shift, pll_id);
+
+	tp_reg_write(&tp_data->reg_common_cdb, (pll_id == PLL0_MODE0) ?
+			CMN_PLLSM0_PLLLOCK_TMR : CMN_PLLSM1_PLLLOCK_TMR, val);
+}
+
+static void tp_write_refclk_regs(const struct tp_data *tp_data)
+{
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
+	u32 tech_tag = tp_data->tech_tag;
+	u32 clk_div_shift;
+	u32 ref_clk_hz;
+	u32 tmp;
+	u16 val;
+
+	ref_clk_hz = tp_data->ref_clk_khz * 1000U;
+
+	/* Get the digital reference clock divider value */
+	clk_div_shift = tp_calc_refclk_div_shift(ref_clk_hz);
+
+	/* Bias timer value */
+	tp_reg_write(reg_base, CMN_SSM_BIAS_TMR,
+		     tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 1000));
+
+	/* PLL control state machine register: */
+	/* PLL pre timer */
+	if ((tech_tag & (TECH_TSMC_7 | TECH_TSMC_5 | TECH_SS_7 | TECH_SS_5)) &&
+	    ref_clk_hz == 100000000U) {
+		/* PLL pre timer (reduced exit time) */
+		val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 800);
+	} else {
+		/* PLL pre timer (normal exit time) */
+		val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 2000);
+	}
+	tp_reg_write(reg_base, CMN_PLLSM0_PLLPRE_TMR, val);
+	tp_reg_write(reg_base, CMN_PLLSM1_PLLPRE_TMR, val);
+
+	/* PLL lock delay timer */
+	val = tp_calc_pll_lock_tmr(tp_data, ref_clk_hz, clk_div_shift, PLL0_MODE0);
+	tp_reg_write(reg_base, CMN_PLLSM0_PLLLOCK_TMR, val);
+
+	val = tp_calc_pll_lock_tmr(tp_data, ref_clk_hz, clk_div_shift, PLL1_MODE0);
+	tp_reg_write(reg_base, CMN_PLLSM1_PLLLOCK_TMR, val);
+
+	/* Bandgap calibration controller register: */
+	/* Initialization timer value and Iteration timer value */
+	val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 5000);
+	tp_reg_write(reg_base, CMN_BGCAL_INIT_TMR, val);
+	tp_reg_write(reg_base, CMN_BGCAL_ITER_TMR, val);
+
+	/* External bias current calibration register: */
+	/* Initialization timer value */
+	tp_reg_write(reg_base, CMN_IBCAL_INIT_TMR,
+		     tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 1000));
+
+	/* Resistor calibration register: */
+	/* TX initialization timer value */
+	val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 1200);
+	tp_reg_write(reg_base, CMN_TXPUCAL_INIT_TMR, val);
+	tp_reg_write(reg_base, CMN_TXPDCAL_INIT_TMR, val);
+
+	/* TX iteration timer value */
+	val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 240);
+	tp_reg_write(reg_base, CMN_TXPUCAL_ITER_TMR, val);
+	tp_reg_write(reg_base, CMN_TXPDCAL_ITER_TMR, val);
+
+	/* RX initialization timer value */
+	tp_reg_write(reg_base, CMN_RXCAL_INIT_TMR,
+		     tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 30000));
+
+	/* RX iteration timer value */
+	tp_reg_write(reg_base, CMN_RXCAL_ITER_TMR,
+		     tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 240));
+
+	/* Signal detect clock calibration register: */
+	/* Initialization timer value */
+	tp_reg_write(reg_base, CMN_SD_CAL_INIT_TMR,
+		     tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 80) + 4);
+
+	/* Iteration timer value */
+	tp_reg_write(reg_base, CMN_SD_CAL_ITER_TMR,
+		     tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 80));
+
+	/* Reference clock timer */
+	val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 600) - 1;
+	tp_reg_write(reg_base, CMN_SD_CAL_REFTIM_START, val);
+
+	/* PLL clock counter with computation of actual ref timer time based on rounding */
+	tmp = (val + 1U) * (500000000U >> 4);
+	tmp /= ref_clk_hz >> (4 + clk_div_shift);
+	tp_reg_write(reg_base, CMN_SD_CAL_PLLCNT_START, tmp - 1);
+
+	/* Receiver detect calibration register calculations */
+	/* Receiver detect time */
+	tp_write_links_lanes_reg(tp_data, tp_data->reg_tx_lane_cdb, TX_RCVDET_ST_TMR,
+				 tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 100000));
+
+	/* Signal detect calibration register calculations */
+	/* Initialization timer value */
+	val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 1000);
+	tp_write_links_lanes_reg(tp_data, tp_data->reg_rx_lane_cdb, RX_SDCAL0_INIT_TMR, val);
+	tp_write_links_lanes_reg(tp_data, tp_data->reg_rx_lane_cdb, RX_SDCAL1_INIT_TMR, val);
+
+	/* Iteration timer value */
+	val = tp_calc_refclk_reg(ref_clk_hz, clk_div_shift, 5000);
+	tp_write_links_lanes_reg(tp_data, tp_data->reg_rx_lane_cdb, RX_SDCAL0_ITER_TMR, val);
+	tp_write_links_lanes_reg(tp_data, tp_data->reg_rx_lane_cdb, RX_SDCAL1_ITER_TMR, val);
+}
+
+static __always_inline u16 tp_calc_pll_ref_clk_reg(u32 ref_clk_hz, u32 val_ns)
+{
+	/* Compute ceiling of: refclk(Hz) * val(seconds) */
+	u32 den = DIV_ROUND_UP(1000000000U, val_ns);
+
+	return DIV_ROUND_UP(ref_clk_hz, den);
+}
+
+static void tp_write_ssc_ctrl(const struct tp_data *tp_data, enum tp_pll_id pll_id,
+			      u32 fd_div_prescale)
+{
+	u32 tech_tag = tp_data->tech_tag;
+	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u32 ref_clk_khz = pll->ref_clk_khz;
+	u32 pll_freq_khz = pll->freq_khz;
+	u32 ref_clk_hz = ref_clk_khz * 1000U;
+
+	s32 min_delta_ppm = S32_MAX;
+	u16 ssc_num_steps = 0;
+	u16 ssc_amp_step = 0;
+	u16 ssc_step_time = 0;
+
+	/* Calculated spread spectrum values */
+	for (u32 steps = 127; steps >= 80; --steps) {
+		s32 delta_ppm;
+		u32 amp_step;
+		s32 ppm;
+		u64 num;
+
+		/* Compute step time: ref_clk / (steps * 31.5e3 * 2) */
+		u32 step_time = DIV_ROUND_CLOSEST(ref_clk_hz, steps * 63000U);
+
+		/* Compute SSC actual frequency */
+		u32 ssc_freq = ref_clk_hz / (steps * 2U * step_time);
+
+		/* Ignore this configuration if not between 30kHz and 33kHz */
+		if (ssc_freq < 30000U || ssc_freq > 33000)
+			continue;
+
+		/*
+		 * Compute Amp Step: round(-1 * ideal_ppm * 95% * 0.000001 *
+		 *  ((vco_freq / (vco_div / 2 * ref_clk) +2^-17)) * 2^16 / steps)
+		 * With ideal_ppm = -5000
+		 */
+		amp_step = div_u64(311296ULL * pll_freq_khz,
+				   (ref_clk_khz << fd_div_prescale) * steps);
+		amp_step = DIV_ROUND_CLOSEST(amp_step, 1000U);
+
+		/*
+		 * Compute Actual SSC PPM: (-1 * steps * amp_step / 2^16) /
+		 *  ((vco_freq / (vco_div / 2 * ref_clk)) + 2^-17) * 1000000
+		 * The resulting value is multiplied by -512 (for better precision)
+		 */
+		num = steps * amp_step * 15625U;
+		num *= ref_clk_khz << fd_div_prescale;
+		ppm = div_u64(num, pll_freq_khz * 2U);
+
+		/* Exit if the error is less than 0.5 PPM */
+		delta_ppm = abs(ppm - (4750 * 512));
+		if (delta_ppm <= 256) {
+			ssc_num_steps = steps;
+			ssc_amp_step = amp_step;
+			ssc_step_time = step_time;
+			break;
+		}
+
+		/* Otherwise look for the smallest error */
+		if (min_delta_ppm > delta_ppm) {
+			ssc_num_steps = steps;
+			ssc_amp_step = amp_step;
+			ssc_step_time = step_time;
+			min_delta_ppm = delta_ppm;
+		}
+	}
+
+	/* PLL spread spectrum control register 2 */
+	if ((tech_tag & (TECH_TSMC_12 | TECH_TSMC_16 | TECH_TSMC_16_0805)) &&
+	    pll->ref_clk_khz == 24000) {
+		if (pll_freq_khz == 10000000)
+			ssc_amp_step = 0x0416;
+		else if (pll_freq_khz == 10800000)
+			ssc_amp_step = 0x044F;
+		else if (pll_freq_khz == 9720000)
+			ssc_amp_step = 0x0401;
+		else if (pll_freq_khz == 8640000)
+			ssc_amp_step = 0x038F;
+		else if (pll_freq_khz == 8100000)
+			ssc_amp_step = 0x0342;
+	} else if ((tech_tag & TECH_TSMC_7) && pll->ref_clk_khz == 24000 &&
+		   pll_freq_khz == 8000000) {
+		ssc_amp_step = 0x03C7;
+	} else if ((tech_tag & TECH_TSMC_5) && pll->ref_clk_khz == 24000) {
+		if (pll_freq_khz == 8000000)
+			ssc_amp_step = 0x03C7;
+		else if (pll_freq_khz == 10800000)
+			ssc_amp_step = 0x03DF;
+		else if (pll_freq_khz == 8100000)
+			ssc_amp_step = 0x03CA;
+		else if (pll_freq_khz == 9720000)
+			ssc_amp_step = 0x03A2;
+	}
+
+	tp_reg_write(reg_base, CMN_PLLx_SS_CTRL2_Mx(pll_id), ssc_amp_step);
+
+	/* PLL spread spectrum control register 3 */
+	if ((tech_tag & (TECH_TSMC_12 | TECH_TSMC_16 | TECH_TSMC_16_0805)) &&
+	    pll->ref_clk_khz == 24000) {
+		if (pll_freq_khz == 9720000)
+			ssc_num_steps = 0x007B;
+		else if (pll_freq_khz == 8640000)
+			ssc_num_steps = 0x007B;
+	}
+
+	tp_reg_write(reg_base, CMN_PLLx_SS_CTRL3_Mx(pll_id), ssc_num_steps);
+
+	/* PLL spread spectrum control register 4 */
+	tp_reg_write(reg_base, CMN_PLLx_SS_CTRL4_Mx(pll_id), ssc_step_time);
+
+	/* PLL spread spectrum control register 1: Enable SSC */
+	tp_reg_write(reg_base, CMN_PLLx_SS_CTRL1_Mx(pll_id), 1U);
+}
+
+static void tp_write_pll_ctrl_reg(const struct tp_data *tp_data, enum tp_pll_id pll_id,
+				  u32 fd_div_prescale)
+{
+	u32 tech_tag = tp_data->tech_tag;
+	u32 rev_msk = BIT(tp_data->rev);
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u32 pll_freq_khz = pll->freq_khz;
+	u16 bits_12_15;
+	u16 bit_8;
+	u16 bit_5;
+	u16 bit_4;
+	u16 bits_1_0;
+	u16 val;
+
+	/* PLL control register */
+	/* Compute bits 15:12 */
+	if (tech_tag & (TECH_TSMC_5 | TECH_SS_7 | TECH_SS_5)) {
+		/* For these cases, the bits are spare, so leave unchanged */
+		bits_12_15 = 1;
+	} else if ((tech_tag & TECH_TSMC_7) && (rev_msk & REV_MSK_R200P)) {
+		/* For this case, the bits are spare, so leave unchanged */
+		bits_12_15 = 1;
+	} else if (pll->fb_div_mode == PLL_FB_DIV_MODE_D32) {
+		bits_12_15 = 0;
+	} else if (pll->fb_div_mode == PLL_FB_DIV_MODE_FBR) {
+		if ((tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805)) && (rev_msk & REV_MSK_R100)) {
+			if (!pll->fractional_mode || pll_freq_khz < 8000000)
+				bits_12_15 = 1;
+			else
+				bits_12_15 = 0;
+		} else {
+			if (!pll->fractional_mode)
+				bits_12_15 = 1;
+			else if (pll_freq_khz >= 8000000)
+				bits_12_15 = 0;
+			else if (pll_freq_khz >= 6000000)
+				bits_12_15 = 3;
+			else if (pll_freq_khz >= 5500000)
+				bits_12_15 = 2;
+			else if (pll_freq_khz >= 4750000)
+				bits_12_15 = 1;
+			else
+				bits_12_15 = 0;
+		}
+	} else {
+		/* PLL_FB_DIV_MODE_DR */
+		if (((tech_tag & TECH_TSMC_7) && (rev_msk & (REV_MSK_R100 | REV_MSK_R110))) ||
+		    pll->ref_clk_khz != 100000)
+			bits_12_15 = 0;
+		else
+			bits_12_15 = 1;
+	}
+
+	/* Compute bit 8: PLL VCO mode select: LC tank (0) / ring oscillator (1) */
+	bit_8 = (pll_freq_khz >= 8000000) ? 0 : 1;
+
+	/*
+	 * Compute bit 5: PLL feedback divider mode select: FBR (0) /
+	 * D32 (1) / DR (1)
+	 */
+	bit_5 = (pll->fb_div_mode == PLL_FB_DIV_MODE_FBR) ? 0 : 1;
+
+	/* Compute bit 4: PLL feedback divider prescale */
+	bit_4 = fd_div_prescale;
+
+	/* Compute bit 1:0 */
+	if (pll->fb_div_mode != PLL_FB_DIV_MODE_DR || pll->ref_clk_khz != 100000)
+		bits_1_0 = 2;
+	else if (tech_tag & (TECH_SS_5 | TECH_SS_7))
+		bits_1_0 = 1;
+	else
+		bits_1_0 = 0;
+
+	val = bits_1_0 | (bit_4 << 4) | (bit_5 << 5) | (bit_8 << 8) | (bits_12_15 << 12);
+
+	tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLLx_CTRL_Mx(pll_id), val);
+}
+
+static void tp_write_pll_cp_padj(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	u32 tech_tag = tp_data->tech_tag;
+	u32 rev_msk = BIT(tp_data->rev);
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u16 val;
+
+	/* PLL charge pump proportional path adjust register */
+	if (pll->freq_khz < 8000000) {
+		val = 0x0B17;
+	} else if (pll->fractional_mode) {
+		if (tech_tag & TECH_TSMC_7)
+			val = 0x0B17;
+		else if (tech_tag & (TECH_SS_5 | TECH_SS_7))
+			val = 0x0309;
+		else
+			val = 0x0509; /* TSMC_5, TSMC_12, TSMC_16, TSMC_16_0805 */
+	} else if (pll->freq_khz >= 10000000) {
+		if (tech_tag & TECH_TSMC_7)
+			val = (rev_msk & (REV_MSK_R100 | REV_MSK_R110)) ? 0x0023 : 0x0035;
+		else if (tech_tag & TECH_TSMC_5)
+			val = (pll_id == PLL0_MODE0) ? 0x002D : 0x0035;
+		else if (tech_tag & (TECH_SS_5 | TECH_SS_7))
+			val = 0x013E;
+		else
+			val = 0x0028; /* TSMC_12, TSMC_16, TSMC_16_0805 */
+	} else {
+		if (tech_tag & TECH_TSMC_16)
+			val = (rev_msk & REV_MSK_R100) ? 0x0028 : 0x0128;
+		else if (tech_tag & TECH_TSMC_16_0805)
+			val = 0x0128;
+		else if (tech_tag & TECH_TSMC_12)
+			val = 0x0028;
+		else if (tech_tag & TECH_TSMC_7)
+			val = (rev_msk & (REV_MSK_R100 | REV_MSK_R110)) ? 0x001D : 0x0031;
+		else if (tech_tag & TECH_TSMC_5)
+			val = (pll_id == PLL0_MODE1) ? 0x0012 : 0x0031;
+		else
+			val = 0x0131; /* SS_7, SS_5 */
+	}
+
+	tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLLx_CP_PADJ_Mx(pll_id), val);
+}
+
+static void tp_write_pll_cp_iadj(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	u32 tech_tag = tp_data->tech_tag;
+	u32 rev_msk = BIT(tp_data->rev);
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u16 val;
+
+	/* PLL charge pump integral path adjust register */
+	if (pll->freq_khz < 8000000) {
+		val = 0x0E01;
+	} else if (pll->fractional_mode) {
+		if (tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12))
+			val = 0x0F00;
+		else if (tech_tag & (TECH_TSMC_7 | TECH_TSMC_5))
+			val = 0x0E01;
+		else /* SS_7, SS_5 */
+			val = 0x0E02;
+	} else {
+		if (tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12))
+			val = 0x0808;
+		else if (tech_tag & TECH_TSMC_7)
+			val = (rev_msk & (REV_MSK_R100 | REV_MSK_R110)) ? 0x0F0D : 0x0F07;
+		else if (tech_tag & TECH_TSMC_5)
+			val = 0x0F07;
+		else /* SS_7, SS_5 */
+			val = 0x0F0D;
+	}
+
+	tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLLx_CP_IADJ_Mx(pll_id), val);
+}
+
+static void tp_write_pll_filt_padj(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	u32 tech_tag = tp_data->tech_tag;
+	u32 rev_msk = BIT(tp_data->rev);
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u16 val;
+
+	/* PLL proportional path filter adjust register */
+	if (pll->freq_khz < 8000000) {
+		val = 0x0D05;
+	} else if (pll->fractional_mode) {
+		if (tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12))
+			val = 0x0F08;
+		else if (tech_tag & (TECH_TSMC_7 | TECH_TSMC_5))
+			val = 0x0D05;
+		else /* SS_7, SS_5 */
+			val = 0x0D07;
+	} else {
+		if (tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12))
+			val = 0x0000;
+		else if (tech_tag & TECH_TSMC_7)
+			val = ((pll_id == PLL0_MODE1) && (rev_msk & REV_MSK_R200P)) ?
+				0x0001 : 0x0100;
+		else if (tech_tag & TECH_TSMC_5)
+			val = (pll_id == PLL0_MODE1) ? 0x0001 : 0x0100;
+		else /* TECH_TSMC_7, TECH_TSMC_5, SS_7, SS_5 */
+			val = 0x0100;
+	}
+
+	tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLLx_FILT_PADJ_Mx(pll_id), val);
+}
+
+static int tp_write_pll_clk_sel(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	const struct tp_link_cfg *link_cfg = tp_data->link_cfg;
+	u16 val = 0;
+
+	if (link_cfg->pll_freq[pll_id] == PLL_DP) {
+		const struct tp_link *link = tp_dp_link_from_pll_id(tp_data, pll_id);
+
+		if (!link)
+			return -EINVAL;
+
+		val = tp_dp_pll_clk_sel_from_bit_rate(link->bit_rate);
+	} else {
+		val = link_cfg->pll_clk_sel[pll_id];
+		if (WARN_ON(val == REG_COMPUTED))
+			return -EINVAL;
+	}
+
+	tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLLx_CLK_SEL_Mx(pll_id), val);
+	return 0;
+}
+
+static void tp_write_xcvr_diag_hsclk_sel(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	u16 val = tp_data->link_cfg->xcvr_diag_hsclk_sel[link->std_idx];
+
+	tp_write_lanes_reg(tp_data->reg_tx_lane_cdb, link->mlane, link->max_lanes,
+			   XCVR_DIAG_HSCLK_SEL, val);
+}
+
+static void tp_write_xcvr_diag_hsclk_div(const struct tp_data *tp_data, const struct tp_link *link)
+{
+	u16 val;
+
+	if (link->type == STD_TYPE_DP)
+		val = tp_dp_xcvr_diag_hsclk_div_from_bit_rate(link->bit_rate);
+	else
+		val = tp_data->link_cfg->xcvr_diag_hsclk_div[link->std_idx];
+
+	tp_write_lanes_reg(tp_data->reg_tx_lane_cdb, link->mlane, link->max_lanes,
+			   XCVR_DIAG_HSCLK_DIV, val);
+}
+
+static void tp_write_xcvr_diag_plldrc_ctrl(const struct tp_data *tp_data,
+					   const struct tp_link *link)
+{
+	u16 val = tp_data->link_cfg->xcvr_diag_plldrc_ctrl[link->std_idx];
+
+	tp_write_lanes_reg(tp_data->reg_tx_lane_cdb, link->mlane, link->max_lanes,
+			   XCVR_DIAG_PLLDRC_CTRL, val);
+}
+
+static u32 tp_calc_pll_fb_div_clk_khz(const struct tp_pll_data *pll)
+{
+	switch (pll->fb_div_mode) {
+	case PLL_FB_DIV_MODE_FBR:
+		return pll->ref_clk_khz;
+	case PLL_FB_DIV_MODE_D32:
+		return pll->freq_khz / 32U;
+	default:
+		return 500000;
+	}
+}
+
+static void tp_write_pll_vco_regs(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	const struct tp_reg_base *base = &tp_data->reg_common_cdb;
+	const struct tp_standard *std0 = &tp_data->standards[0];
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u32 ref_clk_hz = pll->ref_clk_khz * 1000U;
+	u32 tech_tag = tp_data->tech_tag;
+	u32 rev_msk = BIT(tp_data->rev);
+	u16 vcocal_reftim_start;
+	u16 vco_cnt_subtract;
+	u32 fb_div_clk_khz;
+	u16 val;
+
+	/* Check if PCIE_SL is used with a reference clock of 100 MHz */
+	bool pcie_sl_with_100mhz = (ref_clk_hz == 100000000U) && (std0->type == STD_TYPE_PCIE) &&
+				   ((std0->flags & STD_FLAG_PCIE_ML) == 0);
+
+	/* VCO calibration initial time scale control */
+	if ((tech_tag & (TECH_TSMC_16 | TECH_TSMC_16_0805 | TECH_TSMC_12 | TECH_TSMC_7)) &&
+	    !pcie_sl_with_100mhz)
+		tp_reg_write(base, CMN_PLLx_VCOCAL_TCTRL(pll_id), 3);
+
+	/* VCO calibration initialization time */
+	tp_reg_write(base, CMN_PLLx_VCOCAL_INIT_TMR(pll_id),
+		     tp_calc_pll_ref_clk_reg(ref_clk_hz, 10000));
+
+	/* VCO calibration iteration time */
+	tp_reg_write(base, CMN_PLLx_VCOCAL_ITER_TMR(pll_id),
+		     tp_calc_pll_ref_clk_reg(ref_clk_hz, 160));
+
+	/* VCO cal ref timer start */
+	vco_cnt_subtract = (pll->ref_clk_khz != 100000U) || pll->ssc;
+	vcocal_reftim_start = tp_calc_pll_ref_clk_reg(ref_clk_hz, 31670) - vco_cnt_subtract;
+
+	tp_reg_write(base, CMN_PLLx_VCOCAL_REFTIM_START(pll_id), vcocal_reftim_start);
+
+	/* Feedback divider clock period: Compute a frequency in kHz */
+	fb_div_clk_khz = tp_calc_pll_fb_div_clk_khz(pll);
+
+	/* VCO cal PLL clock counter start */
+	if (!pll->ssc && pcie_sl_with_100mhz &&
+	    ((tech_tag & (TECH_TSMC_5 | TECH_SS_5 | TECH_SS_7)) ||
+	    ((tech_tag & TECH_TSMC_7) && (rev_msk & REV_MSK_R200P)))) {
+		/* Special condition */
+		val = 0x3DDA;
+	} else if (pll->ssc) {
+		/*
+		 * SSC enabled:
+		 * [(vcocal_reftim_start + 1) / ref_clk] / [1.0025 / fb_div_clk]
+		 */
+		u64 num = (vcocal_reftim_start + 1U) * fb_div_clk_khz;
+
+		val = DIV_U64_ROUND_CLOSEST(num * 10000U, 10025U * pll->ref_clk_khz) - 1U;
+	} else {
+		/*
+		 * SSC disabled:
+		 * [(vcocal_reftim_start + 1) / ref_clk] / fb_div_clk
+		 */
+		u32 num = (vcocal_reftim_start + 1U) * fb_div_clk_khz;
+
+		val = DIV_ROUND_CLOSEST(num, pll->ref_clk_khz) - 1U;
+	}
+	tp_reg_write(base, CMN_PLLx_VCOCAL_PLLCNT_START(pll_id), val);
+}
+
+static void tp_write_pll_lock_regs(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	const struct tp_reg_base *base = &tp_data->reg_common_cdb;
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u32 ref_clk_hz = pll->ref_clk_khz * 1000U;
+	u16 lock_refcnt_start;
+	u16 lock_pllcnt_start;
+	u16 lock_cnt_subtract;
+	u32 fb_div_clk_khz;
+	u16 val;
+
+	lock_cnt_subtract = tp_get_pll_lock_cnt_subtract(tp_data, pll);
+
+	/* Lock reference clock counter start (ideal / programmed) */
+	if (pll->fb_div_mode == PLL_FB_DIV_MODE_FBR) {
+		if (ref_clk_hz >= 100000000U)
+			lock_refcnt_start = tp_calc_pll_ref_clk_reg(ref_clk_hz, 2000);
+		else
+			lock_refcnt_start = tp_calc_pll_ref_clk_reg(ref_clk_hz, 8000);
+	} else if (pll->fb_div_mode == PLL_FB_DIV_MODE_D32) {
+		lock_refcnt_start = tp_calc_pll_ref_clk_reg(ref_clk_hz, 1000);
+	} else {
+		lock_refcnt_start = tp_calc_pll_ref_clk_reg(ref_clk_hz, 800);
+	}
+
+	val = lock_refcnt_start - lock_cnt_subtract;
+	tp_reg_write(base, CMN_PLLx_LOCK_REFCNT_START(pll_id), val);
+
+	/* Feedback divider clock period: Compute a frequency in kHz */
+	fb_div_clk_khz = tp_calc_pll_fb_div_clk_khz(pll);
+
+	/* Lock PLL feedback divider clock count start */
+	if (pll->ssc) {
+		u64 num;
+
+		/*
+		 * SSC enabled:
+		 * [lock_refcnt_start / ref_clk] / [1.0025 / fb_div_clk]
+		 */
+		num = fb_div_clk_khz * lock_refcnt_start;
+		lock_pllcnt_start = DIV_U64_ROUND_CLOSEST(num * 10000U,
+							  10025U * pll->ref_clk_khz);
+	} else {
+		/*
+		 * SSC disabled:
+		 * [lock_refcnt_start / ref_clk] / [1.0 / fb_div_clk]
+		 */
+		lock_pllcnt_start = DIV_ROUND_CLOSEST(lock_refcnt_start * fb_div_clk_khz,
+						      pll->ref_clk_khz);
+	}
+	val = lock_pllcnt_start - lock_cnt_subtract;
+	tp_reg_write(base, CMN_PLLx_LOCK_PLLCNT_START(pll_id), val);
+
+	/* Special case */
+	if (pll->fb_div_mode == PLL_FB_DIV_MODE_FBR && !pll->ssc) {
+		val = 3;
+	} else {
+		u32 err_in_ref_time = 0;
+		u32 err_rel_ref_clk;
+		u32 actual_cnt;
+		u64 num;
+
+		/* Error in reference time, in per 10000 */
+		if (pll->ssc)
+			err_in_ref_time = 25U - (lock_refcnt_start * 781250U) / ref_clk_hz;
+
+		/*
+		 * Actual PLL feedback divider count time multiplied by reference clock and
+		 * by 10000: lock_pllcnt_start * ref_clk * 1e4 / fb_div_clk
+		 */
+		num = pll->ref_clk_khz * lock_pllcnt_start;
+		actual_cnt = div_u64(num * (pll->ssc ? 10025U : 10000U), fb_div_clk_khz);
+
+		/* Error in the PLL counter relative to the reference clock time, in per 10000 */
+		err_rel_ref_clk = abs(10000U * lock_refcnt_start - actual_cnt)
+				/ lock_refcnt_start;
+
+		val = DIV_ROUND_UP((err_in_ref_time + err_rel_ref_clk) *
+				   lock_pllcnt_start, 10000U) + 4U;
+	}
+	tp_reg_write(base, CMN_PLLx_LOCK_PLLCNT_THR(pll_id), val);
+}
+
+static void tp_write_pll_fd_div_regs(const struct tp_data *tp_data, enum tp_pll_id pll_id,
+				     u32 div_ratio)
+{
+	const struct tp_reg_base *base = &tp_data->reg_common_cdb;
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u32 tech_tag = tp_data->tech_tag;
+	u16 high_div;
+	u16 low_div;
+
+	/*
+	 * In fractional mode, the delta-sigma modulator feedback divider value is not used.
+	 * Bit 14 (PLL feedback divider override enable) of register CMN_PLLx_DSM_DIAG_Mx
+	 * must be set for CMN_PLLx_DSM_FBH_OVRD_Mx and CMN_PLLx_DSM_FBL_OVRD_Mx register
+	 * values to take effect, so it is safe to keep the previous values.
+	 */
+	if (pll->fractional_mode)
+		return;
+
+	if (pll_id == PLL0_MODE0 && pll->ref_clk_khz == 100000 && pll->freq_khz == 10000000) {
+		/* 100 MHz refclk, 10 GHz PLL */
+		if (tech_tag & (TECH_TSMC_12 | TECH_TSMC_16 | TECH_TSMC_16_0805)) {
+			high_div = 30;
+			low_div = 12;
+		} else {
+			high_div = 36;
+			low_div = 6;
+		}
+	} else if (pll->ref_clk_khz == 100000 && pll->freq_khz == 8000000) {
+		/* 100 MHz refclk, 8 GHz PLL */
+		if (tech_tag & (TECH_TSMC_12 | TECH_TSMC_16 | TECH_TSMC_16_0805)) {
+			high_div = 16;
+			low_div = 16;
+		} else {
+			high_div = 28;
+			low_div = 4;
+		}
+	} else {
+		/* Generic calculations */
+
+		/* PLL high integer divider val: EVEN(div_ratio_2 * 67/100) - 4 */
+		high_div = DIV_ROUND_UP((div_ratio >> 1) * 67U, 100U);
+		high_div -= (high_div & 1U) ? 3U : 4U;
+
+		/* PLL low integer divider val: div_ratio_2 - 8 - high_div */
+		low_div = (div_ratio >> 1) - 8 - high_div;
+	}
+
+	tp_reg_write(base, CMN_PLLx_DSM_FBH_OVRD_Mx(pll_id), high_div);
+	tp_reg_write(base, CMN_PLLx_DSM_FBL_OVRD_Mx(pll_id), low_div);
+}
+
+static void tp_write_pll_itrim_reg(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	const struct tp_reg_base *base = &tp_data->reg_common_cdb;
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+
+	if (tp_data->tech_tag & TECH_TSMC_ALL) {
+		u16 val = (pll->freq_khz >= 10000000) ? 0x003F : 0x007F;
+
+		tp_reg_write(base, CMN_PDIAG_PLLx_ITRIM_Mx(pll_id), val);
+	}
+}
+
+static void tp_write_pll_regs(const struct tp_data *tp_data, enum tp_pll_id pll_id)
+{
+	const struct tp_reg_base *base = &tp_data->reg_common_cdb;
+	const struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u32 fd_div_prescale;
+	u32 div_ratio;
+	u16 fracdivl;
+	u16 val;
+
+	if (pll_id != PLL0_MODE1)
+		tp_write_pll_vco_regs(tp_data, pll_id);
+
+	/* Divide ratio */
+	div_ratio = pll->freq_khz / pll->ref_clk_khz;
+
+	/* PLL feedback divider prescale */
+	fd_div_prescale = ((!pll->fractional_mode) || (div_ratio > 512)) ? 1 : 0;
+
+	/* PLL integer divider value */
+	val = (pll->fractional_mode) ? (div_ratio >> fd_div_prescale) : 0;
+	tp_reg_write(base, CMN_PLLx_INTDIV_Mx(pll_id), val);
+
+	/* PLL fractional divider value */
+	if (pll->fractional_mode) {
+		u32 den = pll->ref_clk_khz << fd_div_prescale;
+		u64 rem = pll->freq_khz % den;
+
+		fracdivl = DIV_U64_ROUND_CLOSEST(rem << 16, den);
+	} else {
+		fracdivl = 0;
+	}
+
+	tp_reg_write(base, CMN_PLLx_FRACDIVL_Mx(pll_id), fracdivl);
+	tp_reg_write(base, CMN_PLLx_FRACDIVH_Mx(pll_id), pll->fractional_mode ? 2 : 0);
+
+	/* PLL high threshold value */
+	if (pll->fractional_mode) {
+		/* EVEN(CEIL((fracdivl/65536 + FLOOR(div_ratio >> fd_div_prescale)) * 2 / 3)) */
+		u32 num = fracdivl + ((div_ratio >> fd_div_prescale) << 16);
+
+		val = DIV_ROUND_UP(num, 3 << 15);
+		if (val & 1)
+			val++;
+	} else {
+		val = 0;
+	}
+
+	tp_reg_write(base, CMN_PLLx_HIGH_THR_Mx(pll_id), val);
+
+	/* PLL high and low integer divider value */
+	tp_write_pll_fd_div_regs(tp_data, pll_id, div_ratio);
+
+	/* PLL delta sigma modulator diagnostics register */
+	tp_reg_write(base, CMN_PLLx_DSM_DIAG_Mx(pll_id),
+		     pll->fractional_mode ? 0x0004 : 0x4004);
+
+	if (pll->ssc)
+		tp_write_ssc_ctrl(tp_data, pll_id, fd_div_prescale);
+	else
+		/* Disable spread spectrum. CTRL2, CTRL3 and CTRL4 can keep previous values */
+		tp_reg_write(base, CMN_PLLx_SS_CTRL1_Mx(pll_id), 2U);
+
+	if (pll_id != PLL0_MODE1)
+		tp_write_pll_lock_regs(tp_data, pll_id);
+
+	tp_write_pll_ctrl_reg(tp_data, pll_id, fd_div_prescale);
+	tp_write_pll_itrim_reg(tp_data, pll_id);
+	tp_write_pll_cp_padj(tp_data, pll_id);
+	tp_write_pll_cp_iadj(tp_data, pll_id);
+	tp_write_pll_filt_padj(tp_data, pll_id);
+}
+
+static int tp_configure_links(struct tp_data *tp_data)
+{
+	const struct tp_link_cfg *link_cfg = tp_data->link_cfg;
+	int ret;
+
+	ret = tp_init_plls_data(tp_data);
+	if (ret)
+		return ret;
+
+	tp_reg_field_write(&tp_data->phy_pll_cfg, link_cfg->phy_pll_cfg);
+
+	for (u32 i = 0; i < TP_NB_PLLS; ++i) {
+		ret = tp_write_pll_clk_sel(tp_data, i);
+		if (ret)
+			return ret;
+	}
+
+	tp_write_refclk_rcv_out_en(tp_data);
+	tp_write_refclk_regs(tp_data);
+	tp_write_ana_cfg(tp_data);
+
+	for (u32 i = 0; i < TP_NB_PLLS; ++i) {
+		if (tp_data->plls[i].freq_khz)
+			tp_write_pll_regs(tp_data, i);
+	}
+
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+
+		tp_write_xcvr_diag_hsclk_sel(tp_data, link);
+		tp_write_xcvr_diag_hsclk_div(tp_data, link);
+		tp_write_xcvr_diag_plldrc_ctrl(tp_data, link);
+
+		tp_write_phy_pipe_usb3_gen2_cfg(tp_data, link);
+		tp_write_cmn_cdiag_pwri_ovrd(tp_data, link);
+
+		tp_write_tx_txcc_ctrl(tp_data, link);
+		tp_write_tx_txcc_cpost_mult_00(tp_data, link);
+		tp_write_tx_txcc_cpost_mult_01(tp_data, link);
+		tp_write_tx_txcc_mgnfs_mult_000(tp_data, link);
+		tp_write_tx_txcc_mgnfs_mult_100(tp_data, link);
+		tp_write_drv_diag_tx_drv(tp_data, link);
+		tp_write_xcvr_diag_rxclk_ctrl(tp_data, link);
+		tp_write_xcvr_diag_bidi_ctrl(tp_data, link);
+		tp_write_xcvr_diag_psc_ovrd(tp_data, link);
+		tp_write_tx_psc_a0(tp_data, link);
+		tp_write_tx_psc_a1(tp_data, link);
+		tp_write_tx_psc_a2_a3(tp_data, link);
+
+		tp_write_rx_psc_a0(tp_data, link);
+		tp_write_rx_psc_a1(tp_data, link);
+		tp_write_rx_psc_a2(tp_data, link);
+		tp_write_rx_psc_a3(tp_data, link);
+		tp_write_rx_psc_cal(tp_data, link);
+		tp_write_rx_cdrlf_cnfg(tp_data, link);
+		tp_write_rx_cdrlf_cnfg2(tp_data, link);
+		tp_write_rx_cdrlf_cnfg3(tp_data, link);
+		tp_write_rx_sigdet_hl_filt_tmr(tp_data, link);
+		tp_write_rx_ree_gcsm1_ctrl(tp_data, link);
+		tp_write_rx_ree_gcsm1_eqenm_ph1(tp_data, link);
+		tp_write_rx_ree_gcsm1_eqenm_ph2(tp_data, link);
+		tp_write_rx_ree_gcsm2_ctrl(tp_data, link);
+		tp_write_rx_ree_pergcsm_ctrl(tp_data, link);
+		tp_write_rx_ree_peak_uthr(tp_data, link);
+		tp_write_rx_ree_peak_lthr(tp_data, link);
+		tp_write_rx_ree_atten_thr(tp_data, link);
+		tp_write_rx_ree_tap_clip(tp_data, link);
+		tp_write_rx_ree_smgm_ctrl1(tp_data, link);
+		tp_write_rx_ree_smgm_ctrl2(tp_data, link);
+		tp_write_rx_diag_dfe_ctrl(tp_data, link);
+		tp_write_rx_diag_dfe_amp_tune_2(tp_data, link);
+		tp_write_rx_diag_dfe_amp_tune_3(tp_data, link);
+		tp_write_rx_diag_ree_dac_ctrl(tp_data, link);
+		tp_write_rx_diag_nqst_ctrl(tp_data, link);
+		tp_write_rx_diag_sigdet_tune(tp_data, link);
+		tp_write_rx_diag_pi_rate(tp_data, link);
+		tp_write_rx_diag_pi_cap(tp_data, link);
+		tp_write_rx_diag_acya(tp_data, link);
+	}
+
+	return 0;
+}
+
 /* ***************************************************************************
  * DisplayPort link helpers (rates, lanes, voltages) and the generic
  * PHY framework operations (init, configure, power on/off).
  * ***************************************************************************
  */
 
-static bool tp_dp_is_valid_bit_rate(u32 bit_rate)
+static int tp_dp_update_pll_freq(struct tp_data *tp_data, const struct tp_standard *std,
+				 const struct tp_link *link, enum tp_pll_id pll_id)
 {
-	switch (bit_rate) {
-	case 1620:
-	case 2430:
-	case 3240:
-	case 2160:
-	case 4320:
-	case 2700:
-	case 5400:
-	case 8100:
-		return true;
-	default:
-		break;
-	}
+	const struct tp_link_cfg *link_cfg = tp_data->link_cfg;
+	struct tp_pll_data *pll = &tp_data->plls[pll_id];
+	u16 bit_rate = link->bit_rate;
+	u32 pll_freq_khz = 0;
+	u16 val;
 
-	return false;
-}
-
-/*
- * Set registers responsible for enabling and configuring SSC, with second and
- * third register values provided by parameters.
- */
-static
-void cdns_torrent_dp_enable_ssc_19_2mhz(struct tp_data *tp_data,
-					u32 ctrl2_val, u32 ctrl3_val)
-{
-	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
-
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0001);
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, ctrl2_val);
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, ctrl3_val);
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0003);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0001);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, ctrl2_val);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, ctrl3_val);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0003);
-}
-
-static
-void cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(struct tp_data *tp_data,
-					     u32 rate, bool ssc)
-{
-	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
-
-	/* Assumes 19.2 MHz refclock */
-	switch (rate) {
-	/* Setting VCO for 10.8GHz */
-	case 2700:
-	case 5400:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0119);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x4000);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x00BC);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0012);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0119);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x4000);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x00BC);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0012);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x033A, 0x006A);
-		break;
-	/* Setting VCO for 9.72GHz */
-	case 1620:
-	case 2430:
-	case 3240:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01FA);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x4000);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0152);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01FA);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x4000);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0152);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x05DD, 0x0069);
-		break;
-	/* Setting VCO for 8.64GHz */
-	case 2160:
-	case 4320:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01C2);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x012C);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01C2);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x012C);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x0536, 0x0069);
-		break;
-	/* Setting VCO for 8.1GHz */
-	case 8100:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01A5);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0xE000);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x011A);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01A5);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0xE000);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x011A);
-		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x04D7, 0x006A);
-		break;
-	}
-
-	if (ssc) {
-		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x025E);
-		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0005);
-		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x025E);
-		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0005);
-	} else {
-		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x0260);
-		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x0260);
-		/* Set reset register values to disable SSC */
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL2_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL3_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0003);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL2_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL3_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0003);
-	}
-
-	tp_reg_write(reg_base, CMN_PLL0_LOCK_REFCNT_START, 0x0099);
-	tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_START, 0x0099);
-	tp_reg_write(reg_base, CMN_PLL1_LOCK_REFCNT_START, 0x0099);
-	tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_START, 0x0099);
-}
-
-/*
- * Set registers responsible for enabling and configuring SSC, with second
- * register value provided by a parameter.
- */
-static void cdns_torrent_dp_enable_ssc_25mhz(struct tp_data *tp_data,
-					     u32 ctrl2_val)
-{
-	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
-
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0001);
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, ctrl2_val);
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x007F);
-	tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0003);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0001);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, ctrl2_val);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x007F);
-	tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0003);
-}
-
-static
-void cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(struct tp_data *tp_data,
-					   u32 rate, bool ssc)
-{
-	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
-
-	/* Assumes 25 MHz refclock */
-	switch (rate) {
-	/* Setting VCO for 10.8GHz */
-	case 2700:
-	case 5400:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01B0);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0120);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01B0);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0120);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x0423);
-		break;
-	/* Setting VCO for 9.72GHz */
-	case 1620:
-	case 2430:
-	case 3240:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0184);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0xCCCD);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0104);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0184);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0xCCCD);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0104);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x03B9);
-		break;
-	/* Setting VCO for 8.64GHz */
-	case 2160:
-	case 4320:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0159);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x999A);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x00E7);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0159);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x999A);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x00E7);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x034F);
-		break;
-	/* Setting VCO for 8.1GHz */
-	case 8100:
-		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0144);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x00D8);
-		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0144);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x00D8);
-		if (ssc)
-			cdns_torrent_dp_enable_ssc_25mhz(tp_data, 0x031A);
-		break;
-	}
-
-	tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-	tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
-
-	if (ssc) {
-		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x0315);
-		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0005);
-		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x0315);
-		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0005);
-	} else {
-		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x0317);
-		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x0317);
-		/* Set reset register values to disable SSC */
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL1_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL2_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL3_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_SS_CTRL4_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0003);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL1_M0, 0x0002);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL2_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL3_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_SS_CTRL4_M0, 0x0000);
-		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0003);
-	}
+	if (link_cfg->pll_freq[pll_id] != PLL_DP)
+		return -EINVAL;
 
-	tp_reg_write(reg_base, CMN_PLL0_LOCK_REFCNT_START, 0x00C7);
-	tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_START, 0x00C7);
-	tp_reg_write(reg_base, CMN_PLL1_LOCK_REFCNT_START, 0x00C7);
-	tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_START, 0x00C7);
-}
+	pll_freq_khz = tp_dp_pll_freq_from_bit_rate(bit_rate);
+	if (pll_freq_khz == 0)
+		return -EINVAL;
 
-static
-void cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(struct tp_data *tp_data,
-					    u32 rate, bool ssc)
-{
-	const struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
+	pll->freq_khz = pll_freq_khz;
+	pll->ssc = (std->ssc_mode == CDNS_SERDES_INTERNAL_SSC);
+	pll->fractional_mode = tp_is_pll_fractional_mode_required(pll);
 
-	/* Assumes 100 MHz refclock */
-	switch (rate) {
-	/* Setting VCO for 10.8GHz */
-	case 2700:
-	case 5400:
-		if (tp_data->dp_pll & DP_PLL0)
-			tp_reg_write(reg_base, CMN_PLL0_DSM_FBH_OVRD_M0, 0x0022);
+	val = tp_dp_pll_clk_sel_from_bit_rate(bit_rate);
+	tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLLx_CLK_SEL_Mx(pll_id), val);
 
-		if (tp_data->dp_pll & DP_PLL1) {
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0028);
-			tp_reg_write(reg_base, CMN_PLL1_DSM_FBH_OVRD_M0, 0x0022);
-			tp_reg_write(reg_base, CMN_PLL1_DSM_FBL_OVRD_M0, 0x000C);
-		}
-		break;
-	/* Setting VCO for 9.72GHz */
-	case 1620:
-	case 2430:
-	case 3240:
-		if (tp_data->dp_pll & DP_PLL0) {
-			tp_reg_write(reg_base, CMN_PLL0_DSM_DIAG_M0, 0x0004);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
-			tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0061);
-			tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x3333);
-			tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-			tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0042);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		}
-		if (tp_data->dp_pll & DP_PLL1) {
-			tp_reg_write(reg_base, CMN_PLL1_DSM_DIAG_M0, 0x0004);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
-			tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0061);
-			tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x3333);
-			tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-			tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0042);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
-		}
-		break;
-	/* Setting VCO for 8.64GHz */
-	case 2160:
-	case 4320:
-		if (tp_data->dp_pll & DP_PLL0) {
-			tp_reg_write(reg_base, CMN_PLL0_DSM_DIAG_M0, 0x0004);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
-			tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0056);
-			tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x6666);
-			tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-			tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x003A);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		}
-		if (tp_data->dp_pll & DP_PLL1) {
-			tp_reg_write(reg_base, CMN_PLL1_DSM_DIAG_M0, 0x0004);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
-			tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0056);
-			tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x6666);
-			tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-			tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x003A);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
-		}
-		break;
-	/* Setting VCO for 8.1GHz */
-	case 8100:
-		if (tp_data->dp_pll & DP_PLL0) {
-			tp_reg_write(reg_base, CMN_PLL0_DSM_DIAG_M0, 0x0004);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_PADJ_M0, 0x0509);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CP_IADJ_M0, 0x0F00);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_FILT_PADJ_M0, 0x0F08);
-			tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0051);
-			tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
-			tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0036);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
-		}
-		if (tp_data->dp_pll & DP_PLL1) {
-			tp_reg_write(reg_base, CMN_PLL1_DSM_DIAG_M0, 0x0004);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_PADJ_M0, 0x0509);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CP_IADJ_M0, 0x0F00);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_FILT_PADJ_M0, 0x0F08);
-			tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0051);
-			tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
-			tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0036);
-			tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
-		}
-		break;
-	}
-}
+	val = tp_dp_xcvr_diag_hsclk_div_from_bit_rate(bit_rate);
+	tp_write_lanes_reg(tp_data->reg_tx_lane_cdb, link->mlane, link->max_lanes,
+			   XCVR_DIAG_HSCLK_DIV, val);
 
-/* Set PLL used for DP configuration */
-static int cdns_torrent_dp_get_pll(struct tp_data *tp_data,
-				   enum cdns_torrent_phy_type phy_t2)
-{
-	switch (phy_t2) {
-	case TYPE_PCIE:
-	case TYPE_USB:
-		tp_data->dp_pll = DP_PLL1;
-		break;
-	case TYPE_SGMII:
-	case TYPE_QSGMII:
-		tp_data->dp_pll = DP_PLL0;
-		break;
-	case TYPE_NONE:
-		tp_data->dp_pll = DP_PLL0 | DP_PLL1;
-		break;
-	default:
-		dev_err(tp_data->dev, "Unsupported PHY configuration\n");
-		return -EINVAL;
-	}
+	tp_write_pll_lock_tmr(tp_data, pll_id);
+	tp_write_pll_regs(tp_data, pll_id);
 
 	return 0;
 }
 
-static int tp_dp_enable_pll(const struct tp_data *tp_data)
+static int tp_dp_enable_pll(const struct tp_data *tp_data, const struct tp_link *link)
 {
 	const struct tp_reg_base *reg_base = &tp_data->reg_phy_pma_common_cdb;
 	u16 pll_mask;
 	u16 val;
-	int ret;
 
-	pll_mask = tp_data->dp_pll;
+	pll_mask = 1U << link->std_idx;
 
 	/* Enable the associated PLL (cmn_pll0_en or cmn_pll1_en) */
 	tp_reg_set_bits(reg_base, PHY_PMA_PLL_RAW_CTRL, pll_mask);
@@ -1030,24 +3534,11 @@ static int tp_dp_enable_pll(const struct tp_data *tp_data)
 	 * For PLL0 - PHY_PMA_CMN_CTRL2[0] == 1
 	 * For PLL1 - PHY_PMA_CMN_CTRL2[1] == 1
 	 */
-	if (pll_mask & DP_PLL0) {
-		ret = read_poll_timeout(tp_reg_read, val, (val & 1) != 0, 0,
-					 POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
-		if (ret)
-			return ret;
-	}
-
-	if ((pll_mask & DP_PLL1) && tp_data->nb_links != 1) {
-		ret = read_poll_timeout(tp_reg_read, val, (val & 2) != 0, 0,
-					POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
-		if (ret)
-			return ret;
-	}
-
-	return 0;
+	return read_poll_timeout(tp_reg_read, val, (val & pll_mask) != 0, 0,
+				 POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
 }
 
-/* Enable or disable PLL for selected lanes */
+/* Enable or disable PLL for selected lanes. */
 static int tp_dptx_set_pll_en(const struct tp_data *tp_data, u32 mlane, u32 num_lanes,
 			      bool enable)
 {
@@ -1168,7 +3659,7 @@ static int tp_dp_run(const struct tp_data *tp_data, const struct tp_link *link)
 {
 	int ret;
 
-	ret = tp_dp_enable_pll(tp_data);
+	ret = tp_dp_enable_pll(tp_data, link);
 	if (ret)
 		return ret;
 
@@ -1194,77 +3685,12 @@ static int tp_dp_run(const struct tp_data *tp_data, const struct tp_link *link)
 	return 0;
 }
 
-
-static void cdns_torrent_dp_pma_cmn_rate(struct tp_data *tp_data,
-					 struct tp_link *link,
-					 u32 rate, u32 num_lanes)
-{
-	unsigned int clk_sel_val = 0;
-	unsigned int hsclk_div_val = 0;
-	unsigned int i;
-
-	switch (rate) {
-	case 1620:
-		clk_sel_val = 0x0f01;
-		hsclk_div_val = 2;
-		break;
-	case 2160:
-	case 2430:
-	case 2700:
-		clk_sel_val = 0x0701;
-		hsclk_div_val = 1;
-		break;
-	case 3240:
-		clk_sel_val = 0x0b00;
-		hsclk_div_val = 2;
-		break;
-	case 4320:
-	case 5400:
-		clk_sel_val = 0x0301;
-		hsclk_div_val = 0;
-		break;
-	case 8100:
-		clk_sel_val = 0x0200;
-		hsclk_div_val = 0;
-		break;
-	}
-
-	if (tp_data->dp_pll & DP_PLL0)
-		tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLL0_CLK_SEL_M0, clk_sel_val);
-
-	if (tp_data->dp_pll & DP_PLL1)
-		tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLL1_CLK_SEL_M0, clk_sel_val);
-
-	/* PMA lane configuration to deal with multi-link operation */
-	for (i = 0; i < num_lanes; i++)
-		tp_reg_write(&tp_data->reg_tx_lane_cdb[link->mlane + i],
-			     XCVR_DIAG_HSCLK_DIV, hsclk_div_val);
-}
-
-static void tp_dp_update_pll_freq(struct tp_data *tp_data, struct tp_link *link)
-{
-	bool ssc = link->ssc_mode == INTERNAL_SSC;
-	u16 bit_rate = link->bit_rate;
-
-	/* DP Rate Change - VCO Output settings. */
-	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
-		/* PMA common configuration 19.2MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, bit_rate, ssc);
-	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
-		/* PMA common configuration 25MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, bit_rate, ssc);
-	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
-		/* PMA common configuration 100MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, bit_rate, ssc);
-
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, bit_rate, link->max_lanes);
-}
-
-static void tp_dp_save_rate_cfg(struct tp_link *link, const struct phy_configure_opts_dp *dp)
+static void tp_dp_save_rate_cfg(struct tp_standard *std, struct tp_link *link,
+				const struct phy_configure_opts_dp *dp)
 {
 	/* If spread spectrum clock (SSC) is external, do not enable internal SSC */
-	if (link->ssc_mode != EXTERNAL_SSC)
-		link->ssc_mode = dp->ssc ? INTERNAL_SSC : NO_SSC;
+	if (std->ssc_mode != CDNS_SERDES_EXTERNAL_SSC)
+		std->ssc_mode = dp->ssc ? CDNS_SERDES_INTERNAL_SSC : CDNS_SERDES_NO_SSC;
 
 	/* Save new link rate */
 	link->bit_rate = dp->link_rate;
@@ -1278,11 +3704,12 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 				const struct phy_configure_opts_dp *dp)
 {
 	struct tp_reg_base *reg_base = &tp_data->reg_phy_pma_common_cdb;
+	struct tp_standard *std = &tp_data->standards[link->std_idx];
 	u16 pll_mask;
 	u16 val;
 	int ret;
 
-	pll_mask = tp_data->dp_pll;
+	pll_mask = 1U << link->std_idx;
 
 	/*
 	 * Disable the associated PLL (cmn_pll0_en or cmn_pll1_en) before
@@ -1295,25 +3722,17 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	 * For PLL0 - PHY_PMA_CMN_CTRL2[2] == 1
 	 * For PLL1 - PHY_PMA_CMN_CTRL2[3] == 1
 	 */
-	if (tp_data->dp_pll & DP_PLL0) {
-		ret = read_poll_timeout(tp_reg_read, val, ((val >> 2) & 1) != 0, 0,
-					POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
-		if (ret)
-			return ret;
-	}
+	ret = read_poll_timeout(tp_reg_read, val, (val & (pll_mask << 2)) != 0, 0,
+				POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
+	if (ret)
+		return ret;
 
-	if ((tp_data->dp_pll & DP_PLL1) && tp_data->nb_links != 1) {
-		ret = read_poll_timeout(tp_reg_read, val, ((val >> 3) & 1) != 0, 0,
-					POLL_TIMEOUT_US, false, reg_base, PHY_PMA_CMN_CTRL2);
-		if (ret)
-			return ret;
-	}
 	ndelay(200);
 
 	/* Reconfigure registers associated with link rate */
-	tp_dp_save_rate_cfg(link, dp);
-	tp_dp_update_pll_freq(tp_data, link);
-	return 0;
+	tp_dp_save_rate_cfg(std, link, dp);
+	return tp_dp_update_pll_freq(tp_data, std, link,
+				     (link->std_idx == 0) ? PLL0_MODE0 : PLL1_MODE0);
 }
 
 /* Verify, that parameters to configure PHY with are correct. */
@@ -1325,7 +3744,7 @@ static int tp_dp_verify_config(const struct tp_link *link,
 		if (dp->link_rate > link->phy->attrs.max_link_rate)
 			return -EINVAL;
 
-		if (!tp_dp_is_valid_bit_rate(dp->link_rate))
+		if (tp_dp_pll_freq_from_bit_rate(dp->link_rate) == 0)
 			return -EINVAL;
 	}
 
@@ -1501,27 +3920,8 @@ static void tp_dp_set_voltages(const struct tp_data *tp_data, const struct tp_li
 	}
 }
 
-static int tp_dp_phy_init(struct tp_data *tp_data, struct tp_link *link)
+static void tp_dp_phy_init(const struct tp_data *tp_data, struct tp_link *link)
 {
-	/* check reference clock */
-	if (tp_data->nb_links > 1) {
-		if (tp_data->ref_clk_rate != CLK_100_MHZ) {
-			dev_err(tp_data->dev, "Unsupported Ref Clock Rate\n");
-			return -EINVAL;
-		}
-	} else {
-		switch (tp_data->ref_clk_rate) {
-		case CLK_19_2_MHZ:
-		case CLK_25_MHZ:
-		case CLK_100_MHZ:
-			/* Valid Ref Clock Rate */
-			break;
-		default:
-			dev_err(tp_data->dev, "Unsupported Ref Clock Rate\n");
-			return -EINVAL;
-		}
-	}
-
 	/* enable AUX */
 	tp_reg_dptx_write(tp_data, PHY_AUX_CTRL, 0x0003);
 
@@ -1530,8 +3930,6 @@ static int tp_dp_phy_init(struct tp_data *tp_data, struct tp_link *link)
 
 	/* take out of reset */
 	tp_dptx_deassert_phy_reset(tp_data);
-
-	return 0;
 }
 
 static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
@@ -1543,7 +3941,7 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 
 	guard(mutex)(&tp_data->lock);
 
-	if (link->phy_type != TYPE_DP)
+	if (link->type != STD_TYPE_DP)
 		return -EINVAL;
 
 	ret = tp_dp_verify_config(link, &opts->dp);
@@ -1571,7 +3969,9 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 			run_needed = true;
 		} else {
 			/* Save configuration to be able to restore it on resume */
-			tp_dp_save_rate_cfg(link, &opts->dp);
+			struct tp_standard *std = &tp_data->standards[link->std_idx];
+
+			tp_dp_save_rate_cfg(std, link, &opts->dp);
 		}
 	}
 
@@ -1629,7 +4029,7 @@ static int tp_start_link(const struct tp_data *tp_data, const struct tp_link *li
 		return ret;
 	}
 
-	if (link->phy_type == TYPE_DP) {
+	if (link->type == STD_TYPE_DP) {
 		/*
 		 * DPTX registers should not be accessed from resume_noirq. In practice this
 		 * should never happen, either phy_power_off() was called before going to
@@ -1642,7 +4042,7 @@ static int tp_start_link(const struct tp_data *tp_data, const struct tp_link *li
 				return ret;
 			}
 		}
-	} else if (link->phy_type == TYPE_PCIE || link->phy_type == TYPE_USB) {
+	} else if (link->type == STD_TYPE_PCIE || link->type == STD_TYPE_USB_TXRX) {
 		const struct tp_reg_base *reg_base = &tp_data->reg_phy_pcs_lane_cdb[link->mlane];
 
 		ret = read_poll_timeout(tp_reg_read, val, (val & 2) == 0, 1000,
@@ -1672,11 +4072,8 @@ static int tp_phy_on(struct phy *phy)
 	 * Initialize the DPTX registers from phy_power_on() rather than phy_init():
 	 * their state may not survive suspend, and phy_init() only runs once at probe time.
 	 */
-	if (link->phy_type == TYPE_DP) {
-		ret = tp_dp_phy_init(tp_data, link);
-		if (ret)
-			goto done;
-	}
+	if (link->type == STD_TYPE_DP)
+		tp_dp_phy_init(tp_data, link);
 
 	if (tp_data->nb_phy_on == 0) {
 		/* Take the PHY out of reset */
@@ -1747,7 +4144,7 @@ static int tp_phy_init(struct phy *phy)
 
 	guard(mutex)(&tp_data->lock);
 
-	if (link->phy_type == TYPE_DP && link->already_configured)
+	if (link->type == STD_TYPE_DP && link->already_configured)
 		tp_dp_find_used_lanes(tp_data, link);
 
 	return 0;
@@ -2069,424 +4466,6 @@ static void tp_reg_bases_init(struct tp_data *tp_data)
 	tp_reg_base_init(tp_data, block_offset, &tp_data->reg_phy_pma_common_cdb);
 }
 
-static int tp_configure_single_link(struct tp_data *tp_data, struct tp_link *link)
-{
-	const struct cdns_torrent_vals *cmn_vals, *tx_ln_vals, *rx_ln_vals;
-	const struct cdns_torrent_data *init_data = tp_data->init_data;
-	const struct cdns_torrent_vals *link_cmn_vals, *xcvr_diag_vals;
-	enum cdns_torrent_ref_clk ref_clk = tp_data->ref_clk_rate;
-	enum cdns_torrent_phy_type phy_type = link->phy_type;
-	const struct cdns_torrent_vals *phy_pma_cmn_vals;
-	enum cdns_torrent_ssc_mode ssc = link->ssc_mode;
-	const struct cdns_torrent_vals *pcs_cmn_vals;
-	const struct cdns_reg_pairs *reg_pairs;
-	struct tp_reg_base *reg_base;
-	u32 num_regs;
-	int i, j, ret;
-
-	/**
-	 * Spread spectrum generation is not required or supported
-	 * for SGMII/QSGMII/USXGMII
-	 */
-	if (phy_type == TYPE_SGMII || phy_type == TYPE_QSGMII || phy_type == TYPE_USXGMII)
-		ssc = NO_SSC;
-
-	/* PHY configuration specific registers for single link */
-	link_cmn_vals = cdns_torrent_get_tbl_vals(&init_data->link_cmn_vals_tbl,
-						  CLK_ANY, CLK_ANY,
-						  phy_type, TYPE_NONE,
-						  ANY_SSC);
-	if (link_cmn_vals) {
-		reg_pairs = link_cmn_vals->reg_pairs;
-		num_regs = link_cmn_vals->num_regs;
-		reg_base = &tp_data->reg_common_cdb;
-
-		/**
-		 * First array value in link_cmn_vals must be of
-		 * PHY_PLL_CFG register
-		 */
-		tp_reg_field_write(&tp_data->phy_pll_cfg, reg_pairs[0].val);
-
-		for (i = 1; i < num_regs; i++)
-			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
-	}
-
-	xcvr_diag_vals = cdns_torrent_get_tbl_vals(&init_data->xcvr_diag_vals_tbl,
-						   CLK_ANY, CLK_ANY,
-						   phy_type, TYPE_NONE,
-						   ANY_SSC);
-	if (xcvr_diag_vals) {
-		reg_pairs = xcvr_diag_vals->reg_pairs;
-		num_regs = xcvr_diag_vals->num_regs;
-		for (i = 0; i < link->max_lanes; i++) {
-			reg_base = &tp_data->reg_tx_lane_cdb[i + link->mlane];
-			for (j = 0; j < num_regs; j++)
-				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
-		}
-	}
-
-	/* PHY PCS common registers configurations */
-	pcs_cmn_vals = cdns_torrent_get_tbl_vals(&init_data->pcs_cmn_vals_tbl,
-						 CLK_ANY, CLK_ANY,
-						 phy_type, TYPE_NONE,
-						 ANY_SSC);
-	if (pcs_cmn_vals) {
-		reg_pairs = pcs_cmn_vals->reg_pairs;
-		num_regs = pcs_cmn_vals->num_regs;
-		reg_base = &tp_data->reg_phy_pcs_common_cdb;
-		for (i = 0; i < num_regs; i++)
-			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
-	}
-
-	/* PHY PMA common registers configurations */
-	phy_pma_cmn_vals = cdns_torrent_get_tbl_vals(&init_data->phy_pma_cmn_vals_tbl,
-						     CLK_ANY, CLK_ANY,
-						     phy_type, TYPE_NONE,
-						     ANY_SSC);
-	if (phy_pma_cmn_vals) {
-		reg_pairs = phy_pma_cmn_vals->reg_pairs;
-		num_regs = phy_pma_cmn_vals->num_regs;
-		reg_base = &tp_data->reg_phy_pma_common_cdb;
-		for (i = 0; i < num_regs; i++)
-			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
-	}
-
-	/* PMA common registers configurations */
-	cmn_vals = cdns_torrent_get_tbl_vals(&init_data->cmn_vals_tbl,
-					     ref_clk, ref_clk,
-					     phy_type, TYPE_NONE,
-					     ssc);
-	if (cmn_vals) {
-		reg_pairs = cmn_vals->reg_pairs;
-		num_regs = cmn_vals->num_regs;
-		reg_base = &tp_data->reg_common_cdb;
-		for (i = 0; i < num_regs; i++)
-			tp_reg_write(reg_base, reg_pairs[i].off, reg_pairs[i].val);
-	}
-
-	/* PMA TX lane registers configurations */
-	tx_ln_vals = cdns_torrent_get_tbl_vals(&init_data->tx_ln_vals_tbl,
-					       ref_clk, ref_clk,
-					       phy_type, TYPE_NONE,
-					       ssc);
-	if (tx_ln_vals) {
-		reg_pairs = tx_ln_vals->reg_pairs;
-		num_regs = tx_ln_vals->num_regs;
-		for (i = 0; i < link->max_lanes; i++) {
-			reg_base = &tp_data->reg_tx_lane_cdb[i + link->mlane];
-			for (j = 0; j < num_regs; j++)
-				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
-		}
-	}
-
-	/* PMA RX lane registers configurations */
-	rx_ln_vals = cdns_torrent_get_tbl_vals(&init_data->rx_ln_vals_tbl,
-					       ref_clk, ref_clk,
-					       phy_type, TYPE_NONE,
-					       ssc);
-	if (rx_ln_vals) {
-		reg_pairs = rx_ln_vals->reg_pairs;
-		num_regs = rx_ln_vals->num_regs;
-		for (i = 0; i < link->max_lanes; i++) {
-			reg_base = &tp_data->reg_rx_lane_cdb[i + link->mlane];
-			for (j = 0; j < num_regs; j++)
-				tp_reg_write(reg_base, reg_pairs[j].off, reg_pairs[j].val);
-		}
-	}
-
-	if (phy_type == TYPE_DP) {
-		ret = cdns_torrent_dp_get_pll(tp_data, TYPE_NONE);
-		if (ret)
-			return ret;
-	}
-
-	return 0;
-}
-
-static
-int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
-{
-	const struct cdns_torrent_vals *cmn_vals, *tx_ln_vals, *rx_ln_vals;
-	const struct cdns_torrent_data *init_data = tp_data->init_data;
-	const struct cdns_torrent_vals *link_cmn_vals, *xcvr_diag_vals;
-	enum cdns_torrent_ref_clk ref_clk1 = tp_data->ref_clk1_rate;
-	enum cdns_torrent_ref_clk ref_clk = tp_data->ref_clk_rate;
-	const struct cdns_torrent_vals *phy_pma_cmn_vals;
-	const struct cdns_torrent_vals *pcs_cmn_vals;
-	enum cdns_torrent_phy_type phy_t1, phy_t2;
-	const struct cdns_reg_pairs *reg_pairs;
-	int i, j, node, mlane, num_lanes, ret;
-	struct device *dev = tp_data->dev;
-	enum cdns_torrent_ssc_mode ssc;
-	struct tp_reg_base *reg_base;
-	u32 num_regs, num_protocols, protocol;
-	u32 num_pcie_links = 0;
-
-	num_protocols = hweight32(tp_data->protocol_bitmask);
-	/* Maximum 2 protocols are supported */
-	if (num_protocols > 2) {
-		dev_err(dev, "at most 2 protocols are supported\n");
-		return -EINVAL;
-	}
-
-	/**
-	 * Get PHY types directly from subnodes if only 2 subnodes exist.
-	 * It is possible for phy_t1 to be the same as phy_t2 for special
-	 * configurations such as PCIe Multilink.
-	 */
-	if (tp_data->nb_links == 2) {
-		phy_t1 = tp_data->links[0].phy_type;
-		phy_t2 = tp_data->links[1].phy_type;
-	} else {
-		/**
-		 * Both PHY types / protocols should be unique.
-		 * If they are the same, it should be expressed with either
-		 * a) Single-Link (1 Sub-node) - handled via PHY APIs
-		 * OR
-		 * b) Double-Link (2 Sub-nodes) - handled above
-		 */
-		if (num_protocols != 2) {
-			dev_err(dev, "incorrect representation of link\n");
-			return -EINVAL;
-		}
-
-		phy_t1 = fns(tp_data->protocol_bitmask, 0);
-		phy_t2 = fns(tp_data->protocol_bitmask, 1);
-
-		/*
-		 * PCIe Multilink configuration can be supported along with a
-		 * non-PCIe protocol. The existing limitation associated with
-		 * the standalone PCIe Multilink configuration still remains,
-		 * implying that there can be only two links (subnodes) of the
-		 * PHY type PCIe which constitute the PCIe Multilink.
-		 *
-		 * Such configurations are handled by introducing a new protocol
-		 * namely TYPE_PCIE_ML. Both of the PCIe links which have the
-		 * protocol as TYPE_PCIE shall be treated as though the protocol
-		 * corresponding to them is TYPE_PCIE_ML only for the sake of
-		 * configuring the SERDES.
-		 *
-		 * PCIe Multilink configuration can be identified by checking if
-		 * there are exactly two links with phy_type set to TYPE_PCIE.
-		 * phy_t1 and phy_t2 are modified in such cases to support the
-		 * PCIe Multilink configuration with a non-PCIe protocol.
-		 */
-		for (node = 0; node < tp_data->nb_links; node++) {
-			if (tp_data->links[node].phy_type == TYPE_PCIE)
-				num_pcie_links++;
-		}
-
-		if (num_pcie_links > 2) {
-			dev_err(dev, "cannot support PCIe Multilink with %u PCIe links\n",
-				num_pcie_links);
-			return -EINVAL;
-		} else if (num_pcie_links == 2) {
-			phy_t1 = TYPE_PCIE_ML;
-			for (node = 0; node < tp_data->nb_links; node++) {
-				if (tp_data->links[node].phy_type == TYPE_PCIE) {
-					tp_data->links[node].phy_type = TYPE_PCIE_ML;
-					continue;
-				}
-				phy_t2 = tp_data->links[node].phy_type;
-			}
-		}
-	}
-
-	/**
-	 * Configure all links with the protocol phy_t1 first followed by
-	 * configuring all links with the protocol phy_t2.
-	 *
-	 * When phy_t1 = phy_t2, it is a single protocol and configuration
-	 * is performed with a single iteration of the protocol and multiple
-	 * iterations over the sub-nodes (links).
-	 *
-	 * When phy_t1 != phy_t2, there are two protocols and configuration
-	 * is performed by iterating over all sub-nodes matching the first
-	 * protocol and configuring them first, followed by iterating over
-	 * all sub-nodes matching the second protocol and configuring them
-	 * next.
-	 */
-	for (protocol = 0; protocol < num_protocols; protocol++) {
-		/**
-		 * For the case where num_protocols is 1,
-		 * phy_t1 = phy_t2 and the swap is unnecessary.
-		 *
-		 * Swapping phy_t1 and phy_t2 is only required when the
-		 * number of protocols is 2 and there are 2 or more links.
-		 */
-		if (protocol == 1) {
-			/**
-			 * If first protocol with phy_t1 is configured, then
-			 * configure the PHY for second protocol with phy_t2.
-			 * Get the array values as [phy_t2][phy_t1][ssc].
-			 */
-			swap(phy_t1, phy_t2);
-			swap(ref_clk, ref_clk1);
-		}
-
-		for (node = 0; node < tp_data->nb_links; node++) {
-			if (tp_data->links[node].phy_type != phy_t1)
-				continue;
-
-			mlane = tp_data->links[node].mlane;
-			ssc = tp_data->links[node].ssc_mode;
-			num_lanes = tp_data->links[node].max_lanes;
-
-			/**
-			 * PHY configuration specific registers:
-			 * link_cmn_vals depend on combination of PHY types being
-			 * configured and are common for both PHY types, so array
-			 * values should be same for [phy_t1][phy_t2][ssc] and
-			 * [phy_t2][phy_t1][ssc].
-			 * xcvr_diag_vals also depend on combination of PHY types
-			 * being configured, but these can be different for particular
-			 * PHY type and are per lane.
-			 */
-			link_cmn_vals = cdns_torrent_get_tbl_vals(&init_data->link_cmn_vals_tbl,
-								  CLK_ANY, CLK_ANY,
-								  phy_t1, phy_t2, ANY_SSC);
-			if (link_cmn_vals) {
-				reg_pairs = link_cmn_vals->reg_pairs;
-				num_regs = link_cmn_vals->num_regs;
-				reg_base = &tp_data->reg_common_cdb;
-
-				/**
-				 * First array value in link_cmn_vals must be of
-				 * PHY_PLL_CFG register
-				 */
-				tp_reg_field_write(&tp_data->phy_pll_cfg, reg_pairs[0].val);
-
-				for (i = 1; i < num_regs; i++)
-					tp_reg_write(reg_base, reg_pairs[i].off,
-						     reg_pairs[i].val);
-			}
-
-			xcvr_diag_vals = cdns_torrent_get_tbl_vals(&init_data->xcvr_diag_vals_tbl,
-								   CLK_ANY, CLK_ANY,
-								   phy_t1, phy_t2, ANY_SSC);
-			if (xcvr_diag_vals) {
-				reg_pairs = xcvr_diag_vals->reg_pairs;
-				num_regs = xcvr_diag_vals->num_regs;
-				for (i = 0; i < num_lanes; i++) {
-					reg_base = &tp_data->reg_tx_lane_cdb[i + mlane];
-					for (j = 0; j < num_regs; j++)
-						tp_reg_write(reg_base, reg_pairs[j].off,
-							     reg_pairs[j].val);
-				}
-			}
-
-			/* PHY PCS common registers configurations */
-			pcs_cmn_vals = cdns_torrent_get_tbl_vals(&init_data->pcs_cmn_vals_tbl,
-								 CLK_ANY, CLK_ANY,
-								 phy_t1, phy_t2, ANY_SSC);
-			if (pcs_cmn_vals) {
-				reg_pairs = pcs_cmn_vals->reg_pairs;
-				num_regs = pcs_cmn_vals->num_regs;
-				reg_base = &tp_data->reg_phy_pcs_common_cdb;
-				for (i = 0; i < num_regs; i++)
-					tp_reg_write(reg_base, reg_pairs[i].off,
-						     reg_pairs[i].val);
-			}
-
-			/* PHY PMA common registers configurations */
-			phy_pma_cmn_vals =
-				cdns_torrent_get_tbl_vals(&init_data->phy_pma_cmn_vals_tbl,
-							  CLK_ANY, CLK_ANY, phy_t1, phy_t2,
-							  ANY_SSC);
-			if (phy_pma_cmn_vals) {
-				reg_pairs = phy_pma_cmn_vals->reg_pairs;
-				num_regs = phy_pma_cmn_vals->num_regs;
-				reg_base = &tp_data->reg_phy_pma_common_cdb;
-				for (i = 0; i < num_regs; i++)
-					tp_reg_write(reg_base, reg_pairs[i].off,
-						     reg_pairs[i].val);
-			}
-
-			/* PMA common registers configurations */
-			cmn_vals = cdns_torrent_get_tbl_vals(&init_data->cmn_vals_tbl,
-							     ref_clk, ref_clk1,
-							     phy_t1, phy_t2, ssc);
-			if (cmn_vals) {
-				reg_pairs = cmn_vals->reg_pairs;
-				num_regs = cmn_vals->num_regs;
-				reg_base = &tp_data->reg_common_cdb;
-				for (i = 0; i < num_regs; i++)
-					tp_reg_write(reg_base, reg_pairs[i].off,
-						     reg_pairs[i].val);
-			}
-
-			/* PMA TX lane registers configurations */
-			tx_ln_vals = cdns_torrent_get_tbl_vals(&init_data->tx_ln_vals_tbl,
-							       ref_clk, ref_clk1,
-							       phy_t1, phy_t2, ssc);
-			if (tx_ln_vals) {
-				reg_pairs = tx_ln_vals->reg_pairs;
-				num_regs = tx_ln_vals->num_regs;
-				for (i = 0; i < num_lanes; i++) {
-					reg_base = &tp_data->reg_tx_lane_cdb[i + mlane];
-					for (j = 0; j < num_regs; j++)
-						tp_reg_write(reg_base, reg_pairs[j].off,
-							     reg_pairs[j].val);
-				}
-			}
-
-			/* PMA RX lane registers configurations */
-			rx_ln_vals = cdns_torrent_get_tbl_vals(&init_data->rx_ln_vals_tbl,
-							       ref_clk, ref_clk1,
-							       phy_t1, phy_t2, ssc);
-			if (rx_ln_vals) {
-				reg_pairs = rx_ln_vals->reg_pairs;
-				num_regs = rx_ln_vals->num_regs;
-				for (i = 0; i < num_lanes; i++) {
-					reg_base = &tp_data->reg_rx_lane_cdb[i + mlane];
-					for (j = 0; j < num_regs; j++)
-						tp_reg_write(reg_base, reg_pairs[j].off,
-							     reg_pairs[j].val);
-				}
-			}
-
-			if (phy_t1 == TYPE_DP) {
-				ret = cdns_torrent_dp_get_pll(tp_data, phy_t2);
-				if (ret)
-					return ret;
-			}
-		}
-	}
-
-	/* Restore TYPE_PCIE_ML to TYPE_PCIE to be compatible with suspend-resume */
-	for (node = 0; node < tp_data->nb_links; node++)
-		if (tp_data->links[node].phy_type == TYPE_PCIE_ML)
-			tp_data->links[node].phy_type = TYPE_PCIE;
-
-	return 0;
-}
-
-static int tp_configure_links(struct tp_data *tp_data)
-{
-	int ret;
-
-	if (tp_data->nb_links > 1)
-		ret = cdns_torrent_phy_configure_multilink(tp_data);
-	else
-		ret = tp_configure_single_link(tp_data, &tp_data->links[0]);
-
-	if (ret)
-		return ret;
-
-	/*
-	 * PHY PMA registers configuration functions
-	 * Initialize PHY with max supported link rate, with configured SSC from device tree.
-	 */
-	for (u8 i = 0; i < tp_data->nb_links; ++i) {
-		struct tp_link *link = &tp_data->links[i];
-
-		if (link->phy_type == TYPE_DP)
-			tp_dp_update_pll_freq(tp_data, link);
-	}
-
-	return 0;
-}
-
 static int tp_clk_register(struct tp_data *tp_data)
 {
 	struct device *dev = tp_data->dev;
@@ -2577,8 +4556,56 @@ static int tp_of_get_clk(struct tp_data *tp_data)
 	return 0;
 }
 
+static bool tp_is_ref_freq_supported(enum tp_std_type std_type, unsigned long ref_clk_hz)
+{
+	static const u32 freq_set1[] = { 19200000, 20000000, 24000000,	25000000,  26000000,
+					 27000000, 60000000, 100000000, 156250000, 0 };
+
+	static const u32 freq_set2[] = { 19200000, 20000000,  24000000,	 25000000, 26000000,
+					 27000000, 100000000, 156250000, 0 };
+
+	static const u32 freq_set3[] = { 19200000,  20000000,  24000000, 25000000,
+					 26000000,  27000000,  60000000, 100000000,
+					 125000000, 156250000, 0 };
+
+	static const u32 freq_set4[] = { 19200000,  20000000,  24000000, 25000000,
+					 26000000,  27000000,  37500000, 75000000,
+					 100000000, 150000000, 0 };
+
+	const u32 *freq_list;
+
+	switch (std_type) {
+	case STD_TYPE_PCIE:
+	case STD_TYPE_USXGMII:
+		freq_list = freq_set1;
+		break;
+
+	case STD_TYPE_USB_TXRX:
+	case STD_TYPE_DP:
+	case STD_TYPE_XAUI:
+		freq_list = freq_set2;
+		break;
+
+	case STD_TYPE_SGMII:
+		freq_list = freq_set3;
+		break;
+
+	case STD_TYPE_SATA:
+		freq_list = freq_set4;
+		break;
+	default:
+		return false;
+	}
+
+	for (const u32 *p_freq = freq_list; *p_freq; ++p_freq) {
+		if (ref_clk_hz == *p_freq)
+			return true;
+	}
+	return false;
+}
+
 static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *clk, const char *name,
-			   enum cdns_torrent_ref_clk *p_ref_clk_rate)
+			   u32 *p_ref_clk_khz)
 {
 	struct device *dev = tp_data->dev;
 	unsigned long ref_clk_rate;
@@ -2597,25 +4624,15 @@ static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *clk, const
 		goto disable_clk;
 	}
 
-	switch (ref_clk_rate) {
-	case REF_CLK_19_2MHZ:
-		*p_ref_clk_rate = CLK_19_2_MHZ;
-		break;
-	case REF_CLK_25MHZ:
-		*p_ref_clk_rate = CLK_25_MHZ;
-		break;
-	case REF_CLK_100MHZ:
-		*p_ref_clk_rate = CLK_100_MHZ;
-		break;
-	case REF_CLK_156_25MHZ:
-		*p_ref_clk_rate = CLK_156_25_MHZ;
-		break;
-	default:
-		dev_err(dev, "Invalid %s ref clock rate: %lu Hz\n", name, ref_clk_rate);
-		ret = -EINVAL;
-		goto disable_clk;
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		if (!tp_is_ref_freq_supported(tp_data->links[i].type, ref_clk_rate)) {
+			dev_err(dev, "Invalid %s ref clock rate: %lu Hz\n", name, ref_clk_rate);
+			ret = -EINVAL;
+			goto disable_clk;
+		}
 	}
 
+	*p_ref_clk_khz = ref_clk_rate / 1000U;
 	return 0;
 
 disable_clk:
@@ -2625,33 +4642,33 @@ static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *clk, const
 
 static int tp_ref_clks_init(struct tp_data *tp_data, bool *changed)
 {
-	enum cdns_torrent_ref_clk ref_clk_rate;
+	u32 ref_clk_khz;
 	int ret;
 
 	if (tp_data->ref_clks_initialized)
 		return 0;
 
-	ret = tp_ref_clk_init(tp_data, tp_data->clk, "main", &ref_clk_rate);
+	ret = tp_ref_clk_init(tp_data, tp_data->clk, "main", &ref_clk_khz);
 	if (ret)
 		return ret;
 
-	if (ref_clk_rate != tp_data->ref_clk_rate) {
-		tp_data->ref_clk_rate = ref_clk_rate;
+	if (ref_clk_khz != tp_data->ref_clk_khz) {
+		tp_data->ref_clk_khz = ref_clk_khz;
 		*changed = true;
 	}
 
 	if (!tp_data->clk1) {
-		ref_clk_rate = tp_data->ref_clk_rate;
+		ref_clk_khz = tp_data->ref_clk_khz;
 	} else {
-		ret = tp_ref_clk_init(tp_data, tp_data->clk1, "PLL1", &ref_clk_rate);
+		ret = tp_ref_clk_init(tp_data, tp_data->clk1, "PLL1", &ref_clk_khz);
 		if (ret) {
 			clk_disable_unprepare(tp_data->clk);
 			return ret;
 		}
 	}
 
-	if (ref_clk_rate != tp_data->ref_clk1_rate) {
-		tp_data->ref_clk1_rate = ref_clk_rate;
+	if (ref_clk_khz != tp_data->ref_clk1_khz) {
+		tp_data->ref_clk1_khz = ref_clk_khz;
 		*changed = true;
 	}
 
@@ -2668,6 +4685,90 @@ static void tp_ref_clks_uninit(struct tp_data *tp_data)
 	}
 }
 
+static int tp_read_techno_revision(struct tp_data *tp_data)
+{
+	struct tp_reg_base *reg_base = &tp_data->reg_common_cdb;
+	u16 techno_node;
+	u16 techno_mfg;
+
+	if (tp_reg_read(reg_base, CMN_PID_TYPE) != 0x7364)
+		return -ENODEV;
+
+	switch (tp_reg_read(reg_base, CMN_PID_REV)) {
+	case 0x100:
+		tp_data->rev = REV_R100;
+		break;
+	case 0x110:
+		tp_data->rev = REV_R110;
+		break;
+	case 0x120:
+		tp_data->rev = REV_R120;
+		break;
+	case 0x130:
+		tp_data->rev = REV_R130;
+		break;
+	case 0x140:
+		tp_data->rev = REV_R140;
+		break;
+	case 0x150:
+		tp_data->rev = REV_R150;
+		break;
+	case 0x200:
+		tp_data->rev = REV_R200;
+		break;
+	case 0x210:
+		tp_data->rev = REV_R210;
+		break;
+	case 0x220:
+		tp_data->rev = REV_R220;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	techno_mfg = tp_reg_read(reg_base, CMN_PID_MFG);
+	techno_node = tp_reg_read(reg_base, CMN_PID_NODE);
+
+	if (techno_mfg == 't') {
+		u16 product_num = tp_reg_read(reg_base, CMN_PID_NUM);
+
+		switch (techno_node) {
+		case 0x16:
+			tp_data->tech_tag = (product_num == 0x0805) ?
+				TECH_TSMC_16_0805 : TECH_TSMC_16;
+			break;
+		case 0x12:
+			tp_data->tech_tag = TECH_TSMC_12;
+			break;
+		case 0x07:
+			tp_data->tech_tag = TECH_TSMC_7;
+			break;
+		case 0x05:
+			tp_data->tech_tag = TECH_TSMC_5;
+			break;
+		default:
+			return -EINVAL;
+		}
+	} else if (techno_mfg == 's') {
+		switch (techno_node) {
+		case 0x07:
+			tp_data->tech_tag = TECH_SS_7;
+			break;
+		case 0x05:
+			tp_data->tech_tag = TECH_SS_5;
+			break;
+		default:
+			return -EINVAL;
+		}
+	} else {
+		return -EINVAL;
+	}
+
+	dev_dbg(tp_data->dev, "Revision: %s, tech: %s\n", tp_get_revision_desc(tp_data->rev),
+		tp_get_tech_desc(tp_data->tech_tag));
+	return 0;
+}
+
 static int tp_set_used_lanes(struct tp_data *tp_data, u32 mlane, u32 num_lanes)
 {
 	u8 mask_available_lanes;
@@ -2693,17 +4794,30 @@ static int tp_set_used_lanes(struct tp_data *tp_data, u32 mlane, u32 num_lanes)
 	return -EINVAL;
 }
 
+static bool tp_link_can_share_std(const struct tp_standard *std, enum tp_std_type std_type,
+				  u32 std_flags)
+{
+	if (std_type == STD_TYPE_DP || std_type == STD_TYPE_XAUI)
+		return false;
+
+	return (std->type == std_type) && (std->flags == std_flags);
+}
+
 static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_node *child)
 {
-	enum cdns_torrent_phy_type std_type = TYPE_NONE;
+	enum tp_std_type std_type = STD_TYPE_NONE;
+	struct tp_standard *standard = NULL;
 	u32 ssc_mode = CDNS_SERDES_NO_SSC;
 	u32 num_lanes = DEFAULT_NUM_LANES;
 	struct device *dev = tp_data->dev;
 	struct tp_link *link = NULL;
 	struct reset_control *lnk_rst;
+	u32 link_flags = STD_FLAG_NONE;
+	u32 std_flags = STD_FLAG_NONE;
 	u32 phy_type = PHY_NONE;
 	int ret = -EINVAL;
 	struct phy *gphy;
+	u8 std_idx = 0;
 	u32 mlane = 0;
 
 	/* First check the master lane and the number of lanes */
@@ -2729,31 +4843,67 @@ static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_nod
 
 	switch (phy_type) {
 	case PHY_TYPE_PCIE:
-		std_type = TYPE_PCIE;
+		std_type = STD_TYPE_PCIE;
+		break;
+	case PHY_TYPE_USB3:
+		std_type = STD_TYPE_USB_TXRX;
 		break;
 	case PHY_TYPE_DP:
-		std_type = TYPE_DP;
+		std_type = STD_TYPE_DP;
+		break;
+	case PHY_TYPE_XAUI:
+		std_type = STD_TYPE_XAUI;
 		break;
 	case PHY_TYPE_SGMII:
-		std_type = TYPE_SGMII;
+		std_type = STD_TYPE_SGMII;
 		break;
 	case PHY_TYPE_QSGMII:
-		std_type = TYPE_QSGMII;
+		std_type = STD_TYPE_SGMII;
+		link_flags = STD_FLAG_QSGMII;
 		break;
-	case PHY_TYPE_USB3:
-		std_type = TYPE_USB;
+	case PHY_TYPE_SATA:
+		std_type = STD_TYPE_SATA;
 		break;
 	case PHY_TYPE_USXGMII:
-		std_type = TYPE_USXGMII;
-		break;
-	case PHY_TYPE_XAUI:
-		std_type = TYPE_XAUI;
+		std_type = STD_TYPE_USXGMII;
 		break;
 	default:
 		dev_err(dev, "Unsupported protocol: %u\n", phy_type);
 		return -EINVAL;
 	}
 
+	link_flags |= std_flags;
+
+	/* Find associated standard */
+	for (u8 i = 0; i < MAX_NUM_STANDARDS; ++i) {
+		struct tp_standard *std = &tp_data->standards[i];
+
+		if (std->type == STD_TYPE_NONE) {
+			std->type = std_type;
+			std->flags = std_flags;
+			std->ssc_mode = ssc_mode;
+			standard = std;
+			std_idx = i;
+			break;
+
+		} else if (tp_link_can_share_std(std, std_type, std_flags)) {
+			standard = std;
+			std_idx = i;
+			break;
+		}
+	}
+
+	if (!standard) {
+		dev_err(dev, "%s: Cannot declare more than 2 standards.\n", child->full_name);
+		return -EINVAL;
+	}
+
+	if (standard->ssc_mode != ssc_mode) {
+		dev_err(dev, "%s: PHY sharing the same standard must share the same SSC.\n",
+			child->full_name);
+		return -EINVAL;
+	}
+
 	if (tp_data->nb_links >= MAX_NUM_LANES)
 		return -EINVAL;
 
@@ -2767,9 +4917,10 @@ static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_nod
 		return PTR_ERR(lnk_rst);
 	}
 
-	link->ssc_mode = ssc_mode;
 	link->lnk_rst = lnk_rst;
-	link->phy_type = std_type;
+	link->type = std_type;
+	link->flags = link_flags;
+	link->std_idx = std_idx;
 	link->mlane = mlane;
 	link->num_lanes = num_lanes;
 	link->max_lanes = num_lanes;
@@ -2793,7 +4944,7 @@ static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_nod
 		}
 
 		of_property_read_u32(child, "cdns,max-bit-rate", &max_bit_rate);
-		if (!tp_dp_is_valid_bit_rate(max_bit_rate)) {
+		if (tp_dp_pll_freq_from_bit_rate(max_bit_rate) == 0) {
 			dev_err(dev, "unsupported max bit rate: %u Mbps\n", max_bit_rate);
 			return -EINVAL;
 		}
@@ -2806,17 +4957,133 @@ static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_nod
 
 	link->phy = gphy;
 	phy_set_drvdata(gphy, link);
-	tp_data->protocol_bitmask |= BIT(std_type);
 
 	return 0;
 }
 
+static void tp_check_multiple_pcie_links(struct tp_data *tp_data)
+{
+	struct tp_standard *std = NULL;
+	u32 num_pcie_links = 0;
+
+	/*
+	 * Check whether PCIe exists in one of the two standards. It should be the first one,
+	 * but the DTS PHY nodes may be declared in the opposite order.
+	 */
+	for (u32 i = 0; i < MAX_NUM_STANDARDS; ++i) {
+		struct tp_standard *p_std = &tp_data->standards[i];
+
+		if (p_std->type == STD_TYPE_PCIE) {
+			std = p_std;
+			break;
+		}
+	}
+
+	if (!std)
+		return;
+
+	/* Count the number of links with PCIe protocol. */
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		if (tp_data->links[i].type == STD_TYPE_PCIE)
+			num_pcie_links++;
+	}
+
+	/*
+	 * PCIe Multilink configuration can be supported along with a non-PCIe protocol.
+	 * Such configurations are handled by adding a flag named STD_FLAG_PCIE_ML
+	 */
+	if (num_pcie_links > 1)
+		std->flags |= STD_FLAG_PCIE_ML;
+}
+
+static bool tp_find_link_cfg_is_same_std(const struct tp_standard *std, u32 std_id)
+{
+	u32 cfg_flags = STD_FLAGS_FROM_ID(std_id);
+	enum tp_std_type cfg_std_type = STD_TYPE_FROM_ID(std_id);
+
+	return (std->type == cfg_std_type) &&
+	       ((std->flags & STD_FLAG_FIND_CFG_MASK) == (cfg_flags & STD_FLAG_FIND_CFG_MASK));
+}
+
+static const struct tp_link_cfg *tp_find_link_cfg_from_standards(const struct tp_standard *std0,
+								 const struct tp_standard *std1)
+{
+	for (u32 i = 0; i < ARRAY_SIZE(tp_link_cfgs); ++i) {
+		const struct tp_link_cfg *link_cfg = &tp_link_cfgs[i];
+
+		if (tp_find_link_cfg_is_same_std(std0, link_cfg->std0) &&
+		    tp_find_link_cfg_is_same_std(std1, link_cfg->std1))
+			return link_cfg;
+	}
+
+	return NULL;
+}
+
+static int tp_find_link_cfg(struct tp_data *tp_data)
+{
+	const struct tp_link_cfg *link_cfg;
+	struct device *dev = tp_data->dev;
+	struct tp_standard *std0 = &tp_data->standards[0];
+	struct tp_standard *std1 = &tp_data->standards[1];
+
+	/* Verify the validity of standard index in links */
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+
+		if (WARN_ON(link->std_idx >= MAX_NUM_STANDARDS))
+			return -EINVAL;
+	}
+
+	link_cfg = tp_find_link_cfg_from_standards(std0, std1);
+	if (!link_cfg) {
+		link_cfg = tp_find_link_cfg_from_standards(std1, std0);
+		if (link_cfg) {
+			/* Swap the 2 standards */
+			swap(tp_data->standards[0], tp_data->standards[1]);
+
+			for (u8 i = 0; i < tp_data->nb_links; ++i)
+				tp_data->links[i].std_idx ^= 1;
+		}
+
+		/*
+		 * When both subnodes are used and `pll1_refclk` is provided, the user may
+		 * expect the second DT PHY node to be fed by the PLL1 reference clock.
+		 * Swapping the standards assigns pll1_refclk to the first node instead, so
+		 * log which link is actually using it to avoid any confusion.
+		 */
+		if (link_cfg && tp_data->clk1) {
+			dev_info(dev, "pll1_refclk is used by the %s link\n",
+				 tp_get_std_name(std1->type, std1->flags));
+		}
+	}
+
+	if (!link_cfg) {
+		dev_err(dev, "configuration with %s and %s is not supported\n",
+			tp_get_std_name(std0->type, std0->flags),
+			tp_get_std_name(std1->type, std1->flags));
+		return -EINVAL;
+	}
+
+	/* Add flags from link configuration */
+	std0->flags |= STD_FLAGS_FROM_ID(link_cfg->std0);
+	std1->flags |= STD_FLAGS_FROM_ID(link_cfg->std1);
+
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		struct tp_link *link = &tp_data->links[i];
+
+		link->flags |= tp_data->standards[link->std_idx].flags;
+	}
+
+	tp_data->link_cfg = link_cfg;
+	return 0;
+}
+
 static int tp_dp_reg_base_init(struct platform_device *pdev, struct tp_data *tp_data)
 {
 	bool has_dp = false;
 
 	for (u8 i = 0; i < tp_data->nb_links; ++i) {
-		if (tp_data->links[i].phy_type == TYPE_DP) {
+		if (tp_data->links[i].type == STD_TYPE_DP) {
 			has_dp = true;
 			break;
 		}
@@ -2847,14 +5114,14 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	struct tp_data *tp_data;
 	struct device *dev = &pdev->dev;
 	struct phy_provider *phy_provider;
-	const struct cdns_torrent_data *data;
+	const struct tp_init_data *init_data;
 	struct device_node *child = NULL;
 	bool already_configured;
 	int ret;
 
 	/* Get init data for this PHY */
-	data = of_device_get_match_data(dev);
-	if (!data)
+	init_data = of_device_get_match_data(dev);
+	if (!init_data)
 		return -EINVAL;
 
 	tp_data = devm_kzalloc_obj(dev, *tp_data);
@@ -2864,8 +5131,7 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, tp_data);
 	mutex_init(&tp_data->lock);
 	tp_data->dev = dev;
-	tp_data->init_data = data;
-	tp_data->protocol_bitmask = 0;
+	tp_data->init_data = init_data;
 
 	tp_data->sd_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(tp_data->sd_base))
@@ -2917,6 +5183,16 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
+	ret = tp_read_techno_revision(tp_data);
+	if (ret)
+		goto cleanup;
+
+	tp_check_multiple_pcie_links(tp_data);
+
+	ret = tp_find_link_cfg(tp_data);
+	if (ret)
+		goto cleanup;
+
 	already_configured = tp_is_already_configured(tp_data);
 	if (!already_configured) {
 		bool ref_clk_changed = false;
@@ -2952,15 +5228,12 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 		goto cleanup;
 	}
 
-	if (tp_data->nb_links > 1)
-		dev_dbg(dev, "Multi link configuration:\n");
-	else
-		dev_dbg(dev, "Single link configuration:\n");
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		const struct tp_link *link = &tp_data->links[i];
+		const char *name = tp_get_std_name(link->type, link->flags);
 
-	for (u8 i = 0; i < tp_data->nb_links; i++)
-		dev_dbg(dev, "%s (%d lanes)",
-			cdns_torrent_get_phy_type(tp_data->links[i].phy_type),
-			tp_data->links[i].max_lanes);
+		dev_dbg(dev, "- %s (%d lanes)", name, link->max_lanes);
+	}
 
 	return 0;
 
@@ -2989,152 +5262,6 @@ static void cdns_torrent_phy_remove(struct platform_device *pdev)
 	tp_ref_clks_uninit(tp_data);
 }
 
-/* Multilink PCIe and USB Same SSC link configuration */
-static const struct cdns_reg_pairs ml_pcie_usb_link_cmn_regs[] = {
-	{0x0002, PHY_PLL_CFG},
-	{0x8600, CMN_PDIAG_PLL0_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs ml_pcie_usb_xcvr_diag_ln_regs[] = {
-	{0x0100, XCVR_DIAG_HSCLK_SEL},
-	{0x0013, XCVR_DIAG_HSCLK_DIV},
-	{0x0812, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs usb_ml_pcie_xcvr_diag_ln_regs[] = {
-	{0x0041, XCVR_DIAG_PLLDRC_CTRL},
-};
-
-static const struct cdns_torrent_vals ml_pcie_usb_link_cmn_vals = {
-	.reg_pairs = ml_pcie_usb_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(ml_pcie_usb_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals ml_pcie_usb_xcvr_diag_ln_vals = {
-	.reg_pairs = ml_pcie_usb_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(ml_pcie_usb_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals usb_ml_pcie_xcvr_diag_ln_vals = {
-	.reg_pairs = usb_ml_pcie_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(usb_ml_pcie_xcvr_diag_ln_regs),
-};
-
-/* Multi link PCIe configuration */
-static const struct cdns_reg_pairs ml_pcie_link_cmn_regs[] = {
-	{0x0002, PHY_PLL_CFG},
-	{0x0601, CMN_PDIAG_PLL0_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs ml_pcie_xcvr_diag_ln_regs[] = {
-	{0x0100, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0812, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals ml_pcie_link_cmn_vals = {
-	.reg_pairs = ml_pcie_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(ml_pcie_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals ml_pcie_xcvr_diag_ln_vals = {
-	.reg_pairs = ml_pcie_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(ml_pcie_xcvr_diag_ln_regs),
-};
-
-/* Multi link PCIe, 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs ml_pcie_100_no_ssc_cmn_regs[] = {
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL}
-};
-
-static const struct cdns_reg_pairs ml_pcie_100_no_ssc_rx_ln_regs[] = {
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x0008, RX_REE_PEAK_UTHR},
-	{0x018E, RX_CDRLF_CNFG},
-	{0x2E33, RX_CDRLF_CNFG2},
-	{0x0001, RX_DIAG_ACYA},
-	{0x0C21, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0002, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0005, RX_DIAG_REE_DAC_CTRL}
-};
-
-static const struct cdns_torrent_vals ml_pcie_100_no_ssc_cmn_vals = {
-	.reg_pairs = ml_pcie_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(ml_pcie_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals ml_pcie_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = ml_pcie_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(ml_pcie_100_no_ssc_rx_ln_regs),
-};
-
-/* Multi link PCIe, 100 MHz Ref clk, internal SSC */
-static const struct cdns_reg_pairs ml_pcie_100_int_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0064, CMN_PLL0_INTDIV_M0},
-	{0x0050, CMN_PLL1_INTDIV_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M0},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x0044, CMN_PLL0_HIGH_THR_M0},
-	{0x0036, CMN_PLL1_HIGH_THR_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M0},
-	{0x0002, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M0},
-	{0x0001, CMN_PLL1_SS_CTRL1_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M0},
-	{0x011B, CMN_PLL1_SS_CTRL2_M0},
-	{0x006E, CMN_PLL0_SS_CTRL3_M0},
-	{0x0058, CMN_PLL1_SS_CTRL3_M0},
-	{0x000E, CMN_PLL0_SS_CTRL4_M0},
-	{0x0012, CMN_PLL1_SS_CTRL4_M0},
-	{0x0C5E, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0C5E, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0C56, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0C56, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL},
-	{0x00C7, CMN_PLL0_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x0005, CMN_PLL0_LOCK_PLLCNT_THR},
-	{0x0005, CMN_PLL1_LOCK_PLLCNT_THR}
-};
-
-static const struct cdns_torrent_vals ml_pcie_100_int_ssc_cmn_vals = {
-	.reg_pairs = ml_pcie_100_int_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(ml_pcie_100_int_ssc_cmn_regs),
-};
-
-/* SGMII and QSGMII link configuration */
-static const struct cdns_reg_pairs sgmii_qsgmii_link_cmn_regs[] = {
-	{0x0002, PHY_PLL_CFG}
-};
-
-static const struct cdns_reg_pairs sgmii_qsgmii_xcvr_diag_ln_regs[] = {
-	{0x0003, XCVR_DIAG_HSCLK_DIV},
-	{0x0113, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals sgmii_qsgmii_link_cmn_vals = {
-	.reg_pairs = sgmii_qsgmii_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(sgmii_qsgmii_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sgmii_qsgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = sgmii_qsgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sgmii_qsgmii_xcvr_diag_ln_regs),
-};
-
 /* ***************************************************************************
  * Power management operations, per-IP init data and the platform
  * driver registration.
@@ -3292,2439 +5419,18 @@ static int tp_resume_noirq(struct device *dev)
 static DEFINE_NOIRQ_DEV_PM_OPS(cdns_torrent_phy_pm_ops,
 			       tp_suspend_noirq, tp_resume_noirq);
 
-/* PCIe and XAUI link configuration */
-static const struct cdns_reg_pairs pcie_xaui_link_cmn_regs[] = {
-	{0x0003, PHY_PLL_CFG},
-	{0x0600, CMN_PDIAG_PLL1_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs xaui_pcie_xcvr_diag_ln_regs[] = {
-	{0x0011, XCVR_DIAG_HSCLK_SEL},
-	{0x0089, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals pcie_xaui_link_cmn_vals = {
-	.reg_pairs = pcie_xaui_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(pcie_xaui_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals xaui_pcie_xcvr_diag_ln_vals = {
-	.reg_pairs = xaui_pcie_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(xaui_pcie_xcvr_diag_ln_regs),
-};
-
-/* XAUI 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs xaui_100_no_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0B17, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0E01, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0D05, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x003E, CMN_PLL1_INTDIV_M0},
-	{0x8000, CMN_PLL1_FRACDIVL_M0},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x002A, CMN_PLL1_HIGH_THR_M0},
-	{0x3102, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_reg_pairs xaui_100_no_ssc_tx_ln_regs[] = {
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3 },
-	{0x0000, TX_TXCC_CPOST_MULT_00}
-};
-
-static const struct cdns_reg_pairs ti_xaui_100_no_ssc_tx_ln_regs[] = {
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3 },
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x4000, XCVR_DIAG_RXCLK_CTRL}
-};
-
-static const struct cdns_reg_pairs xaui_100_no_ssc_rx_ln_regs[] = {
-	{0x091D, RX_PSC_A0},
-	{0x0900, RX_PSC_A2},
-	{0x0100, RX_PSC_A3},
-	{0x03C7, RX_REE_GCSM1_EQENM_PH1},
-	{0x01C7, RX_REE_GCSM1_EQENM_PH2},
-	{0x0000, RX_DIAG_DFE_CTRL},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x0098, RX_DIAG_NQST_CTRL},
-	{0x0C01, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0000, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0000, RX_DIAG_PI_CAP},
-	{0x0031, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG},
-};
-
-static const struct cdns_torrent_vals xaui_100_no_ssc_cmn_vals = {
-	.reg_pairs = xaui_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(xaui_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals xaui_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = xaui_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(xaui_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals ti_xaui_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = ti_xaui_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(ti_xaui_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals xaui_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = xaui_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(xaui_100_no_ssc_rx_ln_regs),
-};
-
-/* USB and DP link configuration */
-static const struct cdns_reg_pairs usb_dp_link_cmn_regs[] = {
-	{0x0002, PHY_PLL_CFG},
-	{0x8600, CMN_PDIAG_PLL0_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs usb_dp_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0041, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs dp_usb_xcvr_diag_ln_regs[] = {
-	{0x0001, XCVR_DIAG_HSCLK_SEL},
-	{0x0009, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals usb_dp_link_cmn_vals = {
-	.reg_pairs = usb_dp_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(usb_dp_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals usb_dp_xcvr_diag_ln_vals = {
-	.reg_pairs = usb_dp_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(usb_dp_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals dp_usb_xcvr_diag_ln_vals = {
-	.reg_pairs = dp_usb_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(dp_usb_xcvr_diag_ln_regs),
-};
-
-/* USXGMII and SGMII/QSGMII link configuration */
-static const struct cdns_reg_pairs usxgmii_sgmii_link_cmn_regs[] = {
-	{0x0002, PHY_PLL_CFG},
-	{0x0400, CMN_PDIAG_PLL0_CLK_SEL_M0},
-	{0x0601, CMN_PDIAG_PLL1_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs usxgmii_sgmii_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0001, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs sgmii_usxgmii_xcvr_diag_ln_regs[] = {
-	{0x0111, XCVR_DIAG_HSCLK_SEL},
-	{0x0103, XCVR_DIAG_HSCLK_DIV},
-	{0x0A9B, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals usxgmii_sgmii_link_cmn_vals = {
-	.reg_pairs = usxgmii_sgmii_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(usxgmii_sgmii_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals usxgmii_sgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = usxgmii_sgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(usxgmii_sgmii_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals sgmii_usxgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = sgmii_usxgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sgmii_usxgmii_xcvr_diag_ln_regs),
-};
-
-/* Multilink USXGMII, using PLL0, 156.25 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs ml_usxgmii_pll0_156_25_no_ssc_cmn_regs[] = {
-	{0x0014, CMN_PLL0_DSM_FBH_OVRD_M0},
-	{0x0005, CMN_PLL0_DSM_FBL_OVRD_M0},
-	{0x061B, CMN_PLL0_VCOCAL_INIT_TMR},
-	{0x0019, CMN_PLL0_VCOCAL_ITER_TMR},
-	{0x1354, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x1354, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0138, CMN_PLL0_LOCK_REFCNT_START},
-	{0x0138, CMN_PLL0_LOCK_PLLCNT_START}
-};
-
-static const struct cdns_torrent_vals ml_usxgmii_pll0_156_25_no_ssc_cmn_vals = {
-	.reg_pairs = ml_usxgmii_pll0_156_25_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(ml_usxgmii_pll0_156_25_no_ssc_cmn_regs),
-};
-
-/* Multilink SGMII/QSGMII, using PLL1, 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs ml_sgmii_pll1_100_no_ssc_cmn_regs[] = {
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x001E, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x000C, CMN_PLL1_DSM_FBL_OVRD_M0},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_torrent_vals ml_sgmii_pll1_100_no_ssc_cmn_vals = {
-	.reg_pairs = ml_sgmii_pll1_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(ml_sgmii_pll1_100_no_ssc_cmn_regs),
-};
-
-/* TI J7200, Multilink USXGMII, using PLL0, 156.25 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs j7200_ml_usxgmii_pll0_156_25_no_ssc_cmn_regs[] = {
-	{0x0014, CMN_SSM_BIAS_TMR},
-	{0x0028, CMN_PLLSM0_PLLPRE_TMR},
-	{0x00A4, CMN_PLLSM0_PLLLOCK_TMR},
-	{0x0062, CMN_BGCAL_INIT_TMR},
-	{0x0062, CMN_BGCAL_ITER_TMR},
-	{0x0014, CMN_IBCAL_INIT_TMR},
-	{0x0018, CMN_TXPUCAL_INIT_TMR},
-	{0x0005, CMN_TXPUCAL_ITER_TMR},
-	{0x0018, CMN_TXPDCAL_INIT_TMR},
-	{0x0005, CMN_TXPDCAL_ITER_TMR},
-	{0x024A, CMN_RXCAL_INIT_TMR},
-	{0x0005, CMN_RXCAL_ITER_TMR},
-	{0x000B, CMN_SD_CAL_REFTIM_START},
-	{0x0132, CMN_SD_CAL_PLLCNT_START},
-	{0x0014, CMN_PLL0_DSM_FBH_OVRD_M0},
-	{0x0005, CMN_PLL0_DSM_FBL_OVRD_M0},
-	{0x061B, CMN_PLL0_VCOCAL_INIT_TMR},
-	{0x0019, CMN_PLL0_VCOCAL_ITER_TMR},
-	{0x1354, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x1354, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0138, CMN_PLL0_LOCK_REFCNT_START},
-	{0x0138, CMN_PLL0_LOCK_PLLCNT_START}
-};
-
-static const struct cdns_torrent_vals j7200_ml_usxgmii_pll0_156_25_no_ssc_cmn_vals = {
-	.reg_pairs = j7200_ml_usxgmii_pll0_156_25_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(j7200_ml_usxgmii_pll0_156_25_no_ssc_cmn_regs),
-};
-
-/* TI J7200, Multilink SGMII/QSGMII, using PLL1, 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs j7200_ml_sgmii_pll1_100_no_ssc_cmn_regs[] = {
-	{0x0028, CMN_PLLSM1_PLLPRE_TMR},
-	{0x00A4, CMN_PLLSM1_PLLLOCK_TMR},
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x001E, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x000C, CMN_PLL1_DSM_FBL_OVRD_M0},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_torrent_vals j7200_ml_sgmii_pll1_100_no_ssc_cmn_vals = {
-	.reg_pairs = j7200_ml_sgmii_pll1_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(j7200_ml_sgmii_pll1_100_no_ssc_cmn_regs),
-};
-
-/* PCIe and USXGMII link configuration */
-static const struct cdns_reg_pairs pcie_usxgmii_link_cmn_regs[] = {
-	{0x0003, PHY_PLL_CFG},
-	{0x0601, CMN_PDIAG_PLL0_CLK_SEL_M0},
-	{0x0400, CMN_PDIAG_PLL0_CLK_SEL_M1},
-	{0x0400, CMN_PDIAG_PLL1_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs pcie_usxgmii_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0012, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs usxgmii_pcie_xcvr_diag_ln_regs[] = {
-	{0x0011, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0089, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals pcie_usxgmii_link_cmn_vals = {
-	.reg_pairs = pcie_usxgmii_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(pcie_usxgmii_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals pcie_usxgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = pcie_usxgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(pcie_usxgmii_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals usxgmii_pcie_xcvr_diag_ln_vals = {
-	.reg_pairs = usxgmii_pcie_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(usxgmii_pcie_xcvr_diag_ln_regs),
-};
-
-/*
- * Multilink USXGMII, using PLL1, 156.25 MHz Ref clk, no SSC
- */
-static const struct cdns_reg_pairs ml_usxgmii_pll1_156_25_no_ssc_cmn_regs[] = {
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0014, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x0005, CMN_PLL1_DSM_FBL_OVRD_M0},
-	{0x061B, CMN_PLL1_VCOCAL_INIT_TMR},
-	{0x0019, CMN_PLL1_VCOCAL_ITER_TMR},
-	{0x1354, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x1354, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL},
-	{0x0138, CMN_PLL1_LOCK_REFCNT_START},
-	{0x0138, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_reg_pairs ml_usxgmii_156_25_no_ssc_tx_ln_regs[] = {
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3 },
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x0000, XCVR_DIAG_PSC_OVRD}
-};
-
-static const struct cdns_reg_pairs ml_usxgmii_156_25_no_ssc_rx_ln_regs[] = {
-	{0x091D, RX_PSC_A0},
-	{0x0900, RX_PSC_A2},
-	{0x0100, RX_PSC_A3},
-	{0x0030, RX_REE_SMGM_CTRL1},
-	{0x03C7, RX_REE_GCSM1_EQENM_PH1},
-	{0x01C7, RX_REE_GCSM1_EQENM_PH2},
-	{0x0000, RX_DIAG_DFE_CTRL},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x00B9, RX_DIAG_NQST_CTRL},
-	{0x0C21, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0002, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0033, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG}
-};
-
-static const struct cdns_torrent_vals ml_usxgmii_pll1_156_25_no_ssc_cmn_vals = {
-	.reg_pairs = ml_usxgmii_pll1_156_25_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(ml_usxgmii_pll1_156_25_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals ml_usxgmii_156_25_no_ssc_tx_ln_vals = {
-	.reg_pairs = ml_usxgmii_156_25_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(ml_usxgmii_156_25_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals ml_usxgmii_156_25_no_ssc_rx_ln_vals = {
-	.reg_pairs = ml_usxgmii_156_25_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(ml_usxgmii_156_25_no_ssc_rx_ln_regs),
-};
-
-/* TI USXGMII configuration: Enable cmn_refclk_rcv_out_en */
-static const struct cdns_reg_pairs ti_usxgmii_phy_pma_cmn_regs[] = {
-	{0x0040, PHY_PMA_CMN_CTRL1},
-};
-
-static const struct cdns_torrent_vals ti_usxgmii_phy_pma_cmn_vals = {
-	.reg_pairs = ti_usxgmii_phy_pma_cmn_regs,
-	.num_regs = ARRAY_SIZE(ti_usxgmii_phy_pma_cmn_regs),
-};
-
-/* Single USXGMII link configuration */
-static const struct cdns_reg_pairs sl_usxgmii_link_cmn_regs[] = {
-	{0x0000, PHY_PLL_CFG},
-	{0x0400, CMN_PDIAG_PLL0_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs sl_usxgmii_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0001, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals sl_usxgmii_link_cmn_vals = {
-	.reg_pairs = sl_usxgmii_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_usxgmii_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sl_usxgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = sl_usxgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_usxgmii_xcvr_diag_ln_regs),
-};
-
-/* Single link USXGMII, 156.25 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs sl_usxgmii_156_25_no_ssc_cmn_regs[] = {
-	{0x0014, CMN_SSM_BIAS_TMR},
-	{0x0028, CMN_PLLSM0_PLLPRE_TMR},
-	{0x00A4, CMN_PLLSM0_PLLLOCK_TMR},
-	{0x0028, CMN_PLLSM1_PLLPRE_TMR},
-	{0x00A4, CMN_PLLSM1_PLLLOCK_TMR},
-	{0x0062, CMN_BGCAL_INIT_TMR},
-	{0x0062, CMN_BGCAL_ITER_TMR},
-	{0x0014, CMN_IBCAL_INIT_TMR},
-	{0x0018, CMN_TXPUCAL_INIT_TMR},
-	{0x0005, CMN_TXPUCAL_ITER_TMR},
-	{0x0018, CMN_TXPDCAL_INIT_TMR},
-	{0x0005, CMN_TXPDCAL_ITER_TMR},
-	{0x024A, CMN_RXCAL_INIT_TMR},
-	{0x0005, CMN_RXCAL_ITER_TMR},
-	{0x000B, CMN_SD_CAL_REFTIM_START},
-	{0x0132, CMN_SD_CAL_PLLCNT_START},
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0014, CMN_PLL0_DSM_FBH_OVRD_M0},
-	{0x0014, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x0005, CMN_PLL0_DSM_FBL_OVRD_M0},
-	{0x0005, CMN_PLL1_DSM_FBL_OVRD_M0},
-	{0x061B, CMN_PLL0_VCOCAL_INIT_TMR},
-	{0x061B, CMN_PLL1_VCOCAL_INIT_TMR},
-	{0x0019, CMN_PLL0_VCOCAL_ITER_TMR},
-	{0x0019, CMN_PLL1_VCOCAL_ITER_TMR},
-	{0x1354, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x1354, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x1354, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x1354, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL},
-	{0x0138, CMN_PLL0_LOCK_REFCNT_START},
-	{0x0138, CMN_PLL1_LOCK_REFCNT_START},
-	{0x0138, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x0138, CMN_PLL1_LOCK_PLLCNT_START}
-};
-
-static const struct cdns_reg_pairs usxgmii_156_25_no_ssc_tx_ln_regs[] = {
-	{0x07A2, TX_RCVDET_ST_TMR},
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3},
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x0000, XCVR_DIAG_PSC_OVRD}
-};
-
-static const struct cdns_reg_pairs usxgmii_156_25_no_ssc_rx_ln_regs[] = {
-	{0x0014, RX_SDCAL0_INIT_TMR},
-	{0x0062, RX_SDCAL0_ITER_TMR},
-	{0x0014, RX_SDCAL1_INIT_TMR},
-	{0x0062, RX_SDCAL1_ITER_TMR},
-	{0x091D, RX_PSC_A0},
-	{0x0900, RX_PSC_A2},
-	{0x0100, RX_PSC_A3},
-	{0x0030, RX_REE_SMGM_CTRL1},
-	{0x03C7, RX_REE_GCSM1_EQENM_PH1},
-	{0x01C7, RX_REE_GCSM1_EQENM_PH2},
-	{0x0000, RX_DIAG_DFE_CTRL},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x00B9, RX_DIAG_NQST_CTRL},
-	{0x0C21, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0002, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0033, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG}
-};
-
-static const struct cdns_torrent_vals sl_usxgmii_156_25_no_ssc_cmn_vals = {
-	.reg_pairs = sl_usxgmii_156_25_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_usxgmii_156_25_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals usxgmii_156_25_no_ssc_tx_ln_vals = {
-	.reg_pairs = usxgmii_156_25_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(usxgmii_156_25_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals usxgmii_156_25_no_ssc_rx_ln_vals = {
-	.reg_pairs = usxgmii_156_25_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(usxgmii_156_25_no_ssc_rx_ln_regs),
-};
-
-/* PCIe and DP link configuration */
-static const struct cdns_reg_pairs pcie_dp_link_cmn_regs[] = {
-	{0x0003, PHY_PLL_CFG},
-	{0x0601, CMN_PDIAG_PLL0_CLK_SEL_M0},
-	{0x0400, CMN_PDIAG_PLL0_CLK_SEL_M1}
-};
-
-static const struct cdns_reg_pairs pcie_dp_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0012, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs dp_pcie_xcvr_diag_ln_regs[] = {
-	{0x0001, XCVR_DIAG_HSCLK_SEL},
-	{0x0009, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals pcie_dp_link_cmn_vals = {
-	.reg_pairs = pcie_dp_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(pcie_dp_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals pcie_dp_xcvr_diag_ln_vals = {
-	.reg_pairs = pcie_dp_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(pcie_dp_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals dp_pcie_xcvr_diag_ln_vals = {
-	.reg_pairs = dp_pcie_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(dp_pcie_xcvr_diag_ln_regs),
-};
-
-/* DP Multilink, 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs dp_100_no_ssc_cmn_regs[] = {
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_reg_pairs dp_100_no_ssc_tx_ln_regs[] = {
-	{0x00FB, TX_PSC_A0},
-	{0x04AA, TX_PSC_A2},
-	{0x04AA, TX_PSC_A3},
-	{0x000F, XCVR_DIAG_BIDI_CTRL}
-};
-
-static const struct cdns_reg_pairs dp_100_no_ssc_rx_ln_regs[] = {
-	{0x0000, RX_PSC_A0},
-	{0x0000, RX_PSC_A2},
-	{0x0000, RX_PSC_A3},
-	{0x0000, RX_PSC_CAL},
-	{0x0000, RX_REE_GCSM1_CTRL},
-	{0x0000, RX_REE_GCSM2_CTRL},
-	{0x0000, RX_REE_PERGCSM_CTRL}
-};
-
-static const struct cdns_torrent_vals dp_100_no_ssc_cmn_vals = {
-	.reg_pairs = dp_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(dp_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals dp_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = dp_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(dp_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals dp_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = dp_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(dp_100_no_ssc_rx_ln_regs),
-};
-
-/* Single DisplayPort(DP) link configuration */
-static const struct cdns_reg_pairs sl_dp_link_cmn_regs[] = {
-	{0x0000, PHY_PLL_CFG},
-};
-
-static const struct cdns_reg_pairs sl_dp_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals sl_dp_link_cmn_vals = {
-	.reg_pairs = sl_dp_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sl_dp_xcvr_diag_ln_vals = {
-	.reg_pairs = sl_dp_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_xcvr_diag_ln_regs),
-};
-
-/* Single DP, 19.2 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs sl_dp_19_2_no_ssc_cmn_regs[] = {
-	{0x0014, CMN_SSM_BIAS_TMR},
-	{0x0027, CMN_PLLSM0_PLLPRE_TMR},
-	{0x00A1, CMN_PLLSM0_PLLLOCK_TMR},
-	{0x0027, CMN_PLLSM1_PLLPRE_TMR},
-	{0x00A1, CMN_PLLSM1_PLLLOCK_TMR},
-	{0x0060, CMN_BGCAL_INIT_TMR},
-	{0x0060, CMN_BGCAL_ITER_TMR},
-	{0x0014, CMN_IBCAL_INIT_TMR},
-	{0x0018, CMN_TXPUCAL_INIT_TMR},
-	{0x0005, CMN_TXPUCAL_ITER_TMR},
-	{0x0018, CMN_TXPDCAL_INIT_TMR},
-	{0x0005, CMN_TXPDCAL_ITER_TMR},
-	{0x0240, CMN_RXCAL_INIT_TMR},
-	{0x0005, CMN_RXCAL_ITER_TMR},
-	{0x0002, CMN_SD_CAL_INIT_TMR},
-	{0x0002, CMN_SD_CAL_ITER_TMR},
-	{0x000B, CMN_SD_CAL_REFTIM_START},
-	{0x0137, CMN_SD_CAL_PLLCNT_START},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x00C0, CMN_PLL0_VCOCAL_INIT_TMR},
-	{0x0004, CMN_PLL0_VCOCAL_ITER_TMR},
-	{0x00C0, CMN_PLL1_VCOCAL_INIT_TMR},
-	{0x0004, CMN_PLL1_VCOCAL_ITER_TMR},
-	{0x0260, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0260, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL}
-};
-
-static const struct cdns_reg_pairs sl_dp_19_2_no_ssc_tx_ln_regs[] = {
-	{0x0780, TX_RCVDET_ST_TMR},
-	{0x00FB, TX_PSC_A0},
-	{0x04AA, TX_PSC_A2},
-	{0x04AA, TX_PSC_A3},
-	{0x000F, XCVR_DIAG_BIDI_CTRL}
-};
-
-static const struct cdns_reg_pairs sl_dp_19_2_no_ssc_rx_ln_regs[] = {
-	{0x0000, RX_PSC_A0},
-	{0x0000, RX_PSC_A2},
-	{0x0000, RX_PSC_A3},
-	{0x0000, RX_PSC_CAL},
-	{0x0000, RX_REE_GCSM1_CTRL},
-	{0x0000, RX_REE_GCSM2_CTRL},
-	{0x0000, RX_REE_PERGCSM_CTRL}
-};
-
-static const struct cdns_torrent_vals sl_dp_19_2_no_ssc_cmn_vals = {
-	.reg_pairs = sl_dp_19_2_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_19_2_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sl_dp_19_2_no_ssc_tx_ln_vals = {
-	.reg_pairs = sl_dp_19_2_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_19_2_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals sl_dp_19_2_no_ssc_rx_ln_vals = {
-	.reg_pairs = sl_dp_19_2_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_19_2_no_ssc_rx_ln_regs),
-};
-
-/* Single DP, 25 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs sl_dp_25_no_ssc_cmn_regs[] = {
-	{0x0019, CMN_SSM_BIAS_TMR},
-	{0x0032, CMN_PLLSM0_PLLPRE_TMR},
-	{0x00D1, CMN_PLLSM0_PLLLOCK_TMR},
-	{0x0032, CMN_PLLSM1_PLLPRE_TMR},
-	{0x00D1, CMN_PLLSM1_PLLLOCK_TMR},
-	{0x007D, CMN_BGCAL_INIT_TMR},
-	{0x007D, CMN_BGCAL_ITER_TMR},
-	{0x0019, CMN_IBCAL_INIT_TMR},
-	{0x001E, CMN_TXPUCAL_INIT_TMR},
-	{0x0006, CMN_TXPUCAL_ITER_TMR},
-	{0x001E, CMN_TXPDCAL_INIT_TMR},
-	{0x0006, CMN_TXPDCAL_ITER_TMR},
-	{0x02EE, CMN_RXCAL_INIT_TMR},
-	{0x0006, CMN_RXCAL_ITER_TMR},
-	{0x0002, CMN_SD_CAL_INIT_TMR},
-	{0x0002, CMN_SD_CAL_ITER_TMR},
-	{0x000E, CMN_SD_CAL_REFTIM_START},
-	{0x012B, CMN_SD_CAL_PLLCNT_START},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x00FA, CMN_PLL0_VCOCAL_INIT_TMR},
-	{0x0004, CMN_PLL0_VCOCAL_ITER_TMR},
-	{0x00FA, CMN_PLL1_VCOCAL_INIT_TMR},
-	{0x0004, CMN_PLL1_VCOCAL_ITER_TMR},
-	{0x0317, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0317, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL}
-};
-
-static const struct cdns_reg_pairs sl_dp_25_no_ssc_tx_ln_regs[] = {
-	{0x09C4, TX_RCVDET_ST_TMR},
-	{0x00FB, TX_PSC_A0},
-	{0x04AA, TX_PSC_A2},
-	{0x04AA, TX_PSC_A3},
-	{0x000F, XCVR_DIAG_BIDI_CTRL}
-};
-
-static const struct cdns_reg_pairs sl_dp_25_no_ssc_rx_ln_regs[] = {
-	{0x0000, RX_PSC_A0},
-	{0x0000, RX_PSC_A2},
-	{0x0000, RX_PSC_A3},
-	{0x0000, RX_PSC_CAL},
-	{0x0000, RX_REE_GCSM1_CTRL},
-	{0x0000, RX_REE_GCSM2_CTRL},
-	{0x0000, RX_REE_PERGCSM_CTRL}
-};
-
-static const struct cdns_torrent_vals sl_dp_25_no_ssc_cmn_vals = {
-	.reg_pairs = sl_dp_25_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_25_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sl_dp_25_no_ssc_tx_ln_vals = {
-	.reg_pairs = sl_dp_25_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_25_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals sl_dp_25_no_ssc_rx_ln_vals = {
-	.reg_pairs = sl_dp_25_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_25_no_ssc_rx_ln_regs),
-};
-
-/* Single DP, 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs sl_dp_100_no_ssc_cmn_regs[] = {
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL}
-};
-
-static const struct cdns_reg_pairs sl_dp_100_no_ssc_tx_ln_regs[] = {
-	{0x00FB, TX_PSC_A0},
-	{0x04AA, TX_PSC_A2},
-	{0x04AA, TX_PSC_A3},
-	{0x000F, XCVR_DIAG_BIDI_CTRL}
-};
-
-static const struct cdns_reg_pairs sl_dp_100_no_ssc_rx_ln_regs[] = {
-	{0x0000, RX_PSC_A0},
-	{0x0000, RX_PSC_A2},
-	{0x0000, RX_PSC_A3},
-	{0x0000, RX_PSC_CAL},
-	{0x0000, RX_REE_GCSM1_CTRL},
-	{0x0000, RX_REE_GCSM2_CTRL},
-	{0x0000, RX_REE_PERGCSM_CTRL}
-};
-
-static const struct cdns_torrent_vals sl_dp_100_no_ssc_cmn_vals = {
-	.reg_pairs = sl_dp_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sl_dp_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = sl_dp_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals sl_dp_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = sl_dp_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_dp_100_no_ssc_rx_ln_regs),
-};
-
-/* USB and SGMII/QSGMII link configuration */
-static const struct cdns_reg_pairs usb_sgmii_link_cmn_regs[] = {
-	{0x0002, PHY_PLL_CFG},
-	{0x8600, CMN_PDIAG_PLL0_CLK_SEL_M0},
-	{0x0601, CMN_PDIAG_PLL1_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs usb_sgmii_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0041, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs sgmii_usb_xcvr_diag_ln_regs[] = {
-	{0x0011, XCVR_DIAG_HSCLK_SEL},
-	{0x0003, XCVR_DIAG_HSCLK_DIV},
-	{0x009B, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals usb_sgmii_link_cmn_vals = {
-	.reg_pairs = usb_sgmii_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(usb_sgmii_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals usb_sgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = usb_sgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(usb_sgmii_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals sgmii_usb_xcvr_diag_ln_vals = {
-	.reg_pairs = sgmii_usb_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sgmii_usb_xcvr_diag_ln_regs),
-};
-
-/* PCIe and USB Unique SSC link configuration */
-static const struct cdns_reg_pairs pcie_usb_link_cmn_regs[] = {
-	{0x0003, PHY_PLL_CFG},
-	{0x0601, CMN_PDIAG_PLL0_CLK_SEL_M0},
-	{0x0400, CMN_PDIAG_PLL0_CLK_SEL_M1},
-	{0x8600, CMN_PDIAG_PLL1_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs pcie_usb_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0012, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs usb_pcie_xcvr_diag_ln_regs[] = {
-	{0x0011, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x00C9, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals pcie_usb_link_cmn_vals = {
-	.reg_pairs = pcie_usb_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(pcie_usb_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals pcie_usb_xcvr_diag_ln_vals = {
-	.reg_pairs = pcie_usb_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(pcie_usb_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals usb_pcie_xcvr_diag_ln_vals = {
-	.reg_pairs = usb_pcie_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(usb_pcie_xcvr_diag_ln_regs),
-};
-
-/* USB 100 MHz Ref clk, internal SSC */
-static const struct cdns_reg_pairs usb_100_int_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0004, CMN_PLL0_DSM_DIAG_M1},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M1},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M1},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M1},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0064, CMN_PLL0_INTDIV_M0},
-	{0x0050, CMN_PLL0_INTDIV_M1},
-	{0x0064, CMN_PLL1_INTDIV_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M1},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x0044, CMN_PLL0_HIGH_THR_M0},
-	{0x0036, CMN_PLL0_HIGH_THR_M1},
-	{0x0044, CMN_PLL1_HIGH_THR_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M1},
-	{0x0002, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M1},
-	{0x0001, CMN_PLL1_SS_CTRL1_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M1},
-	{0x011B, CMN_PLL1_SS_CTRL2_M0},
-	{0x006E, CMN_PLL0_SS_CTRL3_M0},
-	{0x0058, CMN_PLL0_SS_CTRL3_M1},
-	{0x006E, CMN_PLL1_SS_CTRL3_M0},
-	{0x000E, CMN_PLL0_SS_CTRL4_M0},
-	{0x0012, CMN_PLL0_SS_CTRL4_M1},
-	{0x000E, CMN_PLL1_SS_CTRL4_M0},
-	{0x0C5E, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0C5E, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0C56, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0C56, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x0005, CMN_PLL0_LOCK_PLLCNT_THR},
-	{0x0005, CMN_PLL1_LOCK_PLLCNT_THR},
-	{0x8200, CMN_CDIAG_CDB_PWRI_OVRD},
-	{0x8200, CMN_CDIAG_XCVRC_PWRI_OVRD},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_torrent_vals usb_100_int_ssc_cmn_vals = {
-	.reg_pairs = usb_100_int_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(usb_100_int_ssc_cmn_regs),
-};
-
-/* Single USB link configuration */
-static const struct cdns_reg_pairs sl_usb_link_cmn_regs[] = {
-	{0x0000, PHY_PLL_CFG},
-	{0x8600, CMN_PDIAG_PLL0_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs sl_usb_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0041, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals sl_usb_link_cmn_vals = {
-	.reg_pairs = sl_usb_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_usb_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sl_usb_xcvr_diag_ln_vals = {
-	.reg_pairs = sl_usb_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_usb_xcvr_diag_ln_regs),
-};
-
-/* USB PHY PCS common configuration */
-static const struct cdns_reg_pairs usb_phy_pcs_cmn_regs[] = {
-	{0x0A0A, PHY_PIPE_USB3_GEN2_PRE_CFG0},
-	{0x1000, PHY_PIPE_USB3_GEN2_POST_CFG0},
-	{0x0010, PHY_PIPE_USB3_GEN2_POST_CFG1}
-};
-
-static const struct cdns_torrent_vals usb_phy_pcs_cmn_vals = {
-	.reg_pairs = usb_phy_pcs_cmn_regs,
-	.num_regs = ARRAY_SIZE(usb_phy_pcs_cmn_regs),
-};
-
-/* USB 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs sl_usb_100_no_ssc_cmn_regs[] = {
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x001E, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x000C, CMN_PLL1_DSM_FBL_OVRD_M0},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL},
-	{0x8200, CMN_CDIAG_CDB_PWRI_OVRD},
-	{0x8200, CMN_CDIAG_XCVRC_PWRI_OVRD}
-};
-
-static const struct cdns_torrent_vals sl_usb_100_no_ssc_cmn_vals = {
-	.reg_pairs = sl_usb_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_usb_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_reg_pairs usb_100_no_ssc_cmn_regs[] = {
-	{0x8200, CMN_CDIAG_CDB_PWRI_OVRD},
-	{0x8200, CMN_CDIAG_XCVRC_PWRI_OVRD},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_reg_pairs usb_100_no_ssc_tx_ln_regs[] = {
-	{0x02FF, TX_PSC_A0},
-	{0x06AF, TX_PSC_A1},
-	{0x06AE, TX_PSC_A2},
-	{0x06AE, TX_PSC_A3},
-	{0x2A82, TX_TXCC_CTRL},
-	{0x0014, TX_TXCC_CPOST_MULT_01},
-	{0x0003, XCVR_DIAG_PSC_OVRD}
-};
-
-static const struct cdns_reg_pairs usb_100_no_ssc_rx_ln_regs[] = {
-	{0x0D1D, RX_PSC_A0},
-	{0x0D1D, RX_PSC_A1},
-	{0x0D00, RX_PSC_A2},
-	{0x0500, RX_PSC_A3},
-	{0x0013, RX_SIGDET_HL_FILT_TMR},
-	{0x0000, RX_REE_GCSM1_CTRL},
-	{0x0C02, RX_REE_ATTEN_THR},
-	{0x0330, RX_REE_SMGM_CTRL1},
-	{0x0300, RX_REE_SMGM_CTRL2},
-	{0x0000, RX_REE_PEAK_UTHR},
-	{0x01F5, RX_REE_PEAK_LTHR},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x1004, RX_DIAG_SIGDET_TUNE},
-	{0x00F9, RX_DIAG_NQST_CTRL},
-	{0x0C01, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0002, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0000, RX_DIAG_PI_CAP},
-	{0x0031, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG},
-	{0x0003, RX_CDRLF_CNFG3}
-};
-
-static const struct cdns_torrent_vals usb_100_no_ssc_cmn_vals = {
-	.reg_pairs = usb_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(usb_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals usb_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = usb_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(usb_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals usb_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = usb_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(usb_100_no_ssc_rx_ln_regs),
-};
-
-/* Single link USB, 100 MHz Ref clk, internal SSC */
-static const struct cdns_reg_pairs sl_usb_100_int_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0064, CMN_PLL0_INTDIV_M0},
-	{0x0064, CMN_PLL1_INTDIV_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M0},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x0044, CMN_PLL0_HIGH_THR_M0},
-	{0x0044, CMN_PLL1_HIGH_THR_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M0},
-	{0x0002, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M0},
-	{0x0001, CMN_PLL1_SS_CTRL1_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M0},
-	{0x011B, CMN_PLL1_SS_CTRL2_M0},
-	{0x006E, CMN_PLL0_SS_CTRL3_M0},
-	{0x006E, CMN_PLL1_SS_CTRL3_M0},
-	{0x000E, CMN_PLL0_SS_CTRL4_M0},
-	{0x000E, CMN_PLL1_SS_CTRL4_M0},
-	{0x0C5E, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0C5E, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0C56, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0C56, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL},
-	{0x00C7, CMN_PLL0_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x0005, CMN_PLL0_LOCK_PLLCNT_THR},
-	{0x0005, CMN_PLL1_LOCK_PLLCNT_THR},
-	{0x8200, CMN_CDIAG_CDB_PWRI_OVRD},
-	{0x8200, CMN_CDIAG_XCVRC_PWRI_OVRD}
-};
-
-static const struct cdns_torrent_vals sl_usb_100_int_ssc_cmn_vals = {
-	.reg_pairs = sl_usb_100_int_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_usb_100_int_ssc_cmn_regs),
-};
-
-/* PCIe and SGMII/QSGMII Unique SSC link configuration */
-static const struct cdns_reg_pairs pcie_sgmii_link_cmn_regs[] = {
-	{0x0003, PHY_PLL_CFG},
-	{0x0601, CMN_PDIAG_PLL0_CLK_SEL_M0},
-	{0x0400, CMN_PDIAG_PLL0_CLK_SEL_M1},
-	{0x0601, CMN_PDIAG_PLL1_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs pcie_sgmii_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0001, XCVR_DIAG_HSCLK_DIV},
-	{0x0012, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_reg_pairs sgmii_pcie_xcvr_diag_ln_regs[] = {
-	{0x0011, XCVR_DIAG_HSCLK_SEL},
-	{0x0003, XCVR_DIAG_HSCLK_DIV},
-	{0x009B, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals pcie_sgmii_link_cmn_vals = {
-	.reg_pairs = pcie_sgmii_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(pcie_sgmii_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals pcie_sgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = pcie_sgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(pcie_sgmii_xcvr_diag_ln_regs),
-};
-
-static const struct cdns_torrent_vals sgmii_pcie_xcvr_diag_ln_vals = {
-	.reg_pairs = sgmii_pcie_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sgmii_pcie_xcvr_diag_ln_regs),
-};
-
-/* SGMII 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs sl_sgmii_100_no_ssc_cmn_regs[] = {
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x001E, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x000C, CMN_PLL1_DSM_FBL_OVRD_M0},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL}
-};
-
-static const struct cdns_torrent_vals sl_sgmii_100_no_ssc_cmn_vals = {
-	.reg_pairs = sl_sgmii_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_sgmii_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_reg_pairs sgmii_100_no_ssc_cmn_regs[] = {
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_reg_pairs sgmii_100_no_ssc_tx_ln_regs[] = {
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3},
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x00B3, DRV_DIAG_TX_DRV},
-	{0x0002, XCVR_DIAG_PSC_OVRD}
-};
-
-static const struct cdns_reg_pairs ti_sgmii_100_no_ssc_tx_ln_regs[] = {
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3},
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x00B3, DRV_DIAG_TX_DRV},
-	{0x0002, XCVR_DIAG_PSC_OVRD},
-	{0x4000, XCVR_DIAG_RXCLK_CTRL}
-};
-
-static const struct cdns_reg_pairs sgmii_100_no_ssc_rx_ln_regs[] = {
-	{0x091D, RX_PSC_A0},
-	{0x0900, RX_PSC_A2},
-	{0x0100, RX_PSC_A3},
-	{0x03C7, RX_REE_GCSM1_EQENM_PH1},
-	{0x01C7, RX_REE_GCSM1_EQENM_PH2},
-	{0x0000, RX_DIAG_DFE_CTRL},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x0098, RX_DIAG_NQST_CTRL},
-	{0x0C01, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0000, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0000, RX_DIAG_PI_CAP},
-	{0x0010, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG},
-};
-
-static const struct cdns_torrent_vals sgmii_100_no_ssc_cmn_vals = {
-	.reg_pairs = sgmii_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sgmii_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sgmii_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = sgmii_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(sgmii_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals ti_sgmii_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = ti_sgmii_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(ti_sgmii_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals sgmii_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = sgmii_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(sgmii_100_no_ssc_rx_ln_regs),
-};
-
-/* TI J7200, multilink SGMII */
-static const struct cdns_reg_pairs j7200_sgmii_100_no_ssc_tx_ln_regs[] = {
-	{0x07A2, TX_RCVDET_ST_TMR},
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3 },
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x00B3, DRV_DIAG_TX_DRV},
-	{0x0002, XCVR_DIAG_PSC_OVRD},
-	{0x4000, XCVR_DIAG_RXCLK_CTRL}
-};
-
-static const struct cdns_torrent_vals j7200_sgmii_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = j7200_sgmii_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(j7200_sgmii_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_reg_pairs j7200_sgmii_100_no_ssc_rx_ln_regs[] = {
-	{0x0014, RX_SDCAL0_INIT_TMR},
-	{0x0062, RX_SDCAL0_ITER_TMR},
-	{0x0014, RX_SDCAL1_INIT_TMR},
-	{0x0062, RX_SDCAL1_ITER_TMR},
-	{0x091D, RX_PSC_A0},
-	{0x0900, RX_PSC_A2},
-	{0x0100, RX_PSC_A3},
-	{0x03C7, RX_REE_GCSM1_EQENM_PH1},
-	{0x01C7, RX_REE_GCSM1_EQENM_PH2},
-	{0x0000, RX_DIAG_DFE_CTRL},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x0098, RX_DIAG_NQST_CTRL},
-	{0x0C01, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0000, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0000, RX_DIAG_PI_CAP},
-	{0x0010, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG}
-};
-
-static const struct cdns_torrent_vals j7200_sgmii_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = j7200_sgmii_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(j7200_sgmii_100_no_ssc_rx_ln_regs),
-};
-
-/* SGMII 100 MHz Ref clk, internal SSC */
-static const struct cdns_reg_pairs sgmii_100_int_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0004, CMN_PLL0_DSM_DIAG_M1},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M1},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M1},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M1},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0064, CMN_PLL0_INTDIV_M0},
-	{0x0050, CMN_PLL0_INTDIV_M1},
-	{0x0064, CMN_PLL1_INTDIV_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M1},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x0044, CMN_PLL0_HIGH_THR_M0},
-	{0x0036, CMN_PLL0_HIGH_THR_M1},
-	{0x0044, CMN_PLL1_HIGH_THR_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M1},
-	{0x0002, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M1},
-	{0x0001, CMN_PLL1_SS_CTRL1_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M1},
-	{0x011B, CMN_PLL1_SS_CTRL2_M0},
-	{0x006E, CMN_PLL0_SS_CTRL3_M0},
-	{0x0058, CMN_PLL0_SS_CTRL3_M1},
-	{0x006E, CMN_PLL1_SS_CTRL3_M0},
-	{0x000E, CMN_PLL0_SS_CTRL4_M0},
-	{0x0012, CMN_PLL0_SS_CTRL4_M1},
-	{0x000E, CMN_PLL1_SS_CTRL4_M0},
-	{0x0C5E, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0C5E, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0C56, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0C56, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x0005, CMN_PLL0_LOCK_PLLCNT_THR},
-	{0x0005, CMN_PLL1_LOCK_PLLCNT_THR},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_torrent_vals sgmii_100_int_ssc_cmn_vals = {
-	.reg_pairs = sgmii_100_int_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sgmii_100_int_ssc_cmn_regs),
-};
-
-/* QSGMII 100 MHz Ref clk, no SSC */
-static const struct cdns_reg_pairs sl_qsgmii_100_no_ssc_cmn_regs[] = {
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x001E, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x000C, CMN_PLL1_DSM_FBL_OVRD_M0},
-	{0x0003, CMN_PLL0_VCOCAL_TCTRL},
-	{0x0003, CMN_PLL1_VCOCAL_TCTRL}
-};
-
-static const struct cdns_torrent_vals sl_qsgmii_100_no_ssc_cmn_vals = {
-	.reg_pairs = sl_qsgmii_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_qsgmii_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_reg_pairs qsgmii_100_no_ssc_cmn_regs[] = {
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_reg_pairs qsgmii_100_no_ssc_tx_ln_regs[] = {
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3},
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x0011, TX_TXCC_MGNFS_MULT_100},
-	{0x0003, DRV_DIAG_TX_DRV},
-	{0x0002, XCVR_DIAG_PSC_OVRD}
-};
-
-static const struct cdns_reg_pairs ti_qsgmii_100_no_ssc_tx_ln_regs[] = {
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3},
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x0011, TX_TXCC_MGNFS_MULT_100},
-	{0x0003, DRV_DIAG_TX_DRV},
-	{0x0002, XCVR_DIAG_PSC_OVRD},
-	{0x4000, XCVR_DIAG_RXCLK_CTRL}
-};
-
-static const struct cdns_reg_pairs qsgmii_100_no_ssc_rx_ln_regs[] = {
-	{0x091D, RX_PSC_A0},
-	{0x0900, RX_PSC_A2},
-	{0x0100, RX_PSC_A3},
-	{0x03C7, RX_REE_GCSM1_EQENM_PH1},
-	{0x01C7, RX_REE_GCSM1_EQENM_PH2},
-	{0x0000, RX_DIAG_DFE_CTRL},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x0098, RX_DIAG_NQST_CTRL},
-	{0x0C01, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0000, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0000, RX_DIAG_PI_CAP},
-	{0x0010, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG},
-};
-
-static const struct cdns_torrent_vals qsgmii_100_no_ssc_cmn_vals = {
-	.reg_pairs = qsgmii_100_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(qsgmii_100_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals qsgmii_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = qsgmii_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(qsgmii_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals ti_qsgmii_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = ti_qsgmii_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(ti_qsgmii_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_torrent_vals qsgmii_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = qsgmii_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(qsgmii_100_no_ssc_rx_ln_regs),
-};
-
-/* TI J7200, multilink QSGMII */
-static const struct cdns_reg_pairs j7200_qsgmii_100_no_ssc_tx_ln_regs[] = {
-	{0x07A2, TX_RCVDET_ST_TMR},
-	{0x00F3, TX_PSC_A0},
-	{0x04A2, TX_PSC_A2},
-	{0x04A2, TX_PSC_A3 },
-	{0x0000, TX_TXCC_CPOST_MULT_00},
-	{0x0011, TX_TXCC_MGNFS_MULT_100},
-	{0x0003, DRV_DIAG_TX_DRV},
-	{0x0002, XCVR_DIAG_PSC_OVRD},
-	{0x4000, XCVR_DIAG_RXCLK_CTRL}
-};
-
-static const struct cdns_torrent_vals j7200_qsgmii_100_no_ssc_tx_ln_vals = {
-	.reg_pairs = j7200_qsgmii_100_no_ssc_tx_ln_regs,
-	.num_regs = ARRAY_SIZE(j7200_qsgmii_100_no_ssc_tx_ln_regs),
-};
-
-static const struct cdns_reg_pairs j7200_qsgmii_100_no_ssc_rx_ln_regs[] = {
-	{0x0014, RX_SDCAL0_INIT_TMR},
-	{0x0062, RX_SDCAL0_ITER_TMR},
-	{0x0014, RX_SDCAL1_INIT_TMR},
-	{0x0062, RX_SDCAL1_ITER_TMR},
-	{0x091D, RX_PSC_A0},
-	{0x0900, RX_PSC_A2},
-	{0x0100, RX_PSC_A3},
-	{0x03C7, RX_REE_GCSM1_EQENM_PH1},
-	{0x01C7, RX_REE_GCSM1_EQENM_PH2},
-	{0x0000, RX_DIAG_DFE_CTRL},
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x0098, RX_DIAG_NQST_CTRL},
-	{0x0C01, RX_DIAG_DFE_AMP_TUNE_2},
-	{0x0000, RX_DIAG_DFE_AMP_TUNE_3},
-	{0x0000, RX_DIAG_PI_CAP},
-	{0x0010, RX_DIAG_PI_RATE},
-	{0x0001, RX_DIAG_ACYA},
-	{0x018C, RX_CDRLF_CNFG}
-};
-
-static const struct cdns_torrent_vals j7200_qsgmii_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = j7200_qsgmii_100_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(j7200_qsgmii_100_no_ssc_rx_ln_regs),
-};
-
-/* QSGMII 100 MHz Ref clk, internal SSC */
-static const struct cdns_reg_pairs qsgmii_100_int_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0004, CMN_PLL0_DSM_DIAG_M1},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M1},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M1},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M1},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0064, CMN_PLL0_INTDIV_M0},
-	{0x0050, CMN_PLL0_INTDIV_M1},
-	{0x0064, CMN_PLL1_INTDIV_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M1},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x0044, CMN_PLL0_HIGH_THR_M0},
-	{0x0036, CMN_PLL0_HIGH_THR_M1},
-	{0x0044, CMN_PLL1_HIGH_THR_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M1},
-	{0x0002, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M1},
-	{0x0001, CMN_PLL1_SS_CTRL1_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M1},
-	{0x011B, CMN_PLL1_SS_CTRL2_M0},
-	{0x006E, CMN_PLL0_SS_CTRL3_M0},
-	{0x0058, CMN_PLL0_SS_CTRL3_M1},
-	{0x006E, CMN_PLL1_SS_CTRL3_M0},
-	{0x000E, CMN_PLL0_SS_CTRL4_M0},
-	{0x0012, CMN_PLL0_SS_CTRL4_M1},
-	{0x000E, CMN_PLL1_SS_CTRL4_M0},
-	{0x0C5E, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0C5E, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0C56, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0C56, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x0005, CMN_PLL0_LOCK_PLLCNT_THR},
-	{0x0005, CMN_PLL1_LOCK_PLLCNT_THR},
-	{0x007F, CMN_TXPUCAL_TUNE},
-	{0x007F, CMN_TXPDCAL_TUNE}
-};
-
-static const struct cdns_torrent_vals qsgmii_100_int_ssc_cmn_vals = {
-	.reg_pairs = qsgmii_100_int_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(qsgmii_100_int_ssc_cmn_regs),
-};
-
-/* Single SGMII/QSGMII link configuration */
-static const struct cdns_reg_pairs sl_sgmii_link_cmn_regs[] = {
-	{0x0000, PHY_PLL_CFG},
-	{0x0601, CMN_PDIAG_PLL0_CLK_SEL_M0}
-};
-
-static const struct cdns_reg_pairs sl_sgmii_xcvr_diag_ln_regs[] = {
-	{0x0000, XCVR_DIAG_HSCLK_SEL},
-	{0x0003, XCVR_DIAG_HSCLK_DIV},
-	{0x0013, XCVR_DIAG_PLLDRC_CTRL}
-};
-
-static const struct cdns_torrent_vals sl_sgmii_link_cmn_vals = {
-	.reg_pairs = sl_sgmii_link_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_sgmii_link_cmn_regs),
-};
-
-static const struct cdns_torrent_vals sl_sgmii_xcvr_diag_ln_vals = {
-	.reg_pairs = sl_sgmii_xcvr_diag_ln_regs,
-	.num_regs = ARRAY_SIZE(sl_sgmii_xcvr_diag_ln_regs),
-};
-
-/* For PCIe (with some other protocol), 100 MHz Ref clk, internal SSC */
-static const struct cdns_reg_pairs pcie_100_int_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0004, CMN_PLL0_DSM_DIAG_M1},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M1},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M1},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M1},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0064, CMN_PLL0_INTDIV_M0},
-	{0x0050, CMN_PLL0_INTDIV_M1},
-	{0x0064, CMN_PLL1_INTDIV_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M1},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x0044, CMN_PLL0_HIGH_THR_M0},
-	{0x0036, CMN_PLL0_HIGH_THR_M1},
-	{0x0044, CMN_PLL1_HIGH_THR_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M1},
-	{0x0002, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M1},
-	{0x0001, CMN_PLL1_SS_CTRL1_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M1},
-	{0x011B, CMN_PLL1_SS_CTRL2_M0},
-	{0x006E, CMN_PLL0_SS_CTRL3_M0},
-	{0x0058, CMN_PLL0_SS_CTRL3_M1},
-	{0x006E, CMN_PLL1_SS_CTRL3_M0},
-	{0x000E, CMN_PLL0_SS_CTRL4_M0},
-	{0x0012, CMN_PLL0_SS_CTRL4_M1},
-	{0x000E, CMN_PLL1_SS_CTRL4_M0},
-	{0x0C5E, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0C5E, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0C56, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0C56, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x0005, CMN_PLL0_LOCK_PLLCNT_THR},
-	{0x0005, CMN_PLL1_LOCK_PLLCNT_THR}
-};
-
-static const struct cdns_torrent_vals pcie_100_int_ssc_cmn_vals = {
-	.reg_pairs = pcie_100_int_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(pcie_100_int_ssc_cmn_regs),
-};
-
-/* Single link PCIe, 100 MHz Ref clk, internal SSC */
-static const struct cdns_reg_pairs sl_pcie_100_int_ssc_cmn_regs[] = {
-	{0x0004, CMN_PLL0_DSM_DIAG_M0},
-	{0x0004, CMN_PLL0_DSM_DIAG_M1},
-	{0x0004, CMN_PLL1_DSM_DIAG_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M0},
-	{0x0509, CMN_PDIAG_PLL0_CP_PADJ_M1},
-	{0x0509, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M0},
-	{0x0F00, CMN_PDIAG_PLL0_CP_IADJ_M1},
-	{0x0F00, CMN_PDIAG_PLL1_CP_IADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M0},
-	{0x0F08, CMN_PDIAG_PLL0_FILT_PADJ_M1},
-	{0x0F08, CMN_PDIAG_PLL1_FILT_PADJ_M0},
-	{0x0064, CMN_PLL0_INTDIV_M0},
-	{0x0050, CMN_PLL0_INTDIV_M1},
-	{0x0050, CMN_PLL1_INTDIV_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M0},
-	{0x0002, CMN_PLL0_FRACDIVH_M1},
-	{0x0002, CMN_PLL1_FRACDIVH_M0},
-	{0x0044, CMN_PLL0_HIGH_THR_M0},
-	{0x0036, CMN_PLL0_HIGH_THR_M1},
-	{0x0036, CMN_PLL1_HIGH_THR_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M0},
-	{0x0002, CMN_PDIAG_PLL0_CTRL_M1},
-	{0x0002, CMN_PDIAG_PLL1_CTRL_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M0},
-	{0x0001, CMN_PLL0_SS_CTRL1_M1},
-	{0x0001, CMN_PLL1_SS_CTRL1_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M0},
-	{0x011B, CMN_PLL0_SS_CTRL2_M1},
-	{0x011B, CMN_PLL1_SS_CTRL2_M0},
-	{0x006E, CMN_PLL0_SS_CTRL3_M0},
-	{0x0058, CMN_PLL0_SS_CTRL3_M1},
-	{0x0058, CMN_PLL1_SS_CTRL3_M0},
-	{0x000E, CMN_PLL0_SS_CTRL4_M0},
-	{0x0012, CMN_PLL0_SS_CTRL4_M1},
-	{0x0012, CMN_PLL1_SS_CTRL4_M0},
-	{0x0C5E, CMN_PLL0_VCOCAL_REFTIM_START},
-	{0x0C5E, CMN_PLL1_VCOCAL_REFTIM_START},
-	{0x0C56, CMN_PLL0_VCOCAL_PLLCNT_START},
-	{0x0C56, CMN_PLL1_VCOCAL_PLLCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_REFCNT_START},
-	{0x00C7, CMN_PLL0_LOCK_PLLCNT_START},
-	{0x00C7, CMN_PLL1_LOCK_PLLCNT_START},
-	{0x0005, CMN_PLL0_LOCK_PLLCNT_THR},
-	{0x0005, CMN_PLL1_LOCK_PLLCNT_THR}
-};
-
-static const struct cdns_torrent_vals sl_pcie_100_int_ssc_cmn_vals = {
-	.reg_pairs = sl_pcie_100_int_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(sl_pcie_100_int_ssc_cmn_regs),
-};
-
-/* PCIe, 100 MHz Ref clk, no SSC & external SSC */
-static const struct cdns_reg_pairs pcie_100_ext_no_ssc_cmn_regs[] = {
-	{0x0028, CMN_PDIAG_PLL1_CP_PADJ_M0},
-	{0x001E, CMN_PLL1_DSM_FBH_OVRD_M0},
-	{0x000C, CMN_PLL1_DSM_FBL_OVRD_M0}
-};
-
-static const struct cdns_reg_pairs pcie_100_ext_no_ssc_rx_ln_regs[] = {
-	{0x0019, RX_REE_TAP1_CLIP},
-	{0x0019, RX_REE_TAP2TON_CLIP},
-	{0x0001, RX_DIAG_ACYA}
-};
-
-static const struct cdns_torrent_vals pcie_100_no_ssc_cmn_vals = {
-	.reg_pairs = pcie_100_ext_no_ssc_cmn_regs,
-	.num_regs = ARRAY_SIZE(pcie_100_ext_no_ssc_cmn_regs),
-};
-
-static const struct cdns_torrent_vals pcie_100_no_ssc_rx_ln_vals = {
-	.reg_pairs = pcie_100_ext_no_ssc_rx_ln_regs,
-	.num_regs = ARRAY_SIZE(pcie_100_ext_no_ssc_rx_ln_regs),
-};
-
-static const struct cdns_torrent_vals_entry link_cmn_vals_entries[] = {
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_DP, TYPE_NONE), &sl_dp_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_DP, TYPE_PCIE), &pcie_dp_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_DP, TYPE_USB), &usb_dp_link_cmn_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_NONE), NULL},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_PCIE), &ml_pcie_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_SGMII), &pcie_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_QSGMII), &pcie_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_USB), &pcie_usb_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_DP), &pcie_dp_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_USXGMII), &pcie_usxgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_XAUI), &pcie_xaui_link_cmn_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE_ML, TYPE_USB), &ml_pcie_usb_link_cmn_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_NONE), &sl_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_PCIE), &pcie_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_QSGMII), &sgmii_qsgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_USB), &usb_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_USXGMII), &usxgmii_sgmii_link_cmn_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_NONE), &sl_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_PCIE), &pcie_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_SGMII), &sgmii_qsgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_USB), &usb_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_USXGMII), &usxgmii_sgmii_link_cmn_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_NONE), &sl_usb_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_PCIE), &pcie_usb_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_PCIE_ML), &ml_pcie_usb_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_SGMII), &usb_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_QSGMII), &usb_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_DP), &usb_dp_link_cmn_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_NONE), &sl_usxgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_PCIE), &pcie_usxgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_SGMII), &usxgmii_sgmii_link_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_QSGMII), &usxgmii_sgmii_link_cmn_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_XAUI, TYPE_PCIE), &pcie_xaui_link_cmn_vals},
-};
-
-static const struct cdns_torrent_vals_entry xcvr_diag_vals_entries[] = {
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_DP, TYPE_NONE), &sl_dp_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_DP, TYPE_PCIE), &dp_pcie_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_DP, TYPE_USB), &dp_usb_xcvr_diag_ln_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_NONE), NULL},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_PCIE), &ml_pcie_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_SGMII), &pcie_sgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_QSGMII), &pcie_sgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_USB), &pcie_usb_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_DP), &pcie_dp_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_USXGMII), &pcie_usxgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE, TYPE_XAUI), NULL},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_PCIE_ML, TYPE_USB), &ml_pcie_usb_xcvr_diag_ln_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_NONE), &sl_sgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_PCIE), &sgmii_pcie_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_QSGMII), &sgmii_qsgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_USB), &sgmii_usb_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_SGMII, TYPE_USXGMII), &sgmii_usxgmii_xcvr_diag_ln_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_NONE), &sl_sgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_PCIE), &sgmii_pcie_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_SGMII), &sgmii_qsgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_USB), &sgmii_usb_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_QSGMII, TYPE_USXGMII), &sgmii_usxgmii_xcvr_diag_ln_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_NONE), &sl_usb_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_PCIE), &usb_pcie_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_PCIE_ML), &usb_ml_pcie_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_SGMII), &usb_sgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_QSGMII), &usb_sgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_DP), &usb_dp_xcvr_diag_ln_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_NONE), &sl_usxgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_PCIE), &usxgmii_pcie_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_SGMII), &usxgmii_sgmii_xcvr_diag_ln_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_QSGMII), &usxgmii_sgmii_xcvr_diag_ln_vals},
-
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_XAUI, TYPE_PCIE), &xaui_pcie_xcvr_diag_ln_vals},
-};
-
-static const struct cdns_torrent_vals_entry pcs_cmn_vals_entries[] = {
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_NONE), &usb_phy_pcs_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_PCIE), &usb_phy_pcs_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_PCIE_ML), &usb_phy_pcs_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_SGMII), &usb_phy_pcs_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_QSGMII), &usb_phy_pcs_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USB, TYPE_DP), &usb_phy_pcs_cmn_vals},
-};
-
-static const struct cdns_torrent_vals_entry cmn_vals_entries[] = {
-	{CDNS_TORRENT_KEY(CLK_19_2_MHZ, CLK_19_2_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_19_2_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_25_MHZ, CLK_25_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_25_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_PCIE, NO_SSC), &dp_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_USB, NO_SSC), &sl_dp_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, INTERNAL_SSC), &sl_pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, NO_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, EXTERNAL_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, INTERNAL_SSC), &ml_pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, NO_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, EXTERNAL_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, INTERNAL_SSC), &pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, NO_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, EXTERNAL_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, INTERNAL_SSC), &pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, NO_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, EXTERNAL_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, INTERNAL_SSC), &pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_DP, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_XAUI, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, NO_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, EXTERNAL_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, INTERNAL_SSC), &ml_pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_NONE, NO_SSC), &sl_sgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, NO_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, EXTERNAL_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, INTERNAL_SSC), &sgmii_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_QSGMII, NO_SSC), &sl_sgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, NO_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, EXTERNAL_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, INTERNAL_SSC), &sgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_NONE, NO_SSC), &sl_qsgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, NO_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, EXTERNAL_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, INTERNAL_SSC), &qsgmii_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO_SSC), &sl_qsgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTERNAL_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTERNAL_SSC), &qsgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERNAL_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERNAL_SSC), &sl_usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERNAL_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERNAL_SSC), &usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXTERNAL_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INTERNAL_SSC), &usb_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, NO_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, EXTERNAL_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, INTERNAL_SSC), &sl_usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTERNAL_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTERNAL_SSC), &sl_usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC), &usb_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SSC), &xaui_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NONE, NO_SSC), &sl_usxgmii_156_25_no_ssc_cmn_vals},
-
-	/* Dual refclk */
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_PCIE, TYPE_USXGMII, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_SGMII, TYPE_USXGMII, NO_SSC), &ml_sgmii_pll1_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_QSGMII, TYPE_USXGMII, NO_SSC), &ml_sgmii_pll1_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_PCIE, NO_SSC), &ml_usxgmii_pll1_156_25_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_SGMII, NO_SSC), &ml_usxgmii_pll0_156_25_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_QSGMII, NO_SSC), &ml_usxgmii_pll0_156_25_no_ssc_cmn_vals},
-};
-
-static const struct cdns_torrent_vals_entry cdns_tx_ln_vals_entries[] = {
-	{CDNS_TORRENT_KEY(CLK_19_2_MHZ, CLK_19_2_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_19_2_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_25_MHZ, CLK_25_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_25_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_PCIE, NO_SSC), &dp_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_USB, NO_SSC), &dp_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_DP, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_XAUI, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_NONE, NO_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, NO_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, EXTERNAL_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, INTERNAL_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_QSGMII, NO_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, NO_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, EXTERNAL_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, INTERNAL_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_NONE, NO_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, NO_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, EXTERNAL_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, INTERNAL_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTERNAL_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTERNAL_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SSC), &xaui_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NONE, NO_SSC), &usxgmii_156_25_no_ssc_tx_ln_vals},
-
-	/* Dual refclk */
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_PCIE, TYPE_USXGMII, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_SGMII, TYPE_USXGMII, NO_SSC), &sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_QSGMII, TYPE_USXGMII, NO_SSC), &qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_PCIE, NO_SSC), &ml_usxgmii_156_25_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_SGMII, NO_SSC), &ml_usxgmii_156_25_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_QSGMII, NO_SSC), &ml_usxgmii_156_25_no_ssc_tx_ln_vals},
-};
-
-static const struct cdns_torrent_vals_entry cdns_rx_ln_vals_entries[] = {
-	{CDNS_TORRENT_KEY(CLK_19_2_MHZ, CLK_19_2_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_19_2_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_25_MHZ, CLK_25_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_25_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_PCIE, NO_SSC), &dp_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_USB, NO_SSC), &dp_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, NO_SSC), &ml_pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, EXTERNAL_SSC), &ml_pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, INTERNAL_SSC), &ml_pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_DP, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_XAUI, NO_SSC), &ml_pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, NO_SSC), &ml_pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, EXTERNAL_SSC), &ml_pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, INTERNAL_SSC), &ml_pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_NONE, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, EXTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, INTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_QSGMII, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, EXTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, INTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_NONE, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, EXTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, INTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SSC), &xaui_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NONE, NO_SSC), &usxgmii_156_25_no_ssc_rx_ln_vals},
-
-	/* Dual refclk */
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_PCIE, TYPE_USXGMII, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_SGMII, TYPE_USXGMII, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_QSGMII, TYPE_USXGMII, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_PCIE, NO_SSC), &ml_usxgmii_156_25_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_SGMII, NO_SSC), &ml_usxgmii_156_25_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_QSGMII, NO_SSC), &ml_usxgmii_156_25_no_ssc_rx_ln_vals},
-};
-
-static const struct cdns_torrent_data cdns_map_torrent = {
+static const struct tp_init_data cdns_map_torrent = {
 	.block_offset_shift = 0x2,
 	.reg_offset_shift = 0x2,
 	.mask_available_lanes = 0x0F,
-	.link_cmn_vals_tbl = {
-		.entries = link_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(link_cmn_vals_entries),
-	},
-	.xcvr_diag_vals_tbl = {
-		.entries = xcvr_diag_vals_entries,
-		.num_entries = ARRAY_SIZE(xcvr_diag_vals_entries),
-	},
-	.pcs_cmn_vals_tbl = {
-		.entries = pcs_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(pcs_cmn_vals_entries),
-	},
-	.cmn_vals_tbl = {
-		.entries = cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(cmn_vals_entries),
-	},
-	.tx_ln_vals_tbl = {
-		.entries = cdns_tx_ln_vals_entries,
-		.num_entries = ARRAY_SIZE(cdns_tx_ln_vals_entries),
-	},
-	.rx_ln_vals_tbl = {
-		.entries = cdns_rx_ln_vals_entries,
-		.num_entries = ARRAY_SIZE(cdns_rx_ln_vals_entries),
-	},
 };
 
-static const struct cdns_torrent_vals_entry j721e_phy_pma_cmn_vals_entries[] = {
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_NONE), &ti_usxgmii_phy_pma_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_PCIE), &ti_usxgmii_phy_pma_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_SGMII), &ti_usxgmii_phy_pma_cmn_vals},
-	{CDNS_TORRENT_KEY_ANYCLK(TYPE_USXGMII, TYPE_QSGMII), &ti_usxgmii_phy_pma_cmn_vals},
-};
-
-static const struct cdns_torrent_vals_entry ti_tx_ln_vals_entries[] = {
-	{CDNS_TORRENT_KEY(CLK_19_2_MHZ, CLK_19_2_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_19_2_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_25_MHZ, CLK_25_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_25_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_PCIE, NO_SSC), &dp_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_USB, NO_SSC), &dp_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_DP, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_XAUI, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_NONE, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, EXTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, INTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_QSGMII, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, EXTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, INTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_NONE, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, EXTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, INTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SSC), &ti_xaui_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NONE, NO_SSC), &usxgmii_156_25_no_ssc_tx_ln_vals},
-
-	/* Dual refclk */
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_PCIE, TYPE_USXGMII, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_SGMII, TYPE_USXGMII, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_QSGMII, TYPE_USXGMII, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_PCIE, NO_SSC), &ml_usxgmii_156_25_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_SGMII, NO_SSC), &ml_usxgmii_156_25_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_QSGMII, NO_SSC), &ml_usxgmii_156_25_no_ssc_tx_ln_vals},
-};
-
-static const struct cdns_torrent_data ti_j721e_map_torrent = {
-	.block_offset_shift = 0x0,
-	.reg_offset_shift = 0x1,
-	.mask_available_lanes = 0x0F,
-	.link_cmn_vals_tbl = {
-		.entries = link_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(link_cmn_vals_entries),
-	},
-	.xcvr_diag_vals_tbl = {
-		.entries = xcvr_diag_vals_entries,
-		.num_entries = ARRAY_SIZE(xcvr_diag_vals_entries),
-	},
-	.pcs_cmn_vals_tbl = {
-		.entries = pcs_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(pcs_cmn_vals_entries),
-	},
-	.phy_pma_cmn_vals_tbl = {
-		.entries = j721e_phy_pma_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(j721e_phy_pma_cmn_vals_entries),
-	},
-	.cmn_vals_tbl = {
-		.entries = cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(cmn_vals_entries),
-	},
-	.tx_ln_vals_tbl = {
-		.entries = ti_tx_ln_vals_entries,
-		.num_entries = ARRAY_SIZE(ti_tx_ln_vals_entries),
-	},
-	.rx_ln_vals_tbl = {
-		.entries = cdns_rx_ln_vals_entries,
-		.num_entries = ARRAY_SIZE(cdns_rx_ln_vals_entries),
-	},
-};
-
-/* TI J7200 (Torrent SD0805) */
-static const struct cdns_torrent_vals_entry ti_j7200_cmn_vals_entries[] = {
-	{CDNS_TORRENT_KEY(CLK_19_2_MHZ, CLK_19_2_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_19_2_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_25_MHZ, CLK_25_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_25_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_PCIE, NO_SSC), &dp_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_USB, NO_SSC), &sl_dp_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, INTERNAL_SSC), &sl_pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, NO_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, EXTERNAL_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, INTERNAL_SSC), &ml_pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, NO_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, EXTERNAL_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, INTERNAL_SSC), &pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, NO_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, EXTERNAL_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, INTERNAL_SSC), &pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, NO_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, EXTERNAL_SSC), &pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, INTERNAL_SSC), &pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_DP, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_XAUI, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, NO_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, EXTERNAL_SSC), &ml_pcie_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, INTERNAL_SSC), &ml_pcie_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_NONE, NO_SSC), &sl_sgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, NO_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, EXTERNAL_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, INTERNAL_SSC), &sgmii_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_QSGMII, NO_SSC), &sl_sgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, NO_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, EXTERNAL_SSC), &sgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, INTERNAL_SSC), &sgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_NONE, NO_SSC), &sl_qsgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, NO_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, EXTERNAL_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, INTERNAL_SSC), &qsgmii_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO_SSC), &sl_qsgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTERNAL_SSC), &qsgmii_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTERNAL_SSC), &qsgmii_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERNAL_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERNAL_SSC), &sl_usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERNAL_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERNAL_SSC), &usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXTERNAL_SSC), &usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INTERNAL_SSC), &usb_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, NO_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, EXTERNAL_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, INTERNAL_SSC), &sl_usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTERNAL_SSC), &sl_usb_100_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTERNAL_SSC), &sl_usb_100_int_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC), &usb_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SSC), &xaui_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NONE, NO_SSC), &sl_usxgmii_156_25_no_ssc_cmn_vals},
-
-	/* Dual refclk */
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_PCIE, TYPE_USXGMII, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_SGMII, TYPE_USXGMII, NO_SSC), &j7200_ml_sgmii_pll1_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_QSGMII, TYPE_USXGMII, NO_SSC), &j7200_ml_sgmii_pll1_100_no_ssc_cmn_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_PCIE, NO_SSC), &ml_usxgmii_pll1_156_25_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_SGMII, NO_SSC), &j7200_ml_usxgmii_pll0_156_25_no_ssc_cmn_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_QSGMII, NO_SSC), &j7200_ml_usxgmii_pll0_156_25_no_ssc_cmn_vals},
-};
-
-static const struct cdns_torrent_vals_entry ti_j7200_tx_ln_vals_entries[] = {
-	{CDNS_TORRENT_KEY(CLK_19_2_MHZ, CLK_19_2_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_19_2_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_25_MHZ, CLK_25_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_25_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_PCIE, NO_SSC), &dp_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_USB, NO_SSC), &dp_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_DP, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_XAUI, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, NO_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, EXTERNAL_SSC), NULL},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, INTERNAL_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_NONE, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, EXTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, INTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_QSGMII, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, NO_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, EXTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, INTERNAL_SSC), &ti_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_NONE, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, EXTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, INTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTERNAL_SSC), &ti_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTERNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC), &usb_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SSC), &ti_xaui_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NONE, NO_SSC), &usxgmii_156_25_no_ssc_tx_ln_vals},
-
-	/* Dual refclk */
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_PCIE, TYPE_USXGMII, NO_SSC), NULL},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_SGMII, TYPE_USXGMII, NO_SSC), &j7200_sgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_QSGMII, TYPE_USXGMII, NO_SSC), &j7200_qsgmii_100_no_ssc_tx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_PCIE, NO_SSC), &ml_usxgmii_156_25_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_SGMII, NO_SSC), &usxgmii_156_25_no_ssc_tx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_QSGMII, NO_SSC), &usxgmii_156_25_no_ssc_tx_ln_vals},
-};
-
-static const struct cdns_torrent_vals_entry ti_j7200_rx_ln_vals_entries[] = {
-	{CDNS_TORRENT_KEY(CLK_19_2_MHZ, CLK_19_2_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_19_2_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_25_MHZ, CLK_25_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_25_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_NONE, NO_SSC), &sl_dp_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_PCIE, NO_SSC), &dp_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_DP, TYPE_USB, NO_SSC), &dp_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_NONE, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_PCIE, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_SGMII, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_QSGMII, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_USB, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_DP, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE, TYPE_XAUI, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, EXTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_PCIE_ML, TYPE_USB, INTERNAL_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_NONE, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, EXTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_PCIE, INTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_QSGMII, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, NO_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, EXTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_SGMII, TYPE_USB, INTERNAL_SSC), &sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_NONE, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, EXTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_PCIE, INTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTERNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_SGMII, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTERNAL_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC), &usb_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SSC), &xaui_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NONE, NO_SSC), &usxgmii_156_25_no_ssc_rx_ln_vals},
-
-	/* Dual refclk */
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_PCIE, TYPE_USXGMII, NO_SSC), &pcie_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_SGMII, TYPE_USXGMII, NO_SSC), &j7200_sgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_156_25_MHZ, TYPE_QSGMII, TYPE_USXGMII, NO_SSC), &j7200_qsgmii_100_no_ssc_rx_ln_vals},
-
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_PCIE, NO_SSC), &ml_usxgmii_156_25_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_SGMII, NO_SSC), &usxgmii_156_25_no_ssc_rx_ln_vals},
-	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_100_MHZ, TYPE_USXGMII, TYPE_QSGMII, NO_SSC), &usxgmii_156_25_no_ssc_rx_ln_vals},
-};
-
-static const struct cdns_torrent_data ti_j7200_map_torrent = {
+static const struct tp_init_data ti_j72xx_map_torrent = {
 	.block_offset_shift = 0x0,
 	.reg_offset_shift = 0x1,
 	.mask_available_lanes = 0x0F,
-	.link_cmn_vals_tbl = {
-		.entries = link_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(link_cmn_vals_entries),
-	},
-	.xcvr_diag_vals_tbl = {
-		.entries = xcvr_diag_vals_entries,
-		.num_entries = ARRAY_SIZE(xcvr_diag_vals_entries),
-	},
-	.pcs_cmn_vals_tbl = {
-		.entries = pcs_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(pcs_cmn_vals_entries),
-	},
-	.phy_pma_cmn_vals_tbl = {
-		.entries = j721e_phy_pma_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(j721e_phy_pma_cmn_vals_entries),
-	},
-	.cmn_vals_tbl = {
-		.entries = ti_j7200_cmn_vals_entries,
-		.num_entries = ARRAY_SIZE(ti_j7200_cmn_vals_entries),
-	},
-	.tx_ln_vals_tbl = {
-		.entries = ti_j7200_tx_ln_vals_entries,
-		.num_entries = ARRAY_SIZE(ti_j7200_tx_ln_vals_entries),
-	},
-	.rx_ln_vals_tbl = {
-		.entries = ti_j7200_rx_ln_vals_entries,
-		.num_entries = ARRAY_SIZE(ti_j7200_rx_ln_vals_entries),
-	},
+	.usxgmii_refclk_rcv_out_en = true,
+	.rxda_des_clk_2x_en = true,
 };
 
 static const struct of_device_id cdns_torrent_phy_of_match[] = {
@@ -5734,11 +5440,11 @@ static const struct of_device_id cdns_torrent_phy_of_match[] = {
 	},
 	{
 		.compatible = "ti,j721e-serdes-10g",
-		.data = &ti_j721e_map_torrent,
+		.data = &ti_j72xx_map_torrent,
 	},
 	{
 		.compatible = "ti,j7200-serdes-10g",
-		.data = &ti_j7200_map_torrent,
+		.data = &ti_j72xx_map_torrent,
 	},
 	{}
 };
@@ -5757,4 +5463,4 @@ module_platform_driver(cdns_torrent_phy_driver);
 
 MODULE_AUTHOR("Cadence Design Systems, Inc.");
 MODULE_DESCRIPTION("Cadence Torrent PHY driver");
-MODULE_LICENSE("GPL v2");
+MODULE_LICENSE("GPL");

-- 
2.56.1

