Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7AA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePp+SDOj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 197971133D5;
	Fri, 11 Dec 2026 13:24:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E40A1133CC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:23:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2EBDE403A0;
 Fri, 11 Dec 2026 13:23:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796995434;
 b=PZ+bGbQ75L/DaxP/t6mC8MwVoHnS8UrTfVcqavkbIZZS/Yel/vkJzmTAVsvZFq/x12OO
 3GOcXAUtSzWFZlNJPHq04/QCiNQI7uSnqTILY1NRpV//yC+aj7JEO1vMQXvuVf9LUqspy
 Gk7M5I9ZPt8Wk8zzMfIuBPOnU3UbUz1ms2OFYKVWovcTQbUTHTYx5iYuFN/rFWKthsBWu
 AOe0IL0E0Fi9drt6aQOCTtsIu8szdrIBOJPQe5eeYCiHGRIKUR/QFYrmhPDFpw3uSYovz
 /APlA1zPu5c0C6b6XRpkPDqOBAnUOl7o3seHRSTlynbNwlCKxVHUOoBPHnuZ7R++7BQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796995434;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=keHTW1Fuu++zV4kfTTwxWY9jhM2Os3llv58DtBvkto8=;
 b=BcWo+WQbZfLxEXe3tS6ImuT8VMcwo+TqToJnqNyGvFiq2GxYkU0E4q/9ux53g3f5+V6A
 5qvksFbmikAw0Tr2/lTU7yze/gEwpfQzD10BQr2eTbxgsVpC538+Th5+OC/Q5MGhh9/95
 1Z+Z1LadBJ1nZjGd7nP7l1CD1rak8el3UB/REQmpeJM+6qEmoNE4S+9ff05HroyNNtHfx
 CVA0GECL2tVlo2fzKuZKYUe4BhwVhMATfrI2WVTQo4NJS2HX9ojkj/ons6I1pUpphAQlV
 R+amELEZk75XiZX0t21VkZVEhzjmn2gP1me0aMAbqTOzLcnHjxYDiHDTwV3x7phhYOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4B5E11F00A11;
 Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796995434;
 bh=keHTW1Fuu++zV4kfTTwxWY9jhM2Os3llv58DtBvkto8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ePp+SDOjrhmi1t9T9H99CUhgm7PfyylqD8XrdKjcqaGQ7CEO6qa3NtxeTQKOwipbX
 LZk9swXOMJedEDGVNqmx5JGAf5E9MjIjXzII4HTm7nHaO4ah34v+irIM2lpC8DnQCV
 FRoH+GBHPtApebS3IqHOlcvbCrilS1lYRlPh9149RYRpqb3hVKXH5qB6LK5gcbcNu+
 rxbkdLY95EyI5OUyBbNyEGkTY3X4U4aiTKxcqB6jtPYBfABsMkU2ynnd0p05KNm5zY
 MnmYt1v2YRzeuB2VeaWAD+ZsBsaeus5XKT4PbeCCe5fodttMsYr/+H4hWCB8HYqkxB
 RLyF90fGe3i+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C805152834;
 Fri, 11 Dec 2026 13:23:52 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:23:54 +0300
Subject: [PATCH RFC v2 4/5] dt-bindings: display: Describe the Securifi
 Almond+ LCD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-almondplus-drm-gpio-rfc-v2-4-b018f31ac0bf@gmail.com>
References: <20261211-b4-almondplus-drm-gpio-rfc-v2-0-b018f31ac0bf@gmail.com>
In-Reply-To: <20261211-b4-almondplus-drm-gpio-rfc-v2-0-b018f31ac0bf@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Noralf_Tr=C3=B8nnes?= <noralf@tronnes.org>, 
 Thierry Reding <treding@nvidia.com>, Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796995430; l=3312;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=XJmV6RAEZHWhVZeA8RhgIV/ejLsUzCPuOgqq/qLnFBc=;
 b=5eA9KI4paaaokGhXz2IbW5r/NzUsWDTM1XG967Tu9UuESQcXSNrFa/7u75Ifmrlxt2OcUE/FB
 GrWCGRrKTfPCsYQKJAhDFxJulXiI2gprXm3dCFipWI07lFYMZCg4J3z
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


