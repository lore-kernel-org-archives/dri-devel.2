Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E577B606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxsoOwuT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2399610F0A4;
	Sat, 12 Dec 2026 20:46:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8672510F0A1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:46:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DE86461DC1;
 Sat, 12 Dec 2026 20:45:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108359;
 b=yFA824jriXqOmWzzf8HmTp+v3KZ8qIlcYCVuxI4o6uTPvJuTEJXFT2AptypXyC/K0GgK
 Ea8fX5mgJvEh0YL1DIxYEmgldSzOoguOpW8D5HT2vKdJZULQW/zE/Q1PokZHtGam0q1QN
 n3q8KHqBRG9Hj1c/0tiVI57Iw8M7R8mjATbPzNHitL0nTeJLThtLOxQR4/L8Km17E4i8p
 Q89I30W8Ul22q5s0kCMuNQGB7A3EQxcxvtylgvsymMctj5s4zQUNySggDrA4PkJQr6IGW
 HQlJJinxqsvS2GYV6HQUQQVLKn6rnakGnkrkYSieExbb9uFjnhx2BJIRUxEsRMkgTZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108359;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=H1tLE+aaGn0vRM1ppbdG15oHH8FfjNS6QJ/jefyuz0s=;
 b=VikOBwAPiAqXTRw4naVsRtyFBfiGNRpUB/WVWRMGPhdElHg1fjl56MEXWJew0FtIMwpI
 aKYXoCZcZ19JC0HI16stl486JNn3/IAqMKvU9S4YfcLbdIAB5kBUaci3r5uZlmkPN13dV
 p8CyZmcCWTy63LJXT6JPlgmNSyw/ouacyGurVT9s/AUbqpl7MMdmC8/zMNckCruvc4X7R
 +Gzm5flZt8MuKKLKECtZklsRZJwphMokIYzV5qYPB14+jqJ3jPK+4wdf4x5VZ8txO2XR/
 fbhz0YCBPx3v1t06+Xe2iXowNuFrpNUeV07qfs24hk2fVMc4abysRPIWoknTu92G+bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D022B1F01571;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108359;
 bh=H1tLE+aaGn0vRM1ppbdG15oHH8FfjNS6QJ/jefyuz0s=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fxsoOwuTMI8GZlNYuJWLmHvVMg4LlAcJJht1umyFk+idNJ9+Sc9xRnh2JYmz3CSj5
 nXZmSawE0g3tgzsmOiKD0QW50h+xPuQ67kwuVlRK8m7aJcJhbyigC81t4RPQniWYef
 h1ayZUVmBB9S6RuLIkV3flYJJ73UZIzapcjj5ElwJqUo3fY/+nJTtuiqZH5KEbZ1u+
 vB1uh8q/QoxDHQY5+xCMCVFWitOutKrG6Y1jt3WM7YZKhCzTk7ybdkfRg5gFZjseod
 WLiUFJcdD86x46pZ0nIXv0f27sLMThuXmzAm2jj9FvAZ3/uzJ7zytoajiEQZrOd6ns
 Tr+9mGsnqnyeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 38FB0530A9;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:12 +0100
Subject: [PATCH RFC/RFT v2 15/18] arm64: dts: amlogic: g12: add VPU clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-15-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2158;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=jqgZBUe+aEHyazfVu0cDH4bvPnraTnRwjXA9GnIR7tI=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspqqTq8Q+G5Yt3jndyCbevOTA19X90vffGm8q9DNbv
 7jFcqFYRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRO42MDBeM2xXFxCUk/swI
 irE4+W9204qZ/QvlZJ0PlD4sXyon8paR4eb1i9bqcm3JX97UPTsWLqr8cIXHy/VLvx6p61TcPfU
 2GwsA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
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
Reply-To: linux-kernel-dev@aliel.fr
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the video clocks the VPU driver configures through the common
clock framework: the HDMI PLL chain, vid_pll, the VCLK/VCLK2 dividers
and the ENCI/ENCP/VDAC/HDMI-TX muxes and gates.

This covers G12A, G12B and SM1, which share meson-g12-common.dtsi.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..872b2a430361 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -2172,6 +2172,26 @@ vpu: vpu@ff900000 {
 			reg = <0x0 0xff900000 0x0 0x100000>,
 			      <0x0 0xff63c000 0x0 0x1000>;
 			reg-names = "vpu", "hhi";
+			clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK_DIV>,
+				 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK_DIV2>,
+				 <&clkc CLKID_VCLK_DIV4>, <&clkc CLKID_VCLK_DIV6>,
+				 <&clkc CLKID_VCLK_DIV12>, <&clkc CLKID_VCLK2_SEL>,
+				 <&clkc CLKID_VCLK2_DIV>, <&clkc CLKID_VCLK2_DIV1>,
+				 <&clkc CLKID_CTS_ENCI_SEL>, <&clkc CLKID_CTS_ENCP_SEL>,
+				 <&clkc CLKID_CTS_VDAC_SEL>, <&clkc CLKID_HDMI_TX_SEL>,
+				 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>,
+				 <&clkc CLKID_CTS_VDAC>, <&clkc CLKID_HDMI_TX>,
+				 <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>,
+				 <&clkc CLKID_HDMI_PLL_OD2>, <&clkc CLKID_HDMI_PLL>,
+				 <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL_SEL>,
+				 <&clkc CLKID_VID_PLL_DIV>;
+			clock-names = "vclk_sel", "vclk_div", "vclk_div1", "vclk_div2",
+				      "vclk_div4", "vclk_div6", "vclk_div12", "vclk2_sel",
+				      "vclk2_div", "vclk2_div1", "cts_enci_sel", "cts_encp_sel",
+				      "cts_vdac_sel", "hdmi_tx_sel", "cts_enci", "cts_encp",
+				      "cts_vdac", "hdmi_tx", "hdmi_pll_dco", "hdmi_pll_od",
+				      "hdmi_pll_od2", "hdmi_pll", "vid_pll", "vid_pll_sel",
+				      "vid_pll_div";
 			interrupts = <GIC_SPI 3 IRQ_TYPE_EDGE_RISING>;
 			#address-cells = <1>;
 			#size-cells = <0>;

-- 
2.56.1


