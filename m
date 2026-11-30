Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7521C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=V6GP+r7Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D10DD10ED46;
	Mon, 30 Nov 2026 02:09:31 +0000 (UTC)
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A8B210ED46
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:09:19 +0000 (UTC)
Received: from Hawking.lan (hawking.lan [10.0.1.4])
 by www.nmnhosting.com (Postfix) with ESMTP id 81252411A9;
 Mon, 30 Nov 2026 13:09:11 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a; 
 t=1796004551;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/tTiEZsaW9la7fdacoLYsXt4fFiqcIpcQp1S9iWzFio=;
 b=V6GP+r7Zo8VfEGH5lPUahdr1ZEmFvAraNi/i8JdVLfWzSoRq3t1wl2wOom5J6uUtitezkn
 CgAQ9l+dNMkwRZFPZWFeZyKMwbMAQ+RM+j/SJSkI6uZuNiY8XUsXJkiXQWpt17GDjn4aYI
 9uBtUg93IUvnHA5XCyzfmG5DOu8XaC+6HpHKEvsXdN+YEwyUZCqm+zUZAoVNjQieopdeSj
 HOrYE++BcYtbUrlyFftbtfz+0qLUfbVl/JVIrfXv1bx1/BSHlU9MbRM3V+dRhqUZR05+0z
 t+ReD/SojYu3B0sjzsKVYpGdtlhtuaaWikIkJv/aMWLtSA7bTOV+CABPAdo1DA==
X-GPT-Reason: This is a legitimate technical communication regarding
 a software patch. The content matches the sender's identity
 (alastair@d-silva.org) and the personal mailbox (alastair@d-silva.org),
 featuring a standard Linux kernel-style patch format regarding
 device tree source (dts) for hardware components. No phishing
 indicators, marketing content, or suspicious links were found, and
 the message appears to be a personal/professional technical correspondence.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 10/13] arm64: dts: allwinner: sun60i-a733: Add DE3.5 and
 HDMI display pipeline
Date: Mon, 30 Nov 2026 13:07:55 +1100
Message-ID: <20261130020758.3593663-11-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PCK-600 power controller, system controller, DE3.5 planes and
mixer, TCON TOP1, TCON TV0, DW-HDMI 2.0, and HDMI PHY nodes for A733.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 186 ++++++++++++++++++
 1 file changed, 186 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index fe62d0e0b013..ba2e9790f578 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -3,7 +3,9 @@
 #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
 #include <dt-bindings/clock/allwinner,sun60i-a733-r-ccu.h>
 #include <dt-bindings/clock/sun6i-rtc.h>
+#include <dt-bindings/clock/sun8i-tcon-top.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/power/allwinner,sun60i-a733-pck-600.h>
 #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
 #include <dt-bindings/reset/allwinner,sun60i-a733-r-ccu.h>
 
@@ -109,6 +111,12 @@ cpu7: cpu@700 {
 		};
 	};
 
+	de: display-engine {
+		compatible = "allwinner,sun60i-a733-display-engine";
+		allwinner,pipelines = <&mixer0>;
+		status = "disabled";
+	};
+
 	hosc: clock-hosc {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
@@ -467,6 +475,14 @@ i2c12: i2c@251c000 {
 			status = "disabled";
 		};
 
+		syscon: syscon@3000000 {
+			compatible = "allwinner,sun60i-a733-system-control";
+			reg = <0x03000000 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+			ranges;
+		};
+
 		gic: interrupt-controller@3400000 {
 			compatible = "arm,gic-v3";
 			reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
@@ -546,6 +562,176 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		de35_planes: planes@5100000 {
+			compatible = "allwinner,sun60i-a733-de35-planes";
+			reg = <0x05100000 0x180000>;
+		};
+
+		mixer0: mixer@5280000 {
+			compatible = "allwinner,sun60i-a733-de35-mixer-0";
+			reg = <0x05280000 0x20000>, <0x05008000 0x200>;
+			reg-names = "display", "top";
+			clocks = <&ccu CLK_BUS_DE0>,
+				 <&ccu CLK_DE0>,
+				 <&ccu CLK_AHB_DE>,
+				 <&ccu CLK_MBUS_DESYS>;
+			clock-names = "bus", "mod", "ahb", "mbus";
+			resets = <&ccu RST_BUS_DE0>,
+				 <&ccu RST_BUS_DE_SYS>;
+			power-domains = <&pck600 PD_DE_SYS>;
+			allwinner,planes = <&de35_planes>;
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				mixer0_out: port@1 {
+					reg = <1>;
+
+					mixer0_out_tcon_top: endpoint {
+						remote-endpoint = <&tcon_top_mixer0_in_mixer0>;
+					};
+				};
+			};
+		};
+
+		tcon_top1: tcon-top@5510000 {
+			compatible = "allwinner,sun60i-a733-tcon-top";
+			reg = <0x05510000 0x1000>;
+			clocks = <&ccu CLK_BUS_DPSS_TOP1>,
+				 <&ccu CLK_HDMI_TV>,
+				 <&ccu CLK_AHB_VID_COUT1>;
+			clock-names = "bus", "tcon-tv0", "ahb";
+			clock-output-names = "tcon-top-tv0";
+			resets = <&ccu RST_BUS_DPSS_TOP1>,
+				 <&ccu RST_BUS_VIDEO_OUT1>;
+			power-domains = <&pck600 PD_VO1>;
+			#clock-cells = <1>;
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				tcon_top_mixer0_in: port@0 {
+					reg = <0>;
+
+					tcon_top_mixer0_in_mixer0: endpoint {
+						remote-endpoint = <&mixer0_out_tcon_top>;
+					};
+				};
+
+				tcon_top_mixer0_out: port@1 {
+					#address-cells = <1>;
+					#size-cells = <0>;
+					reg = <1>;
+
+					tcon_top_mixer0_out_tcon_tv0: endpoint@2 {
+						reg = <2>;
+						remote-endpoint = <&tcon_tv0_in_tcon_top>;
+					};
+				};
+
+				tcon_top_hdmi_in: port@4 {
+					reg = <4>;
+
+					tcon_top_hdmi_in_tcon_tv0: endpoint {
+						remote-endpoint = <&tcon_tv0_out_hdmi>;
+					};
+				};
+
+				tcon_top_hdmi_out: port@5 {
+					reg = <5>;
+
+					tcon_top_hdmi_out_hdmi: endpoint {
+						remote-endpoint = <&hdmi_in_tcon_top>;
+					};
+				};
+			};
+		};
+
+		hdmi: hdmi@5520000 {
+			compatible = "allwinner,sun60i-a733-dw-hdmi";
+			reg = <0x05520000 0x10000>;
+			reg-io-width = <1>;
+			interrupts = <GIC_SPI 61 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_HDMI_TV>,
+				 <&ccu CLK_HDMI_SFR>,
+				 <&tcon_top1 CLK_TCON_TOP_TV0>,
+				 <&ccu CLK_AHB_VID_COUT1>;
+			clock-names = "iahb", "isfr", "tmds", "ahb";
+			resets = <&ccu RST_BUS_HDMI_MAIN>,
+				 <&ccu RST_BUS_HDMI_SUB>,
+				 <&ccu RST_BUS_HDMI_HDCP>;
+			reset-names = "ctrl", "sub", "hdcp";
+			phys = <&hdmi_phy>;
+			phy-names = "phy";
+			power-domains = <&pck600 PD_VO1>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				hdmi_in: port@0 {
+					reg = <0>;
+
+					hdmi_in_tcon_top: endpoint {
+						remote-endpoint = <&tcon_top_hdmi_out_hdmi>;
+					};
+				};
+
+				hdmi_out: port@1 {
+					reg = <1>;
+				};
+			};
+		};
+
+		hdmi_phy: hdmi-phy@5600000 {
+			compatible = "allwinner,sun60i-a733-hdmi-phy";
+			reg = <0x05600000 0x1000>;
+			clocks = <&hosc>;
+			clock-names = "ref";
+			allwinner,rescal = <&syscon>;
+			power-domains = <&pck600 PD_VO1>;
+			#phy-cells = <0>;
+		};
+
+		tcon_tv0: lcd-controller@5730000 {
+			compatible = "allwinner,sun60i-a733-tcon-tv";
+			reg = <0x05730000 0x1000>;
+			interrupts = <GIC_SPI 57 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_TCON_TV0>,
+				 <&tcon_top1 CLK_TCON_TOP_TV0>;
+			clock-names = "ahb", "tcon-ch1";
+			resets = <&ccu RST_BUS_TCON_TV0>;
+			reset-names = "lcd";
+			power-domains = <&pck600 PD_VO1>;
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				tcon_tv0_in: port@0 {
+					reg = <0>;
+
+					tcon_tv0_in_tcon_top: endpoint {
+						remote-endpoint = <&tcon_top_mixer0_out_tcon_tv0>;
+					};
+				};
+
+				tcon_tv0_out: port@1 {
+					#address-cells = <1>;
+					#size-cells = <0>;
+					reg = <1>;
+
+					tcon_tv0_out_hdmi: endpoint@1 {
+						reg = <1>;
+						remote-endpoint = <&tcon_top_hdmi_in_tcon_tv0>;
+					};
+				};
+			};
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
-- 
2.53.0

