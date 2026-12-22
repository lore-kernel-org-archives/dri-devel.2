Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853C3606A338
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=XNeIZ6qX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82AB610F842;
	Tue, 22 Dec 2026 14:32:37 +0000 (UTC)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B472510E58A
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:29 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c559930c761so109781766b.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949948; x=1798554748; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
 b=XNeIZ6qXQtg/gYxe9IiJ2z6oN1k92KaCN10XF2lMRDs7j5UA2XrU64NhsC4pUc5MTJ
 aOSjNjB1h1e07rQwhkbGwjEKsIB4LazD/TVdmE02hfPvqAivYWpNZqq4O3E6bCYyU/0s
 fNYsYIfrTq1Ww1Iu03ApH/hKdA54RXFrVvtYzdu+tc/8OpL+Xn3qEBDl8hUFMwBJO3Is
 yrjlU2JSJ5OxxGtnIazQHRDrtxXKp3wOzatz1dFZpg4p2f+CrEuzl0Ufo3mtdtCSwILh
 gGki91fwQt2zMVYyOJIZAXU2qrqaeOtzkCDLldPRcml4xMDmisI6Psy/DyoU71xbCXig
 h9XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949948; x=1798554748;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O28QsflKMCTfTaCeCZn3bGqxJbeIJEvRcMugVjQZD8A=;
 b=ULGH+xRN4Q4SfVB6pfbmJpW9LZv94NYjDvfRgdagN7OmOZyB70fbAjnL04MwhwU8Rz
 T+etRSr4xr1xR5Lpi48+yaZmxNGpDa8uqaFFIi0HWr+ijQMhdBYUWw8xJ8EHN9n2FO1q
 4Cf58OGFcIu3Fz66kS+c78SXvx1jc0F2Ii5/3hdPvlcPFNgHuIK6hnkTb2E2pGvMIPHl
 8Ei5TLWXZtRq2+CmsIrAUY3pPpyFkdZLfRt6V4MOuCfby9kppMz2shhh4XZlrzqhnFXm
 4zFzk142QD3pwDjvrrBOUnw9HCVCyqOlxrJO10ej0bJxqarOLWaqsBTJQCue8mR0ANrP
 eQXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEio6yhR2y9wUi64aXhH08m95/qNr4njle82cdOFYgCF1LqTPXIBi+CJARaPI2WVhxYOhnJdUFBYg0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEXk2bVAABhySoJdUVVEowwZ7A4w1Bptn72QJAhgpy+uhZsQuMM
 ph7EacKsFDTE9X9SfmNApiO6MjTvkiVbyGb4ganl0BSOq8eryIUQEnr15bIGes9U9TE=
X-Gm-Gg: AZFdTZfwELEs7SAY9WVgIiNd7yTENKWNHyP8JTjYUWPsOCtDNGIIOz6mByHsd+/u5Fz
 TVG2pXJm1GrXdSre2o5HwgfDP9IG69YWmLPZ5J06kgyCMdtUVtK521E3ekte1Jv2P1jijv1kaEb
 RRhp4MIAZGKC0eTGbytbJLa8xBzyhkSyB6Z0MeRvUmcUrmZZQu8U3lJ7j/V1mK0/8hNGSmLLIYe
 kn0FBEZs8pACHztmkZ/d+LC2hYJacsWzGIL33f+b30KIa1as1sztO2ZF6nf9QLDQv9FkcrwZzXe
 XYvM2w7cEUrLkUhAIWayRTA1fAL5nYMvnk5gdnWMKqkCJQdTnDEHMA830TRykA8lK4mjgMdFBsv
 XudUOH/y8VfAi7FK4MZ6xh4tkLGGojSfBu595Wn1cnuifyd+EDhEVWfGR4tCyOJ+ly+HGb3fJ2B
 veh8ODvYcqWOT2K3/4fK3UMfBt6HPRyzt4cxuXtQfz5506WgBYvAp0aRkzPtJq7Ck+e5tL5sCT7
 B92etCtlFSWywc6wgIXBv7bc1QUlLYdeAt9ZJmfqP5DdCrz14ENm3VUQ2nw2P1uccO7sHFzyC6F
 pNR4/6nffsjtawc7xVskp1ejyLAWvwQg8j85Tyb7ojyD7FkwZ6QghZJu/WK7S+F+LcOasArKbxr
 J/dXOgJyONWFRPjX0hopDbKlSLn98
X-Received: by 2002:a17:907:3ea3:b0:c59:dcc9:e7f6 with SMTP id
 a640c23a62f3a-c59ea93b7eemr177275166b.41.1797949948094; 
 Tue, 22 Dec 2026 06:32:28 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:27 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:22 +0100
Subject: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=4012;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=z2Yis1YRqCUpzXos4e+tSO8JPprmty58VtGhMBSeCxA=;
 b=BLVM2LLuBcv4u/oifd2OY1CM6xmA/xbVJz1fazQjDFfhdmVYV6Q5cF1H0DC5dKS/XqFoq0yte
 46GLFZvNAEwAvAfRXT+KleIqk/++/5ATclUat54SgWGrviaobFZtzu6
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
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..dfc6081cf0b9 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -51,6 +51,7 @@ framebuffer {
 			clocks = <&gcc GCC_DISP_HF_AXI_CLK>;
 			vci-supply = <&vreg_oled_vci>;
 			dvdd-supply = <&vreg_oled_dvdd>;
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -180,6 +181,23 @@ vreg_oled_vci: regulator-oled-vci {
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
@@ -885,7 +903,44 @@ vreg_l7p: ldo7 {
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
@@ -1035,7 +1090,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1098,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1230,25 @@ wide-rfc-therm@4 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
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
@@ -1462,6 +1536,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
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

