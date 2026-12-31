Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66862606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l52kf7Mz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YdDuWTs6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE04210EDB0;
	Thu, 31 Dec 2026 04:57:48 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7709A10EC28
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:31 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26bCn3854789
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 N2Fvxbuax+PF5bOryOLOH92daN+s3PiMvU7PQ+nU7Yk=; b=l52kf7MzInW48d4V
 cV9igyeDGQ14jT18YK0G7LIdWn9jddx4hlREb9JX8b70pTlIq9bmfAPEclGBry1U
 lvlFkQPeW5XHnllJPv8zvOEpGis/dA8u3ZrFCeopm9iiVEyAFZzJdBh8NuSPceDL
 Dl6H1lP+VFFVeGiPevnmTCPhQV2Z0sDUVobahDYxfkACVZCGEalyu/fYgy2DoDwP
 Xtf+CdmQnNluPWIKz+Ld0cInGCXyjREU8BxMM2qZdgAYgLQWJbOnMz6BUHNE1m0u
 WExEdsZjSJEabhWas7AWyBva25XlkXOG/KA3rlqqmmVqH47JyOkI7yGBBEow4pFJ
 //abLw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx8vd7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bbd9ebc831so5632662a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693049; x=1799297849;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N2Fvxbuax+PF5bOryOLOH92daN+s3PiMvU7PQ+nU7Yk=;
 b=YdDuWTs6AbAxRE4b13BIYg4TtRNA0Y04iidc+MrVSvdULYQ9sBLg1v55TOFv1ewf3G
 xdvCqBZXWhRtdyiMHs1yREWCpPwyGwMkrvBUtFrHRIc6y4P6QzZvUKDmS78TNREknOFd
 Gfpuw2xNjFRp7KZ9peObo1B5SHc8FypOFSOq/ejFyQFRAf+FECUpcHuOZ0JqDDFcFtvL
 bSmEgP7Cv0/k93tuzaIfwOZtta7FMWmqdF61rZw72nZIyLlPYGhCLHzNGT1VpXzllwAC
 XGTohSZiwXzH9qmvJaebQpiSkKQSrc/hpW8pMm3JWogUPdYkrTjF3yMr3IBlUlJYua1Z
 AiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693049; x=1799297849;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N2Fvxbuax+PF5bOryOLOH92daN+s3PiMvU7PQ+nU7Yk=;
 b=geRYQif1wJ/EFrotWQ7kVZ1sKadJGaqKOTptZoBpRsNFucBKVd+Wh0x25JsNwvjob/
 WtGlghWieM8Eb1TYuUJgPLodASdg42++QwQxrRJQLiybuDCHi6jonTXftvKJz1kLrVZx
 zl7aEAQ544jg58taXL5Dif/MDWz+HlIRH+YNat4M+GmhvrqBiuq5v/W/l4ejSQRIC6wa
 RYPRTFalv0PUCEScM6Wu8dr4ewmnexVT27h5MwjJXGyVwwUtUvim7F8wzXXtjpsgoiit
 YSV1geaBeATwL5YCDgGhXr+pelP9B5crkteSgb8UguOYTMHMCNnIWmJFK5WSLzNg8TIR
 bGUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHMMH0ISKnUNH0FqrD6CXR5FiIJZSLKsd8v3ZEK+kmZGBV3zpJKcYQG+1Sj1r69BV+PXBz0cKlm7Js=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFyoXSdpKjdm0k+BxFM0u7pFH5Lk6QoYNFlERtjaHRH4nk+3/jk
 CcURDPS/onK6yeYJvoEJjAtUF7eHg4rArhgjtr1orOcPaAJgRA5LM8nD5T1IO3Kn1lc1Q0cXCht
 7B1yijtOkOaYfgtUVIJ7g2eQY241BLGEl/+5bo5hykHCGvkGyj7mozS0xNH7uHdmcPzXwBQY=
X-Gm-Gg: AZFdTZehWFem9NhTQ1HLMfGS/33zYJvo59fNGWrzz9NB52cmJU7vo/8Y4uZbFxWIrBV
 0JMPB4EWAGSMfBtDh7khUX8tmYOlyf3PtQxuQ1rBMproMpz3zOsKsXnN6j4CkeW4wPllQQTof2O
 2dgOzokgyIY/+ZoohG6nWMy5HxCkkJgwVRpFz4s2nqW0swrD4CsNkNc8FL99tJ/jTdQaadBPE/m
 YG0TG+pZV3GiViylZS+5P4BpnuztGeQvY+NWE8ocb/7uuhOhtQmlHFD5bqufCF5Pg1FjXM4Ul/t
 TavXyYXkzkmIljnMmcXSIEQSHIoSeF8iAvQlprogMxocQXvfduJ93Tpj+z8VgWtM8bPUXKIQTxx
 t7DWe8q23h6Az1U/OUvJXF2VV8NtFrzmuronfUBI4fcgNwrRIPqzM1JkjIFx7sKUjjfdtIvxXnW
 nyu+o6TvGa
X-Received: by 2002:a17:90a:c56:b0:3bb:bfe9:5884 with SMTP id
 98e67ed59e1d1-3bbbfe95c2dmr16380085a91.7.1798693049374; 
 Wed, 30 Dec 2026 20:57:29 -0800 (PST)
X-Received: by 2002:a17:90a:c56:b0:3bb:bfe9:5884 with SMTP id
 98e67ed59e1d1-3bbbfe95c2dmr16380050a91.7.1798693048739; 
 Wed, 30 Dec 2026 20:57:28 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:57:28 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:29 +0530
Subject: [PATCH 07/10] arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU
 nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-7-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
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
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=5167;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=Y/OSNgo/5fFNR1wIjIKW7NSO2CDPQc7pnuBhfd4AdDc=;
 b=EkbqTEXr1SNo2uQQyf2LP1FBskfxG2U12vSBu77WBjtvg7Hi69fEpRcdxK0PLpjdStNtx1b3m
 l1ZwBy8iT0yDDPwHtwHa50bi9Schkg0Oy1aRWgNLrh5/WbjHVmPYeXI
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: _ADeKm7nxwJ7zoiPG6rK6BNttyJa2rFc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX7bZthXGWgu9E
 3vCrKH8yfS3fUdKN3xACl/fykJJ1acNCsw0zmA/XG+RzUU2InaD+pubrCNpNHknk3y81A4YCCup
 c3y9RpGaI6mKXem1nSvoITcwRY33GUN4DpleP7A8iGySb3/5l4FemMiYpgW7j+/w9/0V2fVOKV+
 AgQFzz8hMYvl7CuXR2fjQCM0f6nbMDcpPl47k7Z0r22NYrEu0dnKlFpBUVgRYjByojN/okkGq/B
 +tBia8r/IZDew2pr4zob7g4uKcYUS7Q0nr+czfHOXkzJ1rvdX89VqpXdUcrBomjgJmAsYJn/7tD
 P3NJuldxYWTL73tDj2QWcj+eomW6Mf7V9swcU44GpAHJNfHFl5ZYFvJ5s73dOnhzq18tBT/EakE
 qHlX0i7gFQd591TNJL3t9ZFe7Hr4jl6+QiVAqMgo1Vi8caLCvX8VoogT7se/0nI1Yz7TpM0/pMb
 MOUNjghgIeBcLL1WVYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX/83NMKdsMVEA
 96KWnPUy5Cy7TWvSKOHvsXoaxWgdTgSpHp6n10lKwD1jBxyV0YKjD99gZ5qi5DHzGbID4gInjS6
 iJ7GYn2moebIK+BuRcE3zNb8Eqk4AaQ=
X-Proofpoint-ORIG-GUID: _ADeKm7nxwJ7zoiPG6rK6BNttyJa2rFc
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b35e0ba cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AGp2h_xQ9cyXOqCarAoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019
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

Add the Adreno 735 GPU and GMU nodes for Nord's second GPU, with
register maps, interrupts, IOMMU, interconnect path, OPP table and the
zap shader region. The GPU sits behind adreno_smmu_1 and the GMU is
powered from the GPU_2 clock controller.

As for a753, the SoC-invariant properties live in nord.dtsi with the
nodes disabled, and nord-embedded.dtsi adds the clocks, power domains,
interconnects and OPP tables for the Embedded variant.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 103 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi          |  43 ++++++++++++
 2 files changed, 146 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index e364af8780f7..52a06594fed5 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -155,6 +155,109 @@ opp-1000000000 {
 	};
 };
 
+&gmu_1 {
+	clocks = <&gpu2cc GPU_2_CC_AHB_CLK>,
+		 <&gpu2cc GPU_2_CC_CX_GMU_CLK>,
+		 <&gpu2cc GPU_2_CC_CXO_CLK>,
+		 <&nwgcc NW_GCC_HSCNOC_GPU_2_AXI_CLK>,
+		 <&gpu2cc GPU_2_CC_MEMNOC_GFX_CLK>,
+		 <&gpu2cc GPU_2_CC_HUB_CX_INT_CLK>;
+	clock-names = "ahb",
+		      "gmu",
+		      "cxo",
+		      "axi",
+		      "memnoc",
+		      "hub";
+
+	power-domains = <&gpu2cc GPU_2_CC_CX_GDSC>,
+			<&gpu2cc GPU_2_CC_GX_GDSC>;
+	power-domain-names = "cx",
+			     "gx";
+
+	operating-points-v2 = <&gmu_opp_table_1>;
+
+	gmu_opp_table_1: opp-table {
+		compatible = "operating-points-v2";
+
+		opp-220000000 {
+			opp-hz = /bits/ 64 <220000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
+		};
+
+		opp-550000000 {
+			opp-hz = /bits/ 64 <550000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+		};
+	};
+};
+
+&gpu_1 {
+	operating-points-v2 = <&gpu_opp_table_1>;
+
+	interconnects = <&hscnoc MASTER_GFX3D_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	interconnect-names = "gfx-mem";
+
+	gpu_opp_table_1: opp-table {
+		compatible = "operating-points-v2-adreno",
+			     "operating-points-v2";
+
+		opp-265000000 {
+			opp-hz = /bits/ 64 <265000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS_D1>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-360000000 {
+			opp-hz = /bits/ 64 <360000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_LOW_SVS>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-467000000 {
+			opp-hz = /bits/ 64 <467000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-622000000 {
+			opp-hz = /bits/ 64 <622000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L1>;
+			opp-peak-kBps = <6075000>;
+		};
+
+		opp-679000000 {
+			opp-hz = /bits/ 64 <679000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_SVS_L2>;
+			opp-peak-kBps = <8175000>;
+		};
+
+		opp-750000000 {
+			opp-hz = /bits/ 64 <750000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM>;
+			opp-peak-kBps = <8175000>;
+		};
+
+		opp-849000000 {
+			opp-hz = /bits/ 64 <849000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_NOM_L1>;
+			opp-peak-kBps = <12450000>;
+		};
+
+		opp-923000000 {
+			opp-hz = /bits/ 64 <923000000>;
+			opp-level = <RPMH_REGULATOR_LEVEL_TURBO>;
+			opp-peak-kBps = <12450000>;
+		};
+
+		opp-1107000000 {
+			opp-hz = /bits/ 64 <1107000000>;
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
index ca5cc3d61a6e..4f3b18f78fdc 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2433,6 +2433,49 @@ ipcc0: mailbox@9007000 {
 			#mbox-cells = <2>;
 		};
 
+		gpu_1: gpu@9800000 {
+			compatible = "qcom,adreno-43030e01", "qcom,adreno";
+			reg = <0x0 0x09800000 0x0 0x40000>,
+			      <0x0 0x0989e000 0x0 0x2000>,
+			      <0x0 0x09861000 0x0 0x800>;
+			reg-names = "kgsl_3d0_reg_memory",
+				    "cx_mem",
+				    "cx_dbgc";
+
+			interrupts = <GIC_SPI 690 IRQ_TYPE_LEVEL_HIGH>;
+
+			iommus = <&adreno_smmu_1 0 0x0>,
+				 <&adreno_smmu_1 1 0x0>;
+
+			qcom,gmu = <&gmu_1>;
+			#cooling-cells = <2>;
+
+			status = "disabled";
+
+			gpu_1_zap_shader: zap-shader {
+				memory-region = <&gpu_microcode_2_mem>;
+			};
+		};
+
+		gmu_1: gmu@986a000 {
+			compatible = "qcom,adreno-gmu-735.1", "qcom,adreno-gmu";
+			reg = <0x0 0x0986a000 0x0 0x35000>,
+			      <0x0 0x09850000 0x0 0x10000>,
+			      <0x0 0x0b370000 0x0 0x10000>;
+			reg-names = "gmu",
+				    "rscc",
+				    "gmu_pdc";
+
+			interrupts = <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 697 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "hfi",
+					  "gmu";
+
+			iommus = <&adreno_smmu_1 5 0x0>;
+
+			status = "disabled";
+		};
+
 		adreno_smmu_1: iommu@98a0000 {
 			compatible = "qcom,nord-smmu-500",
 				     "qcom,adreno-smmu",

-- 
2.55.0

