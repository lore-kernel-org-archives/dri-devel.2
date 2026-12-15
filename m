Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF92606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLB0t9U6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2hEvVzS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4E2710FC58;
	Tue, 15 Dec 2026 08:21:52 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5926610FC58
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:41 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3FxWC2170010
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=; b=CLB0t9U69XMyYxqj
 OnkqMjVblgOVki9YX+10KBi4fX6yCThfjmjdYyhLT1qDmrLVJMsTFcARWZ4gAKiu
 PwVyu7P73FbaSDtC28jU+7Q9fk7Lmq9bkVMEb7nlTM1gew/rmzqgQypGtq3NvdyE
 3vV8qqUwSiER8buSa0xK5qkB1wjdECdxSrEKjvPT/z+snRBk0TqKxJT18Hej6fkX
 kCwrRzzAnn3jNblv/d9WbEevtHyOQs8cQ3lP0aK4muiy7LjyuL5oyi00fKak6uqr
 E3pUOletQZ1lv2ln0AWhwSOnOi0hACekL/TkerM1oazfmF0LRcpy0clmCF9MC2UT
 YFya7Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja97h8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 08:21:40 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3425098ae4bso1056197eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797322900; x=1797927700;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
 b=R2hEvVzS0OC/BZZ3Y1DZyYgs0xOySVuokQzz7LjCfdVmymvcPFQIcKX5cSjLLYOC8x
 tYw6/m5rPSxcT2D2sl4hFRo1EovLDAFX9gG6jUaGydrTUjarHjDdUTGFSFyIEmF6jZI5
 92cVUfWn2wBW1f5Hm4eWGRPQn7oIkUhoBruJzRqwwhPUa+gIYD/KnITcegTgqVxPfH6A
 BGUSnQtKwIbKi2Sz09Q4H2kBcZ1rXMYJ6iLa/KqcjpvpR0q28UI2c9iKwcJYOw2BZpO7
 ElKEbFeSsJGVn5we+xxzEjBXDqOzNi18B/xvNzLKf+Oy4Uts/ZO1brMYt8g4+NOr3Oel
 b9Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797322900; x=1797927700;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
 b=f/U3mBPVHNsFFnudC/tot+FR9f+mu7nyjSZVJp/rXXlzJnSeFRg1ZSrNd1Rcfw0Qad
 hot4ZrUEOrrH0PiPveYSo/KHkJKVsceRUu4zF4wrB3qEILyKoigJ3vjLg7HqDZWSfWNI
 wbY/sM+V3JCuRXwNwhyxIeyue1g4b3CzqcgAvZoWBBIbDjqRseWlk1c8NtYbCm4I8DEx
 8uMBZzWD0Kf6NThbVOJ5cZB3HXe7zRTAU8sfl97KKYAqY4HH0lcKe8wN0wcjq0luIHNL
 4Wyk7Q+NBgJogVCAdptbXMf3ubK30ALAQRNHQcBprs0+3ZXClNJs/SCc10jQitFDuVpf
 gVwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEDRLAB/cVIZy06N8FHlNiMtvJ5zBvm/nOZu0mm1oR60crfppu7KzMicp4453sjH5CRnJlZFEGTrGk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+qhH3XpnFcvtn1zocihl+oSbU+IDosUsD8H/lwIfMVevts24/Q
 PI5PQTQ/phiQEDw6XVXoKE+1daSGlTRanEig34EwPhBHF9nhpm30305d7aGmRKyJe56PCY8Bkjz
 GmMdlOj23k1EVgHgyczLGLEb/+Ar9jIbBFBqRULVXHnFemzbY0KXHVJjyx/t0Nl9ND/A6p78=
X-Gm-Gg: AZFdTZfWVZ6JWMr7VNMvJcmkbqPw06iQgO7SH7UkAEC+UXzfKUTsbGeg9RaMp5y/pKL
 vReTmAL+hsTN676qLS4fCjkih7e7nhlheog+wAFoBVytlj5qq5sj6x0VHURN2lsGuvby+MZecPv
 utuDw2QVledBSdY5NvMIJkUd9tI1/I61bqHNsHPv35FRCdKXUpPzrssip9lyZ0bdZs3Br7aXssL
 ro7WXB60Gpbe7dz27fpyQAgV8gwBNoHb4qBhLrs+3GFnCY8Dg2DSSovh8T9cNgrlrvJoap1uaz+
 m2xxFBC5L/i2xUYT4yIqBltUKjb24VwZeVqswMU70QyZiBxaShSL6mdGXYoqvb2sdS8MKuxMdHG
 mCWagxEg/LMXHdxOJ2DXf4GdWyY3aB0w/bS0xykeiJRQbwtkPVspnpicmXL1lXttqK+k0tzyF6R
 FepYyGUrNshBMqFwJWscTEnGh3pkk47pXH1FLC
X-Received: by 2002:a05:7022:ea48:10b0:1b5:aa3f:5eda with SMTP id
 a92af1059eb24-1b78602f10dmr726343c88.13.1797322900026; 
 Tue, 15 Dec 2026 00:21:40 -0800 (PST)
X-Received: by 2002:a05:7022:ea48:10b0:1b5:aa3f:5eda with SMTP id
 a92af1059eb24-1b78602f10dmr726312c88.13.1797322899483; 
 Tue, 15 Dec 2026 00:21:39 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:21:39 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Antonino Maniscalco <antomani103@gmail.com>,
 Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and pwrup_reglist
 buffers on destroy
Date: Tue, 15 Dec 2026 16:19:14 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXxFWuR4HXHCyh
 8KR3nXvdoO+/mqW8DaqFykBhmBS1ak+C2G9JuXhe65nwfPRKKKyE6FOGBv9gjwZ7RX6Tb7G6ohh
 1c6sztPLrRhKXA77nJ9rN17+XqoEfMU=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b20f894 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HyfvAh0NV1jr6mwKxCAA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: Gr53FSqroXeTNDneoFiwBrZ-JNNmfz77
X-Proofpoint-GUID: Gr53FSqroXeTNDneoFiwBrZ-JNNmfz77
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXzAO2NtAxgJPi
 7E6hv37Dc6NEwXuw4ZrpE1PbTlFMt9hREUMKuOFpFaMz6yY5P89N7Gc6h4ZzA5UnkfleH3WMZrY
 Wle05h9sL2R5F4as5aUp/yZcDVI9ObB41Eao3kPSAe5vSnLEVbrxreiLMo/x+DGbHmb65DDnOTa
 ISAHaq7TQBub2UvdmU4Nsc2H8Ri+4vSrPla2wQ2vxxzFOWDSEJtbgIh8XUSYPUInJKWZOlyCnhw
 c9JosJZJeEW38b4y1CpA+KTA/CV2SPscREJwcb1Y9jYTMzEpbTVK0/gb51785IlGdaQ8ViiVoi+
 R4af/whJrvih6nLe9dOquFLPD1K1H7K8uLezDttuE1EI2gSAgFdAzso1+zVqXIMEViU8Wl5zEAY
 +Sjvs0ulyCho5qWvnRQpYWjqTbFuMaAHyvCEFfX1uh+jUmzqEdJakrYVVfUbnIA9/Q17Um/gdu/
 VzRJr5rEI9NNBG8DtMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033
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

a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
keep gpu->vm alive, so its SMMU context bank is never released and the
next bind of the GPU fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
adreno_load_gpu() and would orphan the previous BO after a failed
hw_init. Also shut down the preemption watchdog timer, which would
otherwise fire on the freed a6xx_gpu if a preemption is in flight at
unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
a recovery that would use the BOs freed right after.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 21 ++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 12 +++++++++++-
 2 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 32d09626d379..dfdcf6c99f0b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1122,15 +1122,18 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 		msm_gem_object_set_name(a6xx_gpu->shadow_bo, "shadow");
 	}
 
-	a6xx_gpu->pwrup_reglist_ptr = msm_gem_kernel_new(gpu->dev, PWRUP_REGLIST_SIZE,
-							 MSM_BO_WC  | MSM_BO_MAP_PRIV,
-							 gpu->vm, &a6xx_gpu->pwrup_reglist_bo,
-							 &a6xx_gpu->pwrup_reglist_iova);
+	if (!a6xx_gpu->pwrup_reglist_bo) {
+		a6xx_gpu->pwrup_reglist_ptr = msm_gem_kernel_new(gpu->dev, PWRUP_REGLIST_SIZE,
+								 MSM_BO_WC  | MSM_BO_MAP_PRIV,
+								 gpu->vm,
+								 &a6xx_gpu->pwrup_reglist_bo,
+								 &a6xx_gpu->pwrup_reglist_iova);
 
-	if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
-		return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
+		if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
+			return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
 
-	msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
+		msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
+	}
 
 	return 0;
 }
@@ -2364,6 +2367,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 
+	a6xx_preempt_fini(gpu);
+
 	if (a6xx_gpu->sqe_bo) {
 		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
 		drm_gem_object_put(a6xx_gpu->sqe_bo);
@@ -2376,6 +2381,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	adreno_gpu_cleanup(adreno_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1ce224a347cc..35f6204f4761 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -368,8 +368,18 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int i;
 
-	for (i = 0; i < gpu->nr_rings; i++)
+	if (a6xx_gpu->preempt_timer.function)
+		timer_shutdown_sync(&a6xx_gpu->preempt_timer);
+
+	for (i = 0; i < gpu->nr_rings; i++) {
 		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
+		a6xx_gpu->preempt_bo[i] = NULL;
+		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
+		a6xx_gpu->preempt_smmu_bo[i] = NULL;
+	}
+
+	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
+	a6xx_gpu->preempt_postamble_bo = NULL;
 }
 
 void a6xx_preempt_init(struct msm_gpu *gpu)

-- 
2.43.0
