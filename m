Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5647606A6AD
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ys6VhVp4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D5F51124BA;
	Wed, 16 Dec 2026 08:06:20 +0000 (UTC)
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com
 [162.62.57.87])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE5441124BA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797408369; bh=y8JloMvtgXNuV9B6imET/uoggO2BCGwNa2NjgrbGnBo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Ys6VhVp46HHuMNRGsaR3TbhNJrdXrAk1bgiqHIZ+p7s5iXGmuksadjxRevKyFPH0C
 u9BKF9+OKJpbwPWe57+QU/j9i3lY4JpuVsVsOIYvhDNhClEv0JZAuOsLl1lRP8cZ3U
 CenADti7kZAsZRBmt6hUI1HApjGyF/9wOJl4VbFE=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 184A8ADC; Wed, 16 Dec 2026 16:06:04 +0800
X-QQ-mid: xmsmtpt1797408364tzunmegzk
Message-ID: <tencent_C3370D756C3CEC23D2CAE99B8D30E329F705@qq.com>
X-QQ-XMAILINFO: OeJ9zRfntlNPDghtAOkmRUtoKQ48FZx62JpzLbJRaQxJlh71bLFc1ygk68JmME
 LYczfrt9YhWaneeYRgZayqzBheOauyyd3gkVMCShfQ9mycq+lAq6t3vtu2yzcWK9rNkea9A0Z7gp
 EYT1UYj2mSCKNFMP3Mm9wfhz71ArPLSFk1OZZIV18TUvYuP5Ie3arlhEINwT8zw0jyeSubinW2a9
 7fIhwBz+dfDeHk9zGaVPyaQXVcXQxPTsMUlyOEVmhOOjvv/INTfXq0tZ1kP+tYACyxbFF0pFRRq6
 RsH6gV04y/WLn4vZ87gEYPF9QSCp9/6VcotOqSh7evkc+EpZq1niwJcCTdmQH4IftP2/Nh9VT+cH
 mp5npn5U6+rpbfRL1PT0HjqsWSJ2VluUrWeixsQzrT0Dr1j5TtI2QCNbOUIhRxiP5iycjhl4V2pe
 pmorUZLsdNp3X6y8feZT2MvAyNM7eBdCbwzblEs71Py5vo8N3kVTkTGb8KD2t14zlnzEl+AEzLKV
 RQFGKZ5h3z0+ODZyVq49FxtQP/kWO/XPVZpNdBg7U6I06RzTuxzxC8vS/6LUwb+u165DYlJdYowO
 mvjXh6Lx3FuM/CTq7y/0GJpcoXGv9LKuIXS4213ynSg4Nz6LTX+w8uWsX9MhN20it8ZQwKfJkY7s
 hNro+0bwYePTY1CKdKJCaiVvVbRUTAcW0hjmSBtp2a7e8ojTpZxKplUnB4u2CHGAIG5WAQUlStKu
 zDJJQUcZgtLzkvAxRomUG/fu0YFQzomvKbx253EOzY4v/XlX7eYTlUGR5g5YMqapWe9gEZeEW3dl
 /MAQ9Z9pHwI2NVUOdCaIwqsGpI52CSaKmbCk0yoU3/iWCVeY2eeZqBpq94Ng1cO0quAmbVFpYngR
 2MxudpPAPaJb3eKkqIb2PsIGNVals0UB9CUx483T8cATAHQINVqqchtp6o5TeK6+QoefDFhgF1B+
 WQiOvKaGf6ntBXk8V3Nu/V1fVpy7I1KSc+q0RGpEf83Npt/kf83ntEcTl1JnCHQGe92rIKq3DpMn
 Fn2fOOkLMUE8g/USX7KsE8Da/CpuVMKdGZNHkJ+Y/ZB8BIzOcL61bIKY9IGAZ414czUlhC1ju/aY
 X4L362ksh8KhH47Mf01+SOE+LbrCE3FIpHQY+i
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
Subject: [PATCH v8 1/6] dt-bindings: display: add VIEWE 7KF82 JD9365TX panel
Date: Wed, 16 Dec 2026 16:05:59 +0800
X-OQ-MSGID: <20261216080604.1798-1-3066883572@qq.com>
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

Add the device tree binding for the VIEWE 7KF82 720x1280 Jadard
JD9365TX MIPI-DSI panel, and register the viewe vendor prefix.

Signed-off-by: Hefei <3066883572@qq.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/display/panel/viewe,7kf82.yaml   | 66 +++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  6 ++
 3 files changed, 74 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml b/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
new file mode 100644
index 0000000..2f5b170
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/viewe,7kf82.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: VIEWE 7.0" 720x1280 Jadard JD9365TX MIPI-DSI in-cell panel
+
+maintainers:
+  - Hefei <3066883572@qq.com>
+
+description: |
+  The VIEWE 7KF82 module is a 720x1280 RGB888 video-mode MIPI-DSI panel
+  based on Jadard JD9365TX. It uses two DSI data lanes and exposes in-cell
+  touch over I2C on the same FPC.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: viewe,7kf82
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: Panel VDD supply, usually 3.3V
+
+  iovcc-supply:
+    description: Panel IO voltage supply, usually 3.3V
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
+  - iovcc-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "viewe,7kf82";
+            reg = <0>;
+            vdd-supply = <&reg_vdd>;
+            iovcc-supply = <&reg_iovcc>;
+            backlight = <&viewe_bl>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&dsi_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06..b3014a6 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1859,6 +1859,8 @@ patternProperties:
     description: Vicor Corporation
   "^videostrong,.*":
     description: Videostrong Technology Co., Ltd.
+  "^viewe,.*":
+    description: VIEWE Technology Co., Ltd.
   "^virtio,.*":
     description: Virtual I/O Device Specification, developed by the OASIS consortium
   "^virtual,.*":
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb..b1a5568 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8821,6 +8821,12 @@ S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	drivers/gpu/drm/udl/
 
+DRM DRIVER FOR VIEWE JD9365TX MIPI-DSI PANEL
+M:	Hefei <3066883572@qq.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
+
 DRM DRIVER FOR VIRTUAL KERNEL MODESETTING (VKMS)
 M:	Louis Chauvet <louis.chauvet@bootlin.com>
 R:	Haneen Mohammed <hamohammed.sa@gmail.com>
-- 
2.55.0.windows.5

