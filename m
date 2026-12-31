Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA18D606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3sF7W2x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Avpw1Z4g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 392B910E884;
	Thu, 31 Dec 2026 00:17:37 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA5A110E89B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:24 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIvBmd3688831
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PbEY8+U5fAK7gdqTzismfQarjmxp4I0xxZI9lI4Usac=; b=B3sF7W2x7HDSRiMM
 03t2d/t+UC9BwfRCbthOGVQ96GdYIVj0fV/ixxkKC8SXbyI13r4EAdjnbRGS36As
 UX++BxnPIFtlzLgAKG0q9jGXq2wNtmO/RGzBmTL6bpdAV78qDC7ZAqz3Z/KVsitv
 keccwJ+J0LdKui8DIT6GV7RnO/pat3MxJ0mhYVQg2lnY2gmMr5v/SRkNVulrAFJJ
 LIFw6Tc/fo6nhcezGQ8DVX3rbqhyTJjL3KNYHySqu7r0uxPnKY2ZeB0aHMK96564
 A4LcYO3zpEy7ZRkFpH6z7Y7NBOFBPWMJxEjXlYYkEoCbBHGZ7hKMXJC8L6LJuqXd
 C8d9kQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5jde6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bc7656575bso4018267a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798676243; x=1799281043;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PbEY8+U5fAK7gdqTzismfQarjmxp4I0xxZI9lI4Usac=;
 b=Avpw1Z4gWMA5sQKDZK4EIm0qXEU0giH4pEWlGVtT7CBiZu9Kp/GST3CT55ZB1ExR4l
 lpYGEEyT8PIaK4uZHfqbtZYeaTlAsRB5DfwBA8mr+r9q6X8QJ0SmJOsRSNCfrAuHPhtW
 yWjkDiw3rpAJMpmCNwd1muPEyb7MBRXjjWD8+p3xksA7A5LzBf210keJdZF3xtZzxQW+
 AkmEmv6IFl8Pt7nn3FVhRmMj/OvLSRfdGOcTowm7tGgRiGdNqhd/3wByzl6QqyCLkbhp
 sFnm5VRwTxJkP6a6WpiTMFqA5lYnFCWae+oLC7AgyYo4tQXo9DAVzOclAluPosOa05C8
 mOAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798676243; x=1799281043;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PbEY8+U5fAK7gdqTzismfQarjmxp4I0xxZI9lI4Usac=;
 b=pqtygbz0hEN8Am1r/teStQ6MuBdQfp02jePe/Q5IM2v25I6atqPTfJUfLpbXe90u5k
 D1UARtWO+YvPFDCEO73SulrAsqZEpYvozcCrEOETfhAIye0dng7BMvuIfRah9Lf5XYHp
 4WBKVSvD++muFMQ5K5MxFo5gtgewSdUaGAOeD4SoaTYM+Enk1xb7Yg0T0QR9/aeyFeCx
 yHoG1HwZ8/ud3W7fEWhPQE79Dnp/X0Nv+elUFFZ+zGkE5jlxieE+I9NGbBYJgfLDySdw
 kbqnSJMIlsDnQvPUvq4LteFlNJN8+wKqz0gNHHEN19p4omS7Y2pVOa/bqlLlpL36PPq+
 t3/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHIxDy6/lSIFqYfTxBnilnc3hY2SkBe8+u1VBBF10DQDSvmP2TgCmx2K1Tcdo1NOEt41L11kt69H+Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHtaU4gGpU6+yKjZ4u61CgsRSCFfI7MggjbaqUSQltYjhxgS8vV
 JPDyHz4beU3u9SWLiDH93qVIuD/0MhJAMOv+cEAlrThkZfcx5ZTzj5HqyQ6jFvKAMKYAzqhcaa4
 NqdH+g8r1UTcKDYGIMIjlRw47H2mH0u8nyHrKIyNGHkZbH5mRM+ZXJ4wvP60gNvAId6Dxafw=
X-Gm-Gg: AZFdTZc+iNOEOYLgIpTLHT2boMpQb+nCfKubHW2DIxoAsAmKfTgEDtRRcRMnoOLifDQ
 DH4RSJwpj2b/FkK33EOHKXjgXgACAqoFtOW6cLlUfuypI75JCNXmOc+YfviCtwcq99WSuvFU+oI
 HLWJKEbbkaGVbjSr9JRlqgq6xKRkVjHAhTWKELTIf3eQUtRlyxrbLQIDlCMdouvkZHQlEiehCNG
 Fo/LYD0aaVQmv9WRfLHMnqv/uVAA66LQK9eKlzEJ5HshBHrH8Us0+MNBBCJCu0hztp4wEcCLykk
 FtJCcAfpbO4EBtOeZ2os1g0StCXZPUEzBHXtgQKyWsyrb2jQ579/0meHQgpx1HOdUQOdWJP9k2D
 1YAxN4TLidbsfibphK5C4WN8qxQaIZ1NikPFA6glOUqReLnvMeh2YrxqoMh81qfFQTWB3S0M709
 wixsYOinBp
X-Received: by 2002:a17:90b:1b0f:b0:3b9:c67a:e4e6 with SMTP id
 98e67ed59e1d1-3bbbb8e34demr20573820a91.60.1798676242662; 
 Wed, 30 Dec 2026 16:17:22 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b9:c67a:e4e6 with SMTP id
 98e67ed59e1d1-3bbbb8e34demr20573802a91.60.1798676242083; 
 Wed, 30 Dec 2026 16:17:22 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 16:17:21 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 05:46:59 +0530
Subject: [PATCH v3 1/3] arm64: dts: qcom: nord: Add GPU and GMU nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu1-v3-1-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=4798;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0JO9VybKt5rGIMiOzXNk4miZqfJ3TgzGieCEZPIXBzQ=;
 b=tVU6Ea8Ydl108T52xHf0W096SXX7K4oLJJYo/Duj2ykSGbTEXPCBroMtzI2ETn3NnuvZCaQkY
 9U1zP3otDO+DX6DU9sd/KMbRyFrj04YDLY2D+oG6bAABLlKZEu4KNoX
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: nf0HGr76jqtnF1ax7Ua5fRXxq5X1qXNc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX+35XJA8YreC2
 yXF9wg4kMl925/fwra761v9nNbYhOJiv9oXtpHYjOy+NWgeOAKBSN2egX3UIGtwFRij5EEztvi3
 3FuYn7kTcuCyrntif9y0r+rN30qgEzI=
X-Proofpoint-ORIG-GUID: nf0HGr76jqtnF1ax7Ua5fRXxq5X1qXNc
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b359f13 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FdsHoUj-PjsiTO6IAGgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX+R5psQYiioNd
 Kn7KihmhxSo44wUlxralAx4yf9iwUWz3+1MUD2jTjq3qseoXgtrkXhWNm4wKZev5FZU3n2JAhWO
 kyzim5k/xf7SaolH3QzEhunjwj638lh1MYRsfM5EACxmF0iMK+qq119DBXRjbuwO6AtRP5gQ7Hx
 uaL6TJi7n5bFVk4V8CNI53snZ/iarb3/lNlKZG7SNHMwSBxSae451kWpT+QnKmVLcNpysR89Qcd
 ArEjjXGzmz2bbsV1DhLUSI47wDMx5ZtWYMvc8f50ZibkYsQRM18SP3+o8yMEQYRq5YJpzWDlbCb
 FxmllFVG05j7Gmad2NGzazKbqOZL5N7lu2JmXTOnescBFVzRcMlTTkwcRJjiaFy39BMNfIV+Jbf
 Y8fkmrKt9N52+hOWY8tBHi4f1UgA6wCzdfIbonvr5UjPW2fOfWl35Pr4TQQ4ee7tN0gGauC4hZw
 7gQYu8b+qJioNLtaO2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310000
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
the A7xx Gen3 family, along with its Graphics Management Unit (GMU).

Add the GPU and GMU nodes together with their OPP tables. The GPU sits
behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
clocked and powered from GPUCC.

Following the existing Nord split, the SoC-invariant properties (reg,
interrupts, iommus, zap-shader) live in nord.dtsi with both nodes
disabled, while nord-embedded.dtsi adds the clocks, power domains,
interconnects and OPP tables that are only managed by the OS on the
Embedded (non-GearVM) variant.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 79 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 43 ++++++++++++++++
 2 files changed, 122 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..e364af8780f7 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -76,6 +76,85 @@ &crypto {
 	status = "okay";
 };
 
+&gmu_0 {
+	clocks = <&gpucc GPU_CC_AHB_CLK>,
+		 <&gpucc GPU_CC_CX_GMU_CLK>,
+		 <&gpucc GPU_CC_CXO_CLK>,
+		 <&nwgcc NW_GCC_HSCNOC_GPU_AXI_CLK>,
+		 <&gpucc GPU_CC_MEMNOC_GFX_CLK>,
+		 <&gpucc GPU_CC_HUB_CX_INT_CLK>;
+	clock-names = "ahb",
+		      "gmu",
+		      "cxo",
+		      "axi",
+		      "memnoc",
+		      "hub";
+
+	power-domains = <&gpucc GPU_CC_CX_GDSC>,
+			<&gpucc GPU_CC_GX_GDSC>;
+	power-domain-names = "cx",
+			     "gx";
+
+	operating-points-v2 = <&gmu_opp_table_0>;
+
+	gmu_opp_table_0: opp-table {
+		compatible = "operating-points-v2";
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+		};
+
+		opp-625000000 {
+			opp-hz = /bits/ 64 <625000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+		};
+	};
+};
+
+&gpu_0 {
+	operating-points-v2 = <&gpu_opp_table_0>;
+
+	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "gfx-mem";
+
+	gpu_opp_table_0: opp-table {
+		compatible = "operating-points-v2-adreno",
+			     "operating-points-v2";
+
+		opp-468000000 {
+			opp-hz = /bits/ 64 <468000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+			opp-peak-kBps = <781250>;
+		};
+
+		opp-625000000 {
+			opp-hz = /bits/ 64 <625000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-735000000 {
+			opp-hz = /bits/ 64 <735000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <8175000>;
+		};
+
+		opp-854000000 {
+			opp-hz = /bits/ 64 <854000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <10687500>;
+		};
+
+		opp-1000000000 {
+			opp-hz = /bits/ 64 <1000000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO_L1>;
+			opp-peak-kBps = <12450000>;
+		};
+	};
+};
+
 &i2c0 {
 	clocks = <&segcc SE_GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..ccbdf4c4381a 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2213,6 +2213,49 @@ tcsr: syscon@1f60000 {
 			reg = <0x0 0x01f60000 0x0 0xa0000>;
 		};
 
+		gpu_0: gpu@3d00000 {
+			compatible = "qcom,adreno-43051701", "qcom,adreno";
+			reg = <0x0 0x03d00000 0x0 0x40000>,
+			      <0x0 0x03d9e000 0x0 0x2000>,
+			      <0x0 0x03d61000 0x0 0x800>;
+			reg-names = "kgsl_3d0_reg_memory",
+				    "cx_mem",
+				    "cx_dbgc";
+
+			interrupts = <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
+
+			iommus = <&adreno_smmu_0 0 0x0>,
+				 <&adreno_smmu_0 1 0x0>;
+
+			qcom,gmu = <&gmu_0>;
+			#cooling-cells = <2>;
+
+			status = "disabled";
+
+			gpu_0_zap_shader: zap-shader {
+				memory-region = <&gpu_microcode_mem>;
+			};
+		};
+
+		gmu_0: gmu@3d6a000 {
+			compatible = "qcom,adreno-gmu-753.1", "qcom,adreno-gmu";
+			reg = <0x0 0x03d6a000 0x0 0x35000>,
+			      <0x0 0x03d50000 0x0 0x10000>,
+			      <0x0 0x0b2a0000 0x0 0x10000>;
+			reg-names = "gmu",
+				    "rscc",
+				    "gmu_pdc";
+
+			interrupts = <GIC_SPI 304 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 305 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "hfi",
+					  "gmu";
+
+			iommus = <&adreno_smmu_0 5 0x0>;
+
+			status = "disabled";
+		};
+
 		adreno_smmu_0: iommu@3da0000 {
 			compatible = "qcom,nord-smmu-500",
 				     "qcom,adreno-smmu",

-- 
2.55.0

