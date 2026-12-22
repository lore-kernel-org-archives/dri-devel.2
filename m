Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890B6606A6AB
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=C9y0EW/4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0F2510FB23;
	Tue, 22 Dec 2026 14:32:42 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A61C10F842
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:27 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c526cd606f0so129158066b.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949946; x=1798554746; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
 b=C9y0EW/4sInkqzkKxb4BEauULZeKc+eWCckAMSHLGmMYjVSEaULFrTnoP80BENYuXr
 JCPE9kKBOmALhAPApONMTPDKk2bfnY4D0/b5vTHUiVTMBMlbIvkR0b4aoK/qp/xrPMRX
 +6PSdP3KsGx0IIcTNYl97kbo1eDg8LvK+M9RD15kDc1xBqxZUFsUhGweNdNZu5QpXL/4
 LgzadNj1hNmeZVmqpk88YJvWISDmWWJxqUeu7r5MimNIEDy2RcDGzFVIrmcmVTiDesFC
 c5IvAg1hiXUMl4A6p+jtzfC5OVIRLNvHYxZCoF/lnTjoH6wt0rCZRzhGyNoEBmrhidfM
 uANg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949946; x=1798554746;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
 b=xP7A+MSGF7qJMZPuBRkihACheC0OCVpQTimy/tQjxaniFPlfGWBZ+pmP4rumsEl09R
 Q6a0t8tlq2cp1OuWoQPBVvVqNVaKjIET+1cHcer30W/tPJ4DWNfPIblsr35CFYRFEqVy
 IhYI7fK/rQKi5uszG5U5jHvles63xL18TzmguCFIpFCnk0v1uOLd3Ffa1BKzfTFzmdip
 xHx+M7IjdzIDzCl/dbvgFMxkMerVsooXlzKa5qCVc0Avsv1GLynSQbqiNTchWsFMYjVg
 0Cfr0H3kFgeMFQa3Easme1MKLrigQW0zSb9gaASKdq2cB72ICdzRhr9R7QpMdzTqu/t7
 nHzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGJd6zWYZDQpwIVo6wXKjNktkF3AvXdDpOn2doESpfHyZ7N4/MJo6T6xN0xKw8PVPVr9ZVArTRXlMk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFa05eiXHutQlCX2i1JtIZ+nvrjpA2loI34a62a8iqqKznSFejf
 D/PW00cgW510GGq6X/ZUj0KYnsW5uy9FU7lcofOyBo2V7cI/Xsrnuipxgp9nRGx/NqI=
X-Gm-Gg: AZFdTZc5ChnkaYfsCcObePt/1oSltNDCfbqfJXw4T0kkvBo9VrQPOwdHdhk8cVDVY0J
 9sb86TcI9gpMNpz2Xa85EJVLxUIATVFgeUZx3SGJXsr69gtaT9ZQ++2cmHI0tDfkyNjSGCC+KmM
 b4S6mL9uG6tUsmu9leqtCbgwLck5TiWM0jaEIh9FoF4Z6fB2+qLFXG6f8OyWXsIHT9D4/pfvXmt
 1ktz/TnRyvHlVAUP0xsPxnq7TYEzalSnKLHtpsvtiHoAmYGjgoAW9IwgY2EvBbzT9MePm6FFX2k
 xpv61S4OPTvPv63o7/JJGeg4wKB3r28hPK2GobqzCDir0SKUzrZtXSP0J3Kw0jHu/W02Hc60wYy
 7iVA3Jq6zW8H+6LPsSnkwH6O5xS73WFrQuVhU+boYus+P9MJrLeJmhwZOlNCiCynqztzZz7Rw/C
 f6BQqCEO8pjz5w5++OXYPZNF0o3J2+GjxIU/1xM5XV3nZ2gPJ/BHn52pz5UMyMm/IUIJRTXnBpr
 K5wqEmZar0okqi5+FkwtOaEEtf1sbpuPKCnYsomaGlRkyueJHX2ijDo5SgIL3QUUEfW4Fto0nYD
 tETWX9LMXkdw32DH2AmBcRRd43BBIU1kHRm7c3P3J6SAt29Nq5ddpWPFsf6HJKD9IwkzrIUs19p
 2Kt1YCq8s8fW4E34ealWP0NSCSyrr
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id
 a640c23a62f3a-c59ea923795mr166164866b.44.1797949945676; 
 Tue, 22 Dec 2026 06:32:25 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:25 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:19 +0100
Subject: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=IyYf3RBIUB008JijrECAvqNTttiKCCR64IBkbhSCW7s=;
 b=sNmATVcfZC91lX6iZawW6OECB6P2kPPiluSSucy76K8VSzMuCegN/76njm5LTqozRfomaOJRy
 Wcr7nsc04ADCShcX5jN60FS4TFr+lL1R1ddKLEnorE4YoRFkr4n7Nio
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..34334fcb9896
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Pixelworks PX8618 DSI bridge
+
+maintainers:
+  - Luca Weiss <luca.weiss@fairphone.com>
+
+description:
+  The PX8618 is an IC that sits between the SoC and the panel to provide
+  adaptive tone and brightness, color accuracy and HDR upscaling.
+
+properties:
+  compatible:
+    enum:
+      - pixelworks,px8618
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Clock connected to XIN pin.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to active low RESET pin.
+
+  wakeup-gpios:
+    maxItems: 1
+    description: GPIO connected to active high WAKEUP pin.
+
+  ready-gpios:
+    maxItems: 1
+    description: GPIO connected to active high READY pin.
+
+  vdd-supply:
+    description: Regulator for 1.8V power.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI input port
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI output port
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - wakeup-gpios
+  - ready-gpios
+  - vdd-supply
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        bridge@26 {
+            compatible = "pixelworks,px8618";
+            reg = <0x26>;
+
+            clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clock-rates = <19200000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+            vdd-supply = <&vreg_px8618_1p8>;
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
+                        remote-endpoint = <&panel_in>;
+                    };
+                };
+            };
+        };
+    };
+
+...

-- 
2.56.1

