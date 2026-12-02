Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D033606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/SvqJqG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5181112474;
	Wed,  2 Dec 2026 19:36:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABD0D11231F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 19:35:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E3A64482D;
 Wed,  2 Dec 2026 19:35:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1DD1F000C1;
 Wed,  2 Dec 2026 19:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796240154;
 bh=ETGk4/e/N+7rdm0rPyXWqm2Khh9yZShHkjneLoJkU+E=;
 h=From:To:Cc:Subject:Date;
 b=J/SvqJqGoQEjQhw6tRuA+fI9dq4iG4s9WyNVYs3dl8zsHKrrUOaDXD+hALGUNswb0
 Jm+SPIK1qtRqHz/Npgl18f8DSkl45NUM8GFFVWgcwjjr4COOYSrGfUHoY6r6tSBYe9
 aGmlEG7B5Z28JEAU0kRLNzfJxaUgLrWYifd2RC5ioqPEvYP+a6Ju8PNefVrmgYzdHV
 AtqEgGJRRvbiz28K1TV0C4xVXUgqqWU/QQPAD711hT9pkuCdglwmRkeAlOxBfFoUXf
 ZybpknhEPcOsVkJLcvT61qvUSUtXFGiHTc1f9D1O7PjVAeRLpJ25tFZlrwvnF+pvwq
 kZ50prPXGStDg==
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: display: Split out simple dual-link DSI panels
Date: Wed,  2 Dec 2026 13:35:32 -0600
Message-ID: <20261202193541.499280-1-robh@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Kingdisplay KD097D04 uses two DSI links on RK3399 Scarlet. Move it
to a simple dual-link DSI panel binding that supports 2 graph input
ports.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../display/panel/panel-simple-dsi-dual.yaml  | 72 +++++++++++++++++++
 .../display/panel/panel-simple-dsi.yaml       |  2 -
 2 files changed, 72 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml
new file mode 100644
index 000000000000..71400833fc22
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/panel-simple-dsi-dual.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Simple dual-link DSI panels with a single power supply
+
+maintainers:
+  - Thierry Reding <thierry.reding@gmail.com>
+  - Sam Ravnborg <sam@ravnborg.org>
+
+allOf:
+  - $ref: panel-common-dual.yaml#
+
+properties:
+  compatible:
+    enum:
+        # Kingdisplay KD097D04 9.7" 1536x2048 TFT LCD panel
+      - kingdisplay,kd097d04
+
+  reg:
+    maxItems: 1
+    description: DSI virtual channel
+
+  backlight: true
+  enable-gpios: true
+  power-supply: true
+  reset-gpios: true
+  ports: true
+
+required:
+  - compatible
+  - reg
+  - power-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "kingdisplay,kd097d04";
+            reg = <0>;
+            power-supply = <&vcc_lcd>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi0_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi1_out>;
+                    };
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
index e1af3cbddc35..ae191bca494a 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
@@ -43,8 +43,6 @@ properties:
       - khadas,ts050
         # Khadas TS050 V2 5" 1080x1920 LCD panel
       - khadas,ts050v2
-        # Kingdisplay KD097D04 9.7" 1536x2048 TFT LCD panel
-      - kingdisplay,kd097d04
         # LG ACX467AKM-7 4.95" 1080×1920 LCD Panel
       - lg,acx467akm-7
         # LG Corporation 5" HD TFT LCD panel
-- 
2.53.0

