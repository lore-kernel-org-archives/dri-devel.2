Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A703F606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B038410F8B4;
	Mon, 14 Dec 2026 17:24:51 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90ED110E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:49 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so18237015e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156288; x=1797761088;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
 b=TbFH5v4IcmpJIcqb7e5c36xf23BPWaef5m+FnIzG6CcWLYmb4bBIPoZ6U6+9+jD0mO
 VmJh8C+YG8OVJGJ5Y9pPt9InBcUqr3s7YFBFSTjWOv1w4ZPHfgcJaxkD0RVm/cIGMx1X
 OvMYcXsVo1FJesxH7JNZtNiQlaiPXMYItjuXnagtlQj8C601JBrd1Qqu+djYRIXvIdEC
 nZMFU2PuxMYECbhdwN0rlab/NrEpjTseKWvzIHaSb5scsgyKVjV7Zu+KSvpMdjJ1t5QB
 gwC91Isb9JbH6eFizANQmqJO7rW2OZVjOfOmX1LY2yMj1APOQ/uTEmbCln/Pzdhucnqr
 OSDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcIsDeMl21/lNR5t6C0D/l754JS6OJ/26MpBtlcr3pgGQKZPWKbQsBc+GiGqvlIemDy4+FYK9qfis=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9oyg3z0Bdflz/MdsCR2Nn2WtYSE9C5HlI8zdmAkb7eXKbGIhGC
 AbDuWXo1JSBUsltzFI7bcOM075bQakbxTtEe0dFwKoLqPlmHqCx3gp1K
X-Gm-Gg: AZFdTZeI/ueX6hKMlzT0u5IAd4pCWTRZnj2/QdXJsdVLlscK2dDXjZRqyRi/8tver+M
 hhHRTPMEWY75Nz8WBjpPQ4993DuD4gD8QDShtz9vB3DfklktHP/L/UmWfxdjB0C3W/V8qAAbETv
 aLJZzwcA1LqjeVoGcIrhUCG+FJMHW0s62sx8aUOCS5r1bsPliBZjTxyGcYRZcHSz1CQaDEKvcgU
 7QX9p+9KEh1TILMeMKjJ+BKZ6gn04m85t/n2GT5rpJKmnyJ0A4xNFkAG5/W9BB8Ql06GOQ0PslS
 M4k3rjEv/AJUZFI3WWmM5C9oqfBSO/1BuO6+vrHRN1yzTCEFemB1tF7SCKjJ9QOiEiJBd0Y1U6q
 QKogal81TVhXNIGeP+9CAwpIRbyGYSLCpy7DP2G62dKzqp0O8JqBxixe2rKjIkevZZH0W7Oyqz4
 udHgzyvcq7z7m85KPm0LwRz9vMmMQWxMfsGySlcpPTRl88rsqR6o1LhoAls3Xw+SH7hosjd0+4b
 ZbJvVpvqZz14eUsNIPYRAV5+uC2Kp1/E3SfaqSR8UIKJAvZ5CHwu+NK3JMbzfX1e3hxgnB/bhOL
 psWxgYqC+A++9pNi7+45dTbrQdSXezdhc13yxJCIxsTae3LDwVBilNzjv2nWjFB1H8Lop8TSkHU
 ejJFPHDkh2Ycwrh5QF/JOGvukFtELnqNX0SwZQgal8k5euw==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id
 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958; 
 Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:47 -0800 (PST)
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
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1

