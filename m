Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46230606A682
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5JIPXfY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=arJc09dS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A369210FEB4;
	Tue, 15 Dec 2026 13:33:58 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 285B810FEB4
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:47 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1d3a4090949
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xRcIRElqxYMlH6ZB0pv1ShxFh+3OmHrydzA/qbCPEDQ=; b=I5JIPXfYsqr/6ugy
 VllwRSWv0kw0Ngt3ZGwG09QUw18J0zszmBk1LcYdFNAx2gKRTX/+I8mVuzFLNM+9
 0dYGbLvhdmyE5rNUNVfyULLeJH7pPA5ye2EKfKwL36Kf0smopjHhtV6PaW+KTv3t
 tuG+T3q3Ma+opR8OilRxjM6JoxZjpcrB0NvQc7073h2j6N2GXhhkPnjS9gk3LYrl
 owYUpOQcSLd5XmNcGewN4CJrvwLJRUtyqi/dSG6zzxHhYfcJka1uoc1wOTV2OaPZ
 kcFxeGUgmt9PtbYm0aUDrJpu79J4ea1yYd0/F7jpmCR85ES1T3NdF7RLRr5hNIGc
 oK3zJw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbkqs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:46 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b456fee3b2so876992a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341625; x=1797946425;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xRcIRElqxYMlH6ZB0pv1ShxFh+3OmHrydzA/qbCPEDQ=;
 b=arJc09dS0Wrl6JxQo3LuzK6W0EkYBln4AMFqzgvuGbqYQHU0dY+sVWY5Qme6K8tDEC
 FUhgX2/5K3RkJ2EoCDxJwRqabpP3+AzT8z+vAdh88p5RgGGI0GoLr4e8HYL1GwA7dlrA
 pUIsRrCp3sBnZ8ls8TCJMIzpS/491KOYhFYeEf6fIWitNFR+j2UEiNImDST4yAIT7bHk
 3TQuQHW9wEMoHU7VL/FG/zED0PhnYkIjGCTCCur/Q+3j6dBghcxr71OsYoXMlh8Oal5D
 wULLThoCpMmITarhTBbcpgJUGUD9CaPQxf109UoXOXEuSmWBbkP1QMlthF34xAbM1ugx
 t7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341625; x=1797946425;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xRcIRElqxYMlH6ZB0pv1ShxFh+3OmHrydzA/qbCPEDQ=;
 b=dX32k8V2PP5Dh/kVvfa8zYu9PzRdKMPJjx/xOlzG+E7KgMeUvPxG3F04TMzjtV8FYk
 qEjC1MULUsX+BDxrc6wDM2LXWLHzcLDy+SClUkupmAuU7qS1HkK95F3nD/bn/GH8CdIh
 +A32sCbaeiW4hKJKjVYB/OKWTuYBqNw8yT7+YV3AoBoOseancpTaWo7LWk8YWb6kA407
 1gBDp+1cxsapcyXkm5e8Ffm8SGG7Qo0YmCan3uq7W4YHe2vnLTAwqvvJcrWBMvwy58zz
 nEM/P2bQ445p9BZrW1tW6nSI87USfy7/TTt7Vdxwkl6cfmtvUbvm8LdLjTEnl9hawAqN
 V69A==
X-Forwarded-Encrypted: i=1;
 AL+hErFLCEtZXoP3vYS1nORhSHD0b33VwNoWdBN9TjdMkbdLURAI6PAHp9qDSq0cLYBYXzLFWWc4BTZAT7M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEq89DVJD5ukXCaMFYQq+sHmhsxaJbWB85knEu2I7RQTZZU5uG4
 OODgiX/PCvjWoTjLs8XHgFO83yzzkw9B5/F64KhOewBxjmjAjvNURWBGftEVg/lpKXRIzfk33T0
 Qdehj/wNEV73EEb2fPD8a+kkD7O6jV9yTuJLYapTiEuFsa+AKr69zU7NMUCIY3J6gRO7L+Og=
X-Gm-Gg: AZFdTZfKcTsY7vWKRL57eQLB14/lAHErmT0iOqfgdoNii3K0nfKnTNMySCu8q+toCi2
 3TJ1evPv3wsrC9IqiL/qbZGvWZumELREDxhXL3/peX07Pv/wEHC9ReEe2++D1W8OF2pnLoqC6+j
 DzkfDSj6of3Cay98gNPqH5498QkQ0RW47MCSwpnaWSqiUTmhmiA+O064j6MG9lWGwhetDx7lCIw
 DuLkLBiFZXXs4I365vkiPec/1neO/lkZmtVsyGthcgpB2L8AFfdOGrIqe8yujgnDuQB9VwRYxNj
 Llah1htkIB3mfkEYWknjWoB+Y9SSQDT0GViTgJlxBk9eSlqG9Xf3qnW22SbIFtHM+XKAUlVLxH5
 JeeR8YBYDLutuFdf3PrSaM3PhBra+tktAVqXFIITB4tXG2GJzLUs7e4N25J2O2smOLtbibeds1g
 ==
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id
 98e67ed59e1d1-3b93147a04bmr1915616a91.14.1797341625126; 
 Tue, 15 Dec 2026 05:33:45 -0800 (PST)
X-Received: by 2002:a17:90b:554b:b0:3b4:d22:85fa with SMTP id
 98e67ed59e1d1-3b93147a04bmr1915562a91.14.1797341624599; 
 Tue, 15 Dec 2026 05:33:44 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:33:44 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:33 +0530
Subject: [PATCH v2 08/17] drm/msm/a8xx: Enable CLX feature on A845
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-8-25da554ab8bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2757;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=ucZTmAqqCI7gOP7ouSdi/e5GlgaDFczwTVHH0UdGmdU=;
 b=ytN3hPoVhVsKAJ2sfx+rUBF8ZxtHvJNt1O5v9DqeOfFjUpZJIxxBLujFVtLJO8xD8iFXPvUFX
 BqzhoMxlRDMDBfHBI5rlnkToFAhcqChrDGodDlgpKBt8CmEWZIv4NMY
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX21JFBxaFC+yy
 mkHSxGpCjqhlo16Vplb2cwjopdIEqw1+NmDNhf48jtYmfNUyi1hPY5xyKtH8xHozyw2S28yOL50
 cjdWMDSu0RgtZ8D+qBmyD59xvMfB72k=
X-Proofpoint-GUID: HdQOwC-T6VYKBu_JLp3s5m0iVmhQlmCq
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2141ba cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=LPsMM9aRbwtvba6vAKUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: HdQOwC-T6VYKBu_JLp3s5m0iVmhQlmCq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX0m4nfHXoig4r
 KkBsnrNyl+jrTtEgqIa6n0J1dD786D8oL1m37WoOQ/xfC8K5pS66GmjuuKN/tcsdP5+Kt+UsKJi
 EfdK0EuRp21W/H9IoIJSon6veJOgaZXHLNGoSaZuTQjeXgz1rXqDDCfEO71tYQQiWBGOcXyKg5M
 QSjZEpQrLzqz7iOJbjFkb5DCkBZgRRmNRV2j6cKhrosxKk0AUtnAJuJbtAGrf6UXKiCXABUovKQ
 genKHYvoiROcAgAdLIu9Skoz7bBuM6og6hK2fT0l2jpPl+8B/ImoPzEe8uz8jYeZuP3seNfRgqS
 Hw8evjQ7MLpyZz9zDM7u3EVujBOFV3aYmR/PZ0rjeV154zt+At4xLOhy9FPhUKs2jst7w4httEZ
 DW4jytJp2fZ12cgCSaRByy2LiMytz3ZJF16yGAZd0LsHghIza/yvN3wKHfUTzGVCj+nc3nPRn0p
 74kDVkOz+Je21hN+wjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053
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

Add the A845 CLX domain table and the IFF/PCLX limits table to the
catalog. With the HFI plumbing in place, this enables the Current Limit
Extension (CLX) feature on Adreno 845.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 86 +++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index 12013311ef88..7afa15db7440 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1486,6 +1486,90 @@ static struct a6xx_hfi_limits_tbl a850_limits_tbl[] = {
 };
 DECLARE_ADRENO_LIMITS_TABLE(a850_limits);
 
+static const struct a6xx_hfi_clx_table_v2_cmd a845_clx_tbl = {
+	.version = (2 << 16) | 1,
+	.domain = {
+		/* GX DOMAIN */
+		{
+			.data = CLX_DATA(60, 4, 1, 1),
+			.clxt = 10,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+		/* MXG DOMAIN */
+		{
+			.data = CLX_DATA(60, 1, 1, 1),
+			.clxt = 10,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+	},
+};
+
+static struct a6xx_hfi_limits_tbl a845_limits_tbl[] = {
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
+			.sid = 0x12,
+			.mit_time = 3,
+			.curr_limit = 24000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x7,
+			.mit_time = 3,
+			.curr_limit = 6000,
+		},
+	},
+};
+DECLARE_ADRENO_LIMITS_TABLE(a845_limits);
+
 static const struct adreno_info a8xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x44050001),
@@ -1774,6 +1858,8 @@ static const struct adreno_info a8xx_gpus[] = {
 			.max_slices = 3,
 			.gmu_chipid = 0x80e0000,
 			.thinmem_config = 14,
+			.clx_tbl = &a845_clx_tbl,
+			.limits_tbl = &a845_limits,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 32 },
 				{ .name = "MC0", .buswidth = 4 },

-- 
2.55.0

