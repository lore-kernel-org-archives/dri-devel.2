Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11CB606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:50 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CC3E10F8A0;
	Mon, 14 Dec 2026 17:24:50 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E7CA10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:45 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so20174815e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156284; x=1797761084;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YsRtQP+gXT+3SXvEQN11gh8z5rDJX+E4ocFeG4wumrQ=;
 b=ccLnSZVm8/dN9+KSHEqh06DiwcFvmD0Zd1078NKPvGwdVET6hEAZEk4krjOly3xLw7
 RiRFqdSFGJ1+RTb31R+tTj4KpUY0jv9rnsC+UbCxzIbhbWKcu03af0y6TX+5N2Ut8Goh
 KtXPCpFjiy4g2PTFJ0Q6ZZqgNUoVo5R4hC6uJ/yo604AKLj+1xo7JGx7hJfqqgduEhyk
 PgQX5+Pl978rWPham38xhoEQPDSao4kiBcwSKizsIV2Df3eGhb0dE7Z2SVBVByamOAZo
 GTObRcGUzI9d1EpUWGnergaFD3heXb/kgQCX8HWIpW0LXoqse4YnbBpKS7W0GOC5qnog
 TW8w==
X-Forwarded-Encrypted: i=1;
 AL+hErERVq2zn1I+PlUWp37tHM8ViNzLl8Enq6xLauaSXCRin6/5HIBwrzGsc0X/TIJQWr3XALncE3kSQe4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+x8iHwZwB56zErH56Jwky4KnqUdzUCRo+CayALpieJ9+DmH0FG
 HMqlJPeqTUKjm1UzLkzIjey4RjV21MUh8EwyA7jnZwn5kRWfP3bPaagb
X-Gm-Gg: AZFdTZeIlN6iSB3QFY4BinEe29JhitypemVT/+0D4VZ24w7RT8mZcHGdy087RDV+jpu
 NdkkG+qpy4i7kXcSD0KjrBuyffEgrv3jtfJbx+LIp/ygsOCCPCiSTenTD3J8i1jZR/NCwz6XvJZ
 pVhmHXP4Kjn8kp8ZteQfxlGYYQ91Yzem0hxpvuL9VbKmAS6YRjLAGBraOd4p7WJ1cxb8LXwlUOU
 Z2FPJW8OThcCOnzpcVlI4j5X+FOjbEOFA504Zm6VqSEquiKzNadbgWB1rpJO/OO+9Uwa3fjAmKb
 IdAam7kxsoOUFoXM2t5l9uk134m3LIlOTxUeRczcVfLRYDxbW92+HhHDgAJAQAKukr+7Od8SkgF
 zcbx5WB5x+zk6cSNkhdf79niKO3VbzcUW4l2655L1uXeWnwujG8JlTLYPQoL+J4hi527cszpJZ8
 8QhQ5SKaBw+2/a8cstEZ0Qb+DHTxT+rZCHqW90gIonULn/kyrWt5clqTS8R8w5dAS4XdA1G5jqY
 dfuc+VMR3FxkidkWaL2EB3ykg4XLp8Bf8Dyy4t9rykGG+wS1vzZXgxfACiHp9k3IoBkTewC8I5C
 NRykgUr2Q2nORB6p+PxfDKucgveKsof4dEllbsZaGhwqyVccDA/5PY4SibfO0CzM+zXVOvPBft9
 8Czu7fM0zrD+KnRVXZU8vZ+E5LQ==
X-Received: by 2002:a05:600c:3b83:b0:4a1:f377:5c68 with SMTP id
 5b1f17b1804b1-4bc368bb60amr58684475e9.34.1797156283927; 
 Sun, 13 Dec 2026 02:04:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:43 -0800 (PST)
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
Subject: [RFC PATCH 17/22] arm64: dts: amlogic: t7: add the VPU and HDMI TX
Date: Sun, 13 Dec 2026 10:04:16 +0000
Message-ID: <20261213100421.907799-18-tanure@linux.com>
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

Describe the T7 display: the VPU and HDMI TX node with its registers,
clocks, power domains, vsync and hot plug interrupts, and DDC and HPD
pins; the HDMI TX PHY; and the system and power controllers. The
display reaches the VPU secure bit through the system controller, and
the power domain driver switches the HDMI TX memories through the
power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 141 ++++++++++++++++++++
 1 file changed, 141 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index bdc519a49aa2..43c4a2f5ab94 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -210,6 +210,7 @@ sm: secure-monitor {
 		pwrc: power-controller {
 			compatible = "amlogic,t7-pwrc";
 			#power-domain-cells = <1>;
+			amlogic,pwrctrl = <&pwrctrl>;
 		};
 	};
 
@@ -337,6 +338,17 @@ gpio: bank@4000 {
 					gpio-ranges = <&periphs_pinctrl 0 0 157>;
 				};
 
+				hdmitx_ddc_pins: hdmitx-ddc {
+					mux {
+						groups = "hdmitx_sda_w13",
+							 "hdmitx_sck_w14",
+							 "hdmitx_hpd_in";
+						function = "hdmitx";
+						bias-disable;
+						drive-strength-microamp = <4000>;
+					};
+				};
+
 				emmc_ctrl_pins: emmc-ctrl {
 					mux-0 {
 						groups = "emmc_cmd";
@@ -687,6 +699,12 @@ hdmi: clock-controller@81c0 {
 				#clock-cells = <1>;
 			};
 
+			hdmi_tx_phy: phy@8200 {
+				compatible = "amlogic,t7-hdmi-tx-phy";
+				reg = <0x0 0x8200 0x0 0x18>;
+				#phy-cells = <0>;
+			};
+
 			mclk: clock-controller@8300 {
 				compatible = "amlogic,t7-mclk-pll";
 				reg = <0x0 0x8300 0x0 0x18>;
@@ -697,6 +715,16 @@ mclk: clock-controller@8300 {
 				#clock-cells = <1>;
 			};
 
+			pwrctrl: system-controller@c000 {
+				compatible = "amlogic,t7-pwrctrl", "syscon";
+				reg = <0x0 0xc000 0x0 0x100>;
+			};
+
+			sysctrl: system-controller@10000 {
+				compatible = "amlogic,t7-sysctrl", "syscon";
+				reg = <0x0 0x10000 0x0 0x220>;
+			};
+
 			sec_ao: ao-secure@10220 {
 				compatible = "amlogic,t7-ao-secure",
 					     "amlogic,meson-gx-ao-secure",
@@ -894,6 +922,119 @@ hevc_tsensor: temperature-sensor@9a000 {
 				amlogic,secure-monitor = <&sm 5>;
 			};
 		};
+
+		vpu_hdmi: display@ff000000 {
+			compatible = "amlogic,t7-vpu-hdmi";
+			reg = <0x0 0xff000000 0x0 0x40000>,
+			      <0x0 0xfe300000 0x0 0x100>,
+			      <0x0 0xfe380000 0x0 0x1000>;
+			reg-names = "vpu", "hdmitx_top", "hdmitx_cor";
+			interrupts = <GIC_SPI 197 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "vsync", "hpd";
+			clocks = <&clkc_periphs CLKID_SYS_VPU_INTR>,
+				 <&clkc_periphs CLKID_SYS_HDMITX_APB>,
+				 <&hdmi CLKID_HDMI_PLL>,
+				 <&clkc_periphs CLKID_VPU>,
+				 <&clkc_periphs CLKID_VAPB>,
+				 <&clkc_periphs CLKID_HDMITX_SYS>,
+				 <&clkc_periphs CLKID_HDMITX_PRIF>,
+				 <&clkc_periphs CLKID_HDMITX_200M>,
+				 <&clkc_periphs CLKID_HDMITX_AUD>,
+				 <&clkc_periphs CLKID_VCLK>,
+				 <&clkc_periphs CLKID_CTS_ENCP>,
+				 <&clkc_periphs CLKID_CTS_ENCL>,
+				 <&clkc_periphs CLKID_HDMITX_PIXEL>,
+				 <&clkc_periphs CLKID_HDMITX_FE>,
+				 <&clkc_periphs CLKID_HDMITX_PNX>;
+			clock-names = "vpu_intr", "hdmitx_apb", "hdmi_pll", "vpu",
+				      "vapb", "hdmitx_sys", "hdmitx_prif",
+				      "hdmitx_200m", "hdmitx_aud", "vclk",
+				      "cts_encp", "cts_encl", "hdmi_tx",
+				      "hdmi_tx_fe", "hdmi_tx_pnx";
+			assigned-clocks = <&clkc_periphs CLKID_VPU_0_SEL>,
+					  <&clkc_periphs CLKID_VPU_0>,
+					  <&clkc_periphs CLKID_VPU>,
+					  <&clkc_periphs CLKID_VAPB_0_SEL>,
+					  <&clkc_periphs CLKID_VAPB_0>,
+					  <&clkc_periphs CLKID_VAPB>,
+					  <&clkc_periphs CLKID_HDMITX_SYS_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_SYS>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF>,
+					  <&clkc_periphs CLKID_HDMITX_200M_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_200M>,
+					  <&clkc_periphs CLKID_HDMITX_AUD_SEL>,
+					  <&clkc_periphs CLKID_HDMI_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VCLK_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCP_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_FE_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCL_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_PNX_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PIXEL_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_FE_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PNX_SEL>;
+			assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV3>,
+						 <0>,
+						 <&clkc_periphs CLKID_VPU_0>,
+						 <&scmi_clk CLKID_FCLK_DIV4>,
+						 <0>,
+						 <&clkc_periphs CLKID_VAPB_0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV3>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL_DIV>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL>,
+						 <&clkc_periphs CLKID_VID_PLL_SEL>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_HDMI_TX>,
+						 <&clkc_periphs CLKID_HDMI_TX_FE>,
+						 <&clkc_periphs CLKID_HDMI_TX_PNX>;
+			assigned-clock-rates = <0>,
+					       <666666667>,
+					       <0>,
+					       <0>,
+					       <250000000>,
+					       <0>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>;
+			power-domains = <&pwrc PWRC_T7_VPU_HDMI_ID>,
+					<&pwrc PWRC_T7_VI_CLK1_ID>,
+					<&pwrc PWRC_T7_VI_CLK2_ID>;
+			power-domain-names = "vpu", "vi_clk1", "vi_clk2";
+			phys = <&hdmi_tx_phy>;
+			amlogic,secure-monitor = <&sm>;
+			amlogic,sysctrl = <&sysctrl>;
+			pinctrl-0 = <&hdmitx_ddc_pins>;
+			pinctrl-names = "default";
+			status = "disabled";
+		};
 	};
 
 	thermal-zones {
-- 
2.56.1

