Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AE0606A338
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsE3SimR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25824112676;
	Fri,  4 Dec 2026 06:06:36 +0000 (UTC)
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com
 [209.85.208.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B00210E173
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:06:29 +0000 (UTC)
Received: by mail-lj1-f178.google.com with SMTP id
 38308e7fff4ca-3ae22dcfdc3so4354211fa.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796364387; x=1796969187; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
 b=bsE3SimRK4CZx7oHjwLGOoNuaxX37UBs4Yz9ZlWsb3UOqOK3v0gx1WBq1tnZ/p/2/J
 vdc7kjket3dUxzt1SPLC8hXMs8WwZswXUR5kRBxIZKLwyUu7wNyhUFI5caf6y2DRg/nF
 mX4uhXNkDQUo28Wz1at30sEpgK8+vCQ1bSipq+k3DgsPsI2L5wt9y1Q6WAioqOSITPk5
 t65d7h2OdUW9tdtGfoekRxRcVwHclAJ50gco6WC+7x+YHoUftujco/dhkRrfkJiYRVBz
 QcCD2X0rt0zqedZA9mgdLmUFe1FgBkbs9+SVCOIybUmlEF0LJsNQrxd4vNr1bw9oJZSB
 wnFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796364387; x=1796969187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
 b=ptGsffxBuTmsBBwaIQJw0z0Dd6t7ba0oeC5OZyIqqhWVUwL50bjwuRYsWm/n1MIOde
 8i14zDZkzfvEiOXhIUFfz0+FCrx30MDvHzAHz1uNMXmVzmaaADa/CoGD69xtJMxLst03
 6vkVMU5YKFiYEaetUocGCjuQM4IryymOy11n8P1xsqqZZBW3PJ664AK7YNREswEztQtd
 1hDoAoTogi71ufw5P9YE/9qEMbVzSRMy+YyTCGmI6r8sP7R6uOYB7nBZJs3faka4NG95
 N4vpJTJEpb8SbhBctOeLXRb623L0ewPwnK+NiB/1tRE7HIZqj0iyeymGil3bJxKB9Ayl
 KcnA==
X-Forwarded-Encrypted: i=1;
 AL+hErHBbPTXvleT/ku1GvxpyWooQCHXa4su/b0jD5JopEwZMuPG9cTAubd2JHVIojgviZ2BWaRusAn822s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9jMXaZmneausfX9OVuvdCTdP3r+KRL68TiFB5T67YJGHJ8nPda
 wtGCXAyKxLEB/Iwbbeq78YX00aGIaTMr9sMVIzJ9RrlungvBcedBmYXf
X-Gm-Gg: AZFdTZfK8RdhPIpJyy+dEqf1wSf/siFMNS/vwrPrcMKKpgTY3XEff+C6W1WBWhx+IOn
 Hu46FoxoanYwEOjw/Ll0qUt6FbnOyKuNfyScvWHPnXBncWsmKGsu5x9KiSKAXm+JX4loP4mMalp
 LgMEwlYbBRfgH38MfLJXfYX6cNGYAc4Zwa+Fcpn4dGJmhUcKToGFgMsXEArYACsWBZOU9aV66yF
 2wQkIiVxUrAYLYkt/chV6QJabZFLy1gkhnCIek3IBt9rstxXSwo6x3nSfkbPX2T21dGfi2L1Cyz
 AzL6olbFkxxvfd8VdXgqXoya1Xw9mk2hlGvE1cXMZ7u19XdNIJ1QEHKUX/AoYRdZ5phgzjEwXie
 jGCt53kgdzFQVl7KkfiUQy4uO2i+3WrpOc5JoL+SCOUlc05CRM5rtz6XKL8WGsA+BE8HQ5dHt6/
 Mw0c73ytNQ1/fRXlHxNzL6G02uAbr1Yp1f9SYOsJ07CobfYeiasWfhd+3ZDHyXfuCyvfml89o6q
 nxdIxKDmHqizE2PX03NMHmMnYFGglZT0C5CaEtHhk6dO+DSruT6qCd1wgAhnFmGAaAYrq3XfYGj
 e3+9n4Sa/MOYkPO126y3FryNemMAK0aYUe2ImjLKgafhl8HVohjN4+CmVyYPxT6xdGLFavg7e/u
 sT8kXDw5QfQ==
X-Received: by 2002:a05:6512:b0b:b0:5c0:d7c:7a1 with SMTP id
 2adb3069b0e04-5c386168e53mr234768e87.25.1796364387464; 
 Thu, 03 Dec 2026 22:06:27 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 22:06:26 -0800 (PST)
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
Subject: [PATCH v8 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Fri,  4 Dec 2026 08:06:02 +0200
Message-ID: <20261204060605.20688-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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
index 0000000000000..3f3f3058af52d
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
+                skyworks,channels = /bits/ 8 <0xff>;
+                led-max-microamp = <27900>;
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

