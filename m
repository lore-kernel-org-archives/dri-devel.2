Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274B4606A6AC
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:46:12 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8634310F219;
	Thu, 31 Dec 2026 06:46:11 +0000 (UTC)
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 782AA10F238
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:45:59 +0000 (UTC)
X-QQ-mid: zesmtpip4t1798699511t601b6437
X-QQ-Originating-IP: NVvCIxiJKZHGAt+FagO23JUgywqPAobALX3+Pc37t40=
Received: from [192.168.30.32] ( [localhost]) by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 31 Dec 2026 14:45:08 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 101764300259043
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 14:44:33 +0800
Subject: [PATCH v2 4/5] arm64: dts: qcom: add Radxa DragonStation 6
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-b4-ps786-dts-v2-4-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
In-Reply-To: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=34141; i=sophon@radxa.com;
 h=from:subject:message-id; bh=1NDLTBrsJm26NDEKl4iWZDbtLdQnQDscy2VQJK1Xty8=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNmmP59onE63/mHZ8D8mYVZgaVCcS+cPFo88p1Re49pfs
 lsKm7d3lLIwiHExyIopsijEM8xlr8y99lSsVA9mDisTyBAGLk4BmIhQJCPDvsKuG8fCGKsT152p
 0khkT3/eGj3VXlOjrXHJ3tl3AiOYGP5nNgRMVRe4OitNs+/5zhOHPh2eHjxxyYPIK1M0g9zXi0j
 xAQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MjtcwOZJa0njYXUczeYD0/6CKn0kTfXCr+knN6Hwe6Bx4RB4nk07qKAc
 lSJUAUf9jK4c7Dm4lZKmnZsK8tOzwTd8l5JRxvo6Fudn4Y+iuI/t3lHCcnjLznoccdeNLvH
 tQ48BqVGZi6ihQffscuzV005un30zTTwZGg7H2qb6OhlJjt9cJQWAZusoxsbQzryIcKh1bm
 BQbA6GMZB7V8ahD+FYp5lYFwVSNsMKIyimJGiGiFE101u6dUnSeHFcDQFcNOxO3bqhne6Rt
 Cb3/8UY3IyrSA7ZV3ORfTbLlMZD/InFVawaLEXlBqvqlvaRNwOL0vRT+LHuzTAYBSNfIgyy
 iSApkY5brVrwWA1U99jhb6hrdlNwiTNDzM88035WnZXTybve/nMTQ8cAUGatIT6P+MZWAFX
 oKtQ+G1lZz2mucrG4KR+gtZP9oH7eA7HRbVZaKi1TEFbO5bBMg99g31wiLJxeFK+iCSyewC
 i/jXY3uV69i69/eUiALlqDgXTLUWlJDYg+vC1NjISO/mtbg1ClIibuCCaJmnHOQeLOGYaEA
 UxKmqpVGIE1mOJ3dAYxQvI92zJu+3iDTbhfywuqHzjWrFXn0epQv1k08ULwINBQrUiYm2UN
 eFo/zYyS4dzfbNNKzKFetzNc9x3ELkkw20ww10nIFR1KYGTNDVXQMBLoS7P8pq2lYSL98zi
 Lm5UsHyBE9PH7YPdkN4FVlHj5xBSSIs61wUTC1Mv775EFJ6vfJTcceWfGI7YtHK5fN8/o2v
 sceRgeNsuVSiNyWUPf6Pfbs1y6mqyLISYZ3aRXDqCeBFzy1fAZphTGGmGVjy02k76mSu9TG
 ROYnVScjCpIS0LPMg7OSRE/mtUtBVP0U2OiSaf1mnZFxWR0BaSFTQl9ZYpKZN2ZpeFBDfS3
 6SaYWcrwHexyfaq9dGJJ+xeSWhERqJyFthNMNylzRmIYZG5GccSRHyKVsFeNtxEbcp73Uju
 Dk2OhaB1MHHI28GoBOh+QEywJ1eieR4h7IiIk3NmqLpELrM5mIV8xLHHI3zIBEt0IJZE5zU
 o57OVX5DTJ3e/1iZ+jV88zjEiThWbjiFAJwIp5XDJ3MeRm45Xn
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Songjun Li <lisongjun@radxa.com>

The Radxa DragonStation 6 pairs the a carrier with the rCore-Q8280 module.
Two TC9563 PCIe switches provide four of the six M.2 M-key sockets.
The other two sockets connect directly to the SoC. Both switch modules
share a switched 3.3 V supply. Each module generates its own 0.9 V and
1.8 V rails.

Describe the PCIe topology, M.2 E-key socket, removable UFS module, USB
ports, DisplayPort outputs and DP-to-HDMI bridge. Include the carrier
EEPROM, RTC, fan controller, LEDs, button and beeper.

Keep the shared 1.8 V I/O supply for both Ethernet PHYs on. Keep
their core supplies on as well to avoid powering the I/O pins while
the cores are unpowered.

The USB 3 Type-A port connects directly to the multiport controller.
The USB 2 Type-A port and the E-key socket share a CH334 hub. Describe
both connectors so the USB core can identify the removable ports.

Signed-off-by: Songjun Li <lisongjun@radxa.com>
Co-developed-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Stephen Chen <stephen@radxa.com>
Co-developed-by: Xilin Wu <sophon@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 .../dts/qcom/sc8280xp-radxa-dragonstation-6.dts    | 1502 ++++++++++++++++++++
 2 files changed, 1504 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..4c9ed31e1d90 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -390,6 +390,8 @@ sc8280xp-microsoft-arcata-el2-dtbs	:= sc8280xp-microsoft-arcata.dtb sc8280xp-el2
 dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-arcata.dtb sc8280xp-microsoft-arcata-el2.dtb
 sc8280xp-microsoft-blackrock-el2-dtbs	:= sc8280xp-microsoft-blackrock.dtb sc8280xp-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-blackrock.dtb sc8280xp-microsoft-blackrock-el2.dtb
+sc8280xp-radxa-dragonstation-6-el2-dtbs	:= sc8280xp-radxa-dragonstation-6.dtb sc8280xp-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-radxa-dragonstation-6.dtb sc8280xp-radxa-dragonstation-6-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sda660-inforce-ifc6560.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-lenovo-tbx605f.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-motorola-ali.dtb
diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
new file mode 100644
index 000000000000..494886c72162
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-dragonstation-6.dts
@@ -0,0 +1,1502 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Radxa Computer (Shenzhen) Co., Ltd.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/leds/common.h>
+#include "sc8280xp-radxa-rcore-q8280.dtsi"
+
+/ {
+	model = "Radxa DragonStation 6";
+	compatible = "radxa,dragonstation-6", "radxa,rcore-q8280", "qcom,sc8280xp";
+	chassis-type = "embedded";
+
+	aliases {
+		i2c8 = &i2c8;
+		i2c9 = &i2c9;
+		i2c18 = &i2c18;
+		i2c21 = &i2c21;
+		serial1 = &uart2;
+	};
+
+	beeper {
+		compatible = "pwm-beeper";
+		pwms = <&beeper_pwm 0 500000 0>;
+		amp-supply = <&vcc_3v3>;
+		beeper-hz = <2000>;
+	};
+
+	/* USB1 */
+	connector-0 {
+		compatible = "usb-a-connector";
+		vbus-supply = <&vdd_usb3>;
+
+		port {
+			usb3_type_a: endpoint {
+				remote-endpoint = <&usb_2_port1>;
+			};
+		};
+	};
+
+	/* J8 */
+	connector-1 {
+		compatible = "usb-a-connector";
+		vbus-supply = <&vdd_usb2>;
+
+		port {
+			usb2_type_a: endpoint {
+				remote-endpoint = <&usb_hub_port1>;
+			};
+		};
+	};
+
+	gpio_keys: gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&user_button_default>;
+		pinctrl-names = "default";
+
+		user-button {
+			label = "User Button";
+			gpios = <&tlmm 114 GPIO_ACTIVE_LOW>;
+			linux,code = <KEY_PROG1>;
+			debounce-interval = <20>;
+		};
+	};
+
+	hdmi-bridge {
+		compatible = "chrontel,ch7218a";
+		vdd-supply = <&vcc_5v_s>;
+		pinctrl-0 = <&dp_hpd_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hdmi_bridge_dp_in: endpoint {
+					remote-endpoint = <&mdss0_dp2_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				hdmi_bridge_frl_out: endpoint {
+					remote-endpoint = <&hdmi_con>;
+				};
+			};
+		};
+	};
+
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con: endpoint {
+				remote-endpoint = <&hdmi_bridge_frl_out>;
+			};
+		};
+	};
+
+	leds {
+		pinctrl-0 = <&user_led>, <&carrier_led_default>;
+
+		led-1 {
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_STATUS;
+			function-enumerator = <2>;
+			gpios = <&tlmm 115 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "heartbeat";
+		};
+
+		led-2 {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_POWER;
+			gpios = <&tlmm 158 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "default-on";
+		};
+	};
+
+	/* J27 M-key */
+	nvme0-connector {
+		compatible = "pcie-m2-m-connector";
+		vpcie3v3-supply = <&vcc_nvme_3v3_duo2>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				nvme0_pcie_ep: endpoint {
+					remote-endpoint = <&pcie2b_ep>;
+				};
+			};
+		};
+	};
+
+	/* J28 M-key */
+	nvme1-connector {
+		compatible = "pcie-m2-m-connector";
+		vpcie3v3-supply = <&vcc_nvme_3v3_duo1>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				nvme1_pcie_ep: endpoint {
+					remote-endpoint = <&qps615_1_dsp1_ep>;
+				};
+			};
+		};
+	};
+
+	/* J29 M-key */
+	nvme2-connector {
+		compatible = "pcie-m2-m-connector";
+		vpcie3v3-supply = <&vcc_nvme_3v3_duo2>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				nvme2_pcie_ep: endpoint {
+					remote-endpoint = <&pcie3b_ep>;
+				};
+			};
+		};
+	};
+
+	/* J30 M-key */
+	nvme3-connector {
+		compatible = "pcie-m2-m-connector";
+		vpcie3v3-supply = <&vcc_nvme_3v3_duo1>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				nvme3_pcie_ep: endpoint {
+					remote-endpoint = <&qps615_2_dsp1_ep>;
+				};
+			};
+		};
+	};
+
+	/* J31 M-key */
+	nvme4-connector {
+		compatible = "pcie-m2-m-connector";
+		vpcie3v3-supply = <&vcc_nvme4_3v3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				nvme4_pcie_ep: endpoint {
+					remote-endpoint = <&qps615_2_dsp2_ep>;
+				};
+			};
+		};
+	};
+
+	/* J32 M-key */
+	nvme5-connector {
+		compatible = "pcie-m2-m-connector";
+		vpcie3v3-supply = <&vcc_nvme5_3v3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				nvme5_pcie_ep: endpoint {
+					remote-endpoint = <&qps615_1_dsp2_ep>;
+				};
+			};
+		};
+	};
+
+	pmic-glink {
+		compatible = "qcom,sc8280xp-pmic-glink", "qcom,pmic-glink";
+		#address-cells = <1>;
+		#size-cells = <0>;
+		orientation-gpios = <&tlmm 166 GPIO_ACTIVE_HIGH>,
+				    <&tlmm 49 GPIO_ACTIVE_HIGH>;
+
+		connector@0 {
+			compatible = "usb-c-connector";
+			reg = <0>;
+			power-role = "dual";
+			data-role = "dual";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					pmic_glink_con0_hs: endpoint {
+						remote-endpoint = <&usb_0_dwc3_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					pmic_glink_con0_ss: endpoint {
+						remote-endpoint = <&usb_0_qmpphy_out>;
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+
+					pmic_glink_con0_sbu: endpoint {
+						remote-endpoint = <&usb0_sbu_mux>;
+					};
+				};
+			};
+		};
+
+		connector@1 {
+			compatible = "usb-c-connector";
+			reg = <1>;
+			power-role = "dual";
+			data-role = "dual";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					pmic_glink_con1_hs: endpoint {
+						remote-endpoint = <&usb_1_dwc3_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					pmic_glink_con1_ss: endpoint {
+						remote-endpoint = <&usb_1_qmpphy_out>;
+					};
+				};
+
+				port@2 {
+					reg = <2>;
+
+					pmic_glink_con1_sbu: endpoint {
+						remote-endpoint = <&usb1_sbu_mux>;
+					};
+				};
+			};
+		};
+	};
+
+	beeper_pwm: pwm {
+		compatible = "pwm-gpio";
+		gpios = <&tlmm 174 GPIO_ACTIVE_HIGH>;
+		#pwm-cells = <3>;
+		pinctrl-0 = <&beeper_default>;
+		pinctrl-names = "default";
+	};
+
+	dc_in_19v: regulator-dc-in-19v {
+		compatible = "regulator-fixed";
+		regulator-name = "dc_in_19v";
+		regulator-min-microvolt = <19000000>;
+		regulator-max-microvolt = <19000000>;
+		regulator-always-on;
+	};
+
+	/* Both PHYs share the always-on 1.8 V I/O supply. */
+	phy0_dvdd_0v8: regulator-phy0-dvdd-0v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "phy0_dvdd_0v8";
+		regulator-min-microvolt = <800000>;
+		regulator-max-microvolt = <800000>;
+		vin-supply = <&vcc_3v3>;
+		gpio = <&tlmm 182 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		/* The enable input has a 1 ms RC filter */
+		startup-delay-us = <3000>;
+		pinctrl-0 = <&phy0_dvdd_en>;
+		pinctrl-names = "default";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	phy1_dvdd_0v8: regulator-phy1-dvdd-0v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "phy1_dvdd_0v8";
+		regulator-min-microvolt = <800000>;
+		regulator-max-microvolt = <800000>;
+		vin-supply = <&vcc_3v3>;
+		gpio = <&tlmm 181 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		/* The enable input has a 1 ms RC filter */
+		startup-delay-us = <3000>;
+		pinctrl-0 = <&phy1_dvdd_en>;
+		pinctrl-names = "default";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	qps615_1_vcc_1v8: regulator-qps615-1-vcc-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "qps615_1_vcc_1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vcc_qps615_3v3>;
+	};
+
+	qps615_1_vdd_0p9: regulator-qps615-1-vdd-0p9 {
+		compatible = "regulator-fixed";
+		regulator-name = "qps615_1_vdd_0p9";
+		regulator-min-microvolt = <900000>;
+		regulator-max-microvolt = <900000>;
+		vin-supply = <&vcc_qps615_3v3>;
+	};
+
+	qps615_2_vcc_1v8: regulator-qps615-2-vcc-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "qps615_2_vcc_1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vcc_qps615_3v3>;
+	};
+
+	qps615_2_vdd_0p9: regulator-qps615-2-vdd-0p9 {
+		compatible = "regulator-fixed";
+		regulator-name = "qps615_2_vdd_0p9";
+		regulator-min-microvolt = <900000>;
+		regulator-max-microvolt = <900000>;
+		vin-supply = <&vcc_qps615_3v3>;
+	};
+
+	/* I/O supply for both Ethernet PHYs. */
+	vcc_1v8: regulator-vcc-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vcc_1v8a>;
+		gpio = <&tlmm 161 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <50000>;
+		pinctrl-0 = <&vcc_1v8_reg_en>;
+		pinctrl-names = "default";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vcc_1v8a: regulator-vcc-1v8a {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_1v8a";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		gpio = <&pmc8280c_gpios 4 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		startup-delay-us = <1000>;
+		pinctrl-0 = <&eth_phy_pwr_en>;
+		pinctrl-names = "default";
+	};
+
+	vcc_3v3: regulator-vcc-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+
+	vcc_3v3_ekey: regulator-vcc-3v3-ekey {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_3v3_ekey";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&pmr735a_gpios 1 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <3000>;
+		pinctrl-0 = <&hastings_reg_en>;
+		pinctrl-names = "default";
+		regulator-boot-on;
+	};
+
+	vcc_5v_s: regulator-vcc-5v-s {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_5v_s";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 159 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <250000>;
+		off-on-delay-us = <150000>;
+		pinctrl-0 = <&vcc_5v_s_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vcc_12v: regulator-vcc-12v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_12v";
+		regulator-min-microvolt = <12000000>;
+		regulator-max-microvolt = <12000000>;
+		regulator-always-on;
+		vin-supply = <&dc_in_19v>;
+	};
+
+	vcc_nvme4_3v3: regulator-vcc-nvme4-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_nvme4_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&tlmm 201 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <3000>;
+		pinctrl-0 = <&nvme4_reg_en>;
+		pinctrl-names = "default";
+		regulator-boot-on;
+		vin-supply = <&vcc_3v3>;
+	};
+
+	vcc_nvme5_3v3: regulator-vcc-nvme5-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_nvme5_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&tlmm 135 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <3000>;
+		pinctrl-0 = <&nvme5_reg_en>;
+		pinctrl-names = "default";
+		regulator-boot-on;
+		vin-supply = <&vcc_3v3>;
+	};
+
+	vcc_nvme_3v3_duo1: regulator-vcc-nvme-3v3-duo1 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_nvme_3v3_duo1";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&tlmm 213 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <3000>;
+		pinctrl-0 = <&nvme1_reg_en>;
+		pinctrl-names = "default";
+		vin-supply = <&dc_in_19v>;
+	};
+
+	vcc_nvme_3v3_duo2: regulator-vcc-nvme-3v3-duo2 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_nvme_3v3_duo2";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&tlmm 212 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <3000>;
+		pinctrl-0 = <&nvme2_reg_en>;
+		pinctrl-names = "default";
+		vin-supply = <&dc_in_19v>;
+	};
+
+	/*
+	 * Load switch U5 feeding both QPS615 modules. Each module derives
+	 * its 0.9 V core and then its 1.8 V I/O rail from this supply, so
+	 * the delay also covers their ramps.
+	 */
+	vcc_qps615_3v3: regulator-vcc-qps615-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_qps615_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&tlmm 202 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <10000>;
+		pinctrl-0 = <&qps615_3v3_en>;
+		pinctrl-names = "default";
+		vin-supply = <&vcc_3v3>;
+		regulator-boot-on;
+	};
+
+	/* This regulator is part of the removable UFS module on J17. */
+	vcc_ufs: regulator-vcc-ufs {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_ufs";
+		regulator-min-microvolt = <2480000>;
+		regulator-max-microvolt = <2480000>;
+		vin-supply = <&vreg_l7d>;
+	};
+
+	vdd_usb2: regulator-vdd-usb2 {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_usb2";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&pmc8280c_gpios 5 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <700>;
+		pinctrl-0 = <&usb2_reg_en>;
+		pinctrl-names = "default";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd_usb3: regulator-vdd-usb3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_usb3";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&pmc8280c_gpios 6 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <700>;
+		pinctrl-0 = <&usb3_reg_en>;
+		pinctrl-names = "default";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	/* Enabled whenever its input is, the enable GPIO is not fitted */
+	vdd12: regulator-vdd12 {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd12";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		vin-supply = <&vcc_5v_s>;
+	};
+
+	usb0-sbu-mux {
+		compatible = "pericom,pi3usb102", "gpio-sbu-mux";
+		enable-gpios = <&tlmm 101 GPIO_ACTIVE_LOW>;
+		select-gpios = <&tlmm 164 GPIO_ACTIVE_HIGH>;
+		pinctrl-0 = <&usb0_sbu_default>;
+		pinctrl-names = "default";
+		mode-switch;
+		orientation-switch;
+
+		port {
+			usb0_sbu_mux: endpoint {
+				remote-endpoint = <&pmic_glink_con0_sbu>;
+			};
+		};
+	};
+
+	usb1-sbu-mux {
+		compatible = "pericom,pi3usb102", "gpio-sbu-mux";
+		enable-gpios = <&tlmm 48 GPIO_ACTIVE_LOW>;
+		select-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+		pinctrl-0 = <&usb1_sbu_default>;
+		pinctrl-names = "default";
+		mode-switch;
+		orientation-switch;
+
+		port {
+			usb1_sbu_mux: endpoint {
+				remote-endpoint = <&pmic_glink_con1_sbu>;
+			};
+		};
+	};
+
+	wlan-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vcc_3v3_ekey>;
+		vpcie1v8-supply = <&vreg_s10b>;
+		w-disable1-gpios = <&tlmm 134 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 133 GPIO_ACTIVE_LOW>;
+		uart-wake-gpios = <&tlmm 130 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&wcn_wlan_bt_en>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/* PCIe interface for Wi-Fi */
+			port@0 {
+				reg = <0>;
+
+				wlan_pcie_ep: endpoint {
+					remote-endpoint = <&pcie4_ep>;
+				};
+			};
+
+			/* USB interface for BT */
+			port@2 {
+				reg = <2>;
+
+				wlan_usb_ep: endpoint {
+					remote-endpoint = <&usb_hub_m2_ep>;
+				};
+			};
+
+			/* UART interface for BT */
+			port@3 {
+				reg = <3>;
+
+				wlan_uart_ep: endpoint {
+					remote-endpoint = <&uart2_ep>;
+				};
+			};
+		};
+	};
+};
+
+/* U14 QPS615 Module PCIe Switch */
+&i2c8 {
+	pinctrl-0 = <&qup_i2c8_data_clk>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&i2c9 {
+	pinctrl-0 = <&qup_i2c9_data_clk>;
+	pinctrl-names = "default";
+	status = "okay";
+
+	eeprom@50 {
+		compatible = "belling,bl24c16f", "atmel,24c16";
+		reg = <0x50>;
+		pagesize = <16>;
+		vcc-supply = <&vreg_s10b>;
+		wp-gpios = <&tlmm 65 GPIO_ACTIVE_LOW>;
+		read-only;
+	};
+
+	rtc@68 {
+		compatible = "st,m41t11";
+		reg = <0x68>;
+	};
+};
+
+&i2c18 {
+	pinctrl-0 = <&qup_i2c18_data_clk>;
+	pinctrl-names = "default";
+	status = "okay";
+
+	emc2303: fan-controller@2c {
+		compatible = "microchip,emc2303", "microchip,emc2305";
+		reg = <0x2c>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		#pwm-cells = <3>;
+
+		cpu_fan: fan@0 {
+			reg = <0>;
+			pwms = <&emc2303 26000 0 1>;
+			#cooling-cells = <2>;
+		};
+
+		ssd_fan: fan@1 {
+			reg = <1>;
+			pwms = <&emc2303 26000 0 1>;
+			#cooling-cells = <2>;
+		};
+
+		ssd_fan2: fan@2 {
+			reg = <2>;
+			pwms = <&emc2303 26000 0 1>;
+			#cooling-cells = <2>;
+		};
+	};
+};
+
+/* U13 QPS615 Module PCIe Switch */
+&i2c21 {
+	pinctrl-0 = <&qup_i2c21_data_clk>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&mdss0 {
+	status = "okay";
+};
+
+&mdss0_dp0 {
+	sound-name-prefix = "DisplayPort0";
+	status = "okay";
+};
+
+&mdss0_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&usb_0_qmpphy_dp_in>;
+};
+
+&mdss0_dp1 {
+	sound-name-prefix = "DisplayPort1";
+	status = "okay";
+};
+
+&mdss0_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&usb_1_qmpphy_dp_in>;
+};
+
+&mdss0_dp2 {
+	sound-name-prefix = "DisplayPort2";
+	status = "okay";
+};
+
+&mdss0_dp2_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&hdmi_bridge_dp_in>;
+};
+
+&mdss0_dp2_phy {
+	status = "okay";
+};
+
+/* U14 QPS615 Module */
+&pcie2a {
+	num-lanes = <2>;
+	pinctrl-0 = <&pcie2a_default>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&pcie2a_phy {
+	status = "okay";
+};
+
+&pcie2a_port0 {
+	reset-gpios = <&tlmm 143 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 145 GPIO_ACTIVE_LOW>;
+
+	pcie@0,0 {
+		compatible = "pci1179,0623";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+		#address-cells = <3>;
+		#size-cells = <2>;
+		device_type = "pci";
+		ranges;
+		bus-range = <0x2 0xff>;
+		/*
+		 * The Ethernet RX FIFOs overflow while this link exits L1.1/L1.2
+		 * unless the link partner honors PAUSE frames.
+		 */
+		aspm-no-l1ss;
+		vddc-supply = <&qps615_2_vdd_0p9>;
+		vdd18-supply = <&qps615_2_vcc_1v8>;
+		vdd09-supply = <&qps615_2_vdd_0p9>;
+		vddio1-supply = <&qps615_2_vcc_1v8>;
+		vddio2-supply = <&qps615_2_vcc_1v8>;
+		vddio18-supply = <&qps615_2_vcc_1v8>;
+		i2c-parent = <&i2c8 0x77>;
+		resx-gpios = <&tlmm 131 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&tc9563_2_resx_n>;
+		pinctrl-names = "default";
+
+		pcie@1,0 {
+			compatible = "pciclass,0604";
+			reg = <0x20800 0x0 0x0 0x0 0x0>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges;
+			bus-range = <0x3 0xff>;
+			status = "okay";
+
+			port {
+				qps615_2_dsp1_ep: endpoint {
+					remote-endpoint = <&nvme3_pcie_ep>;
+				};
+			};
+		};
+
+		pcie@2,0 {
+			compatible = "pciclass,0604";
+			reg = <0x21000 0x0 0x0 0x0 0x0>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges;
+			bus-range = <0x4 0xff>;
+			status = "okay";
+
+			port {
+				qps615_2_dsp2_ep: endpoint {
+					remote-endpoint = <&nvme4_pcie_ep>;
+				};
+			};
+		};
+	};
+};
+
+/* J27 M-KEY */
+&pcie2b {
+	pinctrl-0 = <&pcie2b_default>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&pcie2b_phy {
+	status = "okay";
+};
+
+&pcie2b_port0 {
+	compatible = "pciclass,0604";
+	reset-gpios = <&tlmm 147 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
+
+	port {
+		pcie2b_ep: endpoint {
+			remote-endpoint = <&nvme0_pcie_ep>;
+		};
+	};
+};
+
+/* U13 QPS615 Module */
+&pcie3a {
+	num-lanes = <2>;
+	pinctrl-0 = <&pcie3a_default>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&pcie3a_phy {
+	status = "okay";
+};
+
+&pcie3a_port0 {
+	reset-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
+
+	pcie@0,0 {
+		compatible = "pci1179,0623";
+		reg = <0x10000 0x0 0x0 0x0 0x0>;
+		#address-cells = <3>;
+		#size-cells = <2>;
+		device_type = "pci";
+		ranges;
+		bus-range = <0x2 0xff>;
+		/*
+		 * The Ethernet RX FIFOs overflow while this link exits L1.1/L1.2
+		 * unless the link partner honors PAUSE frames.
+		 */
+		aspm-no-l1ss;
+		vddc-supply = <&qps615_1_vdd_0p9>;
+		vdd18-supply = <&qps615_1_vcc_1v8>;
+		vdd09-supply = <&qps615_1_vdd_0p9>;
+		vddio1-supply = <&qps615_1_vcc_1v8>;
+		vddio2-supply = <&qps615_1_vcc_1v8>;
+		vddio18-supply = <&qps615_1_vcc_1v8>;
+		i2c-parent = <&i2c21 0x77>;
+		resx-gpios = <&tlmm 108 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&tc9563_resx_n>;
+		pinctrl-names = "default";
+
+		pcie@1,0 {
+			compatible = "pciclass,0604";
+			reg = <0x20800 0x0 0x0 0x0 0x0>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges;
+			bus-range = <0x3 0xff>;
+			status = "okay";
+
+			port {
+				qps615_1_dsp1_ep: endpoint {
+					remote-endpoint = <&nvme1_pcie_ep>;
+				};
+			};
+		};
+
+		pcie@2,0 {
+			compatible = "pciclass,0604";
+			reg = <0x21000 0x0 0x0 0x0 0x0>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges;
+			bus-range = <0x4 0xff>;
+			status = "okay";
+
+			port {
+				qps615_1_dsp2_ep: endpoint {
+					remote-endpoint = <&nvme5_pcie_ep>;
+				};
+			};
+		};
+	};
+};
+
+/* J29 M-KEY */
+&pcie3b {
+	pinctrl-0 = <&pcie3b_default>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&pcie3b_phy {
+	status = "okay";
+};
+
+&pcie3b_port0 {
+	compatible = "pciclass,0604";
+	reset-gpios = <&tlmm 153 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 149 GPIO_ACTIVE_LOW>;
+
+	port {
+		pcie3b_ep: endpoint {
+			remote-endpoint = <&nvme2_pcie_ep>;
+		};
+	};
+};
+
+/* J18 E-KEY */
+&pcie4 {
+	pinctrl-0 = <&pcie4_default>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&pcie4_phy {
+	status = "okay";
+};
+
+&pcie4_port0 {
+	compatible = "pciclass,0604";
+	reset-gpios = <&tlmm 141 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 139 GPIO_ACTIVE_LOW>;
+
+	port {
+		pcie4_ep: endpoint {
+			remote-endpoint = <&wlan_pcie_ep>;
+		};
+	};
+};
+
+&pmc8280c_gpios {
+	eth_phy_pwr_en: eth-phy-pwr-en-state {
+		pins = "gpio4";
+		function = "normal";
+	};
+
+	usb2_reg_en: usb2-reg-en-state {
+		pins = "gpio5";
+		function = "normal";
+	};
+
+	usb3_reg_en: usb3-reg-en-state {
+		pins = "gpio6";
+		function = "normal";
+	};
+};
+
+&pmr735a_gpios {
+	hastings_reg_en: hastings-reg-en-state {
+		pins = "gpio1";
+		function = "normal";
+	};
+};
+
+&qup_i2c8_data_clk {
+	drive-strength = <2>;
+	bias-disable;
+};
+
+&qup_i2c9_data_clk {
+	drive-strength = <2>;
+	bias-disable;
+};
+
+&qup_i2c18_data_clk {
+	drive-strength = <2>;
+	bias-disable;
+};
+
+&qup_i2c21_data_clk {
+	drive-strength = <2>;
+	bias-disable;
+};
+
+&sound {
+	compatible = "qcom,sc8280xp-sndcard";
+	model = "SC8280XP-Radxa-DragonStation-6";
+
+	dp0-dai-link {
+		link-name = "DP0 Playback";
+
+		codec {
+			sound-dai = <&mdss0_dp0>;
+		};
+
+		cpu {
+			sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+		};
+
+		platform {
+			sound-dai = <&q6apm>;
+		};
+	};
+
+	dp1-dai-link {
+		link-name = "DP1 Playback";
+
+		codec {
+			sound-dai = <&mdss0_dp1>;
+		};
+
+		cpu {
+			sound-dai = <&q6apmbedai DISPLAY_PORT_RX_1>;
+		};
+
+		platform {
+			sound-dai = <&q6apm>;
+		};
+	};
+
+	dp2-dai-link {
+		link-name = "DP2 Playback";
+
+		codec {
+			sound-dai = <&mdss0_dp2>;
+		};
+
+		cpu {
+			sound-dai = <&q6apmbedai DISPLAY_PORT_RX_2>;
+		};
+
+		platform {
+			sound-dai = <&q6apm>;
+		};
+	};
+};
+
+&tlmm {
+	beeper_default: beeper-default-state {
+		pins = "gpio174";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	carrier_led_default: carrier-led-default-state {
+		pins = "gpio115", "gpio158";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	dp_hpd_default: dp-hpd-default-state {
+		pins = "gpio2";
+		function = "edp_hot";
+		bias-disable;
+	};
+
+	nvme1_reg_en: nvme1-reg-en-state {
+		pins = "gpio213";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	nvme2_reg_en: nvme2-reg-en-state {
+		pins = "gpio212";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	nvme4_reg_en: nvme4-reg-en-state {
+		pins = "gpio201";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	nvme5_reg_en: nvme5-reg-en-state {
+		pins = "gpio135";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	pcie2a_default: pcie2a-default-state {
+		clkreq-n-pins {
+			pins = "gpio142";
+			function = "pcie2a_clkreq";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio143";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio145";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	pcie2b_default: pcie2b-default-state {
+		clkreq-n-pins {
+			pins = "gpio144";
+			function = "pcie2b_clkreq";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio147";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio146";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	pcie3a_default: pcie3a-default-state {
+		clkreq-n-pins {
+			pins = "gpio150";
+			function = "pcie3a_clkreq";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio151";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio148";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	pcie3b_default: pcie3b-default-state {
+		clkreq-n-pins {
+			pins = "gpio152";
+			function = "pcie3b_clkreq";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio153";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		wake-n-pins {
+			pins = "gpio149";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	pcie4_default: pcie4-default-state {
+		clkreq-n-pins {
+			pins = "gpio140";
+			function = "pcie4_clkreq";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio141";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio139";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	phy0_dvdd_en: phy0-dvdd-en-state {
+		pins = "gpio182";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	phy1_dvdd_en: phy1-dvdd-en-state {
+		pins = "gpio181";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	qps615_3v3_en: qps615-3v3-en-state {
+		pins = "gpio202";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	tc9563_2_resx_n: tc9563-2-resx-state {
+		pins = "gpio131";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	tc9563_resx_n: tc9563-resx-state {
+		pins = "gpio108";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	usb0_sbu_default: usb0-sbu-state {
+		oe-n-pins {
+			pins = "gpio101";
+			function = "gpio";
+			bias-disable;
+			drive-strength = <16>;
+			output-high;
+		};
+
+		sel-pins {
+			pins = "gpio164";
+			function = "gpio";
+			bias-disable;
+			drive-strength = <16>;
+		};
+	};
+
+	usb1_sbu_default: usb1-sbu-state {
+		oe-n-pins {
+			pins = "gpio48";
+			function = "gpio";
+			bias-disable;
+			drive-strength = <16>;
+			output-high;
+		};
+
+		sel-pins {
+			pins = "gpio47";
+			function = "gpio";
+			bias-disable;
+			drive-strength = <16>;
+		};
+	};
+
+	user_button_default: user-button-default-state {
+		pins = "gpio114";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	vcc_1v8_reg_en: vcc-1v8-reg-en-state {
+		pins = "gpio161";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	vcc_5v_s_reg_en: vcc-5v-s-reg-en-state {
+		pins = "gpio159";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	wcn_wlan_bt_en: wcn-wlan-en-state {
+		pins = "gpio133", "gpio134";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};
+
+/* E-key Bluetooth */
+&uart2 {
+	pinctrl-0 = <&qup_uart2_default>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+	status = "okay";
+
+	port {
+		uart2_ep: endpoint {
+			remote-endpoint = <&wlan_uart_ep>;
+		};
+	};
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 228 GPIO_ACTIVE_LOW>;
+	vcc-supply = <&vcc_ufs>;
+	vcc-max-microamp = <1100000>;
+	vccq-supply = <&vreg_l3d>;
+	vccq-max-microamp = <1200000>;
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	status = "okay";
+};
+
+&usb_0 {
+	status = "okay";
+};
+
+&usb_0_dwc3_hs {
+	remote-endpoint = <&pmic_glink_con0_hs>;
+};
+
+&usb_0_hsphy {
+	status = "okay";
+};
+
+&usb_0_qmpphy {
+	mode-switch;
+	orientation-switch;
+	status = "okay";
+};
+
+&usb_0_qmpphy_dp_in {
+	remote-endpoint = <&mdss0_dp0_out>;
+};
+
+&usb_0_qmpphy_out {
+	remote-endpoint = <&pmic_glink_con0_ss>;
+};
+
+&usb_1 {
+	status = "okay";
+};
+
+&usb_1_dwc3_hs {
+	remote-endpoint = <&pmic_glink_con1_hs>;
+};
+
+&usb_1_hsphy {
+	status = "okay";
+};
+
+&usb_1_qmpphy {
+	mode-switch;
+	orientation-switch;
+	status = "okay";
+};
+
+&usb_1_qmpphy_dp_in {
+	remote-endpoint = <&mdss0_dp1_out>;
+};
+
+&usb_1_qmpphy_out {
+	remote-endpoint = <&pmic_glink_con1_ss>;
+};
+
+&usb_2 {
+	status = "okay";
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	hub@3 {
+		compatible = "usb1a86,8091";
+		reg = <3>;
+		v5-supply = <&vdd_usb2>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@1 {
+				reg = <1>;
+
+				usb_hub_port1: endpoint {
+					remote-endpoint = <&usb2_type_a>;
+				};
+			};
+
+			port@2 {
+				reg = <2>;
+
+				usb_hub_m2_ep: endpoint {
+					remote-endpoint = <&wlan_usb_ep>;
+				};
+			};
+		};
+	};
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@1 {
+			reg = <1>;
+
+			usb_2_port1: endpoint {
+				remote-endpoint = <&usb3_type_a>;
+			};
+		};
+	};
+};
+
+&usb_2_hsphy0 {
+	status = "okay";
+};
+
+&usb_2_hsphy1 {
+	status = "okay";
+};
+
+&usb_2_hsphy2 {
+	status = "okay";
+};
+
+&usb_2_hsphy3 {
+	status = "okay";
+};
+
+&usb_2_qmpphy0 {
+	status = "okay";
+};
+
+&usb_2_qmpphy1 {
+	status = "okay";
+};

-- 
2.56.1

