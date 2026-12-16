Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A4C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gvj/xDSr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 008C9112A4B;
	Wed, 16 Dec 2026 15:51:10 +0000 (UTC)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com
 [209.85.167.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BADBC112A40
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:50:45 +0000 (UTC)
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-5be3cff0f6cso1851964e87.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436244; x=1798041044; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
 b=Gvj/xDSrZzFv3QQsXOk2w9sqml0+v16jAg1bB/mRvzL/mBHrJifDNtQrhWsBb8FzD+
 F3vNS6zDG7mUNr2XLD6WcgnNXU6Gxs/TyvJ9CHARd9G6eR6D6RmLDyvSp/uutGe3gDw/
 tYOi5FupZgOHy7iseBxqOUv0t4LRrg215FZ0DnGALqP9mY161vFszym5HXImCkoObSjV
 A/hvTD1X33h550jRygpBJHd93kvF6Dit0wR1cQe2Y6f+/ZUW5BKqBe+1aKiXOYlNbrE2
 5u50R9oSykx2q+nnIvrKHR2SUHJ+fcSHhyg/hvNwVqhCeVV5adPZRplQJqracju5mA53
 o9Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436244; x=1798041044;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/W8h/WdNXYIq71T+D3GRJv0e6o/o+mviQSbDdupt0x8=;
 b=pWmIfOvwegCrqFk+/kybS14bF2qO+9UaX9KBE/dqpjIWl+Z5c7fYFe6vt5BjDNE0Nb
 fwh9oslzusO/BZN70YpbrHtE+J50CMhrdQ2cU4yyRXNWKvI0uxXAJqGjqHM+p0B1q3ow
 rCp4JZZK7X7eZvUeYSyURGVytpEEua68lEkjSVcdoaAsCIUx2ESY2ZuXa2JTopeiVEUQ
 SdCtoMIQMDVyF66DMWIPIiQqrqpePaUFmuLNQ00fVxJmrKnn73WyuU0vvadnztyvOTXV
 J3M8XtMJvrurl4r8tkX5sxMrTAnhYFGl04KVUgAd4t5luEX0I4JWIxgctEjvYA/KIcEe
 CIUg==
X-Gm-Message-State: AB4q+uGbWcoDjnRAYCNJn0nFe70N+xgmfxaqVbuE/qycMZT8LRDqpOUS
 TT9+AFiG/w8B7FVQ5BT51a1rj0t2wxCKU/7KYxA7y+kPOQmc20MkjymU
X-Gm-Gg: AZFdTZceYFoNqsIEi2vNdPFACoJxycSUgakwWEZg09FTKJeUnRJ6GYMNb8WJunHZdIf
 vLcNltfMPl5ZKu3LV+Y+GNRD1vu/0QKwYfINScH2Lyy0c3t6JOk6ZxmwPFvubgi0AGtKgu9u11a
 fdGBXKQvxN/C7n0VOdVNo8jX5qHmCEwNIld9bkSAR4V24pJ2vg7LVQN84gMroDWdChp43qZzXLD
 I4PSPuJ25MZaAoqqVmu513TrTmJZn3sw657DncezICcpODhUh2Z6blIAZoK8cA3SVXj8PApuh5/
 t5hToajqwqgRpJZ/yVagwhcfXfQ49RAe4xkbShXG0dHNN8ELcXsTR5cr7KdQbhtlOe2LgK04SAv
 qbVSjseJxZ1tv5g0S3eIufvqZbet5W6m4RiM5WnmfZ4uHmYxy286UysmztsTu8KE1xw2a+poKSJ
 0e3/Zl+2hM66iyGH7XvwpbDagbWRTJ9VTSTBwxGqQg20sgqeOJonBu6LjOA1GYpe1r3OQ/UkVdM
 OjoCsg7509BZE9Ka/YA4V2nqWJaegTljdRm/P8TOhFImYvyU5a3xSQvvrjufYbFL+TFoB2t8aAH
 R+OvSWZMGaxKTR0vkxb4oJtqRp++Js3LCvhFQUEeG0W1Zrkfg1msx2e0FXTQ3IaGnL+uIv4SLWS
 miL5xY4f5ZRjWHj4Ni35rRr3JYD0lcj8=
X-Received: by 2002:a05:6512:b92:b0:5c5:4a98:6b6a with SMTP id
 2adb3069b0e04-5c54dbc1eabmr787627e87.8.1797436243786; 
 Wed, 16 Dec 2026 07:50:43 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:50:41 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v11 12/13] dt-bindings: display: tegra: Document 8-bit CPU
 parallel interface
Date: Wed, 16 Dec 2026 17:49:55 +0200
Message-ID: <20261216154956.405944-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document 8-bit CPU parallel MIPI DBI Type B interface provided by
Tegra20/30 SoCs display controller.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 97 +++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      | 15 +++
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..fff34e58756f2
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nvidia Tegra Display Controller based MIPI DBI Type B interface
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+description: The display controller in Tegra20/30 SoCs features an
+  8-bit SPI interface that closely resembles the MIPI DBI Type B
+  protocol and is referred to as '8-bit CPU'. Each display controller
+  provides two such interfaces, which can be used to send MIPI DCS
+  commands to initialize and control the panel while image data is
+  transmitted via 16/18/24-line RGB.
+
+properties:
+  nvidia,interface:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Number of DBI interface used, 0 - primary, 1 - secondary. If
+      property is not set, primary will be used.
+    enum: [ 0, 1 ]
+
+  panel:
+    type: object
+    description: Node of supported panel driven by the bridge.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for RGB input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for DBI output (panel or connector).
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - panel
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dbi {
+        nvidia,interface = <0>;
+
+        panel {
+            compatible = "hit,tx10d07vm0baa";
+
+            reset-gpios = <&gpio 175 GPIO_ACTIVE_LOW>;
+
+            avci-supply = <&vcc_2v8_lcd>;
+            iovcc-supply = <&iovcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+
+            port {
+                panel_input: endpoint {
+                    remote-endpoint = <&bridge_output>;
+                };
+            };
+        };
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                bridge_input: endpoint {
+                    remote-endpoint = <&dpi_output>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                bridge_output: endpoint {
+                    remote-endpoint = <&panel_input>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 77ed36ae881f8..f0609624e2fd9 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     description: Each display controller node has a child node that represents the
       RGB output associated with the controller.
@@ -170,6 +173,18 @@ allOf:
             - const: wind
             - const: wint
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nvidia,tegra114-dc
+              - nvidia,tegra124-dc
+              - nvidia,tegra210-dc
+    then:
+      properties:
+        dbi: false
+
 additionalProperties: false
 
 required:
-- 
2.53.0

