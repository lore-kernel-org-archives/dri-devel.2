Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C798606A686
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 21:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbyR9THn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BD5B10E5FC;
	Thu, 24 Dec 2026 21:24:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70A0C10E603
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 21:24:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B30D6110E;
 Thu, 24 Dec 2026 21:24:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798147456;
 b=O4SyO8YgF+Vv579hGiuEyBYJd4MfWnWvZdFdzUQ8AEGxmHqpkn+rl1GT0PTfVOjdM2nj
 pNozYHbBUwsnsxfdEkQFcntsxiYZz5X/5L7P53aqmxYTmQSrBcfVYHSWIWC0Htv1kkFD0
 J81j2YlWzGGHiH+ktRWSgj8D0ZycubkIN3Y0Sx/kesK/DDRj5UrplZVd8stHNwv3n0i1T
 S1R+0n11WrtNRFtzn1Rs3tUHBmDdFF6F5tux0/5648wx+HqBUmdwYUUn1VM9dir7XQSRw
 67Xz6XcfxtEabjRg96PcxrNImMVFqZdSzm12qu8iB1Ca8e+uCr3DXM1E0qKTGfsXSfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798147456;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ojU/J3QOqFp7UkrPhQX3qwoD2peclKKwNrpp6dBE4b0=;
 b=AAyMoqmJcrWFmK8rOI6z0MWjTHd6eDESqf0zAT77BnZzvqGyBjI45VosgbUsEkvKw2ut
 5hgWVllOIZWULI2ReFGgstvHi+TV/nNOlXNOrZ3wI0aYi25Un75V+qWpDWCUlWZvKCcx3
 AwNHJr2JxLDODstoHZ9FyNt3/iU43ZnFQU/KYUkHUcNalmNGQdwpVO9FylS5QqbhAIQDU
 D5Sy5hUA2JmRiT6w1NefEiSpJr/gtXs2KhSBdPVmtAvDoewDZmT7a63JAHKV/zwa+xlda
 N2sZqyFZrSu6wRdmNdLmcZ7opNvAQYlYwkIf+dWWUJguGRO4p+r7XVSYwcxL9201I5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8BD651F000DD;
 Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798147456;
 bh=ojU/J3QOqFp7UkrPhQX3qwoD2peclKKwNrpp6dBE4b0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=dbyR9THnWvhv1twaLScoAU+85qhphABcl3i8ja7VR5+Hm3rs36T95AUDlJlTy9Xa2
 7+lhED9UAR/PPMgASMMmhH0yqtWx+am6JxOiiFDfnCrfn7GUSC0qskecOtCu7xsIog
 ceWmpfEkyQzk1C+Ym/Hu0xoGKeA2nacMrx00bTqt7pbGJiHZESKo1GxHvJtBNQ6Bu+
 bRuUqabaYIzcA/1xoMRDoVqT2H2sibtKusHivN225M1MRxjSaz0ZQjAl40TvToaBh1
 HjlKOdvJi44s9UJM0oBhere6hpMpyry9m2L0pPl4Mw6DezzWLsn6fT3xR3vUp78VMU
 6SnqRKr6QWQIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 146DE576CA;
 Thu, 24 Dec 2026 21:24:15 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Thu, 24 Dec 2026 22:24:12 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable display
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-gts9wifi-enable-display-v1-2-59c9ce2acecd@dxdmail.cc>
References: <20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc>
In-Reply-To: <20261224-gts9wifi-enable-display-v1-0-59c9ce2acecd@dxdmail.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147453; l=2750;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=xLFC0pKQMtsCM4jkiTKIeSkfYnE7ELoQYNEt4Ib7Fmc=;
 b=1V4tmjOJPTILjurG+bqYrfVCGFZyu6Wc89tbGPIL19ZtK1NVBEXSDJCH+VYm7ZYIrWEvLZESJ
 wEDiN+MZd6VA0qkdZV+Un20Sh5j/pgacIsUtwlV+5xAMvfmuOiBjw4p
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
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
Reply-To: nacht@dxdmail.cc
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nizat Mikayilli <nacht@dxdmail.cc>

Enable the display controller and describe the Samsung AMSA10FA01
panel on DSI0.

The panel's vci is switched by GPIO 187. After turning it on, the
bootloader and the vendor kernel set up a MAX77816 boost over I2C.
There is no driver for it, so leave vci on.

Drop the dispcc override, which was only needed for simple-framebuffer.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 .../boot/dts/qcom/sm8550-samsung-gts9wifi.dts      | 68 ++++++++++++++++++++--
 1 file changed, 63 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 4416d481eb76..352ac0b4e20d 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -79,6 +79,16 @@ switch-lid {
 		};
 	};
 
+	/* Kept on: the MAX77816 boost has no driver to set it up again. */
+	panel_vci: regulator-panel-vci {
+		compatible = "regulator-fixed";
+		regulator-name = "panel_vci";
+		gpio = <&tlmm 187 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	speaker_vdd: regulator-speaker-vdd {
 		compatible = "regulator-fixed";
 		regulator-name = "speaker_vdd";
@@ -473,11 +483,6 @@ vreg_l3g_1p2: ldo3 {
 	};
 };
 
-/* Keep the bootloader-initialised display clocks for simple-framebuffer. */
-&dispcc {
-	status = "disabled";
-};
-
 &gpi_dma1 {
 	status = "okay";
 };
@@ -678,6 +683,45 @@ &lpass_vamacro {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vreg_l3e_1p2>;
+
+	status = "okay";
+
+	panel@0 {
+		compatible = "samsung,amsa10fa01", "anapass,ana38407";
+		reg = <0>;
+
+		pinctrl-0 = <&panel_reset>, <&panel_te>;
+		pinctrl-names = "default";
+
+		vci-supply = <&panel_vci>;
+
+		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel0_in: endpoint {
+				remote-endpoint = <&mdss_dsi0_out>;
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	remote-endpoint = <&panel0_in>;
+	data-lanes = <0 1 2 3>;
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vreg_l1e_0p88>;
+
+	status = "okay";
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_default_state>;
 	pinctrl-names = "default";
@@ -905,6 +949,20 @@ hall_cover_n: hall-cover-n-state {
 		bias-disable;
 	};
 
+	panel_reset: panel-reset-state {
+		pins = "gpio125";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	panel_te: panel-te-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	tdm0_clk_active: tdm0-clk-active-state {
 		pins = "gpio126";
 		function = "i2s0_sck";

-- 
2.56.1


