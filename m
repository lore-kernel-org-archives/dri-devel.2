Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DAD606A332
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=xshqW4oH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDA5010EADC;
	Wed,  2 Dec 2026 22:58:56 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BD511125E4
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=I8ERtj1cQVd2PtqvH3ubBXgUjeuHb8imH1o8gM3Koag=; t=1796252330; x=1797461930; 
 b=xshqW4oHBOS91m2jKPk371M/MzwYsyilLkuRp3MPUnFQmuneHPwmyhPxNci7J6fxV9ene/rzWkE
 Ssq3ECuZk24VPmsEYOahZjoKiDiJ/xF2gwBth00Dr2i05mlwq/jYqcWbP3qxEVnprCkrohTQmVwqA
 dA4vvbJwvmlBzXLaK0HVnkBMOJdMIe8NfD/tchwjZhVcmmKAbhTcenpugFC/xScl5wFeMfhbT9KCC
 LWMlTrDINlHAPeBhTv0lWPjRDbr4LZwG/wptaTt86rJqK7/fRwMtoBIdmrllcvyzR4fBJ1TWOap/B
 /GD+3+LhKyhCUcSjFVt+XuPPTnWQ6tMGoNZg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 02 Dec 2026 23:57:36 +0100
Subject: [PATCH v2 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-bl-aw99703-upstr-v2-1-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
In-Reply-To: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2951; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=trYHONCjn2yg5l03mvGRbYlA2VMHYdAnk4cLev8bQ7c=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrEKJ/AHI/tiZh06fYeKvuSdKXWDYwoNRuj9hPm
 fqowsXrwy+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxCifwAKCRCEYUX6QCjc
 8VCvD/0bzK42tZSSS4Y1G7D1eKNLE+GejAz1zN139RY4zUTUdjR6qBvYahulTMXp8okSEkRdAUF
 SeC2bGDv6z+ab+geVzK2rzB5CgQ+bfgrdrIhWnMfG+DFIh3hVCDzcXC8eOFmTYFFk8aWo9e8VUs
 8v3r621l5q/gwEDyv9mHVqZwmmcxyo0nPDqtsPfrJgHcniFRmJX8k+x3f60CyzTtf103M7OaRXA
 xEsxrgHAt3vOYCrx6gChFj/PYwb7Q/jnt8+pKDr5EWcLP3TFm0h6o6r8qurf0Ao2puHG6WBqm+D
 XBF8IWwyqRcOen3PczW+kwlJ3DumZP52UhtrOpwwf8Sp25CIaCzt8p1TJxQa6pOHd8Htw0a3itN
 5WoX4rzUxwRo5GoWkH+J83Zo8CCFOlPHBEt1pP7IG3nLxqEy2Ctoe7i036GOWWF/kMEWiCG7ECa
 SNS0zv4YxWafjNBP4ee4hz/8qTO2vhVF5l/QFglViPOlZ8mS9pYvOIZLnTaPFhF+XXHPYyDEZwg
 L6ORN383YFQu5ksBxbEVRYbUEt+uDRBOGosU0Z3V1sEZqQmj9IZ+LE4asuh9spq85VSYfMsXFXS
 TJzm/bt75atcX6QHU1L7GPKF4k6xEWvBZ2lawh3JiGhXUDo/dZoKAH4ZzkzwJYKwTAPItt/o5ug
 pzKkQlpma8jvutQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Awinic AW99703 backlight binding documentation.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/leds/backlight/awinic,aw99703.yaml    | 98 ++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 0000000000000..07a0149c6fbc4
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,98 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW99703 3-channel WLED Backlight Driver
+
+maintainers:
+  - Andreas Kemnade <andreas@kemnade.info>
+
+allOf:
+  - $ref: common.yaml#
+
+properties:
+  compatible:
+    const: awinic,aw99703
+
+  reg:
+    maxItems: 1
+
+  label:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO to use to enable/disable the backlight (HWEN pin).
+    maxItems: 1
+
+  vin-supply: true
+
+  awinic,ovp-microvolt:
+    description: Overvoltage protection
+    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
+    default: 38000000
+
+  awinic,ocp-microamp:
+    description: Overcurrent protection
+    enum: [ 900000, 1800000, 2700000, 3400000 ]
+    default: 2700000
+
+  awinic,inductor-nanohenry:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Inductor used in nH
+    enum: [ 4700, 10000 ]
+    default: 4700
+
+  awinic,iled-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 4800
+    maximum: 29600
+    multipleOf: 800
+    default: 20000
+
+  awinic,channel-mask:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Mask of channels to use
+    minimum: 0
+    maximum: 7
+    default: 7
+
+  awinic,map-type:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Map type 0 = exponential, 1 = linear
+    enum: [ 0, 1 ]
+    default: 0
+
+required:
+  - compatible
+  - reg
+  - vin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        backlight@36 {
+            compatible = "awinic,aw99703";
+            reg = <0x36>;
+            enable-gpios = <&gpio1 15 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vin>;
+            default-brightness = <100>;
+            label = "backlight_cold";
+            awinic,map-type = <1>;
+            awinic,ocp-microamp = <1800000>;
+            awinic,ovp-microvolt = <31000000>;
+
+            awinic,iled-max-microamp = <20000>;
+            awinic,channel-mask = <5>;
+        };
+    };
+
+...

-- 
2.47.3

