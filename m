Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECC2606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQgEg4Ql
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5222310EDAE;
	Thu, 10 Dec 2026 19:54:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E06DD10EDAE
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:54:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C4A40406CD;
 Thu, 10 Dec 2026 19:54:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796932475;
 b=XeqRldL6rmOAL01In+RnugaGjfoGZkvHdgYa4jLmtjbgQ/kDXWwOeDmxrbkH/TSwb39y
 o//e913g9AJf7X3sUa491BJkWS4nCwsKSt0nMJICrgzFfWirhtJ0Paf+ZKvwIREOYWPN1
 Yemxe6666qSoGfZxmW/K1iKZxLj4610DwATmj2HRF3jgds37IINXsTUV2foQ+GHV1gy53
 sm5fn46gXEzw11PT7KTwtq+vsC2a3VE8fW2O4N0dFF83YjUJW131Jq/YiRWaMvEZ2pv5M
 AMlg/uYYOJbMbcn2r6zNA1Bf6WxKZZSd8nCYuLLJrgHSXSUFjZZL4sPucKpgnNw+ULA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796932475;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=keHTW1Fuu++zV4kfTTwxWY9jhM2Os3llv58DtBvkto8=;
 b=nj2k9zFmXe9gzxL3tuI8shVbdF+E06nluSLBesLKz4CTJpqiVG5iFC4iLQTQ93t0WVMa
 i7MDhHj5SkVaqed7WOdeU3T0ZoUhNbcIWCp7r1IxfCBoZPqtMBCQL5CgjVudWbN7OU2Kt
 7pu1DQA5L08eodDkx5PvtgHOieFQsRqF9wsyucg1MyZh4YezvctibKTNqu2Nppy/wRaGO
 C5Ccw+9Uw3t44ivb7/syL0oSCvRlNCycbpBcUBeANf+Jiigrhbtcq0C9lhJR+sNprj2n0
 ycBGizVUWEnODExWEtn6m1s3+XB07uQi14uMR/ZJZBOgTFqg85WHDBhfZqIqKSOL35g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C233C1F00A12;
 Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796932475;
 bh=keHTW1Fuu++zV4kfTTwxWY9jhM2Os3llv58DtBvkto8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=CQgEg4QlsVsrdnYI3dbxbYwhQAbMhSYmlrTh2HkFFnMzyS8GDw1PVBdY3+wSUgPJu
 k3Pz9E9M1z3YQQpTY2jTwuntgtD4+gou7XzMvdjTLK6ZgSvaWYb52SULpZRicsO5+C
 Ue4bnj0HxjuIB/ycHIR8iNWEwNQXRWyqXUd1TNj8IVaXBGEGAccYL+jPf0WEHpwbwU
 UXRG3bQv+Aiuhmae5snvxCVmpA0SOApq8cN39KFo6xe9wGP3Nvt9btYQnGXHO0t5hV
 /vIEuG7O47YAfmnDxsU/ohtmfUswKsoNwFsTFMKjlYJus3YWLP2ATxGLnsIzSvT05p
 /mxoMWmlwNIrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 533D8522A8;
 Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 22:54:34 +0300
Subject: [PATCH RFC 2/3] dt-bindings: display: Describe the Securifi
 Almond+ LCD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-almondplus-drm-gpio-rfc-v1-2-fe9a4d2abd2f@gmail.com>
References: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
In-Reply-To: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796932472; l=3312;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=XJmV6RAEZHWhVZeA8RhgIV/ejLsUzCPuOgqq/qLnFBc=;
 b=AOYI/AZSwCrKNBmIDoVQ1wGAhGG0CXwLgXRZ8MYH7bt6tbANTN6PZCEQeG2E1VZTtJDToqrw2
 +nRFPkIqBxyDfXDn/ckctI+DA6bl8PfQzumyopre8jWpnyZqGUghs8h
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the 16-bit 8080-style GPIO bus, panel controls and backlight
of the ILI9488-based 480x320 display on the Almond+ router.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../display/panel/securifi,almondplus-panel.yaml   | 90 ++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/securifi,almondplus-panel.yaml b/Documentation/devicetree/bindings/display/panel/securifi,almondplus-panel.yaml
new file mode 100644
index 000000000000..383f36d7b84e
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/securifi,almondplus-panel.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/securifi,almondplus-panel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Securifi Almond+ LCD panel
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The Securifi Almond+ router has a 480 by 320 ILI9488-based LCD connected
+  to the Cortina GPIO controller by a 16-bit Intel 8080 style parallel bus.
+  Command and parameter transfers use D0 through D7. Pixel transfers
+  use all 16 lines.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: securifi,almondplus-panel
+
+  backlight: true
+
+  cs-gpios:
+    description: Active-low chip select.
+    maxItems: 1
+
+  data-gpios:
+    description: Parallel data lines ordered from D0 to D15.
+    minItems: 16
+    maxItems: 16
+
+  dc-gpios:
+    description: High for data and low for commands.
+    maxItems: 1
+
+  rd-gpios:
+    description: Active-low read strobe.
+    maxItems: 1
+
+  reset-gpios: true
+
+  wr-gpios:
+    description: Active-low write strobe.
+    maxItems: 1
+
+required:
+  - compatible
+  - backlight
+  - cs-gpios
+  - data-gpios
+  - dc-gpios
+  - rd-gpios
+  - reset-gpios
+  - wr-gpios
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    panel {
+        compatible = "securifi,almondplus-panel";
+        backlight = <&backlight>;
+        cs-gpios = <&gpio4 21 GPIO_ACTIVE_LOW>;
+        data-gpios = <&gpio4 0 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 1 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 2 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 3 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 4 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 5 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 6 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 7 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 8 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 9 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 10 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 11 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 12 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 13 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 14 GPIO_ACTIVE_HIGH>,
+                     <&gpio4 15 GPIO_ACTIVE_HIGH>;
+        dc-gpios = <&gpio4 22 GPIO_ACTIVE_HIGH>;
+        rd-gpios = <&gpio4 23 GPIO_ACTIVE_LOW>;
+        reset-gpios = <&gpio4 20 GPIO_ACTIVE_LOW>;
+        wr-gpios = <&gpio4 18 GPIO_ACTIVE_LOW>;
+    };

-- 
2.53.0


