Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B89E606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YERIT+iI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EB7F10F0A9;
	Sat, 12 Dec 2026 20:46:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC57310F0A5
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 20:46:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4CFD1612F1;
 Sat, 12 Dec 2026 20:46:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797108360;
 b=SIu05dSbtFYwAEZAUlWYGsCRI41WbsnIWfW6JumREt4bxWo5a1hB+iJXWuNqsNVahayU
 3B6nJ7ZeXxJ3Nl9iatvQ/BkEtYvML5fJA4QluksW90s28ipNu6UrZjuuBzyudAngSJONa
 1s3ovEnNcwDb1Urr8NQVSUN5i/ftSCDEmmGVkIPAUgtxsAoqL5wisElRCaLJVXHF1viO9
 qi65AE+Yv8+9EFKLlIRgN4L2m+Tq9+6MWymgHutF3qEA0ifYDJZHcj7cotgXFxNrVxXvX
 Cvs+T7P8D4XtywQpBwuAdGUcO6k1b2zOLEft7ymFBKgzRgI+Z+M3dNi+oY4Af7j3G0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797108360;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=NA8PgOizZKxSyuve8LctZfeen3W1pozaAHGGC9MReAk=;
 b=LV2BeH5jYTvd7xWDQO+ntqa4otAw8K74/CYBDXZowkMCEPb4Lx0NWw4D0b3se8RMMAHk
 7R2HDcNz9dHiTusi3zKY4GP2kAzj+PLV0cyEH7kwVw3FIPoUwluMFQqceqOmJ4btog4Iq
 iWZzUTaCf5ysvWvgn+stx9dHwEWvWP/kNro89r2FZSa3ZxzCpOko7yP/PqBCXH5IkreSV
 61a4W6TDGQu7jcFVG9NTRyRHkwvtaQrbr83GJiLC5XO4thctAq4qSYOpEcFzXB38zbRj7
 K04J/VBaSM0u4FU6ebElUJmmxoPxfRKLrxQDgZaINMuKcOJA57w1+lUAeF8/SNo4jeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 414F81F0157E;
 Sat, 12 Dec 2026 20:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797108360;
 bh=NA8PgOizZKxSyuve8LctZfeen3W1pozaAHGGC9MReAk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YERIT+iIa4IBQTIXl4PCYNaKvpNaStL6rvRkIWjebJtT5yHv/VRvSkQAH1mVzJyxw
 OBZRJT/l1kqjx36kHbCqtvNiiN6c/aKHMhXKpZXJgRi4Qs9RvjgkIJeI0iJZKN10zS
 Gl1BH/hn2NjvSkgekU6tdcwjOrFpkQsy9Ih57wr+CX5z+muf9p8RHwkenkSycj7n4w
 7QjR/3DgF4PN2Bo+rNMm0sUIZxMGTkmThDgy3fSWLVfrqug43jBscknh9nXUvSQKr+
 sogDfJniLwltjgTKTjHm8YbhWM0I8V/deorlzZuYaUTVI9QJTRSlK76lTxacmpduXj
 1iNrit8TcRZYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 927F6530AF;
 Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:14 +0100
Subject: [PATCH RFC/RFT v2 17/18] arm64: dts: amlogic: gxl: add VPU clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-aml_pll_clock-v2-17-e23b60e8a3d8@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1897;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=yjbVF4xYg0PIeyfiuWivwu92IFMUlyxQUz/5Zph0j14=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bsppodRevLW3mU7Lf3FRbwL783rfXgjVWrhVa8uPrSf
 E/mjLTOjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAi3G8YGaYHVzt8qdw0JzJh
 62OJp0a/as67qqx36jf04dC2e8A+w4WRYemqC7LNBw99aTqdmCOx+ylryU6fhbccagsFnoooqHf
 9YAIA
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

This covers GXL and GXM.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..cdb8ee11bbcc 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -965,6 +965,20 @@ &uart_C {
 
 &vpu {
 	compatible = "amlogic,meson-gxl-vpu", "amlogic,meson-gx-vpu";
+	clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK_DIV1>,
+		 <&clkc CLKID_VCLK_DIV2>, <&clkc CLKID_VCLK_DIV4>, <&clkc CLKID_VCLK_DIV6>,
+		 <&clkc CLKID_VCLK_DIV12>, <&clkc CLKID_VCLK2_SEL>, <&clkc CLKID_VCLK2_DIV>,
+		 <&clkc CLKID_VCLK2_DIV1>, <&clkc CLKID_CTS_ENCI_SEL>, <&clkc CLKID_CTS_ENCP_SEL>,
+		 <&clkc CLKID_CTS_VDAC_SEL>, <&clkc CLKID_HDMI_TX_SEL>, <&clkc CLKID_CTS_ENCI>,
+		 <&clkc CLKID_CTS_ENCP>, <&clkc CLKID_CTS_VDAC>, <&clkc CLKID_HDMI_TX>,
+		 <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>, <&clkc CLKID_HDMI_PLL_OD2>,
+		 <&clkc CLKID_HDMI_PLL>, <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL_SEL>,
+		 <&clkc CLKID_VID_PLL_DIV>;
+	clock-names = "vclk_sel", "vclk_div", "vclk_div1", "vclk_div2", "vclk_div4", "vclk_div6",
+		      "vclk_div12", "vclk2_sel", "vclk2_div", "vclk2_div1", "cts_enci_sel",
+		      "cts_encp_sel", "cts_vdac_sel", "hdmi_tx_sel", "cts_enci", "cts_encp",
+		      "cts_vdac", "hdmi_tx", "hdmi_pll_dco", "hdmi_pll_od", "hdmi_pll_od2",
+		      "hdmi_pll", "vid_pll", "vid_pll_sel", "vid_pll_div";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
 };
 

-- 
2.56.1


