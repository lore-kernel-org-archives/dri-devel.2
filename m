Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F90606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:25:25 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78A1610F4EF;
	Tue, 29 Dec 2026 10:25:24 +0000 (UTC)
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64E6210E1E5
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:52:28 +0000 (UTC)
Received: from droid17-sz (10.28.11.139) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 00:52:23 -0800
From: Cheng Li <cheng.li@amlogic.com>
To: <vkoul@kernel.org>, <neil.armstrong@linaro.org>, <mani@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <khilman@baylibre.com>, <jbrunet@baylibre.com>,
 <martin.blumenstingl@googlemail.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>
CC: <linux-phy@lists.infradead.org>, <devicetree@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-amlogic@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: [PATCH v3 5/6] arm64: dts: amlogic: g12a: add CVBS DAC PHY support
Date: Tue, 29 Dec 2026 08:50:38 +0000
Message-ID: <20261229-cvbs-community-v3-5-04e920cf14ea@amlogic.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the CVBS DAC PHY node to the G12A HHI syscon and reference it
from the VPU node so that the DRM CVBS encoder can control it via
the generic PHY framework.

Signed-off-by: Cheng Li <cheng.li@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 434df25f6247e..84f2500a49158 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1623,6 +1623,8 @@ hhi: system-controller@0 {
 					compatible = "amlogic,meson-gx-hhi-sysctrl",
 						     "simple-mfd", "syscon";
 					reg = <0 0 0 0x400>;
+					#address-cells = <1>;
+					#size-cells = <1>;
 
 					clkc: clock-controller {
 						compatible = "amlogic,g12a-clkc";
@@ -1683,6 +1685,12 @@ mipi_analog_dphy: phy {
 						#phy-cells = <0>;
 						status = "disabled";
 					};
+
+					cvbs_dac: video-dac@2ec {
+						compatible = "amlogic,meson-g12a-cvbs-dac";
+						reg = <0x2ec 0x8>;
+						#phy-cells = <0>;
+					};
 				};
 			};
 
@@ -2176,6 +2184,8 @@ vpu: vpu@ff900000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
 			amlogic,canvas = <&canvas>;
+			phys = <&cvbs_dac>;
+			phy-names = "cvbs-dac";
 
 			/* CVBS VDAC output port */
 			cvbs_vdac_port: port@0 {

-- 
2.49.0
