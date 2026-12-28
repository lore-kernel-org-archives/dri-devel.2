Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3FF606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=eisYlsWD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49BC210E562;
	Mon, 28 Dec 2026 11:24:19 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8ABD410E4B8
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=sEpUtm5QW8LSB7kOrbQJa91NAETtac5ar2Njj+N2iOw=; t=1798457053; x=1799666653; 
 b=eisYlsWDgrAOfKoTxoNd5fAYdiVNdqQTv+msN/FJYC/9mAE6mV6/4YYa7FIvZEhRu5J+FVHI2kL
 /DcuA1RcgiPuE/+T7skFjdSqOz9EYd7iZ6twi+HsVKVzg09eArQfjvt2KIJhkmTe8jOWGTZ5VX4yK
 gTtKLZg7JP9Ss6j02uu/YnSShsQb8QTGYeY2R6wO5RZGo57IC1dzWMAZzX2rSL9B294W/pDWFZvge
 /0Zl8ixt/IWmHulzCIkf89Li2QsTSaKbSoAVj0KfaqmMTMqC914RpFS90/fKZeSL0BRUn51EfoQpC
 F04TWJl8Oy7UxRG8Ejpl1TAQVV8U8fgEAlmg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:04 +0100
Subject: [PATCH v2 11/11] ARM: dts: ti/omap: omap4-embt2ws: Add displays
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=4488; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=237RuaqeyCY8qTRikZ7xoROzOdIhaz9THb+dUQWRLW0=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOzVoQ1G6hyU5cVCNfH3hrFQyKoPVnNh+Yyn
 042UnAym52JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDswAKCRCEYUX6QCjc
 8YxMD/9UL5n+fu6OHJlrVmUL8J4QMJ2elHBSOQqJDnojs4Irt01klRp+dPcf0Fc3gtbGiaRdG+K
 RX3VAkIE0O4r7jXZ6Ijo4u3MfWnbU8qxGx0GvpzGaA8+JLpplAViQS20QlAdq4ww9phC+45/Asw
 1UtQaMisUDiBRhaC9rcHYDaGc2OSoXecQ1Jf7FQz/knj5r7GWU9k+jy9tkKFZUoKlNsoh6aJWXZ
 Jr45RUQ9fdfH+x1nz/xsNoebKmSm3ruhIn4BVCNSx2yvRoTJnsslKG1AkEcZyKmWKisdW+L40zY
 6tmN93qbw/OKOp9feFD58c8CnjsDw3mqPFXa3HyfGx1Yc/xfNUElttPb+NGkTv8ttCKwuvM6M1y
 UAUWII0FgbESI5S1CiEto08bYhts3L+1YMIqelmHZuAzfMLYoNe27rJIoYajGYJ1grStAy9+dTo
 7kWaYZtM+baz9b5Wn2WK1dLm40BgzRC3H95k1zDDZsorrAEMRG2SLdG/MWbCVGGYbKYaPD7f6SL
 BBZpSHJoOQhdNb8332hx24CBNEVk564OuWgiPHmEvOQgY08Smuosz5JjRoai34IepShRjLHrdBK
 k1Mhk4RNWFaipoU9sav8C8gPChit0YcbSW+qU4PE9gg1VEUIbMwVimMvuATtJR+qaudB6qbuXSj
 pq3d1+lO27rjnLQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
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

Add the displays. They are behind a DSI to DPI bridge. Specifying the
required clock needs some more thought to find a sane rate, so leave it
out for now. Also do not enable the shared reset line yet, to have some
more recovery chances in case of possible display initialisation problems.
There were situations in development where displays suddenly work in a
sane way after several resets.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts | 144 +++++++++++++++++++++-
 1 file changed, 140 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
index 8137792dfdf41..ca9cf716be761 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
@@ -35,13 +35,13 @@ battery: battery {
 		charge-term-current-microamp = <200000>;
 	};
 
-	backlight-left {
+	bl_left: backlight-left {
 		compatible = "pwm-backlight";
 		pwms = <&twl_pwm 1 7812500>;
 		power-supply = <&lb_v50>;
 	};
 
-	backlight-right {
+	bl_right: backlight-right {
 		compatible = "pwm-backlight";
 		pwms = <&twl_pwm 0 7812500>;
 		power-supply = <&lb_v50>;
@@ -120,6 +120,23 @@ lb_v50: regulator-lb-v50 {
 		enable-active-high;
 	};
 
+	tc358762_refclk: clock-tc358762ref {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		/*
+		 * No documentation for this value but it seems to fit the
+		 * maths.
+		 */
+		clock-frequency = <19200000>;
+		clock-output-names = "tc358762_refclk";
+	};
+
+	unknown_reg: regulator-unknown {
+		compatible = "regulator-fixed";
+		regulator-name = "unknown";
+		regulator-always-on;
+	};
+
 	wl12xx_pwrseq: wl12xx-pwrseq {
 		compatible = "mmc-pwrseq-simple";
 		clocks = <&twl 1>;
@@ -140,6 +157,126 @@ wl12xx_vmmc: wl12xx-vmmc {
 	};
 };
 
+&dss {
+	status = "okay";
+};
+
+&dsi1 {
+	status = "okay";
+
+	bridge@0 {
+		compatible = "toshiba,tc358762";
+		reg = <0>;
+		vddc-supply = <&unknown_reg>;
+		reset-gpios = <&gpio1 15 GPIO_ACTIVE_LOW>;
+		clocks = <&tc358762_refclk>;
+		dsi-lanes = <2>;
+		toshiba,lptxtimecnt = <7>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				bridge_in_right: endpoint {
+					remote-endpoint = <&dsi_out_right>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+				bridge_out_right: endpoint {
+					remote-endpoint = <&panel_in_right>;
+				};
+			};
+		};
+
+		spi {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			display@0 {
+				compatible = "epson,panel-bt200";
+				reg = <0>;
+				backlight = <&bl_right>;
+				nvmem-cells = <&panel_right_config>;
+
+				port {
+					panel_in_right: endpoint {
+						remote-endpoint = <&bridge_out_right>;
+					};
+				};
+			};
+		};
+	};
+
+	port {
+		dsi_out_right: endpoint {
+			remote-endpoint = <&bridge_in_right>;
+			lanes = <2 3 4 5 0 1>;
+		};
+	};
+};
+
+&dsi2 {
+	status = "okay";
+
+	bridge@0 {
+		compatible = "toshiba,tc358762";
+		reg = <0>;
+		vddc-supply = <&unknown_reg>;
+		reset-gpios = <&gpio1 15 GPIO_ACTIVE_LOW>;
+		clocks = <&tc358762_refclk>;
+		dsi-lanes = <2>;
+		toshiba,lptxtimecnt = <7>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				bridge_in_left: endpoint {
+					remote-endpoint = <&dsi_out_left>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+				bridge_out_left: endpoint {
+					remote-endpoint = <&panel_in_left>;
+				};
+			};
+		};
+
+		spi {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			display@0 {
+				compatible = "epson,panel-bt200";
+				reg = <0>;
+				backlight = <&bl_left>;
+				nvmem-cells = <&panel_left_config>;
+
+				port {
+					panel_in_left: endpoint {
+						remote-endpoint = <&bridge_out_left>;
+					};
+				};
+			};
+		};
+	};
+
+	port {
+		dsi_out_left: endpoint {
+			remote-endpoint = <&bridge_in_left>;
+			lanes = <2 3 0 1 4 5>;
+		};
+	};
+};
+
 &gpio1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&gpio1_hog_pins &gpio1wk_hog_pins>;
@@ -189,8 +326,7 @@ blc-l-hog {
 
 	high-hog {
 		gpio-hog;
-		gpios = <15 GPIO_ACTIVE_HIGH /* maybe dsi to dpi chip reset? */
-			 21 GPIO_ACTIVE_HIGH
+		gpios = <21 GPIO_ACTIVE_HIGH
 			 26 GPIO_ACTIVE_HIGH>;
 		output-high;
 		line-name = "unknown-high";

-- 
2.47.3

