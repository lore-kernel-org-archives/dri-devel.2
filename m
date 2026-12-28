Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF76C606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=uM5UYOlI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 425CD10E0D4;
	Mon, 28 Dec 2026 11:24:09 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5F0210E0D4
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
 Reply-To:Content-ID:Content-Description;
 bh=3DMCNGi85GfC6m8hSkK/F3Qt+DNiJocemIhN+XRWY/k=; t=1798457042; x=1799666642; 
 b=uM5UYOlIp2O9j+7t6i69gQtp1S4iuLu2e01d3/D/xhmuV9DLjfVxYm6bzLQOBCFTcXEsElMni7e
 BHyuTDZTu27PGV599DfQz4ab08lMmJNRa3DwFXMtTWpxxImMYQ9+Lx+L+UnJKw5h/hiBxIfQ3k/C8
 R5bRfr9Hd7BDkjgm/OI/TWmVrXOi75ZfO1HJRMmbLZ5k8KliTUg9jklTTKnd4NtKxwAOJBAcuW52T
 PT16wzOhe8ryD/R9CE6ZdfF2iMsjUBVjaak2q2+oGNmKqPfEWX2KWJ+8NE3v1ipaTnjWZOK1kL7HT
 emdR9NiZX1uxEajYKVf7XyDJ/3fmFBgPBUfA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:03 +0100
Subject: [PATCH v2 10/11] ARM: dts: ti/omap: embt2: add eeprom
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-10-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1587; i=andreas@kemnade.info; 
 h=from:subject:message-id;
 bh=OFlXUWqyl8HmlJey5TRT9+HLZu48PAZ4eVLwJrX3Hi8=; 
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOwFSftUxGjlRlESJ/WnZwwLP9jz+vcuf7tW
 b3QwA9/MWeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDsAAKCRCEYUX6QCjc
 8V+zD/9ENL7x/rj7PsMbaDAUuaVf29nKgj3NpUh0a0DP6nGm93vWa0vE/W1MhxRVwA1xxqd8VDj
 7tZgnGXrbFPN/NKp+zzt17cbqzQFLQkZXAIdtTLGvqjHcqV774GafUuZ9M3Wik1YcZTr/3PDL51
 EBOQK0KWK9NxvYeRKG2458mike6AHgD5AjH+/FxhGeLM8f5ZwxizlrDHnqdRneN4nxUPBDDcQts
 OyHlXv0AQ1wontxuha12WG/q5iHb+FUJThnQYOz+t2/CXGECg6DEmvwY9WMDoz4EuxKvAkgZ2+Q
 VRuR26LzlRPumUjyhbzKKCBbvKnIbAx6P9X67jQnM4u1VLN5r6Nh+uuvO54NEzZmgEHikXGmY/B
 LSr6D92Ud9GUGfz0U716OXYsjDx0ygxA0zbd9M2wjT2s9OHPZMxEv5JCHqHZFF6BMyuOxxfYDUC
 LABu7vRiExbGX6tTqz+jvyZmy3KF+f0Y0CLdES1xtdTDzC+1V9FYIe/tUVBD2s8RUK/8R3Fjj7M
 WEICa7JCDKZYqhJXur+YqglOZhl7hNBAqaGcz+mjgJl6tSiuQBpsIv9WCsHE5yKWArTyAFLS52P
 OikEhO+xAvMlZVlEvVSnZZ7dizasptshGB1GZYPEW8YG02AuZAWCLH5c+TBW8g3IcSKB4qHvugZ
 QzKsvZe3eo/8rFg==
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

The head unit has an EEPROM with serial and display init values. So add it.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts | 34 ++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
index d51913620f06b..8137792dfdf41 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
@@ -330,7 +330,6 @@ &twl_usb_comparator {
 	usb-supply = <&ldousb>;
 };
 
-
 &i2c2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c2_pins>;
@@ -350,6 +349,39 @@ gpio_head: gpio@20 {
 	 * and <&gpio_head 5> low
 	 */
 
+	eeprom@50 {
+		/*
+		 * According to vendor sources, it seems to be a br24t08,
+		 * but according to address usage there is something more
+		 * or bigger, so there is some incertainity here, just
+		 * stick to the nearest defined compatible.
+		 */
+		compatible = "atmel,24c08";
+		reg = <0x50>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		read-only;
+
+		nvmem-layout {
+			compatible = "fixed-layout";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			panel_left_config: config@0 {
+				reg = <0x0 0x100>;
+			};
+
+			panel_right_config: config@100 {
+				reg = <0x100 0x100>;
+			};
+
+			serial-number@204 {
+				reg = <0x203 0xb>;
+			};
+		};
+
+	};
+
 	/* at head/glasses */
 	mpu9150h: imu@68 {
 		compatible = "invensense,mpu9150";

-- 
2.47.3

