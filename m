Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2063606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hba+cgD4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 213E410F27C;
	Sun, 13 Dec 2026 21:20:58 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C094410F27C
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:20:49 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c516a192844so357190966b.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 13:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797196848; x=1797801648; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
 b=Hba+cgD4OXqpvTIg8xiOjlDWwJZOAxdyopcjNLkfbryenhoiDIYj3VhyqmkVrWS5q3
 DC8NLOUjQ+1U4TJAxGl1Hi7yX6hjWQ0Bkfp1kooGnqwEmQ+sGQQ/d/DVycnfmMjRv7z+
 OLonoVVpsWInYBS2syQloY+b4poL4jQ4THbiTusR6VffX8KwMb192kmN06EyIxeD6Xqo
 unXujUPgZWiSrZt/oYV3Y1mR3ZDeO7mJykOd8CTnVkskCYC5Qkj9Il704WyN5giFFp82
 LzQkZTdgYFcnvEMAFBEJWSX0VO89Z5D1u1+N5V0IrU+HztLZtJOIrevAjUJk1Rw5XIhR
 XA4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797196848; x=1797801648;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
 b=akozFibxnuIYl/TkQyBFsuhnyS2vHFChombN2TKe+9+meIZDVa9YJ7r/uvSgDsXD47
 vVBKw2Yf/2SoB35J/O1NPZYTHP9Nq9i9RP4qbukjx8QikJnLNgwj7ObQfZ/wrOxGFnLn
 WqIy7uvETcb7R34HEqCNKJ4gAACHr+LpJME+ZuchG/f5N0vQmfWXsutFgdcQAtnhiLVD
 l/TtavFmaHDgTa0yGw1DRkjD2E17XAgRx8W6CIpjdRzMzIPgVEf5pQ91mMIQXkUZ0IkL
 xh5MyWGKpWdtky3LpzQA6eSQiwdjo+DpcAaFLa44eVXuNJAcYJmEHwPlybJ8R/FHAIYQ
 vyxw==
X-Forwarded-Encrypted: i=1;
 AL+hErGk8aPbOp6zhQybnnABU/cUkpjIP0UBTrrCy+J3GWBBUBW96m1F6PZ1H0jv5tV9wnkyeAwcnRV1HM8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGCjf1MnsrVQtat3e8oaWcbKOQUdsbd9AnLvc9lHAbz6Jm6NaBB
 6qEyCrHi15SzBUi3tBNBmc5DVBObmHX4Me1GNdXryDzC447eh5N7ssK9
X-Gm-Gg: AZFdTZdrYKUVUvv+gItBIerv/wnFLqkqq4t+jXVu951qLla4/kQRDxhbcBD8Gp3itLF
 iPDzctxHXnUFEbWm0SNzw7Il2k5WWRY1gskB79tbhFu5xaNslQFtfDzxmoOEEj2xUCWduUkqn+K
 +96a2cMnmOit6oyVnGrWi1qo6sIPBMKdyij1cr6TSwE0x+QI5C50Lcia/lu4F9a6Nm27O+M2mHX
 6c8do0428FhIKm4qAtrhL1ydc7rE3oTVyhA5eMyCZP0gAROINJTiBhgjidUcTPrGJWq1V25sAKt
 1RUK9D5U4kjGanG1N9Bqv6zGhnQRO9tOa6BcJGIqM83ikSqA54N0GIQdBG+qBE8/t7u7oQx+ovq
 Nh7OWoc40Zqs99cRh9DXdHy29xSzRucDf3vLjhfQ49e3qB5rbCw21dbkdlT+gqRfPK4i6udXUuv
 XYd2Iz6YRi8vbZ9EzbM5Grnel7Ing7hIHUUtSm7+NcKXB7Ttqb2WCVCoLeKVxisNja6N3OxPpaI
 q8AeLzJcB8K+a6Bl61/CvrRgNF/5mCJvpNHSYtorXbiC8H5BYG5nx73iv1seWbeXVpg9EAMvUQE
 RoHIfPo2SnKgYGiZdQUvdxWX68TQwpZuPIkxAZaxm8+sQYtjj0wEam6g
X-Received: by 2002:a17:907:c388:b0:c50:521f:13de with SMTP id
 a640c23a62f3a-c55edda7365mr294316366b.35.1797196847825; 
 Sun, 13 Dec 2026 13:20:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:20:45 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:20:39 +0300
Subject: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add
 NT36525 CSOT panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
In-Reply-To: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0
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

The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
made by CSOT that is built around the Novatek NT36525. It is a single
link panel with the same three supplies as the NT36672A panel described
here, so add it to this binding. Its reset line is active low.

The panel has no OF graph connection: it is only a child node of the DSI
host, whose binding does not require an output port. So "port" is not
required for this panel. The requirement is kept for the existing
NT36672A panel so that its schema does not change.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
Changes in v5:
- drop the new file novatek,nt36525.yaml and add the panel to
  novatek,nt36672a.yaml
- rename the compatible from novatek,nt36525-xcover5 to
  samsung,xcover5-csot-nt36525
- supplies follow this file: vddio, vddpos, vddneg (were vdd, vpos, vneg)
- port is not required for this panel
---
 .../bindings/display/panel/novatek,nt36672a.yaml   | 70 ++++++++++++++++------
 1 file changed, 52 insertions(+), 18 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index 5d16d851172..b7e077e0f48 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -4,30 +4,34 @@
 $id: http://devicetree.org/schemas/display/panel/novatek,nt36672a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Novatek NT36672A based DSI display Panels
+title: Novatek NT36672A and NT36525 based DSI display Panels
 
 maintainers:
   - Sumit Semwal <sumit.semwal@linaro.org>
 
 description: |
-  The nt36672a IC from Novatek is a generic DSI Panel IC used to drive dsi
-  panels.
-  Right now, support is added only for a Tianma FHD+ LCD display panel with a
-  resolution of 1080x2246. It is a video mode DSI panel.
-
-allOf:
-  - $ref: panel-common.yaml#
+  The nt36672a and nt36525 ICs from Novatek are generic DSI Panel ICs used to
+  drive dsi panels. The following video mode DSI panels are described here:
+    - Tianma FHD+ LCD display panel with a resolution of 1080x2246, based on
+      the nt36672a
+    - CSOT HD+ LCD display panel with a resolution of 720x1480, based on the
+      nt36525, used in the Samsung Galaxy XCover5
 
 properties:
   compatible:
-    items:
-      - enum:
-          - tianma,fhd-video
-      - const: novatek,nt36672a
-    description: This indicates the panel manufacturer of the panel that is
-      in turn using the NT36672A panel driver. This compatible string
-      determines how the NT36672A panel driver is configured for the indicated
-      panel. The novatek,nt36672a compatible shall always be provided as a fallback.
+    oneOf:
+      - items:
+          - enum:
+              - tianma,fhd-video
+          - const: novatek,nt36672a
+      - items:
+          - enum:
+              - samsung,xcover5-csot-nt36525
+          - const: novatek,nt36525
+    description: The first compatible string identifies the panel, which
+      determines how the display controller has to be configured. The
+      compatible string of the Novatek IC that the panel is built around shall
+      always be provided as a fallback.
 
   reg:
     maxItems: 1
@@ -35,7 +39,8 @@ properties:
   reset-gpios:
     maxItems: 1
     description: phandle of gpio for reset line - This should be 8mA, gpio
-      can be configured using mux, pinctrl, pinctrl-names (active high)
+      can be configured using mux, pinctrl, pinctrl-names. Active high for the
+      Tianma panel, active low for the Samsung Galaxy XCover5 panel.
 
   vddio-supply:
     description: phandle of the regulator that provides the supply voltage
@@ -54,7 +59,17 @@ required:
   - vddpos-supply
   - vddneg-supply
   - reset-gpios
-  - port
+
+allOf:
+  - $ref: panel-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: novatek,nt36672a
+    then:
+      required:
+        - port
 
 unevaluatedProperties: false
 
@@ -84,4 +99,23 @@ examples:
         };
     };
 
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "samsung,xcover5-csot-nt36525", "novatek,nt36525";
+            reg = <0>;
+            vddio-supply = <&vdd_ldo28>;
+            vddpos-supply = <&lcd_vpos>;
+            vddneg-supply = <&lcd_vneg>;
+
+            backlight = <&lcd_backlight>;
+            reset-gpios = <&gpg2 4 GPIO_ACTIVE_LOW>;
+        };
+    };
+
 ...

-- 
2.53.0

