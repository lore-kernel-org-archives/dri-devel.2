Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C411606A336
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSDZKZok
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0937B10ED4A;
	Sun, 20 Dec 2026 23:13:27 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 113B710ED4A
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:13 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso28526625e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808391; x=1798413191; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aeDZx1sgrRwIdu5uCXzkypzPAi8YOqRr00CyXpVNc38=;
 b=MSDZKZokBBQ7d791WX8TJr/XnoM1IWhD6HYskyzPgk7xQLJe+8aN7kiYzsDeiudLrm
 2y+v0HgZSeoCfmdcuubOz+wiVBdPDcyQs2bE8+LbXWxkKYW70NxBmQLnrBtLIzrGqJYD
 D7vohEoBPrYx42rZDYj8CIaqo1UhnMbdoY0DB/pIC6ONEbtUkqTXOk+Wdw+LG3o24rkl
 d6PKfdKAOyGHumWzDPKcBK+DbjmXVjKTv5JV+68LJAFWgLCKakdMg4J+jwT3/uhYsNeC
 3mE+b9PTvZROADLZk2F4HLEv5++ScT8IRH15FaKmFrb2yWyipGPUo/ssYmj33+D5jn3q
 htgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808391; x=1798413191;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aeDZx1sgrRwIdu5uCXzkypzPAi8YOqRr00CyXpVNc38=;
 b=l31KAGBrK66KUQ3Hq7mn+zb4EnJlTx79WTYTfhUaxnAz1Mgz/UKiXq+lOAMguXfDVI
 dEfK4029LvjM9vGdyAqEG48Gabj8UEdq34bckygNiSv9J1V2AHQ8791PF/cMepQC9ot0
 4MJHcnsd0O87CmmOI6fCAz9x+32N27baHCvG9ng13iMCavX+/UV66Zsk9DIuuHUbvPv9
 7XYi5M+bvuys2Vdv3a5x8JwdL9bNCc9q+a3ErHOJKPUcbal7Rd7Tl11twsT57hNBKQO3
 p3ZZnDUbSm7MV5F5n7toEv2xUuuHWPMpCoCW94XRZiTEFumVm2oPirP289uYATRLktJC
 OuSw==
X-Forwarded-Encrypted: i=1;
 AL+hErE3enKxLLPQCKVHoCT5o2GD2gMg+kvy5RIFJKS1zoVR0yVec1RNthPiXMV+RFGwitOeKFzfJ8uzXus=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEW/YYeJreYgoYLdXbDJsuwH9X2upEffqd6zpnFbNHxOPLGqAxw
 1eC6YEA9yEYZS+ttH+MfgMUUElyo0yLVi0V7DN2+4BOtodkdmkJGZoeI
X-Gm-Gg: AZFdTZcYiBmTFCIkDi4/IplHX3aRND4Fy9nSK9fSgq0FuFxxMYeRWBIGFO8d61DyHZj
 KeQDEHUpFOQKqN2QtWUOKpl3HoCBIMcWIBaOfjr1JapYf9fMWM9ECyfZMeFZOtn5N5+b4RNGGQ1
 TZ42ZiWc0Dr3B7mg0HwheIUkFGbwMOV+n6IoKOQQ520Bi1t5HLDPx8qAyhdcjP3q+XSYvw2TjbG
 oXfU+9mneH25QmAru92X3ljCB4RybaLQnaeG7b+GE+Jm5HukZwZeukE4y7BWFdA3f/rBoj9nmiq
 2yazIVqzlQA5g5FpuFlFqk6YfDQhmq2ARzY7B66m4pNEcjhjd4AMfYRCIee/6fdwjUQWLG5ksQv
 2bPCRJf6ZDM+kVPZd7b1s//Pl/+zr1A7kl5i1ldeKt227UQrz70hERFkGOwQmPu064pYP3DlhIs
 rUqwdJoQvLegSn4GlCM1E5WvAaxR9Cke1pstuDFvOaeNGnAoo87PTDN72lEJL3swNDo5ijKMt3Y
 yLJRsfEGTxF6Z1i5JTF962YZFdN0IHinf2lKhSmDfwT24KN3WBxC4uuuOw7+NHNygoFssm3FIiW
 DEGfXdkjSxLQPQSy1efgdJvferFvd4OvBI8axKX4e1B8tBccVJa4ZniseX5jBjJ0K88pvfCMDFZ
 U4zpy27Yu/Z/kfBfZDJq5Leue
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id
 5b1f17b1804b1-4bdbc3dd15dmr32374095e9.11.1797808391286; 
 Sun, 20 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:10 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its
 IOMMU
Date: Mon, 21 Dec 2026 00:12:57 +0100
Message-Id: <20261220231308.40951-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

The RK3568 has an NVDLA-derived NPU at fde40000 with its own IOMMU at
fde4b000. Add both nodes (disabled by default) and the NPU power-domain
child under the PMU power-controller, in its own VD_NPU group.

The nodes live in rk3568.dtsi rather than rk356x-base.dtsi: the other
SoCs sharing that base (RK3562/RK3566/RK3566t) have no NPU, and would
otherwise inherit the (disabled) nodes.

pd_npu also gets PCLK_NPU_PRE: PD_NPU contains an APB NIU
(SRST_P_NPU_NIU) that needs this gateable non-critical clock.

Besides the SCMI compute clock, assign the CRU CLK_NPU to 200 MHz so the
NPU AXI bus clock comes up at 200 MHz rather than the 12 MHz boot
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).  CLK_NPU
is listed BEFORE SCMI_CLK_NPU on purpose: __set_clk_rates() applies
assigned-clock-rates in order, and CLK_NPU is a writable mux, so
writing it after the SCMI clock could reparent it away from its
PVTPLL parent and clobber the firmware's clock configuration.

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the domain powers up.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 31 +++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 10 ++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 2f42bf26f..7d16dbb27 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -8,6 +8,37 @@
 / {
 	compatible = "rockchip,rk3568";
 
+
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
+		assigned-clocks = <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
+		assigned-clock-rates = <200000000>, <200000000>;
+		resets = <&cru SRST_A_NPU>, <&cru SRST_H_NPU>;
+		reset-names = "srst_a", "srst_h";
+		power-domains = <&power RK3568_PD_NPU>;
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
 	cpu0_opp_table: opp-table-0 {
 		compatible = "operating-points-v2";
 		opp-shared;
diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..0cff4f920 100644
--- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
@@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
 				#power-domain-cells = <0>;
 			};
 
+			/* These power domains are grouped by VD_NPU */
+			pd_npu: power-domain@RK3568_PD_NPU {
+				reg = <RK3568_PD_NPU>;
+				clocks = <&cru ACLK_NPU_PRE>,
+					 <&cru HCLK_NPU_PRE>,
+					 <&cru PCLK_NPU_PRE>;
+				#power-domain-cells = <0>;
+			};
+
 			/* These power domains are grouped by VD_LOGIC */
 			power-domain@RK3568_PD_VI {
 				reg = <RK3568_PD_VI>;
@@ -572,6 +581,7 @@ power-domain@RK3568_PD_RKVENC {
 		};
 	};
 
+
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

