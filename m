Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B84606A693
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ1zTmAU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 126EE1123DF;
	Wed,  9 Dec 2026 15:54:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33D631123EA
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:54:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0B70544213;
 Wed,  9 Dec 2026 15:54:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796831685;
 b=THVcFba0500m4Nyp/sGwKMm2bYknG1IomeeH1LxnUCV7Wk3njaYBZdmABy8CubDB4ycC
 +JhSlEWfE+ZmulgcFdDO9wrMOMXZbPkQ39U8L/uRAo7u2TdXQlZU2sZtyqjajwM+UB8fx
 NTaNCKIDXWJkpJhrOVow0KAerUo10Mym19t2yZsP3MnygwKV1dXz9XW5Px4HfuA4mzISa
 S7von3L3Gn274UZrNiNbXdaRAActtTgFTIAZW0H7aSWsbEMwEY6MXUZo53evWuOIGa59A
 TgGWTpZuN3jgmDD4L1UbKITUc0MVEJ2FB3EbWJEizCcvEAEqPMfrJqIWy4dOGCfhRgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796831685;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=L/4RcetWEDkmqLhaBvLAMKwTgVN9Kw0wax6M2BR2ang=;
 b=vuOQU5JamdhzGQxDeOBWPMjGm1amzv8hMzh4dynW9nq0v1LUZIbh32KGWp3pF36gbCHA
 mlpJTplx4E842YGt0wwtxHP9RZ5iYP9fUSW78I0tqDYk3EzuNA5OvX1ziqi+4bYJfTVx7
 h6dhnUD3NhaZRCmsdFw6aprF1Zc/SP/XGhUFrQYIgs7N06kYTvpczDF7TOdmV9ESDsYng
 RKA8Xh94s2qa18p2EHck4Ict/C2VT93FqZ81vRc8sv+td8F005VO34brRX83fEFKfhPoH
 g71FQZt8/QfcE+ZMGoQgCiXcCBAAGg6dQm96N78RzMNbSooUGH+wS4pSvZLMAKpZ61w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A9EFB1F00A04;
 Wed,  9 Dec 2026 15:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796831685;
 bh=L/4RcetWEDkmqLhaBvLAMKwTgVN9Kw0wax6M2BR2ang=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FZ1zTmAU83H/96hfBL0v3ZRf+afm3H/2wQ1s6H7MGA4eXsTuwvuU1gTltQDZK7fru
 PMXmyW0GkuW9a/NeDHqoY3IzcfKVteB2Fbbm00F7zXWaICdO2SgqBVcXQUrvG3VIVv
 GDvQZVRJUh6CVjLPJhPbK2fxrT3EY0s9UCamUvzPnUiYQTgi0bqhqnAsW32o3xhPD9
 aMwBSRmO7BkfR9Me6+cTdbS+0TEGulYkH5K2sa+ozLqORRfpv+zvdZ5T4jNTeTIPV6
 ph8ViqxWscZdUqZCHjpz6Ij5Yp5v7DnJm6x8/V4+yjaQazLdxpibODtSpIpK6YljSN
 7M/ub+UF5ziGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3DD8C51A23;
 Wed,  9 Dec 2026 15:54:44 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 16:54:40 +0100
Subject: [PATCH 1/2] dt-bindings: display: panel: Add Renesas R63350-based
 panels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-renesas-r63350-panel-v1-1-7b15fc57c50d@proton.me>
References: <20261209-renesas-r63350-panel-v1-0-7b15fc57c50d@proton.me>
In-Reply-To: <20261209-renesas-r63350-panel-v1-0-7b15fc57c50d@proton.me>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796831680; l=3109;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=qlRbfg5C5cK73rcGguX9NOW4O1RvtJN/mhGwY+z/c2E=;
 b=Y4TgDeThbgvn6DZs9WVR3SSGqVge0zsQ8bug3lCcBXF7Xri4torKDhjhWzLCtgRLD9Lu9QLTJ
 tCfHZlb17wPCHj2TDjpEZBi27n6z31DZBCFBacNc3Ow582WAwh7CVKc
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Content-Transfer-Encoding: 7bit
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
Reply-To: devopenm@proton.me
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Devon Openheim <devopenm@proton.me>

Add a binding for panels based on the Renesas R63350 MIPI-DSI LCD
DDIC used in 1080p video-mode panels, including the 5.2-inch Tianma
panel in the Motorola Moto G5S (whose exact Tianma module model
number is undocumented).

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 .../bindings/display/panel/renesas,r63350.yaml     | 73 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 ++
 2 files changed, 78 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/renesas,r63350.yaml b/Documentation/devicetree/bindings/display/panel/renesas,r63350.yaml
new file mode 100644
index 000000000..aedcf3620
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/renesas,r63350.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/renesas,r63350.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Renesas R63350 based MIPI-DSI panels
+
+maintainers:
+  - Devon Openheim <devopenm@proton.me>
+
+description:
+  The Renesas R63350 is a MIPI-DSI LCD DDIC used in 1080p video-mode
+  panels, including the 5.2-inch Tianma panel in the Motorola Moto G5S
+  (whose exact Tianma module model number is undocumented).
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    enum:
+      - motorola,montana-r63350-tianma
+
+  reg:
+    maxItems: 1
+
+  vddio-supply:
+    description: Regulator for the 1.8V I/O logic supply.
+
+  vsp-supply:
+    description: Regulator for the positive analog supply (AVDD).
+
+  vsn-supply:
+    description: Regulator for the negative analog supply (AVEE).
+
+required:
+  - compatible
+  - reg
+  - vddio-supply
+  - vsp-supply
+  - vsn-supply
+  - reset-gpios
+  - backlight
+  - port
+
+unevaluatedProperties: false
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
+            compatible = "motorola,montana-r63350-tianma";
+            reg = <0>;
+
+            vddio-supply = <&vddio_1v8>;
+            vsp-supply = <&lab>;
+            vsn-supply = <&ibb>;
+            reset-gpios = <&tlmm 60 GPIO_ACTIVE_LOW>;
+            backlight = <&pmi8950_wled>;
+
+            port {
+                panel_in: endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82..2c38ad8dc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8656,6 +8656,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/display/panel/raydium,rm69220.yaml
 F:	drivers/gpu/drm/panel/panel-raydium-rm69220.c
 
+DRM DRIVER FOR RENESAS R63350 PANELS
+M:	Devon Openheim <devopenm@proton.me>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/renesas,r63350.yaml
+
 DRM DRIVER FOR SAMSUNG DB7430 PANELS
 M:	Linus Walleij <linusw@kernel.org>
 S:	Maintained

-- 
2.56.1


