Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A784A606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO6cfCC2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98A3010FC17;
	Tue,  8 Dec 2026 15:44:11 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E1D3113224
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:51:34 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so755340f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 16:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796431893; x=1797036693; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
 b=SO6cfCC2BIRHXQkWJaeRfxjoFGOQre3vLg92OwvVxV2rS6PFyTZB0u72NhajvNuRDo
 57IHoT/RmMZBzGWAfOQ65rFhwlW15dyQa6pqUbf31kI+S/7S/NfWVdZ2EbmXOgL43ZoY
 uwGHBCCAC9sNDlxFi+RHyP9YdmtPNkAC1EScu35TvFGID+C+bM/DnPc4bDAOduH3RWmE
 Z4M2Au5m8GlzJ7TMEJMEcXb3HEIjAcnSnQGYDuHqHNW/09DAtjfYKOY1B6z/FhjKfPUQ
 bKZPmc/kDAuVhHQauIUBk6ddBaDZq74jJUMOMjp1g9KUNAr/6DdU1Oc35sdL0wD/8gV2
 yB6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796431893; x=1797036693;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
 b=tG2S/sLiHG9yCcMx9fkJVV5lNj56lU+3qpFnIEM9jirs2Monm70lCdwNwvzXkzgRom
 u29f5qW9b0NVsCEHF9RsCAzssDVykc01OihWQmGepmHXX5BoIG8ywthDFlwcGlcY4Xg1
 Bv2l4btPdJyy3OVydFsENYmO3mlubUgbnQGZkl+coGSoIUx4CrsxTycTkJUMU8UiHNaF
 T3soD5gt4z4eo1lJpcWWhBME8JG573UaA8hPA6cgZ4O4M/ie8dcHFQk1qjX2yTCzslyd
 JH/NMBlUrY4zaHlDzvAkFojhRFKebOMhPDb01edcoqoMTVi4/Sl1Q/OafYsMi99rr7oC
 gYpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGpHSkYi1ocgWTQR+ihF/A8NlS7Nn8AvW19rDGx1xuaxTm0MYbwsg9OJD5LES2qdNlY/ipbyCo8zN8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH57w7FylUfsBhSm7V6BnO1NeVZTxJcj5X4aP9dQmOWQIw1LP/p
 d0vKqNvIOdUt4Y+cDWxmTi9iJ/xjWDeOYSU/1e54x9SBZNsGpELzpkEe
X-Gm-Gg: AZFdTZedrCruyrRt9mfW4ENaReP4gazVojjS6lrjj8uvhhPdXavsBL6lSm5+i76IQgT
 iQCBoSF9EsT3d785WkYTS9XAj42sGcFOceFY8IAADJzAMOblAfWTxVDwnKi3lOEvrF7u2MWeN5/
 /M2xjCuwsNrMJlVKEmSIFl9nrcNVK/am0vFioCbbPJsmOpx5GF33uILJaxSBznAhJ1JmGfh4634
 cSWDhXigdt6cioJpB9U+U8P2L9DlPWrkPwkelfK9PLyDHunHph1wkqdl57qiOqnPd04XjYsk6Vi
 iCRc66ETEkaWqKc/ChkjF8fnDq8lFWwGPKQ7/x39stWnSHJYe+MYBjyVe3e/F2TXJd2ZW0VGIxF
 G4VvxI+eTHX9xGy7OsRs5++lkgPEU8sY9DmLLLxXUKImHa9m59YpXoYg6b/zZ52DxRfISXI2vuH
 Wtd6IwMcSn87uXEMlxGc3sbbkahUfRCnmyYi17GhugHGYqSBynRStjQBK4bAreFtvN1UzNaZ6cN
 kg2e4iTuMtJ/h/dcERv9Cey5CM8bTxsJAb/68RJLAGEL+8m7ICnDrPCei76KT6ps0Srb7M04J+7
 SPtyp45mDIIuREHuZJp7Fo2e6HXbfydo1SaCEHn01cXRxxYVL6mZUg46ctaQZWGP9JJIrxA7Zqh
 hDJDFVV0Ug8x+5WCyiywU+xsRIZaqosHonMsgIgtIzD2+fmtM+dUukRroAymGF64fAOhjQXb0EE
 Htbp0=
X-Received: by 2002:a05:6000:4009:b0:4a6:d298:8329 with SMTP id
 ffacd0b85a97d-4d1ebd962dcmr7784821f8f.43.1796431892434; 
 Fri, 04 Dec 2026 16:51:32 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 16:51:31 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, andreas@kemnade.info,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Date: Sat,  5 Dec 2026 01:51:14 +0100
Message-ID: <20261205005118.884885-3-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, optionally combined
with a PWM input.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../leds/backlight/awinic,aw99703.yaml        | 118 ++++++++++++++++++
 MAINTAINERS                                   |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 000000000000..a08da356542c
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW99703 3-channel WLED Backlight Driver
+
+maintainers:
+  - Luka Panio <lukapanio@gmail.com>
+
+description:
+  The AW99703 is a 3-channel WLED driver with an integrated boost converter
+  and 11-bit brightness control over I2C, optionally combined with a PWM
+  input.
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
+  enable-gpios:
+    description: GPIO connected to the HWEN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator supplying the VIN pin.
+
+  label:
+    description:
+      Name of the backlight device, e.g. to tell several AW99703 on one board
+      apart.
+
+  led-sources:
+    description: |
+      LED strings connected to the device:
+        0 - LED1
+        1 - LED2
+        2 - LED3
+    minItems: 1
+    maxItems: 3
+    items:
+      maximum: 2
+    default: [0, 1, 2]
+
+  led-max-microamp:
+    description:
+      Full-scale current of each enabled LED string. All strings share the
+      same setting.
+    minimum: 4800
+    maximum: 29600
+    multipleOf: 800
+    default: 20000
+
+  awinic,ovp-microvolt:
+    description: Boost over-voltage protection threshold.
+    enum: [17500000, 24000000, 31000000, 38000000, 41500000]
+    default: 38000000
+
+  awinic,ocp-microamp:
+    description: Boost over-current protection threshold.
+    enum: [900000, 1800000, 2700000, 3400000]
+    default: 2700000
+
+  awinic,sw-freq-hz:
+    description: Boost switching frequency.
+    enum: [500000, 1000000]
+    default: 1000000
+
+  awinic,inductor-nanohenry:
+    description: Value of the boost inductor fitted on the board.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [4700, 10000]
+    default: 4700
+
+  awinic,pwm-input:
+    description:
+      The PWM input pin is connected and its duty cycle is combined with the
+      brightness set over I2C.
+    type: boolean
+
+  default-brightness:
+    maximum: 2047
+
+  max-brightness:
+    maximum: 2047
+
+required:
+  - compatible
+  - reg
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
+            enable-gpios = <&gpio 7 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vreg_bl>;
+            label = "lcd-backlight";
+            led-sources = <0 1>;
+            led-max-microamp = <20000>;
+            awinic,ocp-microamp = <3400000>;
+            awinic,inductor-nanohenry = <10000>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..e46fc60bc623 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4605,7 +4605,9 @@ F:	sound/hda/codecs/side-codecs/aw88399*
 
 AWINIC AW99706 WLED BACKLIGHT DRIVER
 M:	Junjie Cao <junjie.cao@linux.dev>
+R:	Luka Panio <lukapanio@gmail.com>
 S:	Maintained
+F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
 F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
 F:	drivers/video/backlight/aw99706.c
 
-- 
2.55.0

