Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD70B606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=DVIN8lFM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97D3C10E3EE;
	Mon, 28 Dec 2026 11:12:04 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DED9F10EDDA
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=NERoXMchpKeoyfmJ5mScbKaltYz87jKcGKI31g7dgj4=; t=1798456314; x=1799665914; 
 b=DVIN8lFMvuL2MIK5cJBTZEnMfVEJNIgr2/MdQH5P8QzUvo4ViBxGjUHyacxtkXqVLRGqNGkn85i
 DGlknXYytkCl7/NkEPO4cWNC+mPz5OJjGZJYLFvPD+rRF8JUpLRCBlHLMrkkfbSlMOA8PhlhgukHB
 5w2MG51iOrtIU7z+owwmjkuhoj2UNAyb/YQQ6PAOmo+J4CZOAV3DR9bBeWYD7INXXAQLqJ7D92jSk
 NmPKWGVSIVD31aiKw8TMiQ35gtTYl4FO38hEPCqSIH/cmyzBypClof8gIZmeUmagQt3EDNG6rW2/x
 mlLA1o/pzBZv01W3dnG2bsBd7JRwOjedQClg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:54 +0100
Subject: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for Epson
 Moverio BT-200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1789; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=s4GmiYw1CIBjYPKbhAiBryIM3tRNuADZgfsCtB2wvyw=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkORvlAx2Ql4rAPPHfB7Py0/t9lkScNMLAql6
 Si+nZ/t9a6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDkQAKCRCEYUX6QCjc
 8SwMD/0Ro1dz/OlUOWP4684CjEry0yjI5sa8B0PPKIu9W+rC9KUAcIachMk6kbkVqFUam/UDo3J
 5d8qWVf9YzUoO780V4PasM3tFi9Hn6A4B2qiqXvFoiQ6FP8jzALYAGIzkuyoqpBUQlKt5GPJ8oa
 rg1K/UMq+uAp/AmErdeNAkouRmSS+akCQhVLkjbLzlE6Coe+LHmUeqRgeYFK0qL3TYHxeWbLFhH
 O1O4K5ZBbPXvouDrRq8bGkM9M03uue04WoPXlXPDvrRSWBCBgRS1AKQkzntHnys71/qob5CaHuQ
 1fdmGrpCqT7RBpClBr++HPLnVN/lkpUKF9Lr9oxlGdXkCMZx9OCJxAjzU5HwtKN4Ozkx257XBw0
 rBJpixcdSP6wFC+7h/I30Bl+SkgPdZb22VPRTyYnUE4KIY4cKZgPaj+raqNK/WmatPt4WDsfhni
 gYWTLn+Y7GRvJRisdgq+AFLNJJUF2yC0Bu3n2T7gdU4atqeTri3xzO2JswthicXU3onuMoE1i33
 D2Yo0YPXU55oxIShepuNlMUlKzfGA512a2NMW1K4VUUHDwqGwepXcEl2WzjqevaTR0uWoa6C5w4
 t1xWyJRYn/QPThZ5QxvkHFF6aLsEfaiGxpUN+cs+BTH4Y5WVvENFMmI1U5ATF6bJBnrhgl2IG5S
 0igJBxQJtrIyg6A==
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Epson Moverio BT200 has two DPI panels with SPI control
input in its glasses. The chip is unknown and not feasible to
non-destructively find out more, so just add a more generic
compatible.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml
new file mode 100644
index 0000000000000..18d85001f8d55
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/epson,panel-bt200.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Panels of the Epson Moverio BT-200 head unit
+
+maintainers:
+  - Andreas Kemnade <andreas@kemnade.info>
+
+allOf:
+  - $ref: panel-common.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: epson,panel-bt200
+
+  reg:
+    const: 0
+
+  nvmem-cells:
+    items:
+      - description: calibrated display init data
+
+required:
+  - compatible
+  - port
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel: panel@0 {
+            compatible = "epson,panel-bt200";
+            reg = <0>;
+
+            port {
+                lcd_in: endpoint {
+                    remote-endpoint = <&dpi_out>;
+                };
+            };
+        };
+    };
+
+...

-- 
2.47.3

