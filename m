Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759EC606A337
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWxzahdh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B91BE11388A;
	Fri, 18 Dec 2026 16:26:34 +0000 (UTC)
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com
 [209.85.208.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F30C711385A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:26:07 +0000 (UTC)
Received: by mail-lj1-f179.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so21054971fa.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797611166; x=1798215966; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
 b=fWxzahdhCK/BPIoh2nXVkoqw8Ij/9BGt7qiCZiXsV6ruZYxQT6z+IG3zs8trS9FH5z
 vKgXwx9mr5gDclLbvKxQGQh0MFeDiWEEiE+Eda1VYq9ogXnaHynYKCqCmZLhMqInf7xn
 SAxnrjewSP6QZkRhbseREAgqC3YqJqm5yJcVLXu433P5lo2KwWcrHdSyiO2AgoCM7gB9
 FZHlrPVpB0wXpmvxGx3JZY/xPtGXqtpTPo8jAc9RofEEuIubO/wv6W8zJM8+tF0ethdb
 70FQkN6U0FzBYqIPttKqJvUpNhiZ9jP4k7rno8gKonx8mHWY5NDwIjk3eXiZkMDODq4p
 RglA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611166; x=1798215966;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UaknXzyRgWK9mSUoAF9j+HngEq6GFjVjxP7KzIammDQ=;
 b=gsIejJC9yqF2XujS9c50ouyAvMtBFmzkHXwt/FU3vBOxlwBUWRTQi9VqcQ4vJoRg8v
 V9Px6/KzRH/dFQUu7kERbueVZrPvZthZSbfNlrRHRl423+bemEypWwkaaSXXaQvAWoXE
 dtDl21+48JDVBK8YQZ985Piee40EzZfYt7cp3Io7B4IeN1Xc2DXJ22ElYYevEjIz6HPe
 AlJGNr28F8t3qEURRmyuRk2RIjNjFg0ZQ81TGEt9q05dIJO2+J3icTNOadz2N3UNEL6Z
 C0ju/Ca7y38FaVO8jgQN4oMqjB++vyKqO/qp386N5P0a0Lg4KEgg4GI1Td4KIrkghz5y
 ckYw==
X-Gm-Message-State: AB4q+uFwEX8h5v3jTGuftiginMKQmTZ0oIgBE4/rsE8TycwBy65BF4Fy
 AQ+Q8Tbt4nDSSzJsH0Ki2J5ejAXcYyBOg691tRlCbzbaOLxjjylBtxcU
X-Gm-Gg: AZFdTZcsYOZFcomRQ3Vo0t3nIBosugZAnrG09/wST+GkWO4lhHMHAV+qeNlMof8C+n+
 TITwebupYwdRwZajlLh4HYPMvO/bEGdmeyv4sUDkfkUHKdUnepd0TQPlwB13GLHfk9srCgRpizT
 +XJxH3qZE0ydaMPRCgJKyufsXSoVuYR+tcYBjhtTEFP5/VDeL3gxP6Tc6wzQ0mOUANm1cO25F0p
 EdJGGK04E90WvHPb1eYNBF48oRH8YfotSRX1OBD1Ui9mxF0nyARsZQ/lzYdd0FWvIEpdL8yVrmK
 VS1vfzX/jEbZACPpyOWRfEaFbIEZTgfh8EXdXdl8mTwFS5xSUd+kymqEknzYFuHhGCZZlhQDT/m
 L6viIx83FajHXKgH7BKofMavKAtOu392C8VkrO5bIGC3i4rfBDGNJ+8mAYlPinTBLIWhDIhuaGq
 kseGHTm4LnePqlphz9rqghyLjDzlWBafUavXKeibcXlNZtBrT2/RQvF504dl6W7n8f7BanCGeBX
 4x4G/SQuY5y0sEYJVqqlBAMI6EGyWh+QtHseW0Agr4DxqoloTHvjqCJktUKjVop/52e+WbaN3cn
 CYOYJuCd2c6rTyLfCAAR3k4/gEC277cvjThPibHmx/5hnJ4Kl22nNNQLgp1YmyPGfGmG43zGC2g
 S5MqUJMKikg4eQHCFqueAx/BgBQLlsuU=
X-Received: by 2002:a05:651c:3135:b0:3ac:a2b0:ac56 with SMTP id
 38308e7fff4ca-3bcdf897114mr8122541fa.29.1797611166042; 
 Fri, 18 Dec 2026 08:26:06 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.26.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:26:05 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v12 12/13] dt-bindings: display: tegra: Document 8-bit CPU
 parallel interface
Date: Fri, 18 Dec 2026 18:25:06 +0200
Message-ID: <20261218162507.144870-13-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Document 8-bit CPU parallel MIPI DBI Type B interface provided by
Tegra20/30 SoCs display controller.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../display/tegra/nvidia,tegra20-dbi.yaml     | 97 +++++++++++++++++++
 .../display/tegra/nvidia,tegra20-dc.yaml      | 15 +++
 2 files changed, 112 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
new file mode 100644
index 0000000000000..e657c9eb3b744
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nvidia Tegra Display Controller based MIPI DBI Type B interface
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+description: The display controller in Tegra20/30 SoCs features an
+  8-bit SPI interface that closely resembles the MIPI DBI Type B
+  protocol and is referred to as '8-bit CPU'. Each display controller
+  provides two such interfaces, which can be used to send MIPI DCS
+  commands to initialize and control the panel while image data is
+  transmitted via 16/18/24-line RGB.
+
+properties:
+  nvidia,interface:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Number of DBI interface used, 0 - primary, 1 - secondary. If
+      property is not set, primary will be used.
+    enum: [ 0, 1 ]
+
+  panel:
+    type: object
+    description: Node of supported panel driven by the bridge.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for RGB input.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video port for DBI output (panel or connector).
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - panel
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dbi {
+        nvidia,interface = <0>;
+
+        panel {
+            compatible = "hit,tx10d07vm0baa";
+
+            reset-gpios = <&gpio 175 GPIO_ACTIVE_LOW>;
+
+            avci-supply = <&vcc_2v8_lcd>;
+            iovcc-supply = <&iovcc_1v8_lcd>;
+
+            backlight = <&backlight>;
+
+            port {
+                panel_input: endpoint {
+                    remote-endpoint = <&bridge_output>;
+                };
+            };
+        };
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    remote-endpoint = <&dpi_output>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                bridge_output: endpoint {
+                    remote-endpoint = <&panel_input>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index 77ed36ae881f8..f0609624e2fd9 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -76,6 +76,9 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     description: A list of phandles of outputs that this display controller can drive.
 
+  dbi:
+    $ref: /schemas/display/tegra/nvidia,tegra20-dbi.yaml#
+
   rgb:
     description: Each display controller node has a child node that represents the
       RGB output associated with the controller.
@@ -170,6 +173,18 @@ allOf:
             - const: wind
             - const: wint
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nvidia,tegra114-dc
+              - nvidia,tegra124-dc
+              - nvidia,tegra210-dc
+    then:
+      properties:
+        dbi: false
+
 additionalProperties: false
 
 required:
-- 
2.53.0

