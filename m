Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9EB606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qBGBs3MI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35B7810F893;
	Mon, 14 Dec 2026 17:24:07 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73D6110E8F2;
 Sun, 13 Dec 2026 22:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hs
 q/Eqabfua7WKOZjKc1lDuX2znpN/kvygseYa6PjV0=; b=qBGBs3MIpVkTLkm/RY
 wPbdTxJg7OiIHfH8fCOGp5KU1UVhPDVHVpeFLUGAbFTU07pVL0h8fyc11DFgUXXw
 6ANuUx/Ef3uN+u7W8qObvl5V5fcuvPkJXBzZ3wBMKnko9ujucxfU8JXbjU+Lgntw
 Y6jBV6Dn24O2DANtzxGJk4IME=
Received: from localhost (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3v9X8HR9rE49_Pg--.65338S4; 
 Mon, 14 Dec 2026 06:36:47 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, andersson@kernel.org,
 konradybcio@kernel.org, sboyd@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, abelvesa@kernel.org,
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yong Zhang <zy349931@163.com>
Subject: [PATCH v4 2/3] arm64: dts: qcom: reparent the DSI link clocks at
 runtime
Date: Mon, 14 Dec 2026 06:36:42 +0800
Message-ID: <20261213223643.15250-3-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213223643.15250-1-zy349931@163.com>
References: <20261213223643.15250-1-zy349931@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3v9X8HR9rE49_Pg--.65338S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ary5ArykZFW5ZFWxJF43ZFb_yoW3CF45pF
 y7Ca1agws2va4Ygry2yrnrJry8X3s7Ka48Jasrury8AayDAFykWrZrKFn2ga4qkr1kZ3y7
 XFy5JF1xJrWrZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zi-eOAUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QAqL2sfHgDuMAAA3Y
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DISPCC byte and pixel RCGs are reparented at runtime now, after the
DSI PHY PLLs have been enabled, because the mux update cannot complete
while the PLLs are off.  Drop the assigned-clock-parents from the DSI
nodes of sm8550, sm8650 and sar2130p and pass the PHY PLL clocks and the
RCG clocks to the DSI host instead.

The bonded dual-DSI board that pointed the slave's link clocks at the
master PHY (sm8650-ayaneo-pocket-s2) provides the master PHY PLL clocks
for its slave host now, which the DSI driver picks up through the
per-host clocks.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clocks
work as before.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi        | 32 ++++++++++++-------
 arch/arm64/boot/dts/qcom/sm8550.dtsi          | 32 ++++++++++++-------
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts | 15 +++++++--
 arch/arm64/boot/dts/qcom/sm8650.dtsi          | 32 ++++++++++++-------
 4 files changed, 73 insertions(+), 38 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005..60f99ae21 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -2228,20 +2228,24 @@ mdss_dsi0: dsi@ae94000 {
 					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
@@ -2324,20 +2328,24 @@ mdss_dsi1: dsi@ae96000 {
 					 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 03f6d40ed..0b4d3abd6 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -4294,20 +4294,24 @@ mdss_dsi0: dsi@ae94000 {
 					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
@@ -4389,20 +4393,24 @@ mdss_dsi1: dsi@ae96000 {
 					 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
diff --git a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
index 48fbf0650..cb4de399d 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
@@ -1229,8 +1229,19 @@ &mdss_dsi0_phy {
 &mdss_dsi1 {
 	vdda-supply = <&vreg_l3i_1p2>;
 
-	assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
+	/*
+	 * DSI1 is the slave, its link is clocked by the PHY PLLs of DSI0.
+	 */
+	clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK>,
+		 <&dispcc DISP_CC_MDSS_BYTE1_INTF_CLK>,
+		 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
+		 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
+		 <&dispcc DISP_CC_MDSS_AHB_CLK>,
+		 <&gcc GCC_DISP_HF_AXI_CLK>,
+		 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+		 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+		 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+		 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 
 	qcom,dual-dsi-mode;
 	qcom,sync-dual-dsi;
diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 86fbb0fd6..c3af670d3 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5771,18 +5771,22 @@ mdss_dsi0: dsi@ae94000 {
 					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
@@ -5868,18 +5872,22 @@ mdss_dsi1: dsi@ae96000 {
 					 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
-- 
2.56.1

