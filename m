Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860E4606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=mAsJGN6W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E415310ED4B;
	Mon, 30 Nov 2026 02:08:38 +0000 (UTC)
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D81310ED46
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:08:32 +0000 (UTC)
Received: from Hawking.lan (hawking.lan [10.0.1.4])
 by www.nmnhosting.com (Postfix) with ESMTP id 0053642A36;
 Mon, 30 Nov 2026 13:08:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1796004503;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=CHEPTAY0OIqErWskiUE1RPW9fuBVxKPs23f/OeEW3Is=;
 b=mAsJGN6WZKS4HMxlYaQYqO6GpSDdsrRkTkW7ERILnfN04m48W6WZptoGuQTyxi49QZijoz
 HTa4F5epcG4N9hXzuTT2SdlhQtlsCrFwSZYUOMfY40ftroxUrvZEiOQ1JkYFeHrh15fLbo
 3sTn7SbdfIiABK5NlMzAWu2Yu1cSO2Rr5wNNDBjCFN+dq1bVUYfz5pitdWDKTLVQL0ySg3
 /s4aF4/CPo8npFQbFse3a6auSbaiE4LXHwZGFrjPwmWff/hFxbWBTtLI02cosW3HC1cpL2
 rTMuh/kZRkUhhPC2rucpwgx2Obpqamtv/52qb5zqz76V3LFjBwVmaSi7M+ZoFA==
X-GPT-Reason: legitimate_technical_communication: This email is
 a standard Linux kernel patch submission which perfectly aligns
 with the recipient's known personal/professional identity
 (alastair@d-silva.org). The sender identity (alastair@d-silva.org)
 matches the From domain and the signed-off-by identity, and the
 content is a specific, technical documentation update for a device
 tree binding. There are no phishing indicators, no urgency/scare
 tactics, and the content is entirely consistent with the expected
 professional correspondence for a user at this domain.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 03/13] dt-bindings: display: sun4i: Document A733 TCON TOP, TCON TV,
 and HDMI
Date: Mon, 30 Nov 2026 13:07:48 +1100
Message-ID: <20261130020758.3593663-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Allwinner A733 TCON TOP1, TCON TV0, DW-HDMI 2.0
controller, and TOP PHY bindings. The TOP PHY uses a syscon reference
for RESCAL calibration.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../display/allwinner,sun4i-a10-tcon.yaml     |  19 +++
 .../display/allwinner,sun8i-a83t-dw-hdmi.yaml | 142 ++++++++++++-----
 .../allwinner,sun8i-a83t-hdmi-phy.yaml        | 148 +++++++++++-------
 .../display/allwinner,sun8i-r40-tcon-top.yaml |  44 +++++-
 4 files changed, 257 insertions(+), 96 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-tcon.yaml b/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-tcon.yaml
index 724d93b9193b..d556d8a1cdcc 100644
--- a/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-tcon.yaml
+++ b/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-tcon.yaml
@@ -35,6 +35,7 @@ properties:
       - const: allwinner,sun9i-a80-tcon-tv
       - const: allwinner,sun20i-d1-tcon-lcd
       - const: allwinner,sun20i-d1-tcon-tv
+      - const: allwinner,sun60i-a733-tcon-tv
 
       - items:
           - enum:
@@ -80,6 +81,9 @@ properties:
   dmas:
     maxItems: 1
 
+  power-domains:
+    maxItems: 1
+
   resets:
     anyOf:
       - items:
@@ -254,6 +258,7 @@ allOf:
               - allwinner,sun8i-r40-tcon-tv
               - allwinner,sun9i-a80-tcon-tv
               - allwinner,sun20i-d1-tcon-tv
+              - allwinner,sun60i-a733-tcon-tv
 
     then:
       properties:
@@ -361,6 +366,20 @@ allOf:
       required:
         - dmas
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-tcon-tv
+
+    then:
+      required:
+        - power-domains
+
+    else:
+      properties:
+        power-domains: false
+
 examples:
   - |
     #include <dt-bindings/dma/sun4i-a10.h>
diff --git a/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-dw-hdmi.yaml b/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-dw-hdmi.yaml
index c43b02ec884f..9b9ef5853675 100644
--- a/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-dw-hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-dw-hdmi.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: Allwinner A83t DWC HDMI TX Encoder
 
 description: |
-  The HDMI transmitter is a Synopsys DesignWare HDMI 1.4 TX controller
+  The HDMI transmitter is a Synopsys DesignWare HDMI 1.4/2.0 TX controller
   IP with Allwinner\'s own PHY IP. It supports audio and video outputs
   and CEC.
 
@@ -27,6 +27,7 @@ properties:
     oneOf:
       - const: allwinner,sun8i-a83t-dw-hdmi
       - const: allwinner,sun50i-h6-dw-hdmi
+      - const: allwinner,sun60i-a733-dw-hdmi
 
       - items:
           - enum:
@@ -46,35 +47,22 @@ properties:
 
   clocks:
     minItems: 3
-    items:
-      - description: Bus Clock
-      - description: Register Clock
-      - description: TMDS Clock
-      - description: HDMI CEC Clock
-      - description: HDCP Clock
-      - description: HDCP Bus Clock
+    maxItems: 6
 
   clock-names:
     minItems: 3
-    items:
-      - const: iahb
-      - const: isfr
-      - const: tmds
-      - const: cec
-      - const: hdcp
-      - const: hdcp-bus
+    maxItems: 6
 
   resets:
     minItems: 1
-    items:
-      - description: HDMI Controller Reset
-      - description: HDCP Reset
+    maxItems: 3
 
   reset-names:
     minItems: 1
-    items:
-      - const: ctrl
-      - const: hdcp
+    maxItems: 3
+
+  power-domains:
+    maxItems: 1
 
   phys:
     maxItems: 1
@@ -121,26 +109,98 @@ required:
   - phy-names
   - ports
 
-if:
-  properties:
-    compatible:
-      contains:
-        enum:
-          - allwinner,sun50i-h6-dw-hdmi
-
-then:
-  properties:
-    clocks:
-      minItems: 6
-
-    clock-names:
-      minItems: 6
-
-    resets:
-      minItems: 2
-
-    reset-names:
-      minItems: 2
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - allwinner,sun50i-h6-dw-hdmi
+
+    then:
+      properties:
+        clocks:
+          minItems: 6
+
+        clock-names:
+          minItems: 6
+
+        resets:
+          minItems: 2
+
+        reset-names:
+          minItems: 2
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-dw-hdmi
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Bus Clock
+            - description: Register Clock
+            - description: TMDS Clock
+            - description: AHB Clock
+
+        clock-names:
+          items:
+            - const: iahb
+            - const: isfr
+            - const: tmds
+            - const: ahb
+
+        resets:
+          items:
+            - description: HDMI Controller Reset
+            - description: HDMI Sub-module Reset
+            - description: HDCP Reset
+
+        reset-names:
+          items:
+            - const: ctrl
+            - const: sub
+            - const: hdcp
+      required:
+        - power-domains
+
+    else:
+      properties:
+        power-domains: false
+        clocks:
+          minItems: 3
+          items:
+            - description: Bus Clock
+            - description: Register Clock
+            - description: TMDS Clock
+            - description: HDMI CEC Clock
+            - description: HDCP Clock
+            - description: HDCP Bus Clock
+
+        clock-names:
+          minItems: 3
+          items:
+            - const: iahb
+            - const: isfr
+            - const: tmds
+            - const: cec
+            - const: hdcp
+            - const: hdcp-bus
+
+        resets:
+          minItems: 1
+          items:
+            - description: HDMI Controller Reset
+            - description: HDCP Reset
+
+        reset-names:
+          minItems: 1
+          items:
+            - const: ctrl
+            - const: hdcp
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-hdmi-phy.yaml b/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-hdmi-phy.yaml
index 1b47f3d99a78..6d44365badf8 100644
--- a/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-hdmi-phy.yaml
+++ b/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-hdmi-phy.yaml
@@ -21,25 +21,25 @@ properties:
       - allwinner,sun8i-r40-hdmi-phy
       - allwinner,sun50i-a64-hdmi-phy
       - allwinner,sun50i-h6-hdmi-phy
+      - allwinner,sun60i-a733-hdmi-phy
 
   reg:
     maxItems: 1
 
+  allwinner,rescal:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the RESCAL syscon node for PHY calibration
+
+  power-domains:
+    maxItems: 1
+
   clocks:
-    minItems: 2
-    items:
-      - description: Bus Clock
-      - description: Module Clock
-      - description: Parent of the PHY clock
-      - description: Second possible parent of the PHY clock
+    minItems: 1
+    maxItems: 4
 
   clock-names:
-    minItems: 2
-    items:
-      - const: bus
-      - const: mod
-      - const: pll-0
-      - const: pll-1
+    minItems: 1
+    maxItems: 4
 
   resets:
     maxItems: 1
@@ -52,48 +52,88 @@ required:
   - reg
   - clocks
   - clock-names
-  - resets
-  - reset-names
-
-if:
-  properties:
-    compatible:
-      contains:
-        enum:
-          - allwinner,sun8i-r40-hdmi-phy
-
-then:
-  properties:
-    clocks:
-      minItems: 4
-
-    clock-names:
-      minItems: 4
-
-else:
-  if:
-    properties:
-      compatible:
-        contains:
-          enum:
-            - allwinner,sun8i-h3-hdmi-phy
-            - allwinner,sun50i-a64-hdmi-phy
-
-  then:
-    properties:
-      clocks:
-        minItems: 3
-
-      clock-names:
-        minItems: 3
-
-  else:
-    properties:
-      clocks:
-        maxItems: 2
-
-      clock-names:
-        maxItems: 2
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-hdmi-phy
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Reference oscillator clock (24 MHz or 26 MHz)
+        clock-names:
+          const: ref
+        resets: false
+        reset-names: false
+      required:
+        - allwinner,rescal
+        - power-domains
+    else:
+      properties:
+        allwinner,rescal: false
+        power-domains: false
+        clocks:
+          minItems: 2
+          items:
+            - description: Bus Clock
+            - description: Module Clock
+            - description: Parent of the PHY clock
+            - description: Second possible parent of the PHY clock
+        clock-names:
+          minItems: 2
+          items:
+            - const: bus
+            - const: mod
+            - const: pll-0
+            - const: pll-1
+      required:
+        - resets
+        - reset-names
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun8i-r40-hdmi-phy
+    then:
+      properties:
+        clocks:
+          minItems: 4
+        clock-names:
+          minItems: 4
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - allwinner,sun8i-h3-hdmi-phy
+              - allwinner,sun50i-a64-hdmi-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+          maxItems: 3
+        clock-names:
+          minItems: 3
+          maxItems: 3
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - allwinner,sun8i-a83t-hdmi-phy
+              - allwinner,sun50i-h6-hdmi-phy
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/allwinner,sun8i-r40-tcon-top.yaml b/Documentation/devicetree/bindings/display/allwinner,sun8i-r40-tcon-top.yaml
index 7d849c4095a3..8ebb58d21d22 100644
--- a/Documentation/devicetree/bindings/display/allwinner,sun8i-r40-tcon-top.yaml
+++ b/Documentation/devicetree/bindings/display/allwinner,sun8i-r40-tcon-top.yaml
@@ -43,6 +43,7 @@ properties:
       - allwinner,sun8i-r40-tcon-top
       - allwinner,sun20i-d1-tcon-top
       - allwinner,sun50i-h6-tcon-top
+      - allwinner,sun60i-a733-tcon-top
 
   reg:
     maxItems: 1
@@ -59,9 +60,13 @@ properties:
     minItems: 1
     maxItems: 3
 
-  resets:
+  power-domains:
     maxItems: 1
 
+  resets:
+    minItems: 1
+    maxItems: 2
+
   ports:
     $ref: /schemas/graph.yaml#/properties/ports
 
@@ -201,6 +206,43 @@ allOf:
           items:
             - description: TCON TV0 output clock name
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-tcon-top
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: The TCON TOP interface clock
+            - description: The TCON TOP TV0 clock
+            - description: The TCON TOP AHB clock
+
+        clock-names:
+          items:
+            - const: bus
+            - const: tcon-tv0
+            - const: ahb
+
+        clock-output-names:
+          items:
+            - description: TCON TV0 output clock name
+
+        resets:
+          items:
+            - description: The TCON TOP interface reset
+            - description: The video output subsystem reset
+      required:
+        - power-domains
+
+    else:
+      properties:
+        power-domains: false
+        resets:
+          maxItems: 1
+
 examples:
   - |
     #include <dt-bindings/interrupt-controller/arm-gic.h>
-- 
2.53.0

