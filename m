Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2241606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyQcwPIT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E23510E26A;
	Wed,  9 Dec 2026 23:39:36 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2735D10ECFE
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 23:39:30 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-55e7363a733so1566841cf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 15:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796859569; x=1797464369; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
 b=UyQcwPIT+fQNCyIB8MOmFnb0Vxfw8f+JGaKAjfKysReFiYxTKAVqAproVLhIN7dWhI
 VH/hngaD8jjufFHxgwZdzq2cVPKgRde/8S4C2qKmIcjm43ZVXS6i/4vL1KdYhs0XatRr
 AmQjFpuvjDZYaP2k9Fqp2fJKtQzv6CyuorHxxHUezKI7m8ffU/MpT45fLJHRfoIqXEv3
 z2HT7xrcOz9sWd2POFjj8K0cYs93CMGxMgDQIW6ITnMXc664msANYlqVXk30uuLofPMu
 VCKRHxejMME4P8RYR+o/ttKa69aCZCwp7Pd0YQEX7dvoIRiGQkDKob6YMRe59/keyfIM
 iLuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796859569; x=1797464369;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JTopFPRE1SjKT5P+fZPLv9JGFdEnsVZq9GtRvNfkKzc=;
 b=hOcS4WdlKa534i8rTVq4h0w88n2Ey/YksgUrQ6yV5pX0dYjN/1kjlCEnMYD+QQneuP
 1zr6lMUcOHXoA+MH4KxZ9rxg6DVeg1PCvfNnFv8jJBWWKAoPNPbWnL9ZvdA69g/AcLaG
 dvNdHm1Kahzr4qOsmjYley9SZYyKJqGa08e+0/qEfdHoaafXDdPvCaGpFdR++uKtnwPm
 5Dxzm9jPbPg1AH5lYtDm53XigwfcH9w0yJk4NxyhKrov6Ylzg7zD05SFOSAsJLV1oaWC
 55dfsU4iva9Yk/r3tRQVDw34sWPTWNNXrWfNdc2YHlkD6aKl8gzzQjLlKyh4P4uAIDMs
 TS7w==
X-Forwarded-Encrypted: i=1;
 AL+hErHqt9gaN9sp35OHYwlLSK5BO7LYjpB5jnux+Evzy0dZNIxOAsMLbtTKBrl3yai/omHKiwF+nj7YT4M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF25OadQDjcV7J28CrS03MOg77kLKt98Em+f65fjqL4uiTGANJZ
 Q+2lFjwQ4C5dvPm+qL+QFcmR6hcA3Z1etPphY4IHgiRW9G8SVLFuC8AB
X-Gm-Gg: AZFdTZd6frHKj9wL24MKay1KOlmWwCAxPj1y9Xim8daPbz13RG3WjsJzsVpUiNQ28IB
 VBysbrsoXs26aeEVW4vdlkSTmmp/A5P1TEacD+iENxpnywxknuNDb0v3yaFJO+iesS04CX375H8
 puQTpyfDenNyopUwrlCJ2FhmvFuaJJ0XDDFu/IFr1YnM8xQYoHdyQ/b91xw66R34MuYAALRpOEZ
 Gd+Q6tEwmnnnP2Li59fnUHSFn0mQbINfiXuCc6De+5XLLAnJxf7b2LgwNRmrQhTHw6bTnTd04AH
 47YRBfWUA1hNEo4kIqPHR8BprKMWn/Kp2yQ2P+I1+yTbxrbL/bIgATc8YPbpOUBoJv66oV4TgAC
 ay4TBvXg5RLAO9OgG+zputa+9d+3ZDvB7MCAQZRLkJ1siRwVeG+GO//p7tETzEzDjtVRSJbX6Q7
 E1HnGGmwopgz+L242QyQ6tqYj9zgbzzOT7nZ4IRQEE2Q/oXY9lAvem4YZpX6Db8mAPuuSXHIujQ
 oB/NtmyuoaGtZiiiGm/+A+BFmK6ktgsmnUVbHu31RvrpZr4PefuNeQ/40QqLWRo7C1ctgq0QeJp
 1xRF1gPoLpU+35KOYQAfdyAELHE95LZMaOYiXf2UyikgOod3g383UfG/wAnJrrsrkg==
X-Received: by 2002:a05:6214:1d2e:b0:921:ded4:98ed with SMTP id
 6a1803df08f44-923c34321a7mr91151446d6.0.1796859568818; 
 Wed, 09 Dec 2026 15:39:28 -0800 (PST)
Received: from [192.168.50.231] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c315c381sm29094246d6.25.2026.12.09.15.39.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 15:39:28 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 09 Dec 2026 18:39:26 -0500
Subject: [PATCH] drm/msm/a6xx: Create preemption counter record
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-drm-msm-preempt-counter-v1-1-105307c82aea@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23IIJPexXooPWWnvQYq0Ion9PO
 g7DzAOJhClBXzwgdHHiLWaoygKm1caFkOfMoJVuKq0MzhIwpIC7EIX9wGk740GCnVHW+bp1xjv
 Idfae7/88jO/7AdCxVzBpAAAA
X-Change-ID: 20261209-drm-msm-preempt-counter-890abf57b9fb
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sharat Masetty <smasetty@codeaurora.org>, 
 Antonino Maniscalco <antomani103@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we initially brought up preemption, we thought we could skip this
because we disabled save/restore of performance counters. However it
turns out that the counter record is also used to save/restore
RBBM_PIPESTAT_* counters, and these do need to be saved/restored. Create
the extra preemption record and set its address in CP_SET_PSEUDO_REG.
This fixes save/restore of RBBM_PIPESTAT_* on preemption.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     |  7 ++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  3 +++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 11 +++++++++--
 drivers/gpu/drm/msm/adreno/a8xx_preempt.c |  6 ++++++
 4 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 4f047e260621..04e3626d5749 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -466,9 +466,10 @@ void a6xx_emit_set_pseudo_reg(struct msm_ringbuffer *ring,
 	OUT_RING(ring, 0);
 
 	OUT_RING(ring, COUNTER);
-	/* seems OK to set to 0 to disable it */
-	OUT_RING(ring, 0);
-	OUT_RING(ring, 0);
+	OUT_RING(ring, lower_32_bits(
+		a6xx_gpu->preempt_counter_iova[ring->id]));
+	OUT_RING(ring, upper_32_bits(
+		a6xx_gpu->preempt_counter_iova[ring->id]));
 
 	/* Emit postamble to clear perfcounters */
 	preempt_postamble = a6xx_gpu->preempt_postamble_iova;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 2ab8e29ca781..e5948e261b90 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -89,6 +89,7 @@ struct a6xx_gpu {
 	struct drm_gem_object *preempt_bo[MSM_GPU_MAX_RINGS];
 	void *preempt[MSM_GPU_MAX_RINGS];
 	uint64_t preempt_iova[MSM_GPU_MAX_RINGS];
+	uint64_t preempt_counter_iova[MSM_GPU_MAX_RINGS];
 	struct drm_gem_object *preempt_smmu_bo[MSM_GPU_MAX_RINGS];
 	void *preempt_smmu[MSM_GPU_MAX_RINGS];
 	uint64_t preempt_smmu_iova[MSM_GPU_MAX_RINGS];
@@ -215,6 +216,8 @@ struct a6xx_preempt_record {
 
 #define PREEMPT_SMMU_INFO_SIZE 4096
 
+#define PREEMPT_COUNTER_SIZE 4096
+
 #define PREEMPT_RECORD_SIZE(adreno_gpu) \
 	((adreno_gpu->info->preempt_record_size) == 0 ? \
 	 4192 * SZ_1K : (adreno_gpu->info->preempt_record_size))
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index df8d4f3e8d4c..e1b528a0e1ac 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -265,6 +265,12 @@ void a6xx_preempt_trigger(struct msm_gpu *gpu)
 	/* Set the keepalive bit to keep the GPU ON until preemption is complete */
 	a6xx_preempt_keepalive_vote(gpu, true);
 
+	/*
+	 * We do not need to write CP_CONTEXT_SWITCH_COUNTER_SAVE_RESTORE_ADDR
+	 * here because the CP firmware stores the address of the counter
+	 * record in the main preemption record and looks it up from there.
+	 */
+
 	a6xx_fenced_write(a6xx_gpu,
 		REG_A6XX_CP_CONTEXT_SWITCH_SMMU_INFO, a6xx_gpu->preempt_smmu_iova[ring->id],
 		BIT(1), true);
@@ -306,18 +312,19 @@ static int preempt_init_ring(struct a6xx_gpu *a6xx_gpu,
 	int asid;
 
 	ptr = msm_gem_kernel_new(gpu->dev,
-		PREEMPT_RECORD_SIZE(adreno_gpu),
+		PREEMPT_RECORD_SIZE(adreno_gpu) + PREEMPT_COUNTER_SIZE,
 		MSM_BO_WC | MSM_BO_MAP_PRIV, gpu->vm, &bo, &iova);
 
 	if (IS_ERR(ptr))
 		return PTR_ERR(ptr);
 
-	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu));
+	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu) + PREEMPT_COUNTER_SIZE);
 
 	msm_gem_object_set_name(bo, "preempt_record ring%d", ring->id);
 
 	a6xx_gpu->preempt_bo[ring->id] = bo;
 	a6xx_gpu->preempt_iova[ring->id] = iova;
+	a6xx_gpu->preempt_counter_iova[ring->id] = iova + PREEMPT_RECORD_SIZE(adreno_gpu);
 	a6xx_gpu->preempt[ring->id] = ptr;
 
 	ptr = msm_gem_kernel_new(gpu->dev,
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_preempt.c b/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
index 0e0503ed54a1..84a673765454 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_preempt.c
@@ -233,6 +233,12 @@ void a8xx_preempt_trigger(struct msm_gpu *gpu)
 	/* Set the keepalive bit to keep the GPU ON until preemption is complete */
 	a8xx_preempt_keepalive_vote(gpu, true);
 
+	/*
+	 * We do not need to write CP_CONTEXT_SWITCH_COUNTER_SAVE_RESTORE_ADDR
+	 * here because the CP firmware stores the address of the counter
+	 * record in the main preemption record and looks it up from there.
+	 */
+
 	a6xx_fenced_write(a6xx_gpu,
 		REG_A8XX_CP_CONTEXT_SWITCH_SMMU_INFO, a6xx_gpu->preempt_smmu_iova[ring->id],
 		BIT(1), true);

---
base-commit: 0cb45615a9892463d37b19853e44cdac5ae4fd20
change-id: 20261209-drm-msm-preempt-counter-890abf57b9fb

Best regards,
-- 
Connor Abbott <cwabbott0@gmail.com>

