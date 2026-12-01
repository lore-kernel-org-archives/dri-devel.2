Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B344D606A33A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:24:42 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29A0F10E146;
	Tue,  1 Dec 2026 03:24:42 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023108.outbound.protection.outlook.com [52.101.127.108])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17D2110E146
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 03:24:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CV1MXBI3udS/4Br0hswooSv0SERZ+JqhOya8XhCRf7FT/EeyxPt7dlGaTjMTrdd/ZBQn9k9UPu2Kry3+2iUbvM9bmSJdV24KrEXXO6DHCaZ+VcIXILQHBQTSxJFuy0ayeD8n+kRV0kE2UYLzdYoHv+cBzyy9hTV5rTcqOWll/Bxnjq1KVQlbJB35e6a8gEfyP1X2+bzp6cD/vnB4Jpw3gD1+NqcoI/si32aVI/kVhdAgXx4wa1cGd8tPo3q4RbAYb4+so//kuWWFZOgDBIjBkszWw/lmN93rNShMpmOcLoAJOhxrydvJl5zAID/Cu2j1Euxh7hJMLW/EeDLPsLoH8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NmS+i4ciRf8duHYU2yGs37rlco+N7RJ0iUbBMV+WWXk=;
 b=xMx1FJTFv8TfYIj3esqIlNX93L48Y3qf7oLp8R4J58dBpfVsADllR3Zi2QhixOUwBCB52E7aP0vcwqBr+I9Ojvy5TLVn4WVY7bYOvECZ8DTpv5hipvF+8yE4GDAWLGhkov2n/BECtDcSewl87MnX3flzNKORAX/39WfLxj7looyP7J1a4iq7flN9kAd9V2mF+0FwuvCog1tKWdYfevBDVyULYqwxOAT2SC4X6a0NsomeX6uTOLEMPF7lgdgpvkMKyH5LS4gv3orU7x2ubND13UPCw6UgenWzlZLDYlUb6mdWpahQ0VWfY3r8ERFGS0sc1A6Ywfg0MbmhgSEow3A7xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI1PR02CA0009.apcprd02.prod.outlook.com (2603:1096:4:1f7::10)
 by SI6PR06MB7148.apcprd06.prod.outlook.com (2603:1096:4:250::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 03:24:37 +0000
Received: from SG1PEPF000082E2.apcprd02.prod.outlook.com
 (2603:1096:4:1f7:cafe::41) by SI1PR02CA0009.outlook.office365.com
 (2603:1096:4:1f7::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 03:24:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E2.mail.protection.outlook.com (10.167.240.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 03:24:36 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 22F7840920E1;
 Tue,  1 Dec 2026 11:24:36 +0800 (CST)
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
Subject: [PATCH v6 2/3] drm/komeda: Use the bridge connector
Date: Tue,  1 Dec 2026 11:24:34 +0800
Message-Id: <20261201032435.969586-3-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201032435.969586-1-Luo.Liu@cixtech.com>
References: <20261201032435.969586-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E2:EE_|SI6PR06MB7148:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 4f8e7a6d-e690-4512-f717-08df4f5aa096
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|7416014|23010399003|82310400026|42112799006|10067099003|56012099006|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261009223327099003|261009221227099003|261009220027099003|261009221727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: OPTDyYaUga9VmBoGUVKiK9nycFxEX74AsU/ITD0wEJ0ByErbKfGp2Zzt1+4L3kNXQrVQXYyii2aUF5TlgISKm+61V9T3RQXKjjGDBRIyB+uy6cyay+YfY0CzeCzdJ6JHkTMz0ZbU4Qp2jAarKWSn3ZEhhNC3Rfc6Gj2aj6GigcqN5uw2ymFsbZK+l7D/UGbZDT9osi8b7gfdmGFM6lQhfnBqLZ5eCMPt9PgZJjsWygrCgagGPUS81xZJY6cPXPzWQN3uXDabiqu15DjaeQcyA+Q/K3WWDOTpmoNrQfxoBy3jU29MzpaQZ2KmHHcgx72CsxeT4tN0HANqnojacDx12IoVqrYqE0tqv313/3ptsHdbE9j63wc+ntWadjNS8hjiiqPm6AcFCGsKa3yspoht/5HPMaENqKLZCQv4kMC1zpyIYT3w/mD9ysYUO25Cd7j9ipxHeFEaN/841B8V2G8JJYNHZU28HUXYgC5QKe9pRsJC1VfK7wp4vB2sQzA5jd49CuqfKe1ldUrFPVs7y6Aochuv9iiTpthdZepXENRRR7fV+/fVjKHyE8MNVsKdDGQkii4egE4Jokjt3GdRNJZrUUgQIC6/i5FSIDqss8VOn1/Ijj3v3uUT4KsODNBdloYT7YUQp3BoSC3Rs0zymMHNtI90I0be3mgPyWCX4J8D+cCIWyTVfxOxksY1rjlDuh61WcCfx/jYkEG+fa325jzcFg==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(23010399003)(82310400026)(42112799006)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009221727099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NPN8G2X4dCrpw3A3qwv/LgQ4eLYyGmcbLf9hWrmrIMP9VU0uCHYqbZCaWKfa5t/tVzGviTx8PqOJPKIFZsvJNu/0g6zuh1Yz1sSf2vUrDBVWaXXv8RPFgNATEKyTDWO3xj0U1bQjYxsQh8F53zZ/7SZBuJ06C/Wq9gVF+a4NAaYD2iMQlN2Vv3EEdQy9RDqEq6GA6oc0+J9t7JvP9YqeAp0kJpz0z504KDchbwkyaD6HT/troXA+ZJRHYKvy2i4jLJHDcBmVUttJ5vTzlBVKRZ4jn+npJ3ONLaR3hb0sTPQbVJK3sDe1aa5dUPpdRuDR/OiKlkqQ4M1q47h7tVdUCa2T5WdmOgGpl5cqPuHgZECx07dE3IEIBihcrR4X89qW5PT6p/luxFI3TbCWIK6DQXbkht1R9Ruaubhd7Vc1BdfG6ExvcdidnETu3pccOWjN
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:24:36.7935 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f8e7a6d-e690-4512-f717-08df4f5aa096
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG1PEPF000082E2.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI6PR06MB7148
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
index 21445385b245..9e7f4d9934d6 100644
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

