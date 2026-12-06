Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07404606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 03:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTK+Wyx7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59FCD10E1BA;
	Sun,  6 Dec 2026 03:08:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BFA110E2B7
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:08:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3CE26453D1;
 Sun,  6 Dec 2026 03:08:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796526517;
 b=3rqg23fhCnj57RCrcA3FDmzlN4dctIG+iEZi7Ks+Se/i9IWznB1JpNwrTNGyWFIHr9B/
 W9q7nK+t3R5Od2DdVSfg2aK0qzRAZ4xR8mce1fUSZUkLcOvTSQUm5IX/4+XsCBWkpl0B3
 9w/+MnmkRTWFROW+KdU79dUdyyFFbSkXMXVK1ZKBWfquqor0h9DiF07AIvHSrljTMAWtE
 DY6kVjnzZj9+R/HIaymIPyBMwhuGKvXOzkgafd+gYEf8ns2eLjY6CRzIbZzvYL4XUKAn4
 gN04eFRRMdGxYGdA8RmEZV3V7aJd23aNxWWTDc3e+t+DdKlh2QnjsbOINsJ9V+mttHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796526517;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=b8KPWXDG1NQS7g6hC++EAdIamdUvjXz6tD3WD+hA2lM=;
 b=e4IwIZVqOwTL4iTSrHjlIy7hToV1/SxgCy+LZ3do7W5kpuusaSzwIMkLYhkDxxML5Yd1
 c30hWDJC3ajJKaHhGdoE2LftWFBiAhMTriid6xWkH2Za0Agb1cwDLWFqL9OuE2P3PkItR
 PzN5OqyHCKY4BOnWE5E4fnKsKlaEKM8OW79TG2J4p2VlU9+e0/lwzBgh/UuS3CcXe0mmV
 1sihzeEPR2kciFG/igKtje9xn/Pu0WE9r3SKPSM8dvbevpbDdDenVdN8l8UqrUGIIRXhC
 qu8XnlcNtowdeu3pvzFVJmOb3B0lWa59zlCHP1/mQNdJqY4m3aRC2lgkrwKAn4NCiGA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1393B1F00A10;
 Sun,  6 Dec 2026 03:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796526517;
 bh=b8KPWXDG1NQS7g6hC++EAdIamdUvjXz6tD3WD+hA2lM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=XTK+Wyx7l6nKrH3PsC9CLhLeoN2fD01+vqLqSXXTlrm/dXkCk8ukeI9JFAJ5euccY
 9fSYNodCGBwQMm7y1ZoIoxRsTl6vHYBf/z7bsErMxZJgK/fheK8CAhreG2pzKpgAH4
 +Cvske4tTZnrp3JbB8oLEePuHIy+HKobAZLHdjIYmCWLVpjxIypVlb26OmtvLLYF2l
 JqhscvsPhe513SiuWtHaOQF8QT+ZtjrAMuU9ALoYeKolKWlQ9W7yPJiwKYvu7jXeeD
 uXOTZmSj/LXTx7dtMKE9vP7/0bdfAzARmvE3EDBP7r1mcK5H6zWIK/WLrEXIQHhvtC
 Ljsj66KeqnGLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9315E50590;
 Sun,  6 Dec 2026 03:08:35 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?=
 <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:35 +0100
Subject: [PATCH 4/5] drm/rockchip: lvds: Add RK3128 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
In-Reply-To: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Albert Esteve <aesteve@redhat.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526513; l=4959;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=efs9adSRzv2qEJO7g5556RvJ1oxQohLn94NUZnvvGUY=;
 b=KOsihv/1J3XlMnEYkCTBD6pVLTTt7vm41+tiF9sWeWOCl2A8yyD3RKDz+8obyxLfzoNkmTCft
 +bSb/PN7p9JCG1v+wh9cXGKOqtgXFwNnzKnA2tqmbWbUzO3kfWy2Gpk
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?=
 <matemolnar88@gmail.com>
Content-Transfer-Encoding: 8bit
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
Reply-To: matemolnar88@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Molnár Máté <matemolnar88@gmail.com>

The RK3126/RK3128 LVDS transmitter works like the PX30 one: the
serializer is part of the shared MIPI/LVDS Inno D-PHY, and the LVDS
mode, P2S, MSB select and data format bits live in GRF_LVDS_CON0. There
is only one VOP, so there is no source select. The register layout comes
from the Rockchip 4.4 BSP rk3126_lvds_enable().

Move the D-PHY setup out of px30_lvds_probe() into a helper and use it
as the RK3128 probe function.

Tested on a Denver TAQ-10162 tablet (RK3126, 1024x600 LVDS panel).

Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_lvds.c | 73 +++++++++++++++++++++++++++-----
 drivers/gpu/drm/rockchip/rockchip_lvds.h |  6 +++
 2 files changed, 69 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/rockchip/rockchip_lvds.c
index 231258974..a187e1caf 100644
--- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
+++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
@@ -422,6 +422,43 @@ struct drm_encoder_helper_funcs px30_lvds_encoder_helper_funcs = {
 	.atomic_check = rockchip_lvds_encoder_atomic_check,
 };
 
+/*
+ * RK3126/RK3128: the LVDS serializer sits in the shared MIPI/LVDS Inno D-PHY
+ * and its mode bits are in GRF_LVDS_CON0. There is a single VOP, so there is
+ * no source select.
+ */
+static void rk3128_lvds_encoder_enable(struct drm_encoder *encoder)
+{
+	struct rockchip_lvds *lvds = encoder_to_lvds(encoder);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(lvds->dev);
+	if (ret < 0) {
+		DRM_DEV_ERROR(lvds->dev, "failed to get pm runtime: %d\n", ret);
+		return;
+	}
+
+	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
+		     RK3128_LVDS_P2S_EN(1) | RK3128_LVDS_MODE_EN(1) |
+		     RK3128_LVDS_MSBSEL(1) | RK3128_LVDS_FORMAT(lvds->format));
+}
+
+static void rk3128_lvds_encoder_disable(struct drm_encoder *encoder)
+{
+	struct rockchip_lvds *lvds = encoder_to_lvds(encoder);
+
+	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
+		     RK3128_LVDS_P2S_EN(0) | RK3128_LVDS_MODE_EN(0));
+	pm_runtime_put(lvds->dev);
+}
+
+static const
+struct drm_encoder_helper_funcs rk3128_lvds_encoder_helper_funcs = {
+	.enable = rk3128_lvds_encoder_enable,
+	.disable = rk3128_lvds_encoder_disable,
+	.atomic_check = rockchip_lvds_encoder_atomic_check,
+};
+
 static int rk3288_lvds_probe(struct platform_device *pdev,
 			     struct rockchip_lvds *lvds)
 {
@@ -456,19 +493,11 @@ static int rk3288_lvds_probe(struct platform_device *pdev,
 	return 0;
 }
 
-static int px30_lvds_probe(struct platform_device *pdev,
-			   struct rockchip_lvds *lvds)
+static int rockchip_lvds_dphy_init(struct platform_device *pdev,
+				   struct rockchip_lvds *lvds)
 {
 	int ret;
 
-	/* MSB */
-	ret =  regmap_update_bits(lvds->grf, PX30_LVDS_GRF_PD_VO_CON1,
-				  PX30_LVDS_MSBSEL(1),
-				  PX30_LVDS_MSBSEL(1));
-	if (ret)
-		return ret;
-
-	/* PHY */
 	lvds->dphy = devm_phy_get(&pdev->dev, "dphy");
 	if (IS_ERR(lvds->dphy))
 		return PTR_ERR(lvds->dphy);
@@ -484,6 +513,26 @@ static int px30_lvds_probe(struct platform_device *pdev,
 	return phy_power_on(lvds->dphy);
 }
 
+static int px30_lvds_probe(struct platform_device *pdev,
+			   struct rockchip_lvds *lvds)
+{
+	int ret;
+
+	/* MSB */
+	ret =  regmap_update_bits(lvds->grf, PX30_LVDS_GRF_PD_VO_CON1,
+				  PX30_LVDS_MSBSEL(1),
+				  PX30_LVDS_MSBSEL(1));
+	if (ret)
+		return ret;
+
+	return rockchip_lvds_dphy_init(pdev, lvds);
+}
+
+static const struct rockchip_lvds_soc_data rk3128_lvds_data = {
+	.probe = rockchip_lvds_dphy_init,
+	.helper_funcs = &rk3128_lvds_encoder_helper_funcs,
+};
+
 static const struct rockchip_lvds_soc_data rk3288_lvds_data = {
 	.probe = rk3288_lvds_probe,
 	.helper_funcs = &rk3288_lvds_encoder_helper_funcs,
@@ -495,6 +544,10 @@ static const struct rockchip_lvds_soc_data px30_lvds_data = {
 };
 
 static const struct of_device_id rockchip_lvds_dt_ids[] = {
+	{
+		.compatible = "rockchip,rk3128-lvds",
+		.data = &rk3128_lvds_data
+	},
 	{
 		.compatible = "rockchip,rk3288-lvds",
 		.data = &rk3288_lvds_data
diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.h b/drivers/gpu/drm/rockchip/rockchip_lvds.h
index 2d92447d8..1a2d639cb 100644
--- a/drivers/gpu/drm/rockchip/rockchip_lvds.h
+++ b/drivers/gpu/drm/rockchip/rockchip_lvds.h
@@ -109,6 +109,12 @@
 #define LVDS_VESA_18				2
 #define LVDS_JEIDA_18				3
 
+#define RK3128_GRF_LVDS_CON0			0x150
+#define   RK3128_LVDS_P2S_EN(val)		FIELD_PREP_WM16(BIT(9), (val))
+#define   RK3128_LVDS_MODE_EN(val)		FIELD_PREP_WM16(BIT(6), (val))
+#define   RK3128_LVDS_MSBSEL(val)		FIELD_PREP_WM16(BIT(3), (val))
+#define   RK3128_LVDS_FORMAT(val)		FIELD_PREP_WM16(GENMASK(2, 1), (val))
+
 #define PX30_LVDS_GRF_PD_VO_CON0		0x434
 #define   PX30_LVDS_TIE_CLKS(val)		FIELD_PREP_WM16(BIT(8), (val))
 #define   PX30_LVDS_INVERT_CLKS(val)		FIELD_PREP_WM16(BIT(9), (val))

-- 
2.43.0


