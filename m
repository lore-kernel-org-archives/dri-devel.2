Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333F8606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCl2oOPH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E92910E881;
	Wed, 16 Dec 2026 08:12:43 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 863661124BB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:48 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1166721f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408707; x=1798013507; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
 b=DCl2oOPHltKp2XrDpSfIGEi/E9r3V7FWIrhpc+Iq928X8rK4NYgjL2xTJHkL2Rw7Jg
 GlfzjWAzFOQc+2pU1e+qXPzHDNGe0p6ZjLVocPNidvjGDrKnj+7RbI46mXqxF+StVuq4
 Wvvk/G2OxqGrrCh01boWqNnJopLwmOprycE4nJFQ2YBiI76tFKsGg40FI0Kvi3th36bz
 0SCriET1iR/Pp1E/+T4RNZMBGc8qjmoF3/N3dBIY6y1mpJGd4no54K3YmCqoU3eD7s6z
 ZenxIsmJA9oxsO1wkCcM9wULaUgW43O5/dis/0lufxxz/2L18lIPOBbVYvWob/QM534a
 /PAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408707; x=1798013507;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pbIxzJfw92An5/leUdpAtI+TonJvMqe+tRlH2PC2ZsE=;
 b=Ibj7hPFJOlfi/GUeqr3fco81gSXBzT55ilS4MCQ02Al5wlNyNM8wKXxInDbU9SBJNh
 ytl86958Oe+I8YzgBiXx4UzK4r/1zCVD7k8pNbWYVIFrpEtbjZ1H0HmyxwVwCqTBy19R
 96gy4OTqnW1k315JrF/A3PyRgHtpBi0LIh8vFXCSynu4oX68C4TKYUZ10GubREtqYioX
 gsVl6te7qVIcY8gncvHh5w/JLIfRP2kJ5mabW2oRbOVx8hm00YS3r5rX6w1yQ9+1kr88
 5o7u2A6z82yz8sYoMCi7CV37c3dbhc2rYOO5pWSbDZsiOJIdaELCM8rwa0UxrDMl9/Bn
 41tg==
X-Forwarded-Encrypted: i=1;
 AL+hErHr7o+B+bRRnio4bqrS8ELYgskkUHeJA7ZcpMFqOIOSOZRUgqiXRuCOsiBNYCbmgF8JV6j5Bhtw0+s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7X0bHB0G3bFpZrjysDEIrY6hPq8n3MeGKY1HO50WXAuCY2j5m
 h737z7oGeDX13igjo33Cy1upfWK3LaV2CAQHBH1bcul+JgPKXIZ4aA7N
X-Gm-Gg: AZFdTZdW7paqGRoRYkL2OPurz+Jr9kpkSfGK6iSnXfksIqJd94Zc/fEmGT5NDFnJiZ+
 YppkRLcpajbzpQ8qaQ2Q1nKF5Hkx940HPoVnfskk4g5CGi+aiU79AiU1kdC4Py5G+xdUe9wxR2Z
 iG2n9f2cgFWUnsa+RxxxqWvmUFvGwTnr60ybr/w4g8PkZ3ELuy7chfyBZfnma0yuqF1/KzAh592
 m6pVTSFUDNmPL9HXMWZSB3cK8tGBpfxJp8VHsy0OwFNqn/PxFavGX/CPnHB3lx/VohsdDhtzHPX
 5Zh5fni7GWknaqLCmBwqzjnVaqaWGP8fkxAj0epMb4m0Qk4o1AZMIWJhgpXGdDoSzcTqHAkSCEH
 +zW0/toW9dxKDWponIDg1+2RFezGZlMv41f/Nq1nXP0olc8KQhv4KkQT1slxz0f3Oz7G/nEn5cu
 bm5ckZHcy03EQc58gNd3AS3QJIwkmk6tPSYMRVfj+hcAjCrEcfxKB5uwX2Rcsj2kEhWaahxanwH
 +/T5l5aNuxv7Y7NdPqgBJE0FyfTcUV++4XYQKTbZUKkrl+DGe/AUAjHPsybaWByPgv3y6tmoKdK
 8axJo8gqYAERS8O/LffWtE032wZHvDUTn7EhYBAzKYUO8OglH2WoAswHSOXB2UawvUrPiu3pRHA
 GNv1HuRWbgu0gGX/wYFHq
X-Received: by 2002:a5d:5d0a:0:b0:491:6a7:b4ac with SMTP id
 ffacd0b85a97d-4ea5cea918fmr3326621f8f.56.1797408706835; 
 Wed, 16 Dec 2026 00:11:46 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:46 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Wed, 16 Dec 2026 09:11:32 +0100
Message-Id: <20261216081143.2332759-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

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

