Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AB1606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QkwRD0bR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jUpvIVaF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CA3A10E779;
	Thu, 31 Dec 2026 04:57:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1271610E779
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:01 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26P6B2347255
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=; b=QkwRD0bR/nLjFEyy
 y1RX72htr14IbN5i88+tn/+nGBRwfZFB2MrZ+WPF0uLI+nsl1zyTCfCf/GZl47n2
 ZapkwgGhi26D5T2Bf3ZdevMHfMK48tOZrefU2FgzYoO4Tp7JLC3ZRAu2asZjI8u8
 mPcnDPzeLAN3APMUOSGrbgCGUuTGep7+Sxo+2yGMqRCQvPbv4tXNXzvsVhXf2GwN
 WY7hCCd6FyRbo/90JCbVsVfm0lEm3T0wJA4PRGi3foorLcGeONBHEYE/M6/9bAPi
 l/vNoD912QIOJVWyLbW9xuzBXPlFGU/zDK5MBKNrzqqtMhZYjhO7HUAwwoLklcF2
 mU3zYw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmffa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8f2ea96a96bso989429b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693020; x=1799297820;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
 b=jUpvIVaFCO/iY3XYmthje2mxQ9yyd+rELlJQFerRmcyhi3chojoYX+Gg2g2cHKXtII
 p8O/0RmJ4GF9y9sN2C7FHEpV3FRulGYA9I7Px+osNVqtFVhy4/UL/1S8tDrZzCLHEabR
 Gs4pVppWDRUsnguRXGnfcMHenv+aDLluRGpPMVsumUu8U2NcwOdMRmIoOJq8NKC2Y1ZP
 Z5lGYDHCd9Y7itQq6xgRjOz4eOnyI3c9NzXVcT0OKzBB6yyBnRR9wLabKYsx16HS4BXn
 i32ZF31sUmV4rTyPOhPdFPWYIA+mI8DHQ8ZTnJjbuJHxTBjR5w09Pau5we2iEEUTcrqE
 3sKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693020; x=1799297820;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pXnSyGNWNb6dj7vfkdB9V0pVOWaNXcNUxmkHFl4c4j8=;
 b=UAr5dghsbQuztlmdCCDM9eU73TeFow8QmGKjVj770cgXmUlLF2pRkKNbhNG+J5z8oi
 hkCo28gfSRPUOT6C5fLqZsauLPQnkUkE8gZqDyyVLP1ay/ZbRtcRAqWAB0eZT4nehIFG
 QujWxxsNKvEeVCHVEiALubScbDpL1AmALJP60KUVqQ4f1Fr1Bb/qr+/qgyLUd3LxqNK2
 a3xdMcSsINCVMoj/+O7dhYJiv8nEuF95HlR+U9ERFwEAih3zQajDlLU+yK/aqe7ODQ6Y
 FuTEUdzDHw+juQDQv0q3f1kXthbAo5GH1WNfo4BgVds3BIeAq52bG1/dON9NZY2enKsf
 korg==
X-Forwarded-Encrypted: i=1;
 AL+hErFRZxOg1VlhAwM9ElxF+hY0dzbwFFdBMdmk1tW9Y4DmgP8xNBFxZdqXPEmgMy415G2ZAiuGbYOHGn8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH0Wak7lNlJPUMzLTWDA41nwdpU7MS5D09f1cfhLHR+foaupfUC
 N5YfKfRGwWgpWlH4kmWc79l7QozfR6+AWbLvTuRMBCNU1NcozdUiF3Hd5yBOMVbej1aiPVFmJ3c
 ++WGe6Q89ZtpFcQbo96W0Mr6sm6SCKMXrhy0LTKZKGsveiyJeO4fk1NUYECzKTYD1+mErAFM=
X-Gm-Gg: AZFdTZePeYLBuOZg8XvVmGHsiRNlTksRoGcWQVsG+OogxNbZuXajM92dE3B5kjpjiqG
 Kf6h29WGroNMRqGPVmDa3Uokibi/h/mqyQGdQseLJp9EwCA0Dh32ebsOEFspSdik3K7g9R/A0nU
 er53vvW/Qsg7DegyZbAZGS4/AOfg/fTc7Nf/wM6SxIoHVE110LitdkOM3sifb8GHXGSIEVblxjV
 MYEqCX241FuKV/VeTGY4Ex1FAfLHDkVIZCGT5NxonwbSJtKBqUN62uuHI5Ezs5z+zYb66EAHfyC
 HyGgXlhBtYs2Dw6kRQNvvKneRRICy1RQEtVx5r/BkzIweZ/8OqNOJ3A2xzsbfEM0U0qJoAnYMrI
 Vrv8C3gINiwbkk1zVgWAWcA6HPGEicLGgbk522m73FhPfcntmSsIZTSkOh07wkVwlqzacyLmp/V
 9Dw77m892C
X-Received: by 2002:a17:90b:3d8d:b0:3b9:59cf:170 with SMTP id
 98e67ed59e1d1-3bbbb7d379bmr14658442a91.35.1798693020019; 
 Wed, 30 Dec 2026 20:57:00 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3b9:59cf:170 with SMTP id
 98e67ed59e1d1-3bbbb7d379bmr14658432a91.35.1798693019522; 
 Wed, 30 Dec 2026 20:56:59 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:56:59 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:25 +0530
Subject: [PATCH 03/10] drm/msm/adreno: Use a different zap shader PAS ID
 for the secondary GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-3-e21650131973@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=4336;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UX8efgkCZxb5ZpAOFZJnn1GbOCkbyQtG6GfIPkJklIY=;
 b=KLwNrzrudiNvRQaFGWOpnb+C4uBQ9ITIQQbnH4TV+Hx/e9ROsj/nKxPhrb8lHikexaYDiTHgK
 KRPSXj3OuSHC57a24PoRQwHD27LAtf38F3l4azs2GXbowFjo2swN8AN
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: DsFNAEeuBJRo-dHSMrfUNHHRRcDpRC1z
X-Proofpoint-ORIG-GUID: DsFNAEeuBJRo-dHSMrfUNHHRRcDpRC1z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX8GDu23BExuj3
 sDnWsPR8q+fbDlT55ayk3icQ/fXDwPUeZlK95AgRM2D9JsurvXLRHdKo8KsMx+m2/9aHsRqiMup
 cqrj/i2iHbm7gcGXgiloOfROTBUgkCU=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b35e09d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ILXCstXo7TIjU5grfSAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX/xyytqDb1NJc
 CBMydJfJz3By3komZntU3Ew/nkBQowbwk78EcOqf+m7WU9fTUTgN5j+UaxsZckl9zhymdpWJ8aZ
 2S2Q4BWN9u+ebP2AfeqRHw38m77Gi1bOD+GONriS7M0qPHCkn+vU9Q9ta4LZLvRJ0vIXhl62d/9
 pwYmgK5Ca1zw2kmiqduAATPXbXmcpa9JJ+zXUBF6HNZhdqNKToEw2uRABW3biu76C62gDWjqhlf
 ZB/ltpDPJXLCGUzLbJzVL7LOF3b/gFpu0pv/X1Iz+aJlKG0ieqQ2lCzBYL+srh3TaLmLvSgses9
 mEdAcTdO0cJyemNh23TR+QgyXY/98JSpT8fClj/ONbrfYP2SGqG05CUFvIcaSRAYMWX7bS37UM3
 xFGgCa1iEfutJUqJl9tBQUwUM/YFzLryw7ifwnns0xXZY3+ahUuRHKl7FogidhGhWoDAvLodD3y
 /fYqMoI1EkY6FuZnTWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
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

The zap shader is always loaded with PAS ID 13. On a SoC with 2 GPUs,
the secondary GPU can use a different PAS ID.

Pick the PAS ID based on ADRENO_QUIRK_SECONDARY_GPU, and let
adreno_zap_shader_load() make that choice itself instead of every caller
passing the ID.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   | 4 +---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 4 +---
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   | 2 --
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 8 +++++++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 6 +++++-
 5 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..15b5b626be2e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -16,8 +16,6 @@
 extern bool hang_debug;
 static void a5xx_dump(struct msm_gpu *gpu);
 
-#define GPU_PAS_ID 13
-
 static void update_shadow_rptr(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
@@ -699,7 +697,7 @@ static int a5xx_zap_shader_init(struct msm_gpu *gpu)
 	if (loaded)
 		return a5xx_zap_shader_resume(gpu);
 
-	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
+	ret = adreno_zap_shader_load(gpu);
 
 	loaded = !ret;
 	return ret;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 6b69a754e1d9..90ec55f9508f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -14,8 +14,6 @@
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
-#define GPU_PAS_ID 13
-
 static u64 a6xx_gmu_get_timestamp(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
@@ -1141,7 +1139,7 @@ int a6xx_zap_shader_init(struct msm_gpu *gpu)
 	if (a6xx_gpu->zap_loaded)
 		return 0;
 
-	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
+	ret = adreno_zap_shader_load(gpu);
 
 	a6xx_gpu->zap_loaded = !ret;
 	return ret;
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index cfd72470f0b6..fab3337992c6 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -14,8 +14,6 @@
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
-#define GPU_PAS_ID 13
-
 static void a8xx_aperture_slice_set(struct msm_gpu *gpu, u32 val)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index ffe2f2ff98fb..e754fb5c0342 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -172,14 +172,20 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	return ret;
 }
 
-int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid)
+int adreno_zap_shader_load(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	u32 pasid;
 
 	/* Short cut if we determine the zap shader isn't available/needed */
 	if (!adreno_gpu->zap_available)
 		return -ENODEV;
 
+	if (adreno_gpu->info->quirks & ADRENO_QUIRK_SECONDARY_GPU)
+		pasid = GPU_PAS_ID_SECONDARY;
+	else
+		pasid = GPU_PAS_ID;
+
 	return zap_shader_load_mdt(gpu, adreno_gpu->info->zapfw, pasid);
 }
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 3f007eaff9cf..a83ad505ebc8 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -718,11 +718,15 @@ void adreno_check_and_reenable_stall(struct adreno_gpu *gpu);
 
 int adreno_read_speedbin(struct device *dev, u32 *speedbin);
 
+/* PAS IDs of the zap shader of the primary and the secondary GPU */
+#define GPU_PAS_ID		13
+#define GPU_PAS_ID_SECONDARY	62
+
 /*
  * For a5xx and a6xx targets load the zap shader that is used to pull the GPU
  * out of secure mode
  */
-int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid);
+int adreno_zap_shader_load(struct msm_gpu *gpu);
 
 /* ringbuffer helpers (the parts that are adreno specific) */
 

-- 
2.55.0

