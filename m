Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D11A606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7IUrwFY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D479B10E50F;
	Wed, 23 Dec 2026 07:52:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C4AC10E048
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 07:52:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A76916123D;
 Wed, 23 Dec 2026 07:52:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798012352;
 b=lqxImKBfW4ozLS4zbp5K6l5Bx9zGYaoGAFXNXdTy2ivmH/MBWxSrRwgGhTCJRemg3jsy
 MwKlz+QwINsbYTuX9AmoL7j96muvVsJ7rqBls5QXBX46X12IulWOVzLxCCQVSxdE2h+cK
 lXtdtjHt/HmOLHYoi/K6wfl7wRWCLWgBqkq11n7rhLK2CwZYIEpWGuuD/TdICf4EI5jw9
 n2u097Q8yukgfivb7ee4DJMGFsobTDWf110ZlBA/X6pRZ0Sgn0qV2Jc5+vOle3diMrXzk
 SkYf+rpJgnCFsSGlbYqG2mv1GpTuynT4m+tMQVq6KEl8b9VuKB3o5SLykfnb/ytiW5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798012352;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=I9LDehnqukb0ByJvGnobfviUA5NFEGfBtIJ4sztFE4c=;
 b=nWa9umlDN59OIkjx3kcjanqCsw7am7GcqzmoL+eoJVuLvgZvMMgyFLWXqMHVxlnSZFKq
 GvTz5AItX38usRjVd/iSdRW86LOEYqRtq2QxEff2Dky51/DHIqU8oz6gZvTkOOOLtyXoF
 chV3hQIVYrRX2oTBgHRPVP2/fNrhO6aDseuPQLkXSGKLXblXjN+FtufDAk0KNoJ7dvk0Y
 S5SBjch9SI0BXc9pciwnB1PYJZS+Y+1s2+S1kSiVj3nLDJVn8kgcbxYUw8JLXpi2Ka32l
 WxmizX61R1NgWE67Ju0nIsXOILOpWFUbhgtkHuOq5w0S0hYK8vl9Q6AhNjr9us6VShw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CB8CC1F000DC;
 Wed, 23 Dec 2026 07:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798012352;
 bh=I9LDehnqukb0ByJvGnobfviUA5NFEGfBtIJ4sztFE4c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=b7IUrwFYn3gYgQG3cX8FR1apd1o8LOJF2dLDNwifE7ze2jrEtoljuIqeBAj+BnKo8
 gGsOLaZJXTeQvkP4wHIL+Kc/UQXQ3OZBPU4eBdXPX0QV1urJSbLgSUOIhSXDA2l2bx
 bjxCiXxU2vN3X5ppHqVJpr6p1/rNBN9zUQwGvEoszpZlFbconZQMhPzAfcQxpb/nHz
 JfhsWJPvdl8lJboy+53AhWXg8+oILiA8mit05eCUuTLjJl2CrVe58ASCFqP87hv0Ie
 Et3z/vDL0++KmChD9IuX9MZkN6bysHz5Z4Fpepg2l0r5cv28E0mfYH6ir7jwPp5i2V
 P1zl+rk3LCcpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4EB8956E7B;
 Wed, 23 Dec 2026 07:52:31 +0000 (UTC)
From: Wenjie Qiao via B4 Relay <devnull+wenjie.qiao.amlogic.com@kernel.org>
Date: Wed, 23 Dec 2026 07:52:25 +0000
Subject: [PATCH 2/3] arm64: dts: amlogic: add IVCS HDMI TX nodes on A9
 [2/3]
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-ivcs-bridge-v1-2-fafd18e39de8@amlogic.com>
References: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
In-Reply-To: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, Wenjie Qiao <wenjie.qiao@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798012348; l=1704;
 i=wenjie.qiao@amlogic.com; s=20261223; h=from:subject:message-id;
 bh=BoH03nU9Pn9tdnOj3sP4U1dXtJi51zuQzyQ55HHxIpc=;
 b=7c2KsCvj7xxAI1CQviOxFG+cgdkzMbNPu1r/eG+MytMPKW6oodpo/e7EXxADVzqhR72jbhjWa
 GgNRgSnq57gCAeuXwHeG7d21CHgGM/qtIk5v6JXckx6rk4K5WitKJnl
X-Developer-Key: i=wenjie.qiao@amlogic.com; a=ed25519;
 pk=cuwaEIAXbeUkQh9w+f/oJ9ZCei1JcBeA854qs492Ab0=
X-Endpoint-Received: by B4 Relay for wenjie.qiao@amlogic.com/20261223 with
 auth_id=1974
X-Original-From: Wenjie Qiao <wenjie.qiao@amlogic.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: wenjie.qiao@amlogic.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wenjie Qiao <wenjie.qiao@amlogic.com>

Add the HDMI TX HPD and DDC pin groups and the Amlogic A9 SoC HDMI TX
controller node, including its TOP and CORE register regions and
interrupts.

Signed-off-by: Wenjie Qiao <wenjie.qiao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
index 78ecf139b5c2..7d7f433f29ef 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
@@ -184,6 +184,20 @@ gpiocc: gpio@300 {
 					#gpio-cells = <2>;
 					gpio-ranges = <&periphs_pinctrl 0 (AMLOGIC_GPIO_CC<<8) 2>;
 				};
+
+				func-hdmitx-pins {
+					hdmitx_hpd_pins: group-hdmitx-hpd-pins {
+						pinmux = <AML_PINMUX(AMLOGIC_GPIO_H, 6, 1)>;
+						bias-disable;
+					};
+
+					hdmitx_ddc_pins: group-hdmitx-ddc-pins {
+						pinmux = <AML_PINMUX(AMLOGIC_GPIO_H, 4, 1)>,
+							 <AML_PINMUX(AMLOGIC_GPIO_H, 5, 1)>;
+						bias-disable;
+						drive-strength-microamp = <4000>;
+					};
+				};
 			};
 
 			gpio_intc: interrupt-controller@4080 {
@@ -279,5 +293,19 @@ uart_b: serial@1e000 {
 				status = "disabled";
 			};
 		};
+
+		hdmi_tx: hdmi-tx@fe300000 {
+			compatible = "amlogic,a9-hdmi-tx";
+			reg = <0x0 0xfe300000 0x0 0x10000>,
+			      <0x0 0xfe310000 0x0 0x10000>;
+			reg-names = "top",
+				    "core";
+			status = "disabled";
+			interrupts = <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			pinctrl-names = "default";
+			pinctrl-0 = <&hdmitx_hpd_pins>, <&hdmitx_ddc_pins>;
+		};
 	};
 };

-- 
2.53.0


