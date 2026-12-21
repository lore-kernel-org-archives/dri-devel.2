Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7980C606A337
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGcofDO+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JvGKrcu1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E4A910F3D8;
	Mon, 21 Dec 2026 09:14:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 580D510F25A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:34 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pFno4097301
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=; b=OGcofDO+x4QCMUd3
 NjrbSBi9H1giJXl4QWvhkUCeFhzsYTYodetXwvVMnEIJTXWinJQJc04NXy6CpeW+
 bkHVXp1If7PntosIxkZ/4mBJJwCi7oro9cCJ/vkfLCfcEC5U9pS4HPjF4ZBR98kL
 6h58GztBUwXY4+d08gxuqxP62gAldVWXR7U4fl5hnqDaqo42uoGIF5jWE3NFmS4d
 seHlpqhSYzW2i3pcuNE3PEDMYgi/NayvkNCcetAj059bAFQl9PqegUbXtbiMcGft
 atO1vMMLDX1pIQojbaExjsAsRNDndQcCNd3KudBU4LmO8j/l1alDjvWFHBKMeH3w
 Jg6PEg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0ch5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8f2299aeab4so1374733b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844472; x=1798449272;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
 b=JvGKrcu1A4/6YoP6XRp61MsGklXPmVbUsHeDtt9ESeusimtX99PbpwK6w9ws5reJu3
 aYK5vXkv/KFgYzeTCv3awL+tN4t7DdmS1vN0clvF6lqaHy0yhVpt/NzqwOq/M6DQTvdB
 pKMAWyQmS8w2Zhzwgj4Kj+8WpQvfWKpiWymb0eJuG6a0v2L96D5RJByVk/wyUSDeZjom
 hd2qSMeseRQTlv1BI3OzdzsLesESosc0+aovuXcEeChx32IzsuD651c08FeF8FFZ8toR
 ubGAq9le1GYcUnwMyiTfNOJw8hnTyOEHjILlsjv6hYEtatWlrAMMsgaUd4O/+H3xsd3e
 XoRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844472; x=1798449272;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
 b=uVI7I4xk+94pc63UTK8evg++tRY6CqcSJm5Pwzl2QatWfbt4PVfFs6FIS0QV6z8kYe
 BlqoH9VuU1xnMMrwX+itLp6HFvA1sbsfLQHXsvueCXsPdx9kOyFgJ5CeOPqpO5g5dqDU
 tK9+GuOeL/+BGPnuo2U9RdYjZFzSgJquQ29tlSelszkvGM/so1N/Hy2JjL3E9B1fuwFl
 3lTnhbcGtlrNx/JpXbIKfQKt24k0yflaLdMeQbQLyK+vQj4WIAiDcO7A9RfHrHbhmAFB
 llzNqOdGR0PTBtsed1uiHmWoLZMLFXuhLdke27s2CTkHG71fBcRatBUKcH5ybDu9HECU
 MWSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErENpNdUnwTQAytxl57RFWetWcffhf6fb3a8NuJbuGmsM83CqkWHwBA+mwWpZSx9antdfXx/M63eQWU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBBegPpluG7bHLgKIiSqfyIBsdHNZSd3CfEo8JmkOBjAaK/KsH
 0rF1SOEG8d9F4Uu0q5LpIMmr45x6ApeFK2AybmxuAfiG90Q2+/PPuDHzizEbuvD8tpomz0znGaf
 YcDPi9n80n6izLG0jHIER3240hvLG9s6pIP7UR/uX85uZYh4G9inVzobUEbAq2mmF98/GCTg=
X-Gm-Gg: AZFdTZfJ2oRwdObW8gL7v5IGRZpuqncTm0iBYpY5czkNhSdYPx79bj1iMOM4/0ccY/W
 ZM4woSbQAJzfj1USnQwOcewjAji2M3UuP+owOQcb0vGFqoan/bOs6SuM3Cw5JMb1nIZ3lGwezTo
 SwOxD2l+MA0Zym9F/A2fYHpzQvfnzsKgIyPbTK0Pl+P+MxzHIPQqEnyHXJiIsIiFNU7KP4lvIGt
 Gej08UiHEfyhewEDXJ4Noe8k+FdwUl3go0pOn3U/C61IiYTeZVUoyobgXvTN+dJpKEKcKPjjYwe
 8wGnVcK/OO6//Sg9Hs6ohEG91Jnb0ViFDQDtg3225p59uvNsNwdiNYlQj4ftKF2mcTFwDebE2mf
 WATf7LLMTpo1Pg9ECO9MmrGv656fOHSYZL/wpWx44dI+CB1Q97zjMnH1sd0UYF1Yyey4acmM8bL
 K0N9nZvVJtE2j4T7eOfSNimxs5/83SUm8VCbhA
X-Received: by 2002:a05:6a00:148d:b0:8f0:77d2:1bc3 with SMTP id
 d2e1a72fcca58-8f2460b0036mr4754172b3a.16.1797844471924; 
 Mon, 21 Dec 2026 01:14:31 -0800 (PST)
X-Received: by 2002:a05:6a00:148d:b0:8f0:77d2:1bc3 with SMTP id
 d2e1a72fcca58-8f2460b0036mr4754139b3a.16.1797844471463; 
 Mon, 21 Dec 2026 01:14:31 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:31 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 4/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Mon, 21 Dec 2026 17:11:32 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-4-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28edf9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXwsIllffK0drI
 Gv4635dJ+sadkFBAM6SIoQ0f9F/SA9GeXc2ftymMBT6yWL9m37o0AY0kN5WHz5EdX+MybFV8Xg9
 v7SJ9m/TOwGFgzCAwekxFp4nuya9HL5nAJsMfhVZzci1a+dORK7AixKdWA7Ye+Ft1UcF+Pf07ED
 UJijiH3iJizz28DeyUbNqMhc1DIOZa2BR3HA0I/xP2+Q1C461/smIyEKvBj9PcEiFXRyxMzaRof
 CoWemV/CcE1urjS/5uBR+s8p470Rmd2wUm5u2MpDX7HB4saDSYWZidALlLvbEUuCub0SkQVM4d1
 urDccKpaLCuLPHMHivu14jS1WaOElUXWGQoNrr0AaiQPKmkBQhht8L6xr81ka/Hvdd3CoIOwye3
 B/w0lCL7LngbvCxS7/Et2Znf7g8o5mbtugpxzwjuKfTCSsW+v4tcRY7xVModdz40nwqMBe/S/vp
 jvwQvFQrmacNu2x+JcA==
X-Proofpoint-ORIG-GUID: 3LArnnQlAdh2L4zXq6zIhtuFnQ4dKz6N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX704F7TNErQYh
 MBGPUc4Jt3Nl1VbVLhcH+Gv0feIXKq+LSIEEBVQB9kTL/i1owhR53WN/yg7PuMbKbfMdoNCQfHZ
 /c0qe36YMaErrz4YtpDHZz9Tlc6vsmg=
X-Proofpoint-GUID: 3LArnnQlAdh2L4zXq6zIhtuFnQ4dKz6N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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

The RPTR shadow BO is allocated with msm_gem_kernel_new(), which keeps
it vmapped, but a6xx_destroy() only unpins its iova before dropping the
last reference. Unlike sqe_bo and aqe_bo, whose vmap is dropped right
after the firmware is copied in, it is freed still vmapped:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Release it with msm_gem_kernel_put(), the counterpart of
msm_gem_kernel_new().

Fixes: d3a569fccfa0 ("drm/msm: a6xx: Use WHERE_AM_I for eligible targets")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index f04bb03ed7d6..32d09626d379 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2374,10 +2374,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 		drm_gem_object_put(a6xx_gpu->aqe_bo);
 	}
 
-	if (a6xx_gpu->shadow_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->shadow_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->shadow_bo);
-	}
+	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
 	a6xx_llc_slices_destroy(a6xx_gpu);
 

-- 
2.43.0
