Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5704C606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOSK2z7j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8B2F89190;
	Sat, 26 Dec 2026 18:03:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCDBC89190;
 Sat, 26 Dec 2026 18:02:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6EEDC43CA3;
 Sat, 26 Dec 2026 18:02:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798308178;
 b=LiymFbtopacjgw9mT4kotALIj1a38PRq4EUGeZfh1UZ+iB7B4Bhbnsp8ihkF4wbS5OnB
 aV8sLHvL01tQsxYE5l886plMhRbwuNIjucRHCdj0XT6nl05j2mWf0uFstTRDUHT9GKJe1
 k989ALai9lO4yKTeobdyWrnOuTEGBdgEhMHXHCSU7DEZ09KOKIfo+OW0CpTol4A5OGN0S
 BcEediy18bKberlBAkGahohhws2dp/qatVNY7Trh4TfY9VNYf6ZC+VmAPB/33kF55D3nl
 RWT/oH9kJxcN8KA6CK+fiIv5Z5RCHFd9rDNn/5X1nQcYMAiEIy2vCtub30Zv7nyOO2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798308178;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Zq5eNwwPZHd39Y7HfaSeojKPGOyY0g+H1Luov+ETl48=;
 b=W926y2IiB/p3c5oLZcwusHSZGX3imywKhGVGWskQzaktN45wPjmfBw0YzLEyrlWmEUqx
 iME4+6+ckED4ofsoilBhYFCOz0h1do5ZIZf06Q/dwTUJZo/mdyXAJBH5xzI+Mpxq4MTmF
 w3+oZg0szhC/oi+o00qgCQDcT5O21BhGJyfFqTjaHhPj3cgXt/mqYU0ywtSzmBmEqeomK
 oZi+5ng1L4q6eEKW26u+gpdlwN4cWcSDVxlueix2Vw1NjDubdcI2yJrYIt6T9FYP9UraB
 SnNO3nF76dArLVcoWV8+tpP1lGSUYfRw8Udl+gcE2TRZS39Xy4Fu5i1u7SM7u0wLNig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BA0DA1F000D9;
 Sat, 26 Dec 2026 18:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798308178;
 bh=Zq5eNwwPZHd39Y7HfaSeojKPGOyY0g+H1Luov+ETl48=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=OOSK2z7jQvBslsPcaAhaB+gGvOYUThQstjhKX33KmUk4tzbEIdZcSQndPVNvMDGpa
 6UIbhO7pP6ZJelWluNDbl0U0/G7IGF14uRziS9HGaAikugZOVcfsmOaABweJwR7UY3
 OeVrexTN3PMwx5r7qJignTCPOVvE0eYrSEJZfRcCPSgKVLFwJVxA+GUrocpgmq9hXQ
 hltY20SpxOQ4woCIFBxcI0OWalWQ94HatDTPpnUkqKiuyTFItdlCd+85Nc4gXKVQZC
 4qHnKfRrkgOrnQtHrW94euyRNDnwP2NCMziCRGsqK0snwUwjywk1Iauw7RZ8+4Dz2T
 jeZuY5KLqTI4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1A58957D9F;
 Sat, 26 Dec 2026 18:02:57 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:02:52 +0800
Subject: [PATCH] drm/msm/a2xx: Guard GPUMMU invalidation with runtime PM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-lumia-04-a2xx-gpummu-pm-v1-1-8e2fd45178f5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEsBMGsC/yXMwQrCMAyA4VcZORtosqHgq4iHrIszYmdprRTG3
 n1Vj9/h/1fImkwznLsVkn4s22tpoEMH/i7LrGhTM7DjI7E74bMEE3QDCteKcywhFIwBSYjY95P
 0MkKrY9Kb1d/5cv07l/Gh/v3dwbbtrrWnGHsAAAA=
X-Change-ID: 20261207-lumia-04-a2xx-gpummu-pm-1a112c3da3ab
To: Dmitry Baryshkov <lumag@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Simona Vetter <simona@ffwll.ch>, 
 David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jessica Zhang <jesszhan0024@gmail.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 Sean Paul <sean@poorly.run>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308174; l=3327;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=Z1JAsB5LRbT1iALvP02n8weiYy1bxnOPkMLu3JR8mPs=;
 b=MuLRzM5ztXIzhnVtND1mr0hj81aj06WEI48AjYwfmm4XfctljvipRqgDx4OdgNwvjeZQWYU8E
 caJilkH/DpOBQ+LtV2+lXe8xBOhVKvDVZJlikQRw9Uu2LulQmlvvio7
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: 0x200kb@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Kong <0x200kb@gmail.com>

a2xx_gpummu_map() and a2xx_gpummu_unmap() write REG_A2XX_MH_MMU_INVALIDATE
unconditionally. When GEM buffers are mapped or unmapped before
a2xx_hw_init() runs or while the GPU is runtime suspended, the GPU clocks
are off and the unclocked AHB register write triggers a bus abort.

Guard the TLB invalidation with pm_runtime_get_if_in_use(). If the GPU is
not active, skipping the register write is safe because a2xx_hw_init()
unconditionally invalidates the entire MMU on resume.

Tested on Nokia Lumia 1020 (MSM8960v3 / Adreno 225, chip_id 0x02020506)
running Sway (WLR_RENDERER=gles2), es2gears_wayland, and mpv --vo=gpu.

Fixes: c2052a4e5c99 ("drm/msm: implement a2xx mmu")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with investigating the
Adreno 225 bring-up and drafting this patch; the fix was verified on real
MSM8960v3 / Adreno 225 hardware (Nokia Lumia 1020 RM-875) running Linux
6.12 and rebased onto linux-next (next-20261221).
---
 drivers/gpu/drm/msm/adreno/a2xx_gpummu.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c b/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c
index e2225c5ba..185af74a7 100644
--- a/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c
+++ b/drivers/gpu/drm/msm/adreno/a2xx_gpummu.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2018 The Linux Foundation. All rights reserved. */
 
 #include <linux/dma-mapping.h>
+#include <linux/pm_runtime.h>
 
 #include "msm_drv.h"
 #include "msm_mmu.h"
@@ -28,6 +29,23 @@ static void a2xx_gpummu_detach(struct msm_mmu *mmu)
 {
 }
 
+static void a2xx_gpummu_invalidate(struct a2xx_gpummu *gpummu)
+{
+	struct device *dev = &gpummu->gpu->pdev->dev;
+
+	/*
+	 * Avoid touching GPU AHB registers before hw_init or while runtime
+	 * suspended; a2xx_hw_init() invalidates the entire MMU on resume.
+	 */
+	if (pm_runtime_get_if_in_use(dev) > 0) {
+		gpu_write(gpummu->gpu, REG_A2XX_MH_MMU_INVALIDATE,
+			  A2XX_MH_MMU_INVALIDATE_INVALIDATE_ALL |
+			  A2XX_MH_MMU_INVALIDATE_INVALIDATE_TC);
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+}
+
 static int a2xx_gpummu_map(struct msm_mmu *mmu, uint64_t iova,
 			   struct sg_table *sgt, size_t off, size_t len,
 			   int prot)
@@ -53,9 +71,7 @@ static int a2xx_gpummu_map(struct msm_mmu *mmu, uint64_t iova,
 	}
 
 	/* we can improve by deferring flush for multiple map() */
-	gpu_write(gpummu->gpu, REG_A2XX_MH_MMU_INVALIDATE,
-		A2XX_MH_MMU_INVALIDATE_INVALIDATE_ALL |
-		A2XX_MH_MMU_INVALIDATE_INVALIDATE_TC);
+	a2xx_gpummu_invalidate(gpummu);
 	return 0;
 }
 
@@ -68,9 +84,7 @@ static int a2xx_gpummu_unmap(struct msm_mmu *mmu, uint64_t iova, size_t len)
 	for (i = 0; i < len / GPUMMU_PAGE_SIZE; i++, idx++)
                 gpummu->table[idx] = 0;
 
-	gpu_write(gpummu->gpu, REG_A2XX_MH_MMU_INVALIDATE,
-		A2XX_MH_MMU_INVALIDATE_INVALIDATE_ALL |
-		A2XX_MH_MMU_INVALIDATE_INVALIDATE_TC);
+	a2xx_gpummu_invalidate(gpummu);
 	return 0;
 }
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261207-lumia-04-a2xx-gpummu-pm-1a112c3da3ab

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


