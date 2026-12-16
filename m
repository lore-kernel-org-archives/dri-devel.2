Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D251606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+By5cF0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74EB410EA7A;
	Wed, 16 Dec 2026 21:13:16 +0000 (UTC)
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com
 [209.85.222.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9835710EA45
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:13:06 +0000 (UTC)
Received: by mail-qk1-f181.google.com with SMTP id
 af79cd13be357-93cb60c9315so2308885a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797455585; x=1798060385; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
 b=Q+By5cF0BkDWU/acFrK/4M128aSEbuiCSRtVz3RGpwrGw9rk61+egk966X54nL7Aud
 hopTG7orPsqNBwu1dqlzX4hfZMHTtw2IL2k3d2VmdLClj2H0esIGhJnK/N6JpIvUwmEF
 TjUAk6lz6oMD06kjSyMEK0R8o0en6MR2uORuUs5PiGQV5dY9zttVE05d7fA02Kc9eE+K
 6JASGhMPziHquk03sDz8RPbovl5gfxVoAfoPUe1O/QSa89h04yLeW3X9WUqqKLtsH2D7
 rv8xUfy/mama9LbZJU/CLpfOkIYdHItp6NXocxX5CQ2A5ByhhmTPrBB3UjDHbIsNIlMT
 6l/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797455585; x=1798060385;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VyaUoO4O7gJpc4l3jK+r2nloA6H3ZfWt54XwWWLQ/Oc=;
 b=woQejRxcNTtJJz8FrLQ1gsBKUVKG+0/iRns94ISqoolX2T0ofuiw1rE7v7W7VIh+ig
 ikV+tayqbyzI37KnVnqvcs/IdF6RXdKbspOVTxqPXLxUaejwjidlTBkAo6O6R68tCHqy
 DRVDBneRt1YNxpztIxwSHg9S7bPXj4sJPWF31IhGYq0mC7JQwSciR3zQQVcAPikT8EFp
 hMesOhuEXDfgqP2GbnKUNmpQ8WqQfnCosJKgax954N0k0XmTG+moapMg5MLf/lT+4I1H
 ka2hjfR1eP/f7/3+mER7+i2Zn/C65CgpY8pXSGA39M9luHj7f6EfKjtvZnfS5SFi6bcg
 Xyiw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJvfoHAdh1eVfcP6RrjNYtflzvr8yNMtICj6c7beZZ60X9pD6Bfm0XWtPQ8fW8WQ+5A5xPjug1EiU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGM9GVqBvXuTxqb2kpaxf0OGIwK7Dht9Wc5+iv2tAnJlYscTgwr
 X/SPl5NFnfQjcNva+V/VVWkVcoRAy57Um9WJUrWODPqvR1SAX2h0fVLs
X-Gm-Gg: AZFdTZcaC00xndYGbPmhz3wff2pmvvquFaZaISV2J3mi5ztFSGdHOeY05SEAJpX/IMA
 s9NOijwd21kwIt8V5doGUW3hdjyQ5LXIFaH5zlQOZidjoGW/uOPPte27G8bWHw1CYDRvFfT69O2
 KMWwRXnMb9Mjb6Zld1csrKqXrtVMLbpFXkwLBYXS8plFgMwPpejQo1JfOImvMHy1HzcnhF5aEWX
 bNFY0FX/qTvdSy/HajI6gFupD43NqXVNpyCPOzDXI8puwIZdnMWJGu/Z9x0PY8JyPa3MkGg0lc6
 0VTZKmeqwpT+MlejPu8NhUEwK2vPAd5aok0ori7kspeCLtpoY4fT586iHJre/QwBwrHVfZ1Gy/i
 Rl9w5wwglBPZy0aCZomkols6xDuoRJqE4BO1FSO1dWxPDfWLooy6G0SLlgZP/SFFt+D4v/zHxcQ
 X6IEathuZyTR3P1ja4eOHnQSKsaBM2MLLdAUtMhkKcBYU3mp/CDJxq+tPy/5dt2qUYJ2aG/tFng
 3Z/aV2iF+MH/alIhuV2GKujR+ZkBebiPwJ76xni33luGRBJ3qe8MBODLzoEw292eDXvyTyA6PhR
 u6UL2c/8mGvF7rZXg+iNeFAQl+7nZIt1va1Fgl4mEgSAPzYctl8ZBoBcafrOKy3XnCHzr0BHBeL
 qrJfnX/X4rg==
X-Received: by 2002:a05:620a:1194:b0:94a:fdd6:11c0 with SMTP id
 af79cd13be357-94d49b0d53bmr732277685a.6.1797455585442; 
 Wed, 16 Dec 2026 13:13:05 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3ea7f459sm265005285a.26.2026.12.16.13.13.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 13:13:05 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 16:11:46 -0500
Subject: [PATCH v3 1/2] drm/msm: Split GMEM base determination from programming
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v3-1-757f87bba9c5@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797455583; l=5572;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=3Y9aoX6wwZkxVFh3O4VGHIIkmcJJVsxshR5CfGvJc7k=;
 b=j/di9Ga3Bi3+M9n5sV9gzD2RumD1EPsVlnDO6xm5An3HE3XsTOcfStGyN8mOcWbM5d3C56Rvh
 UBvv5spnVG9CxV2ZiiUTvvpHnQFzSJDubOVqtzxR+XVL6OCixxfnUMg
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

