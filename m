Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770C9606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:11:12 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D682710EBDC;
	Fri,  4 Dec 2026 13:11:10 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022082.outbound.protection.outlook.com [52.101.126.82])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1571410E81A
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 13:11:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qmE9/Qk5vfmYzlymI8G/2lm0tYwj2kxMMflb9dPFX9Zr9TLxkqYNEPhgJPB9vdssNNX+bY6WYjaSvV5A0vRoh0Dd2QnsTIEQvfTI5Wbu91DEwnDQYlvE8BeErJ06UUKO+4YzP3+0iR75HjqxLuijhFgXKzYmgwHPidNSCgWVptfLOoLQ25yQiTl2HNLYDjmnDnofP47oIlpzICn7bW+ZNCT7kzJcDtKti5VTZ6kEP9vmFl5thiQlHRgCXaoHk+B2Q0vc5DHBaS87k5PGJ0OEqR2De5ZsTXUo7EjOMoYwlv57HjbmVIl1A2uKErthNfs+4slrQxanr4mcRC6B+rk5kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qZDSF0lNByMvQjmfzVyf9xdM5L+rcqRhmiXJsrDaP4I=;
 b=wOHuKs6bX+JM9xdp3EuhZTGTYBTDyGk/gW+BVMYzzpfmRfPeh8bLg6lCVQ5sJ2lidg/2d0z1GZnmhWxKx8DqJbgiwyF7D7igxFGFpMEtuC/dNfczbqO4D4u4a03hbdzCUpoJ8iia9CU0wY46z+2uWhDtFXPNhGcAqFwqsVz95mjSHBQHqcWX0t3nVelsOU7jMSp4gvN/V3TpvDtSX2U4Q/Eh+MrpJaCNPt9+JnfngiLsPXLFMVE7wT/B9CSct45M5jsj/37WZFDQO8ekfGnL4hG9+87jddfCBwuBOh2jP6OEk6byK6KfU4EBG22CKgle2Tg0QG0x1+hv8VBbIg8P1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=bootlin.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI2PR01CA0015.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::15) by OSNPR06MB8347.apcprd06.prod.outlook.com
 (2603:1096:604:487::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 13:10:57 +0000
Received: from OSA0EPF000000CC.apcprd02.prod.outlook.com
 (2603:1096:4:191:cafe::3) by SI2PR01CA0015.outlook.office365.com
 (2603:1096:4:191::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:10:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 OSA0EPF000000CC.mail.protection.outlook.com (10.167.240.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:10:54 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 96CFD40920E5;
 Fri,  4 Dec 2026 21:10:53 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com, wuyi.shen@cixtech.com,
 cix-kernel-upstream@cixtech.com
Subject: [PATCH v11 4/5] drm/bridge: trilinear: add the DPTX core and build
 glue
Date: Fri,  4 Dec 2026 21:10:52 +0800
Message-Id: <20261204131053.351956-5-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204131053.351956-1-Luo.Liu@cixtech.com>
References: <20261204131053.351956-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSA0EPF000000CC:EE_|OSNPR06MB8347:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 0d995f9c-4494-4423-e57f-08df520807ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|42112799006|10067099003|56012099006|261022105027099003|261022075727099003|261021123027099003|261009221227099003|261009223327099003|261021121427099003|261009220027099003|261009223027099003|261009221727099003|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261028144727099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 8lTHpaPgaJewf6gaET/EzcjTAgBCEhO4+QDnrIAve2mZ7THng3MvPovofswsS/7Xd+IbJ28ZPaMLPb6Nw/P1AyjFyF7Y3n7yGGHdJXzT8f8MZt0hHnDH/qzbyiXzYnpDWdj/SVWT5VRXXDCAYhAG7Py08WrFCadechJEeXdXFnrSr9nPO1ey1M8xKvWO6MnUhvH3rvpksvKV4hdOucJe0xBKGDKrZgv+YfqhARuH6Pzc8GnJgjCGHNWEFS6NvuCWUMgeBrVeQ6djHK9cHpe06wwE2j6N33nX1IWh7EFKs/R1JlRSa3vI88gEGM9g8y92Bz83pGy8idzFUNoYfC1z+jMiEZZnq+a3nL6PseTIpx5kCgwpWHFg3NRz/RZfkg7vLo0du/hLthB+Xc9lWSfjLBseYVhlUB/7hkAd5UE2Sb1RjnY9YzwUKi4Ylogk8Ibk1qgowBPqWvg7v0TX8ilutIcFfUV8VSU3+1ZuDIuO7nyWsFS9kSoBT13+kaKkBYTMHnS+jvE1NFINxkpJlHDHa4qSYuAwxOwOO3liM71fPcnnLLhaTNETyBoZSmiDIoQWMhFVgNc4ODYvL/8e0rrETvg9eQBXBw+qCXMYs7d78Y7dhCNlX7BbsKVGLQAgyIgz5yCcdvzzP/OgxDIsjH5guad5re2IYmMjWMYvAlcOCW2W/0ZcErepc6jFUnooe34uxUe0BmgAkI4B8HPr0r1IIw==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(42112799006)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021123027099003)(261009221227099003)(261009223327099003)(261021121427099003)(261009220027099003)(261009223027099003)(261009221727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: W4zeNowuOl+toyq3g4kmNd53PhQrboWM4Nm8Uta95Ypytct94lTU1koBjo1kACHW3/jM1s+MDnsCg7IBTdWTbANQH835HrGqzOYIGq1ClILgOdV5alR27WDFQu9ARIHfwlSbVFo8ixBcnPyE6dT40wP2zanjb53ulmGxPsRN6GIUeufiECyEU9KNsHq7YTi7SMhzXSO/BnUNGMqzlogEbfS9vlil4lvZD6KfpyESocIxFQFe1bvzQzL32eLQI9vK9tDVrmTFZrKMJTF0tE1EFZ/41sA7UtYEfAG01/ZX8ir+a98dVz7assOcd5ezXdqZ5FaKNoqXY2S8OiDwTus7l0JYjeifVpOWzShxw2hpiRTSi/p53ssBatQgEMLuQFCi3UGiI3vxErqmTOs4GVb+YOONCm4F3gIfyuO6wP3OgVnHqliNcjVnpHVQLOchHz3n
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:10:54.8496 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d995f9c-4494-4423-e57f-08df520807ad
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: OSA0EPF000000CC.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB8347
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the probe path, system sleep handling, hotplug workers and the
stream state machine that tie the hardware layer to the DRM bridge, and
hook the driver into the DRM bridge Kconfig and Makefile.

A port@1 with a remote endpoint points at a converter bridge in front
of the connector, so the probe resolves it for the bridge to chain; a
port@1 without one feeds the native DP PHY directly. An endpoint that
names the combo PHY from the phys property is not a bridge, so the
transmitter stays at the end of the chain there and keeps driving the
hotplug replay for that port.

A bridge that detects hotplug on its own reports it through the bridge
connector, which broadcasts the result back to every bridge in the
chain. The transmitter leaves the HPD operation to such a bridge, so
that broadcast cannot queue another hotplug event and start a loop.

Detection is driven by the controller's HPD interrupt. The USB-C
transmitters do not route HPD to the controller, so a sink that was
plugged in before the bridge was attached raises no event; replay that
plug once the common PHY is in DP mode and the AUX channel answers. A
connector probe performs the same check, so the state is recovered even
when a downstream bridge owns hotplug reporting and the enable callback
never reaches the transmitter. The native DP port wires HPD and is
reported by the interrupt.

An atomic enable that arrives while the transmitter is suspended is
refused instead of powering the host back up behind the sleep callbacks;
the host is left for the resume path to bring up again.

The transmitter is torn down from the platform remove callback as well
as from devres, so the device link is dropped while the device is still
registered; device links are purged during device removal and must not
be released afterwards.

Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 drivers/gpu/drm/bridge/Kconfig               |    2 +
 drivers/gpu/drm/bridge/Makefile              |    1 +
 drivers/gpu/drm/bridge/trilinear/Kconfig     |    9 +
 drivers/gpu/drm/bridge/trilinear/Makefile    |    4 +
 drivers/gpu/drm/bridge/trilinear/dptx_core.c | 1076 ++++++++++++++++++
 include/drm/bridge/trilinear_dp.h            |   10 +
 6 files changed, 1102 insertions(+)
 create mode 100644 drivers/gpu/drm/bridge/trilinear/Kconfig
 create mode 100644 drivers/gpu/drm/bridge/trilinear/Makefile
 create mode 100644 drivers/gpu/drm/bridge/trilinear/dptx_core.c

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b02d7b6..d328d5f84dc7 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -510,4 +510,6 @@ source "drivers/gpu/drm/bridge/imx/Kconfig"
 
 source "drivers/gpu/drm/bridge/synopsys/Kconfig"
 
+source "drivers/gpu/drm/bridge/trilinear/Kconfig"
+
 endmenu
diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
index 15cc821d85b7..9fe6bec55c51 100644
--- a/drivers/gpu/drm/bridge/Makefile
+++ b/drivers/gpu/drm/bridge/Makefile
@@ -53,3 +53,4 @@ obj-y += analogix/
 obj-y += cadence/
 obj-y += imx/
 obj-y += synopsys/
+obj-y += trilinear/
diff --git a/drivers/gpu/drm/bridge/trilinear/Kconfig b/drivers/gpu/drm/bridge/trilinear/Kconfig
new file mode 100644
index 000000000000..7e2bf1f27035
--- /dev/null
+++ b/drivers/gpu/drm/bridge/trilinear/Kconfig
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config DRM_TRILINEAR_DPTX
+	tristate
+	depends on COMMON_CLK && DRM && OF
+	depends on GENERIC_PHY
+	select DRM_KMS_HELPER
+	select DRM_DISPLAY_HELPER
+	select DRM_DISPLAY_DP_HELPER
diff --git a/drivers/gpu/drm/bridge/trilinear/Makefile b/drivers/gpu/drm/bridge/trilinear/Makefile
new file mode 100644
index 000000000000..415842b8465d
--- /dev/null
+++ b/drivers/gpu/drm/bridge/trilinear/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+trilinear-dptx-y := dptx_core.o dptx_drm.o dptx_hw.o
+obj-$(CONFIG_DRM_TRILINEAR_DPTX) += trilinear-dptx.o
diff --git a/drivers/gpu/drm/bridge/trilinear/dptx_core.c b/drivers/gpu/drm/bridge/trilinear/dptx_core.c
new file mode 100644
index 000000000000..8f92b0014251
--- /dev/null
+++ b/drivers/gpu/drm/bridge/trilinear/dptx_core.c
@@ -0,0 +1,1076 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Trilinear Technologies
+ * Copyright 2026 Cix Technology Group Co., Ltd.
+ */
+
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/irq.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_graph.h>
+#include <linux/of_irq.h>
+#include <linux/phy/phy.h>
+#include <linux/sched.h>
+#include <linux/workqueue.h>
+
+#include <drm/drm_bridge.h>
+
+#include "dptx.h"
+#include "dptx_drm.h"
+#include "dptx_hw.h"
+
+#define DEFAULT_DP_POWER_ON_DELAY_MS 4
+#define DP_HPD_MAX_TRIES 100
+
+static unsigned int dptx_power_on_delay_ms = DEFAULT_DP_POWER_ON_DELAY_MS;
+module_param_named(power_on_delay_ms, dptx_power_on_delay_ms, uint, 0444);
+MODULE_PARM_DESC(power_on_delay_ms,
+		 "Delay after powering the sink up, in msec (default: 4)");
+
+static bool dptx_regs_accessible(struct dptx_dev *dp)
+{
+	return !(dp->state & DPTX_STATE_SUSPENDED) &&
+	       (dp->state & DPTX_STATE_INITIALIZED);
+}
+
+static bool dptx_get_hpd_state(struct dptx_dev *dp)
+{
+	return dp->hw->ops->hpd_state(dp->hw) ||
+	       dp->force_hpd == connector_status_connected;
+}
+
+static int dptx_get_lanes(struct dptx_dev *dp, int link_rate, int pclk, u8 bpp)
+{
+	int max_lanes = dp->link_max_lanes;
+	int i;
+
+	for (i = 1; i <= max_lanes; i <<= 1) {
+		if (pclk <= DPTX_MAX_RATE(link_rate, i, bpp ? bpp : 24))
+			return i;
+	}
+
+	return 0;
+}
+
+static int dptx_mode_configure(struct dptx_dev *dp, int pclk, u8 bw, u8 bpp,
+			       bool downshift)
+{
+	int lane_cnt;
+	int bw_code;
+	int link_rate;
+
+	if (!downshift) {
+		bw_code = bw;
+	} else {
+		link_rate = drm_dp_bw_code_to_link_rate(bw);
+		if (link_rate > 540000)
+			bw_code = DP_LINK_BW_5_4;
+		else if (link_rate > 270000)
+			bw_code = DP_LINK_BW_2_7;
+		else if (link_rate > 162000)
+			bw_code = DP_LINK_BW_1_62;
+		else
+			return -EINVAL;
+	}
+
+	link_rate = drm_dp_bw_code_to_link_rate(bw_code);
+	lane_cnt = dptx_get_lanes(dp, link_rate, pclk, bpp);
+	if (!lane_cnt)
+		return -EINVAL;
+
+	dp->mode.bw_code = bw_code;
+	dp->mode.link_rate = link_rate;
+	dp->mode.lane_cnt = lane_cnt;
+	dp->mode.pclock = pclk;
+
+	return 0;
+}
+
+static struct drm_display_mode *dptx_get_mode(struct dptx_dev *dp,
+					      unsigned int stream_id)
+{
+	if (stream_id >= DPTX_MST_SOURCE_NUMBER)
+		return NULL;
+
+	if (!(dp->active_streams & BIT(stream_id)))
+		return NULL;
+
+	return &dp->adjusted_mode;
+}
+
+static void dptx_active_streams(struct dptx_dev *dp)
+{
+	struct drm_display_mode *mode;
+	int i;
+
+	if (!dp->attached)
+		return;
+
+	for (i = 0; i < DPTX_MST_SOURCE_NUMBER; i++) {
+		if (!(dp->active_streams & BIT(i)))
+			continue;
+
+		mode = dptx_get_mode(dp, i);
+		if (!mode)
+			continue;
+
+		dp->hw->ops->stream_timing(dp->hw, i, mode,
+					   dp->config.bpp,
+					   dp->mode.lane_cnt, dp->mode.link_rate,
+					   dp->pixel_per_cycle);
+	}
+}
+
+static int dptx_stream_hw_cfg(struct dptx_dev *dp, unsigned int stream_id)
+{
+	const struct dptx_config *config = &dp->config;
+	struct drm_display_mode *mode = dptx_get_mode(dp, stream_id);
+	int ret;
+
+	if (!mode)
+		return -EINVAL;
+
+	ret = dp->hw->ops->stream_format_set(dp->hw, stream_id, config->format,
+					     config->colorspace, config->bpc,
+					     config->content_type);
+	if (ret)
+		return ret;
+
+	dp->hw->ops->stream_timing(dp->hw, stream_id, mode,
+				   dp->config.bpp, dp->mode.lane_cnt,
+				   dp->mode.link_rate, dp->pixel_per_cycle);
+
+	dp->soc_data->adapter_config(dp->soc_priv, stream_id,
+				     config->format, dp->pixel_per_cycle == 2);
+
+	return 0;
+}
+
+static int dptx_ctrl_stream_on(struct dptx_dev *dp, unsigned int stream_id)
+{
+	struct drm_display_mode *mode;
+	unsigned long pixel_clock;
+	int ret;
+
+	if (stream_id >= DPTX_MST_SOURCE_NUMBER)
+		return -EINVAL;
+
+	mode = dptx_get_mode(dp, stream_id);
+	if (!mode)
+		return -EINVAL;
+
+	pixel_clock = (unsigned long)mode->clock * 1000 / dp->pixel_per_cycle;
+	ret = dp->hw->ops->stream_clock_rate_set(dp->hw, stream_id, pixel_clock);
+	if (ret)
+		return ret;
+
+	ret = dp->hw->ops->stream_clock_enable(dp->hw, stream_id, true);
+	if (ret)
+		return ret;
+
+	ret = dptx_stream_hw_cfg(dp, stream_id);
+	if (ret) {
+		dp->hw->ops->stream_clock_enable(dp->hw, stream_id, false);
+		return ret;
+	}
+
+	dp->hw->ops->stream_enable(dp->hw, stream_id, true);
+
+	dp->active_stream_cnt++;
+	return 0;
+}
+
+static void dptx_ctrl_stream_off(struct dptx_dev *dp, unsigned int stream_id)
+{
+	dp->hw->ops->stream_enable(dp->hw, stream_id, false);
+	dp->hw->ops->stream_clock_enable(dp->hw, stream_id, false);
+
+	dp->active_stream_cnt--;
+}
+
+static void dptx_stop_streams(struct dptx_dev *dp)
+{
+	int i;
+
+	if (!(dp->state & DPTX_STATE_INITIALIZED))
+		return;
+
+	for (i = 0; i < DPTX_MST_SOURCE_NUMBER; i++) {
+		if (!(dp->active_streams & BIT(i)))
+			continue;
+
+		dptx_ctrl_stream_off(dp, i);
+		dp->active_streams &= ~BIT(i);
+	}
+
+	if (!dp->active_stream_cnt)
+		dp->state &= ~DPTX_STATE_ENABLED;
+}
+
+static int dptx_enable(struct dptx_dev *dp, unsigned int stream_id)
+{
+	int ret;
+
+	if (stream_id >= DPTX_MST_SOURCE_NUMBER)
+		return -EINVAL;
+
+	if (dp->active_streams & BIT(stream_id))
+		return 0;
+
+	if (!(dp->state & DPTX_STATE_INITIALIZED) ||
+	    !(dp->state & DPTX_STATE_READY)) {
+		dev_dbg(dp->dev, "enable skipped, state=0x%x\n", dp->state);
+		return 0;
+	}
+
+	dp->active_streams |= BIT(stream_id);
+	ret = dptx_ctrl_stream_on(dp, stream_id);
+	if (ret) {
+		dp->active_streams &= ~BIT(stream_id);
+		return ret;
+	}
+
+	dp->state |= DPTX_STATE_ENABLED;
+
+	return 0;
+}
+
+static int dptx_disable(struct dptx_dev *dp, unsigned int stream_id)
+{
+	if (stream_id >= DPTX_MST_SOURCE_NUMBER)
+		return -EINVAL;
+
+	if (!(dp->state & DPTX_STATE_ENABLED) ||
+	    !(dp->state & DPTX_STATE_INITIALIZED))
+		return 0;
+
+	if (dp->active_stream_cnt && (dp->active_streams & BIT(stream_id))) {
+		dptx_ctrl_stream_off(dp, stream_id);
+		dp->active_streams &= ~BIT(stream_id);
+	}
+
+	return 0;
+}
+
+static int dptx_train_loop(struct dptx_dev *dp)
+{
+	struct dptx_mode *mode = &dp->mode;
+	struct dptx_mode orig = dp->mode;
+	u8 bpp = dp->config.bpp;
+	u8 prev_bw = mode->bw_code;
+	u8 prev_lanes = mode->lane_cnt;
+	u8 bw_code = mode->bw_code;
+	int i;
+	int j;
+	int ret;
+
+	for (i = 0; i < DP_MAX_TRAINING_LOOP; i++) {
+		for (j = 0; j <= 3; j++) {
+			if (!(dp->state & DPTX_STATE_READY) ||
+			    !dptx_get_hpd_state(dp)) {
+				ret = -ENODEV;
+				goto err_restore;
+			}
+
+			ret = dp->hw->ops->link_train(dp->hw, dp->phy,
+						      mode->bw_code,
+						      mode->lane_cnt);
+			if (!ret) {
+				if (dp->active_stream_cnt &&
+				    (mode->bw_code != prev_bw ||
+				     mode->lane_cnt != prev_lanes))
+					dptx_active_streams(dp);
+				return 0;
+			}
+
+			if (ret != -EIO)
+				goto err_restore;
+
+			ret = dptx_mode_configure(dp, mode->pclock, bw_code,
+						  bpp, true);
+			if (ret < 0)
+				break;
+
+			bw_code = dp->mode.bw_code;
+		}
+
+		ret = dptx_mode_configure(dp, mode->pclock,
+					  drm_dp_link_rate_to_bw_code(dp->link_max_rate),
+					  bpp, false);
+		if (ret < 0)
+			goto err_restore;
+
+		bw_code = dp->mode.bw_code;
+	}
+
+	ret = -EIO;
+err_restore:
+	dp->mode = orig;
+
+	return ret;
+}
+
+static int dptx_read_sink_caps(struct dptx_dev *dp)
+{
+	int max_rate;
+	int ret;
+
+	ret = dp->hw->ops->dpcd_sink_caps(dp->hw);
+	if (ret)
+		return ret;
+
+	if (!dp->hw->caps.max_lanes || !dp->hw->caps.max_rate)
+		return -EINVAL;
+
+	max_rate = drm_dp_bw_code_to_link_rate(dp->soc_data->max_bw_code);
+
+	dp->link_max_lanes = min_t(u8, dp->hw->caps.max_lanes, DPTX_MAX_LANES);
+	dp->link_max_rate = min_t(int, dp->hw->caps.max_rate, max_rate);
+
+	return 0;
+}
+
+static int dptx_core_on(struct dptx_dev *dp)
+{
+	int i, ret;
+
+	if (dp->state & DPTX_STATE_READY)
+		return 0;
+
+	dp->state |= DPTX_STATE_READY;
+
+	for (i = 0; i < DPTX_MST_SOURCE_NUMBER; i++)
+		dp->hw->ops->stream_enable(dp->hw, i, false);
+
+	ret = phy_power_on(dp->phy);
+	if (ret)
+		goto err;
+
+	ret = dp->hw->ops->dpcd_power_up(dp->hw, dptx_power_on_delay_ms);
+	if (ret)
+		goto err_power;
+
+	ret = dptx_read_sink_caps(dp);
+	if (ret)
+		goto err_power;
+
+	ret = dptx_train_loop(dp);
+	if (ret)
+		goto err_power;
+
+	dp->hw->ops->core_enable(dp->hw, 0, true);
+
+	return 0;
+
+err_power:
+	dp->hw->ops->dpcd_power_down(dp->hw, dptx_get_hpd_state(dp));
+	phy_power_off(dp->phy);
+err:
+	dp->state &= ~DPTX_STATE_READY;
+	return ret;
+}
+
+static int dptx_core_off(struct dptx_dev *dp)
+{
+	if (!(dp->state & DPTX_STATE_READY))
+		return 0;
+
+	dp->hw->ops->dpcd_power_down(dp->hw, dptx_get_hpd_state(dp));
+
+	phy_power_off(dp->phy);
+	dp->hw->ops->core_enable(dp->hw, 0, false);
+
+	dp->state &= ~DPTX_STATE_READY;
+
+	return 0;
+}
+
+static int dptx_host_reset(struct dptx_dev *dp)
+{
+	int ret;
+
+	dp->hw->ops->reset(dp->hw, true);
+	usleep_range(10, 20);
+	dp->hw->ops->reset(dp->hw, false);
+
+	ret = phy_reset(dp->phy);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+	dp->hw->ops->host_enable(dp->hw, true);
+
+	ret = phy_init(dp->phy);
+	if (ret) {
+		dp->hw->ops->host_enable(dp->hw, false);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int dptx_host_init(struct dptx_dev *dp)
+{
+	int ret;
+
+	if (dp->state & DPTX_STATE_INITIALIZED)
+		return 0;
+
+	ret = dp->hw->ops->apb_clock(dp->hw, true);
+	if (ret)
+		return ret;
+
+	ret = dptx_host_reset(dp);
+	if (ret) {
+		dp->hw->ops->apb_clock(dp->hw, false);
+		return ret;
+	}
+
+	drm_dp_dpcd_set_powered(&dp->hw->aux, true);
+	dp->state |= DPTX_STATE_INITIALIZED;
+
+	return 0;
+}
+
+static void dptx_host_deinit(struct dptx_dev *dp)
+{
+	if (dp->state & DPTX_STATE_READY)
+		dptx_core_off(dp);
+
+	dp->force_hpd = connector_status_unknown;
+
+	if (!(dp->state & DPTX_STATE_INITIALIZED))
+		return;
+
+	drm_dp_dpcd_set_powered(&dp->hw->aux, false);
+
+	dp->hw->ops->host_enable(dp->hw, false);
+	phy_exit(dp->phy);
+	dp->hw->ops->apb_clock(dp->hw, false);
+
+	dp->state &= ~DPTX_STATE_INITIALIZED;
+}
+
+static int dptx_host_resume(struct dptx_dev *dp)
+{
+	int ret;
+
+	if (!(dp->state & DPTX_STATE_SUSPENDED))
+		return 0;
+
+	ret = dptx_host_init(dp);
+	if (ret)
+		return ret;
+
+	if (dp->irq_suspended) {
+		enable_irq(dp->irq);
+		dp->irq_suspended = false;
+	}
+
+	dp->state &= ~DPTX_STATE_SUSPENDED;
+	return 0;
+}
+
+static int dptx_handle_connect(struct dptx_dev *dp)
+{
+	int ret;
+
+	if (dp->state & DPTX_STATE_SUSPENDED)
+		return 0;
+
+	ret = dptx_read_sink_caps(dp);
+	if (ret) {
+		dp->state &= ~DPTX_STATE_CONNECTED;
+		return ret;
+	}
+
+	dp->state |= DPTX_STATE_CONNECTED;
+
+	return 0;
+}
+
+static int dptx_handle_disconnect(struct dptx_dev *dp)
+{
+	dp->state &= ~DPTX_STATE_CONNECTED;
+
+	/*
+	 * The typec state can lag behind the PHY. Keep the forced state
+	 * unless the PHY is in DP mode, where an AUX probe can correct a
+	 * stale report.
+	 */
+	if (!dp->oob_hpd ||
+	    phy_get_mode(dp->phy) == PHY_MODE_DP)
+		dp->force_hpd = connector_status_unknown;
+
+	return 0;
+}
+
+static enum drm_connector_status dptx_ret_to_status(int ret)
+{
+	if (ret == -EBUSY)
+		return connector_status_unknown;
+	if (ret)
+		return connector_status_disconnected;
+
+	return connector_status_connected;
+}
+
+static bool dptx_check_oob_sink(struct dptx_dev *dp)
+{
+	if (!dp->oob_hpd ||
+	    dp->force_hpd != connector_status_unknown ||
+	    phy_get_mode(dp->phy) != PHY_MODE_DP ||
+	    !dp->hw->ops->sink_present(dp->hw))
+		return false;
+
+	dp->force_hpd = connector_status_connected;
+
+	return true;
+}
+
+static int dptx_detect_locked(struct dptx_dev *dp)
+{
+	if (dp->released)
+		return -ENODEV;
+
+	if (dp->state & DPTX_STATE_SUSPENDED)
+		return -EBUSY;
+
+	if (!(dp->state & DPTX_STATE_INITIALIZED)) {
+		dev_warn_once(dp->dev, "detect with uninitialized host\n");
+		return -ENODEV;
+	}
+
+	if (!dptx_get_hpd_state(dp)) {
+		if (!dptx_check_oob_sink(dp)) {
+			dptx_handle_disconnect(dp);
+			return -ENODEV;
+		}
+	}
+
+	return dptx_handle_connect(dp);
+}
+
+static int dptx_detect(struct dptx_dev *dp)
+{
+	guard(mutex)(&dp->lock);
+
+	return dptx_detect_locked(dp);
+}
+
+static enum drm_connector_status dptx_detect_status(struct dptx_dev *dp)
+{
+	return dptx_ret_to_status(dptx_detect(dp));
+}
+
+static void dptx_notify_hpd(struct dptx_dev *dp,
+			    enum drm_connector_status status)
+{
+	WRITE_ONCE(dp->notify_task, current);
+	drm_bridge_hpd_notify(&dp->bridge, status);
+	WRITE_ONCE(dp->notify_task, NULL);
+}
+
+static bool dptx_hpd_work_aborted(struct dptx_dev *dp)
+{
+	return dp->hpd_stopped ||
+	       !dp->attached ||
+	       !dptx_regs_accessible(dp);
+}
+
+static bool dptx_hpd_wait_aborted(struct dptx_dev *dp)
+{
+	guard(mutex)(&dp->lock);
+
+	return dptx_hpd_work_aborted(dp) || !dptx_get_hpd_state(dp);
+}
+
+static bool dptx_phy_dp_mode_ready(struct dptx_dev *dp)
+{
+	if (phy_get_mode(dp->phy) == PHY_MODE_DP) {
+		dp->phy_dp_tries = 0;
+		return true;
+	}
+
+	if (dptx_hpd_wait_aborted(dp) ||
+	    ++dp->phy_dp_tries > DP_HPD_MAX_TRIES) {
+		dp->phy_dp_tries = 0;
+		dev_dbg(dp->dev, "PHY did not enter DP mode\n");
+		return false;
+	}
+
+	queue_delayed_work(system_freezable_wq, &dp->hpd_event_work,
+			   msecs_to_jiffies(100));
+
+	return false;
+}
+
+static void dptx_hpd_event_work_func(struct work_struct *work)
+{
+	struct dptx_dev *dp = container_of(work, struct dptx_dev,
+					 hpd_event_work.work);
+	enum drm_connector_status status;
+	bool hpd;
+
+	scoped_guard(mutex, &dp->lock) {
+		if (dptx_hpd_work_aborted(dp))
+			return;
+
+		hpd = dptx_get_hpd_state(dp);
+	}
+
+	if (hpd && dp->oob_hpd && !dptx_phy_dp_mode_ready(dp))
+		return;
+
+	scoped_guard(mutex, &dp->lock) {
+		if (dptx_hpd_work_aborted(dp))
+			return;
+
+		status = dptx_ret_to_status(dptx_detect_locked(dp));
+	}
+
+	if (dp->bridge.dev)
+		dptx_notify_hpd(dp, status);
+}
+
+static void dptx_hpd_irq_work_func(struct work_struct *work)
+{
+	struct dptx_dev *dp = container_of(work, struct dptx_dev,
+					 hpd_irq_work.work);
+
+	guard(mutex)(&dp->lock);
+
+	if (dp->hpd_stopped ||
+	    !dptx_regs_accessible(dp) ||
+	    !(dp->state & DPTX_STATE_ENABLED) ||
+	    !dptx_get_hpd_state(dp))
+		return;
+
+	if (dp->hw->ops->link_status(dp->hw, dp->mode.lane_cnt) > 0)
+		dptx_train_loop(dp);
+}
+
+static bool dptx_deferred_hotplug_pending(struct dptx_dev *dp)
+{
+	return !dptx_hpd_work_aborted(dp) &&
+	       !dp->released &&
+	       dp->force_hpd == connector_status_unknown;
+}
+
+/*
+ * Replay a plug that happened before the connector existed. A USB-C combo
+ * PHY does not wire HPD to this controller, so a sink plugged in early
+ * never raises HPD_EVENT; replay it once the PHY is in DP mode and AUX
+ * answers. A native DP port whose HPD pin is already asserted is caught by
+ * the state check below and detected the same way; the rest of that port's
+ * hotplugs come from the HPD interrupt.
+ */
+static void dptx_replay_deferred_hotplug(struct dptx_dev *dp)
+{
+	guard(mutex)(&dp->lock);
+
+	if (!dptx_deferred_hotplug_pending(dp))
+		return;
+
+	if (!dptx_get_hpd_state(dp) && !dptx_check_oob_sink(dp))
+		return;
+
+	queue_delayed_work(system_freezable_wq, &dp->hpd_event_work, 0);
+}
+
+static irqreturn_t dptx_irq_handler(int irq, void *data)
+{
+	struct dptx_dev *dp = data;
+
+	return dp->hw->ops->irq(dp->hw);
+}
+
+static void dptx_queue_hpd_event(void *data)
+{
+	struct dptx_dev *dp = data;
+
+	if (!READ_ONCE(dp->hpd_stopped))
+		queue_delayed_work(system_freezable_wq, &dp->hpd_event_work, 0);
+}
+
+static void dptx_queue_hpd_irq(void *data)
+{
+	struct dptx_dev *dp = data;
+
+	if (!READ_ONCE(dp->hpd_stopped))
+		queue_delayed_work(system_freezable_wq, &dp->hpd_irq_work, 0);
+}
+
+static void dptx_irq_off(struct dptx_dev *dp)
+{
+	if (dp->irq_suspended)
+		return;
+
+	disable_irq(dp->irq);
+	dp->irq_suspended = true;
+}
+
+static void dptx_cancel_hpd_works(struct dptx_dev *dp)
+{
+	cancel_delayed_work_sync(&dp->hpd_irq_work);
+	cancel_delayed_work_sync(&dp->hpd_event_work);
+}
+
+static void dptx_quiesce_hpd(struct dptx_dev *dp)
+{
+	scoped_guard(mutex, &dp->lock) {
+		WRITE_ONCE(dp->hpd_stopped, true);
+
+		if (!dp->released)
+			synchronize_irq(dp->irq);
+	}
+
+	dptx_cancel_hpd_works(dp);
+}
+
+static int dptx_pm_prepare(struct dptx_dev *dp, bool shutdown)
+{
+	scoped_guard(mutex, &dp->lock) {
+		dptx_irq_off(dp);
+		dp->state |= DPTX_STATE_SUSPENDED;
+		if (shutdown)
+			dp->state |= DPTX_STATE_SHUTDOWN;
+	}
+
+	dptx_cancel_hpd_works(dp);
+
+	scoped_guard(mutex, &dp->lock) {
+		if (shutdown)
+			dptx_stop_streams(dp);
+		if (!dp->active_stream_cnt)
+			dptx_host_deinit(dp);
+		dp->state &= ~DPTX_STATE_CONNECTED;
+	}
+
+	return 0;
+}
+
+static int dptx_pm_complete(struct dptx_dev *dp)
+{
+	bool replay = false;
+	int ret;
+
+	scoped_guard(mutex, &dp->lock) {
+		ret = dptx_host_resume(dp);
+		if (!ret)
+			replay = !dp->hpd_stopped && dp->attached;
+	}
+
+	if (ret)
+		return ret;
+
+	if (replay) {
+		dp->ops->replay_deferred_hotplug(dp);
+
+		scoped_guard(mutex, &dp->lock) {
+			if (!dptx_hpd_work_aborted(dp))
+				queue_delayed_work(system_freezable_wq,
+						   &dp->hpd_event_work, 0);
+		}
+	}
+
+	return 0;
+}
+
+static int dptx_prepare(struct dptx_dev *dp)
+{
+	int ret;
+
+	guard(mutex)(&dp->lock);
+
+	if (dp->released ||
+	    (dp->state & (DPTX_STATE_SUSPENDED | DPTX_STATE_SHUTDOWN)))
+		return -ENODEV;
+
+	if (dp->state & DPTX_STATE_ENABLED)
+		return 0;
+
+	if (!(dp->state & DPTX_STATE_INITIALIZED)) {
+		ret = dptx_host_init(dp);
+		if (ret)
+			return ret;
+	} else if (dp->state & DPTX_STATE_READY) {
+		/* core_on() finished, but the stream never became ENABLED. */
+		dptx_core_off(dp);
+	}
+
+	if (!dptx_get_hpd_state(dp) && !dptx_check_oob_sink(dp))
+		return -ENODEV;
+
+	return dptx_handle_connect(dp);
+}
+
+static int dptx_unprepare(struct dptx_dev *dp)
+{
+	if (dp->active_stream_cnt)
+		return 0;
+
+	if (!(dp->state & (DPTX_STATE_ENABLED | DPTX_STATE_READY)))
+		return 0;
+
+	dptx_core_off(dp);
+
+	/* dptx_pm_prepare() may have run before this suspend-time commit. */
+	if (dp->state & DPTX_STATE_SUSPENDED)
+		dptx_host_deinit(dp);
+
+	dp->state &= ~DPTX_STATE_ENABLED;
+
+	return 0;
+}
+
+static int dptx_encoder_enable(struct dptx_dev *dp, unsigned int stream_id,
+			       int enable)
+{
+	int ret;
+
+	guard(mutex)(&dp->lock);
+
+	if (enable) {
+		if (!dptx_regs_accessible(dp) ||
+		    !(dp->state & DPTX_STATE_CONNECTED))
+			return -ENODEV;
+
+		ret = dptx_core_on(dp);
+		if (ret)
+			return ret;
+
+		ret = dptx_enable(dp, stream_id);
+		if (ret)
+			dptx_unprepare(dp);
+	} else {
+		if (!(dp->state & DPTX_STATE_INITIALIZED))
+			return 0;
+
+		ret = dptx_disable(dp, stream_id);
+		if (ret)
+			return ret;
+
+		ret = dptx_unprepare(dp);
+	}
+
+	return ret;
+}
+
+static int dptx_init(struct dptx_dev *dp)
+{
+	int ret;
+
+	INIT_DELAYED_WORK(&dp->hpd_event_work, dptx_hpd_event_work_func);
+	INIT_DELAYED_WORK(&dp->hpd_irq_work, dptx_hpd_irq_work_func);
+
+	dp->state |= (DPTX_STATE_CONFIGURED);
+
+	ret = dptx_host_init(dp);
+	if (ret)
+		goto err_configured;
+
+	irq_set_status_flags(dp->irq, IRQ_DISABLE_UNLAZY);
+	ret = devm_request_threaded_irq(dp->dev, dp->irq, NULL,
+					dptx_irq_handler, IRQF_ONESHOT,
+				       dev_name(dp->dev), dp);
+	if (ret < 0)
+		goto err_deinit;
+
+	return 0;
+
+err_deinit:
+	irq_clear_status_flags(dp->irq, IRQ_DISABLE_UNLAZY);
+	dptx_host_deinit(dp);
+err_configured:
+	dp->state &= ~DPTX_STATE_CONFIGURED;
+	return ret;
+}
+
+static void dptx_deinit(struct dptx_dev *dp)
+{
+	struct device *consumer = NULL;
+
+	scoped_guard(mutex, &dp->lock) {
+		if (!(dp->state & DPTX_STATE_CONFIGURED))
+			return;
+
+		WRITE_ONCE(dp->hpd_stopped, true);
+		dp->released = true;
+		dptx_irq_off(dp);
+	}
+
+	dptx_cancel_hpd_works(dp);
+
+	scoped_guard(mutex, &dp->lock) {
+		dptx_stop_streams(dp);
+		dptx_host_deinit(dp);
+		dp->hw->ops->aux_unregister(dp->hw);
+		dp->state &= ~(DPTX_STATE_CONFIGURED);
+		consumer = dp->link_consumer;
+		dp->link_consumer = NULL;
+	}
+
+	if (consumer)
+		device_link_remove(consumer, dp->dev);
+}
+
+static void dptx_dev_release(void *res)
+{
+	struct dptx_dev *dp = res;
+
+	dptx_deinit(dp);
+}
+
+static int dptx_get_irq(struct dptx_dev *dp)
+{
+	int ret;
+
+	ret = of_irq_get(dp->dev->of_node, 0);
+	if (ret <= 0)
+		return dev_err_probe(dp->dev, ret ?: -EINVAL,
+				     "failed to get irq\n");
+
+	dp->irq = ret;
+
+	return 0;
+}
+
+static const struct dptx_ops dptx_impl_ops = {
+	.detect				= dptx_detect,
+	.detect_status			= dptx_detect_status,
+	.prepare			= dptx_prepare,
+	.unprepare			= dptx_unprepare,
+	.encoder_enable			= dptx_encoder_enable,
+	.mode_configure			= dptx_mode_configure,
+	.replay_deferred_hotplug	= dptx_replay_deferred_hotplug,
+	.quiesce_hpd			= dptx_quiesce_hpd,
+};
+
+struct dptx_dev *trilinear_dptx_probe(struct device *dev,
+				      const struct dptx_plat_data *soc_data,
+				      void *priv)
+{
+	struct dptx_dev *dp;
+	struct dp_hw *hw;
+	struct device_node *remote __free(device_node) = NULL;
+	int ret;
+
+	if (!soc_data || !soc_data->adapter_config || !soc_data->max_bw_code)
+		return ERR_PTR(-EINVAL);
+
+	dp = dptx_bridge_alloc(dev);
+	if (IS_ERR(dp))
+		return dp;
+
+	mutex_init(&dp->lock);
+
+	dp->dev = dev;
+
+	dp->phy = devm_phy_get(dev, NULL);
+	if (IS_ERR(dp->phy))
+		return ERR_PTR(dev_err_probe(dev, PTR_ERR(dp->phy),
+					     "failed to get dp phy\n"));
+
+	hw = dptx_hw_init(dev, dp, dptx_queue_hpd_event, dptx_queue_hpd_irq);
+	if (IS_ERR(hw))
+		return ERR_CAST(hw);
+
+	dp->hw = hw;
+
+	dp->soc_data = soc_data;
+	dp->oob_hpd = soc_data->oob_hpd;
+	dp->soc_priv = priv;
+	dp->ops = &dptx_impl_ops;
+	dp->force_hpd = connector_status_unknown;
+	dp->state = DPTX_STATE_DISCONNECTED;
+	dp->pixel_per_cycle = 1;
+
+	ret = dptx_get_irq(dp);
+	if (ret)
+		return ERR_PTR(ret);
+
+	dp->link_max_lanes = DPTX_MAX_LANES;
+	dp->link_max_rate =
+		drm_dp_bw_code_to_link_rate(soc_data->max_bw_code);
+
+	ret = dptx_init(dp);
+	if (ret)
+		return ERR_PTR(ret);
+
+	dp->bridge.of_node = dev->of_node;
+	dp->bridge.ops = DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_MODES;
+	dp->bridge.type = DRM_MODE_CONNECTOR_DisplayPort;
+	dp->bridge.ddc = &dp->hw->aux.ddc;
+	dp->bridge.ycbcr_420_allowed = true;
+
+	remote = of_graph_get_remote_node(dev->of_node, 1, 0);
+	if (remote && remote != dp->phy->dev.of_node) {
+		dp->next_bridge = of_drm_find_and_get_bridge(remote);
+		if (!dp->next_bridge) {
+			dptx_deinit(dp);
+			return ERR_PTR(-EPROBE_DEFER);
+		}
+	}
+
+	if (!dp->next_bridge ||
+	    !(dp->next_bridge->ops & DRM_BRIDGE_OP_DETECT))
+		dp->bridge.ops |= DRM_BRIDGE_OP_HPD;
+
+	ret = devm_drm_bridge_add(dev, &dp->bridge);
+	if (ret) {
+		dptx_deinit(dp);
+		return ERR_PTR(ret);
+	}
+
+	ret = devm_add_action_or_reset(dev, dptx_dev_release, dp);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return dp;
+}
+EXPORT_SYMBOL_GPL(trilinear_dptx_probe);
+
+int trilinear_dptx_suspend(struct dptx_dev *dp)
+{
+	if (!dp)
+		return 0;
+
+	return dptx_pm_prepare(dp, false);
+}
+EXPORT_SYMBOL_GPL(trilinear_dptx_suspend);
+
+int trilinear_dptx_resume(struct dptx_dev *dp)
+{
+	if (!dp)
+		return 0;
+
+	return dptx_pm_complete(dp);
+}
+EXPORT_SYMBOL_GPL(trilinear_dptx_resume);
+
+void trilinear_dptx_remove(struct dptx_dev *dp)
+{
+	if (!dp)
+		return;
+
+	dptx_deinit(dp);
+}
+EXPORT_SYMBOL_GPL(trilinear_dptx_remove);
+
+void trilinear_dptx_shutdown(struct dptx_dev *dp)
+{
+	if (!dp)
+		return;
+
+	dptx_pm_prepare(dp, true);
+}
+EXPORT_SYMBOL_GPL(trilinear_dptx_shutdown);
+
+MODULE_AUTHOR("Luo Liu <Luo.Liu@cixtech.com>");
+MODULE_AUTHOR("Wuyi Shen <wuyi.shen@cixtech.com>");
+MODULE_DESCRIPTION("DisplayPort transmitter bridge driver");
+MODULE_LICENSE("GPL");
diff --git a/include/drm/bridge/trilinear_dp.h b/include/drm/bridge/trilinear_dp.h
index c65ebd103f47..06e5458f04ae 100644
--- a/include/drm/bridge/trilinear_dp.h
+++ b/include/drm/bridge/trilinear_dp.h
@@ -65,6 +65,16 @@ int trilinear_dptx_suspend(struct dptx_dev *dp);
  */
 int trilinear_dptx_resume(struct dptx_dev *dp);
 
+/**
+ * trilinear_dptx_remove - tear down a DPTX bridge on driver removal
+ * @dp: DPTX device returned by trilinear_dptx_probe()
+ *
+ * Called from the platform remove callback, before the device is deleted.
+ * The device link to the display controller is dropped here, since device
+ * links are purged on removal and cannot be released afterwards.
+ */
+void trilinear_dptx_remove(struct dptx_dev *dp);
+
 /**
  * trilinear_dptx_shutdown - stop a DPTX bridge on system shutdown
  * @dp: DPTX device returned by trilinear_dptx_probe()
-- 
2.25.1

