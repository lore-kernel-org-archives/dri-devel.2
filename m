Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB27606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3yTsN+4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 223B3112423;
	Thu,  3 Dec 2026 01:33:42 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3106112423
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 01:33:35 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so13101506f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 17:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796261614; x=1796866414; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+ruSqR285x/ygE1tgpcdJNMnFdkpyn2IZsqS0AfeSKU=;
 b=t3yTsN+4qFH/JULNgnfSifVrEWleFRyOAsTs/yHcdTwY3deyuSJ180w+o5YkpWcc6l
 ZKbJ8WPR4x5uHzJWDYI03DQOGdBFvCwejwPWuz6ycTmMuYPtWIQZ59EINu12MuZC9b2I
 9thYwkD4A+hEtArrom5a86fWdXUEKttjWyfscVrBMTOHR4z1zLYxdvy61VJNGdvqyD6m
 79HccRe9VyXzSuSFbeCvBsKrWM1wsCxZNTpDcR9BOu2rbDixJLPbGIs4wmSp7Dyi8CtZ
 fJKw94TE+re5kFsKdncgCj+49Ve3NLc3S74Moz08Hd5LeM1WHL+OIva+oClqWykVNczQ
 RXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796261614; x=1796866414;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+ruSqR285x/ygE1tgpcdJNMnFdkpyn2IZsqS0AfeSKU=;
 b=0P2vM7l8pDU+fa5UUqsqyGeacvGKKdtBspoHojwfxy+jcV7p9v6xYZtggy+6k1K9Fa
 r4qZvTAmqJMW/LQIqJcezSE+At7+fLKkMIgGpCzIaiwcdTjevBoh6juStI94wEs8CvNg
 LNkKeSUeZHl6T4RMCYe8K6K2ZTVovAPtwKQ0VTeNTC5d17Ohq/ENtMrlBBrlOqN9vARO
 HlkoNQqwF3IdE0X70/oLWIRjjX6IZ6R/XORqgmfLwj0qfPyYcrbzprq6vsX8sxPdKIuP
 1bqVnigvDA+ypdDDODpYFnT31br8NVip2coNDHeVuCCbmCmPB1xWscTNdtEjM41QkGjV
 8t4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGgsTNoN3Y9OcLozPTZLlJcsJTHz9++6MdmT+QjO+y2OfXBJup5Hp6VibTnJ2UsvOqWVdb3CqDb+6E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z87ptQN1FUAxDsAKcRjwhdYZw1lrX8/FC1eTxVOHSygKKHbAem0
 CydW+3b2Ls8NBYjgtPfRy23plFeZqq9OETSXryGbnyE8bKgx4wUU/fo=
X-Gm-Gg: AZFdTZftEw1nDMXa9RPc0Pi0mMNxPzU8tCPivbm39j+zB9rZx630HCn/C/kxLin5rcc
 Whda0pKYWUeQ+Y73ztqAOiLYAikhBRrf5Ht75ttCv8EPwnuUbXQ62oJ/tNHIrypUtn6XuO64Ub8
 J9ili2hRJzoxL3/0+iKAc+MrgznxTPX0NVj9NLbsmOKjyw72PdjXeimPmPBLqsj/gMlCKmjrxgP
 beyYVXGnjni8bzi0LHa/07T6+Cz9gr5Ut0n15NrVV03CKZt/fqWPIK1ntnmV05BJqh7cplV0fna
 fE/CcdHuvvf4VD5o6LTJusf15FClYKqYF1ofNFXHvxkgrd5z44JvLJ74rUG6Wns9ZI5jdOu8+xy
 rzn5Cwk2gVNQHTunXF3jGp8xbwqh8eEVW73ZurO1Q5ZAaiRIuO5Ge57rNWvjOcmwGb5x43ZueyH
 wjuCSvNWTADgbdqwbmr2CfWE8x5D6Ml7cbfiIpIH8xZBzwUcLdMbxJ0/OXOLYhgUPv5xz6WQmG2
 lez9UARLIP8DkJeaYF2c/+HpvxZRxMDnFOxUQY7SK6tJ5DnLpIljHIZTNe5rlkzjDZ8yu1brClH
 3yIJ/v5/GvkxgI1V31zkSmQYigSQIAHsjDzs6bbdK+FqXtMSzNB2EaBTqxpbAI9tRlRB3D2fxZ/
 rgUnkDElJ3LJxL0dm
X-Received: by 2002:a05:6000:2887:b0:4b3:e5d7:215a with SMTP id
 ffacd0b85a97d-4b3e5d72317mr67908923f8f.24.1796261613829; 
 Wed, 02 Dec 2026 17:33:33 -0800 (PST)
Received: from localhost.localdomain ([193.207.118.159])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2050f1sm78226989f8f.38.2026.12.02.17.33.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 17:33:33 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] dt-bindings: display: bridge: Add Rockchip RK628 video
 interface bridge
Date: Thu,  3 Dec 2026 02:33:23 +0100
Message-Id: <20261203013324.30650-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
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

Document the Rockchip RK628 (RK628D and RK628F) multi-interface video
bridge and scaler IC, including power supplies, optional 24 MHz
reference clock, interrupt and reset lines, and OF graph ports for all
hardware video interfaces:
- port@0: HDMI 1.4/2.0 input (HDMIRX; requires HDMI TMDS framing, raw
  DVI is not supported)
- port@1: Combo TX PHY Channel A output (LVDS ChA, MIPI DSI0, MIPI
  CSI-2 TX, or GVI)
- port@2: Combo TX PHY Channel B output (LVDS ChB or MIPI DSI1)
- port@3: HDMI 1.4/2.0 output (HDMITX)
- port@4: Parallel 24-bit RGB / YUV / BT.1120 input or output

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 .../display/bridge/rockchip,rk628.yaml        | 253 ++++++++++++++++++
 MAINTAINERS                                   |   8 +
 2 files changed, 261 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml

diff --git a/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml b/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
new file mode 100644
index 0000000000000..5186a20da7124
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
@@ -0,0 +1,253 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/rockchip,rk628.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip RK628 Video Interface Bridge
+
+maintainers:
+  - Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
+
+description: |
+  The Rockchip RK628 (RK628D and RK628F) is a multi-interface video bridge and
+  scaler IC controlled over I2C. It integrates an internal clock and reset unit
+  (CRU), a line-buffered post-processor (scaler, timing generator, and color
+  space converter), two video input paths, and multiple video output
+  interfaces:
+    - HDMI 1.4/2.0 receiver (input)
+    - Parallel 24-bit RGB / YUV / BT.1120 interface (input or output)
+    - Combo TX PHY Channel A (LVDS Channel A, MIPI DSI0, MIPI CSI-2 TX, or GVI)
+    - Combo TX PHY Channel B (LVDS Channel B or MIPI DSI1)
+    - HDMI 1.4/2.0 transmitter (output)
+
+properties:
+  compatible:
+    enum:
+      - rockchip,rk628d
+      - rockchip,rk628f
+
+  reg:
+    enum: [0x50, 0x51]
+
+  clocks:
+    maxItems: 1
+    description:
+      Optional 24 MHz reference clock if driven by an external oscillator
+      instead of a crystal across OSC_IN/OSC_OUT.
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low GPIO connected to the RESETN pin.
+
+  vdd-supply:
+    description:
+      Regulator for 1.1V digital core and analog PHY power (DVDD, AVDD_1V1).
+
+  vccio-supply:
+    description:
+      Regulator for 3.3V I/O and analog PHY power (VDDIO1, AVDD_3V3).
+
+  vddio2-supply:
+    description:
+      Optional 1.8V or 3.3V I/O supply for the parallel RGB/BT.1120 interface
+      bank (VDDIO2).
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          HDMI 1.4/2.0 input port (HDMIRX). Requires HDMI TMDS framing with
+          preambles and guard bands; raw DVI streams are not supported.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Combo TX PHY Channel A output port (TX0..TX4), configurable as
+          single-link LVDS, dual-link LVDS Channel A, MIPI DSI0, MIPI CSI-2 TX,
+          or GVI.
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 8
+                uniqueItems: true
+                items:
+                  minimum: 1
+                  maximum: 8
+                description:
+                  Active serial data lanes when operating in MIPI DSI (1..4),
+                  MIPI CSI-2 TX (1..4), or GVI (1..8) mode.
+
+      port@2:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Combo TX PHY Channel B output port (TX5..TX9), configurable as
+          dual-link LVDS Channel B or MIPI DSI1.
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              data-lanes:
+                minItems: 1
+                maxItems: 4
+                uniqueItems: true
+                items:
+                  minimum: 1
+                  maximum: 4
+                description:
+                  Active serial data lanes when operating in MIPI DSI1 mode.
+
+      port@3:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: HDMI 1.4/2.0 output port (HDMITX).
+
+      port@4:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description:
+          Parallel 24-bit RGB / YUV / BT.1120 input or output port
+          (VOP_D[23:0]).
+
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [16, 18, 24]
+
+              pclk-sample: true
+
+    dependencies:
+      port@2: [port@1]
+
+    anyOf:
+      - required:
+          - port@0
+        anyOf:
+          - required: [port@1]
+          - required: [port@3]
+          - required: [port@4]
+      - required:
+          - port@4
+        anyOf:
+          - required: [port@1]
+          - required: [port@3]
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - vccio-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    /* HDMI input to dual-link LVDS output */
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@51 {
+            compatible = "rockchip,rk628d";
+            reg = <0x51>;
+            reset-gpios = <&gpio1 1 GPIO_ACTIVE_LOW>;
+            vdd-supply = <&reg_1v1>;
+            vccio-supply = <&reg_3v3>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    rk628_in_hdmi: endpoint {
+                        remote-endpoint = <&hdmi_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    rk628_out_lvds0: endpoint {
+                        remote-endpoint = <&panel_in_lvds_odd>;
+                    };
+                };
+
+                port@2 {
+                    reg = <2>;
+
+                    rk628_out_lvds1: endpoint {
+                        remote-endpoint = <&panel_in_lvds_even>;
+                    };
+                };
+            };
+        };
+    };
+
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    /* Parallel RGB input to HDMI output */
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@50 {
+            compatible = "rockchip,rk628f";
+            reg = <0x50>;
+            interrupt-parent = <&gpio3>;
+            interrupts = <20 IRQ_TYPE_LEVEL_HIGH>;
+            reset-gpios = <&gpio1 2 GPIO_ACTIVE_LOW>;
+            vdd-supply = <&reg_1v1>;
+            vccio-supply = <&reg_3v3>;
+            vddio2-supply = <&reg_1v8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@3 {
+                    reg = <3>;
+
+                    rk628_out_hdmi: endpoint {
+                        remote-endpoint = <&hdmi_connector_in>;
+                    };
+                };
+
+                port@4 {
+                    reg = <4>;
+
+                    rk628_in_rgb: endpoint {
+                        remote-endpoint = <&dpi_out>;
+                        bus-width = <24>;
+                    };
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index c00d3612c9acf..0e0caed96838e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24599,6 +24599,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/rockchip-rga.yaml
 F:	drivers/media/platform/rockchip/rga/
 
+ROCKCHIP RK628 VIDEO INTERFACE BRIDGE
+M:	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
+L:	dri-devel@lists.freedesktop.org
+L:	linux-rockchip@lists.infradead.org
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
+
 ROCKCHIP RKVDEC VIDEO DECODER DRIVER
 M:	Detlev Casanova <detlev.casanova@collabora.com>
 M:	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
-- 
2.25.1

