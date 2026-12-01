Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09976606A68A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:24:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34E9D10E732;
	Tue,  1 Dec 2026 09:24:43 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022112.outbound.protection.outlook.com [40.107.75.112])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79B7310E732
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:24:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mXmFYYE4Y2p/6WF5pQQnbToy1bUHN5/ztvvukaXhlYkaPA2bkpEVPLv5U3vKAQY+xJLmPCFZVQIBDuYzrnH4uJ7pPT+ArIZI8ZLyJ6DjpOYXRxtZcuIaHRZYj0vcQXUqggC/xp+K0Mj0qvZNga/8TS4VMfBUgETf9xWeF5gLKUbohMM2w9HpN9vyK8dIaRwgpJYeTCFksJKj1Y0W357/6twyoIgyn61AZjcrqk7XDK52kJEKmuBxN7HHUr92MadxtfpV9snkB2BCWsvuqjP+i3iTUXt9vfDGhkZBN9SYiQhxGlcxrq/rA3pXfppxU590nIgQN586rXNGLBL3kh4zbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yzqSAQNUEQ6eZ7cJyJ2NhrpWIIrU4oQL5yUSi+1cKhU=;
 b=r3+pLJF+otmCtZcEsqs76xqeh8IUsW5eQmv4Pb/sEr/jykS+L9hdVhBHXCaWPRaOgZFZwgwAtSNdV9wEii7IdhD+2K/c3bokBUKU/HPn9DHJIHMP7pJuXL/opoPhl1ZzzZQNVuoywWqAr6fecproe8RT1h5ogbDYpnKcd0rm/eNBINhojLdhiVQ2sSAvgZBrbGPjOZnc8r65ksQJQdAAVYePpjV+tgEgaP02qZ5T5txLJlLjG4kEia3gBabEZLtqidoGdjZwCK6kY4wCXoBkoGU02kpmCiE3F0DTybUvBYAitZIDSK1y+wzU5mIgdx6fu+gvrVI0e7RPEgDLlJ3oQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from JH0PR04CA0019.apcprd04.prod.outlook.com (2603:1096:990:78::29)
 by SEYPR06MB5790.apcprd06.prod.outlook.com (2603:1096:101:b9::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Tue, 1 Dec 2026
 09:24:35 +0000
Received: from SG1PEPF000082E1.apcprd02.prod.outlook.com
 (2603:1096:990:78:cafe::10) by JH0PR04CA0019.outlook.office365.com
 (2603:1096:990:78::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 09:24:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E1.mail.protection.outlook.com (10.167.240.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:24:34 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id D7AB940920E2;
 Tue,  1 Dec 2026 17:24:32 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau <liviu.dudau@arm.com>,
 Russell King <linux@armlinux.org.uk>, dri-devel@lists.freedesktop.org
Cc: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 Wuyi.Shen@cixtech.com
Subject: [PATCH v7 3/4] drm/komeda: Use the bridge connector
Date: Tue,  1 Dec 2026 17:24:31 +0800
Message-Id: <20261201092432.387696-4-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201092432.387696-1-Luo.Liu@cixtech.com>
References: <20261201092432.387696-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E1:EE_|SEYPR06MB5790:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 318c3940-ab58-4690-2301-08df4f8ce9e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|42112799006|82310400026|376014|1800799024|7416014|36860700016|22082099003|18002099003|56012099006|261009220027099003|261021121427099003|261022075727099003|261009221227099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261009221727099003|261102123227099003|261009223327099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: V+jmOxWyF9V8wV3KpkOzVwMlhN4ZNq5kpXS01ufVZqwOgWrgnhKNR/gsFkZEf9pqYLtCrfIlyngnf6GY1EBjVBIafsNYJ4+HJTR2c035iBgbHBgnxk6YgYUeBGsArAvAA+M3XzIzpAIQGt4+7347cirKPYN7LRXw+f0oaHafgaBRAKnPhWw1i4wTlccUQ1llhtoFzJpWdgkA/5aIVo3Kc6w8bYx3JCU2LImqj3sKqfZ1tDfaMg6PrAaSgqY+dEPfXx7hEwPyZnY5kflFbQ3AHoyTiMQ8zQ4W4DCtkZkn900BWTkajI4dqMr5edhbVRlDumh18owwN20MbT0UOaruMpfsf28ky6NiWoQi5WwNU8jz/70P3tm5VOEqLYRK2DFmtlG5yzHh2yBobVhNaoXnAHLR7pisq3CERzdCIkcUIeg8W4k3DEuWWoWuH/MACxa2VS8d4RzrTI7DxCS6q7fd1wDmGM7JWR/tNfhRBz8UtXHFBCUui0Hql3mEwvc7pB/JRhIYo/xCGzY24SI7JmNI9bXIXUerRQ4kxEtnCqBZzfZodf66fICtU1a125qUxL7sQR91nvHGJ+JdxUOsLViIgk3UEN8oREy57jYXdpy48yqxskGM3PQZ+dVpj9J7RH3UP8n9T+fFPazNhsAgWH24WACuPG6e2GptUZpZSuVxcyFORV332DubGeCPa4ThY+kIr79K3PpN9IKtrkvS2/wCuQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(42112799006)(82310400026)(376014)(1800799024)(7416014)(36860700016)(22082099003)(18002099003)(56012099006)(261009220027099003)(261021121427099003)(261022075727099003)(261009221227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261009221727099003)(261102123227099003)(261009223327099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: A5WdXZQvBPH8t3k34j02Qw4gDwKPVcqyreVzRq80l52XF0aqApdlkYIJBGUutnE09eV1bxRKDE628m1sYgr33d0soIHcPfDcZoGAVBDKD1HOgz365QJVK5GQBQUzYpM1d/vNCSTpEKeDiXsdnAXwBYpzF2CL/0V6aEDEk9iskVAwTdSjmGCDiwVvJpnhdQwF9Z1qBsDMWfKUtxfBncb4bSWuXLVeszZk98B5CFesiC5Wt05dF1XamSz4gMu7hEUTU4ZvmQT/I7rNYyVOuggm4WicLN7WbMzHrTbWBQcs3/+yEPrAIdl01HopTR0f5bZ1hoLPXdcAGf+dODCm1gNKirSr5mhhHTpH0WVDy1WSMBjEmxHrOwZfL5kBp+a8wlV8pjzlJ87vs0wH0TfGcB9z+NdSwv0TzLXgxbHkNVnriMl2ZDCcpCcluLLfqP2npFrC
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:24:34.6544 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 318c3940-ab58-4690-2301-08df4f8ce9e8
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG1PEPF000082E1.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR06MB5790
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bridges following the new DRM bridge model no longer create a connector
themselves: the display driver has to attach them with
DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
chain with drm_bridge_connector_init().

Convert komeda to that model, so it keeps working with bridges that
have moved to the new one.

Select DRM_BRIDGE_CONNECTOR for drm_bridge_connector_init() and
DRM_DISPLAY_HELPER, as the bridge connector is only visible when the
display helper is enabled.

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 drivers/gpu/drm/arm/display/Kconfig              |  2 ++
 drivers/gpu/drm/arm/display/komeda/komeda_crtc.c | 12 +++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/arm/display/Kconfig b/drivers/gpu/drm/arm/display/Kconfig
index 415c10a6374b..d88fdd3808be 100644
--- a/drivers/gpu/drm/arm/display/Kconfig
+++ b/drivers/gpu/drm/arm/display/Kconfig
@@ -6,6 +6,8 @@ config DRM_KOMEDA
 	select DRM_CLIENT_SELECTION
 	select DRM_KMS_HELPER
 	select DRM_GEM_DMA_HELPER
+	select DRM_DISPLAY_HELPER
+	select DRM_BRIDGE_CONNECTOR
 	select VIDEOMODE_HELPERS
 	help
 	  Choose this option if you want to compile the ARM Komeda display
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
index fad278d6ec18..2f277aef0237 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
@@ -15,6 +15,7 @@
 #include <drm/drm_print.h>
 #include <drm/drm_vblank.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_panel.h>
 
 #include "komeda_dev.h"
@@ -616,6 +617,8 @@ static int komeda_attach_bridge(struct device *dev,
 				struct komeda_pipeline *pipe,
 				struct drm_encoder *encoder)
 {
+	struct drm_device *drm = encoder->dev;
+	struct drm_connector *connector;
 	struct drm_bridge *bridge;
 	int err;
 
@@ -625,11 +628,18 @@ static int komeda_attach_bridge(struct device *dev,
 		return dev_err_probe(dev, PTR_ERR(bridge), "remote bridge not found for pipe: %s\n",
 				     of_node_full_name(pipe->of_node));
 
-	err = drm_bridge_attach(encoder, bridge, NULL, 0);
+	err = drm_bridge_attach(encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
 	if (err)
 		return dev_err_probe(dev, err, "bridge_attach() failed for pipe: %s\n",
 				     of_node_full_name(pipe->of_node));
 
+	connector = drm_bridge_connector_init(drm, encoder);
+	if (IS_ERR(connector))
+		return dev_err_probe(dev, PTR_ERR(connector),
+				     "bridge connector init failed for pipe: %s\n",
+				     of_node_full_name(pipe->of_node));
+
 	return 0;
 }
 
-- 
2.25.1

