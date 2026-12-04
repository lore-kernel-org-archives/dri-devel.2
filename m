Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6B6606A33A
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:43:45 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5C79112F17;
	Fri,  4 Dec 2026 11:43:44 +0000 (UTC)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022088.outbound.protection.outlook.com [40.107.75.88])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A003112F15
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:43:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NdUr05Mb0Ai/9nzhhOStx19cssNy0KcNXOwD63B5Fx7KM3atitq1WOTXfAIBooIUuizD2zz8OqabC911HzMCclZD6gH4/JXP2kOhw2NJC8h2IdlycaLHvyTyzwjQbdwMFzdP3BxJHheDDDZ8U4QfKmVxb8bgkx61sajPsSd6VJBxqZGRIUnC4ziiJAFo0KP7JLfDkUcty3IsrTyUqxWPFxsDWX4o57dqmG9OnZedPhoOS3XenOhqV0ZyVjy9eCrPxqw5KxKovcXykTwBnzHRG1hhp1QGffdzDmiVmbeTrioXYUMMfA/brye+tfSxJsPb4bAa2WEQFXNuqAv1klcNoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i/QlL+ST6SH4mScFrKXHHbk8jwopIoIFpjigDlv/ZPU=;
 b=yOemC1VwmnEVu7/nAgPeyixQ+v39l5XYqaCGxbUZwGAYBg7JpbSU1/8R9WpsPWzac39KrBrWsMO5vfHPvDGQXlHYMMikpASRSWxyDD3ido9M4wXldIsBKTa0eFmgNnhurDPUg1UJSEDSa86AWgkTg2/RiZ6Jtz48ChuXiyvyv1xwJDDi6h5Q+8fBuB10l0v5ydcDQizPV6TXCg9Q6VFs7FpXVGFSS9s6kv9UA1YsR92TT+gRU+q6G5tMTXJ7mj+cUJvDUTKghEyoZOoZJ7n9SQhxD1KRkN+8w6wBaR76q4w/7G8By4Qym8QVaC+dTwbP0q+ia2fGbS9E9deMuSB1JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=bootlin.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from PSBPR02CA0018.apcprd02.prod.outlook.com (2603:1096:301::28) by
 JH0PR06MB6811.apcprd06.prod.outlook.com (2603:1096:990:48::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.5; Fri, 4 Dec 2026 11:43:36 +0000
Received: from TY2PEPF0000AB84.apcprd03.prod.outlook.com
 (2603:1096:301:0:cafe::74) by PSBPR02CA0018.outlook.office365.com
 (2603:1096:301::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:43:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198)
 smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB84.mail.protection.outlook.com (10.167.253.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:43:34 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 07B80427EFC1;
 Fri,  4 Dec 2026 19:43:33 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com, wuyi.shen@cixtech.com,
 cix-kernel-upstream@cixtech.com
Subject: [PATCH v10 1/5] dt-bindings: display: add CIX Sky1 DisplayPort
 transmitter
Date: Fri,  4 Dec 2026 19:43:28 +0800
Message-Id: <20261204114332.280808-2-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204114332.280808-1-Luo.Liu@cixtech.com>
References: <20261204114332.280808-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB84:EE_|JH0PR06MB6811:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 8111fa66-5c41-4fff-5673-08df51fbd444
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|42112799006|82310400026|376014|7416014|10067099003|22082099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|261021135927099003|261102123227099003|261009223027099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: 4mRf+qkeCv3xdsbnaR49KYYWsn49RhYaciJeWlE85L9JWfboV8chvg2tqdWjZINPkRoNara3tukeAgV0CrerYTPOMM4UmmcQ7OW3OGXo5PRiAZ/LRn9w50S8miDbhW+wt0QfZOFNemDDwZRAYgn2JlJZ67gyB0Yy2ImDbSJqJPqjKw2l/h7wSrrYRQnUdafBn+71D+B2eNwD4Dv2qD62oS8KeJsGtveH16104uUsN2PHE4ncVcRvtWvXeN2kmZMfHMxob+l32YEnDr/Hy/nRj1GMbb7jQZkJiEqMA0nf8FjlwEkTXaf4FP+v3KIuA90ErdgS0YJENgasmtbaalz3ZwBCksZa54IXiSGVGOK+AmepFMwa9JaB6/AnUvuhTSBzbIPnVdlwlSj6ME1Bio5k3966pq4LNvuOJqItD5IlSXFV01V/SsKWGWRHN2RPpuWUSmy/hMOMVNj0iOb++ZnQJCiiBab2k3NTMZ9lOJOWuOBqhoop8skB5pgbMZBWZ46KIYl0PVap9totjww59O+efMgv8Ae4ONgLDemFUyE6gKNvpH6jhb/ygNdJIm3b0OYYdamTUC86sDOC/AL4AqoOi19G8NLLNNbAw9sRN7F5cowDQbH3dzfVHdVRitdiVIylE6vL2NLVTFxfK+ZoarV3qQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(42112799006)(82310400026)(376014)(7416014)(10067099003)(22082099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021135927099003)(261102123227099003)(261009223027099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: V7sugRUlzGfmKra89g0AFU4sRX+8eVBpHJvOPJuCJsnzJ892oedf4Mk4GUtr4vDOS4Hz1TgyyJ0wfGdZoPf6EwF2sKpvGdiqtXSO0mSdi2Cd9hJsXYkxjKjEtq5sMBx7me9u55HPpoldsTGkIQtV5deWobA7xoAJc6UMb72bRStBf7BD5X8SwX5os603zyMJogOlIzvQdvn/NKNUa/h3q5UpyuwIwU0dzClnHo+axCV6Gw9XyHIlZIbebVdJsviO7nbe42qJY6tXLxPSJ3ZeJFAyAYnC8k+st/dgWKrrLix+BPoHMm24AvMcOSc0w29rlx+By4ldesTPfuow8PVzmagY99ZGFhfgK9rteCE1PjDLU/7xzSbqsHPghp+OKjhz/6q4LffzCHbYIsXxE07inG4lQPVaeZUf1T4bv2aGqM/w6TB9agFbd6aFGx2Hpl4Q
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:43:34.3014 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8111fa66-5c41-4fff-5673-08df51fbd444
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF0000AB84.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR06MB6811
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

Add a binding for the Trilinear DisplayPort transmitter integrated on
CIX Sky1. The USB-C and the native DP/eDP transmitters use different
RCSU video-adapter register offsets and bit layouts, so each has its own
compatible.

The binding describes the full video link: port@0 is the input from the
display pipeline, and port@1 is the output towards the display
connector, a bridge in front of it, or the USB-C combo PHY that carries
the DP lanes to the receptacle. The driver drives the link through phys,
gets its connector from drm_bridge_connector_init(), and chains a
downstream bridge from port@1 when one is wired.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 .../bindings/display/cix,sky1-dp.yaml         | 133 ++++++++++++++++++
 MAINTAINERS                                   |   8 ++
 2 files changed, 141 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/cix,sky1-dp.yaml

diff --git a/Documentation/devicetree/bindings/display/cix,sky1-dp.yaml b/Documentation/devicetree/bindings/display/cix,sky1-dp.yaml
new file mode 100644
index 000000000000..d382e38637b9
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/cix,sky1-dp.yaml
@@ -0,0 +1,133 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/cix,sky1-dp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: CIX Sky1 Trilinear DisplayPort Transmitter
+
+maintainers:
+  - Luo Liu <Luo.Liu@cixtech.com>
+
+description: |
+  Trilinear DisplayPort transmitter on CIX Sky1. The transmitter takes its
+  video stream from the display pipeline through its input port and drives
+  the link through a generic PHY. Its output port describes where the DP
+  lanes go on the board: a display connector, a bridge, or the USB-C combo
+  PHY that carries them to the receptacle.
+
+  The USB-C transmitters and the native DP/eDP transmitter use different
+  RCSU video-adapter register offsets and bit layouts, so each has its own
+  compatible: "cix,sky1-usbdp" for the USB-C transmitters and "cix,sky1-dp"
+  for the native DP/eDP one.
+
+properties:
+  compatible:
+    enum:
+      - cix,sky1-usbdp
+      - cix,sky1-dp
+
+  reg:
+    items:
+      - description: DisplayPort transmitter registers.
+      - description: RCSU video adapter registers used for link setup.
+
+  reg-names:
+    items:
+      - const: dp
+      - const: rcsu
+
+  clocks:
+    items:
+      - description: APB clock of the controller.
+      - description: Video clock of stream 0.
+      - description: Video clock of stream 1.
+
+  clock-names:
+    items:
+      - const: apb
+      - const: vid0
+      - const: vid1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+    description: DisplayPort controller reset.
+
+  phys:
+    maxItems: 1
+    description: DisplayPort PHY the controller transmits through.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Video input from the Mali D71 display pipeline (Komeda) that feeds
+          this controller.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          Output of the controller. It connects to the display connector, to
+          a bridge in front of one, or to the USB-C combo PHY that carries
+          the DP lanes to the receptacle.
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+  - phys
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    dp@14064000 {
+        compatible = "cix,sky1-usbdp";
+        reg = <0x14064000 0x4000>,
+              <0x14050000 0x400>;
+        reg-names = "dp", "rcsu";
+        clocks = <&dpc0_apb>, <&dpc0_vid0>, <&dpc0_vid1>;
+        clock-names = "apb", "vid0", "vid1";
+        interrupts = <GIC_SPI 332 IRQ_TYPE_LEVEL_HIGH>;
+        resets = <&dpc0_rst>;
+        phys = <&usbc0_dp_phy>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    remote-endpoint = <&dpu0_pipe0_out>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                endpoint {
+                    remote-endpoint = <&dp0_connector_in>;
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..e3557e931c94 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6522,6 +6522,14 @@ M:	Satish Kharat <satishkh@cisco.com>
 S:	Supported
 F:	drivers/infiniband/hw/usnic/
 
+CIX SKY1 DISPLAYPORT TRANSMITTER DRIVER
+M:	Luo Liu <Luo.Liu@cixtech.com>
+M:	Wuyi Shen <wuyi.shen@cixtech.com>
+R:	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/cix,sky1-dp.yaml
+
 CLANG CONTEXT ANALYSIS
 M:	Marco Elver <elver@google.com>
 R:	Bart Van Assche <bvanassche@acm.org>
-- 
2.25.1

