Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56EE60A2602
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=43fLVvfO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB3F311389A;
	Fri, 18 Dec 2026 16:40:03 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2CBF1138A1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:55 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so297878866b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611994; x=1798216794; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
 b=43fLVvfOBKQXA9QwiETDQ1Ha6JWsSAIIZLJz03oyicqSBdCsm8Uhk2XHg8QaIiP6Ju
 q9GJmYS2PnyISSuiPl2rpDza+qp/CnBwtvGvjUHpGFN5A5uvRNBNpFlCjMOUxkGOGI6J
 O9BSPgZXJ1I2Ca7WYs/xvAwr1/6ymcNo+qI3OsQFbVnBW8FpAmGjanEjjmkueX+NkS8E
 H9DIM1XhtYBiiJpz408W72uoMzaBrYUDF0OlgEILbGh21vZyalGCI+GG0PtVgmRaOluS
 uEVxRIoOwNiuE0yRm1/Jjs5ft1tNNWbghyzZTmdxtOA1MJkONriZUKI1r5z0pigYAsze
 bm4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611994; x=1798216794;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
 b=KOhRcSBGx5Jb7YSLsPsbHMjYn035T82lIZ5KmKzBWPj22da9zK9TFNvLFc9/Tsn1Dy
 9qgJHCZzzfSf+E+fvcv/V0zAwIKMxU/swab0ZyYyjifn2d1nWtvA4qUXH8GbIBmn3IDc
 TxQnqmcofMVnH9wGl3Cx1ff2hWN8T/Ga9AjL2buJR3wmWAwtfb8W8QJVliR+xo5jDkA2
 1LtBeNMfGTQ6JncfOs+tAOBfXhgeFlfhU9X9mC90ryupb3SMwE9AuhEJNj7fRO25RnbX
 fP/efUoWd5uXrIxtJGBgJi0YMPNMSv2BMsCGyNSeBbfVe+kyn9TiUrzv+VyVPZXycxGC
 llpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG4xdtJMMFOHRGLIwfMaK6G84miHuVI0QaP3CyaGDl/BdACLnUR3X5iyLhIsSLD61yj4YlDxcjJnz4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGaipY77ti4ixPPs0lgJDn2YaXzLZ3lilXlRizYHXyoseof8/pd
 dT+auXiIH7WtSsw5QdhMuo0DkQaaQgmiw7IjxfegMZmh/ECX924YA3rWuy8WGTE3byE=
X-Gm-Gg: AZFdTZcVRH9r1sGOVGZx7RHnmQOPncNXhkJ2shmqOWCjHFDAHa7TzrEmsFQhXL2e5pB
 YVQHWrIQ4hIMzobv8fdm33Z6ebILEcuX5qy487TdX8vonY9d8w8757OJPi3adzVk9Q3Ah8tV0U9
 hf8mU105L05yVXx7XLA/sTQ4bBXlgFnzKcIilTTDCL4HznbfuiIrXtX+4uHr/N8sv7nAvVCaxrD
 Y3SwceeuGmF7F211f40zQ5m8C3HkYIBTqjA6vjUf4fpWEL7BglYIT88Hl/bh7LfpKORHeElNbVT
 jaCmhYxyOjsUKeA5FD7rojGWnFUkFWLXjdjOi+MYapAfO5v1zf6NhY0yLZUC5nD//9ZuSLvmpvV
 Ks2hsbu2GgKAHuMStELk6y9TSRzoWDqVLrkSXvbT3eJmeKhE2Aep/ve7QD/HI8qzRT4h7XdKkFH
 Tk8XkWie+26gOVyk98A9l4JmwJJnCwEzadugrzi1XTgnSJmwbsMeeaZU2OkjTZTg2+0y4JDePaC
 0pzQ3ONDdWT88BpDAjgsaXUtL8odhQ677Srd66pmtxfWjG90OzHpFcs962dIeJ2WlLOF30ozz8E
 GopBcDA0ffJ6ItinxcWRwBwKGa/naKTJV0C7CpFugq3K/eAlhwzy7/rkYlmaVl6BUtAGaeEJvRD
 jzNR0JiXWlZG+lCY+nZ/MNtSDIF/y
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c56a3525c4cmr431805366b.12.1797611994077; 
 Fri, 18 Dec 2026 08:39:54 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:42 +0100
Subject: [PATCH 4/8] dt-bindings: display: bridge: Document Pixelworks PX8618
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-4-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3412;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=k5q4C5GgfGy3u0XK5u/jvQXRUBTtl7HuIvKZKDvQO0E=;
 b=+rndeqWwyELJtpafv6MUNDW62r3KEEVJUmIvYav4Y7OZvJYaKzLtxKnMw4sUyPUFiNhMFfwf9
 89bR6Eq48h6DVPFytaSBgBRAgWDhoo2R21GgQhLAuey5rXejU1P7lw7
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

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..bb7616943cc0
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
+description: |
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

