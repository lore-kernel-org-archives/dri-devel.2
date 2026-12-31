Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A838F606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M5cGV6To;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzH2S8tA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B51C10ECAD;
	Thu, 31 Dec 2026 04:57:33 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF10510E8A6
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:16 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26XNj629872
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 s7zEVrD9+EKo2PUNYvqv977aGUOnB1GbZq64OCubLyw=; b=M5cGV6To2aknmiHR
 lXlSKXRj/6XoiWqOKwXsIKRxtGcypO5IXhpoicohswzVEI7++aQH+P9blJftX6Fi
 RmROr4CGVEmCxhHAHtWJUqcYyruCYVkwnmdz9QbILnDT9TvMS/ZiaNLJImYaR30Y
 yBQjT4PhOaEDTHyHvqkT8fb85lVBfQva2JT47ajMj8HeY9T4YNifM80NZ9sXkr/6
 mi/sUt4LmxmBPcigBhY++CF66g52mdcNx+IcYm1aSt9hrsW/P7j1Cz5jpzyOuyxt
 Do4CRMFrCq/oSlmJ3L45j3i5+K52XORBfHyFR6JBY7hdSOpZ18es/590cT66lfA/
 ogDbiQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m39unb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bb9ad93808so7475628a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693035; x=1799297835;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s7zEVrD9+EKo2PUNYvqv977aGUOnB1GbZq64OCubLyw=;
 b=UzH2S8tACq3WTt7LgLzWQtAMMlfH7P/fHFiNcMlbPkhLdsM1ngPBDutemL46JFGRJy
 bycydGuz+ChNlHVBBr0fZR7pA5LJQl1ij17VDDiGZcZJQK29Y0FpcHg0EN8sfEoXVoHX
 LxoUKtSQE66QXKjSnkWQQzx67p9s6bLGV7ozg/z/kQOSLmnu/p4eLO4BLCXAEocSAyU6
 TpOq92GcI+WxPo93chU3OeqhFtitaKoeXxToqmsuaOV6Vkm1rRdWLZMbGBrryfMN7ry+
 FozsClUYWMMy7jw75LbCQjQzrGy7XhHGxV/cDP2wBlTPLK/zhR9Bwtdf9fAbtwPXZrNd
 /0Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693035; x=1799297835;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s7zEVrD9+EKo2PUNYvqv977aGUOnB1GbZq64OCubLyw=;
 b=0HRT+s1mqlkmqdTshLV9NWbIO/CKvZu+TBsrkkgKnZn6ASx44+ftcWt08/Q498XvKw
 qXQ1Lmm/c7BW1AiA8+rUXNBz1vRF67/ICRMeGXP+591aqzzS/vDpgxfqxWlOIxyZrvFk
 gHFsSs/UXWXxC0lIhufLE1vy+noxaXvQWO6+meljOdCF9fHjpZ2zuD10WTHO6W39Ib7m
 /fFdX0o+ZUeu8q28ibOwDUFS6J2eA5qxl5TVgW19ZAm+zz88OlWz+Cr1sA8VvExH8MWp
 4O1e152zr63VyhvymoR/XL4SDs0WaeHAxAPbUC0ECjEWPSU5fiSgDRXAYqUYDN8h4Gmf
 ZgrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHWXVuLfPhSwjC5UH7dXXCTE7ywXmY9ggDq13cjb0xvJqf7TcQxOq2bAayFMD4Ktf8DZiDjScEFm3I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEaYgCAnKbWRBlsqGkAtKMcnwqobqwiyDICC+UbjSv0G1yWzWrl
 ZKmVFYU6PrfyNxnuthoYvjovSb8nlUzyRpPe8h9DnlgIoHaLlivB90zNCQvxvNyspE0L+oQ2KuD
 x+wvb0e3QEOgHzhrvCwhUtcJsuO3pbZy7ACHbigykOA3QQj1HVKMZcsw08xVSn3IBfEnyL/Y=
X-Gm-Gg: AZFdTZfrT32bINJkC2W3tuSAirg3ZpYy9vg+pCflDERCDbWUMBsLq4PxjXvmNVQ+83h
 +UTuK/J8CZ6CSIKosjOzUlnk6h+oKDPQdD2lHDSJSQAP5RIgWjZL647Kxt4lmnu70tpsAqnGpRq
 xCB6v83z6fAAjbYJ01zPXkMK3DkmgP/n7rtfORIaq6bgcgAnrNYpi8Emcea5gm7UyUw64evqSa7
 K3/890LTVkWwL/pQubMBU3WEeJ+aMwV7PUY23pR5MNFaSD5RMm+u36jWclkwf6SqvKdy7nw2UCD
 NGSTQVoBw/wMio6dJ+XMa+KYrQ/RHC0DL6f0ly2Ky4CqwH+7Id75zjQoAtcjoHQ5PgXza7Q88TT
 kVOXYEbFj7D0nlz/2VM4m4pskVaUWmgzZPoDXlKKjY/b0dxft5R+kiX/muaWsEzs2NP+PrGOh9F
 SsYArh/1pq
X-Received: by 2002:a17:90a:d888:b0:3bc:a2c:c84b with SMTP id
 98e67ed59e1d1-3bc0a2cc9ecmr10297168a91.33.1798693034712; 
 Wed, 30 Dec 2026 20:57:14 -0800 (PST)
X-Received: by 2002:a17:90a:d888:b0:3bc:a2c:c84b with SMTP id
 98e67ed59e1d1-3bc0a2cc9ecmr10297153a91.33.1798693034082; 
 Wed, 30 Dec 2026 20:57:14 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:57:13 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:27 +0530
Subject: [PATCH 05/10] drm/msm/adreno: Add support for Adreno a735 GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-5-e21650131973@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=6893;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=mLupEuS30m/lx+DVZ307Vw0a0cR7VVDX9hkdQFVm+bY=;
 b=3ogxoe6JLWrdhq3oqoQdbm1h7CwsyhtGFjKNoan2eGvxznYYV2XRwUtcvv0o7nkk4xOanHIhV
 4QJEiaUHxPDBMFno0JUQhpxYuRnba3p17k/ml7yOQ56PaaaSb4kddby
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b35e0ab cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=G54rx27M4XMEpvx3P_kA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX82ueFnL9tfV/
 IpBghYszF4J4XK/WR2GOa9J52mhgsMWdY6IncZQ3wqnaw3ZIFuY791eAoCB4ZFkfbNPKcd3dWG5
 YvAuyZl50McveLYzKmG9rcJNTZE75sU=
X-Proofpoint-ORIG-GUID: Krt8Rl0HO_Rpq6lG5KDyOlcLtSRdjXjv
X-Proofpoint-GUID: Krt8Rl0HO_Rpq6lG5KDyOlcLtSRdjXjv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX/9U6MuavOSce
 UA2QFHg953Yq1vquXB3Ll1+Hx78d9oZwqBvHnuaFt2YDhXFlqoOUwMKhNzXdqXkPDC8yMvMtJ0/
 ajrGFikhk0APTdnZpkaCz+CQC1ZDXdbrSS5YkkmQ0JQRyS+Q25rC3xgF1CaHjXwgMr/Okk5UlAl
 eBAwdmLcxFWNAuiEEIyKXIaZKokNRU7ImWWAImWio5/6flRIlehZDroRhZSpMdFKIQbWiOTjcCa
 um/FslKalR4k6mA2BRTgBNrqkY+rv7QPFa9YiosZfVf0kqP7008B19Q/O24wzai+uHo1qPlM5h5
 pWBHFXFrA50Q+MOEqEKkNQYbFnLOyo81PbXeUTBtVL9WaP05LqQ9ZFGjmQMLu5O0qMJ6t+fePKH
 NOzk6UKNdhfxaHIq6MkoMXENTqKKSQxNYVt7Bs8F5E0KWkDGgPAsPR0Okkhb8125Rvb/0qJBzQ/
 r2KwBXuFjNICxGsunCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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

Adreno 735 is the second GPU in the Qualcomm Nord SoC and belongs to the
A7xx Gen2 family. It shares the protected registers, pwrup and IFPC
register lists, GBIF CX registers and bus BCMs with the existing A7xx
GPUs. The differences visible to the KMD are the chip id (0x43030e01),
the GMU chip id (0x7100000), the gen71600 firmware, 1.5 MB of GMEM and
its own HWCG list.

Unlike the first GPU, a753, it is the secondary GPU, so it uses the
secondary zap shader PAS ID and the "gfx1.lvl" Gx rail.

Add a catalog entry and an adreno_is_a735() helper for it.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  4 +-
 drivers/gpu/drm/msm/adreno/a7xx_catalog.c | 95 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/adreno_gpu.h   |  5 ++
 3 files changed, 103 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index d62f900d61a1..19494bba7d91 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1048,7 +1048,9 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 	for (int i = 0; (gbif_cx && gbif_cx[i].offset); i++)
 		gpu_write(gpu, gbif_cx[i].offset, gbif_cx[i].value);
 
-	if (adreno_is_a8xx(adreno_gpu) || adreno_is_a753(adreno_gpu)) {
+	if (adreno_is_a735(adreno_gpu) ||
+	    adreno_is_a753(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
 		gpu_write(gpu, REG_A6XX_GBIF_CX_CONFIG, 0x20023000);
 		gmu_write(gmu, REG_A6XX_GMU_MRC_GBIF_QOS_CTRL, 0x33);
 	} else if (adreno_is_a722(adreno_gpu))
diff --git a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
index 9465ffa3dd12..87cf60c40f52 100644
--- a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
@@ -134,6 +134,64 @@ static const struct adreno_reglist a740_hwcg[] = {
 	{},
 };
 
+static const struct adreno_reglist a735_hwcg[] = {
+	{ REG_A6XX_RBBM_CLOCK_CNTL_SP0, 0x02222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_SP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_SP0, 0x003cf3cf },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_SP0, 0x00000080 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_TP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_TP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL3_TP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL4_TP0, 0x00222222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_TP0, 0x77777777 },
+	{ REG_A6XX_RBBM_CLOCK_HYST2_TP0, 0x77777777 },
+	{ REG_A6XX_RBBM_CLOCK_HYST3_TP0, 0x77777777 },
+	{ REG_A6XX_RBBM_CLOCK_HYST4_TP0, 0x00077777 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_TP0, 0x11111111 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY2_TP0, 0x11111111 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY3_TP0, 0x11111111 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY4_TP0, 0x00011111 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_UCHE, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_UCHE, 0x00222222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_UCHE, 0x00000444 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_UCHE, 0x00000222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_RB0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_RB0, 0x01002222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_CCU0, 0x00002220 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_RB_CCU0, 0x44000f00 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_RAC, 0x25222022 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_RAC, 0x00555555 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_RAC, 0x00000011 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_RAC, 0x00440044 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_TSE_RAS_RBBM, 0x04222222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE2_GRAS, 0x00000222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_GRAS, 0x00222222 },
+	{ REG_A6XX_RBBM_CLOCK_MODE_GPC, 0x02222223 },
+	{ REG_A6XX_RBBM_CLOCK_MODE_VFD, 0x00222222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_GPC, 0x00222222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_VFD, 0x00002222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_TSE_RAS_RBBM, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_GPC, 0x04104004 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_VFD, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_TSE_RAS_RBBM, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_GPC, 0x00000200 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_VFD, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_MODE_HLSQ, 0x00002222 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_HLSQ, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_HLSQ, 0x00000000 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_LRZ, 0x55555552 },
+	{ REG_A7XX_RBBM_CLOCK_HYST2_VFD, 0x00000000 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_CP, 0x00000222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL, 0x8aa8aa82 },
+	{ REG_A6XX_RBBM_ISDB_CNT, 0x00000182 },
+	{ REG_A6XX_RBBM_RAC_THRESHOLD_CNT, 0x00000000 },
+	{ REG_A6XX_RBBM_SP_HYST_CNT, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_GMU_GX, 0x00000222 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_GMU_GX, 0x00000111 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_GMU_GX, 0x00000555 },
+	{},
+};
+
 static const u32 a730_protect_regs[] = {
 	A6XX_PROTECT_RDONLY(0x00000, 0x04ff),
 	A6XX_PROTECT_RDONLY(0x0050b, 0x0058),
@@ -486,6 +544,43 @@ static const struct adreno_info a7xx_gpus[] = {
 			},
 		},
 		.preempt_record_size = 3572 * SZ_1K,
+	}, {
+		.chip_ids = ADRENO_CHIP_IDS(0x43030e01), /* "C314v1" */
+		.family = ADRENO_7XX_GEN2,
+		.fw = {
+			[ADRENO_FW_SQE] = "gen71600_sqe.fw",
+			[ADRENO_FW_GMU] = "gen71600_gmu.bin",
+		},
+		.gmem = SZ_1M + SZ_512K,
+		.inactive_period = DRM_MSM_INACTIVE_PERIOD,
+		.quirks = ADRENO_QUIRK_HAS_CACHED_COHERENT |
+			  ADRENO_QUIRK_HAS_HW_APRIV |
+			  ADRENO_QUIRK_PREEMPTION |
+			  ADRENO_QUIRK_IFPC |
+			  ADRENO_QUIRK_SECONDARY_GPU,
+		.funcs = &a7xx_gpu_funcs,
+		.a6xx = &(const struct a6xx_info) {
+			.hwcg = a735_hwcg,
+			.protect = &a730_protect,
+			.pwrup_reglist = &a7xx_pwrup_reglist,
+			.dyn_pwrup_reglist = &a7xx_dyn_pwrup_reglist,
+			.ifpc_reglist = &a750_ifpc_reglist,
+			.gbif_cx = a640_gbif,
+			.gmu_chipid = 0x7100000,
+			.gmu_cgc_mode = 0x00020222,
+			.bcms = (const struct a6xx_bcm[]) {
+				{ .name = "SH0", .buswidth = 16 },
+				{ .name = "MC0", .buswidth = 4 },
+				{
+					.name = "ACV",
+					.fixed = true,
+					.perfmode = BIT(3),
+					.perfmode_bw = 16500000,
+				},
+				{ /* sentinel */ },
+			},
+		},
+		.preempt_record_size = 4192 * SZ_1K,
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x43030c00),
 		.family = ADRENO_7XX_GEN2,
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index a83ad505ebc8..75e453a46104 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -570,6 +570,11 @@ static inline int adreno_is_a753(struct adreno_gpu *gpu)
 	return gpu->info->chip_ids[0] == 0x43051701;
 }
 
+static inline int adreno_is_a735(struct adreno_gpu *gpu)
+{
+	return gpu->info->chip_ids[0] == 0x43030e01;
+}
+
 static inline int adreno_is_x185(struct adreno_gpu *gpu)
 {
 	return gpu->info->chip_ids[0] == 0x43050c01;

-- 
2.55.0

