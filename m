Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD3F606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pork+EUI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDC2010FEF4;
	Tue, 15 Dec 2026 13:33:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4796310FEF3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:38 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD19OP1238311
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=; b=S7fLHc+SJdm2w8d4
 Hy/Q1BoA9d//XU90vOop/AnYg50HqA7GOT9fG3sQs8QGNIcO0uWGF60dV8NysaVq
 tYX+kBHgCxVC3NtGzOZg3djZNaIKAaFwaNpHrPDvwYLMXkdUmNtR6mpfb4r2r1Sb
 EQKWjZQb21mIwf350SWusiahsZtk5MY5NDK15exP4hX5EJQd0gA3w7yWQ7bMXhpY
 6/hTNUAQ3O8dZyjTgtaBB6EKvnuJ7X01rRenjkkNJAlxlBxOLxum+m4hRcKOeO25
 F27Cl6WDnukhZulKKiyXN3hFXQLrlYmAjiouU0ojFSR2S8UzTcb795yN8efRbTCq
 DVX4KA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj51b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b42c3dba96so1043928a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341616; x=1797946416;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
 b=Pork+EUIwKxWFi55q9hordBONl75KGFzTYOh8tiISKGIoCgeGDsaDacJSgKGcGKF4W
 Zxxrak9SaRUr97stn1uWlH6I137xrPQFrHDZPvMK1B9w0QBoEAM1FAzHVTKkUY/uQcLD
 CLZaCwozONzPWBqhcszrs7nb0IQ792yzXKozAXsP2Cy/atvVe7cqJ2cgJIN81l6ipPEa
 CVQwvGoi+8YTPbivDpV89gNrE27xdCddCZKf1yaD9SUXOJRRoJHZXt4liB8WlogQ2/Ba
 RLQvhc3qVd7G2Jj4i0i1Wp1705/Qx6QZHA8HQNmfAzyuQVr7ZRYW+i0PL+4BXCxfa9Nm
 ECbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341616; x=1797946416;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
 b=FmvDZb+dSjdaSyiIp/GEdGOPE938k1g8v7OIhql6QxzDV0TETXfkA6exxIiFBG0WzN
 7KLqQtvJwS4jBtUcZpiMFuCxlB4RfuRIAJYAKCtoeESCKT1EoCxLZ88dTFJRjTkHiK0m
 Uazknr3xTcLmK6QPqS3rX3xWogleFYU2e1u5o9ixc8uzQqj9CiwsdlVQTLCB0b5b9vAD
 C+9bTa08PP0qGTT0djJdHRKox39PAgatRwB6MY6+w0VuXGwIR7DFLJrkMtLVhEuOfDhs
 CAVEWl6bM1/yZWt5f2ykUSGmB99c+5U16zrldNWNSIueut62iP8eLHm6GcRo+tlwFA6m
 PFHw==
X-Forwarded-Encrypted: i=1;
 AL+hErGkCVUzX08tRPuexSoL71xWLYgF/AovjjTGKVky0VMnjoDmlTTpXE10zT8p4/HpntjKZc6vdRIMTS8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFQHAHdHRBGcJfpmcnZuFQg/Aa5Qnt9Sma4PJ5/w5SLr61MuU50
 b/GCaNIgnvrsvcJkdRhLWGHx13c85D9SmFGaubJSzKt7Sia8qkzk3gj5EvQR8dvt/Y3GS7Qs1E/
 duSKmB0ePdvdUckG2kXZxl828ioiL/l0eu87EoWuTTbz5EJerRX6xrzbgQvzdfgGaO/3m/T4=
X-Gm-Gg: AZFdTZdBZ64Jl9nwqbl/g+JxXuFcDNJiZiwYbVAGfnA1WG7keXRKzU+LTEp6cbkLLAr
 gtHEYhR8cmfi7tdzeLNzyWEfeeLOfG4CBSBkQBeXR+YYr4x0vcoHYwsXw/9hAKew79FPkhGdklw
 meeNffjwZGcxvie0z+nplVChdQHVkQVto+wgXPyoxBJAl7cQR+W7WcAWFvbESBMEmMH3eJN18B5
 x/ZKr1dWO4g+nqG9JRNupzeYAQ7sj/NcTEkT4QHw9acljkgjzPfsjNXPC+bPR4iXmn6SbaS6A/Q
 GskvEfu8VPLWDB6A4gXParr/1Le6n+lNDI+nm46kaQRf8497QQ/KzXSKAxVeTadX8BGlX0T2oRJ
 zOItOydcBQ6fcyP2Rb6A/p9u4AhBcBuyTDPgYc1WSVTfF8xigm83NpWtqEjWA47wa8zR5wqayXQ
 ==
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id
 98e67ed59e1d1-3b8e9ff53c9mr7989350a91.32.1797341616166; 
 Tue, 15 Dec 2026 05:33:36 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id
 98e67ed59e1d1-3b8e9ff53c9mr7989318a91.32.1797341615732; 
 Tue, 15 Dec 2026 05:33:35 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:33:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:32 +0530
Subject: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2844;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=GYUoBSNWMtxc4Yzaz4HS0TLJJ07zvTth2s55ke5lT70=;
 b=G77IJqFLrrShWFyVQe83z6H7rDO38CQFW9IQLnMwRlNhdT47TaNdNID75xIL5U4NFO7WVwVJI
 G5MmkU3y7YXBtKtY/8TbC7vf8rY5+BvbSz1Fs9vUqRjh2EoD3DmMRWM
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: afAxNvC6kTNESGgVTr3yzZ_hDV0FWhSj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX/qeKwS5z34jc
 IXSFrYRBregWxKDD+taz+YZPbGHEFEH3ejkF6aMxTb1MVHHnM/sqH19ME8I7Fa4txN8GDBdj6e+
 obPsUvGVoR7Yvb5mTPSVcWh7GzAbUnpXoKcP5OP2U7zbgdGvdO+se9uK0C5VPp4PiJs1SxVEBzH
 tI3iTBLEB8EmgQ3URYt+sOuUpzZaHz29y38ByRjhMuFf0U9QKcXqleOX6GvcpsUztEXNyYmmR4B
 SFxmh8tiTaFy+a2vEFGHzoMb4Srd3rb4VpRU1HChMhF80DjSTSGrK8+zAF98XO1iKl8TEOqYd3i
 t/HsDWvFJ3f/CRsS8kiIRIArxXZjxNEaDz6NWCj16SXjr5n3rlfaNkRxuG7F1iGXWgbizRoD7+1
 990H4jT76+5oD18llexHHT/a27eFHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX28lh8yC6wdDb
 VBzvTsScKYcg30twa/DTBA63wyuiC/tY2/60zYNFLsgLxBvCvhiW7HTU2hNQR6v0yy80pAvDQa4
 Emh8Ihak/5FRntB7isGlvS/vbW6pLJ8=
X-Proofpoint-ORIG-GUID: afAxNvC6kTNESGgVTr3yzZ_hDV0FWhSj
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2141b1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=f3gVV5N0Pm5UnAVODiYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the A850 CLX domain table and the IFF/PCLX limits table to the
catalog. With the HFI plumbing in place, this enables the Current Limit
Extension (CLX) feature on Adreno 850.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..12013311ef88 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1401,6 +1401,91 @@ static const struct adreno_reglist_pipe a850_dyn_pwrup_reglist_regs[] = {
 };
 DECLARE_ADRENO_REGLIST_PIPE_LIST(a850_dyn_pwrup_reglist);
 
+/* Gen8_11_1 (A850) CLX/PLX/IFF configuration, ported from KGSL */
+static const struct a6xx_hfi_clx_table_v2_cmd a850_clx_tbl = {
+	.version = (2 << 16) | 1,
+	.domain = {
+		/* GX DOMAIN */
+		{
+			.data = CLX_DATA(60, 5, 0, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+		/* MXG DOMAIN */
+		{
+			.data = CLX_DATA(30, 1, 1, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+	},
+};
+
+static struct a6xx_hfi_limits_tbl a850_limits_tbl[] = {
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0xC,
+			.mit_time = 5,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x12,
+			.mit_time = 2000,
+			.curr_limit = 5000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 0,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 5000,
+		},
+	},
+};
+DECLARE_ADRENO_LIMITS_TABLE(a850_limits);
+
 static const struct adreno_info a8xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x44050001),
@@ -1732,6 +1817,8 @@ static const struct adreno_info a8xx_gpus[] = {
 			.gbif_cx = a850_gbif,
 			.max_slices = 3,
 			.gmu_chipid = 0x80b0100,
+			.clx_tbl = &a850_clx_tbl,
+			.limits_tbl = &a850_limits,
 			.thinmem_config = 14,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 32 },

-- 
2.55.0

