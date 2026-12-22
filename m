Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31ACF606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCkyibvR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D4AC10F0A6;
	Tue, 22 Dec 2026 22:32:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA60210F0A9
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:32:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 382D560DEF;
 Tue, 22 Dec 2026 22:32:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797978752;
 b=vAqe0CfDOp5qMYLgzL74XNPIQ6fxOMZwb4PTKW0YafYTZrDf0orTBWnCmLp6vGNNui72
 5pj/8oEqr3ycOOChPH1MxEvj+EVrg583lwLcSB68jK49q+cashl5M6CxQygWIJ6C+CGwi
 o+4/b6f+24c9/L1WvyL7qtivfU1uoteIbCvajeqDcrHQmtVSMLYUqe/i5+4xRFv/7OpDf
 QYj6jsfHfZt/1+sG3/D5UL7k9h/gqZfbCOsI9SjerRIubfItYbx2sL1Coh1BWqEUmm15o
 NxBVPYZ3Q3dxeEZqT9sct7d1F0N7wNP4x/qvh273nbu1wK9ncQSNM5Uq2gQw90d6s4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797978752;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=QSWQFFCxlXO3xtd1ZEWpOLKSyVdLete0Cx0X5yQteqI=;
 b=cfJexT7bBuR/skdB3d8gTO3y/f8pEDfjmNeVLqVSg4xx/69wNBsqAd7nxXnTAZNj6AW2
 ywopeTJmmrrdKknMYVWveU/uqyMasZdS7ydLsb/DUfxmdhceGSRBvQECaNHro/BSXEBdZ
 7bu4CnAi2fsu4nSfT62Fuq5OQOR2snLDl29qRgqnP4wti0lWOFxmx9roKSf6fPvcFMrFK
 xvyIgeI9mYfMNqkjvyli/FN73LKXYfblPK4yiJRvDny7QJDouJPfDtwFhNBYn0QxNoUtJ
 F2bDCS6fDEIHbLzw7vBLfJYVtTq/1QyFEPVKFH49sXSHy0D/fe1b4CbZ3p/dG+bbPSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B0F9D1F00AC4;
 Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797978752;
 bh=QSWQFFCxlXO3xtd1ZEWpOLKSyVdLete0Cx0X5yQteqI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ZCkyibvRa0qDv3RnCa35SAM6LD++E+uZa9D7tt9jkvAbdmmyxZ1ogLsywwQQbKwiu
 F2vpwqJqHOQbGI3fbGVQQsKqJplFFayvYkA7xBCtt74k6K99NV93Lf8NiHzJUMJuy5
 pegixb3HTGcD7TirYH3mAbTtBkwDprrLmQQnfrMDioZjruQv4utZtTXQputQJAiQ3d
 0j7nKJGe7HDU4yHXjrcaVQ3NIpQxp9s/1/nQqXFzlPgw5d8uy0CK8Zi0INZxU3V6c2
 r9PmVWaw0xv0M7smNI5IFfxPYXyRatrBOz5YiSbNAoqTFa3RV5n33UfjZIw/7AQ/8i
 tSisyehB7rnfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3669256BC3;
 Tue, 22 Dec 2026 22:32:31 +0000 (UTC)
From: Ronald Claveau via B4 Relay
 <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 23:29:55 +0100
Subject: [PATCH RFT 6/7] arm64: dts: amlogic: gxbb: add VPU clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-aml-drm-to-ccf-v1-6-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
In-Reply-To: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Lucas Tanure <tanure@linux.com>, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1768;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=DJ/VJ4ml3kF1KSnsA1FSg7lCqBxb/6Xs1cNcf66GdMY=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWr6p5iWelTCbv35nAf3JKlM/Egoe5vQ88rxs18Cd4f
 Dp2kCeio5SFQYyLQVZMkaV/ruWJd5ePnvm6Rz0FZg4rE8gQBi5OAZjINDWGv5Ju8+2Pra0vuM+j
 b9O53NsiPWvTvyXvvrQFzhRx07mXt4WRYWLrXanIkh9pVYlKc3rcV2iVa204q/wl593s4Nsvv20
 /yAoA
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the video clocks the VPU driver configures through the common
clock framework: the HDMI PLL chain, vid_pll, the VCLK/VCLK2 dividers
and the ENCI/ENCP/VDAC/HDMI-TX muxes and gates.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..86d201ace240 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -895,6 +895,28 @@ &uart_C {
 
 &vpu {
 	compatible = "amlogic,meson-gxbb-vpu", "amlogic,meson-gx-vpu";
+	clocks = <&clkc CLKID_HDMI_PLL_DCO>, <&clkc CLKID_HDMI_PLL_OD>, <&clkc CLKID_HDMI_PLL_OD2>,
+		 <&clkc CLKID_HDMI_PLL>,
+		 <&clkc CLKID_VID_PLL_DIV>, <&clkc CLKID_VID_PLL>,
+		 <&clkc CLKID_VCLK_DIV>, <&clkc CLKID_VCLK2_DIV>,
+		 <&clkc CLKID_VCLK_DIV1>, <&clkc CLKID_VCLK2_DIV1>,
+		 <&clkc CLKID_CTS_ENCI_SEL>,
+		 <&clkc CLKID_CTS_ENCI>, <&clkc CLKID_CTS_ENCP>, <&clkc CLKID_CTS_VDAC>,
+		 <&clkc CLKID_HDMI_TX>,
+		 <&clkc CLKID_VPU_INTR>;
+	clock-names = "hdmi_pll_dco", "hdmi_pll_od", "hdmi_pll_od2",
+		      "hdmi_pll",
+		      "vid_pll_div", "vid_pll",
+		      "vclk_div", "vclk2_div",
+		      "vclk_div1", "vclk2_div1",
+		      "cts_enci_sel",
+		      "cts_enci", "cts_encp", "cts_vdac",
+		      "hdmi_tx",
+		      "vsync";
+	assigned-clocks = <&clkc CLKID_VCLK_SEL>, <&clkc CLKID_VCLK2_SEL>,
+			  <&clkc CLKID_CTS_VDAC_SEL>;
+	assigned-clock-parents = <&clkc CLKID_VID_PLL>, <&clkc CLKID_VID_PLL>,
+				 <&clkc CLKID_VCLK2_DIV1>;
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
 };
 

-- 
2.56.1


