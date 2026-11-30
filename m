Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F5E606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:55:38 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D382810E87F;
	Mon, 30 Nov 2026 02:55:34 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023099.outbound.protection.outlook.com [52.101.127.99])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EEA710E211
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:55:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ozf8HV92k/iytPzm42Mrzk3ivf1ww4TqaPMSox4622PPpxCaUaLRIElTMBY9tUXSRdMM7JvXmvDYPAkag293tTtxdQrQ6/XeLvPkqyvNyK3EccNkDW0Ig37y8W01YlnM4Tx7bhzF023gxO8h1aVz946WpbNzSC3zWXRYlMelL9hxsAUHbjXvtn0J7lHPJ9r0oFGIsMxiXawFgmoFlkLl+dNyVQFIjHzJQyw36GKIdIbqqQMtmGfq3fj/UYAbhX4j4Bf+ecuaj6dG7U5b61jGA2VMaV22aK2E7oFomoxzZS7Y8Cz1FZXzDT0i4kdCrEk/+hXrjx2q8lSQM0oy6EMroA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HMbR/+UYAsUUQqoIFylh6GXgKw+3iKCC7fBGfQpl/qM=;
 b=IXPv91UImh3kMe8LrCW3cTwdXMbYUNyPVjBHs95zJIoWZMqC92wU+ZLA13C7MaDQXKcW9Cm6tX12plGV1tGzV8HgDLuwk9sG7zfA/WXE8wk7awkiXdCHcBHpvbKv7S2Ur9iNptxVxaniQvKecclUmJHaWcP5HWxy7CNpnMipbzNM9B9aLe7jyL4BtS4IlsIURPUywWVBVYLoy+SDLMXTmypsd7HY0q1kdULqaCQ8hhoEyr2t1xQJh0Jm2ZUijaEVKVHuLiAJ/syt6bNAHE11ClegrlEl7me4Hy0ngPE7dN7SLgcvFe6l3lRs8f7yketp+1e5jzeHHSJijeO8aUxm5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI1PR02CA0025.apcprd02.prod.outlook.com (2603:1096:4:1f4::13)
 by TYNPR06MB8781.apcprd06.prod.outlook.com (2603:1096:405:3c7::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 02:55:22 +0000
Received: from SG2PEPF000B66C9.apcprd03.prod.outlook.com
 (2603:1096:4:1f4:cafe::9d) by SI1PR02CA0025.outlook.office365.com
 (2603:1096:4:1f4::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 02:55:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG2PEPF000B66C9.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 02:55:21 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 9E76C427EFC7;
 Mon, 30 Nov 2026 10:55:20 +0800 (CST)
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
Subject: [PATCH v4 1/4] drm/komeda: Use the bridge connector
Date: Mon, 30 Nov 2026 10:55:17 +0800
Message-Id: <20261130025520.766762-1-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66C9:EE_|TYNPR06MB8781:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 906c4d5e-ba0b-4176-9a7b-08df4e8d5ffa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|42112799006|36860700016|23010399003|1800799024|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 3cPfyxHRJXFP1bpQ/CxhR9qrlekp1nIGB6NzaXm2WW8C4IiZensrbry3d5IJL4BW6YSmSDtRwJZkCoc8pGa8GTXqu9Y6ZL5FMNcIO9nQnZu4EA8AGF0MG3JzHJA91/0Ew8tO9w8bCYDhdbq56bTavx3Kd46653yZ7Do+LqWdGVt5IdSyGUKeeqimyp6E/T2HpL4x9sHnLM3R04udTvaMost6ki1U6YW/8b6kzZLl91VaPJfeu0vmfmohAevfTHnEHPaE5LzvbkVOY3jEEvyfPhifNj1JED1d0FZMZNeo/cBvI/AVwY1qZjICXkAHUuopCIYnwXdNikbvvqYDtvO3fauqdFZ6InHD54yg5Ah1LL4tUsJ2BzqIwmvMhTZy98/EzHov7hzAW4rfi8hidueBS5AiXweyW/L+NyhQw2RymmJuNrV2+UjP8JkrKjEj9pcIvnvQKQz5yPPn/NsXxFlPf2iKGth0EOgEUhOl/sIXX9hcAP5OXO2PNg/bxfjlRRdfjkTriVE8kInENiTqX3DS3v/IheJne5VFZaGhPz2lDfwA29wrAPpbmqri/R1oEhtFNG8jaR3D2WIw+En1yr3KX5SrKoHtEBHcn2WDpWU2hPpSKL66446f5ipGTkQLE0sD6sA10FdZ5AMTbFXgPA314YxUDVDlAgR43/UAFHDwS9UUdiqVmFueayd+4UAoQCmuGV6VGIA0UOdihKPgXu00jw==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(42112799006)(36860700016)(23010399003)(1800799024)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XxTDdF5zuiMaiFR2BRy07tVE+7nPPVlcf0/5TU11v5i+iUsVfWYeNW0OCIfB/8aZNz3bjc2yYGnuukqw96TfUvxIjl4UQx3mn82VFEhThNMdsx+sFLIHkR1YSbjBVBWlXdgOEdAFhwkll6SyLQ/0g4UQIGZBA8lve/vn7sIpmucWgac0kzjbiUtQKtiJ5vtfUA5+1DC8PQxWxc9IOyukUawWziQmky2wOeCCgoLMk56vkTuG291zCQZUiACDgT2aHHJTPas8Z3avmXKptthi5vW6eCq8y2hY/U2GnwBB8+mkoBIbMMagdfdYihvoeglKxaHyhqhEbnhVwLsyPEkvHRC1NyfwHhSoNrhK2WrC8gKQktvp84oPbRaafBcm61VwK5CmmXb5Ko8O1mklCEGIMihZ/+j6x+FJoc1lmzUoD9oVfVXI2xXNcznA/llfFwdk
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:55:21.5072 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 906c4d5e-ba0b-4176-9a7b-08df4e8d5ffa
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG2PEPF000B66C9.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR06MB8781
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

