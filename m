Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C18606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmSWfJG2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 094C310E1E9;
	Sun, 20 Dec 2026 04:55:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77A9C10E0F4
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:55:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 45B74437F1;
 Sun, 20 Dec 2026 04:55:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797742516;
 b=Gp/VjdpIQFoJUxa5mjYRdZrAC2P4AdHAKaGQkJQfCoPc4o8mp/ZOt1U+rq0ilW6Ud/Pr
 fAvJ0rpWod+hDYXsmpdrPU8WNVELCPRacFDeZBSc7zYhIUaQ2YGQ7ymi08uiHKq9FdS5w
 HsYbuMASjgZx+Jc548KzADSfBM/JtzLRVyoY5DyeGAeHWRoPHl8iKbSDIvJKyr5mFaK/m
 twhjlqD/Z0rOEUkLzvgfkKueZ+Ken98qbeiHXLr32v8D/aS2gokV4H5n9Y/37wM/FeEOx
 vdBEDgzS6N6WAMw/2uAmkMdcn6FBmSHC/m+rznk+rlirUoYVdGAaQh13lJeSsu+SOxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797742516;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=v+ECgjH2SdaqAxNB2CL/y9bWXUpjLI5RdUsku2zE7oY=;
 b=F8Gf2vX+dDbC0j2wvuUE1SrSSDJnHVFlapGN/GkhKRY35B2Yh5XkfBo0vDwV2V2bmZzu
 KFI8enpPEjpssm6uSC7HoO+dCJho1jU/Yx+xkpJ6uJeAjCRtUY2dkRgfk93bg54Wn0ARH
 2t2IKi7rTugQfaqpcJOV21iyy/Z40z1y85STh1bqnSxG5BH2bFTywxqcB4xbt7q+dFEkp
 Lg3MOAcPnvPpMzDDH+staDF6+fCOqNxggQVhreZswjoUW0CCGSCIOjlVmACs3XI4cWNvr
 S7a7yF9x5VVhga1SuacyBbpmDuEFHG0vuqpgSnh6E0Djkk3IcaeHGDU3oriV90SxYXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 839791F000DB;
 Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797742516;
 bh=v+ECgjH2SdaqAxNB2CL/y9bWXUpjLI5RdUsku2zE7oY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VmSWfJG2Rrwarqf6s/IaxDbxDeGC1HnDPquLOoidASTM/ouMFBYD3BzuZ5BUC/4NW
 T/CDdLDzd8NX9JhkOQmYkgDLfuaJkxBXTKyRCtX82x4fUY7X+U9ttTB1YsPoPKSN4e
 ymRvBJsHiORrpq2+sydd1lxNdoj16qciBK9gtWXVicR44teTO8LBi1tVyplZxu/usS
 ImL7G7wEvaEhZC5zZXwn0hllimWaE6XaqEGv9VfYhy5rZF4Gc0obIHW7Z/4xFlKZqG
 pqIQqIosIbhh5NruCGPTzaXXrm0iHvpHy8xtQKDXSB239SU0jjqAnjknvyPTw2ztcU
 ZOsFLcdpNlFMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 14A1C55AFA;
 Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 11:55:13 +0700
Subject: [PATCH 1/4] dt-bindings: display: panel: Document LG LH500WX1-SD03
 properly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-lg-lh500wx1-panel-v1-1-e4a5719727f0@gmail.com>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797742513; l=2930;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=72QIE+AMrMAWyk2lXvXmxknHfKQAPALNIJ/b5PznC7g=;
 b=4CwmJwufOPmLYOEAU/RjrnojqB/bIIrM5aojWWa51EdzLYxksjvkD9JITdFVakfNvA6mC+A5m
 onjQIGimbiWBy5mJtTennAtY62zB9OUWVshQ5KZyCdRhhBdQL9OA9rv
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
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
Reply-To: azkali.limited@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The LG LH500WX1-SD03 is documented as a simple DSI panel, but it needs
an init sequence, a reset line and two supplies. Give it its own schema.

power-supply becomes vdd-supply (2.8 V) and vcc-supply (1.8 V). The
only user is the NVIDIA SHIELD Portable, updated in this series.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 .../bindings/display/panel/lg,lh500wx1-sd03.yaml   | 66 ++++++++++++++++++++++
 .../bindings/display/panel/panel-simple-dsi.yaml   |  2 -
 2 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.yaml
new file mode 100644
index 000000000000..ab56fbab6366
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,lh500wx1-sd03.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG Corporation 5" HD TFT LCD panel
+
+maintainers:
+  - Alexandre Hamamdjian <azkali.limited@gmail.com>
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    items:
+      - const: lg,lh500wx1-sd03
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: 2.8 V analog supply
+
+  vcc-supply:
+    description: 1.8 V logic supply
+
+  backlight: true
+  port: true
+
+  reset-gpios: true
+
+required:
+  - compatible
+  - vdd-supply
+  - vcc-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,lh500wx1-sd03";
+            reg = <0>;
+
+            vdd-supply = <&vdd_2v8_lcd>;
+            vcc-supply = <&vcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+            reset-gpios = <&gpio 59 GPIO_ACTIVE_LOW>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
index ae191bca494a..9e70fc990822 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple-dsi.yaml
@@ -45,8 +45,6 @@ properties:
       - khadas,ts050v2
         # LG ACX467AKM-7 4.95" 1080×1920 LCD Panel
       - lg,acx467akm-7
-        # LG Corporation 5" HD TFT LCD panel
-      - lg,lh500wx1-sd03
         # Lincoln LCD197 5" 1080x1920 LCD panel
       - lincolntech,lcd197
         # Novatek NT37700F 1080x2160 AMOLED panel

-- 
2.56.1


