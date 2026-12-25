Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4151B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GXtmG5nW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F88710F14C;
	Fri, 25 Dec 2026 09:33:30 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48CFE10E8A1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798163223; bh=Mi5ut6RWu7pLVYCYdzXGECIRaf5xVFgO/AApeNRJOqQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=GXtmG5nWStve5AavvUIC9M1WAAHcHs+3/t5Idp5spqm16Ze3WHtV6JqCMJHeoK/DR
 CF5o6qjwg+3/QnWPmb1Nlbdl6W/rFAj2uZ+cvJtH1Qc1JfLG/7WCmXsy0Vmu82B3dd
 1Hfnj5GsWDTM7/gvi2g3LKpXL/K023iGOmi4j58M=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163219t258uhx9e
Message-ID: <tencent_925DC0435B5FEAAD0E23B57CD4B2F9D9AD05@qq.com>
X-QQ-XMAILINFO: NXA7szr/eDh1DbWvTCLMQeHmQbKzOqB0RUTd9M+nZ2pBKNMxFSY9VRTZ/J9AR0
 +TwLR0n+AHD88gh+JYWcHzW6LtLvVXJqdeSA4fxIiO4Etwdi1FWHAiddCP9kgt4dmeuyyeVQ6Fuu
 VQnUu4QOxQXd4oLxcI7AXg8Oa85JlV6/EiuBlQiP5yLTaHkbTMX7e0gO6/N3/BsDoqghsFODprBn
 fvmaT9jaN2azO0rM/3HF3f5BcynSR5AWv5zKEfOPlI+z82mp+MuICZddExDRRXhR3OLmudLZ57Ea
 OuufT/EkBMyQpsnEf1EpihHVH2IwbEvrc/QiWG3kEUUjPblKV+UKbs3UmhyB+uz6/vKg9rdDjTwW
 n3dETr5ZtsfN5aSSH4sWKXtcsXkdf/zOOy3rG2MVF/ctmji7e6fj51noCH7k38btjQ/OTPqlqoTx
 t0LYwdLS/oZBJ0UzE3GIEQmVPeJxzqsjx40/4adQt6z5M793kbSGVZXz8s5DBWa0O53UQp/s5ykE
 bRhxYw6liM6+0LVNPsVpqsl24Pnv3LfWpocqMuGG/NLXlFNFpgbmnyMnfTJjkN2O6AItNyke9V+q
 I9tL3DeGVaAdDn+3en2FHFS7qfNr53OZGiEmTa9j1sch/fS2w4PZKrXKKR9y1wiCfAP9bi/0hD0a
 viIOdhFgC/BvqeItM4HMG2gb1UqdLb5ef0qfqyxwfqvXDae08a2UdV1AQEi+LqcuYKFtLcyngoBQ
 Q+FkxgN0o+b+0Ij34nWnAAUitwxKpFAnZhIPMPyI7yEJ1ZUX5rwk35lDVLeZQcUYlu0CQDiSRo4a
 XE+Dj9en1+NbtnjAmedddeTJPvjgW4p2JM2+tvKjaKDhCrMqrKn/a3Em4RtNYpxqHJ6Tc7Cdyw0+
 szk0Bu6sCzsGG1sCHEPhvjWcr+M0/CUzdth29n+Zaa5oUZ7HcPO4hMSXEASG5JCcxhzPXBBv+XWm
 Abddx5D/8r0x36hV2vTC936XVsLvjgh2z9jc/gU/DJrDA5rsLs0WyOBKeRF8Qipj7zw904UVIKMA
 KQTY6xdzJV1WE74wx1MXmcXW9FlYFl3VakxIYJ0J0EyVv0zjMs12gQA5vVnPpy1wsHRBaNEKL7OD
 GfHe1cD0M7ENxAGTKlcqZwSgMTQ0nlgrx1WOqtcaQ+kN4QERBzbs5H0wTO7rT+Qz+IWKDc9dyYAV
 0L5l0PkRSxh2Rw39vhCZJP92Xc4wvwBiXSjwuA2zSjDjp9BcqdlTEQq0ei
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com,
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: [PATCH v2 5/6] dt-bindings: display: panel: Add Freenove EK79007 panel
Date: Fri, 25 Dec 2026 09:46:27 +0800
X-OQ-MSGID: <20261225014629.197-5-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Co-developed-by: SuhaylZhao <895761900@qq.com>
Signed-off-by: SuhaylZhao <895761900@qq.com>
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

