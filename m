Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C5C606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=GE7zjjIW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E17FE10FB26;
	Tue, 22 Dec 2026 14:33:12 +0000 (UTC)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com
 [209.85.218.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B25B810FB23
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:28 +0000 (UTC)
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c566cf8359cso145871966b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949947; x=1798554747; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
 b=GE7zjjIW/Imlgokp4mpQcE3MaLC1QKLx+kC/rUbp0PP6msasYuhqdg1jfzdCIrhWn0
 ugUeJjkiakjg7HUtXuGFp4peCcBYD1nqN86xUxzULrBN3TifGRH2hDNctZhP22MTLESS
 RBMiHUW0y+KxWcGv9deQ3Kk9cEa0f8Qh25zYMP39Zh90vSYJ+ayvw+WbS5gvNX3YRpnH
 qudyZ0wPZcgsVhWpAWPDnOb2q3CoS5f8s9oGDMbq7Z6m7tshqb4gGn8xIeSA7erhz3NO
 gOMiB+y/64jjBwrMlljy5LL6S4rcBoAJ+M7I5d+UJI8+PSSGnnUVnTgXopul76IMvO+O
 I6IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949947; x=1798554747;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
 b=eIW6Yj1dgHV3iegsekTiTxLx3z+Nebe4AsAY5n4L0rcxSjciZXV4cnq9hEWAwDplUN
 iYvTeRfyxhNbQFfl3rG1sXfcF+vziXWdTPh1rHtyFpw0JUKQARIMQNsY2+zL8qI18goO
 qQvuzbmoIIQQdt0+3kNb44L/UTT7YovNIUNtm9Nr5K7B5133epEoAu1dHglAgwW9Ev8D
 oYP6WtZnWEobjLvNyVk+vxGya0IqXV3SHGuNMZHbWLb2BoiH2EgSkPcrfUV+iCzrQUbq
 cI1NEZUDn69sr0vBla1mtljaB873GdRrvlmvanWl8uREIkx6TxZvWIJjgjUzmm+oU3pu
 0JBw==
X-Forwarded-Encrypted: i=1;
 AL+hErGU2OPuDWjA5ZiR0vlD9ODUHeHLkcRiTKfYBam2S/D7uySvveqo7JnzRhDrUxovzkZFpD7JKHnczoI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFj5QDytExz7qu0+Pap7JR5Iz8DWHU0GYuDczlvEl1YwkOzawO4
 zA8NneYFZU1xNbr365uF0KWQhNcyjzd0s5zbgv/0TS3iX0rwPK/wv8VanYud3DoHyqg=
X-Gm-Gg: AZFdTZfiOsbRofyYxW2x9saupBTAXhAfCEDxE0sJsUOILtrgR7S0Afnn49dhr41poet
 0lCDhm2dIQkog3Qm9hxBRAbTVJSrOjObdoxP8vXHG8bGLxXzqJiOW8ucS5zI2W5OlzpSJvI2kO2
 pWRD7u9q0xSwkPWR3xOpPrfobzQX+9ZpJqy+E3ajlE8/74o7wpam4e9HriC8J/Irw5czWjt/J0N
 ZvxYGJL7IIk8g/VQiRF2sn34s9fLaWRM2W/4lWH3iwyyzL6DDBbYijrFA9EgOs5jV/gg/Uziq9C
 jxQgg54+lduIjKx+F6fxtnYtfx+AnfplNliEc29r0iIl6UwpF+KRRuMgqzAABYBCzxUw2OjOh6p
 F4Q9GoMvHpvibfa4ZovTUc+svsARrWWF6wj5i+Y2FwQ3BsN5X8WCDH8P5rTmMatPzN/E5zXpJT+
 nLeRElU78OkpW2Ljp+OucJM1QVChoGrUvFbH1mEQpiUykxBMZrgd+m1Ow9jWmFZvm+RjszgOmc1
 9dLgbOLcmFdhebYwWHTGTMWqmhEM0IgMBisCkBmFfMo2lKUHyROKhQ7i5VY065xxFK6/GmiTEJU
 g9jcWRGGE20GscYylVxsRp+u6apbhBD3BEe2UNNUDBK3SyiUfsW8XnLKsRqHHG4AY8yixvLfvnh
 LnCoAZeXifHfjJ2FmLhweBh71sd4XBDsF0IGIjzablHRYcOaiTg==
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id
 a640c23a62f3a-c59ea82731amr157733266b.45.1797949947164; 
 Tue, 22 Dec 2026 06:32:27 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:26 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:21 +0100
Subject: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 Pixelworks PX8618 bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3866;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=+ihtO74UK3F3Fako2M/aiSvPIWsv0aBl9uiQOpPgC1c=;
 b=AWubHsV45GSOxawMWImhGx4rGXu7Nm0GWBaAatNaurfnyfhA9/tOJ9N/dOAUGQh2Vlv7HPO6n
 +iGhLrfswtTCv62EyaCkNxSfEPBMQhZfeF15cpMqlnD98oKywd7vVqt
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
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
 1 file changed, 101 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..96312586379a 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -58,6 +58,7 @@ framebuffer0: framebuffer@a0000000 {
 			height = <2340>;
 			stride = <(1080 * 4)>;
 			format = "a8r8g8b8";
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -81,6 +82,23 @@ lcdb_dummy: regulator-lcdb-dummy {
 		regulator-max-microvolt = <5500000>;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 10 GPIO_ACTIVE_HIGH>;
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
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -816,7 +834,45 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* PX8618 @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 28 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 49 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 8 GPIO_ACTIVE_HIGH>;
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
+
 	/* SMB1395 PMIC @ 34 */
 	/* awinic,aw8695 @ 5a */
 };
@@ -848,7 +904,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +912,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1159,25 @@ xo-therm@0 {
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
+		pins = "gpio1";
+		function = PMIC_GPIO_FUNC_FUNC1;
+		power-source = <0>;
+		drive-push-pull;
+		bias-disable;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pmk8350_pon {
 	status = "disabled";
 };
@@ -1231,6 +1306,29 @@ platform {
 &tlmm {
 	gpio-reserved-ranges = <13 4>, <56 2>;
 
+	px8618_default: px8618-default-state {
+		ready-wakeup-pins {
+			pins = "gpio8", "gpio49";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		reset-pins {
+			pins = "gpio28";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	qup_uart1_sleep_cts: qup-uart1-sleep-cts-state {
 		pins = "gpio61";
 		function = "gpio";

-- 
2.56.1

