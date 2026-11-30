Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF78606A6A5
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:52:29 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A7A210EF10;
	Mon, 30 Nov 2026 11:52:29 +0000 (UTC)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023126.outbound.protection.outlook.com
 [40.107.44.126])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E590F10EF0C
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:52:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v88gq4XhcBVTS/CHPUpXIP9M/ObSlNogITVRMlGVf6vU9g++X0wdrNT8jbmOuQZWQZh/N5rBcgQ152WoGx6j5AdUiXJ4oYqt20a/Fn61uoDCMm6UgyB4ntmDdf5naNpXvmtBT9BAcZPelc29aqG6d4YEbf1Evhq7ToSFGC6DaUaQE6f2GFzUAGqwbsroWnB84tz1cdBof+7cHGwNbgOFZ0MJ/t8sqZQM77yG6iLk0rN5MmbYv//kk+yghvI4DM1BzGfG7Q+bxvk+nfFvyrPN2Lmoa6WB29FNXQA444BihEW6NSqUEKdagymw1zEQjxB01WGP1v2qB3CtaYq2CHo+/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Ozqacdpposa9YzG4ov1bkMQ/rjk9je/OrTqBv1m8bI=;
 b=P7Ty3bFbIr3ztlo7Z05DRGEPKf6iYzugRH+GE49eiQynXSGQKfKlYXeaHAwMLj5Ddzy4DPTToZdlBDHSFbiLL5O6gj/PtnjEj+OMQHmHYE/7SV2qTX3qhV6arHM6drrG+2kL58kqY4O8doMtG1aaxeJIlR47Guf8inJfhil/pHX28/8bYg2Zy+gfPaid2rHXUuHd5E3LEf43lEe6xpeLv7Uq+8XqKgc+fBzTIZqzhar2cg3x922OvaQxHmnw3fyhXC1HUnD28ZRLlMnio0FDL6vaOexHYyeEwBc5wqTL+TUX8YI1In/87nD8hk2O1yHzW4UL7ACQTSkgJJgSA9Gt+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from OS7PR01CA0049.jpnprd01.prod.outlook.com (2603:1096:604:254::6)
 by PS1PPF6FB3BD305.apcprd06.prod.outlook.com (2603:1096:308::254)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 11:52:18 +0000
Received: from OSA0EPF000000CD.apcprd02.prod.outlook.com
 (2603:1096:604:254:cafe::12) by OS7PR01CA0049.outlook.office365.com
 (2603:1096:604:254::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 11:52:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000CD.mail.protection.outlook.com (10.167.240.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 11:52:15 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id EA451427EFDE;
 Mon, 30 Nov 2026 19:52:13 +0800 (CST)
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
Subject: [PATCH v5 1/2] drm/komeda: Use the bridge connector
Date: Mon, 30 Nov 2026 19:52:12 +0800
Message-Id: <20261130115213.843515-2-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130115213.843515-1-Luo.Liu@cixtech.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CD:EE_|PS1PPF6FB3BD305:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6a821eea-1118-4bf8-17ca-08df4ed860f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|42112799006|10067099003|56012099006|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261022075727099003|261009223327099003|261009221227099003|261009221727099003|261009220027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: fXfuZ4559Vb6pCN30wqGXBmycuQsJIUTrPD2Q4HQhkCR14sv7IKplayu3Yh0wOygVnF0ltYuUkCZHcGEV+lA/DID9QhoTQfLKRBZxUHNNnmuiNEO+m0dTx27L6OUcA5nxaYBfhyalhWWxOwUMICur/6S3NVPdimKHNOnyYSHZW/pczO5Uuf7O2I1c5Y2kOgnaqjg/GGvQvhAnEBgki1LXC2flETo1D75wo9+31GJ55gJcAngCMtkLGMb4DgBrG0PRcG0ZDgsDvOyKUlov7IQQmY7ijM924e2kAVWpNWG3N+HMEIlzdCdY6Y3SunUQaDLbnRs1RSOGZ4FksnJHvUFSSblzuA/gZiIitqlGnzz7r4U9HVuBEihG49skLkUQsB4oh5SsQLasdCHaQznuIvZRRPQpL0GVwXWA4opaR6EZ1oTaOk6LLziZMVJ3XUlxkVtdmM5TX+EOi3WgSOpsSdK0t1pPNf02KDLhBF+mL3tuMQuWX7fKPh1s+QbPzuJONTf+n/6dEdFOHLehIjZar5CFQGjZz7jv45dXozWlqP32ZUeydl5kjEmpprZ6s+LunkDV/1sYUSZYGha7CFFxTesCv1hr+u0PdfEchaC85rKNMWs9Z9zXXCC9vYoFOai4or1eX1sEFTEQlYx7LN4WZ2BQjqq9potahtusp2XkC0IPJR5dlUUiqyPfTwFklX1WUhkhL8gtu9zFhiNdhvnBIOqjw==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(42112799006)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zouFbxbLEUUmKZ+4NUlk8IUMR/B/WZXd52PNGwXW2gMHsr4Yg5UQxIZ2RKkS7zoLkmtiJPdKQ8JhRy3TpmoZJU/zLOP0xJnLa43QS2CkfuzEepW/sIREdi2qFp2BD40nSTFMBlTbcUFFIcQj0hMBHLSMw1igK1cyeMEh3kmllDUAoFVPQWOeBhHCOk1G1aojl4lfa7ZfFT7+G62WnrkKy6g0FXgbyge6WN6H+iqnNJk1YHtu5hPYSkjqo7Omrp3D/0H9U6xtp2z7aPy6fowzKFpWGEiKy5tWRolvpbQQSA91BGCwUbhYtlR9gFYCbxOC4pqENFyDgyhiFKRfXJehA8EP71YKjizP1t8V4dhMjIIDezN7vYC6Je+JsgEH5Sf+VrpeO9VDCsV6ZEpQ4EfIuB6SW9a3wnbF68wDK4KSoBjXllwAW+f1UP68rJV//CLQ
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:52:15.3919 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a821eea-1118-4bf8-17ca-08df4ed860f1
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: OSA0EPF000000CD.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF6FB3BD305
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
have moved to the new one. The bridges komeda binds to in mainline
support connector-less attach, so boards using them are unaffected.

Select DRM_BRIDGE_CONNECTOR for drm_bridge_connector_init() and
DRM_DISPLAY_HELPER, as the bridge connector is only visible when the
display helper is enabled.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 drivers/gpu/drm/arm/display/Kconfig            |  2 ++
 .../gpu/drm/arm/display/komeda/komeda_crtc.c   | 18 +++++++++++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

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
index 0fd069fc3386..3d5f06e085fa 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_crtc.c
@@ -15,6 +15,7 @@
 #include <drm/drm_print.h>
 #include <drm/drm_vblank.h>
 #include <drm/drm_bridge.h>
+#include <drm/drm_bridge_connector.h>
 #include <drm/drm_panel.h>
 
 #include "komeda_dev.h"
@@ -617,6 +618,7 @@ static int komeda_attach_bridge(struct device *dev,
 				struct drm_encoder *encoder)
 {
 	struct drm_device *drm = encoder->dev;
+	struct drm_connector *connector;
 	struct drm_bridge *bridge;
 	int err;
 
@@ -626,12 +628,22 @@ static int komeda_attach_bridge(struct device *dev,
 		return dev_err_probe(dev, PTR_ERR(bridge), "remote bridge not found for pipe: %s\n",
 				     of_node_full_name(pipe->of_node));
 
-	err = drm_bridge_attach(encoder, bridge, NULL, 0);
-	if (err)
+	err = drm_bridge_attach(encoder, bridge, NULL,
+				DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+	if (err) {
 		drm_err(drm, "bridge_attach() failed for pipe: %s\n",
 			of_node_full_name(pipe->of_node));
+		return err;
+	}
 
-	return err;
+	connector = drm_bridge_connector_init(drm, encoder);
+	if (IS_ERR(connector)) {
+		drm_err(drm, "bridge connector init failed for pipe: %s\n",
+			of_node_full_name(pipe->of_node));
+		return PTR_ERR(connector);
+	}
+
+	return 0;
 }
 
 static const struct drm_encoder_funcs komeda_encoder_funcs = {
-- 
2.25.1

