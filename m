Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985EF606A6AA
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1YLgZYV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F150B112BA6;
	Thu, 10 Dec 2026 14:58:20 +0000 (UTC)
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com
 [209.85.222.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B6BE112BA6
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:58:14 +0000 (UTC)
Received: by mail-qk1-f171.google.com with SMTP id
 af79cd13be357-94aa672cfc3so33105785a.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796914693; x=1797519493; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SqYbqaRCMoVJtZ4cAk9JEvyVgTq3V4exE/0Kp7jaUQ0=;
 b=H1YLgZYVcDYmEleoxmNoS4NCy11qdHtd6Y7Nk3zgBbxdQyVV4Fa3EHFq6IiwKL16/L
 j5BLGhwvp8oWt0s5QhKm35wHX3wiraeIetrbaTgIt7nmcUwpRx8o67Nz7XuQLO06oPAM
 98JDecMOalhGlDlguYlDEYYxw52FnOv6m5FZlR+qFqyK1rYPZPHpjdbevmWAdvLNFpjQ
 mK4sm/YNZ3OpXb/hATj4jxgFgAyfhE+7tGBa/NSxvcNlYzNRNEMGn4bTJZXThIufOfpe
 jRJjCkNICsOhYoe/oXrOqIRzVB/k3aX+cxxzoLp7VA1dd1sU7J2M3WkWVIG5bL3RXXlY
 vUAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796914693; x=1797519493;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SqYbqaRCMoVJtZ4cAk9JEvyVgTq3V4exE/0Kp7jaUQ0=;
 b=TCOpBmAIBWvqX+n+bTUrOReEuh66yeVX0YV7Cwsf6Z0wpcAuLgYK24unfd/MIwwulh
 5eS5HY6N6vzwrzVo54D21ft7O/0/d11maY47oi24Zsm5aARmu3Thc0jy2tl9gZ+ZHxaP
 0ueLFRagtW4T1efYP9gMfmERw8hAkrCRNgS5LdWCejpEW57d1SQcGu9KJyNc5sYFqzmX
 Z4Imk2/sUXCAuXT19ONP3IgWP4urKJFm72rVcSL47OqWElFyBezBMiGZJ61NcNQ23p3H
 KbTciArqSJ7bhB0wFyVNEB77N7HvehdLf8CeRyb9nRRyrAaj6/xX2mpgB/dEEAVwLHFL
 kyIw==
X-Forwarded-Encrypted: i=1;
 AL+hErGNJfwbmfLiTYkLjZ/U/2XKXquW65p6/KD5mJSJuhdQfPWEAXKfDEMTcx92CjA67BGUF7bi9WRVer4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8mke12isdU6BglJtzKKj/bHx8gtOeoZm5pMebh+ttWAy3YTj2L
 m6vKTWkEFMsLXBGIPvqQVgZXxxpZXcB9Af2msPK97Yr7uEDC9//vCSaw
X-Gm-Gg: AZFdTZdkoNVkNqMdrLTX3gz6IGoChp1LbevMQmptV5fhwYDGSxQAm4BS9ONd8LSLROL
 Usib9GlSwDuzbzkpWslIkd8bN0EJpkPLGlld2x7IbGrWMJ6oLTo2FmYrGWucROeEO1YHbwVt1hj
 V/HppDF3LVWyD3J4KRR7G8SjpM32/KgVNthkCI3rWcWvvxcVyxck6iMadYvFja7Vpyw52+xGjcK
 LF3qFNlufA8R22a75kAYZeVuF7TIcroCLsgDukE3URzw4DHQi0nv4xuMd5mqBlRLafVp1FD9STV
 cwQSWOrUv5sj32hX01hZrsOkj1uZeRi2opK6llq4QL8VoV6XV1jaTJxycPFVmSJecSP8Gt4RlG8
 Ie/3TF0EO4U9YQ3buqyIGbAyq6Vsjctt5bc51iq7WkUoYyfkD3Yrq7yzZ+eX7pAN9sI+qsT8rbh
 qfY1TTyvf1M1qCS0Pf2XmdW7tXy5v8tqjprw4j8iSmsQF5vBxfmJ2962iZnh2NmO0cOEzl2hjwv
 Pl0XLdo1LEFgbIY1r8BIFhWbJ4h/ENo0SbgoASieN3lTFQOu0FvxIogLbEqLT/H2jHXhNbjWwCA
 /rUoU8qYOPXhGWmoSV9H6F2OgB1Cqe3lUADnN0OEUlSuhfPqQ4PUWS5s5lS4JzOr3w==
X-Received: by 2002:a05:620a:128a:b0:949:ee76:cfe3 with SMTP id
 af79cd13be357-94ac910dc37mr802759185a.0.1796914692817; 
 Thu, 10 Dec 2026 06:58:12 -0800 (PST)
Received: from [192.168.50.231] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ac442bb74sm454802685a.23.2026.12.10.06.58.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:58:12 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Thu, 10 Dec 2026 09:58:10 -0500
Subject: [PATCH v2] drm/msm/a6xx: Create preemption counter record
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-drm-msm-preempt-counter-v2-1-c4db29e89d2d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBREr0L+2m9KDUJdeQ/DopRf+ImlpK1EQ
 3p3Kxcws3ozmZkdIgWmCLdqh0AbR/ZLAXmqwMx6mQh5LAxSyGsthcIxOHTR4RqI3JrQ+NeSKGC
 nhB5s0w7KDlDaJbf8PpYffeGZY/Lhcxxt9c/9v7nVWCSai2hNJzXp++Q0P8/GO+hzzl+gqYUrv
 gAAAA==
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
Changes in v2:
- Fix A6XX_PREEMPT_COUNTER_SIZE instead of duplicating it (sashiko)
- Link to v1: https://lore.kernel.org/r/20261209-drm-msm-preempt-counter-v1-1-105307c82aea@gmail.com
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     |  7 ++++---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h     |  3 ++-
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 11 +++++++++--
 drivers/gpu/drm/msm/adreno/a8xx_preempt.c |  6 ++++++
 4 files changed, 21 insertions(+), 6 deletions(-)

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
index 2ab8e29ca781..6a473e5c9b51 100644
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
@@ -224,7 +225,7 @@ struct a6xx_preempt_record {
  * preemption counters that are saved immediately before context switch. We
  * append it on to the end of the allocation for the preemption record.
  */
-#define A6XX_PREEMPT_COUNTER_SIZE (16 * 4)
+#define A6XX_PREEMPT_COUNTER_SIZE 4096
 
 struct a7xx_cp_smmu_info {
 	u32 magic;
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index df8d4f3e8d4c..01a204d51ade 100644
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
+		PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE,
 		MSM_BO_WC | MSM_BO_MAP_PRIV, gpu->vm, &bo, &iova);
 
 	if (IS_ERR(ptr))
 		return PTR_ERR(ptr);
 
-	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu));
+	memset(ptr, 0, PREEMPT_RECORD_SIZE(adreno_gpu) + A6XX_PREEMPT_COUNTER_SIZE);
 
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

