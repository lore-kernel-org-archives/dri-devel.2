Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CA9606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Edo5K5hh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D570112BA6;
	Thu, 17 Dec 2026 00:18:00 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09D2310EA75
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:41 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so85050f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466659; x=1798071459; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
 b=Edo5K5hhevcksFUpUb0z+OwXGBCd/5qILuGLwHwl+xSRdiP1maOWanPFHx0trij924
 1u+c+IQsRCFe9kRdrZNQ1DFMvU16Ldvi5pdN/iIhWNLwOQCPIAph0TFxSDwFAixORMvr
 nUPCCSopsWgtWkcQxhKVCR/FCxUp+N89/asO/cQSKnXvjSkAXfW7BEKovZxyRsIJoUy1
 sxMmbXgZs2kea9Mrs7aHdbPeDh3AUEuADZTumbmOzBAFcmEku9xJzGrGXXUFQM6sbr9Y
 4N6n/4UO0QwRkelyygkPUA2Ey/C5V5EUuh17isC3NHud6upeSFRBYDA0FJ0XbzUWOuRS
 7yCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466659; x=1798071459;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yUXLpBoidYc0wlCt0KaS9TQ8wh6Nkdh/l8mKCac+Cdg=;
 b=i8ziu/Y3n3VSICb4fbyme7SJ9GTwZ8lrShracY572hOzMhDAM7+Hb66kTjiCcj38c5
 Y9Y8sNPZdH2l3Fo+jsYuyvjsFt57reT7cF9sMBxwfbf3tcxsMa0Xj2eMoBkD0yvk6339
 wOovHuoaB7+DPZXCdtiqHsc9NL75DmCer3Z1+PwDfZQOxb5t5y1ki0E2bOUHoezsl25D
 5SsxapgHFRW2Zp+FshI/PHBtsamMl5+mFMKytph57m+tdsj8WdW+WwEeHCs6Az1vIQD+
 p/csduIeFVbRa9p9pbVT32yq80PS1vtIxy/ecXkgKi3Gs2zJA2G969lPMp8IGzYCIsXo
 NvIg==
X-Forwarded-Encrypted: i=1;
 AL+hErHEcIYHdoPLR6tyYqjvoKIMDcZaSufdooXidnM7w3As8GuPfDyAB27hO60E1eQ2d/bHnJqwDsfZ8kY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHppw4+1x5gLt3JCl1cX/AcHsB3rDCwngOh4ppBt0jgMaGvi4os
 NvtbbS1Y0w4yItEGMj+cTFmQP7U079n1uG2rI45C9sGml/qtWRMkyRsR
X-Gm-Gg: AZFdTZdkaRC8iStuvu6fNRzwIM8AS+VSVv+5lsAzMh+h17gQQGf05PeyMfSmxQ/wGMc
 GKS/ofijzPIosPIfXjNqS/xdnj+oWltUdIoLusNoj0FzcrX0nhj9Uco8EHGIHywcZhUPNBIlro2
 MzO1ijzUcg+4xkDE2LsgM/cD+WpwYjYxwb94BxEf2gBnQlDU+ef5gsJJPGjBHWwY2Hrq7xkmgwp
 WMR5JdKQXf2d5qV13mi/babcq9p0Cp2wYyhkAOqtrXZ9on8GrXj8S9g3c7Zv+6JCRikRmjJqo2M
 wO3UdLRbF+bQ0UeIoEcKagFR/ZOZnEB4YDTugPeBHcAdaTWiSa7cc3mSL9zKWvGLJ33TI3HW9yy
 1gCDr+y2lrDCUG3H+irh1fPVi8AOmH9autkjPnYc8/Isn7x+Merc/lCCt6d8iLxx3zeRVUBT7B+
 i1LMyEooO0Y4TQVRaAuf47WXI49Joq0CYbIcFc9MFvpkhVACyZJIGIXEeVCCOYkdu7eMc3+vlcg
 WqAyXpgGu8oYTgmuJCJcf3QLSvNbI8WuYyTt8famElddHJ3LyuuYisV0EU1sqCBvXaA0Jehh8pW
 zvWcuJKgTD7C4MFOzxTq/vlQ5EznpLXeovhnLUnHMsksRrlyaZXR+dET6kYYV+LJe11/XD5JulW
 gSKGtd8n9/DVt02z1zQidlkgHhg==
X-Received: by 2002:a05:6000:45ca:b0:49f:eb4b:faa3 with SMTP id
 ffacd0b85a97d-4ec1e6125cbmr119966f8f.9.1797466659342; 
 Wed, 16 Dec 2026 16:17:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:38 -0800 (PST)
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
Subject: [PATCH v8 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its
 IOMMU
Date: Thu, 17 Dec 2026 01:17:24 +0100
Message-Id: <20261217001735.3242899-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..99d297167 100644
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
@@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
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
 	gpu: gpu@fde60000 {
 		compatible = "rockchip,rk3568-mali", "arm,mali-bifrost";
 		reg = <0x0 0xfde60000 0x0 0x4000>;
-- 
2.39.5

