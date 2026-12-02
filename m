Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FC7606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=plBiiIFO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 182671122C9;
	Wed,  2 Dec 2026 15:10:29 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79E0F1122C6
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 15:10:22 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4ACCC1A18E3;
 Wed,  2 Dec 2026 15:10:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 18B286075F;
 Wed,  2 Dec 2026 15:10:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4768811EA1BF8; Wed, 02 Dec 2026 16:10:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796224218; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=dyx9X2abr5gnJHvwGcmcAPljnEUB94YUS2kcqeSe8LU=;
 b=plBiiIFOjApBQTT0TnDIMbPWyF51/OzqrdQRyfrJlOCi3VsvldAPqKcECQ7ijfOosLRw6j
 EettoYV1C1He+cUSvMZjcKxaYtHB6FEVgYmOq9hRoIzoCCAC90Nvl35NFZWRlWkti8JLa0
 PBJbdMzeY7rvy7yn8dODeBaF1VuBBVSksfgr21CkCxQlGTsTPXXCzcrlASTcU9N0/iH6Mm
 bT4Ji/6SGsYl3HwZ83OxFirqVgCrMeEG9a1f6W3H+w4yIfDB3iBXXnRldVZ7lJZ6/jzDKz
 6YtKyw6kofnwJetElanhJ1cDLwI/9E/rEuCB6JbxB5dXu1E7uy52kRDueW/m1w==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:08:55 +0100
Subject: [PATCH v2 10/22] phy: cadence-torrent: drop diag_tx_drv from DP
 voltage coeff
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-phy-cadence-torrent-ng-v2-10-0b493387347b@bootlin.com>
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

The DRV_DIAG_TX_DRV register is always written with the same value
(0x0003) regardless of the voltage swing / pre-emphasis combination, so
the diag_tx_drv member of the DisplayPort voltage coefficient structure
only ever held a single constant and carried no information.

Remove the diag_tx_drv member and write the constant directly at the
call site, which also shrinks the coefficient table. Along the way, the
structure and table are renamed to tp_dp_vltg_coeff and
tp_dp_vltg_coeff_table for consistency with the rest of the driver.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 66 ++++++++++++-------------------
 1 file changed, 25 insertions(+), 41 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index d626e3780cf6..28627bd23445 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -445,9 +445,7 @@ static const struct cdns_torrent_vals *cdns_torrent_get_tbl_vals(const struct cd
  * coefficients, for particular voltage swing and pre-emphasis level. Values
  * are shared across all physical lanes.
  */
-struct coefficients {
-	/* Value of DRV_DIAG_TX_DRV register to use */
-	u16 diag_tx_drv;
+struct tp_dp_vltg_coeff {
 	/* Value of TX_TXCC_MGNFS_MULT_000 register to use */
 	u16 mgnfs_mult;
 	/* Value of TX_TXCC_CPOST_MULT_00 register to use */
@@ -458,53 +456,40 @@ struct coefficients {
  * Array consists of values of voltage-related registers for sd0801 PHY. A value
  * of 0xFFFF is a placeholder for invalid combination, and will never be used.
  */
-static const struct coefficients vltg_coeff[4][4] = {
+static const struct tp_dp_vltg_coeff tp_dp_vltg_coeff_table[4][4] = {
 	/* voltage swing 0, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x002A,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x001F,
-		 .cpost_mult = 0x0014},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0012,
-		 .cpost_mult = 0x0020},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x002A}
+	{
+		{ .mgnfs_mult = 0x002A, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x001F, .cpost_mult = 0x0014 },
+		{ .mgnfs_mult = 0x0012, .cpost_mult = 0x0020 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x002A },
 	},
 
 	/* voltage swing 1, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x001F,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0013,
-		 .cpost_mult = 0x0012},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x001F},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x001F, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x0013, .cpost_mult = 0x0012 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x001F },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	},
 
 	/* voltage swing 2, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0013,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x0013},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x0013, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x0013 },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	},
 
 	/* voltage swing 3, pre-emphasis 0->3 */
-	{	{.diag_tx_drv = 0x0003, .mgnfs_mult = 0x0000,
-		 .cpost_mult = 0x0000},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF},
-		{.diag_tx_drv = 0xFFFF, .mgnfs_mult = 0xFFFF,
-		 .cpost_mult = 0xFFFF}
+	{
+		{ .mgnfs_mult = 0x0000, .cpost_mult = 0x0000 },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
+		{ .mgnfs_mult = 0xFFFF, .cpost_mult = 0xFFFF },
 	}
 };
 
-
 static void tp_reg_base_init(const struct tp_data *tp_data, u32 block_offset,
 			     struct tp_reg_base *ctx)
 {
@@ -1420,11 +1405,10 @@ static void tp_dp_set_voltages(const struct tp_data *tp_data, const struct tp_li
 		tp_reg_set_bits(reg_base, TX_DIAG_ACYA, TX_DIAG_ACYA_HBDC_MASK);
 
 		tp_reg_write(reg_base, TX_TXCC_CTRL, 0x08A4);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].diag_tx_drv;
-		tp_reg_write(reg_base, DRV_DIAG_TX_DRV, val);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].mgnfs_mult;
+		tp_reg_write(reg_base, DRV_DIAG_TX_DRV, 0x0003);
+		val = tp_dp_vltg_coeff_table[dp->voltage[lane]][dp->pre[lane]].mgnfs_mult;
 		tp_reg_write(reg_base, TX_TXCC_MGNFS_MULT_000, val);
-		val = vltg_coeff[dp->voltage[lane]][dp->pre[lane]].cpost_mult;
+		val = tp_dp_vltg_coeff_table[dp->voltage[lane]][dp->pre[lane]].cpost_mult;
 		tp_reg_write(reg_base, TX_TXCC_CPOST_MULT_00, val);
 
 		/*

-- 
2.56.1

