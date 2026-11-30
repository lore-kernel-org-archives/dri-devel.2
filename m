Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96376606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:25:40 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 020E110ED65;
	Mon, 30 Nov 2026 02:25:40 +0000 (UTC)
Received: from TYPPR03CU001.outbound.protection.outlook.com
 (mail-japaneastazon11022143.outbound.protection.outlook.com [52.101.126.143])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E38C910ED60
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:25:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=amK4B+sD1N3QufwbFhAghH3Vu+vkVh5lxuS6Hl4j7NQ8yX2UHarBca8AJgIVtOtv3QfJQDUbONhmMBJEEc1n4B/mlgX+Xgu++V6tun5lhnx/kXSX4+NWOXlAr8410VlBmumXfnSJmrYOhNakpa1lqGbxSyGAckemlA6ADuSbAGQlIqwPxFWyLbM5fmNBDpCRP6nyKNyvI3WPClXhfgeILTw1aydNnBTxAY4yy60AIXpNIcSCwuqRghSUrgFhimrT0iulucHRXJWdXY4CMSQUwV/i6epgVnjxkZsOKQygxA2Any4iQkdR5kXrgGM4Hbubm1nIE6IvlUNTKb3DVXxtYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F0eYnhcnNiH9y34oT8hajV/l/SxCCqew6QC2Qaoh/s4=;
 b=hWiOCnWKNQREa49Cr8OJZ1qOQ126e6QLDeB+4QMb1pktSp3wpCNP6Kb0OgVevR5TnS7PtTDGiuJ7U0M3tR8WQYpFT9RhmD2Bd265oHJWC9RtE4TUq3ht2gpONRZhbSqMQ0jEqn2GCZeuJAjQvatgmsVXvFymm+XkUrAUA33Zj/jjfaEqkot4VLzwWrouzfc/4zv3daXQo7eYrxYfsb8d53Wx/vtfKQxv4bsQQ8fsWUY3tr1jzZ0/vDRJyhuRMLNxBmFkkb2e9pvpvu5+/IVjPOeqVPxHh1CfFQQxgwoEpilGgcOoUUiDcF+czOoEny5W7lTTvSCDTWEZ7rL3x8S+0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=bootlin.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SI3PR03CA0010.apcprd03.prod.outlook.com (2603:1096:4:297::7) by
 TYSPR06MB6526.apcprd06.prod.outlook.com (2603:1096:400:481::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.8; Mon, 30 Nov
 2026 02:25:14 +0000
Received: from SG1PEPF000082E2.apcprd02.prod.outlook.com
 (2603:1096:4:297:cafe::39) by SI3PR03CA0010.outlook.office365.com
 (2603:1096:4:297::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Mon, 30
 Nov 2026 02:25:13 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 02:25:12 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
 by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 011C4427EFC7;
 Mon, 30 Nov 2026 10:25:12 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com, wuyi.shen@cixtech.com,
 cix-kernel-upstream@cixtech.com
Subject: [PATCH v8 1/5] dt-bindings: display: add CIX Sky1 DisplayPort
 transmitter
Date: Mon, 30 Nov 2026 10:25:06 +0800
Message-Id: <20261130022510.762141-2-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130022510.762141-1-Luo.Liu@cixtech.com>
References: <20261130022510.762141-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E2:EE_|TYSPR06MB6526:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 18ee0dd1-9553-405d-3fcc-08df4e892a2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|42112799006|23010399003|1800799024|82310400026|7416014|376014|36860700016|18002099003|22082099003|3023799007|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|261021135927099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: B8/e/J8+cyHe7ybKLHOR0h+9ciThQjyoKvIVUaDGriU6D+Mb0Fw7wGhXxbouED+GpXTrfBfs887QvpO28u48rcCnQdP3YVy3vDFOXnvMim6uqVT1edOzVdXlXQfM59KlsVI3oZEyBsbPX3RCa6ZewLPxj5J1Bst46LTodXi6ITwRHZ/BF6gKOeApMRKZTBIJ99QsgkHjIPWVpElXvH5AiA9YO97EKUa7fauQTDuAEbO3eTzG4dV4qi2NGMlzg/6SixDQfmiYxM6Mt8TFxlH5dJDLfiVdbrbtDypRMU7m4yQxnSZhPh4I6WMpnpZLy/joZq/p7piAgyv+S9T/R9OKKikp582SxDPYtQRaD2Llp2R3XcwDa+WSi7OFU2+6RO7ZHOelU4MuyBmLews2oT/rlXQqKXXCiR7VNb3tvDe7o0Dn4VNos7rzSrjuodAgk140raKoSlVeMLJp1/aedaCEz/wwYuMEVJpTfCPDQ2HA5TGv0gAtjm9iRDksdPdQBeYIoe3c221lrnjyaSQFw+2eq9+TPQzxHXFc+lpoVjdDBq1jFB/Iea2jC0wwm+2LfNCCoE0+ksUNMC2Vi260xhO3oY0uF8Tg/OBOcwm5PkZvWe2c1vNF2J+by/QDhrFFAFRl+G+hIroYRZABn4Juxyn0HQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198; CTRY:CN; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtprelay.cixcomputing.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(42112799006)(23010399003)(1800799024)(82310400026)(7416014)(376014)(36860700016)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261021135927099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DR/1XiKLO/Kux4IRYoTyQrzi4eYXL3v//kE+azionatkNZ2sw+AXbWXD/HuoAar7KAgG/TWZcJ87teQq4LJGuaaF4UNpK2M8bZH9tPQvRAb0BFIGF79Go9twtGsZGnh3MG0OB565sYhesjut8RS+x6OnYaOa8JvXnbWxgXst1T0BeQ7gV1D9xdxKejfiPEJq//TquJiuJYfJCvbWRNnpdSd2fO46hNq5sL86HXxXBogXXC2KRcseRh/H9vVxvexxtGRW47omjsyqUUF+XS7xKBTWKXrEQdomnKKoAEKFuyF1YDARECC2WBAW2RcbPpaoQ0qHXUc/TnQQ5S4gAznXz49OC2vdiu5hj5E7ASVqrjHd05rdKir4gNSFHKnYlj0G5Y2ma4P+e1XrbS6bZcGKdR/ch6oMofeWkV7Eb9Ewky6UYrSLCxwyXUSQQgsYTQY3
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:25:12.9765 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18ee0dd1-9553-405d-3fcc-08df4e892a2e
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811; Ip=[222.71.101.198];
 Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG1PEPF000082E2.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6526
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

Add a binding for the Trilinear DisplayPort transmitter integrated on
CIX Sky1. The USB-C and the native DP/eDP transmitters use different
RCSU video-adapter register offsets and bit layouts, so each has its own
compatible.

The binding describes the full video link: port@0 is the input from the
display pipeline, and port@1 is the output towards the display
connector, a bridge in front of it, or the USB-C combo PHY that carries
the DP lanes to the receptacle. The driver drives the link through phys
and gets its connector from drm_bridge_connector_init(), so it does not
parse the output port; the port documents the board wiring.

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

