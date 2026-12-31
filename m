Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E1F606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3hbOcnBy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62B9510F2FB;
	Thu, 31 Dec 2026 08:14:23 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD13D10E012
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:13 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6d30bdc64cdso9212514a12.2
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704852; x=1799309652; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
 b=3hbOcnByxMWY05DYZUtLOVgjXkQfC8Dxk04mbWmRjE9F21tvjJobI+8ACQg3GGBYwa
 aGXRG5W0xKsElQ4Bl0ZqvP+Dee+xgtat0eeF0kTILglYXBVLyUgmNqhB4GpgMq0SjXga
 FJ17V77XSNKRc5BgF8tIv3ALq+O74tDM4PUIsjiA2aCEei11+RXkZ3KcEP81WpEwQH/X
 iFp9CF6S2KTMXZnCYqZCUsqTrTKJmw/fY/X1PXOeKR6qYkOqY1rS4/E1m7o0lCpwTHN3
 /H4dOPiDsJeslx3Tl09VKND5SZ+VXb1pxihadw9trDNXuTboi/Elh3V9lc9gNr+IoXEP
 gSQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704852; x=1799309652;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
 b=Z6x9J/JQXJvxLDxbq9FtxF6EMRiu0EoPNsnhozOb7xBwtLFF7MIruloEr1z2xB8nUa
 qrG/FsSOQ3hMINU5524UM9LUIP4qciVVD+WDHNRZPeX1V/nFMQLMlkBD4mkG5FzevZa1
 GLBvcdq1klMW8rsosan30JZMsgCSMGhjfzIAkFCIqnIDu1iTd3YKlwBnMXlLCk9L0l4Z
 Y7owGaAMjh8+mT9F7o0egbuXOdJXoj6KJMYJ4bjS5qynNVqrULdO9Fr3Pf81ZZhbgVNA
 2oNtW8KJSex+CMi2LrYP83H0joyV8rp4oMKxid28TLIZM4bO05SXZ4WS7Okv/jjdeJ8p
 gDKA==
X-Forwarded-Encrypted: i=1;
 AL+hErHQ7xrMLemQnpI2zvngysJCxKpvsPwElb6rcoU9g7J8bWyjWCaHvCGD7/e8BSuoQveKkYxa9XcWRuc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7vGHfolGE9W4XMG/pCj5mPC3jBV023MX+3GFwQW1qtl5Ry3KY
 h1etZIpXM4AKLRd1/GYZgXPiUNHehiQefZ7oT5r2wqJQyt6ZDlhmEw49Njy03XA3Mnc=
X-Gm-Gg: AZFdTZc0O5cScBqYKnehKqGC3vOYOYsLisUGVvxL4gPnY1tRTMLZzGmKhojD6CvhJ7s
 whzU3iblDC7D6XA++8/HlyL7ekAn7JOb5Cpl4diu+vw8AC3F8spY3oI9IfkiSp1hvvrdVAYRgku
 umWFT8FB+AzK7I2uJ+STP+NY2Gzw21RXv3AEEn9/3D2RV06OmsN0B3bqdfoUFsSzV/RvaKTSdlq
 6B/TkfcN/F+7Uzl2LkxM56B7sMBtpPfijidadbo6vsvUZEZ7jazi6gQBQ6O+uooA3diccJh2nUo
 eiYumI0usjOQKhzquN5JpYst99i5HZr+zevYcbGcF2tVwviM2OiIUZqD23qfY8Ud/VnrTjiedxx
 gIrsXrCotDC7XbQQP01Tl5RKvVOeu476Af2u0jUM4byw2/c9V5lOMmlznOubIxPbdSOyCShe97d
 8tgL7Jtxtj5GacuQVWSBgQUrJPjAJpAX79kg53NQ3juQObG9Ro9Xn2ZE8IiBCbHw1Z/JS+lX+4L
 cfT5t+6HBeDLb09zvqqWygxGsQkvLzAtnkMWnhmG8p/WYeWaC0Hz2SmDFHt4uMO42CCgDvxqC2g
 4NdKZ2pqX7+lja6PQZxlrl7NQHQf0a4mH1V9sT1fKRq2ztmioJBsp/milyI5RdqPNZFSLRSQ/7C
 VBIUw4bbmURzuGK3e5poxJjfh/+31Ap/L4LxZHALFD02QJqVKel2qVkDEy9yZM1WSceLz79g=
X-Received: by 2002:a05:6402:a6cc:10b0:6e0:c64f:7ee7 with SMTP id
 4fb4d7f45d1cf-6e0c64f810bmr1447801a12.24.1798704852239; 
 Thu, 31 Dec 2026 00:14:12 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:11 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:02 +0100
Subject: [PATCH v3 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-4-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=t6DmSFlB1U+CMAz9SVQvs4kecGpKJrPOkNg20a7gnBw=;
 b=TuLY6OKPJ9K7rJM4NXbE7wBPb2nCMwyt3leie9R9kbvj5o+0flo0hmdfi5qScW5cJ+QgUhYP0
 bScQaxWz+I9COaHsB2joKKyUpKtX1ujRidyqdIPs/r36LON/NWLmzFy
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
2.98.0

