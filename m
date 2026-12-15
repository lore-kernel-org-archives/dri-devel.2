Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5088A606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3727A112551;
	Wed, 16 Dec 2026 08:34:38 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 382C210FD5A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:36:18 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so362095f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:36:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797330976; x=1797935776;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yucY82lDO5Q4Enpxor38oEhe6DAOGxTfa+Xtli6CkmY=;
 b=K84HeXCfAW94KypMIUOaKB9DHhjW/eNau/az85K6jH0+9h8mWaOZddE+Qh0xQXJL1B
 kfQ07kbTD1ColiumoedGUnVnpQBVANHxpYrWOl3dUIPq9qjb/UVb/yq27ws6L6CLxATh
 t0qzHfdKfU9cSKrmmjowYgoQZiJUsiShsu1v0Da9n1JEvBxb/HPeAtQO1T0cBOA9DEf+
 TGKsCaB1nfZYfWeGpcKMkVu4aESZ4QAJH4PcNpGO0AXSXLWSt2cX5OTaWbnQ3Tx9o0ty
 YGYUXzCovXhnu7oroZjOOGPIr7PgsGd726R6n9GrJgpSdR5wyAAmQAt2yX0/Ugr9+Xx8
 jI3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFc8zVpc/w/MNthrWmKhSI2LTc43I+SVmYsYrGxHiThnKQG9Jj3CgOH7HerIDXRr7n5+jvmdDvYYV0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRKmAAG2rU3W1lBD864w3X1rvpzt0orw7moMyWkaZb7UcwLY6d
 SiTmdl0gf6U8Me/LeOr2rXC9nugkE/V/l9Z2Jbp7tSPJXMFiaTskieti
X-Gm-Gg: AZFdTZe3hZycXr3iZ/ICYbejaqBAzchYCkEJ4BRDojj7aKu78FIA8weapxPLIoTCl9C
 IgrJBBnaFOWokIL/gdo5HER0AHe/dtqs/NeQEHm1gz4b8DriAPC72GQ1yheYE6pPxsg4EdgbTvL
 g1QF75IMjxdxuC4BA8ujuoglpcMfkVHv45Q7f8+M/VqDwQ7GtZ5eWQythtNbB9m9+jEdiwvU9ys
 UWGR1H7BpdPvoVs0VU/f+eC+htKe8xGDxVK0i54ybO4GJvw0sd5T9OLuUsLO4hZzCNiEzJ7mYap
 F+eyZYXSfS5hBPBf81AmfLUCHw/gY75IQnfmb2IMtLsAIa8U8hZN3QgI1m+0Vz1vwiyRpWv7YCp
 zdNXSP/J3hahQ36V/p1mb6N03vQq2nv+XKUOmoK1Di2rBd5HmNuVuEjGk2yuFSNfAZKKVbKdwNt
 YzKW1Ig/tUJNYCCZkskxVI5G7o6lKJB4CGlzCKKndBLobEgJuYbehzpeoluW60AI+kAYQJp2rq/
 FX0seGOaWe9UXSr2kkEloVdCNFah3LK+9Bds1dhwXLIQATdXBVLueqd9zSwH29wmESpvJkasj+3
 /zeEaiyIwmOAKG8Rc78gCe7xpWodV0ilMriUHbHAWnbFHUBknPHTIi+2MmDjYj7aabCbFx5jFgZ
 fmsIsxn1nJWCbOAub1LK+DBDGqRARduTGLRU0k373neodyQ==
X-Received: by 2002:a05:6000:1a8d:b0:4e5:11ba:915e with SMTP id
 ffacd0b85a97d-4e9257de739mr2899787f8f.43.1797330976392; 
 Tue, 15 Dec 2026 02:36:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:36:15 -0800 (PST)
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
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:10 +0000
Message-ID: <20261215103611.49320-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
index aacdd0db1ca2..c44828d76ab6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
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

