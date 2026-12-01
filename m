Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCCC606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XENhINlQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 200AE10F9B3;
	Tue,  1 Dec 2026 15:08:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DCEB10F9CD
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796137726; x=1827673726;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RIOAe3w0rygbJzxKiNzTIT9UpOS2o9ENoBQs/jLQ200=;
 b=XENhINlQ+5YPsF3/i9YCDMX5BrZFR/MzduFb10vYj9PBW15ZfdNA1sNt
 H92r3kPhQiStFu2rU4mJBWFuJHJgjn/OpUKmcnGCJHm5wl/RHgYBAOYRj
 XCfn5XZL7W7emq2ohBj4BYD2o3/m3t6kgwnrCUmjQ9Gn3od/Kjf7cy7eH
 XV7XNF7Q1CeNTra822kw7mxxvYcr/8Q4DVtwVUUvUzjdCCLN1Jj8RENVQ
 negSqEqD/0C13BIVatZmnL0zzN0v/XqXnk/C6yqY4RB/rhwaDYXCalh3H
 e02INw2YL92PJ3nLrEfT9I7PnxkZB27yF+Gsy04VMXt7/rvs+A3/nXuf3 g==;
X-CSE-ConnectionGUID: X+HhHMVFQX+y38cVCyY/RQ==
X-CSE-MsgGUID: byNEycL+QZm/uhJIKpk3Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4928244"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4928244"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:08:45 -0800
X-CSE-ConnectionGUID: Yxwy1wb2QeuHcIKxYqMHLg==
X-CSE-MsgGUID: lP6cyAQ1TNWpOVxSGkefYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13078291"
Received: from try2-8594.igk.intel.com ([10.91.220.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:08:44 -0800
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
To: dri-devel@lists.freedesktop.org
Cc: oded.gabbay@gmail.com, jeff.hugo@oss.qualcomm.com,
 karol.wachowski@linux.intel.com, lizhi.hou@amd.com,
 andrzej.kacprowski@linux.intel.com, dawid.osuchowski@linux.intel.com,
 Jozef Wludzik <jozef.wludzik@linux.intel.com>
Subject: [PATCH 1/3] accel/ivpu: Avoid taking the context lock when unmapping
 pages
Date: Tue,  1 Dec 2026 16:01:48 +0100
Message-ID: <20261201150150.653061-2-dawid.osuchowski@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
References: <20261201150150.653061-1-dawid.osuchowski@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-31
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jozef Wludzik <jozef.wludzik@linux.intel.com>

Unmapping a BO only invalidates leaf PTEs in its reserved VA range. The
caller serializes access to that range and keeps the context and VA node
alive until unmapping completes. Intermediate page tables remain
allocated until context teardown.

Remove the context mutex from scatter-gather unmapping and use
WRITE_ONCE() for leaf PTE invalidation. Keep the write barrier and TLB
invalidation, as well as the existing locking for mapping, page-table
allocation and drm_mm updates.

Signed-off-by: Jozef Wludzik <jozef.wludzik@linux.intel.com>
Signed-off-by: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
---
 drivers/accel/ivpu/ivpu_mmu_context.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_mmu_context.c b/drivers/accel/ivpu/ivpu_mmu_context.c
index bb3ca81838e3..6429cddf968f 100644
--- a/drivers/accel/ivpu/ivpu_mmu_context.c
+++ b/drivers/accel/ivpu/ivpu_mmu_context.c
@@ -303,7 +303,8 @@ static void ivpu_mmu_context_unmap_page(struct ivpu_mmu_context *ctx, u64 vpu_ad
 	int pte_idx = FIELD_GET(IVPU_MMU_PTE_INDEX_MASK, vpu_addr);
 
 	/* Update PTE with dummy physical address and clear flags */
-	ctx->pgtable.pte_ptrs[pgd_idx][pud_idx][pmd_idx][pte_idx] = IVPU_MMU_ENTRY_INVALID;
+	WRITE_ONCE(ctx->pgtable.pte_ptrs[pgd_idx][pud_idx][pmd_idx][pte_idx],
+		   IVPU_MMU_ENTRY_INVALID);
 }
 
 static int
@@ -523,8 +524,6 @@ ivpu_mmu_context_unmap_sgt(struct ivpu_device *vdev, struct ivpu_mmu_context *ct
 	if (drm_WARN_ON(&vdev->drm, !ctx))
 		return;
 
-	mutex_lock(&ctx->lock);
-
 	for_each_sgtable_dma_sg(sgt, sg, i) {
 		dma_addr_t dma_addr = sg_dma_address(sg) - sg->offset;
 		size_t size = sg_dma_len(sg) + sg->offset;
@@ -539,8 +538,6 @@ ivpu_mmu_context_unmap_sgt(struct ivpu_device *vdev, struct ivpu_mmu_context *ct
 	/* Ensure page table modifications are flushed from wc buffers to memory */
 	wmb();
 
-	mutex_unlock(&ctx->lock);
-
 	ret = ivpu_mmu_invalidate_tlb(vdev, ctx->id);
 	if (ret)
 		ivpu_warn_ratelimited(vdev, "Failed to invalidate TLB for ctx %u: %d\n",
-- 
2.43.0

