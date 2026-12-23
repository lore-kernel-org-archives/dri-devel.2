Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3796606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PQDAI5zW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F336410EB0A;
	Wed, 23 Dec 2026 02:07:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1B0510EA50;
 Wed, 23 Dec 2026 02:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797991660; x=1829527660;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=uCx8hw0k9pMlPDR5qEpV+i8XZNmqX43eM/ArdTwGDLA=;
 b=PQDAI5zWIH001KuZw+ZUVpuq4IO/Fh8ig2XGKJECvKpYLgFdJPm/X6+6
 QZcEdDq4OtHI+IcznNt2+RG3WqXH5hQxeeE9UDsO33z2NMINrR70/QV4n
 lLvYimlG7CyAVNTP6obU2kpGO1QVRbnU3IrogASlfYOr8llOLViZy0MGi
 DZIxPOrAEPBNrEYdu/XbMVe7gP6LQVLgHpr/5chtYl0Ia+j/7YrE3OStL
 PSnmBwNPiUoxnyq7HQIGZEKkVObfuhNP40lxN7TW4yrsGUS9IluHBJb+U
 kE8AWrhauMJMymSOnxTOiyLffYzfEGQtc7mlPF75VTYCnYHVVrvjCcFsU Q==;
X-CSE-ConnectionGUID: 16Mk5rqQTV2FW1WRvUv+XA==
X-CSE-MsgGUID: BOR94a7HTI68StFCjJgetw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7022521"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7022521"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 18:07:40 -0800
X-CSE-ConnectionGUID: K/DVxfSKQ5m5rwCgjR+tBg==
X-CSE-MsgGUID: azjERRa3S2ur9jlRbJJjRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19890591"
Received: from emr-371.sh.intel.com ([10.112.106.129])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 18:07:37 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 rodrigo.vivi@intel.com, airlied@gmail.com, simona@ffwll.ch,
 arvind.yadav@intel.com, himal.prasad.ghimiray@intel.com,
 Baoli Zhang <baoli.zhang@linux.intel.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/xe: Fix NULL sg table dereference when binding a
 DONTNEED VMA
Date: Wed, 23 Dec 2026 10:07:23 +0800
Message-ID: <20261223020724.3967107-2-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
References: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Syzkaller hit a WARNING and then a NULL pointer dereference in
xe_pt_stage_bind() on Nova Lake. To reproduce it, bind a system memory
BO, run the shrinker with "echo 2 > /proc/sys/vm/drop_caches", madvise
the range DONTNEED, and then unbind part of it:

  WARNING: drivers/gpu/drm/xe/xe_res_cursor.h:219 at xe_pt_stage_bind+0x1d31/0x20e0 [xe]
  ...
  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:xe_pt_stage_bind+0x1b0d/0x20e0 [xe]
  Call Trace:
   bind_op_prepare+0x345/0xae0 [xe]
   op_prepare+0x941/0xab0 [xe]
   xe_pt_update_ops_prepare+0x3ab/0x650 [xe]
   ops_execute.part.0+0x2cf/0x1cc0 [xe]
   ops_execute+0x2f0/0x470 [xe]
   vm_bind_ioctl_ops_execute+0x39a/0x770 [xe]
   xe_vm_bind_ioctl+0x1ebc/0x2460 [xe]

The shrinker moves the BO from XE_PL_TT to XE_PL_SYSTEM and unmaps its
sg table. The partial unbind is a remap, and the new prev and next VMAs
keep the DONTNEED attribute. Since commit 23fb2ea56cb4f
("drm/xe/madvise: Track purgeability with BO-local counters"),
vma_lock_and_validate() skips validation for a VMA that isn't WILLNEED,
so the BO is still in XE_PL_SYSTEM when the remnants are bound.
xe_pt_stage_bind() only special-cases purged BOs, so it passes the NULL
sg table to xe_res_first_sg().

The check is on the VMA attribute, not on the BO, so this also happens
when another VMA keeps the BO WILLNEED.

Fix it by binding a BO in XE_PL_SYSTEM the same way as a purged one:
clear the PTEs, or use scratch PTEs on a scratch VM. Add
xe_bo_is_no_dma() for this and use it in place of the purged checks in
xe_pt.c and xelp_pte_encode_vma(). A bind only sees a BO in
XE_PL_SYSTEM if it skipped validation, and the move there marked the BO
evicted, so these VMAs get rebound to real pages once the BO is
validated again. A DONTNEED BO that is still in XE_PL_TT keeps its
mapping.

Fixes: 23fb2ea56cb4f ("drm/xe/madvise: Track purgeability with BO-local counters")
Cc: stable@vger.kernel.org # v7.2+
Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_bo.h | 17 +++++++++++++++++
 drivers/gpu/drm/xe/xe_pt.c | 16 ++++++++--------
 drivers/gpu/drm/xe/xe_vm.c |  5 +++--
 3 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 05144fa9d8b35..0cbb23c1cfaf4 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -660,4 +660,21 @@ static inline bool xe_bo_is_mem_type(struct xe_bo *bo, u32 mem_type)
 	xe_bo_assert_held(bo);
 	return bo->ttm.resource->mem_type == mem_type;
 }
+
+/**
+ * xe_bo_is_no_dma() - Whether the bo has no pages to map into a VM
+ * @bo: The bo to check, may be NULL.
+ *
+ * A purged bo has no backing store. A bo in XE_PL_SYSTEM has no sg table:
+ * binding a VMA that isn't WILLNEED, such as a remap remnant of a DONTNEED
+ * VMA, or faulting it in on a scratch VM doesn't validate the bo, so it may
+ * still be where the shrinker or an eviction left it.
+ *
+ * Context: Caller must hold the bo's dma-resv lock
+ * Return: true if @bo is non-NULL and has no pages to map, false otherwise.
+ */
+static inline bool xe_bo_is_no_dma(struct xe_bo *bo)
+{
+	return bo && (xe_bo_is_purged(bo) || xe_bo_is_mem_type(bo, XE_PL_SYSTEM));
+}
 #endif
diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 76066cb22fc8b..8dd3d306ba764 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -458,8 +458,8 @@ static bool xe_pt_hugepte_possible(u64 addr, u64 next, unsigned int level,
 	if (!xe_pt_covers(addr, next, level, &xe_walk->base))
 		return false;
 
-	/* null VMA's and purged BO's do not have dma addresses */
-	if (xe_vma_is_null(xe_walk->vma) || (bo && xe_bo_is_purged(bo)))
+	/* null VMA's and BO's without pages do not have dma addresses */
+	if (xe_vma_is_null(xe_walk->vma) || xe_bo_is_no_dma(bo))
 		return true;
 
 	/* if we are clearing page table, no dma addresses*/
@@ -493,8 +493,8 @@ xe_pt_scan_64K(u64 addr, u64 next, struct xe_pt_stage_bind_walk *xe_walk)
 	if (next > xe_walk->l0_end_addr)
 		return false;
 
-	/* null VMA's and purged BO's do not have dma addresses */
-	if (xe_vma_is_null(xe_walk->vma) || (bo && xe_bo_is_purged(bo)))
+	/* null VMA's and BO's without pages do not have dma addresses */
+	if (xe_vma_is_null(xe_walk->vma) || xe_bo_is_no_dma(bo))
 		return true;
 
 	xe_res_next(&curs, addr - xe_walk->va_curs_start);
@@ -594,7 +594,7 @@ xe_pt_stage_bind_entry(struct xe_ptw *parent, pgoff_t offset,
 		struct xe_res_cursor *curs = xe_walk->curs;
 		struct xe_bo *bo = xe_vma_bo(xe_walk->vma);
 		bool is_null_or_purged = xe_vma_is_null(xe_walk->vma) ||
-					 (bo && xe_bo_is_purged(bo));
+					 xe_bo_is_no_dma(bo);
 		bool is_vram = is_null_or_purged ? false : xe_res_is_vram(curs);
 
 		XE_WARN_ON(xe_walk->va_curs_start != addr);
@@ -603,7 +603,7 @@ xe_pt_stage_bind_entry(struct xe_ptw *parent, pgoff_t offset,
 			pte = 0;
 		} else {
 			/*
-			 * For purged BOs, treat like null VMAs - pass address 0.
+			 * For BOs without pages, treat like null VMAs - pass address 0.
 			 * The pte_encode_vma will set XE_PTE_NULL flag for scratch mapping.
 			 */
 			pte = vm->pt_ops->pte_encode_vma(is_null_or_purged ? 0 :
@@ -811,14 +811,14 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 	bool is_purged = false;
 
 	/*
-	 * Check if BO is purged:
+	 * Check if BO is purged or has no pages (xe_bo_is_no_dma()):
 	 * - Scratch VMs: Use scratch PTEs (XE_PTE_NULL) for safe zero reads
 	 * - Non-scratch VMs: Clear PTEs to zero (non-present) to avoid mapping to phys addr 0
 	 *
 	 * For non-scratch VMs, we force clear_pt=true so leaf PTEs become completely
 	 * zero instead of creating a PRESENT mapping to physical address 0.
 	 */
-	if (bo && xe_bo_is_purged(bo)) {
+	if (xe_bo_is_no_dma(bo)) {
 		is_purged = true;
 
 		/*
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index f76bc457f1389..164952452dd0a 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1607,11 +1607,12 @@ static u64 xelp_pte_encode_vma(u64 pte, struct xe_vma *vma,
 
 	/*
 	 * NULL PTEs redirect to scratch page (return zeros on read).
-	 * Set for: 1) explicit null VMAs, 2) purged BOs on scratch VMs.
+	 * Set for: 1) explicit null VMAs, 2) BOs without pages (purged, or
+	 * in system memory, see xe_bo_is_no_dma()) on scratch VMs.
 	 * Never set NULL flag without scratch page - causes undefined behavior.
 	 */
 	if (unlikely(xe_vma_is_null(vma) ||
-		     (bo && xe_bo_is_purged(bo) && xe_vm_has_scratch(vm))))
+		     (xe_bo_is_no_dma(bo) && xe_vm_has_scratch(vm))))
 		pte |= XE_PTE_NULL;
 
 	return pte;
-- 
2.43.0

