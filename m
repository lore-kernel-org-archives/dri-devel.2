Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74398606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:46 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CF8910F87B;
	Mon, 14 Dec 2026 17:23:42 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83C0A10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:44 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so12342215e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156283; x=1797761083;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
 b=PyGlKqE9xtzTH1depRFgsOTjzgIdrOSWpPmBDxgD63Srd96pS9QUMTnFPsl2FGGy9m
 vDBlUz1u2zsFCuqmZx/YEoT0Uf1iziL5EDilug/jBxF+4+rw1nt/nsZ0Nd0gtay0ZtvX
 KtKCFrQ+gzThMw/7aUdRbz6anmt8Zt7zKImzFDaWeYQiA9+U+MJXjeQ4qPphKG/oQX0M
 lrAxhv+bbqjgc4x/A7mrkkPzEbrACwma2avAMSm/pvtfPM7yrwo8w8jhUqoZ4nlHk+4/
 LAMtRcBEDmyPeyBislky1A8n0zp55ufLtG76Jcz2A0Mtbumu335s4ZZTq2VtWqxgprfQ
 +X3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGS50fzPnwUkAwZkAYeD6uZp4Qzg9SRkGZv/B42Y+F13DH3zDE60o4OClVHvv8WNgbz267nkGBapSI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9QkbPOwTpXKavnNFnqi28rv98W9Mv1XH/LPSAqZ06tcVo6PZVP
 +bXnhYziMsCNRutxpMmeno8YOWjjYaq8CvM7o1+aV/yV9g0bAFHfePCc
X-Gm-Gg: AZFdTZc6/l1z4ATozvG0eXzumDhbZT+59YVN2spGS4xfOtvc89bqM2pMTYOAM9T41EO
 FCR7JnnTqD/Ix2ZNSHnxX+BF8A/VvhT+0rmvvhp+nKAIySANxLmIcKex6nRoGPFQaEO/mTWlytG
 2O0u9EArdvG39mYa+53cNSG7UcceYW28NmCAPSPv+TBZE+UyeMd+iY3VzIMomtBjonunmCgFeP0
 kOgQJWjBtC6UoOyO+jLGvW6Or20/ZOJ3kFQJBPKgj/ipXYZzQD1TgnLlfbc+ZFlYqtXKwrTYKDs
 QGPuarxs2QZCV0t8uCZIIhnvkJ1UWVJk9p/ZQ8m2Z/yCZJY5R+MSMb+HDjg9wRD2AeDGrKx0MDY
 v+mshX4IewCVYSTdJ0nNdDcG+FdjuAYTqPel4VdkJgYjSleXVnmr9sLdL+ygmIbLcgbwTQmCQC6
 ik0UU3gtG1+XqcWvokqJQUqG1l08Zkcr7FeYxqycYtAXjP+q35ZFIyFoZUCBnD2l2NcWsDX19VV
 NDxJe7BOTZNSIjMBbZ2312GMTKLurTZjgi1syzWHJf99AsGP2VUc5W9Z4r8xdvLO+KJLfmIKFpQ
 y5RJJEjMqbF9cwjzGY7PbsCD6Ss5j3Zug5zr+GzHLl4PvnCIKI+EumpfkeoClUWda+qEXjEUTfu
 XfHzG+Tite9xaNv9t9X5pcUVt
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id
 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899; 
 Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks
 of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1

