Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333A6606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:00 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD8C110F8C1;
	Mon, 14 Dec 2026 17:24:56 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6511A10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:41 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd813865a0so782835e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156280; x=1797761080;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qMDpnnqRF+ht50YxV22f3zS0QiOXejjSt22GQIJcDZA=;
 b=YX5jKA4GMadhzJ3Jt3vVVBSzvbY1jElNM+840kY73M/9KeAliKB7M3FvM3VgFBBlvf
 IHePCPdXsDVdIFMPR3tQ5VWaS2Zb/sqCyb5MjAWoGwXaomh5tk5lVxAHTJzZ0nHsZTgk
 GrsprWyxt/D6vg1X2LgM27As/lgoFQYfNyFZGj9s/SNVaErbGDEHuWX0JXu0CsikeRsU
 jFeCI3NcTArwOO06xvOFPl/9bjzfKuEsLS3bjvAeI6de4KY0d/uRDbQfrKVLoG3a6ev0
 TZiw1+rkewDeIcDczwafYccjPDha/KEoXX0mg8llas8ntIcB/wkNzZq8gijLbsWkkeug
 rTPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFCcq/KheDyT5rycqlGOKmZi45p1Sgu78hHdbVkOiOKlmwySYxiVcTxxc4Ry05OVwkOdkuXUHivIE8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8weSIxal75gFekFEfBofUIjsMbzF0w63LDIexS/CD+HMobYg+7
 46OhZiPzpwQU1Dsf7f6ECA+i1pul+D4Xbkn+it2XfpidYI3UqOtlQOVs
X-Gm-Gg: AZFdTZdjL1hmrBqi3eKlP8/1tnanNE5xPRXLBcsoXqeLz/LqDryyStNj2sQfmFnsCcA
 zud/xmsc9Yw3N8Mpk0gqASplnXIrgoyawrKHIvplvI66EjkfpCJzVmBZkTLZgcavq1HdiDKemH2
 RhtcpohUsZcBcm8HE+qI8Cs0MnIXJLEVlsNkL6RUImLcZOgjz+JGktewViqV383MbMdkN4kaRZ9
 D8T9xJ76mbH1BT2mKHwMwnESQy+3gIcUSp8fBd6F4JpUk/ejAFI7H2L4bdBoAQnvwOeizsK9rp0
 Z2wo4EzS5QHRwotZWxzb3Oafl3iSbWECeR118GiNylBSyhYOqbhbXZuZATW8nc8LDfUrNHi9xVa
 X3wYnSgl6h6GTKFfnqwqiK3SgRtro/wyv6dfYo+qkhAKvDqvRKTtq0R+szIV4T5Dsjv0Sgmt6q1
 5jSBjLOtOIEnp+VSopPakeTMLOWnfGt9QirdRWNef1FTAgiVebhSU2q9Ut3024Jh61hnsJQHbbf
 +kY2GA8nVGZtfPROFejy5Icm216U1aQ7hXSuHUYERk12aRgh6+lSPJxHrMxsL2jTZo0fJx7VPQj
 qoMYM+CEnn6g/NFqefpxAynqpYwd2rEFR/8RR5PKNFTvCBmiPZ2ttFb/fhmg1fY7GNRFABE7pnJ
 xJaKp7UGuM+ij2+eO1qutO4H7cPVUVav4tFDFD70VasShFQ==
X-Received: by 2002:a05:600c:8b21:b0:4bb:6f41:39be with SMTP id
 5b1f17b1804b1-4bc3688acf9mr63675855e9.15.1797156279743; 
 Sun, 13 Dec 2026 02:04:39 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:39 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 13/22] dt-bindings: display: amlogic: add the T7 VPU and
 HDMI TX
Date: Sun, 13 Dec 2026 10:04:12 +0000
Message-ID: <20261213100421.907799-14-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The display of the Amlogic T7 has no binding. The existing
amlogic,meson-vpu binding does not fit: the T7 HDMI transmitter is not
the Synopsys one of the G12A, and the clocks, power domains and encoder
routing differ.

Document the VPU and the HDMI transmitter in one node. The transmitter
has its own register blocks, so it could instead be a separate node
linked by a graph port; this is still open.

The secure firmware selects the video encoder that feeds the
transmitter, so the node has a phandle to the secure monitor. The VPU
secure bit is in the system controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/display/amlogic,t7-vpu-hdmi.yaml | 179 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 180 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml

diff --git a/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml b/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
new file mode 100644
index 000000000000..748614e7fa2a
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
@@ -0,0 +1,179 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/amlogic,t7-vpu-hdmi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 Video Processing Unit and HDMI transmitter
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The display path of the Amlogic T7 (A311D2) SoC. The Video Processing
+  Unit (VPU) reads the OSD planes from memory, blends them and sends the
+  picture through the ENCP video encoder to the HDMI transmitter. The
+  secure firmware selects the video encoder that feeds the HDMI
+  transmitter.
+
+properties:
+  compatible:
+    const: amlogic,t7-vpu-hdmi
+
+  reg:
+    items:
+      - description: VPU registers
+      - description: HDMI transmitter top registers
+      - description: HDMI transmitter core registers
+
+  reg-names:
+    items:
+      - const: vpu
+      - const: hdmitx_top
+      - const: hdmitx_cor
+
+  interrupts:
+    items:
+      - description: ENCP vsync
+      - description: HDMI transmitter hot plug
+
+  interrupt-names:
+    items:
+      - const: vsync
+      - const: hpd
+
+  clocks:
+    items:
+      - description: VPU interrupt bus clock
+      - description: HDMI transmitter APB clock
+      - description: HDMI PLL, five times the pixel clock
+      - description: VPU clock
+      - description: VPU APB bus clock
+      - description: HDMI transmitter system clock
+      - description: HDMI transmitter PRIF clock
+      - description: HDMI transmitter 200 MHz clock
+      - description: HDMI transmitter audio clock
+      - description: video clock, the pixel clock
+      - description: ENCP video encoder clock
+      - description: ENCL video encoder clock, which drives the encoder timing
+      - description: HDMI transmitter pixel clock
+      - description: HDMI transmitter front end clock
+      - description: HDMI transmitter PNX clock
+
+  clock-names:
+    items:
+      - const: vpu_intr
+      - const: hdmitx_apb
+      - const: hdmi_pll
+      - const: vpu
+      - const: vapb
+      - const: hdmitx_sys
+      - const: hdmitx_prif
+      - const: hdmitx_200m
+      - const: hdmitx_aud
+      - const: vclk
+      - const: cts_encp
+      - const: cts_encl
+      - const: hdmi_tx
+      - const: hdmi_tx_fe
+      - const: hdmi_tx_pnx
+
+  power-domains:
+    items:
+      - description: VPU and HDMI power domain
+      - description: video input clock domain 1
+      - description: video input clock domain 2
+
+  power-domain-names:
+    items:
+      - const: vpu
+      - const: vi_clk1
+      - const: vi_clk2
+
+  phys:
+    maxItems: 1
+
+  amlogic,secure-monitor:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Secure monitor that selects the video encoder of the HDMI
+      transmitter.
+
+  amlogic,sysctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      System controller, which holds the secure enable of the VPU video
+      encoders.
+
+  "#sound-dai-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - phys
+  - amlogic,secure-monitor
+  - amlogic,sysctrl
+
+allOf:
+  - $ref: /schemas/sound/dai-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/clock/amlogic,t7-pll-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        display@ff000000 {
+            compatible = "amlogic,t7-vpu-hdmi";
+            reg = <0x0 0xff000000 0x0 0x40000>,
+                  <0x0 0xfe300000 0x0 0x100>,
+                  <0x0 0xfe380000 0x0 0x1000>;
+            reg-names = "vpu", "hdmitx_top", "hdmitx_cor";
+            interrupts = <GIC_SPI 197 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+            interrupt-names = "vsync", "hpd";
+            clocks = <&clkc_periphs CLKID_SYS_VPU_INTR>,
+                     <&clkc_periphs CLKID_SYS_HDMITX_APB>,
+                     <&hdmi CLKID_HDMI_PLL>,
+                     <&clkc_periphs CLKID_VPU>,
+                     <&clkc_periphs CLKID_VAPB>,
+                     <&clkc_periphs CLKID_HDMITX_SYS>,
+                     <&clkc_periphs CLKID_HDMITX_PRIF>,
+                     <&clkc_periphs CLKID_HDMITX_200M>,
+                     <&clkc_periphs CLKID_HDMITX_AUD>,
+                     <&clkc_periphs CLKID_VCLK>,
+                     <&clkc_periphs CLKID_CTS_ENCP>,
+                     <&clkc_periphs CLKID_CTS_ENCL>,
+                     <&clkc_periphs CLKID_HDMITX_PIXEL>,
+                     <&clkc_periphs CLKID_HDMITX_FE>,
+                     <&clkc_periphs CLKID_HDMITX_PNX>;
+            clock-names = "vpu_intr", "hdmitx_apb", "hdmi_pll", "vpu",
+                          "vapb", "hdmitx_sys", "hdmitx_prif",
+                          "hdmitx_200m", "hdmitx_aud", "vclk",
+                          "cts_encp", "cts_encl", "hdmi_tx",
+                          "hdmi_tx_fe", "hdmi_tx_pnx";
+            power-domains = <&pwrc PWRC_T7_VPU_HDMI_ID>,
+                            <&pwrc PWRC_T7_VI_CLK1_ID>,
+                            <&pwrc PWRC_T7_VI_CLK2_ID>;
+            power-domain-names = "vpu", "vi_clk1", "vi_clk2";
+            phys = <&hdmi_tx_phy>;
+            amlogic,secure-monitor = <&sm>;
+            amlogic,sysctrl = <&sysctrl>;
+            #sound-dai-cells = <0>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..2e1279dc9eaf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9086,6 +9086,7 @@ W:	http://linux-meson.com/
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
 F:	Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+F:	Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
 F:	Documentation/gpu/meson.rst
 F:	drivers/gpu/drm/ci/xfails/meson*
 F:	drivers/gpu/drm/meson/
-- 
2.56.1

