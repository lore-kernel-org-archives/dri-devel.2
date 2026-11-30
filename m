Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3CE606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=JDoz5157
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F395010F3B1;
	Mon, 30 Nov 2026 19:09:34 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 137FE10F3A5
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; t=1796065748; x=1797275348; 
 b=JDoz5157nu7U//UsM6mJp0/AhTNUCRbBdX6kLM5YuaBVdkXh4TBxTeWiFDgQAuasor0gbYhSW5c
 tOC3xBTDvT/+OrUj8l2VSUv63yU8KY5/a0LR9M0zTSEWBXbvD55+qjPeMaMkx9SIPgLi2nLJ/xnyn
 VEy0gKRaJh4Hx9jNL5pnJHmu6RcmLEKQJJYgAqgprZ3UKDN8oPMgDGIl8u9Pdg0sftmPlAJotFP3M
 CqAbEAxf/20Lsp4FQ8guYeAixVTWUU2ZeNbNpQ1jzBMKJS5mCTeetIPcPd65DsqaJM5zDqAUPI+x9
 lxShKPrgT6NS0Md4AhvPAIC4uGMzVAr2ABJA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 30 Nov 2026 20:08:09 +0100
Subject: [PATCH 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-bl-aw99703-upstr-v1-3-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
In-Reply-To: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1979; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=J2eTPek+XZSVt5xH6C0Fpkf2b7GTYSl6MLt4R1eLb4U=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrDcm0SYbwfRIwgm/1QjKkE8yEg7MV02QqGyVUC
 5dIw8Vha6eJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaw3JtAAKCRCEYUX6QCjc
 8SkYD/4vC14FnBJl4DdNs+Lq1HvwTfiEKcbPuUYFDhcxQvCIT2I8ogYB7FS2qPZjKfeQ5MEZJHc
 9/c1Ur4VhttEgzREFEDMlo+J/jFbN6TyvsdUGH7Y7o1p9LAG/qMnE9pdlo/QId+oK2aMKgMsN4R
 L8yGboTvkkAuw9YIfERWjcbFrO5kwhOxNdXi9dAdoAIeO1B49VU0nrMJVOAMfm0Trc0bCh3HFYP
 A9U8z76YaXp53k2ZFVz4EJZekmBSJEdDgu149jjPpb+N99RMH2X9LCNDZGV4Cd6MK6J01oe6olc
 SJgCtwKUdYBa+GyN2EIs68IJk+EfPASzMWNOa4Kek+NiZde6xlVJw7iwqGqAt51g2P/Cmi4lehg
 EYiyvzmX2emsjuW62XyqSwPZJRXn74AnCdirJmqJxRSpXPM1DYb4rVg4jeNmJvahd+cQJNKxBxX
 kIVSikbp1ZdRFo8gHukJEwR7VkR1VnRm3M5TqcWe0bRZioR6RCA2Fa7mJs7SKdwEX0QkjBWpIGf
 mAPV9fZP23xTq8i9UUGtRFClTkmWnyGLuhdqQOVm0Q/e4q7JStjKEuKQatf37AxGCJs0cID/2Sp
 GrUUpAIM4HFxg7F0MtvaGzwFxFcMqki5a9fZ0r6aweChSKaftonKPWptxpUu6boppSzRX+3/P1t
 IQRwVr3EHw2/D8Q==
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the backlights for Kobo Clara 2e. The device has two backlights
with different color temperature.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi   | 34 ++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
index 6f2deb366e029..6b60c94e21579 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clara2e-common.dtsi
@@ -53,6 +53,14 @@ memory@80000000 {
 		reg = <0x80000000 0x20000000>;
 	};
 
+	reg_bl: regulator-backlight {
+		compatible = "regulator-fixed";
+		regulator-name = "bl_power";
+		gpio = <&gpio5 13 GPIO_ACTIVE_HIGH>;
+		startup-delay-us = <20000>;
+		enable-active-high;
+	};
+
 	reg_wifi: regulator-wifi {
 		compatible = "regulator-fixed";
 		regulator-name = "SD3_SPWR";
@@ -80,7 +88,18 @@ &i2c1 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "cold";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 };
 
 &i2c2 {
@@ -90,7 +109,18 @@ &i2c2 {
 	clock-frequency = <100000>;
 	status = "okay";
 
-	/* backlight aw99703 at 0x36 */
+	backlight@36 {
+		compatible = "awinic,aw99703";
+		reg = <0x36>;
+		vin-supply = <&reg_bl>;
+		enable-gpios = <&gpio2 10 GPIO_ACTIVE_HIGH>;
+		label = "warm";
+
+		awinic,ovp-microvolt = <24000000>;
+		awinic,ocp-microamp = <900000>;
+		awinic,channel-mask = <1>;
+		awinic,inductor-nanohenry = <10000>;
+	};
 
 	touchscreen@38 {
 		compatible = "focaltech,ft5426";

-- 
2.47.3

