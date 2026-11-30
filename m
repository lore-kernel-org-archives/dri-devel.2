Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61919606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqRQSBXn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E044D10EEF6;
	Mon, 30 Nov 2026 11:42:53 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C616310EEEF
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:42:35 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c50e26763a4so756355066b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038954; x=1796643754; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bRo3R6N+XPwcrdhVm4yNd9pMWfTBGudfta/PwUymqE0=;
 b=SqRQSBXnsi2ODBQoPwvSa4UXBOURClTcYEre4zJedf4whyHBzeHEyB6J+tAA0+NIex
 KjpI8poFTAyXMIjJTWv1nv7bWFdHnr5XnGCPZoMLT+yp51fn0HU3zMviSEYw0rtIrV47
 vbnnm4u8gUpYuMC1vOAUnwU4hOsPGkMyu5Vk0pEWC3/k0iy7RSyfXrVr6YezkaHCpBn1
 0JVIxkE/+2p80LlW79hFxuqyCIwVEcgsIrSBd91InsIRpnVY8S2tyste3ow3r4vEyOte
 5n4BuLAP902g/0KmRmsQczDa0UjwO+2Z/tE9/THX2Cb+weRRZOLyUkmvEO8b2eklnEna
 YTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038954; x=1796643754;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bRo3R6N+XPwcrdhVm4yNd9pMWfTBGudfta/PwUymqE0=;
 b=r0W3TjN9uANkZxih3i02XKpUy2iaLtfHTPikBId/lP6fyeNolUi0FvPwnYrNL4JZPD
 9VyLVfrg5Jqi7NuYrU5nAWaQwnTTACa9XFzwP99De7SDGl3tsay83o131CPX28ylWYpt
 m/KdNlxoA0WPe4wRxGX0oCd22Ybr+6+SEudEQXAQ/3zgLItDTofRFtQVKROR+V6uPmzu
 jsF+aPryJ0M55J7LXKL1c9fsDr9Nnu2zpfn8KaJBaUj7PFnZRgjLu/RCVxyspxAmMINQ
 YwnPlxvHEZVOTHLSni8piVaVCxdz63/Z65M0BxEqjxV/ILt3upB4EatIBAeuxC4V9xLE
 0Drg==
X-Gm-Message-State: APuU4Z/SFxBsqrjnEdvxsHSxwDqBMbbfmMJ4tRGMcno/UGs2gwbQK7EW
 viDoZCq8Jr0/PJyAK2sZOG1w+sk/b7R0h1sUYUcL/cbrvIb/bChdX8pS
X-Gm-Gg: AZFdTZcdo+m/XE8zNb8MPwMJnnT3J8CLH7RNKeiMrcq1crkbhlqCUYAAd+CKzmRX9GN
 RH7tYQvFKsc/Z+8xb6feORb4zFv7tfuFB51YLchGwqD1dYlnrxu6vDB2y6/10nshOrSqCaWaOCD
 Wioz39xV7pSfA2bC2U2TJmAUvk7zHYokbhnIkul1gWwnCaP6C2xgJxaUFOW2OUO9BH7/C/hTkP+
 PH5RUfqqPSx+VLrk+BYvYKn+uz7N15/jZKyPviaVbTsQ9MfgjOCeXo90z4yvU2zb4d81Ll0LIAD
 G5VG0t0kNWBaTE1Ep738xXeHzMsyTXLAtuKxemHqiFoHj1NutAFG7dDTaTEd5jCRPhVz0YoDMuk
 8AqwWG4EKEZsCePfwoNQ0Jbc4NrCK4bnntTgRpmueTmY73JhyP4hCQDVvJSpMmFYjswDCb6iZhJ
 6HaTLjziy/gaNo97D8IkKk/Lw6svv9++39FHT2Dfudryf1DQmi/Wkd1tNosQPLhC2/M8oRQFvX4
 mRUhF7AkZVqGWNUT+vMfOnDWqw/LiIUfjaYn0j7DOEIwXsaSGXU/lKExezY8DExHTDgPZyRUGTH
 SCCWSnBfL6ocOAX5vbqcvOLZwSiFD6z1EDA4tKbqNjwrJskD4o/JpYmFNu9PkwcJOaO9Lqn8H1f
 Zef0Wf7JHNw==
X-Received: by 2002:a17:906:f5a5:b0:c46:6a50:40c2 with SMTP id
 a640c23a62f3a-c513ac7e167mr3054354266b.39.1796038954101; 
 Mon, 30 Nov 2026 03:42:34 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc73d3sm1139733466b.64.2026.11.30.03.42.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:42:33 -0800 (PST)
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
Subject: [PATCH v9 12/13] dt-bindings: display: tegra: Document 8-bit CPU
 parallel interface
Date: Mon, 30 Nov 2026 13:41:53 +0200
Message-ID: <20261130114155.72920-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130114155.72920-1-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  15 +++
 2 files changed, 123 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..6a34202f80765
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,108 @@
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
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: Video port for RGB input.
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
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
+                    bus-width = <24>;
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
index 4d14fae3d606a..bd38e539ecffe 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     type: object
 
@@ -167,6 +170,18 @@ allOf:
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

