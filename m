Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE240606A338
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eFl23tOy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 623D910E537;
	Fri, 11 Dec 2026 03:24:46 +0000 (UTC)
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com
 [203.205.221.153])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA0AF10E0C9
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796959477; bh=MhIrOVuyUyQeQYzxBmN/yetf5IWCAPImPZCYC9iX1GM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=eFl23tOyAtO1wLj0W61MMaNKIwNpLeWivd5H5cokWlbNnf+dX1bZWJTCOpYR4N1ii
 yV57631nRkx721yNNnULnDP0zfccbEM4xF6hQweuosI0RpzZNVjj9oYg8k1OkBnAJ7
 jbdJmURLo98LqE9oK6Ja1gYPigEVbkjZ3zv8kGQ8=
Received: from HF ([183.15.201.1])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959472tnrfx8a9f
Message-ID: <tencent_5EA1FB93D66F246AD178C1479FD5E6771F06@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GT3mUgeh7b9/pANRH1Y0ekb42pfIUwjk/Ga4HOjULUX5XJNhGdM
 QDMjHq4Mxdc0i5qyED3Ajwwz9wrTGOKQ2ZdKYMHiY+LgEJ7anetqsjpk0TbjNWGsbRPDmujaq0hX
 q3dmVlQMcOiLhR0r0nnqd9pG/qumMufx08/jqsK6TB7jOgEYSvqzP/SEMVf6Z8qJAIN5l+XqJLZ6
 XroCdgUhaDM5Dg94bNr0UBs6/M+HoYMRLJzQr6CL3tySCh3wFrw10QgQO/7h6NsOANRE7OJLqjav
 zmwuKzNUUohaxa5fsTQ81Kqjr+LVdJxfG+O5NgLzcWicxt/xF6OO3+L3KBSfumqnpvtSuCyjAbC2
 8KpugTWVSyoILWk8/jJsp5fMUcrD/dGpbr74PfLuBtIsLY3d06EK9PdLCJA3qToBx2zqYdkDdAzu
 vxucujIax0ePX78qWoVnlwoW5ORHHyY9SOskb6Rwo/9GHEda8Vbk5sxcjEYxPSq0SKH1qCWKLdlR
 DuylF/gn8jsghjbKViuvjYt9zm7wAzGdVaFZTbRdV+KMJcpbiacFOiWI+lYz6DzOOPeqkJDHbOF/
 bD9kLiGYbr2xkBBsEmWfzgtgFiH2nlD+HVJ90i0mlIMy0o7vhmZes7zd6UwHxpGrWm8DXqhfAx9V
 wA9MOT2OHM7V2BIgdmYZrxHs0U6uklTxEcSjeI75NhTE2RXfPqQ2vKMj0S2+IRHh9Lzy1rhYaCQm
 9qkDG7LKt0xUxwjXlxxCSChvcm6Wfp6s4REN2veTPcf+O3DMyBKJ+D35UdnlJ/YQxLwKrY/iMeJp
 BUD0KFtRV/puDfNcFSbjVQkTLww2r9BhX3dUwIlvN/wSW6BiAVhgDCdBC/93AAI0IuYmItfXa+nq
 5hv96yh2jLQytWxsIJ4HEr0pi/QWmwB9KmrVfVowJhE8nxooFj3v8AxfoGkkfTzzl6UvuhViiXmm
 i0mzhY483DXObd9ON+nsPJtfgdK6ZSmSe3Fm4fT8B3UE3ywLBzomA063lu42w26/X1zZ/Gzm7xUi
 A7VN/+t8n0Fpccj3Wej/PMQKy9nWBysGS8ikP+eyVXn6VA7NTysyLERBrHg+z779z3nrUWeA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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
Subject: [PATCH v7 1/6] dt-bindings: display: add VIEWE 7KF82 JD9365TX panel
Date: Fri, 11 Dec 2026 11:24:26 +0800
X-OQ-MSGID: <20261211032431.586-1-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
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
---
 .../bindings/display/panel/viewe,7kf82.yaml   | 67 +++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  6 ++
 3 files changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml b/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
new file mode 100644
index 0000000..1ece390
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
@@ -0,0 +1,67 @@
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
+  - port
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

