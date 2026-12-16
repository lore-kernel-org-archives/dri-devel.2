Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C319B606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vH6aVOeC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 167C81126A0;
	Wed, 16 Dec 2026 09:54:43 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08A6D11268A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:47 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so14721685e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414825; x=1798019625; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
 b=vH6aVOeC91fHUQB7in0qQTMsXjstz8h8JzP5E0XFDcon9/Yux27/XG4G+T5BwkWMmF
 NveQCsliS64XtGcN9gU749GOsFvaBWqM/KwzNgNkKV/Rylny8kOraI8xyWDur7so4Rm9
 j7VJce1V6L+udg0E1yE6XxTWrhcU4qUs81EbXxn89l6RIkSPsPjfx7s1Jk3tzPP99j27
 ru0WSvoEeovCASZb8nTBy1/D8//hB4aGz2ObW6Foprima4SjrNjp1CBK3WhNUuKx6blz
 ERjC+TEmeWnJDhRyNitXLcvXk8XujA8JJsX9LOk4FcEkTXkyRfDj33M6ym8tBwcx4HhY
 FXUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414825; x=1798019625;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iSMd/S/AO4+J9xkqwhtUSXfKW/Wf5cixmT6Jx+X5Bwk=;
 b=AWxeROsJokisrbUdk63R3MB7zAJX3Te3jD34c6c/ZzxhWgSDMGd3b8zWp/0hasa7Hs
 NbrQ0bU/s+9jCEa+AadWr57/g7MCdqdatA37KQvQDb7Gv99bbHdk5mFPfcwKU0dleT02
 hbiqJ618kIZAJ3b0oXRR6/LxJyqzUrVKYkTf6cyzaLZRgdWK+cyWT+7Rq9PvtnM6SMFJ
 ETUBjzOy1GD6EkAMkdvf147pn66zpTvvqdgbFN74CVQ59zo9cgIZsxSPfuFGp8+lmWqx
 FT/Ov7Xd3td58TpckdYNUubVecvXkAadT+y1oik8eMUkJJShkPvnI3J1ctFWpYbLEWme
 7mZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGWmOd4B5biG765aJwF/nsAuMXuBIPWLvSTZED+MHiNP8hYLRECAmlJYNFpQyvIx6QTwtE2Ien/cEI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGmCDGqLImhQriXM6s0/1TFz1bfpd9Bej+hrbBA1AWEntPqTHNq
 TdWK9PrZpPwayUqig1QTjLuj77cgozRZH3X68Z8FPGIh5KL0I9XyWMsZ
X-Gm-Gg: AZFdTZfcciB8XlGtELH7q9ANNyPXnPfOXQh7yoR4GiTmU3IAP6r473GqGuIehmRTAzH
 D9Oy3wadZFpbPoZ/OwmWNPtRRcC0PGJc3zoltaIcqE4r74XWBDqW8Ga9+eDNbXvR3FzHkfvWPTt
 G9xcsqfkEE2X66tVwnqM/IaFHm5ACzJO6yZRkInMK9asnonIvcq6taJu9bIJnjqlddtHnVFn/FP
 Fdmpcj3CvxP8585k8uanhIbJiyd33KG3/poyczVAo6vHH5Qs9O8RJz6js4bzcW6Js9IAF6EFkVb
 ZZAyx1YOlnh8POIQMdDjA+jbUpm3aAUJL/pLabhImfQCA9hQUJ9eNjgy02U19bR1egKF9ogOkm7
 uhPH0pqUEwxD+51AKwMBaRDBI5fNCiFVYeMHKCcyMrwrYKH7rgPd4vwFexrK6MeIbo/Ry2O4eUy
 t3c5ItRLiIOryLv0a7LdjW1DkNdEqSz61fKbjPmdolHnQV3JD3k4rwdCMo2lLNQldJdGGtfz2F3
 dMhiX+MqxxvWubLsBx2AxLIs6sgxAFip+N3/4rEXnwW+abUtb64RU4HDCXgTkvsS3Sa3P/1Pf/Y
 gvhgXQHZI+nRAWObcQlNL7ElZXMhIHHwwq7X460Blho2m5UGkVdAZe2n9iomnR9aS6PJbPXAByj
 03JcbSuByquQ4w0OU28bE
X-Received: by 2002:a05:600c:c16e:b0:4bc:2e67:cad4 with SMTP id
 5b1f17b1804b1-4bd936d7c77mr29412275e9.33.1797414825399; 
 Wed, 16 Dec 2026 01:53:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:45 -0800 (PST)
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
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 10:53:32 +0100
Message-Id: <20261216095343.2504526-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
default (ACLK_NPU_PRE/ACLK_NPU are pure gates fed by CLK_NPU).

The power-domain deliberately carries no pm_qos: qos_npu sits behind
the NPU NoC, which is gated until the NPU is brought up, so a genpd
power-off QoS save would fault reading it.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
index 1a4562df2..c366f9cd1 100644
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
+		assigned-clocks = <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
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

