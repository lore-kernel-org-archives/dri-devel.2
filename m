Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC5D606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I3G8eeuO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAF1E10F0E3;
	Wed, 23 Dec 2026 08:47:06 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 055DF10EA6F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797993100; bh=gbtLoiEBV/RDZ6Goi/vQrwN0DqFXV5frasy8Tk5YN+E=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=I3G8eeuOUm352dUHOLMyf7jHc+MTQ3WAR0O2sq9NI9RBfYWoko9mTMVbnFV6u6vhF
 VtpoSVPWZIoMZR6zhnaKocoSohsbj8j7Xjwsy6tr1iLJGb9jUFNaLqbzbQGK6pTfTv
 M1WcsSqJPH31MIRimLA7zlIu4/I+XrTpDRjLZ2dM=
Received: from DESKTOP-LIN ([240e:3ba:30cf:4f60:600b:bb6a:ad05:c327])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 7D98BAF9; Wed, 23 Dec 2026 10:31:25 +0800
X-QQ-mid: xmsmtpt1797993096txbde6sjg
Message-ID: <tencent_D7CFDF203170CAB52C5B9ED3DAE93DD4F409@qq.com>
X-QQ-XMAILINFO: OIn2xTdBpTqE1co3NTsLqO95k2e0E5xn2j84qqgq4A32ZNMIpi3QNzaJmErCn2
 ZYeF3gEprDlHROl+JV42UBs4i9eUxpOasPj8wOJzGrW4X2PewzgFLbn80qnQwTNJJu/VjVbzKKm8
 6RtBvOmGuOqex+iC9K7icTKEpYG4x6HaJJgE3sekU7fcYvXFnfV/h29Ljz5nOZiXt87heGPch3aZ
 5lfMJiFonMM4l1SFEEUMT4O1qVJPapuHsJjVMcyM/wPqTS2DuUCGkH3cw1IMKUemxcpFfLzaE4GX
 mx+OeKVduobxJ2hbWF2kRFrjWV4wQOFcm5HfZNK0LExHsIublX3GUjsUnubscvYu0k85JdAUq9wI
 nHMRHmmA6xibg8TterfC9a13YKQx4bhCuaBCvjqNEppDi2I3tKxR3qmNC5VhuezVpHwfe+l2EAJ+
 CrHtO0KQ6XXAqb57fbaLpS+ZMAuFSxMWc3CygwNxicTCNlFvU2tkFxHgqCJAbTuRESc2j6l0Q4BY
 XUzQOX0WYK77HXBF6wp/0hk0yxbPbuzuGuPD2JP0AeJwKi3hTJvRjYPf1cXPPTLBjHdPHW99np+p
 c6ucX33HpsT/s1GVqN7XJ+dSl72/ZnecOsL//4E2PJPLlrKWXbxY8Qg2jr5Ohwoo282OyzUiAsHv
 Vl8y1kn2bHiy1nPxvfPQKwTvJMa5BUHdn3ep7I2oIDEJT09agXBfZv6vRyPVrLg8vc3uzW6r1K7U
 6mvtMoaDQQGEDxPc9grEGGcIWMvm6Xsb8nXOIzLfC/WFCtuA/9A89hX++7a0NgZbQKSlC/VojDEx
 BgO1r+/nD/DNbeEy5tGGvHuu6NHrbfJPq6Md/ruDMXxroENcW4T51I1KXe4E6equetc+nkbyqmgb
 R11dU0qGwHEKp+qRqrFKKyne1ZPNeI1gODN3dapn7mSJbBTyuJB0hl5ljcxo8JXO8mFVhz+jVMp+
 r0SKYsAl5FKbz58+/cbgfe9gR2RtMYDCyI24bMirv8Ldj4WxYLBA9J6jRfOp/NJZjXPV7KVFEc82
 B1ZuqxUQkbGZdrLrN6nM+j3Ru6xPT5OjNDqEFnhEEYMcJwp4dvrbtJ07ppyjE3/05LvdGqgyW5L6
 SB6vxy1GMKuBFcwQSjodLqQAC9TBQr5E/QZwJbl/J1BbdHu7PEKKoVqqPXghgvjzYVskco+W6ZoA
 phmaA7YaZiikwb1bWlEMcg2P77bNj0FFumzZF5OVT/9CUvJg==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH 5/6] dt-bindings: display: panel: Add Freenove EK79007 panel
Date: Wed, 23 Dec 2026 10:31:04 +0800
X-OQ-MSGID: <20261223023105.694-5-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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

Document the Freenove FNK0118C panel, a 7-inch 1024x600 panel based on
the EK79007 controller. The panel is powered from two supplies and reset
through a GPIO provided by the on-board MCU.

Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 .../panel/freenove,ek79007-7inch-c.yaml       | 70 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml b/Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
new file mode 100644
index 000000000..a584c3e7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/freenove,ek79007-7inch-c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Freenove FNK0118C 7-inch 1024x600 DSI panel (EK79007)
+
+maintainers:
+  - Zhentao Lin <173039613@qq.com>
+
+description:
+  The Freenove FNK0118C is a 7-inch 1024x600 panel based on the EK79007
+  controller, connected through a 2-lane MIPI DSI link in video mode.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: freenove,ek79007-7inch-c
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: 3.3V logic supply of the panel
+
+  avdd-supply:
+    description: Analog supply generating AVDD, VGH, VGL and VCOM
+
+  reset-gpios: true
+  backlight: true
+  rotation: true
+  port: true
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - avdd-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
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
+            compatible = "freenove,ek79007-7inch-c";
+            reg = <0>;
+            vdd-supply = <&panel_vdd>;
+            avdd-supply = <&panel_avdd>;
+            reset-gpios = <&panel_mcu 1 GPIO_ACTIVE_LOW>;
+            backlight = <&panel_mcu>;
+
+            port {
+                panel_in: endpoint {
+                    remote-endpoint = <&dsi_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ebe2983ea..ac0dcfbde 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8336,6 +8336,11 @@ F:	include/linux/aperture.h
 F:	include/linux/sysfb.h
 F:	include/video/nomodeset.h
 
+DRM DRIVER FOR FREENOVE EK79007 PANELS
+M:	Zhentao Lin <173039613@qq.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/freenove,ek79007-7inch-c.yaml
+
 DRM DRIVER FOR GENERIC EDP PANELS
 R:	Douglas Anderson <dianders@chromium.org>
 F:	Documentation/devicetree/bindings/display/panel/panel-edp.yaml
-- 
2.56.1.windows.1

