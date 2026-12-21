Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51862606A682
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d85LRO2x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BmH+L9Fq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DA3410F316;
	Mon, 21 Dec 2026 09:14:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E03A10F15A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:39 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL97fnu1560212
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 g/oMrCP9rM5xTAiktSAw3jbZqGnlM6duvrAl9nj8+74=; b=d85LRO2xTuDY79Hs
 sTgz7Agd5ikhtD7B1mKFnbMySnrYZJSzHeQopq76/G+7zaaQu5euxok4UmCnJaYB
 /Si8H0pcNxPF601Pfi9zzDE6CGYy/uD2Zil2vWD6QCuJWuughk0TGJbm0/9VU2g6
 ZccczyBpIzXzPHLvj05Oi/cqJ136SmA0v4KPwLIvhnD4NNFZc+GPDQLxnJqu7lnT
 Rz3BTQ6w+9cSDkoEg9f4B04/au5n7dDzdOUOMtjFXeXXbrfBZjCTnWLDrZkNjUmV
 L8oiR/4oDvLDHjy6PXnie2RwzvKD766PNc7+wtuZGVAgF7LiEqBHBypkMFEfzuw/
 Y4vm8w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg0u3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:38 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e273be9b1aso2159942b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844478; x=1798449278;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g/oMrCP9rM5xTAiktSAw3jbZqGnlM6duvrAl9nj8+74=;
 b=BmH+L9FqqJDHnN2VV9SjT35g/bG/zUUrc18TjwuaaCx4xbu4Ztqvpmb/kBAWv5KXs7
 ceEHzRxllUMViybIobrYIHsc6Pd6Qjmh1FCZDvfeb8khFWknPMmzuglubAocMpohnooJ
 qPgCNxYD0pUhXjHzvtfWgzqjLqKp+Nb0wSId0I88NJk8l8oEv1ArUNngBL0AD88Gpi/6
 T4KNZ2jpjlbbvmvMpbmHkLEfQ3wXXVCoqVsMN4tqj0Q3EFUWJcuEivIEUCn/KAr+sq0D
 k2Kp9YKM4vBNcHK9GBXF9G1HRRVKtB2eqb79Hc6pW2ylGRMFiw+Qq+H5hmndcKRXrmDk
 oScw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844478; x=1798449278;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g/oMrCP9rM5xTAiktSAw3jbZqGnlM6duvrAl9nj8+74=;
 b=sFKwpD4eeO3QU8L+q74IIFkM+rpkfTxCaBWNgPPiGqiPKL0REV2PmnwXDb9ZR38Jch
 x2KbJZ2u/kfNeHYwjuS+Z9+3CNSGTzlogJxG0pUtTzG9LbgehY7+v3ozR+kL7PnJyX1F
 cQ+Sh3HEBmHHGx8J9FITTs5QMTaaX8wQoEG4jQ/X/saLnPlXzoLABY/whZMficvI/kKa
 dZvLIZZptJ7ksCErf70niUrjrPYB/87xEbv67MpWG5/YQJvqSfze6kQO6lJxnIhcsN08
 gC4448Fn4frIv8Pmu2mYGKHs0PLpydR6a0DQBucNfebjo8l7Bwe+Rg92v8IE/jjZ8nRd
 DNcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3YmoW/v9AaM8eEZ4++15+9BZDAlqQdCYUIzux7PnoZiSWMu/lg5CiviPpG3K4NG0eV1WmUhu5x9w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFFfVpfIOoHjyTtRhITJWO/CGOZpVLid8BGS6aJv6P79Eor0iXW
 pq0aSiLkExSxD7JKltyuWNE3/220wedgyi3GNaOMQ/N5ScKWErN5Xp5WqmfCIbi77SXKQ8KDzDM
 ys9R7CXNMFAd/5ln5tYbt+u7gPG0ilMxJKnQSWoOXtwnL1uUjmITnotf6xrSmw/D8WdFUJlZh0f
 hJ6+s=
X-Gm-Gg: AZFdTZdN7IflkvscZy+pR0w/+DqSHagYiyIJqa77ti/IXSY6ZSfXo1h4vbeRE0KqYGl
 M+KDyFcIJAzslbghOYKuG9Y/vW6lvaJWDsWWd/u+eWV6CMA+tPqdbITs7VXJ64OtMBLvWQ+7JtV
 Xk/PpPzx9FXXtJkZ5FVZGSu9M4TNja04SZXDV6ADzQoHjIAqK1PVkxByfbMq+EdEjuUOoDCBAOg
 qONch5C8WnBY+Vwk5UXKfib91UmVf8sOcuEcSq/t8nt5Xjjy7hpwLR6i9BOtIf5zra6kQsWFG/A
 kkX0gkERofcdyNbaObyugZ9aOff22SfFP/Fp1uc77HVybRzbnwpGugyJVYk/NyZbOBn1ItOndMe
 pnGQ8L3DBSpFTC+i5iJFdrhKQtG5Inz57KkYJsTQ1B2DREYgmgK+nzxxKRZS7yheZyThk0YQdcc
 9z+7ANWIatJNlqpsR4rIsMHIubFmsVV7GOIVSD
X-Received: by 2002:a05:6a00:2e85:b0:8e0:ff80:915c with SMTP id
 d2e1a72fcca58-8f240bdc92bmr4179767b3a.50.1797844477785; 
 Mon, 21 Dec 2026 01:14:37 -0800 (PST)
X-Received: by 2002:a05:6a00:2e85:b0:8e0:ff80:915c with SMTP id
 d2e1a72fcca58-8f240bdc92bmr4179751b3a.50.1797844477338; 
 Mon, 21 Dec 2026 01:14:37 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:37 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 5/9] drm/msm/a6xx: free the ucode BOs when loading the GPU
 fails
Date: Mon, 21 Dec 2026 17:11:33 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-5-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28edff cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0zHkGONiz1uEHs0bN0kA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: GhY83R1oi2plbeEfp-2IX8Y-5Wflgh0r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3EjxOdlBzTBg
 eKJhyQsCf/cSXDrR1iOZYtBFQZZ8neJJWvL7VuTruFxUMPJlUb2StY0rXA6EmwYX6m2fEewA+P7
 1Ci/ST3KJXG5Na5rHVoWGaHz10068U3mU0RVTyrkcULt3idVEarRzNro6SOfdYEFDXiM0jqw2Cx
 WkET4OY7jBNN8dqiHZ4N1i1AH1yrYT9Cb2xYFl1DtTMwLSZs5MzQChPppoC6dOVjEZKEuSqNcVV
 ZNZ2MT8TJ2QhKQql0GJtpvl6yer6BEpmxanKUiyIHRGtPopR/OcoSle1hRxaOPP3qntNhu9PqE2
 W4AOfNb7rxEkQCptSkQNPA/s8wlcZoqDFTVKF61zR3fLai8oX5hUMzo2eHORHA/rIfgAbildpTU
 Y44ngVsgWI5/TpdRrthUn0qnnRtL/PbCdUZmw4OPFB8HLkE4tsc2CecVe21UpqZmLhCvqLiBMEm
 7T6mjNahipvKK2c16nQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXw35pXNk7wLdh
 OgJKNJM51aUjD464muKjQcv13pka9NNFgOVxPNCROGRpjobMxtchPd4wndmQxZjd7zCOD1mbxvs
 c5gVLKdr/kjORofz31XdJBSaGkwRmeI=
X-Proofpoint-GUID: GhY83R1oi2plbeEfp-2IX8Y-5Wflgh0r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025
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

a6xx_ucode_load() runs on every open of the device until
adreno_load_gpu() succeeds, so it is called again if anything after it
fails, e.g. hw_init. The SQE, AQE and shadow BOs are therefore only
allocated on the first attempt and kept until a6xx_destroy().

Free them on failure instead, through a new optional ucode_unload hook
that adreno_load_gpu() calls when ucode_load or anything after it
fails, and use the same helper in a6xx_destroy(). A retry then starts
from scratch, which prepares for fixing the pwrup_reglist_bo leak.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      | 95 ++++++++++++++++++------------
 drivers/gpu/drm/msm/adreno/adreno_device.c |  2 +
 drivers/gpu/drm/msm/msm_gpu.h              |  2 +
 3 files changed, 61 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 32d09626d379..d419287c53f6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1058,47 +1058,65 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 	return ret;
 }
 
-static int a6xx_ucode_load(struct msm_gpu *gpu)
+static void a6xx_ucode_unload(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 
-	if (!a6xx_gpu->sqe_bo) {
-		a6xx_gpu->sqe_bo = adreno_fw_create_bo(gpu,
-			adreno_gpu->fw[ADRENO_FW_SQE], &a6xx_gpu->sqe_iova);
+	if (a6xx_gpu->sqe_bo) {
+		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
+		drm_gem_object_put(a6xx_gpu->sqe_bo);
+		a6xx_gpu->sqe_bo = NULL;
+	}
 
-		if (IS_ERR(a6xx_gpu->sqe_bo)) {
-			int ret = PTR_ERR(a6xx_gpu->sqe_bo);
+	if (a6xx_gpu->aqe_bo) {
+		msm_gem_unpin_iova(a6xx_gpu->aqe_bo, gpu->vm);
+		drm_gem_object_put(a6xx_gpu->aqe_bo);
+		a6xx_gpu->aqe_bo = NULL;
+	}
 
-			a6xx_gpu->sqe_bo = NULL;
-			DRM_DEV_ERROR(&gpu->pdev->dev,
-				"Could not allocate SQE ucode: %d\n", ret);
+	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
+	a6xx_gpu->shadow_bo = NULL;
+	a6xx_gpu->shadow = NULL;
+}
 
-			return ret;
-		}
+static int a6xx_ucode_load(struct msm_gpu *gpu)
+{
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
+	int ret;
 
-		msm_gem_object_set_name(a6xx_gpu->sqe_bo, "sqefw");
-		if (!a6xx_ucode_check_version(a6xx_gpu, a6xx_gpu->sqe_bo)) {
-			msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
-			drm_gem_object_put(a6xx_gpu->sqe_bo);
+	a6xx_gpu->sqe_bo = adreno_fw_create_bo(gpu,
+		adreno_gpu->fw[ADRENO_FW_SQE], &a6xx_gpu->sqe_iova);
 
-			a6xx_gpu->sqe_bo = NULL;
-			return -EPERM;
-		}
+	if (IS_ERR(a6xx_gpu->sqe_bo)) {
+		ret = PTR_ERR(a6xx_gpu->sqe_bo);
+
+		a6xx_gpu->sqe_bo = NULL;
+		DRM_DEV_ERROR(&gpu->pdev->dev,
+			"Could not allocate SQE ucode: %d\n", ret);
+
+		return ret;
 	}
 
-	if (!a6xx_gpu->aqe_bo && adreno_gpu->fw[ADRENO_FW_AQE]) {
+	msm_gem_object_set_name(a6xx_gpu->sqe_bo, "sqefw");
+	if (!a6xx_ucode_check_version(a6xx_gpu, a6xx_gpu->sqe_bo)) {
+		ret = -EPERM;
+		goto err;
+	}
+
+	if (adreno_gpu->fw[ADRENO_FW_AQE]) {
 		a6xx_gpu->aqe_bo = adreno_fw_create_bo(gpu,
 			adreno_gpu->fw[ADRENO_FW_AQE], &a6xx_gpu->aqe_iova);
 
 		if (IS_ERR(a6xx_gpu->aqe_bo)) {
-			int ret = PTR_ERR(a6xx_gpu->aqe_bo);
+			ret = PTR_ERR(a6xx_gpu->aqe_bo);
 
 			a6xx_gpu->aqe_bo = NULL;
 			DRM_DEV_ERROR(&gpu->pdev->dev,
 				"Could not allocate AQE ucode: %d\n", ret);
 
-			return ret;
+			goto err;
 		}
 
 		msm_gem_object_set_name(a6xx_gpu->aqe_bo, "aqefw");
@@ -1108,16 +1126,17 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 	 * Expanded APRIV and targets that support WHERE_AM_I both need a
 	 * privileged buffer to store the RPTR shadow
 	 */
-	if ((adreno_gpu->base.hw_apriv || a6xx_gpu->has_whereami) &&
-	    !a6xx_gpu->shadow_bo) {
+	if (adreno_gpu->base.hw_apriv || a6xx_gpu->has_whereami) {
 		a6xx_gpu->shadow = msm_gem_kernel_new(gpu->dev,
 						      sizeof(u32) * gpu->nr_rings,
 						      MSM_BO_WC | MSM_BO_MAP_PRIV,
 						      gpu->vm, &a6xx_gpu->shadow_bo,
 						      &a6xx_gpu->shadow_iova);
 
-		if (IS_ERR(a6xx_gpu->shadow))
-			return PTR_ERR(a6xx_gpu->shadow);
+		if (IS_ERR(a6xx_gpu->shadow)) {
+			ret = PTR_ERR(a6xx_gpu->shadow);
+			goto err;
+		}
 
 		msm_gem_object_set_name(a6xx_gpu->shadow_bo, "shadow");
 	}
@@ -1127,12 +1146,18 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 							 gpu->vm, &a6xx_gpu->pwrup_reglist_bo,
 							 &a6xx_gpu->pwrup_reglist_iova);
 
-	if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
-		return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
+	if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr)) {
+		ret = PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
+		goto err;
+	}
 
 	msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
 
 	return 0;
+
+err:
+	a6xx_ucode_unload(gpu);
+	return ret;
 }
 
 int a6xx_zap_shader_init(struct msm_gpu *gpu)
@@ -2364,17 +2389,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 
-	if (a6xx_gpu->sqe_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->sqe_bo);
-	}
-
-	if (a6xx_gpu->aqe_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->aqe_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->aqe_bo);
-	}
-
-	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
+	a6xx_ucode_unload(gpu);
 
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
@@ -2840,6 +2855,7 @@ const struct adreno_gpu_funcs a6xx_gpu_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a6xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_gmu_pm_suspend,
 		.pm_resume = a6xx_gmu_pm_resume,
 		.recover = a6xx_recover,
@@ -2877,6 +2893,7 @@ const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a6xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_pm_suspend,
 		.pm_resume = a6xx_pm_resume,
 		.recover = a6xx_recover,
@@ -2911,6 +2928,7 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a6xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_gmu_pm_suspend,
 		.pm_resume = a6xx_gmu_pm_resume,
 		.recover = a6xx_recover,
@@ -2950,6 +2968,7 @@ const struct adreno_gpu_funcs a8xx_gpu_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a8xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_gmu_pm_suspend,
 		.pm_resume = a6xx_gmu_pm_resume,
 		.recover = a8xx_recover,
diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm/msm/adreno/adreno_device.c
index eb96a2b35518..f3e4395b4e14 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_device.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
@@ -133,6 +133,8 @@ struct msm_gpu *adreno_load_gpu(struct drm_device *dev)
 	pm_runtime_put_sync_suspend(&pdev->dev);
 err_disable_rpm:
 	pm_runtime_disable(&pdev->dev);
+	if (gpu->funcs->ucode_unload)
+		gpu->funcs->ucode_unload(gpu);
 
 	return NULL;
 }
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..c69c23854c94 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -58,6 +58,8 @@ struct msm_gpu_funcs {
 	 */
 	int (*ucode_load)(struct msm_gpu *gpu);
 
+	void (*ucode_unload)(struct msm_gpu *gpu);
+
 	int (*pm_suspend)(struct msm_gpu *gpu);
 	int (*pm_resume)(struct msm_gpu *gpu);
 	void (*submit)(struct msm_gpu *gpu, struct msm_gem_submit *submit);

-- 
2.43.0
