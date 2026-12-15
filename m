Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D368606A33E
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+uZI4t7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D12410FD64;
	Tue, 15 Dec 2026 10:43:50 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2528810F9FA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:41 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so339866f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331419; x=1797936219; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
 b=u+uZI4t7pvAROgoJaUkZKwiYfiyy7XQqtaRa8QZot1zNxbYcykfxd9wgVrxRevTy1U
 m76mKMLs4El5U+iJJYYQXMMMuKp+pBjge5PkJmBzpPbgAD938U7MnKu1xpgVaWB3RWJM
 TKM85vGd9FF4Aj22i5NXdOV826D+woIApAO9fkVOvNQt3MSFLn6yVDLvwyRHqP7GrHEO
 kdhI306/dufyoCyE4Aua4d9KpP8gIzKpP1RdMpCBwZ/PiUme/E4kbFq2g3lyoYPw4uaO
 QqQx58zo1Lz8sJApc1g3i6ylzVM9ep5ZphbuafT7R8Y7MY58Sy6WjGPPJS9gD1CwJcyP
 8YIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331419; x=1797936219;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AdXEpKQ2gpUccgFdNRb7k6wGaFpT/viJ5uHSUS7CMqs=;
 b=rIhF8YGcCPkKmvs/sxmtSI0c46skNHs5N4SC7vpwpYnrOHqELEzoeYYK9z5e/uNdzP
 i9cjjz/s1QzQo2wvdY3YfMkQAgQdqccDYloCJEZL6Tf1oYzwaMn80PmBFYpPJHE933go
 IaUEFWdHy3xYX5Eebe+GwilCsf+FMeHkRSUZ1u+k/sptaV9fRv4e3rxoUlRpBZHBo2QL
 M5de4IG1R76lWb38O8kY/SVtyF9kE9YwlKZ7Kt20IZJNgH3sVSNQK3yY+XFB9wyoWmHQ
 IGpgZDOM3mMNuwumEiiSTXjUlrXezTbzXWkRcHRIwk+S1cBh2Lmen6/apRI4ruU+t/AE
 qsSA==
X-Forwarded-Encrypted: i=1;
 AL+hErHZl8C5n/j0hcojneb30+f5VoNDiu5tni882p72sYiaCWZjyUeyyjgshCf3XxKU9T8d5oIbDEeTJMA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFolj/cemKloX5I04K8/A8Klfaf/t6ygLU9YI53I2GTH7VL4Wxz
 8ChlQuHUutJkiVW1hdMwyn91w6LztNqxspGDdL91fMuoFBwoGEupmK9x
X-Gm-Gg: AZFdTZcAPPW9LA4yT7RHakI8JUw9QYB62g+G0FtPr9zGsaKEPeOuY5HG7WaQINGA6Wc
 s7VAAMSLmKBinOPmEPGzpa49G5BgOreh+8g/AHFZzEQt7gz5G2tTizFf+X1MZSQJy1jVFATMxbG
 lCs4KPS1oNFqoTiPelbQinmxnqIXmTmUhRp13QP29cnPM9AKLT1ERtY/GtiWO8YfHQx+aXqQaC6
 PNiFR08M0ZA8me5j2zFCyCxNxAdflxBuhIxwNA7Gb1klyJbCnOshUmHh4TjfyLAmN9l6jOE8Zg4
 414FYFNnaJQrlaihlVAHKPVKQ4B2j1D7fbFZeTh6qbTt93fmEBGdEAh5mkfaz4eOVXn9KlsuAul
 xWDF0qumTNsvN3VppSwnl4L1BJGcexX8omB6KNe1vT8vqKR/hWKt85qroPCjrXRUa/ZL9D7O47p
 CYpzk8tGzFCpNrGLHTxow5Ej3O3Dfa7nuA6z/Fy7muoWl6KnaUOSJaWKCCkwHU48I90f64/DaTF
 Ho/PceBoB2iP1Br/X/sNgCddcHirafH7lQocneMH45ctOUohfkTKiEAsGjMxAqWufKHyYa/YoNK
 VSLwsssvrcuxodY+8M/ir5RxmUw7+5ici9UQflF4sKXprDZtpGOyIkKUVNfMP+UrS517A0QsRpA
 =
X-Received: by 2002:a05:6000:4205:b0:49a:9499:7909 with SMTP id
 ffacd0b85a97d-4e9240c863fmr2760122f8f.35.1797331419370; 
 Tue, 15 Dec 2026 02:43:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:39 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/15] arm64: dts: rockchip: rk356x: Add the NPU and
Date: Tue, 15 Dec 2026 11:43:24 +0100
Message-Id: <20261215104332.1959585-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 its IOMMU

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, and point rockchip,pmu at the PMU
syscon that controls the NPU NoC bus-idle.

Besides the SCMI compute clock, assign the CRU CLK_NPU so the NPU AXI
bus clock comes up at 200 MHz rather than the 12 MHz boot default.

The power-domain deliberately carries no pm_qos: qos_npu sits behind the
NPU NoC, which is gated until the NPU is brought up, so a genpd power-off
QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..d10934c47 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,13 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +579,37 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
+	rknn_core_0: npu@fde40000 {
+		compatible = "rockchip,rk3568-rknn-core";
+		reg = <0x0 0xfde40000 0x0 0x1000>,
+		      <0x0 0xfde41000 0x0 0x1000>,
+		      <0x0 0xfde43000 0x0 0x1000>;
+		reg-names = "pc", "cna", "core";
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>,
+			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
+		clock-names = "aclk", "hclk", "npu", "pclk";
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
+		assigned-clock-rates = <200000000>, <600000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
+		rockchip,pmu = <&pmu>;
+		iommus = <&rknn_mmu_0>;
+		status = "disabled";
+	};
+
+	rknn_mmu_0: iommu@fde4b000 {
+		compatible = "rockchip,iommu";
+		reg = <0x0 0xfde4b000 0x0 0x40>;
+		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
+		clock-names = "aclk", "iface";
+		clocks = <&cru ACLK_NPU>, <&cru HCLK_NPU>;
+		power-domains = <&power RK3568_PD_NPU>;
+		#iommu-cells = <0>;
+		status = "disabled";
+	};
+
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

