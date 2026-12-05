Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF6E606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 03:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjzldFQE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 319E910E00D;
	Sat,  5 Dec 2026 03:20:59 +0000 (UTC)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com
 [209.85.218.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7F9A10E00D
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 03:20:51 +0000 (UTC)
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c516a192844so234508466b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 19:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796440850; x=1797045650; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aHjOhyehW68+TmmiAbBp9f7cJw17lTsZGHLDPcwHEa8=;
 b=kjzldFQEMYfrZTo5EfTbTaMkFGF1KmV6lx++dzC4QdBIsZsiMydKlQty4psht2S3Go
 UAkkW+wskIs+S5hx7fwGZKiFyUEX1o1EM9wN6eCG+z+gLChiq33yiwx7tVqtiYsJorJj
 rgGmSVkwzHbTJPCduCLNcxGYM1h5yy3Ws1oxVhoM4B3kLRtOdo2kJESFS8vAzMCaeeGx
 mW83vayg9+jXopIn+ZyWecO+tUEWkDlHVZ/JD2v1c8QfwFBhr2ktNxr64ak6OduLm/Uc
 N2NUaBja5uQ3aCYh6mATYLgvFhtpTZxHKblRQtQ9IJtD3RqVjSuvhue3XZlwsp+r86MN
 EWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796440850; x=1797045650;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aHjOhyehW68+TmmiAbBp9f7cJw17lTsZGHLDPcwHEa8=;
 b=rRAATqQ1pIAa/mqvsGS6F34Iu73GYVa/+MvB3ZmrYCb5C5KiJVFUNBrrQdPs3eWhbD
 rkNznZktpQ438ZX91+JgHF0HXq4DgcpM6NRM941D2ndn4/vWityTBA3KFpx7NOKLwj9k
 iVcIVldgs2hbPO+hRSLv7w7BByxcwI/1Jnu7cims1PlLqb5Q/CSEjvoK2YwSDws5B1bc
 kys+ODqr3MYBGMnx+Cr6yWxfXo6K/XBYXtoGKSqiT7xdhM3bOjJAN+/MZxfbn5ojeI3S
 j7H3zC7cp6bD8if4hyXattQkrB3+V+2DnTg0tJAnn29gCnlPWTwut+xUwPITl4hKHzRo
 ZJ3w==
X-Forwarded-Encrypted: i=1;
 AL+hErExO60ZI7NfS5D98/gxtGxz52MHK/XimeEz8C687FdPblQUGO4nSfOQcIcKXQj7tr5taGDQ8VHuLIM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9nPPQZFxwrD1ltTlgS2x0ZXyrTtJut0yiZynrvj5EYPRUpz4T0
 Ex5pYUYu0i/qBObjjbwgPZ5+fXSwn9m1g51YZMuLxsFQMBq0q2KWB8kl
X-Gm-Gg: AZFdTZdApfvtPGVHSpb5bPq3m0NgvKpeAjknzTNyuDRrDcoyad8p+JLLGrEGuy/CH1x
 na9dVJneGUxW0yNFakVbu3DbpM0+HwZOMjXc0fYTkjrcVKPUTFLicK1S5o3/dBokIL1hZJ9/3Vc
 GHlTnS4Q6eOiBih/JyyR4cF4uR4ZC/YvAyxE4JPhG88IkYAtEVWLpLi/45jyKumaA6N4r6alRcx
 DDkecEaY0Ap5DsGFHPSPudOdT+X7NRcJiM6IKi8ENtRBhoHqsPZMn7Vub5/AQ2LgCnWhlcxrwJF
 OMhfXftc3UEVndpyCCFJbFq9lpMtw1hytf25aUwfCi6SafnKwa/NZ0LRM4MLNDJNt6seuRkRegj
 3I/O4KqZ4XgJLh4BpSx5S2gdkSfCgkJOzdp34fFEhd8dPQLZXLaYeM5s/NJ11joR/0wAMoiIy5E
 RIbacbmcr5NC6hSHf2NoO+BA2fmfsFjuz7f/FpQm7+WHavLP7Pea3DSn+lvTPwDduDuxQB5M2xL
 DrzjEIkiJ+u8hzzyHOFGNyo0mlKf3mQbyBh5iPgG7mnKaxQ1nqakd3QuYztff8NuZw+u75EwrUQ
 7t99As13W/Om/qPiZHeBQR/OUCX31Crg9vHchsENAGgv8+dxyFhtOQ0=
X-Received: by 2002:a17:907:96a9:b0:c52:4c65:589e with SMTP id
 a640c23a62f3a-c52625a9695mr272073566b.47.1796440850078; 
 Fri, 04 Dec 2026 19:20:50 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b3b71c2sm201581466b.41.2026.12.04.19.20.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 19:20:49 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Sat, 05 Dec 2026 06:20:43 +0300
Subject: [PATCH v5 1/2] dt-bindings: display: panel: novatek,nt36672a: Add
 NT36525 CSOT panel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-nt36525-v5-1-8c3f07ee3311@gmail.com>
References: <20261205-nt36525-v5-0-8c3f07ee3311@gmail.com>
In-Reply-To: <20261205-nt36525-v5-0-8c3f07ee3311@gmail.com>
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

