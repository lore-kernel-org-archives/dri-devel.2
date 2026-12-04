Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863D9606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=JsIgi253
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16ECA10ECC1;
	Fri,  4 Dec 2026 21:46:27 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A28B10ECE1
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 21:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=uZEk0F3W1xs36PeUe+Eg/I+tB2jW5kRot58KtaVO5Pk=; t=1796420781; x=1797630381; 
 b=JsIgi253xtk3qv21d98mBXiQnc2r0CXSLWDPWVDJF9KDaEPnDR6FjP/O6K1LZNwDNEoFzRgHkT9
 y8O0iQdKqNH+q2t1PHFBQMr2b/R3qA0hof+YyKDFd8ONnnWW6e9VHYrhJY4f0stnPdlHrVgnBWEl+
 aiMKZtoRgS72wYQsjeucyQt+L94VX5VSRQJ2qjyd8dJOWWfgEo6Rr1z9d6zw9XI4EZLvRp9cwoEaW
 FEywKBHJQHMb3yNCM4zCki5YeUOn2P6G5VRI+CVP6eRba+CknK4NOE28vUYpWzZP80Kz03Rrs8ZuD
 PiT8tQdLfjgI7kvw9mog5zn0Atdu1u9K/K/A==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Fri, 04 Dec 2026 22:44:08 +0100
Subject: [PATCH v3 3/4] ARM: dts: imx: Add backlight for Kobo Clara 2e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-bl-aw99703-upstr-v3-3-b98b78720ac2@kemnade.info>
References: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
In-Reply-To: <20261204-bl-aw99703-upstr-v3-0-b98b78720ac2@kemnade.info>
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
 b=kA0DAAoBhGFF+kAo3PEByyZiAGsTNJOjIL6Mo1zD2ouNXOUMvztxrMdQOUVeUfrKT1gcbsp5l
 okCMwQAAQoAHRYhBNjrEJkvRMQTVcd8WIRhRfpAKNzxBQJrEzSTAAoJEIRhRfpAKNzxrocP/12l
 7oFf9Izktrk6goo5A12BkVhz5qpWVCLz02hcyQztc0FOJ0qigoGEipolawDj7F5bF/XWqYANzlV
 Czld3/rkyDnILL97vN/Zm9DiJ366kdYNRO2vPlfQkr1bzyZhQZDoH/HRjr+Biz7h4uZuEN/eU3z
 SEIG422teUX92ArUiLU8JtwsyviMLyFPP9C3JRhSSaxM1w7dz4v7OziiGieOvLzhkxhk1IjfD94
 L/YxmHGdg33QQcRHL6886SV0FEv64iuS245TRhUV8f1w+VSz4Q1yoxBSeMnrQGSKn6V/GR6FVUf
 hs+SOqTAV1LMf+WX+pv20+X/+UrJIJkA5zaJfv1xtBJQN6Dpk83O/lh00EqmvnjtTjLZ4miJw1L
 lxW8sqat4EbVE6/YDd2u3+9Nezfj/2WGBl85Z6L0Hm9iNJQSOMt0tMlOnVBUQCi8lix6HgRAdsT
 xZG0z/QLhtzVNRcsv6Nkr/IuzKyDkswxRiRcl0pwO0LUBQgLqSACh5P5MsGgOAvWlpvetnhfW1N
 RYQ4jXFwvijP+k8LLyoA2sQQBpk5FU/Qx+Te/bR+t6Ga6jJj9HRujGhCcAA+3Qd5jjOb1ytqNiM
 e8zu4kMkZL/ia+kreQknX7MsW8MAr4kTlE0ClUav9iqasCN3O8M4YnwVWsee8CyxVpcIs9XnH8P
 DZo5g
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

