Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A9A606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQUL78FS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 408A510E443;
	Sun, 27 Dec 2026 07:16:03 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A1E210E440
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:15:53 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so32746955e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798355752; x=1798960552; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
 b=zQUL78FSqg/IK03K/V7QRIc2htORNACOi7LzxkN+EWax5IfMvmpolIfcj3mJTw15No
 UbsYqc6zmDeAr50E0Zg7rHD2ksI/DmWbDZ4xAX26l7sl5Jz3YPZJizfKeqjcX3orAFWb
 neB4RKLkG9NQ0xUDX1MQH+xiQpjsuyhDqiA1IXHgx/Vrhdnl9NAyQ+GDZaPTEKaASlvY
 DPRG6vA42aD4oMMCkYG5bQIpH+CdB4nYviHE0QSTJIO+Z0IA4KEWFB1vK/y0WgQzB8ln
 fU+BqwVoRnSqm4o9ejPvhMOljSXudPjbWCtbAMLF2fYrfXZUFc4+ZoT5DPWH7qqFylWa
 J+xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798355752; x=1798960552;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
 b=rBWNSNDRL1ffnuoG1RDaQk9+3Xi3MYRLuskF7RkVyOQZUzZK3xiGRY59jdtG5hu4hy
 DQjwiK215T2WCYis8ktHnDJ9sE/JTqsQdyhrJjmW+rXjBUsNsn7lPffoe2dWltFNgl2v
 3hIcCSDbBQsuO98bMTxz7ok0X0gaQ0BV1cYoWHkRljmKYAXiygeK/U/kHNWgNnyurQHf
 7UB9/lyPtLK9u2btTG6JFx12Y0N6BFo5cqjYhxGmoQojt025DvkDYxYhIABfMEJuUGgr
 EPuGHoVoW+NsK4ue+9UdVO/P5gGN/LC/dxU2QeKNo3lUg1lMRO8ZWjgqX8EElCoCufKN
 R21g==
X-Forwarded-Encrypted: i=1;
 AL+hErF38Q6WYqeksz8HA5ZmFFVDSdMhb0q0K4hv8qFPd/sxmmRQaqvHQ/GNv2FZawF6EVBoInWl40EWrWk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHb0i6DNE5ul0LiabLsfOp9aMgDB81DIZN1CjSe0KbGRjz3F+to
 rp7qDTagEa3eEgw39LE14KdzQUcZTVaoc7XiQIOFZbZtPQxiyrPorO+B
X-Gm-Gg: AZFdTZcflXC5pwMVJyHgS1ObSPWPwJCkpJu3Oq/Q/hoty7B0a2fUCua8qklNc1AUmGK
 AkC3oF5mtFEPr5QVKUEW1SgQ2Zo5ajaWzLWeBBH7fnlVtl1YtbeOTOzEtPGUIzgW24DNdLnyU3+
 PUyUBnv6lyXLBDj5BEUFZxz3607F9x8rWp5bZlWzA3TyaEL3YiUredEyAargAszE1e+2baEE2Yu
 cUAGkQsDPNzGC2BvqbudD0Zd4mKHtO55gxZYop2MobI4po71cekx5e+48swo0ylN2EtkE1bis9l
 P/ft1JvzPLLK+gXg9qAgT+Vj5I8OBHrHa2pZGGgNBmcnIMjvr5eloEPw/IDANoCirmP4f8eWNQl
 fTB3xDy+cGluPmsmNjkM4YyDjONcjy/ztZxFY4QvpK6SCeNFdqFgLq/ntw0fQPt2FAvsalMyi4c
 9VlIs7GBq11gcakSIlVPzuIx/9fy2ecic/+5L7jOaMYt8/WVLcpfIxOnxbiPmV9tLiXQd5sbg47
 y37MT7jE275WQEkADc85S6FNzAH6XpxDw50za8hhzbidTolQSSVhFy3ah/beM6+OuY+HhXmwucn
 /sH9Db/7+jm/k9lR20+gWzE5NM7sWFt7Rjs3WJiAwmHKnYNca4QX0AoaztqNfW92cZdPWtbZHAc
 zMIatgY1hcukeKZ7niO6lXPCUjafLQdJlXgrWXi5x4mWB
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id
 5b1f17b1804b1-4bdcf85bc2emr250668785e9.4.1798355751758; 
 Sat, 26 Dec 2026 23:15:51 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu.
 [85.67.246.30]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:15:51 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 08:15:41 +0100
Message-Id: <20261227071544.11513-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the LG SW42902 I2C touchscreen controller, including
its interrupt, reset GPIO, power supplies, and panel touch properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
new file mode 100644
index 0000000000000..e8ef2d325635d
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/lg,sw42902.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW42902 Touchscreen Controller
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The LG SW42902 is an I2C capacitive touchscreen controller used on the
+  LG V60 (timelm).
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: lg,sw42902
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low hardware reset
+
+  vcl-supply:
+    description: 3.3 V power supply
+
+  vdd-supply:
+    description: 1.8 V power supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - vcl-supply
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "lg,sw42902";
+            reg = <0x48>;
+
+            interrupts-extended = <&tlmm 39 IRQ_TYPE_LEVEL_LOW>;
+
+            reset-gpios = <&tlmm 38 GPIO_ACTIVE_LOW>;
+            vcl-supply = <&reg_ts_vcl>;
+            vdd-supply = <&reg_ts_vdd>;
+
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2460>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a7dbaca40de64..b64e3ab9f81e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,12 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW42902 TOUCHSCREEN DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
+
 LG SW43103 PANEL DRIVER
 M:	Abdur Rofik <rofikcoga@gmail.com>
 S:	Maintained
-- 
2.39.5

