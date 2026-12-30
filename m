Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D970A606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxhqnWEf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A37010E036;
	Wed, 30 Dec 2026 19:51:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF81D10E036
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:51:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4EC7844445;
 Wed, 30 Dec 2026 19:51:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798660281;
 b=Dr95pY9+sfdMtRKyjP/CyMIB+Ic9I27sbLd84/inK3TxbRnbFfbeg4XK07MFXP7wTf0C
 69vic9/RJOX7kp6b9RvN8EAPEafdNo7l6DluisRAUK+TUWj7iIiUqpXWRXVGFsOAGUR4q
 6CoxoUK4jxWhPFK9Oocr8zMoT4XLcB2bIxbXXNaKuXG1BF14oQZUvZQXEbacQt3aeVCna
 0Wv4ocmFd9VPhYyqP33SvvAgqXfuCcikN7cCN6r2n6hGZSi+5Ijhn1zsW6t8ii3duczZR
 GgMpeICSbmCRgUTz0O7CrxZVoLwxFFTvf6Obf6fFbKzzdgAz8Dhe/pHzXG4sU9RoGnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798660281;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=xZhFL7ORFer+S8A9UlIOydKcd864NUjboW82to1u8K0=;
 b=sSo9PXezvYnROMUzeZQKBo89fJsow9KyfIfzEUU8ppc8u5VehHEJj8sjCaoNAwHdmeTw
 VxF6tA0AAQ4ioBz4X7qQpovcYx2bqvNcopBL8eNUsSyoNiBZxUlAwUtKMU+ffpM3UC+qN
 mUB096jratMoUgp4sCkrl6Ypz3rEuc7IK+qw9APb/g5y1YaqkPp8xcGNz+ttNu0MjkFJF
 NRSSmbm1C/5IxqM4o6eOhTqvXg6V7UpUJuu+WM6miqgPEA36DYdEsZK0L3hxS6ytGMn8b
 RM0gFw2G4UaJ/rdQa4RUus/7FXEOMTEp1+sdme+gE3Ev/1VnVm1TL2+gQgBzVsqNaCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A920A1F000DA;
 Wed, 30 Dec 2026 19:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798660281;
 bh=xZhFL7ORFer+S8A9UlIOydKcd864NUjboW82to1u8K0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=OxhqnWEfPLI0nu3PMJEhfU5Fkc3+BdJf/7QTPHB9kMKj6/qG5bdSueMldpHqaNt8l
 PT29l8QtTYikSHIWIRUYV1NbTtAv2Jwmd+4BYCj9it0a5XLhvxj5lp9zYdIFQNH52H
 tKht0Pp5aCvSBq0H7TuNJs6uYesMjfoJbhh98VyKl4xJKtzOO14JuFh9JDuzXtAYCH
 W5gKc56P/Y2HsG0kQD5PM4WlvarJMWbEjAgBqSk7GRlET0meJDJfrjSrpMhBUXAQaB
 YYKz886YGlp28W/4m4NcihIjwYcLDEZjluuSfZTKXzOyULeHbO7rc2BmrVonRN/mem
 DGwM3Afnw/seA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 31BAB58C44;
 Wed, 30 Dec 2026 19:51:20 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 19:50:17 +0000
Subject: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3 and
 S6E3FA5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
In-Reply-To: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
To: Vladlen Grachev <webholt@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798660278; l=2572;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=DueptHAY6iHQKuEmoazh3pNaanoECPj1DqNxtelsXfs=;
 b=nYMstxzxnu3rspDP7ADFUrpYJ2/rb+TKcNwqHY1JSGD8vkyWEqj/WnpaZm5B7Z7u5RI/Fr5ug
 3A4/kJsjtyDA611I5/3H4In4NuLNEBfGvaeJDKGsBOJMC3FjJvei7eK
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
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
Reply-To: webholt@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vladlen Grachev <webholt@gmail.com>

Add a binding for the 1080x1920 AMOLED command mode DSI panels with the
Samsung S6E3FA3 and S6E3FA5 display controllers. The OnePlus 3 uses the
S6E3FA3, the OnePlus 3T was made with either of them, and the OnePlus 5
uses the S6E3FA5. In the vendor device tree of the OnePlus 3 and 3T,
both panels use the same supplies, GPIOs and timings. Only the init
sequence is different.

The model names of the panels themselves are not known, so the
compatibles name the controllers.

Signed-off-by: Vladlen Grachev <webholt@gmail.com>
---
 .../bindings/display/panel/samsung,s6e3fa5.yaml    | 72 ++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml
new file mode 100644
index 000000000000..fa0fc77205ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/samsung,s6e3fa5.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/samsung,s6e3fa5.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S6E3FA3 and S6E3FA5 AMOLED DSI panels
+
+maintainers:
+  - Vladlen Grachev <webholt@gmail.com>
+
+description:
+  1080x1920 AMOLED command mode DSI panels driven by the Samsung S6E3FA3
+  or S6E3FA5 display driver IC, as used in the OnePlus 3, OnePlus 3T and
+  OnePlus 5.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    enum:
+      - samsung,s6e3fa3
+      - samsung,s6e3fa5
+
+  reg:
+    maxItems: 1
+
+  vddio-supply:
+    description: I/O supply
+
+  vdda-supply:
+    description: Analog supply
+
+required:
+  - compatible
+  - reg
+  - vddio-supply
+  - vdda-supply
+  - enable-gpios
+  - reset-gpios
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
+            compatible = "samsung,s6e3fa5";
+            reg = <0>;
+
+            vddio-supply = <&vreg_l18a_3p3>;
+            vdda-supply = <&vreg_s5a_2p15>;
+
+            enable-gpios = <&tlmm 26 GPIO_ACTIVE_HIGH>;
+            reset-gpios = <&tlmm 8 GPIO_ACTIVE_LOW>;
+
+            port {
+                panel_in: endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+
+...

-- 
2.56.1


