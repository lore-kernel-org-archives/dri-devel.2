Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0444B606A684
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E58910F636;
	Tue, 22 Dec 2026 08:35:22 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70A7910F95C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:50:04 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so2296090f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:50:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797875403; x=1798480203;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cSTm4hyjklmrS8OJCWQRLGgSqkBlq4iVyFCrs+8e5tk=;
 b=u3FtrimsYii69Cdx/Vsqlwk947pbk5QETVuEgQ/EdX/1RVat3omg4kh3BOROOYxVdK
 xT3jfdfoLyeLtXEEnxD6KfkKyR8ctXdAElnD3HHkDCxRvl2qPmfnCyPWZITk+7l3qvKn
 CAjIm4lC9QfxbCXOh2hvZGToh1fDk3WbNGFQZB1QE4zKLsa3Km+69oend2BnU9nPVH7M
 poGm2j5IMfms8xEakW4NYyDjDy05NIc5Psmh9qooYs/5xxqgxaafB5OaCsg7M1MW73KP
 dFj8S0wxNKN2+M6CaZFWh8tH2Y7b56PJxS9nTZMYpPLdkzLtwwEOWrDekH/rKirdDK5y
 6TAA==
X-Forwarded-Encrypted: i=1;
 AL+hErHcdY0nH7qhfTJXr7x2aQpKP+iHRG2QpazpPg9iWP3wFiAIC6DsSuf5t4seo2rrvmgGmqX3/Vy2o7c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2EQafmCpEoFi9e6cuEL/YhLG7WMOn0wOMZ2pobz1N2rWkCno7
 +BL1uX5BAayfg2IwRL3uASna0rm1aZrNpe7MUaefXaIB1MQzTQcyF65O
X-Gm-Gg: AZFdTZcC+QOtZ/98UKv8uYjsWrMiK0V/0glpTXPKOd8R7tHiTpBEL5R1BytgpnTqQ0P
 q3hW233WWxnHA3u1Oz7wr9Wo9kOgiYC1Q8LxWj/PqSpG+hke2LKS+OtBmnND2iR1qPgig2r9lKW
 JwK11ysuDCBSx9HdW5epMBhScpIjPxf5gMBF/rOqsO/1HXDrUvwac+kbIE974Hfk1BptuEchfkG
 BvSt1d/YqQqEbDBCVtttT4ws/SrRvX95NxI6V9KNVJNc5Ny9LW8nBovhsG7ui34e4iBeSl6Z/JP
 XR8Vro4W0KDGydx0TGVv+chL6kC+Scs64Vq7WADSO7Z6clvqIHonU8Z1zgrMyaMeHMoQ2pws53G
 mbyYyYTgsiT3IoYY9J5C8raMj6A0s5aEKn7VwZ2mHYoo/vazutbxsFe9EhUuJxBLTul/xoiSEPQ
 HB84tqLpPxRZozbG0C5zfU+AcGITe9fyp5c97gA3T40AACYS8Q1R8X0HNSntkXPVOrSF4tp7dm/
 eUNWd/cw1XoPQP4bNKWIa56qVsTFrL3THdzOIsJTbbQ6514xLRxjDXhZ0SuNVzX8m5EEh9U5E1h
 l7r3m7Sk1ENintQ0hspp9svur+IhYrQE/Mi+9lzMmca62ZB68K9NcGjP0wUjqjHaPI8fGR53PEa
 C8djDdfxVpbQNTeIb2eUyAspDW4mKka5jUU0jRC3lZLtGqw==
X-Received: by 2002:a05:6000:2c0b:b0:4a2:edb3:5d45 with SMTP id
 ffacd0b85a97d-4eee443a906mr13916700f8f.41.1797875402595; 
 Mon, 21 Dec 2026 09:50:02 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:50:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:57 +0000
Message-ID: <20261221174958.478862-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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

The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
coherency. Without dma-coherent, it reads stale data and its jobs
fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..75e6498e7d70 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-250000000 {
+			opp-hz = /bits/ 64 <250000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666666 {
+			opp-hz = /bits/ 64 <666666666>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-800000000 {
+			opp-hz = /bits/ 64 <800000000>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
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
 	};
 
@@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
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

