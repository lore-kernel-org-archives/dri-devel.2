Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AA2606A337
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JMqLOKQm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AABA1122CA;
	Wed,  2 Dec 2026 15:10:40 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56DC61122CA
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 15:10:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 276621A180F;
 Wed,  2 Dec 2026 15:10:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E6CA66075F;
 Wed,  2 Dec 2026 15:10:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D422711EA1BFF; Wed, 02 Dec 2026 16:10:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796224229; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=VERkb1Cs3XFA/3FC+kgLlZIZOdzfE2lLT3yDrlCxyQY=;
 b=JMqLOKQmRu6meF4f7xvH9t+QAE8L4Iu3qpyjv6jVVhBVj0fvDT/D3xGscVyPPHepBtzM1A
 4Bz5Y95JSSi2yRWvvIdzExxyLEmBfKuwQdMEWTCl2GQkxebnDLOgXFfFqvqLwf9VjbLcbN
 Ncb3P/UY+JzHfyayi8muLeZvcX6WG8kLF46q1bSpJplNazHsJY0cND2rc99XWdvHr5Xv78
 Qplmj0AyqRMHyJ/cP12r7iD8FGw1y5q0pM63MBNIe99LQOhIA/cb/qWyrT1Ry3AzF4KrlH
 SJ0Cdugcf/kyPkA/rXYBLLuWceRug71qTQVvJ8vjsQEC6K4hybhtHZMDV5/WbQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:08:57 +0100
Subject: [PATCH v2 12/22] phy: cadence-torrent: use
 devm_of_clk_add_hw_provider()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-phy-cadence-torrent-ng-v2-12-0b493387347b@bootlin.com>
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

Use devm_of_clk_add_hw_provider() instead of of_clk_add_hw_provider()
so that the clock provider is unregistered automatically, both on driver
removal and on a late probe failure.

This lets us drop the now-unnecessary cdns_torrent_clk_cleanup() helper.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 6e48c315e6b1..59b61dd8e54a 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -2348,17 +2348,9 @@ int cdns_torrent_phy_configure_multilink(struct tp_data *tp_data)
 	return 0;
 }
 
-static void cdns_torrent_clk_cleanup(struct tp_data *tp_data)
-{
-	struct device *dev = tp_data->dev;
-
-	of_clk_del_provider(dev->of_node);
-}
-
 static int tp_clk_register(struct tp_data *tp_data)
 {
 	struct device *dev = tp_data->dev;
-	struct device_node *node = dev->of_node;
 	struct clk_hw_onecell_data *data;
 	int ret;
 
@@ -2387,9 +2379,9 @@ static int tp_clk_register(struct tp_data *tp_data)
 		return ret;
 	}
 
-	ret = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, data);
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
 	if (ret) {
-		dev_err(dev, "Failed to add clock provider: %s\n", node->name);
+		dev_err(dev, "Failed to add clock provider\n");
 		return ret;
 	}
 
@@ -2763,7 +2755,6 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	clk_disable_unprepare(tp_data->clk1);
 	clk_disable_unprepare(tp_data->clk);
 clk_cleanup:
-	cdns_torrent_clk_cleanup(tp_data);
 	return ret;
 }
 
@@ -2781,7 +2772,6 @@ static void cdns_torrent_phy_remove(struct platform_device *pdev)
 
 	clk_disable_unprepare(tp_data->clk1);
 	clk_disable_unprepare(tp_data->clk);
-	cdns_torrent_clk_cleanup(tp_data);
 }
 
 /* Multilink PCIe and USB Same SSC link configuration */

-- 
2.56.1

