Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29D3606A6B2
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=hcPZ48m2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D667F1138A4;
	Fri, 18 Dec 2026 16:40:09 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB96111389D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:58 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c55e81a5ecbso379832666b.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611997; x=1798216797; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
 b=hcPZ48m2oc1zpgFB2GvYEv6jWG5naI85ZusP6yGrfjU7GLKhr9xSZaMwJ3L9U1eMWS
 25M0Qevj4LdE3zDl4qL6lddpKOT7Uf3dOIxpTs1AHUFfL0LnFQVxcrclrZRqEaeh1wU6
 nDhRFMsS0CxfUQwIrbrg+NhEjbmZGT8VZa1H+X3vb4KPdIRd+zuBETp6AkyH11bDhnFh
 i8Bc7qHhkXpfERzE927cOT4/1Xvcky21czJswEnQLjbs/bBAjUaM0UJZLVyaR3QjPqE2
 vb3l3sLbfxcfxvM05EP5XIjEATKbkapnxBVucD/FuAPuuNSgWiFBr/F+CgLh0yMCLCCV
 u5fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611997; x=1798216797;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
 b=UposxrLuLHmBU2wHf2y5B635DpiHLZg/21lsPDdBjVTM1bCofH58ghwq/i+i6FLMUs
 9YKBOZdCzduwqECKcSHvw2Sc1GnUOPDmvRLz9yJftpiYgvRhZroyOSnmEAn3JSvGAwGG
 jDs1gqE/SB5GjEaA3TBqV4aKLeturyVoSLyHBftPAWARdH9SfEMztq0pjdB6D6XPTwn5
 Cn1e/ZNaZKAVDyCFezODHjnIedgmNAkCTijsGPQ4eXv1qCjJ7Xo3nB1In2cD1FA1O3Oh
 Gi27eMfA/M0tkD2IO83NqfjfikbdTolagwF8sR5lIkS0PvBVAsVOJPT2A+TtUALlCVzo
 wP8A==
X-Forwarded-Encrypted: i=1;
 AL+hErHbGjMqE99z04PBGg3M/LPrac5jwyZT7Qr6iXa1FzcdyCk1V8ynGnSSUSvh0XgctFYNc+ncdAnpSKk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHqNzE3kx2kA7XRgxzDldQ4GRF6pOtBqUz4glewK4+GNi2vF+Jh
 +4I8OxblY1eMwLpzJXSJ//Gpr0PrcnOzjLoWJJr9nPnIp8gLN0rBJ9KfaecAdN5VjKE=
X-Gm-Gg: AZFdTZdk/YCm8ixyhusZ5KagBpqdY+JeSdyt/Twe+oh1HyC+5FJAdAxCSdSTdLSy02l
 XTlaF6QWp0iyaC9xnZ5uas7v7a7z5Rb+TKoexheXf2VDFUCP4lniqfKg+qGRzTKP3cXYWO10WZy
 1HkqkTzeWaPJMZXHr1ExmWJnbWX92UchFJ5yij3q2CgSC72uorCPB/9PlsLXuh1mWFUZIe9zwpu
 4NFZO9hfJp0mya9QgUezTzNYUX0dycdcoiXjFmeAWsAaqgMe/dh8yaZQvsYq6wY2WQMEOVrEWH8
 RglsYgHjVIbMaNV0MdQQy9XTg2sqCGlhebXp0+YVxORDpqTTkoQX4Sw1wuzNV8P6k5ErvEnm3sf
 mRFXrZlUfm1gUDxuK12Qczy0Y7GjyO61Fi3rnE+Q4je1A2zeyB6zF0M29QtQ8PKga5h4QKgU9BO
 7SUFI8WW03OEKnRp556H4Hf1bXIw3c7Wz+Bii4YodXhhImu/AnD4Ny5X9uQ+MkfLjWUF7NvAtGH
 Z8zJWt1yBtlrpBbwOWDjhWRjmSZkntyg7fEf5JuygEupD2t0JQ6rJcE56jxIS7DrcKb7OLbmWZI
 YMnR700ylO8GJQZywhE+GPeOT25AO0B0xcPB+cKTSDrK+jTw8f618XniibOgd1WuKtavexrInCj
 FJqJgf2mnmKNCbz0+fP9w/lla/Rr4
X-Received: by 2002:a17:907:3d9f:b0:c56:397a:cbdd with SMTP id
 a640c23a62f3a-c56a35bce92mr424008366b.23.1797611997136; 
 Fri, 18 Dec 2026 08:39:57 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:56 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:45 +0100
Subject: [PATCH 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-7-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3782;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=WsudWWJ+yNuxWbYLthJQJF4mB1PVLPX3Qvx17OwGHkw=;
 b=KtSNYdyMHlS8eReC9jWx6w+zc4vUDuUkS9UFnECfX6BS/FAv5q+IOMNyREkIev/mJFcCN7yQM
 jWMGzc7RDnxDNlxuvyClRyxj5aC2YuBp7iod9XcO+2lwxHNLdjx92+j
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++++++++++-
 1 file changed, 98 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..e2ac546cf26b 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -180,6 +180,23 @@ vreg_oled_vci: regulator-oled-vci {
 		regulator-boot-on;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 42 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		vin-supply = <&vreg_bob>;
+
+		regulator-boot-on;
+
+		pinctrl-0 = <&px8618_1p8_en_default>;
+		pinctrl-names = "default";
+	};
+
 	vreg_usb_redrive_1v8: regulator-usb-redrive-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "USB_REDRIVE_1V8";
@@ -885,7 +902,44 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* Pixelworks @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_px8618_1p8>;
+
+		pinctrl-0 = <&px8618_default>, <&px8618_xin_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				px8618_bridge_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				px8618_bridge_out: endpoint {
+					remote-endpoint = <&panel_in>;
+				};
+			};
+		};
+	};
 
 	typec-mux@42 {
 		compatible = "ocs,ocp96011", "fcs,fsa4480";
@@ -1035,7 +1089,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1097,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1229,24 @@ wide-rfc-therm@4 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+
+	status = "okay";
+};
+
+&pmk8350_gpios {
+	px8618_xin_default: px8618-xin-default-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_FUNC2;
+		power-source = <0>;
+		drive-push-pull;
+		bias-pull-down;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pm8350c_gpios {
 	pm8008_reset_n_default: pm8008-reset-n-default-state {
 		pins = "gpio3";
@@ -1462,6 +1534,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
 		bias-pull-up;
 	};
 
+	px8618_default: px8618-default-state {
+		reset-pins {
+			pins = "gpio40";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wakeup-ready-pins {
+			pins = "gpio43", "gpio47";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio42";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	disp_reset_n_active: disp-reset-n-active-state {
 		pins = "gpio44";
 		function = "gpio";

-- 
2.56.1

