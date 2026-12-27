Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA61E606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcIu93rY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C75D910E5B6;
	Sun, 27 Dec 2026 17:52:33 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC94C10E00E
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:55:06 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38abd922fc3so6998944eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798376106; x=1798980906; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TIqCT5nWqeexRztNe9dE6MvoV5CAfnY1MufZIPOZPAg=;
 b=xcIu93rYRK8usZXwyyVOkT1NXsDcNLgWsQYnyxCR8vd4SqtCq1tp8/QwQoQhhd1nFb
 8HZxNc9N7EVxAuPWAhWHPXTNdbjnKPTdlGyzygrgxylWooDlsXPpIa86Hk2XrGynJSud
 a88R2Ee697d6pyJ9OHxW9Pkb9japEx7wuooAjNODlpFe+qU27kYI0BcyRAMdbfQW6szu
 FxeaAQ6d/wJVyZIT61kRoDRPUEsd+hVm5SCBelj6cW/PHz2dVjBk6bFpjDa2IUN/7MZ7
 C+24MJcv2xu3jXga59lBugCaYGyPC49200YOzUSjjpztQsuL6wX30KS8/TJ6Ex3RrSsW
 jOQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798376106; x=1798980906;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TIqCT5nWqeexRztNe9dE6MvoV5CAfnY1MufZIPOZPAg=;
 b=0uItpikhsAKUSsRYy42oDD2FHzkTDiw7daJJvCPX4ayfOXzYPlqWu2U1/jRVGCcF3k
 XhwoiMGosqU4E59f5aYbHthLH9CCFwRxrd3P6KLGUHoGrbl+pmjO98pTB+iL7gt0EcNy
 2T91AkSP5FVNEn9rMRsaCO6t80atJO+5yIXbNtaFyzG4J9E3n8gT4xrhKvgyN0n0GSVV
 kQu0vIoxRltBi2H8XQUBvtQiA/mUZIaLSlyyzc3V6nSijL6HrhGi87uRQAVvyQfawNbI
 jbYFFzlNRFTZKx4w+65/E+HmRgE+ezJbvUU98X3IYx0i+a+Y/fHsR0hH+2h/P2MFef5K
 4U7A==
X-Forwarded-Encrypted: i=1;
 AL+hErENfzOUmLGl+H2eqo9B+BoFrw7MUdqKUKie0ab741be647QcTrPVGSzRkz0hy8beuGFI97gqBCSb+g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHwkMI+VMSb6eiylEq3J8Hx2C89y0wGGB+se0QcNgXIHf1DAkhn
 LgdeTT4gj6S57Z8WWJ+hdb7BexR+flOueTtCYTC7rmnrz9dVQAB0rPsa
X-Gm-Gg: AZFdTZf0kNKtR3WutfIwwG/uOcyesY80syLLHaS2WOyOEFiQ+vGwoldUVbBiBrBJGhp
 W3tADADkxQmNtrVUxZUQEBFaPT6aoXSuzqtvZkKW+TgDlgFhglIKlv7N6ePfLuYbMxOF1OA6+qw
 ZbbZn7chyvEbuMK+yGY83qRH76FfjyjgJ2rh4wLsjIk87S48zkP0fO2fzsVdCS7HgGUrDBPkMYK
 3IwEn9XuolZKazOyZ0f0v8oAlgqv41GsTmeBL0y0wAjB/VCkbtSjuOq2H4TT/Gdt73AQaGn9hX8
 scVQvlrKb+pADYJNTieHcwFdDK+PQFj2g32yI8vs07x8W3Iaj+jaRgXpNTSau/GwMia2iUQ/qIs
 4zG7uBj+gYp+HXqfX8yYgNE24IocWgZO9s+lZoCNTS9FskEEAMZPo+v4TyL8pUBeb4ZrS4QSbO0
 u/tYIiFA4xN68dBNUOgi90acHrbdrF90rYhr5ByQmX3Io0Xka36ZvGMbkIk35I3WRTTAPkTrfd5
 mh/UVJG63HQKvSH/mk+kY+ij5ajSHMjfdyXsHrcSutLHECS1kjWN1YuS78pDC2jbF2ndytdKx9C
 djF+ypGvFY54Air7172lYPdNPaykrYZXwHVLKVEcxEQBsxjGGoSLZH0MQsRHBH3T+zLiMjRFVHu
 kkbDrKo/b5/0bvFYQBJ9i6s3vw2713zAQUmng71Yvodn1yVTfloc4qgYqJTBGyuFCUa8WizX1dB
 1rqMqGSF1jFbY=
X-Received: by 2002:a05:693c:23c9:b0:38d:74:dba3 with SMTP id
 5a478bee46e88-38d0074dde9mr24889099eec.14.1798376105870; 
 Sun, 27 Dec 2026 04:55:05 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 04:55:05 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Douglas Anderson <dianders@chromium.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] arm64: dts: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:32 +0530
Message-ID: <20261227125433.396-5-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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

Add HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the Snapdragon
X2 Elite X2E84100 (Mahua) SoC.

Supported:
- keyboard, touchpad and touchscreen (I2C HID) and the lid switch
- the eDP OLED panel with DP AUX backlight
- the Adreno GPU
- the ADSP and CDSP, battery, AC and USB-C charging over PMIC GLink
- both USB-C ports, the USB-A port and the camera
- NVMe and Wi-Fi on PCIe
- the speakers and the two microphones

DisplayPort over USB-C is described, but needs the Glymur DP PHY series
at runtime. This device tree builds without it.

The lid switch has no wakeup-event-action, unlike on other laptops: with
it, this one woke itself from s2idle after one or two seconds with the
lid open. HP's ACPI tables also declare both edges.

The board values come from the laptop's ACPI tables and Windows drivers.
LDO2_F is set to the 0.936 V that the ACPI power tables vote for all of
its consumers.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts   | 609 ++++++++++++++++++
 2 files changed, 610 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615..f63ca565101 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -87,6 +87,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-ifp-mezzanine.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-sa8255p-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-vicharak-axon-pro.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= mahua-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= mahua-hp-omnibook-5-bf1xxx.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= mahua-qcb.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= maili-mtp.dtb
diff --git a/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts b/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts
new file mode 100644
index 00000000000..cd178bdd918
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts
@@ -0,0 +1,609 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Rahul Pon <theflyingrahul@gmail.com>
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+
+#include "mahua.dtsi"
+
+/ {
+	model = "HP OmniBook 5 Laptop 16-bf1xxx";
+	compatible = "hp,omnibook-5-16-bf1xxx", "qcom,mahua";
+
+	chassis-type = "laptop";
+
+	aliases {
+		i2c0 = &i2c0;
+		i2c4 = &i2c4;
+		i2c8 = &i2c8;
+	};
+
+	clocks {
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+
+		xo_board: xo-board {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		pinctrl-0 = <&hall_int_n_default>;
+		pinctrl-names = "default";
+
+		switch-lid {
+			label = "lid";
+			gpios = <&tlmm 92 GPIO_ACTIVE_LOW>;
+			linux,input-type = <EV_SW>;
+			linux,code = <SW_LID>;
+			wakeup-source;
+		};
+	};
+
+	pmic-glink {
+		compatible = "qcom,glymur-pmic-glink",
+			     "qcom,pmic-glink";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Left side, next to the hinge */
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
+					pmic_glink_hs_in: endpoint {
+						remote-endpoint = <&usb_0_dwc3_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					pmic_glink_ss_in: endpoint {
+						remote-endpoint = <&usb_0_qmpphy_out>;
+					};
+				};
+			};
+		};
+
+		/* Left side, away from the hinge */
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
+					pmic_glink_hs_in1: endpoint {
+						remote-endpoint = <&usb_1_dwc3_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					pmic_glink_ss_in1: endpoint {
+						remote-endpoint = <&usb_1_qmpphy_out>;
+					};
+				};
+			};
+		};
+	};
+
+	vreg_edp: regulator-edp {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_EDP_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 70 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&edp_pwr_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+	};
+
+	sound: sound {
+		compatible = "qcom,glymur-sndcard";
+		model = "MAHUA-HP-OmniBook-5-16-bf1xxx";
+		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
+				"SpkrRight IN", "WSA WSA_SPK2 OUT",
+				"VA DMIC0", "vdd-micb",
+				"VA DMIC1", "vdd-micb";
+
+		wsa-dai-link {
+			link-name = "WSA Playback";
+
+			cpu {
+				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
+			};
+
+			codec {
+				sound-dai = <&spkr_left>, <&spkr_right>,
+					    <&swr0 0>, <&lpass_wsamacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+
+		va-dai-link {
+			link-name = "VA Capture";
+
+			cpu {
+				sound-dai = <&q6apmbedai VA_CODEC_DMA_TX_0>;
+			};
+
+			codec {
+				sound-dai = <&lpass_vamacro 0>;
+			};
+
+			platform {
+				sound-dai = <&q6apm>;
+			};
+		};
+	};
+};
+
+&{/firmware/scmi} {
+	/* The CPUCP firmware does not raise the completion interrupt */
+	arm,no-completion-irq;
+};
+
+&i2c0 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	keyboard@3a {
+		compatible = "hid-over-i2c";
+		reg = <0x3a>;
+
+		hid-descr-addr = <0x1>;
+		interrupts-extended = <&tlmm 67 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&kybd_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
+&i2c4 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchpad@15 {
+		compatible = "hid-over-i2c";
+		reg = <0x15>;
+
+		hid-descr-addr = <0x1>;
+		interrupts-extended = <&tlmm 3 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&tpad_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
+&i2c8 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchscreen@10 {
+		compatible = "hid-over-i2c";
+		reg = <0x10>;
+
+		hid-descr-addr = <0x1>;
+		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&ts_default>;
+		pinctrl-names = "default";
+	};
+};
+
+&lpass_vamacro {
+	pinctrl-0 = <&dmic01_default>;
+	pinctrl-names = "default";
+	qcom,dmic-sample-rate = <4800000>;
+};
+
+&mdss {
+	status = "okay";
+};
+
+&mdss_dp0 {
+	status = "okay";
+};
+
+&mdss_dp0_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
+&mdss_dp1 {
+	status = "okay";
+};
+
+&mdss_dp1_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
+&mdss_dp3 {
+	/delete-property/ #sound-dai-cells;
+
+	pinctrl-0 = <&edp0_hpd_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	aux-bus {
+		panel {
+			compatible = "samsung,atna60kj02", "samsung,atna33xc20";
+			enable-gpios = <&tlmm 18 GPIO_ACTIVE_HIGH>;
+			power-supply = <&vreg_edp>;
+
+			pinctrl-0 = <&edp_bl_en>;
+			pinctrl-names = "default";
+
+			port {
+				edp_panel_in: endpoint {
+					remote-endpoint = <&mdss_dp3_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dp3_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+
+	remote-endpoint = <&edp_panel_in>;
+};
+
+&mdss_dp3_phy {
+	status = "okay";
+};
+
+/* Wi-Fi */
+&pcie4 {
+	pinctrl-0 = <&pcie4_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie4_phy {
+	status = "okay";
+};
+
+&pcie4_port0 {
+	reset-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
+};
+
+/* NVMe */
+&pcie5 {
+	pinctrl-0 = <&pcie5_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie5_phy {
+	status = "okay";
+};
+
+&pcie5_port0 {
+	reset-gpios = <&tlmm 152 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 154 GPIO_ACTIVE_LOW>;
+};
+
+&pmk8850_rtc {
+	qcom,no-alarm;
+};
+
+/* HP drives the touchscreen bus at 4 mA (PEP, \_SB.I2C9) */
+&qup_i2c8_data_clk {
+	drive-strength = <4>;
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/glymur/hp/omnibook-5-16-bf1xxx/qcadsp8480.mbn",
+			"qcom/glymur/hp/omnibook-5-16-bf1xxx/adsp_dtbs.elf";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/glymur/hp/omnibook-5-16-bf1xxx/qccdsp8480.mbn",
+			"qcom/glymur/hp/omnibook-5-16-bf1xxx/cdsp_dtbs.elf";
+
+	status = "okay";
+};
+
+&swr0 {
+	status = "okay";
+
+	/* WSA8845 */
+	spkr_left: speaker@0,0 {
+		compatible = "sdw20217020400";
+		reg = <0 0>;
+		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrLeft";
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		qcom,port-mapping = <1 2 3 7 12 14>;
+	};
+
+	/* WSA8845 */
+	spkr_right: speaker@0,1 {
+		compatible = "sdw20217020400";
+		reg = <0 1>;
+		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
+		#sound-dai-cells = <0>;
+		sound-name-prefix = "SpkrRight";
+		vdd-1p8-supply = <&vreg_l15b0>;
+		vdd-io-supply = <&vreg_l18b0>;
+		qcom,port-mapping = <4 5 6 7 13 15>;
+	};
+};
+
+&tlmm {
+	gpio-reserved-ranges = <4 4>,	/* EC, secure I3C */
+			       <10 2>,	/* OOB UART */
+			       <27 1>,	/* TZ trigger on the ThinkPad T14s */
+			       <44 4>,	/* TPM, security SPI */
+			       <65 1>,	/* EC reset */
+			       <90 2>,	/* TPM on the Zenbooks */
+			       <139 1>;	/* TZ trigger on the ThinkPad T14s */
+
+	tpad_default: tpad-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	edp_bl_en: edp-bl-en-state {
+		pins = "gpio18";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	ts_default: ts-default-state {
+		pins = "gpio51";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	kybd_default: kybd-default-state {
+		pins = "gpio67";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	edp_pwr_en: edp-pwr-en-state {
+		pins = "gpio70";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
+	hall_int_n_default: hall-int-n-state {
+		pins = "gpio92";
+		function = "gpio";
+		bias-disable;
+	};
+
+	edp0_hpd_default: edp0-hpd-default-state {
+		pins = "gpio119";
+		function = "edp0_hot";
+		bias-disable;
+	};
+
+	pcie4_default: pcie4-default-state {
+		clkreq-n-pins {
+			pins = "gpio147";
+			function = "pcie4_clk_req_n";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio146";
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
+	pcie5_default: pcie5-default-state {
+		clkreq-n-pins {
+			pins = "gpio153";
+			function = "pcie5_clk_req_n";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio152";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wake-n-pins {
+			pins = "gpio154";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+};
+
+&uart21 {
+	status = "disabled";
+};
+
+&usb_0 {
+	status = "okay";
+};
+
+&usb_0_dwc3_hs {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
+&usb_0_hsphy {
+	phys = <&smb2370_j_e2_eusb2_repeater>;
+
+	status = "okay";
+};
+
+&usb_0_qmpphy {
+	status = "okay";
+};
+
+&usb_0_qmpphy_out {
+	remote-endpoint = <&pmic_glink_ss_in>;
+};
+
+&usb_1 {
+	status = "okay";
+};
+
+&usb_1_dwc3_hs {
+	remote-endpoint = <&pmic_glink_hs_in1>;
+};
+
+&usb_1_hsphy {
+	phys = <&smb2370_k_e2_eusb2_repeater>;
+
+	status = "okay";
+};
+
+&usb_1_qmpphy {
+	status = "okay";
+};
+
+&usb_1_qmpphy_out {
+	remote-endpoint = <&pmic_glink_ss_in1>;
+};
+
+/* USB-A, right side */
+&usb_2 {
+	dr_mode = "host";
+	/delete-property/ usb-role-switch;
+
+	status = "okay";
+};
+
+&usb_2_hsphy {
+	status = "okay";
+};
+
+&usb_2_qmpphy {
+	status = "okay";
+};
+
+/* Camera */
+&usb_hs {
+	dr_mode = "host";
+	/delete-property/ usb-role-switch;
+
+	status = "okay";
+};
+
+&usb_hs_phy {
+	status = "okay";
+};
+
+/*
+ * PMIC rails. glymur-cob.dtsi (through mahua.dtsi) declares them and gives
+ * each only the consumers Linux describes, so a rail goes off when those
+ * idle. HP's ACPI power tables vote these for devices whose nodes do not
+ * claim them: the display (LDO1_C, LDO4_C, LDO2_F_E0, LDO3_F), NVMe
+ * (LDO3_F) and the USB-A port, whose repeater is not described (LDO7_B).
+ * They stay on while the laptop runs, as HP's firmware keeps them, and
+ * LDO2_F runs at the 0.936 V HP votes, not the common grid's 0.944 V.
+ */
+&vreg_l1c1 {
+	regulator-always-on;
+};
+
+&vreg_l1f1 {
+	regulator-always-on;
+};
+
+&vreg_l2f0 {
+	regulator-min-microvolt = <936000>;
+	regulator-max-microvolt = <936000>;
+	regulator-always-on;
+};
+
+&vreg_l2f1 {
+	regulator-always-on;
+};
+
+&vreg_l3f0 {
+	regulator-always-on;
+};
+
+&vreg_l4c1 {
+	regulator-always-on;
+};
+
+&vreg_l4f1 {
+	regulator-always-on;
+};
+
+&vreg_l4h0 {
+	regulator-always-on;
+};
+
+&vreg_l7b0 {
+	regulator-always-on;
+};
-- 
2.53.0

