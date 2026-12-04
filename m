Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7698C606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:42:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD2C1112CF0;
	Fri,  4 Dec 2026 07:42:52 +0000 (UTC)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023072.outbound.protection.outlook.com
 [40.107.44.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 222AF112CE4
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 07:42:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eb7ZgCF+JD88tR8VF2qOw6iqcKi7Lch+gH59cUpiDO619NNwDTDmLSvFqkcecXzsngu3WGGTKW8Lu6v1EGKSjZVWgM86GOBvu93422gX84KJJNyHZ0g8m1D6/RF2RKIpIZZ+LEUHXIyfdg9tPf0RHkNhcmXjzqVhps2vIsJOy0u3vFEm/ovznlp8dGEMouDvLJ5jVg/JdqUGzXJpAvlajiTxnmTqPUzRPc05LxDyUjFRdtQQOymIydzX4Yc8fqqVT2Ae9crmbuimRCxeXY5FSVqIVx/AT4fBlGPxzZ4QtHrfmTmA1sXKsxhk+10ATQWwCvN3/Kpg4qVdj6tgYupy2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MB+IKH8dUvj1KV7BPOiYrmQozT52k+tOPbHXD3ZaCNU=;
 b=cxDn62GLmHgz4Id2aRQxFCzYHImQ3V4K6sqXcPSjqNMzuWj7BtQasug0sFx1VKir5YfcgPP+Untz2cselXUCdVDK6/GJeaXcrVkENGXFb0YGuggqBGZQJCLwZw+1P/FT2P1dv09ZHAZsHmE6tTpbG0KbOvtSMmwk0xqj8GLJrJbRAXo6iwdYnSbWBBPKjyioPKp8ROk8lkRYP7fg461DKxaFXjvObGOPb/DFz0gSSi6QrO3xjuxe7kSuGxby/xlVlUyi9ERX2wZci34pPniQYRjsqFiALpARAcKhd6/JqHAoUbeeQ37HvMAIwz2ETOohEGo4io3l4Xmrx1FtN+/ywA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=bootlin.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from PS2PR02CA0039.apcprd02.prod.outlook.com (2603:1096:300:59::27)
 by TYZPR06MB5976.apcprd06.prod.outlook.com (2603:1096:400:33b::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 07:42:43 +0000
Received: from TY2PEPF0000AB86.apcprd03.prod.outlook.com
 (2603:1096:300:59:cafe::ab) by PS2PR02CA0039.outlook.office365.com
 (2603:1096:300:59::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 07:42:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB86.mail.protection.outlook.com (10.167.253.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 07:42:40 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 823D0427EFC0;
 Fri,  4 Dec 2026 15:42:39 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com, wuyi.shen@cixtech.com,
 cix-kernel-upstream@cixtech.com
Subject: [PATCH v9 0/5] drm/bridge: trilinear: add the Sky1 DisplayPort
 transmitter
Date: Fri,  4 Dec 2026 15:42:34 +0800
Message-Id: <20261204074239.133559-1-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB86:EE_|TYZPR06MB5976:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ff0e95f9-b4f8-4955-ed29-08df51da2d26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|7416014|42112799006|1800799024|82310400026|376014|10067099003|261021121427099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009221727099003|261009223027099003|261009223327099003|261009220027099003|261009221227099003|18002099003|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: +DGhEGc0c73662ZSIyut7iExw0HxcVkYdSC8VGy6EHnTZUxN8R7FegB+5UIhwTeg2H0Pfc5Xdw07mtVKd73vnXWtInpYxsexfrd8h6eMKtJbkDG8lVRakfBoko7h8wBKqQoG+0im/NSl97JI6Tx666xvJraW8d5LEVP9IM1jhkj/9Ir7r2Do3l2yb4cUBxw05/HGX/LQ89f/SKfEesrc+lveN5M4/2WFvppbOMBNLhdiwapAPB2wfuDoqZL2KlTFspmZScf0clFgLH5Ishaf/KLU8DBltOHVFEA/m8Sx07rcgtDyVUyYY/daensNbnj7U1P9DeajjEHu+Ev4sag2bzqCFJmkF4ZzR1VHUkJO/KFWAis8u/iDVnEWEdu3p/SAhF8E6Trti6wGsaZu3+1Ea0VW2dCMob95f5JvQ1mM8ifjNuTOiWCp8wAdnQry7h+yMIkhGQOtVUj7YPGudM3idqPQdN0dR7J7jWVgSk2/XGaBXwtkdFhdovNNmdhkkmpR4tDf/RFZzUt4pAxcqCQukSHTDLqjruPZCo42PJUbXVJdmqOrRDLUIjMf8MMR0XuQP/ZsWBIGrlSBntKztlinJYlRb+iERhRoTgbuwmCNxWj1IPFgL61y/klcGB+EobrkSI6esK0/791fGX+B4WfAtMc8PbkxkOOoH2KjP/HxKSY2zdSaZh1nvJrrxbGbdGRWF30RvN2/4wDBZfbDoU/1aw==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(7416014)(42112799006)(1800799024)(82310400026)(376014)(10067099003)(261021121427099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221227099003)(18002099003)(5023799004)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RZS96bJ5Gdb3hqWJZKmRoaikXqICh4DYg3THJNhgzUJ6LrYIfr5djvsdxwEb8cn7Ijz0uXUvtb2bzj6KuVexBo3Ux2J3Mb6C4It2rR3XT29pYt22jZA3bri2Yd8pKJl5QgLO/VS9xS2DsbHGELi/H/M51k3aEMgHm4b28S0VX+hpfVZNT07qXtJ/0qQVNz9R6b6XFzOZJwIwiRSTFrH62w3mCTt+zBT0VoPcH/JqRBHgjCbpSkdTFrSKhD8PpXwiAwImoBFmml/F9AYZrGqLUwSRvkKnXpo9YBu76SiNtH1JKNEagGzRbWFkdLYMOBMbwbQezW1fvBZfer/jpiN34V3/pgYqLeU1yLQeW/EIKhbFfr4qWlQP3O3XML0IKFT++Hlt1JRXTgPls4b3bnrqCjkSuLgAu0r0Cfl+/lMcVvYaY3xg4JtodhUNs9gEDG92
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:42:40.9713 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ff0e95f9-b4f8-4955-ed29-08df51da2d26
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF0000AB86.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB5976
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Trilinear DisplayPort transmitter as a DRM bridge, with the CIX
Sky1 platform glue behind a platform data structure.

The hardware layer, the DRM bridge and the core state machine live in
drivers/gpu/drm/bridge/trilinear/, so other SoCs using the same
transmitter can share them; the platform registers its own dptx_plat_data
through include/drm/bridge/trilinear_dp.h. The transmitter drives up to
four lanes at HBR3 and has two SST sources. MST is not implemented and
stays disabled.

The USB-C transmitters and the native DP/eDP transmitter use different
RCSU video-adapter register offsets and bit layouts, so the binding has
one compatible for each. The Sky1 devicetree nodes are not included in
this posting.

Scope: DPTX hardware, bridge and bindings only. Komeda (the Sky1 display
controller that feeds these bridges) and the board DTS are separate
series. Nothing in this posting wires a full display stack.

Tested on a Radxa Orion O6 board; the USB-C DisplayPort output works
with the connector created by drm_bridge_connector_init().

Connector handling in this driver:

  The bridge is meant to be attached with DRM_BRIDGE_ATTACH_NO_CONNECTOR
  and drm_bridge_connector_init() creates the connector from the bridge
  operations. The driver implements the bridge side only and never
  registers a connector of its own.

Changes in v9:
- Link training applies the sink's voltage swing and pre-emphasis
  request before checking for a repeated setting, so the retry limit
  counts from the first attempt and the last adjustment is not
  discarded.
- dptx_deinit() sets dp->released together with the AUX unregister under
  the same lock, so dptx_bridge_detach() cannot return while the AUX
  channel is still registered.

Luo Liu (5):
  dt-bindings: display: add CIX Sky1 DisplayPort transmitter
  drm/bridge: trilinear: add the DPTX hardware layer
  drm/bridge: trilinear: add the DPTX DRM bridge
  drm/bridge: trilinear: add the DPTX core and build glue
  drm/cix: add the Sky1 DisplayPort platform glue

 .../bindings/display/cix,sky1-dp.yaml         |  133 ++
 MAINTAINERS                                   |   11 +
 drivers/gpu/drm/Kconfig                       |    1 +
 drivers/gpu/drm/Makefile                      |    1 +
 drivers/gpu/drm/bridge/Kconfig                |    2 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/trilinear/Kconfig      |    9 +
 drivers/gpu/drm/bridge/trilinear/Makefile     |    4 +
 drivers/gpu/drm/bridge/trilinear/dptx.h       |  113 ++
 drivers/gpu/drm/bridge/trilinear/dptx_core.c  | 1061 +++++++++++++
 drivers/gpu/drm/bridge/trilinear/dptx_drm.c   |  746 +++++++++
 drivers/gpu/drm/bridge/trilinear/dptx_drm.h   |   17 +
 drivers/gpu/drm/bridge/trilinear/dptx_hw.c    | 1386 +++++++++++++++++
 drivers/gpu/drm/bridge/trilinear/dptx_hw.h    |  103 ++
 drivers/gpu/drm/cix/Kconfig                   |    3 +
 drivers/gpu/drm/cix/Makefile                  |    3 +
 drivers/gpu/drm/cix/dptx/Kconfig              |   15 +
 drivers/gpu/drm/cix/dptx/Makefile             |    4 +
 drivers/gpu/drm/cix/dptx/cix_dptx.c           |  179 +++
 include/drm/bridge/trilinear_dp.h             |   84 +
 20 files changed, 3876 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/cix,sky1-dp.yaml
 create mode 100644 drivers/gpu/drm/bridge/trilinear/Kconfig
 create mode 100644 drivers/gpu/drm/bridge/trilinear/Makefile
 create mode 100644 drivers/gpu/drm/bridge/trilinear/dptx.h
 create mode 100644 drivers/gpu/drm/bridge/trilinear/dptx_core.c
 create mode 100644 drivers/gpu/drm/bridge/trilinear/dptx_drm.c
 create mode 100644 drivers/gpu/drm/bridge/trilinear/dptx_drm.h
 create mode 100644 drivers/gpu/drm/bridge/trilinear/dptx_hw.c
 create mode 100644 drivers/gpu/drm/bridge/trilinear/dptx_hw.h
 create mode 100644 drivers/gpu/drm/cix/Kconfig
 create mode 100644 drivers/gpu/drm/cix/Makefile
 create mode 100644 drivers/gpu/drm/cix/dptx/Kconfig
 create mode 100644 drivers/gpu/drm/cix/dptx/Makefile
 create mode 100644 drivers/gpu/drm/cix/dptx/cix_dptx.c
 create mode 100644 include/drm/bridge/trilinear_dp.h

-- 
2.25.1

