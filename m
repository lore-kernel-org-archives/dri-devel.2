Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4191606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=QZIBrKOP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A9BF10F7FC;
	Tue,  8 Dec 2026 07:54:19 +0000 (UTC)
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97C6B10E271
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PIs877i+70rxvurjERKbtISD9EUqH09hk/Kb26rqxDk=; b=QZIBrKOPIDYni6a3C7nAZ7piby
 kNbN5LlOeaAU6YyewGpvYGzLGf1+Sxwyv7uwOqViLpvoOCaCO+VDcYEOjIQnlqipbZG15Xo+EMKZQ
 QnbmOljkLymVsmGph5FbcFjKGFVP2JwNR28yD+PS6P1RpJFv12tMY7BuU18Mpa/Rw3nlnUjD7O6uv
 ISnplpKXXGOa1wUPd3ceZecS4FIdNKGSAjG0whqcIV8NU+YhpHDiW3xhoQNgzWHvKT9qwWtlqwVnp
 VM6Z8tLnnReI0M18OVjZbgc78ZIZYS4yrOnVsbtkl/B16oiBWsENnJcb5NhZr01I95e0bLmGotDWj
 DFe1AaqQ==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:37664
 helo=and-HP-Z4..)
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <andrej.picej@norik.com>)
 id 1xaq1X-0000000GtRY-2n5Z; Tue, 08 Dec 2026 08:54:05 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, kernel@pengutronix.de,
 Fabio Estevam <festevam@gmail.com>,
 Nathan Morrisson <nmorrisson@phytec.com>, Yannic Moog <y.moog@phytec.de>,
 Yashwanth Varakala <y.varakala@phytec.de>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 upstream@lists.phytec.de, Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH 2/3] arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for
 PH128800T006 panel
Date: Tue,  8 Dec 2026 08:53:40 +0100
Message-Id: <20261208075341.1718159-3-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208075341.1718159-1-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PH128800T006-ZHC01 overlays of the phyBOARD-Pollux and the Libra
RDK FPSC set IMX8MP_VIDEO_PLL1 to 465.5 MHz, which is 7 times the
66.5 MHz pixel clock of the previous panel-simple mode. The LDB clock and
the LCDIF pixel clock are both derived from VIDEO_PLL1, and the LDB
clock must be 7 times the pixel clock.

With the datasheet timing of 72.4 MHz, the LCDIF pixel clock can not be
divided from 465.5 MHz, so VIDEO_PLL1 is set to 72.4 MHz instead. The
LDB then runs at 72.4 MHz instead of 506.8 MHz, fsl-ldb warns that the
LDB clock does not match the requested LVDS clock, and the panel shows
flickering vertical bars.

Set VIDEO_PLL1 to 72.4 * 7 = 506.8 MHz and update the comments
accordingly.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
 .../imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso    | 8 ++++----
 .../imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso    | 8 ++++----
 .../freescale/imx8mp-phyboard-pollux-ph128800t006.dtso    | 6 +++---
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso
index 418c8536e791..ef1b2b855f4c 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtso
@@ -26,11 +26,11 @@ &lvds_bridge {
 	assigned-clocks = <&clk IMX8MP_CLK_MEDIA_LDB>, <&clk IMX8MP_VIDEO_PLL1>;
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	/*
-	 * The LVDS panel uses 66.5 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
-	 * 66.5 * 7 = 465.5 MHz so the LDB serializer and LCDIFv3 scanout
-	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
+	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
+	 * 72.4 * 7 = 506.8 MHz so the LDB serializer and LCDIFv3 scanout
+	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
 	 */
-	assigned-clock-rates = <0>, <465500000>;
+	assigned-clock-rates = <0>, <506800000>;
 	status = "okay";
 };
 
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso
index 559286f384be..cd0181fcb36d 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtso
@@ -27,11 +27,11 @@ &lvds_bridge {
 	assigned-clocks = <&clk IMX8MP_CLK_MEDIA_LDB>, <&clk IMX8MP_VIDEO_PLL1>;
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	/*
-	 * The LVDS panel uses 66.5 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
-	 * 66.5 * 7 = 465.5 MHz so the LDB serializer and LCDIFv3 scanout
-	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
+	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
+	 * 72.4 * 7 = 506.8 MHz so the LDB serializer and LCDIFv3 scanout
+	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
 	 */
-	assigned-clock-rates = <0>, <465500000>;
+	assigned-clock-rates = <0>, <506800000>;
 	status = "okay";
 };
 
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso
index a39f83bf8204..9c15661081cd 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-phyboard-pollux-ph128800t006.dtso
@@ -27,10 +27,10 @@ &lvds_bridge {
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	/*
 	 * The LVDS panel uses 72.4 MHz pixel clock, set IMX8MP_VIDEO_PLL1 to
-	 * 66.5 * 7 = 465.5 MHz so the LDB serializer and LCDIFv3 scanout
-	 * engine can reach accurate pixel clock of exactly 66.5 MHz.
+	 * 72.4 * 7 = 506.8 MHz so the LDB serializer and LCDIFv3 scanout
+	 * engine can reach accurate pixel clock of exactly 72.4 MHz.
 	 */
-	assigned-clock-rates = <0>, <465500000>;
+	assigned-clock-rates = <0>, <506800000>;
 	status = "okay";
 };
 
-- 
2.34.1

