Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64773606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=R7n6SJON
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA5B310ECAE;
	Fri, 11 Dec 2026 03:24:52 +0000 (UTC)
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com
 [203.205.221.242])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22F6610E0C9
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796959482; bh=whR506WrJlV9eAjvG1Hh7cw6VzGl62wnAY7UNDPHA8s=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=R7n6SJON+G01OhRMxppWy6fjP84WFcBYOrdr4k6LoAXXuKp2jAvB+y/mzYz26OFts
 3y0nMr009n+e0tSZpLjOJ7jP0ZjXJ5NEGO18nIuIKdO8tO2SvJn7RVAA/ppsGuG+NY
 HMrEYQw/UDOFUxEUKFXVGmIR5ZlbDdEy+eTzqcNc=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959478t6soxqpaj
Message-ID: <tencent_387E145A897CE311E63CC9FF86A18E8C970A@qq.com>
X-QQ-XMAILINFO: Mug/EHxampThPYP7+feESs5rx7eK2SWrrnmsHf+0SDJk2lh1o4vW2ac5iUzNzR
 YaqpNO+3ZJd306Qx7H3zTQ8OoFqXZ828eYZrrsDDc+xBcqLXi7AILmKjnRznt8jC37s8sHvTD8M9
 FjfaIpx8xSsxyNMgKkeG+brd4IyymZPOCIX26LVuce8Wcd4Z6Sk8qboQAyN8cATBBHzlNxKgCC4C
 HVuCGDjyjZxuE73ZtKh39JjoVC/cywVna5aOPXH+Oovcn8RxVXo0OHtABsDBfmIy3HNzy3u6CydW
 HiITsSk++Re53eeZtghI3sNhA7hLhmAKSG6PinBi+wL3MQfXY9/XQgTs3yiMLs30eJgc33wYRnz8
 c+smtmRXc+i7L3+VeYayc+0sMOj2eUwsuu7iaSR0j8Xd6FZ9SUgy2F68kKt5LRy+0nzWmVor3pJY
 ouKKBUcyqdudW9BD5UMT3MLdL6ADskSL/sRHvjuCn5pUAKcmddA/GoJz/d75nWT1AgCmN67fR+zw
 C3IKSLgffx6hYrkH1GTACkeyzSvDpSJZ8Pe6UNjHDNijf8HZgAN9di/SynkAH+9kAPc7GaUMlPA+
 WrxijYJM2Tw/WdDE9g6lzk4PmpbKSm/8HthF44GDe2r/bp41lZluxy0e+Z6Mc5/ZQSNrTThq4uuN
 2vgm/XXVph8DEaCOoLzdJzWIkUE/IfHDIztPnl0Rdais6IJ0O46ohFmGw378Qsi8pISfexcH2khY
 V553Njxv0aqjtauyAQMjICZr79pwuGAnf9g3ZFDdh3UWEtbOn501poNxzmAMhbZWKkqzMvUE+aLE
 yr4xCoWyp8WfA9KjSO2QsHPELQkx/bm+TGgnL0sGTOr7P0912cEzQzMOJlWOWhqr+bS1omtuJdkC
 8JvCRDDI5mjky9LVjt32mfupexQlZpD/Fl2zbn8w8i3Kf3rAuhyPRuyzerdePlFzgWY1T34AjJBC
 u1DyBuZrKkC0F8/1WBhR4FVkXYXv/R5x52ZISCO4HrEPTLOPSbKLsPMPBxOoGugGDs3VYH97bUk6
 V/iCgDjjCSIX01MXiMI9rQM04DOA1GPFLwwp/veLwgYuvQyFRGodW0P1wvdVlw43457Y82s14jyd
 XxEBZU
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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
Subject: [PATCH v7 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C backlight
Date: Fri, 11 Dec 2026 11:24:28 +0800
X-OQ-MSGID: <20261211032431.586-3-3066883572@qq.com>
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
---
 .../leds/backlight/viewe,7kf82-backlight.yaml | 46 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml

diff --git a/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
new file mode 100644
index 0000000..e65aa4c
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
+description: |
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

