Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC50606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ydqz2YGJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CAB921124CD;
	Wed, 16 Dec 2026 08:06:25 +0000 (UTC)
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com
 [162.62.57.87])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 437351124BC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797408371; bh=2lo3CNQ5bRZ4i0yAe3zoy6inKwZ24tWLlf0zKgA+3Y4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Ydqz2YGJZYEwjkEnXVLF8r/HLzVpcMH9RMGoTk7j045KoQxcGfY6Xu7a80vR1UtyN
 vNDA4qNTxoijiw2pZE0kgYSmQVqDxU9vuBrZvHkUMxLVsMuxNhg8MkfYgb2pD7Jxyf
 /TmWI8I4UYX5c5Tv9JBacdTW7jXFNtnIiWi/rnv8=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 184A8ADC; Wed, 16 Dec 2026 16:06:04 +0800
X-QQ-mid: xmsmtpt1797408367tc18mri2f
Message-ID: <tencent_ACE97E33118E3DF1FD72A20A8CEF7FE0590A@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJr35sVi6hSUiy/nnhHol/n/cEX3htozmXnXLhi3hXOm1mlQayXy
 YcSzf5CtO7tHIarmvGihQVABPWZELrIhFEVKobqhYdtZyVBo79F/AV07Qua0X76ZzeRLyW0k/WuE
 9J1SP7j9+brO+u41hFlkUG7tYBdaS+QktAX4L8lQ7mh45+QrUGJNdSU1Q6GMbyES4szA6y0Bm7SV
 I9xX7+/WgoalvWAJAh4VkVTWQzYpH0o9crQVQSdCm3kPui7J4/xONoyaRjpWjV0CGICq+YiLaGVF
 13lvlq6cG9SIl6yIJdPGbUJouqdlK9swQTfriKdyHSRVY/xGDezGwUVr4iGsSjnqq6MiVBBM0n9Y
 mVumtWanRS+SHLrSGfL+u1VpHq2XH7eSfszOMpsQ45es0m3X1b089KT4icdFQfcCoW8S2u3VCSyi
 Ff4QXXTOfhpwBi3ltjNaPc/S22TKx0Fy/ROFUY6sMe42wWuVPEdNEXs+SetIXv7tpNyBkJDHM8/p
 0Axx1VBScOMdEK40lS2vtIjXMaRBIj4ucFxXOKn61WQ+B0hBjX+uIqdzRj8GZm3nG8c7QTvBP3gK
 Onqsgo7Q3/uk7HNPPltlifryvA6xljSGC86WbotAQVsL4YATQSG4QhSR4bStnmT+7k3bV4R0ZNJt
 bPZn/eQx8XH8OVsS4Hq/OcVb/54VEoOcXhXWo9I8Zw4uHiUkvXD7E7iIRZvG2fC4+SaSiI7ZlgH1
 LFMSgxSk1BG0zH5ceUSvuVR4h8ABOwhETAt+Gr+ImP6SWUvXDRBI5vSJi0jxMGHo35vbFMG6OZX5
 KlpiDfHOoYt3CGDcOTN2m4n3O7oAIdS4CwkIz+RSKYOeJ64M0N02T4Kz3In+Ls3wMzPFeDt4UBD5
 jctj74frotKc+FLN9NH5y5VY05yCHKhFhnj2NUvWRKxDzwkRhIYoC46kkTjy2RC3MPqxJ3tuKiAy
 XTAaG+QsXqNaofMoEi00ulG2DtLe5TgpOxbM8sCnfaR1eRC27mlyZj4IP/nsHBTq6aT+jCWbhtF+
 +9pgT0WSEm26QwqblxQ7CZ9VSRBHPGC4Rwjj4gsJ2pzTKxFcasCj9OENJYawlDsD9GXLKnAR0HuW
 hJRqYtW3oSljFyrvVmplC/DMFmr+nSBokdgsJq
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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
Subject: [PATCH v8 2/6] dt-bindings: input: add Jadard JD9365TX touchscreen
Date: Wed, 16 Dec 2026 16:06:00 +0800
X-OQ-MSGID: <20261216080604.1798-2-3066883572@qq.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the in-cell I2C touch companion used on JD9365TX modules.
Many FPCs omit the interrupt line; boards may still wire one.

Signed-off-by: Hefei <3066883572@qq.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../input/touchscreen/jadard,jd9365tx.yaml    | 63 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
new file mode 100644
index 0000000..677ef42
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/jadard,jd9365tx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Jadard JD9365TX in-cell touchscreen
+
+maintainers:
+  - Hefei <3066883572@qq.com>
+
+description:
+  In-cell touch integrated with Jadard JD9365TX DSI panels. Many module FPCs
+  expose only the I2C bus; some boards also wire an interrupt GPIO. The
+  touch controller is commonly powered from the same rails as the panel.
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: jadard,jd9365tx
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  poll-interval: true
+
+  vdd-supply:
+    description: Analog / touch power supply
+
+  iovcc-supply:
+    description: Digital I/O power supply
+
+  reset-gpios:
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
+        touchscreen@68 {
+            compatible = "jadard,jd9365tx";
+            reg = <0x68>;
+            vdd-supply = <&reg_vdd>;
+            iovcc-supply = <&reg_iovcc>;
+            touchscreen-size-x = <720>;
+            touchscreen-size-y = <1280>;
+            poll-interval = <16>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index b1a5568..335f80b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14316,6 +14316,12 @@ L:	netdev@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/net/ethernet/jme.*
 
+JADARD JD9365TX TOUCHSCREEN DRIVER
+M:	Hefei <3066883572@qq.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
+
 JOURNALLING FLASH FILE SYSTEM V2 (JFFS2)
 M:	David Woodhouse <dwmw2@infradead.org>
 M:	Richard Weinberger <richard@nod.at>
-- 
2.55.0.windows.5

