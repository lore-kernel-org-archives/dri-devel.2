Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEA0606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGYFqUon
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2778D10EC10;
	Mon, 14 Dec 2026 18:33:53 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44C8910EC10
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:33:45 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so15886775e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 10:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273224; x=1797878024; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0ThsxZr23gLNz9EAZVzlTIizgKAIC5hyeLnMuChWqS4=;
 b=lGYFqUonhRciKE6K97kiORCK3/tCWT7+TYx9XekH/fyJzW0KX+c8BuiV9ijSiI+mNv
 k0d6RcrWUfQdSuzitSzvCscRtcBcSyLU7JT4f15PZnK/OYTtHnW23VkwbVbinvwlWdcW
 lgsfr765UAQAEf5SZQVvWonlvfZGEC3g3ycyiSNUZJE8fIlSup7K4EFzSv+hnBzAUOqy
 cOJZCXicjGsa5EWzq2VazHC3P3cVLdnt88U5EumnAVyBVAw9ipi5p/zqoUrwMhijQK1i
 XYKSkyxLPDJcNyCsMeokUb3AvoenIA07B6JclkURigHEI6fa1dFcBno+g00GGFcAgMhR
 /1hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273224; x=1797878024;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0ThsxZr23gLNz9EAZVzlTIizgKAIC5hyeLnMuChWqS4=;
 b=JC0WdSs2UKpPwZX7AlyahF8XWAMbz/VbXpdkztAqlG0exove+01OsPCWE9SvQRFm+Z
 yiQMMieVXCauROpLRzmfc4fx+x9z5P+/Z9LrP6zY+XGMfN0rSy5+SDfgNXU/BciavzhC
 /2H4iY5mpAdfihZyOleIMFXKcd0FrDiDCHT1uIpKlukG9W4JnqBTFyDGB5qOGTiEOBwE
 cmgqpcFmw0plNYYUwZycckZWKmNYAeNngG6YPMr61vD7WUJMG4UpvA6Z9nqVbUjsEuGE
 uvp9T1QCltqvsBEOrwkI6ICaCqRifn480r5ZOQpKbSWrUo8fqQ0gnGn41htobR9qbHuO
 A4Dw==
X-Forwarded-Encrypted: i=1;
 AL+hErFGas61v3hCn2IPW+aQ5hhqNdv98bLiznmPzQKifyF8tkilxifsW52f7+EEApl6MYT+Fu/UU/Ewi5c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8dDjAMEPsr6TQ2uszyBXIWNls6zYCWrBZwZGTI4fZy63koy7IN
 qVhdbPTRIS34zfhzgdBDyNjWudD7QmWiXR8uGoClezXckHDr0ECobKE=
X-Gm-Gg: AZFdTZcgMDyXQVw4M2XtoaKY43EkTsMbJ5DEtUnDMry0RtHYJJSSlJ8WZUldHVcAzZ7
 sIHWkqANS1JjtMg9a2YnnKY723o5oMpgOqWQMQ/pCjgS/iRZLGHipQZqCbC7NSMpfqojy0zJzyx
 z5QaSf0zMyW89CCqxC6Ln95r5perTz5EqR4wMLJk5gvbopkfc29rnkOGXy+Pae6V3zL4bqs9Dh8
 3zW18kp3qBDKd3PvTirTHH1/lcZdlTIGj0sIUtFewNxOcQ4xvzjVFxgedwIUa/dg6V0uu3mxSpd
 Mby5oU/amOFPMbVjJQ8qbiaIyb4znV7F38CYo77JmaChKG0yfD1i0T2olRKqUMc3HrazaMCwHQt
 nAl6LRIk0xZY8sdUfo9KreFfJs/fXmJmifqFoAWThXfN+X1JvIXTeoS8ia2IcA4i9Lc4RB3InOK
 YHokFvkpx6yIj1IztJz5AlWaKBycRusEhaJGOsNC7mYciAbOgz+H5cMrPAtSoJaK36qIg1XZD7h
 trl3p45F/YUPPAMHOBQEWXkWu6lg1ud8CffCc0m9xVrceAT1VRVZsDfhgxMYyaw50ljaJRo3xqo
 k7O7OkgemrgmyaTzhCYdrNxhx+CphZIMbnaUuEbtExRxbfWpMkphzpqOTyowyMExHBe6IsQ3
X-Received: by 2002:a05:600d:82d0:b0:4bc:1347:f92d with SMTP id
 5b1f17b1804b1-4bc34d1a350mr175949125e9.8.1797273223497; 
 Mon, 14 Dec 2026 10:33:43 -0800 (PST)
Received: from gm-5411 ([193.207.92.227]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897903dasm16172235e9.6.2026.12.14.10.33.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:33:43 -0800 (PST)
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
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: display: bridge: Add Rockchip RK628 video
 interface bridge
Date: Mon, 14 Dec 2026 19:33:33 +0100
Message-ID: <20261214183334.133780-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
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
Changes in v2:
- No changes.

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

