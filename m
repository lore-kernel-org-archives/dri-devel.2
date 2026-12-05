Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A5D606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTYP8rgs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7620910E8F7;
	Sat,  5 Dec 2026 16:02:02 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0892D10E8F7
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 16:01:51 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so15247465e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 08:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796486510; x=1797091310; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
 b=UTYP8rgsWPlVeeyZiGAZO+TumBU8CKlsj/klIEMRhZIwdhjEr9b4kFh7UcsWELSaR0
 kITFx64yDFeiQWA+1CDJn+jPE182V7uo6tb0S6HuzCcY/MwWTRrV/urQW8j8s4B1QYnv
 u1ipU7F6vzdpYFRY2TPqY/x/rf+bZUvx4Hu841xTx81eARdC7y/5kpl5pizf2p9/BL3E
 FCMh2+qF2iCaonsQvqeQBiVJcgutN3DteFuFp4lSs8CddYS5n4NzeEnwV0Ds5YxOgNAc
 GJIVTCYeKXSqPsFMr1PDyFWkm0PgtPvl8a4TVmkQBhsmSc9j+2CvqjqYJ4jm7M3kQeNx
 1ZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796486510; x=1797091310;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=efGqqkN0292SUUXtQ9m4h/ApWh/Ve2e0UbEPqg2EV6M=;
 b=16o322uvmU69lHoK2iKrTcvyPO/yyFtnSWQKG7xZXgvRTYb2ctAt6gboAGmUstqa+K
 AKzY/mW5sHuz19mT2mK5tGpsWuInOT85p4ElxtRFkPC6o8Vq9A52A/X4MF7h24TPLP9k
 0of4aigEons/CL9ZU/51SDInHpE70+aos2xKEbZj6sOO1mRZDek1uuE7ANX+Ox9YKPtW
 Vu8x3qkIF5Td1hn9UeZprr2FTVN89LOJi5jjsG5Yfjb+20S0WyEDiSjI2f1tOD1edmAy
 gxCuuPj2VKK3e2NMx2IN6pzzbH7qHyD8AWO4c03Iyt1UoGmF+CwWoPQFub0rl2i4UaI6
 3zjA==
X-Forwarded-Encrypted: i=1;
 AL+hErG6E7r0Ab0uSmEzCbwERQvDhJj6WehuJIE/nO2z9ouTXpFTqdPr/zziAvZJBDMkaWx+TNTSOxUX+g8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9sTa/yuvNx5NFKsHkOrdbNDLFRSDFGMP7xfAstYPxEJDKivR6d
 GMkU+tSmsSGUQeYbqQElvHNhon7RvWQj9Iu0Cz2U63a/cZP4cstodho=
X-Gm-Gg: AZFdTZeavnXoB3o5/tsgPobWDFjWyd3f7h+AaJIGAWauSTt9hfyGeGeHQxx+Vouwu1S
 BueLroLBv7lQiRk+O3SeNVcNFIv0Qt3tZ38VE5wyTODIXdTKomOB2GjQnIy5ZU25EtjvQjDgm1U
 AhTP4JceAxn2QWAYy8GEhk66Zcm8BvBoH8xxpU7ix+EYYkhYVet2syMnRa/X+QN6eMjQljNHFw7
 526OD6WECabh7axm/ckZ0kBcU4yII4T4izJBx871LpUWWIM6Q9OLr0M0onaR3DxgZGqAaG24AVd
 xO+U46pATIrNEbi8VjPWqcUyBOqsTTUk2Esn8uPX1NfYd9pEGpNU7Sx87BnDbmGX7uoBvnhndVP
 goxVYR15eRUYd5WN1UtKMAnrnOjfwWRYQ+lilYJfNm1tJeStXoN6+j72mxSV1edkrDkiW9nDM1H
 5zB51iG2GTfOH5abeM/9hrMFuA6Ns96FF3mUinj+KCX/9OM5XgTom43qTZPcJeXShsrhNFxoqt7
 dl7HEBGsj36vBQ6eyq5NWrGLNH6zeuCR9w5j7nUXz9CDPM366Pzd6VuQfNqtud3/AGqZXpFTgvH
 y1uB5dwU1hpPH51YQqsI6qvpXaZf7p+C/Tgn0dKLCzUYoqc=
X-Received: by 2002:a05:600c:628b:b0:4bb:6651:9eda with SMTP id
 5b1f17b1804b1-4bbeb8dc311mr109973995e9.14.1796486510210; 
 Sat, 05 Dec 2026 08:01:50 -0800 (PST)
Received: from [192.168.1.67] ([2001:b07:2ec:601d:4b26:1672:75c7:805a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2e8886eb1sm7811920f8f.1.2026.12.05.08.01.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 08:01:49 -0800 (PST)
From: Anna Maniscalco <anna.maniscalco2000@gmail.com>
Date: Sat, 05 Dec 2026 17:01:46 +0100
Subject: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
In-Reply-To: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Anna Maniscalco <anna.maniscalco2000@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796486507; l=5305;
 i=anna.maniscalco2000@gmail.com; s=20240815; h=from:subject:message-id;
 bh=7iWEVwLsmvfGuFmfkd/Xlf/Qh85mK4NkqAe6M+7QE7k=;
 b=NWUPBx77uirtzpop7v3iEKz+PV1jiBZFaPcyx6zwDZ3RMKK3/Ky6kNn2l8khZslFDfa78G6lO
 rHzz/K7I0MOBtwuu3WEriZbuqLsykzTxvaFit7v0IaTqfQGu5Qhd2DM
X-Developer-Key: i=anna.maniscalco2000@gmail.com; a=ed25519;
 pk=0zicFb38tVla+iHRo4kWpOMsmtUrpGBEa7LkFF81lyY=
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the code to reset the timer and queue recovery to an helper to make
a subsequent change cleaner.
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c     |  5 +----
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  6 +-----
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 12 +++---------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c |  2 +-
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c     | 12 +++---------
 drivers/gpu/drm/msm/msm_gpu.h             |  7 +++++++
 6 files changed, 16 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 16c7335c4b1f..8800352455df 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1251,10 +1251,7 @@ static void a5xx_fault_detect_irq(struct msm_gpu *gpu)
 		gpu_read64(gpu, REG_A5XX_CP_IB2_BASE),
 		gpu_read(gpu, REG_A5XX_CP_IB2_BUFSZ));
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 #define RBBM_ERROR_MASK \
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index bba5468db42e..bcbe1b949217 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -28,11 +28,7 @@ static void a6xx_gmu_fault(struct a6xx_gmu *gmu)
 	/* FIXME: add a banner here */
 	gmu->hung = true;
 
-	/* Turn off the hangcheck timer while we are resetting */
-	timer_delete(&gpu->hangcheck_timer);
-
-	/* Queue the GPU handler because we need to treat this as a recovery */
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static irqreturn_t a6xx_gmu_irq(int irq, void *data)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 773c1727dd31..af4c4d5712d3 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1838,13 +1838,10 @@ static void a6xx_fault_detect_irq(struct msm_gpu *gpu)
 		gpu_read64(gpu, REG_A6XX_CP_IB2_BASE),
 		gpu_read(gpu, REG_A6XX_CP_IB2_REM_SIZE));
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
 	/* Turn off interrupts to avoid triggering recovery again */
 	gpu_write(gpu, REG_A6XX_RBBM_INT_0_MASK, 0);
 
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
@@ -1861,11 +1858,8 @@ static void a7xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
 	 * to legacy blending.
 	 */
 	if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
-		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
-		timer_delete(&gpu->hangcheck_timer);
-
-		kthread_queue_work(gpu->worker, &gpu->recover_work);
-	}
+		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
+		msm_trigger_recovery(gpu);
 }
 
 static void a6xx_gpu_keepalive_vote(struct msm_gpu *gpu, bool on)
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1e599d4ddea1..fb3e77f7bcc6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -21,7 +21,7 @@ static void a6xx_preempt_timer(struct timer_list *t)
 		return;
 
 	dev_err(dev->dev, "%s: preemption timed out\n", gpu->name);
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void preempt_prepare_postamble(struct a6xx_gpu *a6xx_gpu)
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index b6250a2bd113..f83de4de8b35 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -1184,10 +1184,7 @@ static void a8xx_fault_detect_irq(struct msm_gpu *gpu)
 	a8xx_aperture_release(gpu, flags);
 	a8xx_aperture_clear(gpu);
 
-	/* Turn off the hangcheck timer to keep it from bothering us */
-	timer_delete(&gpu->hangcheck_timer);
-
-	kthread_queue_work(gpu->worker, &gpu->recover_work);
+	msm_trigger_recovery(gpu);
 }
 
 static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
@@ -1204,11 +1201,8 @@ static void a8xx_sw_fuse_violation_irq(struct msm_gpu *gpu)
 	 * to legacy blending.
 	 */
 	if (status & (A7XX_CX_MISC_SW_FUSE_VALUE_RAYTRACING |
-		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC)) {
-		timer_delete(&gpu->hangcheck_timer);
-
-		kthread_queue_work(gpu->worker, &gpu->recover_work);
-	}
+		      A7XX_CX_MISC_SW_FUSE_VALUE_LPAC))
+		msm_trigger_recovery(gpu);
 }
 
 irqreturn_t a8xx_irq(struct msm_gpu *gpu)
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index e7912d2180a5..c87a6e32658f 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -816,6 +816,13 @@ static inline void msm_gpu_crashstate_put(struct msm_gpu *gpu)
 	mutex_unlock(&gpu->lock);
 }
 
+static inline void msm_trigger_recovery(struct msm_gpu *gpu)
+{
+	timer_delete(&gpu->hangcheck_timer);
+
+	kthread_queue_work(gpu->worker, &gpu->recover_work);
+}
+
 void msm_gpu_fault_crashstate_capture(struct msm_gpu *gpu, struct msm_gpu_fault_info *fault_info);
 
 /*

-- 
2.56.1

