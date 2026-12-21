Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E908B606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nxv2bJ8+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEsSNpkl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8AA710F2E3;
	Mon, 21 Dec 2026 09:15:01 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61BF910F39D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:45 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pheW530503
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=; b=nxv2bJ8+zAWpR3SA
 8k/17v/B3iK6Ht5iHXEy4vfun+JJ6mv1olhYluBIf/0uOD4sM6e5gZ/tX0GWhw8/
 /qZn4ZhfCG1tlhsb+AlikQUCSx3rD3JobgcLzfpCiLIOxZeKScnAURO0qUBZyvgS
 +CcPZhT4VrCPIZNtar2Lz07o6ESs1lLtzgy0D614XyT7MqgvWOo2Ufb3UHuk3F2B
 YPxWGkU8YGvX/qHC7NZFzOpbEU10NN+Yw3zd6TQl6LCB7e6Ddzj5uoRQIT6pismX
 LX7cyThtvaqjSUNEVxpehObAzA3Jxsd2DYUiDOHNRsd6DN5e2PSph0cf57PzVfJ2
 1mZ4JQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rggsh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:44 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8bfe396acb4so2526007b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844484; x=1798449284;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
 b=UEsSNpklgpW+eHybgwK/MooOYhTHA0m0Xg3O+F0AsqiP13N/58wwp3IbMBIz34CuQi
 FwAw9YcwzhdElYaWeW+FPG/RR1mkgKE1kg67wlGJ307e1P9PQgJqFtYMjlJqrWSgjYyA
 vtYSTs7kDY/q6AYGPJAgCJhgvVr/DqXHk/qkwC+/8Eq9nnx3+dGb07gPx8drnNaZOuE1
 r3woxmhO5TYnDnyL3eedsdDqG/jd8cEIDn3irR6Yk8dGInxOMNQJN+j2jMUqRGAzUrGg
 ykowQP3f7eWeyWNe2bOx9C8D0ruIEMcX/6ln2e5HR3WiChr1jQgBWQ/7/YER5kTw1OC8
 M0uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844484; x=1798449284;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
 b=Tza2NyIbASLH7rlAqkMQ/fO1LB+j77LwCnd/FNfMAcEfZW04OvLgD0X5yGpeFtmhz3
 m4BIudSo4iRm8k4DbEWPPPyNfpUal4s2JehOzZ6p/3sBiADI0nM3LHoTU+McG/KF9g9y
 60CTWUM78nZAr49ox6f1cWTgaDcaQbA1m85GCM4jFlzGIXkfn/iTOpKpEp08gI6JIw7b
 GrscKfKbM1yHvG8b0IYJiAFjtzfcbYZI39C9qJL3zrDphTJeIf8TZ+cQW4ViXzIAC3/5
 421Kvt67egeTz+mHeTpcnK31IiaXZynWBlrytQxG0XrUBpULVYt9Sn9nATE7IhbKDpcY
 k/bQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEWhTwBAmAV8z48YGwVUGIZKK6dgTYg8EWVWJ5HRneQ13r+tNL/fKs9SiQkaiMy3fpx8nwtGtm613k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFPx0x/cvOUlLSuIRhdJpDcDtDiZ5hep6rT4CjtZKciwv4EFUxV
 6+NpIA6HmfK2TJReBhInVTRWIhyZtsIOLrHXGPWDBuQbhlTlw6MaNHBZR5P5ivzIv3nVHPGc/BB
 ZBAHiVOq4awd9ak/g7Z1JeVxtgj6G55tJSCyX3zbYlRjkpUOcY24j7Gr8OEhYaDBM3atZ+ZM=
X-Gm-Gg: AZFdTZfoxbo+JewuTFQ9LGM+m+McI4F1fsbHPRlnfArwoSG7Yk+XVsYMiwVRRA57fhY
 L0QUuRQsHcmk9uxVa0/l8c+kDw8YSM6JkIZ50QNBfIQfG2VRLWMYORpDfu2SL7olOZsl5hoUpSc
 jFDdQ0e+XgBMDCjWVNkddrt6DB3LflY1xVvV50F7GR9IiHrm1phMYJ///tPr5NLzjkdCxjw0O89
 gOHwzER0J63d/8DMVtzzDGRgT3oHabPveLMxkRAO9BuhgBjbNwy9Jwoz31TfqOKcaf3vA/p7Qv0
 FQREykA5Qhn6do2LIgquzel47jcQzPLI2rthXkQZntYp1H61V0L8vyEqB8b9Cwuw+l0sSVz5oq5
 sxWdq6yu+shRMJOF7xipp0G5oMT8EhcWIf41FTpiGebgTnhH1wiUXoRdNtvgWnXqWQ4tLUmJBrm
 PgdgTTj6FfF924LUV+dMwasmaDt84dVeU8wJQT
X-Received: by 2002:a05:6a00:3c88:b0:886:cae0:fb64 with SMTP id
 d2e1a72fcca58-8f246d957f6mr4374506b3a.31.1797844484083; 
 Mon, 21 Dec 2026 01:14:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:886:cae0:fb64 with SMTP id
 d2e1a72fcca58-8f246d957f6mr4374480b3a.31.1797844483601; 
 Mon, 21 Dec 2026 01:14:43 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:43 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 6/9] drm/msm/a6xx: don't leak pwrup_reglist_bo
Date: Mon, 21 Dec 2026 17:11:34 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-6-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXxxUlcWYFCL7h
 iOeYMCMTuryxew8IA/Ilfe7xjLhk33TQGEM00B89se7s2/GYaRjxxxs95stGBq1IfVyIRkMbA9+
 Qj3RQXAgux02c+NKMwnWP8YMmI0fpWbSNYibeg0B4ZoDA+QG9msBys1pY4J8aimqgyS2iKhe8bT
 uUnSE9mX3JRRpqvfBOUVq5O/c/wnsQF3mku81kHWI+7NM9UcKanZDAPSO3UfJhuTXZ+uwWFU2/h
 2cN6rLxOqjUkAVQyXp/5V0i+0GHApVBFmyD/So++2dQH6iWEGm6Vax6LAp4nIWgowLIlEb69lxf
 ntMJhLszBDanza6sfLeN1cyYecUOrfRGq/YXx4oVMqZWf1mKvx9TVBlvxOxPOTcUXVPWowlbCHT
 fShqqh0X1nr7yM/jGO3uqqHUtsXJOSumIYwolp0ttDpcHpYlnTSFoJfyUdVqdhhxNH49JvxvyqQ
 umcX1FLwrRT3yds+LDg==
X-Proofpoint-GUID: VamZ7fgsAM6GugtkOjNfTYRZQ9LuezLp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXxDUv+BvcwzA3
 S9O7tngN/XEuvLh2HFfauugpjqmSF0SBmEqtYN30yuqs22fDW/vdzk47bt9uPp8MEJB4IHtxRVM
 FrVGDsCaf2Dfr/6vRuBh64E2PzLiNos=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28ee04 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WAbVtaupg5xzGEZwciwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: VamZ7fgsAM6GugtkOjNfTYRZQ9LuezLp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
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

a6xx_ucode_load() is called from adreno_load_gpu() on every open of the
device until the GPU has been loaded successfully, so it runs again if
anything after it fails, e.g. hw_init. pwrup_reglist_bo is allocated
there unconditionally, but not freed by a6xx_ucode_unload(), so every
retry leaks the previously allocated one.

a6xx_destroy() never frees it either. The leaked BO keeps gpu->vm alive,
so its SMMU context bank is never released and the next bind of the GPU
fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free it in a6xx_ucode_unload(), which covers both the load failure and
destroy. Also clear pwrup_reglist_emitted, so that hw_init patches the
pwrup_reglist_bo allocated by the next attempt again.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index d419287c53f6..6dc8a36d7048 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1078,6 +1078,11 @@ static void a6xx_ucode_unload(struct msm_gpu *gpu)
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 	a6xx_gpu->shadow_bo = NULL;
 	a6xx_gpu->shadow = NULL;
+
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+	a6xx_gpu->pwrup_reglist_bo = NULL;
+	a6xx_gpu->pwrup_reglist_ptr = NULL;
+	a6xx_gpu->pwrup_reglist_emitted = false;
 }
 
 static int a6xx_ucode_load(struct msm_gpu *gpu)

-- 
2.43.0
