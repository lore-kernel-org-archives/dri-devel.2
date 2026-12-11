Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD17606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ivaf4/hp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5B4210E0CC;
	Fri, 11 Dec 2026 03:24:49 +0000 (UTC)
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com
 [203.205.221.221])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4612D10E0CC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796959480; bh=N+YZhqzQFNIoKhGU5DEPvdiAkAYFPWyjo2VGtAQu49U=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Ivaf4/hp6UbvdSYqxYB2iJy8sBb38gS0u1yD0px2q7MNS27emqncjtHkFACzXjHz3
 OnGv542p6224H8UsW55W+eyKTYPdar3s/pFUdhxZ+PEPd8iMsJRZ4uRBv7ASClnyYl
 OFl46wX2fMNVUGvNEyYJb3KjpXFZ8EMNc3M2ehqw=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959475tccg4hfsx
Message-ID: <tencent_5D0711763EDDFFF2A1E28C577DF859497F0A@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+wDIPPzpoFjv2rP+I+2GQl4Yk6RoI4jEDXqtLmIjFkRPrbtpePx
 RP7Uo2q8I5t0RtIv4SYM++FrH8jQuGM0klzGrdg61MmldcLagKGrhhWMts3mVtt9TtJWMS5mOEHL
 TuFlpFHRPn6bY7kkVLlhOKkC5BsdPAwbOyzSG1N/MtgsKPZQAkc4PakKRhlol1GCPM0CZovs1Jtg
 b8Z4CTYuBUxaz1Uwj3kbT3tLLyHSwIo+YqdoZXY2AYagbtE3H0H6FTM5Kpon627NZFiHPe9znZ51
 13DO9d+weFnVvsi1zYWckVbtk9g2z5LMtLa5bdreqcLmCBaRX8o2rCog7oz77KAHpStH6ZHb6a3o
 K3Ky0w+aqTqe3pTie8yev3FrJ7bg45KnwilXFhCWS3Ga5R7TzT6d23vcv2sTDuJOQHm67nGV22sz
 aFm+qZH4/TZ35hPTrrJzllI2VHrti9zgx07nlBrpSbHYiqdcWaifCrC1H6xm1adxe0Z8hSZD+niL
 u+I1dJbiJbDXtL2RelT6iyZnDYHO+QqvTS3rFuh+Rt2F6WE82XP23Qh9RIYVjsOsRUOy/1HsZdpD
 AqD24BSdSub/fHoUwD4Wu0moizx1P4MX/1ZL09gRum4cyCoRKVcNBU6p4Hji16Mz/hAuqCkNSQL+
 hdjcDpW4yPS+kAsvkDEt1RhF7s6aZ97G5jLBSipUn3LmK8W4TQbOb3Pou085u5ce58RzSynNk5qH
 OjPDA0oaiNIeVZ2ZjxLzV0hjAxnBZy9XlElHazotOy1rZF14B5hWU1UCIGqAZ5pJbLDwtgo0V1XK
 hhETiSHTberH8dqQFVufnZ6h9B+oFrBzkC4w0s5Ciqe5KljraPzxzkdSE+qd47OQlNQO3d8yoeV8
 h6l9Iycy0zktkt3kM6fadkR8UC2PV0XcFxmFoYBoMDThMW8P6bt2jE2xtQwcgqPomYgiqv6/qpSR
 BgfGZ2Hl7TDQU50Vf6WO4CnR2i6O5VwKUgQtA5oPJK/JRluLYc6uxQrjzrmYU1g74sZzWlPLJxN6
 2eF49XOk5acs2o+bJcIiMNLg8Ys2rA8Qkfd/OKZ7YGxMdahVBh7ojVKobpwa9P2mSUUSZC3pJToz
 R5mffspzLHgHXMlOZOFoCP7S8b2Q==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, airlied@gmail.com,
 simona@ffwll.ch, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 griffin@kroah.com, rydberg@bitmath.org, deller@gmx.de, 3066883572@qq.com
Subject: [PATCH v7 2/6] dt-bindings: input: add Jadard JD9365TX touchscreen
Date: Fri, 11 Dec 2026 11:24:27 +0800
X-OQ-MSGID: <20261211032431.586-2-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261211032431.586-1-3066883572@qq.com>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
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
---
 .../input/touchscreen/jadard,jd9365tx.yaml    | 63 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
new file mode 100644
index 0000000..a49a558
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
+description: |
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

