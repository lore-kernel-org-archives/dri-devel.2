Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278F9606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEJbAtOt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 431C4112A7E;
	Wed, 16 Dec 2026 16:00:00 +0000 (UTC)
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com
 [209.85.208.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E37D3112A6F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
Received: by mail-lj1-f175.google.com with SMTP id
 38308e7fff4ca-3b2069b8551so20315501fa.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436790; x=1798041590; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
 b=oEJbAtOtAHvTRl6l1clS+nxZQVh+ivhhfggV82K+JgZeVNcNOpToNEY4xqqXZYQY7b
 y4AT4TJCVKJBEXufhgJph8gToj2AdTagwphqw5c97L7nD9xmK/NSDZWNIWe/BjLryLOz
 QzNRduT8z9VIJj6lnS6Pm4MUcSJtzG3tKIMKBEOjDxu38cTCdv8fgvWMZqBfNiOQishz
 WXbo6lfssQIRsuanobDdroJN/EmAMhTs1v26x/S24YkQZRwKqeDBD/0TD39yBK6xyAfc
 GfNFQ5WtAfGdO82oTsWUxMlugI4xGVUhQPqrlYHhhCue9kDZ2b9g+k5ANBAI6uGx9QxT
 NsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436790; x=1798041590;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
 b=PGG+diYbJe6PDpnsrxPvxZjfORQVL/3HDYUdDssnJLFOJiULx7poZnbCOk3lZiYPOW
 x1u83cvWie1IS32tBXs5I4Dg6xq1sOQZ2nkPoBtm55t3O+tuYHx0yNZyx4CMHgRrgyJ6
 dxAqokDVb/ag8DXWOiITHS/KaJlund5uwFVUzzdXYH8/Y0fQRPMnyHfLGRMpxUlRPf+d
 cFAxwYEQie9E+lk+XR6vHMl7tDI/Fr5xvX5dAg7ToOpRjx1hU2Ip/UsJE2Bo/Ks0GMuc
 nV2U9i01xO/KJaH0nZjvpL/RGyzqSlE89JTVTVYb73LdwS54JEiMRsFw9FsmX68G19l6
 ZI4A==
X-Forwarded-Encrypted: i=1;
 AL+hErHM/SIEa4SB7ojYsjUW89zjRVsXS+RAiUfYL0oCNr1s8R1K3fFb42T5XOwAt+LL9Y+jtvQHxMkVE0g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGgb7EP7C8P9EDGVxf1M9boLPMtAYSDoVLU1lickR9zLwQ9vbMk
 GDpAWUMbiK2xUigTNZ7YMK4RUpy3eWKy5e+UmnkGyyY1fUS+LIHfi5gp
X-Gm-Gg: AZFdTZdthOs/PjTef8mxcoW8ZJdLf2Db716ACbfSBs+aKIbhpZ8C1F2yCCWp1FzqOYx
 t4p2tVTIwElA80ABdLF9HDrnGw0blnGzR1ayCXWah+dwULuyXnuyn9ay5mJTrCFuwvb58CWABwG
 rCHvmXdcTBJlaTCSjeLhVcE7nPKOM/coNJqJxtfJVc+gOOiLY3AWqUOQU31XfxM3+7i0qMqqgdk
 wiGVv5OausDb/3GlH/L/JU1Nmn6SM8NFvEkXe7ZOCQ3upe141Vpp6DwZWdVEVZRTKjuXifBWP1i
 0UcG5wy5BqIhDECtFQIbUwA9R32A0wP5ihWIQ5cGkN4/BoV6UrwAAVk839MFubGkRULrxfCqn/I
 40ADyV9CsRNrWt2zVURaLAULqWQncHxhMhM3OzqbfDwN22fPgb0wIZTcJLJrLUloQVhsAvf/a+3
 +JV2wK302khxr/8SuEAo1j1ikDFcBB7i1hY2HmQzsMj063L2jnxw0HjsmmBiZD2DdR3H6RYwjpQ
 AlvTzGGiVyqcsPAlCQxdI+d5F63crTefa7jYAYF3Uo93Wv2H1pPFW/beWAhcnQ0SII+fSlrTL5+
 3rRKvX0fDnPfHTZnVpcwCUWMnmoswA6RuezMOqhhCWFn6u3MVMU10lZaD3+QJq8qYga3cLhuSH1
 HbSLI84pWKiC1k0rDzEtWFx01grisjXw=
X-Received: by 2002:a05:6512:3b8e:b0:5c3:7faf:fb14 with SMTP id
 2adb3069b0e04-5c54bfe9503mr974992e87.40.1797436789868; 
 Wed, 16 Dec 2026 07:59:49 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:59:48 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v9 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Wed, 16 Dec 2026 17:59:28 +0200
Message-ID: <20261216155931.420378-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 LED Backlight Driver and Multiple LDO Lighting
Management Unit.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org> # for backlight
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
new file mode 100644
index 0000000000000..26e36803860ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/skyworks,aat2870.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AAT2870 LED Backlight Driver and Multiple LDO Lighting Management Unit
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+properties:
+  compatible:
+    const: skyworks,aat2870
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to EN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator providing power to the "IN" pin.
+
+  backlight:
+    $ref: /schemas/leds/backlight/common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-backlight
+
+      led-max-microamp:
+        minimum: 450
+        maximum: 27900
+        default: 27900
+
+      skyworks,channels:
+        description: layout of active channels, where each bit represents
+          one of 8 channels.
+        $ref: /schemas/types.yaml#/definitions/uint8
+        default: 0xff
+
+    required:
+      - compatible
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-regulator
+
+      in-ldo-supply:
+        description: Phandle to parent supply of regulators populated under
+          regulators node. They all share same parent.
+
+    patternProperties:
+      "^ldo-(a|b|c|d)$":
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+
+    required:
+      - compatible
+
+required:
+  - compatible
+  - reg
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
+        led-controller@60 {
+            compatible = "skyworks,aat2870";
+            reg = <0x60>;
+
+            enable-gpios = <&gpio 139 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vdd_3v3_vbat>;
+
+            backlight {
+                compatible = "skyworks,aat2870-backlight";
+
+                led-max-microamp = <27900>;
+                skyworks,channels = /bits/ 8 <0xff>;
+            };
+
+            regulators {
+                compatible = "skyworks,aat2870-regulator";
+
+                in-ldo-supply = <&vdd_3v3_vbat>;
+
+                ldo-a {
+                    regulator-min-microvolt = <1200000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo-b {
+                    regulator-min-microvolt = <3300000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-always-on;
+                };
+
+                ldo-c {
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-boot-on;
+                };
+
+                ldo-d {
+                    regulator-min-microvolt = <2700000>;
+                    regulator-max-microvolt = <2800000>;
+                };
+            };
+        };
+    };
-- 
2.53.0

