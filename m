Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3BE606A33A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNl6gsPd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41DCD112D5E;
	Thu, 10 Dec 2026 17:46:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04F79112D5F;
 Thu, 10 Dec 2026 17:46:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E21B7410CD;
 Thu, 10 Dec 2026 17:46:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2825C1F00936;
 Thu, 10 Dec 2026 17:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924778;
 bh=SzENuIprznx3le4DVhnqdqUnRSosgXASwiPsN0PANnw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=SNl6gsPdE9rbWhqxlA2q/aQo3Irli+rOwHiJA46rff1rqtOF2NFqwl05OgEVFKuS6
 J2P69S8OZ7cwR663vzu6c9Al0epgBvuUkn/AoRgyl8IlR3pb80dJKQ4LvqtmeS40/f
 Z966bdHZYNodX8ojXCTejgqnlTpVIvReeuMzPeW8TysrRshUu2CsF9AEEKDCUNUe0F
 0PZNXBavzUk+ohBwc9yJSWmt/9VQV6yHjyCQXZ8hcnxdHJs69C3MKwWIVcjozmYkmc
 jQKKNN6BHEzjY75qmevOpxbLVy0xaQ2uToHGNbYjqPvqGdWkvOc5zz82zUsr2rscE4
 DV9IiOsxxZAtQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:14 +0100
Subject: [PATCH v2 10/16] drm/msm/a6xx: Restore perf selectors after IFPC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-a6xx_ifpc-v2-10-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danila Tikhonov <danila@mainlining.org>, Jonathan Marek <jonathan@marek.ca>, 
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=5232;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=1zm74tWgRJMV4UB0JNIAUCJ2qRu0xTZqdvma0Dbb34A=;
 b=CC3P4K/Qw8qk1zWxnnZe3YCI3J8OFeUJp7389U5cqOMVXCrpOJiqdDx8TVdgLPxfIZLts1hnK
 laNVGGoWstNBVcz2nmbI+rw+FhCWSmMK2eD0kF6pZP+RSwZaZ38Ii17
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Record A6xx perf counter SELECT pairs in the IFPC power-up list and
update its length when the stream is configured. Preserve A7xx
pipe/aperture triples.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 55 ++++++++++++++++++++++++++---------
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h |  6 ++--
 2 files changed, 45 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 7a9d42da08c5..0788ad62f48f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -939,6 +939,8 @@ static void a6xx_patch_pwrup_reglist(struct msm_gpu *gpu)
 		}
 		lock->list_length += reglist->count * 2;
 	}
+
+	a6xx_gpu->dynamic_sel_reglist_offset = lock->list_length;
 }
 
 static int a7xx_preempt_start(struct msm_gpu *gpu)
@@ -2617,6 +2619,8 @@ perfcntr_select(struct msm_ringbuffer *ring, enum adreno_pipe pipe,
 		uint32_t regidx, uint32_t *countables, uint32_t nr,
 		uint32_t **reglist)
 {
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(ring->gpu);
+
 	OUT_PKT4(ring, regidx, nr);
 	for (unsigned i = 0; i < nr; i++)
 		OUT_RING(ring, countables[i]);
@@ -2625,13 +2629,18 @@ perfcntr_select(struct msm_ringbuffer *ring, enum adreno_pipe pipe,
 		return;
 
 	for (unsigned i = 0; i < nr; i++) {
-		/*
-		 * Bitfield is in same position on a7xx, but only 2 bits..
-		 * which is sufficient for NONE/BR/BV:
-		 */
-		*(*reglist)++ = A8XX_CP_APERTURE_CNTL_HOST_PIPEID(pipe);
-		*(*reglist)++ = regidx + i;
-		*(*reglist)++ = countables[i];
+		if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
+			/*
+			 * Bitfield is in same position on a7xx, but only 2 bits..
+			 * which is sufficient for NONE/BR/BV:
+			 */
+			*(*reglist)++ = A8XX_CP_APERTURE_CNTL_HOST_PIPEID(pipe);
+			*(*reglist)++ = regidx + i;
+			*(*reglist)++ = countables[i];
+		} else {
+			*(*reglist)++ = regidx + i;
+			*(*reglist)++ = countables[i];
+		}
 	}
 }
 
@@ -2642,10 +2651,10 @@ a6xx_perfcntr_configure(struct msm_gpu *gpu, struct msm_ringbuffer *ring,
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	enum adreno_pipe pipe = PIPE_NONE;
-	uint32_t *reglist = NULL;
-	uint32_t *reglist_sel_start;
+	u32 *reglist_sel_start = NULL;
+	u32 *reglist = NULL;
 
-	if (to_adreno_gpu(gpu)->info->family >= ADRENO_7XX_GEN1) {
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
 		WARN_ON(!a6xx_gpu->pwrup_reglist_emitted);
 
 		struct cpu_gpu_lock *lock = a6xx_gpu->pwrup_reglist_ptr;
@@ -2665,6 +2674,18 @@ a6xx_perfcntr_configure(struct msm_gpu *gpu, struct msm_ringbuffer *ring,
 		 * start modifying the SEL entries:
 		 */
 		dma_wmb();
+	} else if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC) {
+		WARN_ON(!a6xx_gpu->pwrup_reglist_emitted);
+
+		struct cpu_gpu_lock *lock = a6xx_gpu->pwrup_reglist_ptr;
+
+		reglist = (uint32_t *)&lock->regs[0] +
+			a6xx_gpu->dynamic_sel_reglist_offset;
+		reglist_sel_start = reglist;
+
+		/* Remove any previous SEL entries before updating the list. */
+		lock->list_length = a6xx_gpu->dynamic_sel_reglist_offset;
+		dma_wmb();
 	}
 
 	for (unsigned i = 0; i < stream->nr_groups; i++) {
@@ -2725,7 +2746,12 @@ a6xx_perfcntr_configure(struct msm_gpu *gpu, struct msm_ringbuffer *ring,
 	 */
 	if (reglist) {
 		struct cpu_gpu_lock *lock = a6xx_gpu->pwrup_reglist_ptr;
-		unsigned nr_regs = (reglist - reglist_sel_start) / 3;
+		unsigned int nr_regs = (reglist - reglist_sel_start);
+
+		if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
+			nr_regs /= 3;
+		else
+			nr_regs /= 2;
 
 		/*
 		 * Ensure CP sees updates to the pwrup_reglist before it
@@ -2733,8 +2759,11 @@ a6xx_perfcntr_configure(struct msm_gpu *gpu, struct msm_ringbuffer *ring,
 		 */
 		dma_wmb();
 
-		/* Update dynamic reglist len to include new SEL reg programming: */
-		lock->dynamic_list_len = a6xx_gpu->dynamic_sel_reglist_offset + nr_regs;
+		/* Include the new SEL register entries in the restore list. */
+		if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
+			lock->dynamic_list_len = a6xx_gpu->dynamic_sel_reglist_offset + nr_regs;
+		else
+			lock->list_length = a6xx_gpu->dynamic_sel_reglist_offset + 2 * nr_regs;
 
 		WARN_ON_ONCE(reglist > (uint32_t *)((uint8_t *)lock + PWRUP_REGLIST_SIZE));
 	}
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index c1c2ef72db22..f210bd6c9462 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -122,9 +122,9 @@ struct a6xx_gpu {
 	bool pwrup_reglist_emitted;
 
 	/*
-	 * Offset of start of SEL regs appended to pwrup_reglist.  This
-	 * is equal to lock->dynamic_list_len if no SEL regs are appended
-	 * to the end of the dynamic reglist.
+	 * Offset of SEL registers appended to pwrup_reglist. This is measured
+	 * in u32 words on A6xx and triplets on A7xx. For A7xx, it is equal to
+	 * lock->dynamic_list_len when no SEL regs are appended.
 	 */
 	uint16_t dynamic_sel_reglist_offset;
 

-- 
2.56.1

