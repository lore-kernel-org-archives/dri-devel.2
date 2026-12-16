Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D638E606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ewSTmQ1C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 508491124B9;
	Wed, 16 Dec 2026 08:06:25 +0000 (UTC)
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com
 [162.62.57.210])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F42E1124B9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797408374; bh=PkMKBYL4Dwzw9K0umDiQw0IZLkAxJeeRc1GH96Jt7QY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ewSTmQ1CyP/cJNJ4jIqV5Mh2aTfxCz+yj4Us9TQRh+APlatqXOjM8T7JZ+NuTeX9O
 sTwFI9kMXedGEEP8X0XuUKo88/78aLzavIFr6AHjUbTOzE7PjtWQFEPKfkqe4kq8z9
 Lz4DGnATcvZ/r6VTraZ7X1SVz4ssyXU9ueJhQfjQ=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 184A8ADC; Wed, 16 Dec 2026 16:06:04 +0800
X-QQ-mid: xmsmtpt1797408370tcklpcvjs
Message-ID: <tencent_8E2CC2AF27DF5F1AD4EB719B0F6CABE4EF07@qq.com>
X-QQ-XMAILINFO: MXzpxT/vcbSg46dyBnqi3wbvNombmyQxgNnTGVc5DspjwHH1A+ehiJCroqI2Yd
 QOZmqdXcB7qSlrsyWtARzKoKOZxSSTWRh5K1y5SrL16n3FbEVogggShrabVOXUC+82tm627MU8hs
 6v3xTzVBEk1kpCQLlESkIQrpwslEYWd/hsqyNxXw5hCTUHNkHTF2uEHzWq0t77AxBzS4/RpXciHR
 YBtgA6/XmcU505XuRX6jZBQoSLtTVSyUxb1neR+DYtEt9WnKd/wYHr1iDX7Zu21iWuRGykmfOsVJ
 aeNVB9A1KPgXkHOd1J5AmA9PLYrcmF/pwfdbjTQnAPxII391dHXiXtxhJWuO55mO45llQ02F+jC7
 cu/BiGkDH3A2iZ7Npa6Oi09+ORA0ttPlqvoxhuq1Lx5qQyda5389gp1fkxtKsx+rpo45ZWX+9SpW
 3FlebVAmSXF2Wco0vhbR5KfacO3u7gSD2njwQbqkw8H4lX1VW456Pg7xomQvX/VBWPMTxvd7bqPQ
 VtwB3z1oVugAQF5cu3GbpcW7xDL05R6c4VcZXhKOOCXyqUzR/myDrVii4Nqan7eq5QOu3YcspWdB
 oakfPRv2TxYK3hN4zEK9Yju/xe9QVzNZFf0tVKLazn1ZuzlZo4RFbuLFxwD8JmGHiAizNUkF3KZa
 4G7Oc2z1t+kHUXnZ03rfD9FHGeMj/nd3LYQAnJ4o+8evEPnPxhkXOyLgOf5jyA/xCbW9YetmPUhO
 kQevntI0vXNrrmWum9Urr8G1ITtiSnOmC2m/lShhGHm0cFYXt0WYpdNakTd1C1cABMiZ4IEVS27v
 iAeAV+O0iVyzucTEwvSCzYw/+1Ztgrh52KCcj4+Zkxt/bjP6eZncmdrzFUBD8BqkpP9g2TmBHtbX
 q3pmNIu75rsXEk0WThG0a+Nao7FwwSRcenIqIY73oiQ0pg+pe7tbSKLoILKJ44n0d6gG/SviVd2Z
 /MPbsFplvdoGpQ/nHZAwIhxyQzBT6WGv/lUkZgFrU/tbmrKBAuRgYWtF/37frF5USprboi0y+C9k
 rBNXjmstmR5PgPKp/HJs24Plcou4ZSZPbH3h2xudZIshPk/ELLKPdwsamvlHUmEfH9/V8c8lV+Ip
 GudDHDG8wCsfH6CsvBVkSxhd6A4IGnSnlOlZHw39Os9hcJHzX9r71MRj8ic45lprnwvYZm
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, rydberg@bitmath.org, deller@gmx.de, 3066883572@qq.com,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v8 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C backlight
Date: Wed, 16 Dec 2026 16:06:01 +0800
X-OQ-MSGID: <20261216080604.1798-3-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the I2C backlight MCU on the VIEWE 7KF82 module
(address 0x45, register 0x86, brightness 0..255).

Signed-off-by: Hefei <3066883572@qq.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../leds/backlight/viewe,7kf82-backlight.yaml | 46 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml

diff --git a/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
new file mode 100644
index 0000000..a39e984
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
@@ -0,0 +1,46 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/viewe,7kf82-backlight.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: VIEWE 7KF82 I2C panel backlight
+
+maintainers:
+  - Hefei <3066883572@qq.com>
+
+description:
+  I2C backlight MCU used on the VIEWE 7KF82 DSI module. Protocol is device
+  address 0x45, register 0x86, brightness 0..255. A discrete MCU part number
+  is not exposed on the FPC silk; the binding is therefore keyed to the
+  module.
+
+allOf:
+  - $ref: common.yaml#
+
+properties:
+  compatible:
+    const: viewe,7kf82-backlight
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        backlight@45 {
+            compatible = "viewe,7kf82-backlight";
+            reg = <0x45>;
+            default-brightness = <200>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 335f80b..56135e1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29587,6 +29587,12 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vimc/*
 
+VIEWE I2C BACKLIGHT DRIVER
+M:	Hefei <3066883572@qq.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
+
 VIRT LIB
 M:	Alex Williamson <alex@shazbot.org>
 M:	Paolo Bonzini <pbonzini@redhat.com>
-- 
2.55.0.windows.5

