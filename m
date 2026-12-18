Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F14606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3xxHY/J8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5279F1138A1;
	Fri, 18 Dec 2026 16:40:04 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 969F811389A
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:57 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c598afac7ebso66636666b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611996; x=1798216796; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
 b=3xxHY/J8acWpm6iAhsyIen6VJDEwgpTm/0o5GLTxf8J1BTtg9vtUOd98f5p6RCWcVF
 u35NlgxmqQfC3O2youh4gZL79wBAondBiPOMFIOBixr4owses+N8hOiMo03kRzKezDpE
 1gttPsTw+CN5HL8MyrSxPJygSpGuxhMuQOoRmE3+Ns/Ajvk1PXw8QjOgHrdos+t3aODU
 UKI38D3CsuAUBQxK5RAifRIUSU/7R078j6FChCUaiwDBU+PTK1GS9+ScRCd9dIKTDgNF
 Yhu+kUiipth9AK9N3QcwPUbZsSRtpzgB53Tkr7eHAQynegYZkc1ndViSg9avcgA7NW6+
 Ralg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611996; x=1798216796;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
 b=XVXqL15YcszKeMuL3YuR3Gc01IOm6uYFA722IbHFunEYNAqC4ppT6M+QxHAWPKyJzo
 c/v/JPI2Jh3JrToQ+Tw37Ip58dRD9Rgdey1cNrndZg25LF4ytfBMQTMgYX88zURPxao/
 4Z6AEXYz4/Hkgp5s8/5kJ3n/F7TWIJtJf4kYIjQqx6i+f5m1ID2tAxbhgkRCo9ewrZXj
 K9nMjcnFskYwXedTF2LzdUUkzH7xk0tlY1nTEDeG327ADMNQvs+2ZYTRdg3xAgbneqvZ
 prGzkvDiZVBzaySn6yFl+G/n7m7XEh6RHE3/cSGTT5ASW0b9cgodzWDgTyGL2VSDp0pP
 9+qA==
X-Forwarded-Encrypted: i=1;
 AL+hErGh1MVcoIT5EG+sbbdDX8cz8i7WWERf0eTovaunrDt+ZPhtVFYBNhpht1U4HE9wt3519s5/dGJOBNQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEfFOkhcXUOOg8R4iOp3LnPv2i/BLTelXNAZncTED6zgWscwpgD
 plqDGtS7HaiPF3loa0BjvBHvmsKVNb2iSOJooJvf8G3ByoZvZNYXVSOR+Z1mcQqEn84=
X-Gm-Gg: AZFdTZf9a1oUS3h6jUOepYYXIFXWyTR4HWFtrXEDG19f+1kmK1JotajbPFNR/P+3HXb
 9ViS3os3dtSoGGd4h7tRnH6hiP46z/X0Ejr2tcLRw7qtCPoZ0mSpL/NmjO54bxV00kk6HQgZtRM
 Q5uA3WoIr5VOQgIqeIOwTJerj8yOkpBuKx8S3XiIAkVf2+R3cogKlvQm/CLJDIx18d8SEV41ecv
 ylFmMnku683g9hSdOp/ixgr4z98Ky/z5pmCXGB7eC2KF08cYPTJvH03+0H8y8SkbpEjJd1rVHJo
 hyWIcZo5pAqaYzga2VfSvJOFdslcu8AymoGe6ivAELC+gzr2JlgEDbhNO93dNkdPaKsQRk7M2ps
 OhS68RpRimFtSC7i0ZKd0rks7956ocAWscfdFwkguUg8BJCiPGaGza7XCbP5LK07h1L9gMcvnf/
 3oW9h3BMJIBC4lZfrduQg/IBantSU5rB4jg4w/gPZajJBizKod41znzos3QG5BF/t3sYo/MbCB8
 mGKfRZQhZHBYtYWsu0rqvTg/xusrZ7NgFQaF8eN6sx6BJqsiLwCt9ckMcDLcYEPnwTkQPfn+ES1
 cTHyajjanui2SOKyGtnsNg5+qoNmSt0MBJLu8ATZI4Ve2mxHtk+hDAeJT78iL6SBpgOhkE0TxE5
 b4eKHb24NZYxFltoK4xYYm94SUTHS
X-Received: by 2002:a17:906:9c8d:b0:c54:a70a:a718 with SMTP id
 a640c23a62f3a-c56a3788fc0mr415661266b.46.1797611996037; 
 Fri, 18 Dec 2026 08:39:56 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:55 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:44 +0100
Subject: [PATCH 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks
 PX8618 bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3653;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=QUX62MN2Ge9d+vTHuKrTh1f6C6vYaGB34rRyNqRyeHo=;
 b=NdcP1lxwy8c6HTD0XYUQGbXYG5neifplwipIEtJlbjf3f6pXj3qa19MJZAl9xNMM+vL3fXbMi
 Rj9EgFyVAIWBBxlxceUAUR6Ff4pnS1nlLw5K3zM70WB2Q4tkrQXTzp7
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
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 102 +++++++++++++++++++++-
 1 file changed, 99 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..c5484a806295 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -81,6 +81,23 @@ lcdb_dummy: regulator-lcdb-dummy {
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
 
@@ -816,7 +833,45 @@ vreg_l7p: ldo7 {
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
@@ -848,7 +903,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +911,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1158,24 @@ xo-therm@0 {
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
@@ -1231,6 +1304,29 @@ platform {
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

