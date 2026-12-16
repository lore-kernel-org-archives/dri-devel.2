Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C13606A337
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqABBM7H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78A13112B65;
	Wed, 16 Dec 2026 17:57:32 +0000 (UTC)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74C3C112B56
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:57:17 +0000 (UTC)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-93f2551f57fso28712385a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797443836; x=1798048636; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
 b=oqABBM7HKnd72Nok+3QbC2bGbxsMzYmUBgXaTypfFs1VSMSQkLlWzrFMatyGO6Fa+d
 eh6vTrUdxiVjASwmUCGTLlqqdZdWWz38zZW3PZ8OcaUMuq++pXo/uS16+rrD+NgQ4UJd
 c/EZ0rmPs5f4xG+KIsy/azdOq2KP5FES2QY/mcMCh8FomZVosmgLAy5yrfCI+BoVnV5L
 4yfrufUd/nAtXCFbc45wRouckcmsETzZrgy54cCkCz00/MDbxVesVAkwfVG3aNKpODht
 vUudCMS6KxPPleV9CchLfO1rrxN2vq2U1s0MITAaD7gUasODZw9T4R8R2bcnolkJKnov
 pL0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797443836; x=1798048636;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
 b=x9cQvXlE3eyUO1r44l4eROn/MAE+exota3sRMJYh45oGjUwcxUcpgHVxAO7LGT3Mt7
 dNREKh/o2SmgvlDTIQBrYE3LkjltkyKvBoagGF68o6h3VvaHhnbf2hIwakgFKY/WpXAA
 5NDF9dCcc8q4hFrBEacQFDJzpUqVK1Dc+WtUFA6qxJOO1Q2fFD2HqTDVAXNNmXAVNhIc
 XOOVfCFrSmTwC1GVcdIJsZvbrGLRzIrUZihgEmbY0i0YeI8IGMkrfgNqzwz9dUOntrTA
 7YGP1Z7WqRFvASlR1d3CvvSrMIl9qg2NToxMg87FKoz8YttK+PJymTrvNE8DBGFxFSn2
 1Ehw==
X-Forwarded-Encrypted: i=1;
 AL+hErEzm3PZR8p7PVA2quNaWmGwXSJMzH0lnSOCKlEqyg8iLy3wRLd8Nc8jiJef+WlM2q1VyCvJcnaZ1F8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF+KgrJX7uzBNwsFHNS1zQWBMJki4liqRNgJhZwUuf+7pt6RvlY
 lep//9qk6pvsGjdRPsBqPY6JM8AP2e0orYLdYAfgcWOCBZLASTkS0/dFtKcWAwKZ
X-Gm-Gg: AZFdTZe2tnvgmBIhf+kuNq+VGcCm0g0c91NFAM5M4k8aa4uNkAWtaFgHDnWjzroVZSu
 nG7Dkq0vJZybVOzUHE1g4xa4Tn9GwlWdzYpYS8fLQe7jxFOLXRx+Jtxlzl6OgmuLvv/ex5L6nTB
 ZEZfRo6UxBiGNygVy4F5eL1CMLkKjN+lRUN7BGywHL/IJWWGC74cbai+ZnYWPnyoesnDgE2c67Y
 NpcNLpxjz/tQ2zvXgc/L1d+qE6vXoWnF7tzM1ThaYoCflN4/pOFxp/KnfbcYftl7nmEBl6/AkSv
 pgwig3HI2POWgouXmEX68WKHQmdFE3/269ElxZVCpd/cQ1VAJOSXSpS2ok+iVbt8BERHnTkZyVq
 CtU5Yyvqrn1/idDB3Cjmr3pqrkzHutKB49MCTc0/SgsJXElD5YaGTstR3y49u4+7AXZ3SBFrNUe
 FGjA8igqG/HQhNIVBK2oPPGrmalFVtF3Gna1VXfugEVqp31FwrIZtDihvyddz1SHw7F/GxfsPQq
 EHOsMzZ6KA07iTKaxZaXC29walJz66wugAmaLk+OPgfbLqwLAMoQnmxeW0hf1yLX+pn/ze+OcrW
 b2SWcW9gIz3zOrhFfQG2/lcZBhvddZQCbNuT1AIpNlgFkFxRYr7ICKHYsbJPjVnIcVElNi0E8er
 NqlXJB5kbPg==
X-Received: by 2002:a05:620a:230e:10b0:94b:3ad:634c with SMTP id
 af79cd13be357-94d49df38b5mr544074585a.6.1797443836364; 
 Wed, 16 Dec 2026 09:57:16 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df62fdbsm228915185a.8.2026.12.16.09.57.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 09:57:15 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:57:12 -0500
Subject: [PATCH v2 1/2] drm/msm: Split GMEM base determination from programming
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v2-1-2e079d2b7264@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797443833; l=5572;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=3Y9aoX6wwZkxVFh3O4VGHIIkmcJJVsxshR5CfGvJc7k=;
 b=UTEJ3kDKb8HaCKyHx0zzAdxAaEhpBcJfFBlJj4a0tNG/iBPVYwrjqfnQ1GHtfUrqI7iuliNnp
 0AZYRWSSUfSD7kT6sxVZBJ1336prFzM231grAG1Hl5dSXZ1sK0r7zIg
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=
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

Create a gmem_base field in adreno_gpu, initialize it, and use it when
writing the various registers with the base of the GMEM aperture in
UCHE. This ensures that it will not go out of sync with the parameter
returned to userspace anymore.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c   |  4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   | 14 ++++----------
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c   |  7 ++-----
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 13 +++++++++++++
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |  2 ++
 5 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 1a3594b4cf3d..ee22942fd4db 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -785,9 +785,9 @@ static int a5xx_hw_init(struct msm_gpu *gpu)
 	gpu_write64(gpu, REG_A5XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_base);
 
 	/* Set the GMEM VA range (0 to gpu->gmem) */
-	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MIN, 0x00100000);
+	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 	gpu_write64(gpu, REG_A5XX_UCHE_GMEM_RANGE_MAX,
-		0x00100000 + adreno_gpu->info->gmem - 1);
+		adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
 
 	if (adreno_is_a505(adreno_gpu) || adreno_is_a506(adreno_gpu) ||
 	    adreno_is_a508(adreno_gpu) || adreno_is_a510(adreno_gpu)) {
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..896950dd766b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1187,7 +1187,6 @@ static int hw_init(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
-	u64 gmem_range_min;
 	unsigned int i;
 	int ret;
 
@@ -1282,17 +1281,12 @@ static int hw_init(struct msm_gpu *gpu)
 		gpu_write64(gpu, REG_A6XX_UCHE_WRITE_THRU_BASE, adreno_gpu->uche_trap_base);
 	}
 
-	if (!(adreno_is_a650_family(adreno_gpu) ||
-	      adreno_is_a702(adreno_gpu) ||
-	      adreno_is_a730(adreno_gpu))) {
-		gmem_range_min = (adreno_is_a740_family(adreno_gpu) ||
-				  adreno_is_a722(adreno_gpu)) ? SZ_16M : SZ_1M;
-
-		/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
-		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, gmem_range_min);
+	if (adreno_gpu->gmem_base) {
+		/* Set the GMEM VA range [gpu->gmem_base:gpu->gmem_base + gpu->gmem - 1] */
+		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 
 		gpu_write64(gpu, REG_A6XX_UCHE_GMEM_RANGE_MAX,
-			gmem_range_min + adreno_gpu->info->gmem - 1);
+			adreno_gpu->gmem_base + adreno_gpu->info->gmem - 1);
 	}
 
 	if (adreno_is_a7xx(adreno_gpu))
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index cfd72470f0b6..de6f1ecb5282 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -644,7 +644,6 @@ static int hw_init(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
 	unsigned int pipe_id, i;
-	u64 gmem_range_min;
 	int ret;
 
 	ret = a6xx_gmu_set_oob(&a6xx_gpu->gmu, GMU_OOB_GPU_SET);
@@ -676,10 +675,8 @@ static int hw_init(struct msm_gpu *gpu)
 	gpu_write(gpu, REG_A8XX_RBBM_PERFCTR_GPU_BUSY_MASKED, 0xffffffff);
 
 	/* Setup GMEM Range in UCHE */
-	gmem_range_min = SZ_64M;
-	/* Set the GMEM VA range [0x100000:0x100000 + gpu->gmem - 1] */
-	gpu_write64(gpu, REG_A8XX_UCHE_CCHE_GC_GMEM_RANGE_MIN, gmem_range_min);
-	gpu_write64(gpu, REG_A8XX_SP_HLSQ_GC_GMEM_RANGE_MIN, gmem_range_min);
+	gpu_write64(gpu, REG_A8XX_UCHE_CCHE_GC_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
+	gpu_write64(gpu, REG_A8XX_SP_HLSQ_GC_GMEM_RANGE_MIN, adreno_gpu->gmem_base);
 
 	/* Setup UCHE Trap region */
 	gpu_write64(gpu, REG_A8XX_UCHE_TRAP_BASE, adreno_gpu->uche_trap_base);
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..2c0f4d4dad91 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -1209,6 +1209,19 @@ int adreno_gpu_init(struct drm_device *drm, struct platform_device *pdev,
 	adreno_gpu->chip_id = config->chip_id;
 	adreno_gpu->gmem = config->info->gmem;
 
+	if (adreno_is_a8xx(adreno_gpu)) {
+		adreno_gpu->gmem_base = SZ_64M;
+	} else if (adreno_is_a740_family(adreno_gpu) ||
+		   adreno_is_a722(adreno_gpu)) {
+		adreno_gpu->gmem_base = SZ_16M;
+	} else if (!(adreno_is_a650_family(adreno_gpu) ||
+		     adreno_is_a702(adreno_gpu) ||
+		     adreno_is_a730(adreno_gpu))) {
+		adreno_gpu->gmem_base = SZ_1M;
+	} else {
+		adreno_gpu->gmem_base = 0;
+	}
+
 	gpu->allow_relocs = config->info->family < ADRENO_6XX_GEN1;
 	gpu->pdev = pdev;
 
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..ddabe063a5f7 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -209,6 +209,8 @@ struct adreno_gpu {
 	/* GMEM size available to userspace, see a8xx_gpu_get_slice_info(): */
 	uint32_t gmem;
 	uint16_t speedbin;
+	/* the base of the GMEM aperture in UCHE. */
+	uint64_t gmem_base;
 	const struct adreno_gpu_funcs *funcs;
 
 	struct completion fault_coredump_done;

-- 
2.55.0

