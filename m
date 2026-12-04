Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953D7606A33A
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:43:46 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C925C112F1A;
	Fri,  4 Dec 2026 11:43:45 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022113.outbound.protection.outlook.com [52.101.126.113])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F40EC112F07
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:43:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yv+s+Oxm1aYD/ObTFceXackoWv+t8M6C42dkE+pYNvlGspfZ3C9hPEyReErotOmSa+cXfvvIXGmPQwOVfXXGE1skW2Wd3N/8CoelBi9FUiCl/Gte5T1ngymFjf61QKG2813+ox81s/PHnHHQ6j7PoLRvjb6UW3Vk2JJ/4dXlS2NxwCrQHOlL4LyFnGt2p3MRI3y4kv0/3jlJ2EHmmzMAClIq1KAqbZAx6JAHGSYyZG/B4AZV0qugOxJM4yNmIj2GBGKrdUvg3vJsNVKgDdLFtTynU2suy5j8VduAHAz/aoMVPhmuePFRF4m9HQ+RmPA18tIM2wJSWMvVlA0NHR3O8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UauXetDOdEbYbCURkLaPfD3gb9OCshM8m4PWKQXdf5w=;
 b=WSAaeAHwThV9Ahba/zAhVJZz2HQNyshdBYJxPRIQmQC3CESY1Y4I9W4PnKacTnD91VcKVotnWyhOrYohG5slZGAfLBGvQsK/HD1gOnTXTpNki4rAfXHIrGVev8VlvLVwuH6p/TrMaKWp+BGR3YV8hzRaceEsBv+We+k4WbrcmrMRg15hqaLanB8OLjUf8v7ny0A+LVHCI5GZ5oOjH9fwbcDamoh46OEZdv9uK9vMuHZ1CeL5iTEzexZZnlqIiwA9jxHf53GnpPm9bhzkSdDnzvb2r/yEqxC4zNcWQwVUUZdLzUwvzEpRuF8kyEiBzYApP4EXMjzfvco6Gmxma9B7qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=bootlin.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI3PR03CA0011.apcprd03.prod.outlook.com (2603:1096:4:297::6) by
 TYZPR06MB6993.apcprd06.prod.outlook.com (2603:1096:405:45::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.5; Fri, 4 Dec 2026 11:43:35 +0000
Received: from SG2PEPF000B66CD.apcprd03.prod.outlook.com
 (2603:1096:4:297:cafe::21) by SI3PR03CA0011.outlook.office365.com
 (2603:1096:4:297::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 11:43:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG2PEPF000B66CD.mail.protection.outlook.com (10.167.240.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:43:33 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id E990A427EFC0;
 Fri,  4 Dec 2026 19:43:32 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com, wuyi.shen@cixtech.com,
 cix-kernel-upstream@cixtech.com
Subject: [PATCH v10 0/5] drm/bridge: trilinear: add the Sky1 DisplayPort
 transmitter
Date: Fri,  4 Dec 2026 19:43:27 +0800
Message-Id: <20261204114332.280808-1-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66CD:EE_|TYZPR06MB6993:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e691db03-df60-47e1-d0cc-08df51fbd3a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|42112799006|23010399003|36860700016|1800799024|7416014|376014|5023799004|261009223027099003|261009221227099003|261009220027099003|261009223327099003|261009221727099003|18002099003|3023799007|10067099003|56012099006|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: OEz66SVXCzp15Y4McLLvciJL4tRYYx3oZJnc090L01XRfFmosZyF7l2CMCd/kNMJEexXCm7r9MGNhm5LtUxUTmbT7LdiOFsWDNYdHJevnsb07jH9Dxde5Y+v+2a55Yx+kIPtucD3ZofJyeqGP9gj7Gzy7Gm3QeU9zk/J7o8odomjEmt/KNIW8v6bZYbaICkb97lOK7G/QVtujVt9bSBZA/3K77JsvIBT/AP7Le3YdJdaNB1LarULtWq5uL/ZfpCdi47EVhHsh8fwMf/sQawK0t8tcO+rug00tJWT/1AYEsALbvKxun3FNP8GAHiygQteGHmG7b1/DjtEKkzNTh0tgKdZhwOhZPwnHpBvA+Rp9fwqyw/uxkZ8x3N7kulUq7O223SgMOtlDbBn+qY9wPWR+GV7/Oud4fCXc2k5ymef2OwBioUSe+DsJvE/hsOMPuODOpsba8e7e5pkW9vMKlEl0c6oIaLiQfn0PUX71jobbOfCms0EZfgSbs96B/vpAlLzWBKIv4aWDodcK6lPbBUVsqznRGjH5lUy4fBY+PDGrBMcgjIsqnQvYPpBa3hA9fABz5/Q6Yd6A3DMM9aepit5PyuVFOgtFTx2R4rbQkRrl4Gt0jHHI1L9abrRJcG/W+q2puHY9W14Ngg9EVpjYwCtbywDpp7059D+mdkPbm+FnGwr6bE2SBomXiGYGIaQ1JQyLS2+Cal7oHq2eHoOIYcIzQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(42112799006)(23010399003)(36860700016)(1800799024)(7416014)(376014)(5023799004)(261009223027099003)(261009221227099003)(261009220027099003)(261009223327099003)(261009221727099003)(18002099003)(3023799007)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6prcbGkhrMGxE5MQLKmlFTZO2ZrONgQCOiAm46sGTw/gpw1jsvYKF51LIR2psatDEk0M3OdsihyY6auNv6S/PUsy56DN4X4H6phZr+/9/1HXUoXOcWlrPa47pFOB8CtaEsU9UzjZsFhbEK5kRkNxgK24sAkI3Jm1mTezAaaCXUwsMygJ1klqvqCTexWx9G9LO1rfHEoMZIDmCahviWxvP1zLc/8xFF5EIMXVplic4ywQ1hxinNwAD3l3sfKSgD5SgK8mTiepx1CP1C/NlUEptPX+/bH2hQW9UmrulXrVE0ntP8yT79ENoXA2zt/OW7Xi7I+FtgvWfMH0OXws/EXV54FxYolyy2uTUdpKs5Pk6QmLuztpWMVtFDLDaP22iazyF128OeeraSsOuuuhWKXx+aBQwqjFlLkmMpbrEgBaL5Cdq58IxdEuAhQ96YOVPyiV
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:43:33.6645 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e691db03-df60-47e1-d0cc-08df51fbd3a2
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG2PEPF000B66CD.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB6993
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
  registers a connector of its own. A bridge wired in front of the
  connector is chained from port@1.

Changes in v10:
- port@1 is resolved at probe: a remote endpoint means a converter
  bridge ahead of the connector, which the bridge chains and releases on
  destroy; without one the port feeds the native DP PHY.
- Link training gives up when HPD drops, propagates failures other than
  -EIO, programs the PHY swing and pre-emphasis before the DPCD request,
  and clamps the pre-emphasis so swing plus pre-emphasis stays within
  3.5 dB.
- The PHY is configured with the lane count being trained, and the
  enhanced-frame flag no longer leaks into the caller's lane count.
- The hotplug replay waits for the common PHY from the event work with a
  bounded retry instead of polling in interrupt context, and only the
  HPD interrupt sources are left unmasked.
- The stream clock is divided by the pixel-per-cycle factor.
- RGB tries 10 bpc first when BT.2020 or a deeper mode is requested, and
  the bpc is rounded down to a supported value.
- VSC is refused for 4:2:0 when the sink lacks support, its dynamic
  range follows the pixel format, and BT.709/XVYCC/DCI-P3 colorspaces
  are mapped.
- The secondary data window is computed in 64-bit arithmetic.
- atomic_check returns early when the CRTC is off.
- The platform glue stores the dptx_dev in drvdata.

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
 drivers/gpu/drm/bridge/trilinear/dptx.h       |  114 ++
 drivers/gpu/drm/bridge/trilinear/dptx_core.c  | 1077 +++++++++++++
 drivers/gpu/drm/bridge/trilinear/dptx_drm.c   |  769 +++++++++
 drivers/gpu/drm/bridge/trilinear/dptx_drm.h   |   17 +
 drivers/gpu/drm/bridge/trilinear/dptx_hw.c    | 1418 +++++++++++++++++
 drivers/gpu/drm/bridge/trilinear/dptx_hw.h    |  103 ++
 drivers/gpu/drm/cix/Kconfig                   |    3 +
 drivers/gpu/drm/cix/Makefile                  |    3 +
 drivers/gpu/drm/cix/dptx/Kconfig              |   15 +
 drivers/gpu/drm/cix/dptx/Makefile             |    4 +
 drivers/gpu/drm/cix/dptx/cix_dptx.c           |  181 +++
 include/drm/bridge/trilinear_dp.h             |   84 +
 20 files changed, 3950 insertions(+)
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

