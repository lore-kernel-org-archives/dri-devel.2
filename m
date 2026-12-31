Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18B0606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ZAO3dL9e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B06C10F307;
	Thu, 31 Dec 2026 08:14:58 +0000 (UTC)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com
 [209.85.208.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24ED210E167
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:14:18 +0000 (UTC)
Received: by mail-ed1-f54.google.com with SMTP id
 4fb4d7f45d1cf-6da6da36764so5725987a12.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1798704856; x=1799309656; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
 b=ZAO3dL9eUxtmtyZZwwehycS6yAdMhim2THXhl05zhTM02BQPA4QWayTp1oi/XYgNDq
 hXmoIvAMW9jo61FYfY4FDVj1fQMxiaNsM+DQ4irA7kEhhSli1mR+bok+G5vWSmOOKb0P
 X+lN16t2/bA02LbX+oYA+gMALud++6TwgzO5f/uu0OOuf1JhBdsI8kWjWh6/tOkJ88nl
 ke1JS7lrObS1hwYabPhz8OiGyhZBJjf24LK/xdhUqftxdc1Fb5F1V+stzkxXx7lbTJgS
 XyMLQu7oNU8aPxI6lYi5loZAmEP4WXBYO3efyRvb4AeFHtrccZGL+Q+2huwKKxU9fucA
 tRhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798704856; x=1799309656;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
 b=HLhdwYYEHYwn0ptCwRxSI9TY7+M5nLajzighLOAwMf7IkTU0FKcGfEJJZQL3Eyg4iF
 2AvOAiKYC+N7ERb8Yb0ltB4g2DjX+wFvj1OJhNixo3sYgJsWcYlkZwuG3Zz+31z9GMXp
 Y+wuITRkqm/67DSdXmg/uZRx6tESmR1Q9bYSm022wUNzpPduekbzrLuvFP2AcLgcVd33
 bIHTqFa5EtN8xxzIL/3evniM3n4BlAjkpbS7Ro3Ch1PLTE2KERwyoMeXHwSvhjfb9I9B
 foDvbQLGr/SZaoDzB5wHWy7tROSFJkuFWqhvEXdbJA3dbApLECreE2JGDZoSJBVOH6Yz
 xbMg==
X-Forwarded-Encrypted: i=1;
 AL+hErH2UToSWV3vn7YguEW4bGIqHyGR+98erc14920OShUm5pG+9IKhlHtmBUAmNvCfsjlvpOZJW0vc5bI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFpd9lb9Y4TAPHjfxLPENXGqUSOYnzzUKHyFrE8RvVicFP0sWiJ
 X/0rhffJ5af8iin2rxGTBiIC6MZnwY9JnbPO3V5UcW4UxtSSPZdnAytXg8cmS/W3j30=
X-Gm-Gg: AZFdTZfFUC6E1rMGLuB/1B+WDG+i3t1XmDK74f9IZhUADai0WAQN2jVap+nmRZ8WuYA
 NSTex/d5zMez/ZOjybsMqYlK9j0Ainnv5vwGU4BJ4mcJlRuzMH1mD0ZWwxblUeYBisiRQNlbZWW
 MUHyyTx2e+iLUpbdXnH2pNaUlJiUkBAMNDXcEJs6xHpqeKzSc/Lie29/oBW9A3ttAL0p5KZ9zjx
 CgwBkGVET8qYx9uzh0b/C2eQYr0CQPoNbH4Pre6dSjAaLg0XETHa1EpfLm4RRg6bLpv/P+T2xOE
 Mck6qvr1ENdFwNe7e5IXV1bUS1MTin+fsIjYyqkCXWChEPVrQTZPhGuTHdebhlyR0QP2Guc9VLR
 1QJU14lKODq/oiVBFO7fEkDKSioTv/83NgSuL2lrEQoxLQ6YPeV4RwOkbDZ1uOnsL7kuVMbxao5
 LQ5R58yvfJvTQk5v5MxRfhcPPRzO6nClkcjlkzM3v2R+9QfbHIqlvlaF0VGFWjcKa9akwPVXjlP
 gvtBRWk9m0sFyrtjFU19jx6ya8k0F38Fiehg+T5q5OZHgx2QEgH4L0kaV3r2xXTk96XPCRHD3gk
 IucyQ8FXAqWBcRDy/1Duce5Tlx9dI8POB2NxMH54coMvPHzAE81VkYvce/FTlzjotEx4NYqc4wr
 lApUgZwM3LLO9lnLPO+m1D2+YwUEyswWBTW6R5Ao3Gwp/M6H2p/OFqwu5wrhXbhUapVXKOio=
X-Received: by 2002:a05:6402:1952:b0:6bc:a904:b397 with SMTP id
 4fb4d7f45d1cf-6d2fce4bc05mr14898305a12.1.1798704856578; 
 Thu, 31 Dec 2026 00:14:16 -0800 (PST)
Received: from [192.168.178.182]
 (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 00:14:16 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:05 +0100
Subject: [PATCH v3 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-7-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=4079;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=deygcbgXuGIwKu4TcnGXEg4MULjxmuBhsDvF+nEaAZc=;
 b=zxTkgctcmka1Pu9UYhHQp3mp6mmiyIoD8I+u/1wweU5islF2bTy8V+nsdMEk/VpnGd6CgGWd/
 nOiVbg74H25D69x94xgxIDNNlVkrdEkcvcYm2eqAres6XiH6W7U0imd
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
2.98.0

