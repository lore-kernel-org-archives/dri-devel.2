Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4991F606A334
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KAPC2PYG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B12C910F037;
	Mon,  7 Dec 2026 07:52:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20B7410F01F;
 Mon,  7 Dec 2026 07:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796629917; x=1828165917;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hW6v3Wo+LSTLnazPXCc8acl9D51wTVmnMzUP0q3qJUU=;
 b=KAPC2PYG4n6EHSszQeqzTyvS+V/7tkP9xHcpYhiN8juFP12hYCo9lZ+L
 CNDR4pPE4hChyUzPJmOXzZlfvacp4uBpahlxfQgzKuJ9XXW+MmzNTau4z
 zNwe+XfupQ/iTpg5q5uomYAd1tOBSDQniNCt4gVBpKKj/2KtdRTfdC9sE
 CGLLxvIyb9zVDvzXGsJDytYfTjctCPF9jBSmmJSz0IiwhjcSE36hUPOhz
 daNbrJkf7Ez6wfcqgHlqE5WelAsOEV3lZrG4Xd0IZL6BFurg8xd13N1Uk
 CI+1IDwhECqYeV/0O8EZPt/kM3Z0VjaZVPZR6sw9wp2WqrVsw6HCqMQL2 A==;
X-CSE-ConnectionGUID: XbDZmZhRTNyIG5zB0pjwfQ==
X-CSE-MsgGUID: WRaZJ5fXSvWaXUfrN9Yekw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5471319"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5471319"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:51:56 -0800
X-CSE-ConnectionGUID: /wslyLBJTLyrvb80EY/jMg==
X-CSE-MsgGUID: 8NyPoZQLSWq91NiqutRhYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14897784"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:51:53 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v3 1/2] drm/xe: Handle invalidated DMA storage during
 page-table staging
Date: Mon,  7 Dec 2026 13:21:40 +0530
Message-ID: <20261207075141.2437394-2-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207075141.2437394-1-arvind.yadav@intel.com>
References: <20261207075141.2437394-1-arvind.yadav@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clearing inline DMA storage during unmap can race with
xe_pt_stage_bind(). The userptr path reads it without notifier_lock,
and the SVM path keeps a pointer after releasing the lock.

Protect the userptr lookup with notifier_lock and copy inline entries
for both paths. Use the copy throughout page-table staging.

If userptr pages are invalid, return -EAGAIN in fault mode. For other
VMs, stage cleared PTEs so exec or the rebind worker can repin and
rebind the pages before execution.

bind_op_commit() normally clears tile_invalidated for a bind. When
staging cleared PTEs, this would make xe_vm_has_valid_gpu_mapping()
report a valid mapping. Track the staging result and update
tile_invalidated after commit, preserving operation order.

This prepares Xe for clearing inline DMA storage during unmap.

v2:
 - Add a preparatory Xe patch to protect DMA lookup and snapshot
   inline entries for userptr and SVM binds.

v3: (Sashiko)
 - Skip the second operation scan unless a userptr bind staged cleared
   PTEs.
 - Keep pt_op->vma clearing in the original commit loop for the common
   case.
 - Reset the per-tile tracking flag on each preparation attempt.

Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_pt.c       | 93 ++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_pt_types.h |  4 ++
 2 files changed, 87 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 0e0bf428df0f..2a2429c63baf 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -770,6 +770,7 @@ static u32 xe_pt_target_leaf_level_from_bo(struct xe_device *xe,
  * the main tree at commit time.
  * @num_entries: On output contains the number of @entries used.
  * @clear_pt: Clear the page table entries.
+ * @pt_cleared: Whether the staged page table entries were cleared.
  *
  * This function builds a disconnected page-table tree for a given address
  * range. The tree is connected to the main vm tree for the gpu using
@@ -784,11 +785,12 @@ static int
 xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 		 struct xe_svm_range *range,
 		 struct xe_vm_pgtable_update *entries,
-		 u32 *num_entries, bool clear_pt)
+		 u32 *num_entries, bool clear_pt, bool *pt_cleared)
 {
 	struct xe_device *xe = tile_to_xe(tile);
 	struct xe_bo *bo = xe_vma_bo(vma);
 	struct xe_res_cursor curs = {};
+	struct drm_pagemap_addr inline_addr;
 	struct xe_vm *vm = xe_vma_vm(vma);
 	struct xe_pt_stage_bind_walk xe_walk = {
 		.base = {
@@ -839,9 +841,14 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 		}
 		if (xe_svm_range_has_dma_mapping(range)) {
 			const struct drm_pagemap_addr *addr;
-			bool contiguous;
+			bool contiguous = false;
 
 			addr = xe_svm_range_first_dma(range, &contiguous);
+			/* Keep inline storage stable after dropping the notifier lock. */
+			if (contiguous) {
+				inline_addr = *addr;
+				addr = &inline_addr;
+			}
 			xe_res_first_dma(addr, 0, xe_svm_range_size(range),
 					 contiguous, &curs);
 			xe_svm_range_debug(range, "BIND PREPARE - MIXED");
@@ -876,13 +883,38 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 
 	if (!xe_vma_is_null(vma) && !range && !is_purged) {
 		if (xe_vma_is_userptr(vma)) {
+			struct xe_userptr_vma *uvma = to_userptr_vma(vma);
 			const struct drm_pagemap_addr *addr;
-			bool contiguous;
+			bool contiguous = false;
 
-			addr = drm_gpusvm_pages_first_dma(&to_userptr_vma(vma)->userptr.pages,
-							  &contiguous);
+			xe_svm_notifier_lock(vm);
+			if (xe_vma_userptr_check_repin(uvma))
+				addr = NULL;
+			else
+				addr = drm_gpusvm_pages_first_dma(&uvma->userptr.pages,
+								  &contiguous);
+			if (!addr) {
+				xe_svm_notifier_unlock(vm);
+				if (xe_vm_in_fault_mode(vm))
+					return -EAGAIN;
+
+				/* Exec or the rebind worker will repin invalidated userptrs. */
+				xe_walk.clear_pt = true;
+				curs.size = xe_vma_size(vma);
+				goto walk_pt;
+			}
+			if (contiguous) {
+				inline_addr = *addr;
+				addr = &inline_addr;
+			}
 			xe_res_first_dma(addr, 0, xe_vma_size(vma), contiguous,
 					 &curs);
+			/*
+			 * The snapshot protects cursor storage, not the DMA mapping.
+			 * Fault-mode binds recheck validity at pre-commit. Other VMs
+			 * repin and rebind invalidated userptrs before execution.
+			 */
+			xe_svm_notifier_unlock(vm);
 		} else if (xe_bo_is_vram(bo) || xe_bo_is_stolen(bo))
 			xe_res_first(bo->ttm.resource, xe_vma_bo_offset(vma),
 				     xe_vma_size(vma), &curs);
@@ -900,6 +932,7 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 			       &xe_walk.base);
 
 	*num_entries = xe_walk.wupd.num_used_entries;
+	*pt_cleared = xe_walk.clear_pt;
 	return ret;
 }
 
@@ -1291,13 +1324,14 @@ static int
 xe_pt_prepare_bind(struct xe_tile *tile, struct xe_vma *vma,
 		   struct xe_svm_range *range,
 		   struct xe_vm_pgtable_update *entries,
-		   u32 *num_entries, bool invalidate_on_bind)
+		   u32 *num_entries, bool invalidate_on_bind, bool *pt_cleared)
 {
 	int err;
 
 	*num_entries = 0;
+	*pt_cleared = false;
 	err = xe_pt_stage_bind(tile, vma, range, entries, num_entries,
-			       invalidate_on_bind);
+			       invalidate_on_bind, pt_cleared);
 	if (!err)
 		xe_tile_assert(tile, *num_entries);
 
@@ -2166,7 +2200,8 @@ static int bind_op_prepare(struct xe_vm *vm, struct xe_tile *tile,
 		return err;
 
 	err = xe_pt_prepare_bind(tile, vma, NULL, pt_op->entries,
-				 &pt_op->num_entries, invalidate_on_bind);
+				 &pt_op->num_entries, invalidate_on_bind,
+				 &pt_op->pt_cleared);
 	if (!err) {
 		xe_tile_assert(tile, pt_op->num_entries <=
 			       ARRAY_SIZE(pt_op->entries));
@@ -2178,6 +2213,8 @@ static int bind_op_prepare(struct xe_vm *vm, struct xe_tile *tile,
 						 xe_vma_end(vma));
 		incr_current_op(pt_update_ops);
 		pt_update_ops->needs_svm_lock |= xe_vma_is_userptr(vma);
+		pt_update_ops->has_cleared_userptr |=
+			xe_vma_is_userptr(vma) && pt_op->pt_cleared;
 
 		/*
 		 * If rebind, we have to invalidate TLB on !LR vms to invalidate
@@ -2234,7 +2271,7 @@ static int bind_range_prepare(struct xe_vm *vm, struct xe_tile *tile,
 	pt_op->rebind = BIT(tile->id) & range->tile_present;
 
 	err = xe_pt_prepare_bind(tile, vma, range, pt_op->entries,
-				 &pt_op->num_entries, false);
+				 &pt_op->num_entries, false, &pt_op->pt_cleared);
 	if (!err) {
 		xe_tile_assert(tile, pt_op->num_entries <=
 			       ARRAY_SIZE(pt_op->entries));
@@ -2482,6 +2519,7 @@ xe_pt_update_ops_init(struct xe_vm_pgtable_update_ops *pt_update_ops)
 	pt_update_ops->last = 0x0ull;
 	pt_update_ops->needs_svm_lock = false;
 	pt_update_ops->needs_invalidation = false;
+	pt_update_ops->has_cleared_userptr = false;
 	xe_page_reclaim_list_init(&pt_update_ops->prl);
 }
 
@@ -2869,7 +2907,8 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
 			xe_pt_commit(pt_op->vma, pt_op->entries,
 				     pt_op->num_entries,
 				     &pt_update_ops->pt_job_ops->deferred);
-			pt_op->vma = NULL;	/* skip in xe_pt_update_ops_abort */
+			if (!pt_update_ops->has_cleared_userptr)
+				pt_op->vma = NULL; /* skip in xe_pt_update_ops_abort */
 			tile_mask |= BIT(tile->id);
 		}
 	}
@@ -2905,6 +2944,40 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
 				  tile_mask);
 	}
 
+	/*
+	 * Only batches with cleared userptr PTEs need this pass.
+	 * op_commit() assumes a normal bind installed valid PTEs. Restore the
+	 * actual userptr state from the staged operations, in operation order,
+	 * before releasing the notifier lock. With shared page tables, tile 0
+	 * determines the state for all tiles.
+	 */
+	for_each_tile(tile, xe, j) {
+		struct xe_vm_pgtable_update_ops *pt_update_ops =
+			&vops->pt_update_ops[j];
+		u8 mask = xe->info.has_pt_mirror ? BIT(tile->id) : tile_mask;
+
+		if (pt_mirroring_disabled_for_tile(vm, j) ||
+		    !pt_update_ops->has_cleared_userptr)
+			continue;
+
+		for (i = 0; i < get_current_op(pt_update_ops); ++i) {
+			struct xe_vm_pgtable_update_op *pt_op =
+				to_pt_op(pt_update_ops, i);
+			struct xe_vma *vma = pt_op->vma;
+
+			if (pt_op->bind && xe_vma_is_userptr(vma)) {
+				/* Pairs with READ_ONCE in xe_vm_has_valid_gpu_mapping(). */
+				if (pt_op->pt_cleared)
+					WRITE_ONCE(vma->tile_invalidated,
+						   vma->tile_invalidated | mask);
+				else
+					WRITE_ONCE(vma->tile_invalidated,
+						   vma->tile_invalidated & ~mask);
+			}
+			pt_op->vma = NULL; /* skip in xe_pt_update_ops_abort */
+		}
+	}
+
 	if (needs_svm_lock)
 		xe_pt_svm_userptr_notifier_unlock(vm);
 
diff --git a/drivers/gpu/drm/xe/xe_pt_types.h b/drivers/gpu/drm/xe/xe_pt_types.h
index 0d4bac22ee6c..c78fec6fe669 100644
--- a/drivers/gpu/drm/xe/xe_pt_types.h
+++ b/drivers/gpu/drm/xe/xe_pt_types.h
@@ -95,6 +95,8 @@ struct xe_vm_pgtable_update_op {
 	bool bind;
 	/** @rebind: is a rebind */
 	bool rebind;
+	/** @pt_cleared: bind staged cleared PTEs instead of DMA mappings */
+	bool pt_cleared;
 };
 
 /**
@@ -132,6 +134,8 @@ struct xe_vm_pgtable_update_ops {
 	bool needs_svm_lock;
 	/** @needs_invalidation: Needs invalidation */
 	bool needs_invalidation;
+	/** @has_cleared_userptr: At least one userptr bind staged cleared PTEs */
+	bool has_cleared_userptr;
 };
 
 #endif
-- 
2.43.0

