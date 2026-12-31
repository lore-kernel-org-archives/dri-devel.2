Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA01606A687
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okHlWTJb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C8RrzNRK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FA7B10E42D;
	Thu, 31 Dec 2026 04:56:59 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 433C610E42D
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:48 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26Hjl875758
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dEbYEgm+UYsW4sU4GSBAbGMV+iOUCK3TxHLKk3/gXWU=; b=okHlWTJbVoUudWb+
 yqhhwrrJ80PeosrQO+lBsMvSghEPfF0k2n/vGAdnKJ3lvDYQ6ksEy9j1KKAsDwd0
 4WbfxmufFNvj6EsHbRplLhogtThfAg/432do6YtNaGNHxwveqCw/HJEffXoYoy91
 BwX33G0ua+iJGXhXRaVrTer2JjAMXX7IQZupxAFfP8ohvREjXse1B7VKktbvorP+
 k6eBFqs55Kuk1eZkUrrCbfLOZYJQYk03p4INtcLOBoeIkr0yoExeDwWeLR5eNEs8
 BjbG8yr9m9/YsnAWwKonUb/pTtM9ApE6c1SLLuHj+YS98mB49legKh/2dS1Q2utD
 S6gPkA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1sv4f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b9c903836aso5921602a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693006; x=1799297806;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dEbYEgm+UYsW4sU4GSBAbGMV+iOUCK3TxHLKk3/gXWU=;
 b=C8RrzNRKjA9YXoEoP75BJxAekXOnU827m1j+383v+PGq3fYfqNdK3odxLsX0tnHDK9
 z6caGGYeUEZ3TX4yyy0wzQqUvHI6CMUEY5PxIJly0WD1Yo49wJn0AIXq0Ic1qtDDN/Yu
 +MfCnrApCgCAReXrtmcPF7DUqu5/b+IVr4RCiiWiT7ttU93pKfbsWaKEXOarD+RiCpLF
 +60Vz4XCQZaO5T0B8V112A9LSexL5NeO1Krv9HOSHS0FkRvMPqPO+005sSYOJ8RJ6agV
 3slALYVTLFSLcmeuE391MZ6DITuzJTxU4xq4CEzREspEfvFgfiyGJtmzHmrAVic23+VZ
 d/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693006; x=1799297806;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dEbYEgm+UYsW4sU4GSBAbGMV+iOUCK3TxHLKk3/gXWU=;
 b=WBhISgdq7PMqd2DlyTAaCZdDuVYugu1sryMFkn5iS0K38uRU4XOMMXuaidx5k1Lfvm
 +LZKW6ANeJ+dN7KDIES1P5xXNeSNCzX5ZTPaTCKV6eSeU+//zmJuFyqYn4xMif7+4pIb
 zsalMEyPV+FFP/nJXJkiXld3ZZ5DiY3gaCaRIOqyxXNrjBd1S96Slopz6X8z9n9EnglJ
 PXAZbHZh8sc8lWaSEKU4p2C87PYqurpDG2J2rHh6RNiQMrD1jajCpnxcUwaD407Yt5Oc
 ZioqgePsyRpJ/DE+fikA2dYGGcHdD14YzF3pDl8WugR0u5jVgTdJuFi2WHDBvoFu6ZtT
 tsIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEnV6droA9MlvRNs0JCnYtxWc8pm4NL9ATz4l3gAx4Xi9mud/Sk45+aJsW8KPIf1++AwCxFDQVGeOE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF1tp/a34ilcMHpE2UL6iSyZZ5OiAYe+uTFOqWfIeNv8xOJByfK
 RD+VG0ORO6CKrWzZBuAfbXtdtbkitGqPQ8e45esJRhcm+31qFzZSWuWMxTBnzjoCa56wJMQbEJ+
 9ubojC6tc2eI9NSB82ZjjnvRIFfMaB6C2n+w4MeYOSAqgOM8DSG+Cbp1PnkLGVWYU0TR6TQ0=
X-Gm-Gg: AZFdTZeVoQWkXWTaGv+t8edATaT6g/gaP7q3RJLmNAf2M+bg7oUQMcu93f81ZFt2Cfn
 LC5zMritUSURCa55dw5z1335n7DwonYBgkfJN4P0YwfljmNX07XGTNZRd1u4to5VaEwoENwlhNR
 imjYlk2oH3MV6U2iyMxgckNeF+FxgEQf/bPJdzfG8ZzJ1sa2pcMRaNN2557rURkHGxNK6/V9d+p
 LKycVb0JdEArH3knSLLKQ8aJBTB8x4w0fBkTaXC9sp+OwAS4KfibINH6r7Ckx+uStCbSlyDHzRX
 R1ZxnTRCi5NOo9Ng3CxGQGMCOV3x9CWVifcwICCtgrWy+LgZRw6KGEu/N9MHjNIz1adGGEIjYfQ
 oB6z0yPoy4wL54mU114YOQN8LalZ5ezrrFS2yGIjs08A1GnOKAJdIkFL9nAGl+m3ekkgl/GWlkA
 OE6X6CFPVP
X-Received: by 2002:a17:90a:6c96:b0:3bc:4f6f:e42 with SMTP id
 98e67ed59e1d1-3bc4f6f1496mr5213275a91.20.1798693005862; 
 Wed, 30 Dec 2026 20:56:45 -0800 (PST)
X-Received: by 2002:a17:90a:6c96:b0:3bc:4f6f:e42 with SMTP id
 98e67ed59e1d1-3bc4f6f1496mr5213255a91.20.1798693005287; 
 Wed, 30 Dec 2026 20:56:45 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:56:44 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:23 +0530
Subject: [PATCH 01/10] drm/msm/adreno: Track zap shader state per GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-1-e21650131973@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=4784;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=qpHeOyp9Iq+a5jDRTxj/TE9RAFDJRQA2pzyjsmFZaow=;
 b=8XjWuEiYK+FXmqLWPw49EWKNf4iRixOdsMmr3xWgut7CnlB82nVPD9kuL7FpRnZP6Zupa2+DV
 JU5sbFR+TCACBpl6UgMUC2xNOJrYyk7gu51cAJudUk7EjUpU90hl0Ve
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: w4JHjAOziT6jGyzS-qKGirHixZXKQf7o
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b35e08f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=GzWVqJn5y2i3II0Ci0oA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXxplPp68QloJd
 /b6BQBpAtWT7f/MnKfB2lknEMOWRrYeS74tsVJuWEA//GxSjstXxyAqo+7j8dUkJcXBGWOP6RZ+
 gX0nUiT8sGXrdDX0CAJCU8qWm3Cn7fiPF5HAIKJcWCJ9cUA60YpTr9/glOg+O4LxBNWqOQBdPK7
 /1C83LejDyAuJEIhvyVFGNbwobBD2u/DxBycBiXsBh2w47bIj6clxEUUB107LxqIVLAWrC0H5Y7
 2xSjIIchYQQKlBxKuhgzSQuVfs7v+t2tkJo1H1iioT9IAYQLW4hYd+vcuU5otC3malp/hsQN4td
 OQNZ8HYfFG6M1XaEd7TRhEZenEB99lW8ns5RIktYE2M2pCL0xToUs8ZUNhL2KOHvcACHHHkIRjW
 B/5A0XSFH3HqqUUKEq6pgOGqMtwhL40N++oP/6/gVV5oCuWWvknX3GlcT/xORFyho36W0uKyW0J
 wLOfPJSCR9Vo6B4BGcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXwoKLSFatpsZ+
 +1FWzHEhkazpMsbCKxG0a9YjwiwSBsgWYnlWxoGOofuQD28dPoOBMSnQOQ+XrSEo05qxAxivWNb
 5W0b4UQ6Ccvc/bGXwhDNFHGw0LASOuI=
X-Proofpoint-ORIG-GUID: w4JHjAOziT6jGyzS-qKGirHixZXKQf7o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019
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

The zap shader state is kept in function-local statics, so every Adreno
instance in the system shares it. On Nord, which has two GPUs, the
second one skips loading its zap shader once the first has loaded it,
and a failure on one GPU disables it for both. Keep the state per GPU.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   |  7 ++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h   |  1 +
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 14 +++++++-------
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  3 +++
 4 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..6b69a754e1d9 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1134,15 +1134,16 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 
 int a6xx_zap_shader_init(struct msm_gpu *gpu)
 {
-	static bool loaded;
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int ret;
 
-	if (loaded)
+	if (a6xx_gpu->zap_loaded)
 		return 0;
 
 	ret = adreno_zap_shader_load(gpu, GPU_PAS_ID);
 
-	loaded = !ret;
+	a6xx_gpu->zap_loaded = !ret;
 	return ret;
 }
 
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 703120f49db5..817afe25f3ff 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -101,6 +101,7 @@ struct a6xx_gpu {
 	unsigned int preempt_level;
 	bool uses_gmem;
 	bool skip_save_restore;
+	bool zap_loaded;
 
 	struct drm_gem_object *preempt_postamble_bo;
 	void *preempt_postamble_ptr;
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..ffe2f2ff98fb 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -26,11 +26,10 @@ static u64 address_space_size = 0;
 MODULE_PARM_DESC(address_space_size, "Override for size of processes private GPU address space");
 module_param(address_space_size, ullong, 0600);
 
-static bool zap_available = true;
-
 static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		u32 pasid)
 {
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct device *dev = &gpu->pdev->dev;
 	const struct firmware *fw;
 	const char *signed_fwname = NULL;
@@ -42,13 +41,13 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_ARCH_QCOM)) {
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 		return -EINVAL;
 	}
 
 	np = of_get_available_child_by_name(dev->of_node, "zap-shader");
 	if (!np) {
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 		return -ENODEV;
 	}
 
@@ -60,7 +59,7 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 
 	ret = of_reserved_mem_region_to_resource(np, 0, &r);
 	if (ret) {
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 		return ret;
 	}
 	mem_phys = r.start;
@@ -160,7 +159,7 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	 * doesn't need/support the zap shader so quietly fail
 	 */
 	if (ret == -EOPNOTSUPP)
-		zap_available = false;
+		adreno_gpu->zap_available = false;
 	else if (ret)
 		DRM_DEV_ERROR(dev, "Unable to authorize the image\n");
 
@@ -178,7 +177,7 @@ int adreno_zap_shader_load(struct msm_gpu *gpu, u32 pasid)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 
 	/* Short cut if we determine the zap shader isn't available/needed */
-	if (!zap_available)
+	if (!adreno_gpu->zap_available)
 		return -ENODEV;
 
 	return zap_shader_load_mdt(gpu, adreno_gpu->info->zapfw, pasid);
@@ -1207,6 +1206,7 @@ int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	adreno_gpu->funcs = funcs;
 	adreno_gpu->info = config->info;
 	adreno_gpu->chip_id = config->chip_id;
+	adreno_gpu->zap_available = true;
 	adreno_gpu->gmem = config->info->gmem;
 
 	gpu->allow_relocs = config->info->family < ADRENO_6XX_GEN1;
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..51fbce50e2a3 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -252,6 +252,9 @@ struct adreno_gpu {
 
 	bool has_ray_tracing;
 
+	/* Cleared if the zap shader is absent or not needed on this GPU */
+	bool zap_available;
+
 	u64 uche_trap_base;
 };
 #define to_adreno_gpu(x) container_of(x, struct adreno_gpu, base)

-- 
2.55.0

