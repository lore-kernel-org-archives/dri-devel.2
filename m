Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D24606A69C
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3wGQjJr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13EEB10F067;
	Mon, 28 Dec 2026 17:29:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 396E310F07B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1854943336;
 Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798478978;
 b=kXFoieSn8sm8urscdDlxXCj5ipqnnrqycxTeV0+G/Jx13o3+xwJu8kGBCl1+UEYGUMZI
 OmFiaLf/DfVSc2d8TqWkQCbDSfFpVgay1xFH6FpSGuFvx8JyawP1gACtWgcTRpvV+SK+i
 e8Vaf4Hmn7wpnJVsmqbT5JWVelkn4bx6i+PFwXLmNGxgk4P1tMA8Omlco+swCyOPUrRAU
 +zv5beoSkuhChfyDahoXEYYnQJ1M1rlwuGbKMseLXzTimZlYIH3hWQOPjQ9iHyEp4GTbm
 1IjIUI2HiLG8epKHLyznRQx8gAJUiL2Ylj770UYBDU/DIYe4x6batPZltaO8fdEgkyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798478978;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=eSaQKQGSQen79HbfcfVgKk/xxaeJW4bNWf9svY1ct0U=;
 b=o9X6S9csqVX84ZtaouTnoFMR1Lgc2yT4AFvD95MKoM8TEc3VOuvan4W9LPgrFrUgO3TO
 y4njgrSNRFoHgtDjAN57rCjZPBiAoFX74O4BzCP4fwOctC/gZdZlXDfke8MBw9Dg5HXyY
 1sUBAeObZa+XfGRlDVU9PNimSzempnBmKsuwBDap7RWBUE2j8DSqc6iVna7XduC+ZdqqO
 O81LFq+TTeIwqD7+qkG9XikT85sXCzVpqrQ5aw98UDyB4bFclrXNDdOQ3KG2fNQ4bNLLJ
 dRfThC8waJqXAxhYmA+4iVxJWEDOcC09sUcE40WUld95wq9iqwymSOIeJfvFbwc+czw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1A7641F000DC;
 Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478977;
 bh=eSaQKQGSQen79HbfcfVgKk/xxaeJW4bNWf9svY1ct0U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=K3wGQjJrHMIDXnCOMsJRovXBEC6cFYrc2MAb5k2mmiSwogHjDX++LDKw0LW+Jblzd
 SZrtng2LwFG4GpBnbALRmEt/qAVSo6ZVAfNyXSo97yn5ST2Lm+u0vFDGdw12BJlySS
 UdT1jiCqk4b975M3RCOemSHmTebadX3Bl+nifhDAAEHWzTxkn8CsjOxJi96PnXuxQN
 rK1R7AYp8EfZh1YBYEG6Z1lLwAx4ePdfuIj12YMpvLlIXtq2DU6p5dBcFLEjxvnj57
 J6KqTgQv/PrMkcCbatvPqY4phe42xozJD1S+Wy0kPzhgUZXPcF4XUfVsp35fHlrbLZ
 JdwIT29lm0p/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 97E1858422;
 Mon, 28 Dec 2026 17:29:36 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:41 +0100
Subject: [PATCH v7 04/11] phy: amlogic: rename Meson8 HDMI TX PHY driver to
 be SoC-generic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-4-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7305;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=Jb4eiFBp5J8bB7sHkzzQgVwIpLkwV/ZcHbbNBZO1qio=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnIoq5kQZjZ2/Ck7LXt1RvTwmNShUtcye8aP/zEMn5
 ANnCPZ3lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABMpP8XI0Cp9tXJTmtGFry3z
 rnjMT9VrT46qlPBL7vzy5tUcxandRgx/ZSWb/1Qsm1twscR63qX1p1Ps12zXsdgiU6rRcGtB11I
 ODgA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The HDMI TX PHY driver is currently named after the Meson8 family
(Meson8, Meson8b and Meson8m2), but the same IP block is found, with
SoC-specific register programming, on the newer GXBB, GXL, GXM and
G12A SoCs.

In preparation for adding support for these SoCs, make the driver
generic:

 - rename phy-meson8-hdmi-tx.c to phy-meson-hdmi-tx.c
 - rename the Kconfig symbol PHY_MESON8_HDMI_TX to PHY_MESON_HDMI_TX
   and update the Makefile accordingly
 - drop the "(ARCH_MESON && ARM)" dependency in favour of
   "ARCH_MESON", since the driver is no longer ARM32-only, and
   select GENERIC_PHY
 - rename the phy_meson8_hdmi_tx_* symbols to meson_hdmi_phy_*
 - update the platform driver name, the Kconfig help text and the
   module description
 - drop the unused <linux/property.h> include

No functional change intended: the only supported compatible remains
"amlogic,meson8-hdmi-tx-phy".

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/phy/amlogic/Kconfig                        |  9 ++--
 drivers/phy/amlogic/Makefile                       |  2 +-
 .../{phy-meson8-hdmi-tx.c => phy-meson-hdmi-tx.c}  | 54 +++++++++++-----------
 3 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
index ce7ba3eb2a8e..294996869e83 100644
--- a/drivers/phy/amlogic/Kconfig
+++ b/drivers/phy/amlogic/Kconfig
@@ -2,14 +2,15 @@
 #
 # Phy drivers for Amlogic platforms
 #
-config PHY_MESON8_HDMI_TX
-	tristate "Meson8, Meson8b and Meson8m2 HDMI TX PHY driver"
-	depends on (ARCH_MESON && ARM) || COMPILE_TEST
+config PHY_MESON_HDMI_TX
+	tristate "Meson HDMI TX PHY driver"
+	depends on ARCH_MESON || COMPILE_TEST
 	depends on OF
+	select GENERIC_PHY
 	select MFD_SYSCON
 	help
 	  Enable this to support the HDMI TX PHYs found in Meson8,
-	  Meson8b and Meson8m2 SoCs.
+	  Meson8b, Meson8m2, GXBB, GXL, GXM and G12A SoCs.
 	  If unsure, say N.
 
 config PHY_MESON8B_USB2
diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
index 91e3b9790c03..2611ec8a056d 100644
--- a/drivers/phy/amlogic/Makefile
+++ b/drivers/phy/amlogic/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
-obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+= phy-meson8-hdmi-tx.o
+obj-$(CONFIG_PHY_MESON_HDMI_TX)			+= phy-meson-hdmi-tx.o
 obj-$(CONFIG_PHY_MESON8B_USB2)			+= phy-meson8b-usb2.o
 obj-$(CONFIG_PHY_MESON_GXL_USB2)		+= phy-meson-gxl-usb2.o
 obj-$(CONFIG_PHY_MESON_G12A_USB2)		+= phy-meson-g12a-usb2.o
diff --git a/drivers/phy/amlogic/phy-meson8-hdmi-tx.c b/drivers/phy/amlogic/phy-meson-hdmi-tx.c
similarity index 68%
rename from drivers/phy/amlogic/phy-meson8-hdmi-tx.c
rename to drivers/phy/amlogic/phy-meson-hdmi-tx.c
index f6b5df74a58f..e4e606ab4eef 100644
--- a/drivers/phy/amlogic/phy-meson8-hdmi-tx.c
+++ b/drivers/phy/amlogic/phy-meson-hdmi-tx.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
- * Meson8, Meson8b and Meson8m2 HDMI TX PHY.
+ * Amlogic Meson HDMI TX PHY driver
+ * (Meson8/8b/8m2)
  *
  * Copyright (C) 2021 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
  */
@@ -13,7 +14,6 @@
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
-#include <linux/property.h>
 #include <linux/regmap.h>
 
 /*
@@ -32,30 +32,30 @@
 
 #define HHI_HDMI_PHY_CNTL2				0x3a8
 
-struct phy_meson8_hdmi_tx_priv {
+struct meson_hdmi_phy {
 	struct regmap		*hhi;
 	struct clk		*tmds_clk;
 };
 
-static int phy_meson8_hdmi_tx_init(struct phy *phy)
+static int meson_hdmi_phy_init(struct phy *phy)
 {
-	struct phy_meson8_hdmi_tx_priv *priv = phy_get_drvdata(phy);
+	struct meson_hdmi_phy *priv = phy_get_drvdata(phy);
 
 	return clk_prepare_enable(priv->tmds_clk);
 }
 
-static int phy_meson8_hdmi_tx_exit(struct phy *phy)
+static int meson_hdmi_phy_exit(struct phy *phy)
 {
-	struct phy_meson8_hdmi_tx_priv *priv = phy_get_drvdata(phy);
+	struct meson_hdmi_phy *priv = phy_get_drvdata(phy);
 
 	clk_disable_unprepare(priv->tmds_clk);
 
 	return 0;
 }
 
-static int phy_meson8_hdmi_tx_power_on(struct phy *phy)
+static int meson_hdmi_phy_power_on(struct phy *phy)
 {
-	struct phy_meson8_hdmi_tx_priv *priv = phy_get_drvdata(phy);
+	struct meson_hdmi_phy *priv = phy_get_drvdata(phy);
 	unsigned int i;
 	u16 hdmi_ctl0;
 
@@ -85,9 +85,9 @@ static int phy_meson8_hdmi_tx_power_on(struct phy *phy)
 	return 0;
 }
 
-static int phy_meson8_hdmi_tx_power_off(struct phy *phy)
+static int meson_hdmi_phy_power_off(struct phy *phy)
 {
-	struct phy_meson8_hdmi_tx_priv *priv = phy_get_drvdata(phy);
+	struct meson_hdmi_phy *priv = phy_get_drvdata(phy);
 
 	regmap_write(priv->hhi, HHI_HDMI_PHY_CNTL0,
 		     FIELD_PREP(HHI_HDMI_PHY_CNTL0_HDMI_CTL1, 0x0841) |
@@ -96,18 +96,18 @@ static int phy_meson8_hdmi_tx_power_off(struct phy *phy)
 	return 0;
 }
 
-static const struct phy_ops phy_meson8_hdmi_tx_ops = {
-	.init		= phy_meson8_hdmi_tx_init,
-	.exit		= phy_meson8_hdmi_tx_exit,
-	.power_on	= phy_meson8_hdmi_tx_power_on,
-	.power_off	= phy_meson8_hdmi_tx_power_off,
+static const struct phy_ops meson_hdmi_phy_ops = {
+	.init		= meson_hdmi_phy_init,
+	.exit		= meson_hdmi_phy_exit,
+	.power_on	= meson_hdmi_phy_power_on,
+	.power_off	= meson_hdmi_phy_power_off,
 	.owner		= THIS_MODULE,
 };
 
-static int phy_meson8_hdmi_tx_probe(struct platform_device *pdev)
+static int meson_hdmi_phy_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
-	struct phy_meson8_hdmi_tx_priv *priv;
+	struct meson_hdmi_phy *priv;
 	struct phy_provider *phy_provider;
 	struct resource *res;
 	struct phy *phy;
@@ -128,7 +128,7 @@ static int phy_meson8_hdmi_tx_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->tmds_clk))
 		return PTR_ERR(priv->tmds_clk);
 
-	phy = devm_phy_create(&pdev->dev, np, &phy_meson8_hdmi_tx_ops);
+	phy = devm_phy_create(&pdev->dev, np, &meson_hdmi_phy_ops);
 	if (IS_ERR(phy))
 		return PTR_ERR(phy);
 
@@ -140,21 +140,21 @@ static int phy_meson8_hdmi_tx_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(phy_provider);
 }
 
-static const struct of_device_id phy_meson8_hdmi_tx_of_match[] = {
+static const struct of_device_id meson_hdmi_phy_of_match[] = {
 	{ .compatible = "amlogic,meson8-hdmi-tx-phy" },
 	{ /* sentinel */ }
 };
-MODULE_DEVICE_TABLE(of, phy_meson8_hdmi_tx_of_match);
+MODULE_DEVICE_TABLE(of, meson_hdmi_phy_of_match);
 
-static struct platform_driver phy_meson8_hdmi_tx_driver = {
-	.probe	= phy_meson8_hdmi_tx_probe,
+static struct platform_driver meson_hdmi_phy_driver = {
+	.probe	= meson_hdmi_phy_probe,
 	.driver	= {
-		.name		= "phy-meson8-hdmi-tx",
-		.of_match_table	= phy_meson8_hdmi_tx_of_match,
+		.name		= "meson-hdmi-tx-phy",
+		.of_match_table	= meson_hdmi_phy_of_match,
 	},
 };
-module_platform_driver(phy_meson8_hdmi_tx_driver);
+module_platform_driver(meson_hdmi_phy_driver);
 
 MODULE_AUTHOR("Martin Blumenstingl <martin.blumenstingl@googlemail.com>");
-MODULE_DESCRIPTION("Meson8, Meson8b and Meson8m2 HDMI TX PHY driver");
+MODULE_DESCRIPTION("Amlogic Meson HDMI TX PHY driver");
 MODULE_LICENSE("GPL v2");

-- 
2.56.1


