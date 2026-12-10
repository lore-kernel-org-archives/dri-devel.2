Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC04606A682
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XEV2QHq9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F60B112D3A;
	Thu, 10 Dec 2026 17:46:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E604D112D3A;
 Thu, 10 Dec 2026 17:46:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5E4DC62541;
 Thu, 10 Dec 2026 17:46:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FBDB1F00936;
 Thu, 10 Dec 2026 17:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924768;
 bh=2TvJw28szJgCC8BOI8O0lDO5YNYv5cfov19JXTQ94QE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=XEV2QHq9STTA09aNmmd8FJILlQFZlTqoT/asRhtXxErxGpvaNe0BYwvyGduoJMzp9
 zNRKcdhuj4jditAa+dEw5EpfOThrXlYkKp6lrOg56cLQiZ7smbndvo5UPD5EgbKlx8
 IuHmaVuO1oRFqNq5DQN0TzYG7c0dloINwIUj1B066rKQE6LOVldE2WrbPjBpwufXPC
 nJyZJgN9UTjynEa2oo8Odhnt4Bj2w3R13sBr1CSOyPGd8plw1yx9RCW9UEIA75bjxb
 BKqXjtYrsiDMfsZtklV355EwNy44/DFcf2P6yEc7qD2SwCC7Tz9lxEUNHfol5F0U/S
 rYSRpDOe+OpIg==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:12 +0100
Subject: [PATCH v2 08/16] drm/msm/a6xx: Expose GMU IFPC entry count in debugfs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-a6xx_ifpc-v2-8-84b7f1c14eef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=6353;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=Q3YQsQMdkDZGmqQEjd75HksCQ2F/HXKJ23pQaum4NtE=;
 b=JBLKkg4vPCTM8JI7NMfsjXjZyziJmCbB92irsEoVpkbaKSP50/N/sTu1My+SBWb16EqjPRUmz
 JvkBgBW2cX4DZmbScX4oSwI173bubntoNRya8cCanvcwNN6/EtnLuSv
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

Expose the IFPC entry count to aid debugging and profiling.

This deliberately skips the perfcntr scaffolding.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |  2 +-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 50 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h |  6 +++++
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c |  9 +++++++
 4 files changed, 66 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 042fd8fd3f57..bea7818a71c4 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -29,7 +29,7 @@ adreno-y := \
 	adreno/a8xx_gpu.o \
 	adreno/a8xx_preempt.o \
 
-adreno-$(CONFIG_DEBUG_FS) += adreno/a5xx_debugfs.o \
+adreno-$(CONFIG_DEBUG_FS) += adreno/a5xx_debugfs.o
 
 adreno-$(CONFIG_DRM_MSM_GPU_STATE) += \
 	adreno/a6xx_gpu_state.o \
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 7a29eeb24507..68e64c296bab 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -10,10 +10,13 @@
 #include "a6xx_gmu.xml.h"
 
 #include <linux/bitfield.h>
+#include <linux/debugfs.h>
 #include <linux/devfreq.h>
 #include <linux/pm_domain.h>
 #include <linux/soc/qcom/llcc-qcom.h>
 
+#include <drm/drm_file.h>
+
 #define GPU_PAS_ID 13
 
 static u64 a6xx_gmu_get_timestamp(struct msm_gpu *gpu)
@@ -1357,6 +1360,11 @@ static int hw_init(struct msm_gpu *gpu)
 			GENMASK(7, 0), 0x4);
 	}
 
+	if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC)
+		a6xx_gpu->ifpc_counter_last =
+			gmu_read(&a6xx_gpu->gmu,
+				 REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_4_L);
+
 	/* Select CP0 to always count cycles */
 	gpu_write(gpu, REG_A6XX_CP_PERFCTR_CP_SEL(0), PERF_CP_ALWAYS_COUNT);
 
@@ -2396,6 +2404,34 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 	kfree(a6xx_gpu);
 }
 
+void a6xx_ifpc_count_update(struct a6xx_gpu *a6xx_gpu, u32 cur)
+{
+	/* A counter below the last sample means the GMU restarted it */
+	if (cur >= a6xx_gpu->ifpc_counter_last)
+		a6xx_gpu->ifpc_count += cur - a6xx_gpu->ifpc_counter_last;
+	else
+		a6xx_gpu->ifpc_count += cur;
+
+	a6xx_gpu->ifpc_counter_last = cur;
+}
+
+#if defined(CONFIG_DEBUG_FS)
+static void a6xx_debugfs_init(struct msm_gpu *gpu, struct drm_minor *minor)
+{
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
+
+	if (!minor)
+		return;
+
+	if (!(adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC))
+		return;
+
+	debugfs_create_u32("ifpc_count", 0444, minor->debugfs_root,
+			   &a6xx_gpu->ifpc_count);
+}
+#endif
+
 static u64 a6xx_gpu_busy(struct msm_gpu *gpu, unsigned long *out_sample_rate)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
@@ -2409,6 +2445,11 @@ static u64 a6xx_gpu_busy(struct msm_gpu *gpu, unsigned long *out_sample_rate)
 			REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_0_L,
 			REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_0_H);
 
+	if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC)
+		a6xx_ifpc_count_update(a6xx_gpu,
+			gmu_read(&a6xx_gpu->gmu,
+				 REG_A6XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_4_L));
+
 	return busy_cycles;
 }
 
@@ -2869,6 +2910,9 @@ const struct adreno_gpu_funcs a6xx_gpu_funcs = {
 #if defined(CONFIG_DRM_MSM_GPU_STATE)
 		.gpu_state_get = a6xx_gpu_state_get,
 		.gpu_state_put = a6xx_gpu_state_put,
+#endif
+#if defined(CONFIG_DEBUG_FS)
+		.debugfs_init = a6xx_debugfs_init,
 #endif
 		.create_vm = a6xx_create_vm,
 		.create_private_vm = a6xx_create_private_vm,
@@ -2940,6 +2984,9 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs = {
 #if defined(CONFIG_DRM_MSM_GPU_STATE)
 		.gpu_state_get = a6xx_gpu_state_get,
 		.gpu_state_put = a6xx_gpu_state_put,
+#endif
+#if defined(CONFIG_DEBUG_FS)
+		.debugfs_init = a6xx_debugfs_init,
 #endif
 		.create_vm = a6xx_create_vm,
 		.create_private_vm = a6xx_create_private_vm,
@@ -2979,6 +3026,9 @@ const struct adreno_gpu_funcs a8xx_gpu_funcs = {
 #if defined(CONFIG_DRM_MSM_GPU_STATE)
 		.gpu_state_get = a8xx_gpu_state_get,
 		.gpu_state_put = a8xx_gpu_state_put,
+#endif
+#if defined(CONFIG_DEBUG_FS)
+		.debugfs_init = a6xx_debugfs_init,
 #endif
 		.create_vm = a6xx_create_vm,
 		.create_private_vm = a6xx_create_private_vm,
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
index 703120f49db5..c1c2ef72db22 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.h
@@ -140,6 +140,10 @@ struct a6xx_gpu {
 	spinlock_t aperture_lock;
 
 	u32 slice_mask;
+
+	/* Total GMU IFPC entries, accumulated from the XOCLK_4 counter */
+	u32 ifpc_count;
+	u32 ifpc_counter_last;
 };
 
 #define to_a6xx_gpu(x) container_of(x, struct a6xx_gpu, base)
@@ -255,6 +259,8 @@ struct a7xx_cp_smmu_info {
 #define A6XX_PROTECT_RDONLY(_reg, _len) \
 	((((_len) & 0x1FFF) << 18) | ((_reg) & 0x3FFFF))
 
+void a6xx_ifpc_count_update(struct a6xx_gpu *a6xx_gpu, u32 cur);
+
 extern const struct adreno_gpu_funcs a6xx_gpu_funcs;
 extern const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs;
 extern const struct adreno_gpu_funcs a7xx_gpu_funcs;
diff --git a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
index 5ae4bb4dff21..68d3c76516c2 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_gpu.c
@@ -683,6 +683,10 @@ static int hw_init(struct msm_gpu *gpu)
 	gmu_write(&a6xx_gpu->gmu, REG_A8XX_GMU_CX_GMU_POWER_COUNTER_SELECT_XOCLK_1,
 		  FIELD_PREP(GENMASK(7, 0), 0x4));
 
+	if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC)
+		a6xx_gpu->ifpc_counter_last =
+			gmu_read(gmu, REG_A8XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_4_L);
+
 	/* Select CP0 to always count cycles */
 	gpu_write(gpu, REG_A8XX_CP_PERFCTR_CP_SEL(0), 1);
 
@@ -1376,6 +1380,11 @@ u64 a8xx_gpu_busy(struct msm_gpu *gpu, unsigned long *out_sample_rate)
 			REG_A8XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_0_L,
 			REG_A8XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_0_H);
 
+	if (adreno_gpu->info->quirks & ADRENO_QUIRK_IFPC)
+		a6xx_ifpc_count_update(a6xx_gpu,
+			gmu_read(&a6xx_gpu->gmu,
+				 REG_A8XX_GMU_CX_GMU_POWER_COUNTER_XOCLK_4_L));
+
 	return busy_cycles;
 }
 

-- 
2.56.1

