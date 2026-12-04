Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC28606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:11:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C99E110E518;
	Fri,  4 Dec 2026 13:11:05 +0000 (UTC)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazon11023104.outbound.protection.outlook.com
 [40.107.44.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 156CF10E783
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 13:11:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DPTOzwTIIj+4i8/SQjHI3eJBqVKRj1vZqZWkmMYNinNzHF9kNtUg8c6UFIXv7p7kpUg7KlOiAARSo1F7DROdKzojwRFDspuA57PDFhSJT+hQrTfACydQi6Q9kXy37bvmD8+53BO8UqHOhSdfv8B4F976TI153yJ6QWS4homPOHWT11VthFX0igOqKYQwtIi3yH19dLaI2ZKLIJmSh8JKArDVmVKIBlz26hgfD4rla5rEwsmS+UPwXiR18yrrT/3FEHIuoOfbSTSpoyEkEBUddTRfV0lYVQ2E6koynPXjNTgyAShQFbUJtekrpuo6FIg4waDw9WvMztjDbDMC4XuNRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i/QlL+ST6SH4mScFrKXHHbk8jwopIoIFpjigDlv/ZPU=;
 b=wTNADj9aasDZ0Y7i2mfEZUL6nFa5GscjLW4ZfRecSekSxIRrQFzBAkTPBwE0yVclA5GesjCBmxXYvIjBuJfIIXRxZZcNbJvFWOwnO2J9sv8vn2Hk3XN8kXFYZ/0LaTBztIAThQwhNzVlVCQJ3FsRLLXjbs/ngxZq6YAtvXTxesbcVAEIRZMZGgTbVIcf1a9dS87dh12DdXigLtp2jiWGJBY3H21UMxTDO+lLDkQyV/4/y+yaISqczHI0qQ03rME4pdEhT5NdcuoJcdEnNk9uDV5NIbMiQ0FDlNPs+EmraBpkt2oMLCV/GNJAiutW2odhSh0h+vkGg1WQ/0mIt0fqRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=bootlin.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from JH0PR01CA0065.apcprd01.prod.exchangelabs.com
 (2603:1096:990:57::7) by KUXPR06MB8655.apcprd06.prod.outlook.com
 (2603:1096:d10:a0::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Fri, 4 Dec 2026
 13:10:56 +0000
Received: from SG2PEPF000B66CD.apcprd03.prod.outlook.com
 (2603:1096:990:57:cafe::9c) by JH0PR01CA0065.outlook.office365.com
 (2603:1096:990:57::7) with Microsoft SMTP Server (version=TLS1_3,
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
 SG2PEPF000B66CD.mail.protection.outlook.com (10.167.240.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:10:55 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 768EF427EFC8;
 Fri,  4 Dec 2026 21:10:53 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com, wuyi.shen@cixtech.com,
 cix-kernel-upstream@cixtech.com
Subject: [PATCH v11 1/5] dt-bindings: display: add CIX Sky1 DisplayPort
 transmitter
Date: Fri,  4 Dec 2026 21:10:49 +0800
Message-Id: <20261204131053.351956-2-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204131053.351956-1-Luo.Liu@cixtech.com>
References: <20261204131053.351956-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66CD:EE_|KUXPR06MB8655:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 9f8d0e3f-b42d-4ea6-6633-08df520807bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|42112799006|82310400026|23010399003|36860700016|376014|7416014|1800799024|22082099003|18002099003|3023799007|261021135927099003|261102123227099003|56012099006|261026140227099003|261028144727099003|10067099003|261022105027099003|261026121527099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: cG772bxjAAVMcP63Nt14J0RpWEBFhrRKwRtCb0SDmyhWeg/bSjIcdgqeNCg3B6SOrVFeDMGkl8w9pZXyJ+M8+niONxZK5s+F/xmV3fxGvtNQNakmHIQVewMkx+f/Sqb0Ec1KQRMud7Zllu/hM/sFSN4ADG+8SQzHEcXgpkTw346HkL585x5bwG14mxt6aILtzaMP8MyaCQy2urgaG1aQLo99+rxET/cWSsO9nDzamnvUDcjG0mVEf18A+Pz1/TpsL7AL1zPhxdYYS7GTZ9g/yVFmN0NEdXsBG0CvRnMAJ5yFjIMZ8DfOXHSBXEWMgMrrlsK4ponTqoge7udmGKsxTG74lASKxvJ8G7orZC4XDvfJd9uLf4NVRyHlOdRN1x6vvQi/Xy684CTtfYxXysbz1hB020xs1PA5+7QSOvAnFiZtDiTaZ3mjP9bD/TR4+soO6DJdR7lwSmk2KjL/fTEqBk7Gu7TnPMQk2U7uKHV9AovQYLMmh+Y3JfQMCFPtEDqTmXiHqbNHh3n4zJuJAdkn6hlIlJ9ThUOx/0iULKDfIVDr/VGJMgwBV2wkMeTeOHd80KgyyXltgDNoQqMYyOmQuA+FFQkH/jSErrDZF5RK7P8fC+szym/EIS2WtRfIwusmaINmOUkkqtzUCmaS4zqbog==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(42112799006)(82310400026)(23010399003)(36860700016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(3023799007)(261021135927099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(10067099003)(261022105027099003)(261026121527099003)(261009223027099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jfITXIH/4FR8ayGh7/VtO4uIT8DVF3CRabCljCVpqayPMknf7WkO/nOi6Ps9XUW+wzApr/e5JeNeYEikUHlQwNKSF+GnFPfaFTVOCut5S9ze2Xi0uI3L5WEE6WCS2/bjujL5s0bJM0KpCWvIurcIVKB6iM1W8GGW1LYX9wnC7kBEPEFh1wp5+4+Zm/q2LQQw/wxOI2e6VhCrIUUsgGzuHg7cVLkjbxyY5q5VLtFnwBFT6+C8qkV2UaGiaw7Nvhq/S/dwQ3xkxHMQHJE8t1YG0bBMT6u7ilgEPcRvF7NxHDvtykfjXV3WDI/fnyKicOXzEiv+GlSuvo4kOqWmSO3lPXjPFNkJmEXvGF8I0aibKuSGXHIqWrOcEIWpdDRNzlYLPc5fugIPJwqsewrpXN+bQ4XvVDn+r2fXXn/ByDumSehCfrcjUORkih3SI+rQWCwm
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:10:55.0643 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f8d0e3f-b42d-4ea6-6633-08df520807bd
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG2PEPF000B66CD.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB8655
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

