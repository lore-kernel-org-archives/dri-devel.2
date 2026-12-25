Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053D9606A339
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 07:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7094y0F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5208210E2AA;
	Fri, 25 Dec 2026 07:15:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 070C310E290
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 07:15:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AABE6443FE;
 Fri, 25 Dec 2026 07:15:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798182904;
 b=F4fUxDN7f7s2xB7mMqgqBIeceXf8Lr+DdpzEm6WbAiYqUBqOAS19xr+y3ZFbW8XU3Og8
 +dl8boEnIFtATFCEB9teEMLXOY0OXvwSL4fP97nLVcsW+tt6DMcGrUQRW8qB/WGyttOa9
 gg6t6rGKnWFbT4xveKR1vrRJGAvKzKL/ZIX/kTwdWme77c0UDo0E7sQMCyKkv4ntaBxHe
 wECx3ZwzKx3eZ2FKsNt2Ug7dwuebQ8FLRy0J3oW6b2ABRib2aWo+cR5kY4M8StRXBUPdc
 oeuectOHkOnduoPFKkzxb23n8YujN0KD9g6F7FnQnHXKuoIokQYUaiJbNN4seplZo/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798182904;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=B5XRZ+YPDUd4K4s3h/AxhDCWe11iTYR0vqAmANdT8lc=;
 b=FTANsnOB0j/F6/235ISmKBkT1a4XD1a4udfIi0v94CabZ4QNfsE4JuyRzT5Erz6nOmf4
 iN2LnnFtxY9OpejyxmyhGcTye7kYbEKHr0IkbNq6EVWpBoQileH97NfBX1RDyplwtv9PI
 9qW0pZQ27wxlDSO0udMdwhjKe5VBCotdR4dfy6xAU2ub+hD67+JPiv9RQt8RZyMVvtsbd
 e+0zHJGRC8GS5CUA2Lr9VS0l+uKB0xtMGDMY6gv8A1/VtYG/hZ41jwtW4RFoZlzp0dnCD
 8kFwUGagK5wT+UCP5pMP5Za/uwlIPpCe97rs9RkC18GiFP+81R+vNed0okYKpG1FzKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DB7451F000DA;
 Fri, 25 Dec 2026 07:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798182904;
 bh=B5XRZ+YPDUd4K4s3h/AxhDCWe11iTYR0vqAmANdT8lc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=B7094y0F3EzMNMkNICMwL8mvgppEHJyE1Docc3FT+gfQOe7+kbRDOQStoDIvObEit
 0kpxMtEOf3cspTMCsyM8qUsCOYaOG60wsJOgl7wlViYdKyfjRR8yngbFEVO0I4FqiQ
 OaqRnvo1muaYYK2x7XaO4r8sbh2M8NpKVqllCq/Egf584k1MUK9tsw0GL6cPEqeD8w
 3kwa4a5QeaqDWYqy83nXJkRW61aAEI3GzSt+sROplRTXO4zlvlGJYWD0jnMGCMFYZT
 o1mD+2RZ7PtRpp/ZHhvbcu4JrTzAzl3SXFGR4o38SuVBsanL0/VU0FfLgmczMWO/wJ
 IEx6RrrPs7DOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 679C157895;
 Fri, 25 Dec 2026 07:15:03 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 14:15:01 +0700
Subject: [PATCH v3 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-lg-lh500wx1-panel-v3-1-bba2e4f7432e@gmail.com>
References: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
In-Reply-To: <20261225-lg-lh500wx1-panel-v3-0-bba2e4f7432e@gmail.com>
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
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798182901; l=2983;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=3ZMJlp+F1DkxQ1MYOxkIzGJhKOQguBKqHq+0OFwRHeI=;
 b=KfzFZFbTtiyEjf8Y08Yq/cwKepautFPdmxoPQLZujH7E7qeHdOC+keRdiOXql6CRWr5z5AJo2
 +7MtOiiQ9CgBYG9cJ2Xg/vJYMrQhlS6HY2KK1cLQYarSTZwFqOOxkw8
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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


