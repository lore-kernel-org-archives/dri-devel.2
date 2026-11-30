Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00E7606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=xSGsCkIh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6128910ED43;
	Mon, 30 Nov 2026 02:08:31 +0000 (UTC)
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 546EB10ED43
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:08:24 +0000 (UTC)
Received: from Hawking.lan (hawking.lan [10.0.1.4])
 by www.nmnhosting.com (Postfix) with ESMTP id 0790645857;
 Mon, 30 Nov 2026 13:08:14 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1796004494;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yFl6IArxMugKXVVdy8vBvCiI3GBuRmi+OMm6I2W+dhE=;
 b=xSGsCkIhZmpcX/pvpmi7CdYfVmG2XVd/3uehkYKUwba7DLTjHaZLZFwLXXcy4UVamSrOPd
 cLWSRZbWhAwCac3nb9qnP6oTuEjNkwFP6HpDU7uQUJ1DZCM3MYJA0ufDrf1TWyY5H7a437
 8/8Iuxn6sMPkaixXuhMs4afSWGzAzwssJ35sl7C/2hEs66oR6dYPI3KbEGkfBdxBUgXZTc
 cBOXQY8QESioZLGtPCrczEvBZ1VU0XtWF32k0sXwNbrL6QikYh0ICgUse30D0hWr1WOI4o
 aKXv0ctKgQGP1VydCX13UY0zwszeCX9Eb9GQA334rFluGRUq+LHergqUfce4LQ==
X-GPT-Reason: This is a legitimate personal/professional technical
 communication. The email is a standard Linux kernel patch (RFC
 PATCH) sent from the sender's own domain (alastair@d-silva.org)
 to a personal mailbox (alastair@d-silva.org), showing perfect alignment
 between the sender identity and the recipient mailbox. There are
 no phishing indicators, no external URLs, and the content is highly
 specific technical documentation regarding a "sun4i" display pipeline
 which matches a professional development context.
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
Subject: [RFC PATCH 02/13] dt-bindings: display: sun4i: Document A733 DE3.5
 display pipeline
Date: Mon, 30 Nov 2026 13:07:47 +1100
Message-ID: <20261130020758.3593663-3-alastair@d-silva.org>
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

Document the Allwinner A733 DE3.5 display engine, planes, and mixer
bindings. DE3.5 adds AHB and MBUS clocks, two reset lines, and a power
domain.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner,sun4i-a10-display-engine.yaml   |  1 +
 .../allwinner,sun50i-h616-de33-planes.yaml    | 13 +++++-
 .../allwinner,sun8i-a83t-de2-mixer.yaml       | 46 ++++++++++++++++++-
 3 files changed, 57 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-display-engine.yaml b/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-display-engine.yaml
index e6088f379f70..e5102cc58728 100644
--- a/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-display-engine.yaml
+++ b/Documentation/devicetree/bindings/display/allwinner,sun4i-a10-display-engine.yaml
@@ -65,6 +65,7 @@ properties:
       - allwinner,sun20i-d1-display-engine
       - allwinner,sun50i-a64-display-engine
       - allwinner,sun50i-h6-display-engine
+      - allwinner,sun60i-a733-display-engine
 
   allwinner,pipelines:
     $ref: /schemas/types.yaml#/definitions/phandle-array
diff --git a/Documentation/devicetree/bindings/display/allwinner,sun50i-h616-de33-planes.yaml b/Documentation/devicetree/bindings/display/allwinner,sun50i-h616-de33-planes.yaml
index 0a07cb8a5f79..0a713096bd44 100644
--- a/Documentation/devicetree/bindings/display/allwinner,sun50i-h616-de33-planes.yaml
+++ b/Documentation/devicetree/bindings/display/allwinner,sun50i-h616-de33-planes.yaml
@@ -18,6 +18,7 @@ properties:
   compatible:
     enum:
       - allwinner,sun50i-h616-de33-planes
+      - allwinner,sun60i-a733-de35-planes
 
   reg:
     maxItems: 1
@@ -31,7 +32,17 @@ properties:
 required:
   - compatible
   - reg
-  - allwinner,plane-mapping
+
+if:
+  properties:
+    compatible:
+      const: allwinner,sun50i-h616-de33-planes
+then:
+  required:
+    - allwinner,plane-mapping
+else:
+  properties:
+    allwinner,plane-mapping: false
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-de2-mixer.yaml b/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-de2-mixer.yaml
index 064e4ca7e419..aa7161e86db9 100644
--- a/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-de2-mixer.yaml
+++ b/Documentation/devicetree/bindings/display/allwinner,sun8i-a83t-de2-mixer.yaml
@@ -25,30 +25,43 @@ properties:
       - allwinner,sun50i-a64-de2-mixer-1
       - allwinner,sun50i-h6-de3-mixer-0
       - allwinner,sun50i-h616-de33-mixer-0
+      - allwinner,sun60i-a733-de35-mixer-0
 
   reg: true
 
   reg-names: true
 
   clocks:
+    minItems: 2
     items:
       - description: The mixer interface clock
       - description: The mixer module clock
+      - description: The mixer AHB clock
+      - description: The mixer MBUS clock
 
   clock-names:
+    minItems: 2
     items:
       - const: bus
       - const: mod
+      - const: ahb
+      - const: mbus
 
   iommus:
     maxItems: 1
 
-  resets:
+  power-domains:
     maxItems: 1
 
+  resets:
+    minItems: 1
+    items:
+      - description: The mixer interface reset
+      - description: The display engine subsystem reset
+
   allwinner,planes:
     $ref: /schemas/types.yaml#/definitions/phandle
-    description: Phandle of Display Engine 3.3 planes node
+    description: Phandle of Display Engine 3.3 or 3.5 planes node
 
   ports:
     $ref: /schemas/graph.yaml#/properties/ports
@@ -74,12 +87,14 @@ allOf:
           contains:
             enum:
               - allwinner,sun50i-h616-de33-mixer-0
+              - allwinner,sun60i-a733-de35-mixer-0
     then:
       properties:
         reg:
           description: |
             Registers for display blending control (display) and global
             control (top). Names are from Allwinner BSP kernel.
+          minItems: 2
           maxItems: 2
         reg-names:
           items:
@@ -93,8 +108,35 @@ allOf:
       properties:
         reg:
           maxItems: 1
+        reg-names: false
         allwinner,planes: false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-de35-mixer-0
+    then:
+      properties:
+        clocks:
+          minItems: 4
+        clock-names:
+          minItems: 4
+        resets:
+          minItems: 2
+      required:
+        - power-domains
+
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+        resets:
+          maxItems: 1
+        power-domains: false
+
 required:
   - compatible
   - reg
-- 
2.53.0

