Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDCD606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g0GnJGYX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81A55112B53;
	Fri,  4 Dec 2026 06:53:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94D26112AC6;
 Fri,  4 Dec 2026 06:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796367213; x=1827903213;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=u/iZoRdtTk5IALIvip1Hfkc/e/IV53oZeA79fZdWefI=;
 b=g0GnJGYXP0s85h8mMIy+oqDJI7Iah2bWILetTyE9pEjrl4ejLKNZQns+
 WYPjeOErlj2JkaU4UDVoSNJI+NyTBuQ2pWI2sTyp8jq/wQJJa7LEHsXAt
 cfraDsfUSk44ii8uMP3GsABptx/qV8WcwCHoaA5yQICzALQTmCxsK7mCu
 vtWQbz7irzyCBMD+kE+wN6uTk76nteje9myH1QS26xqbZoyhgAPiLbcbm
 y213kBXMlhXI5/drbEbMv1j6pD5ayva1LhcLjLpDeryRfBINdwuXqx2/w
 XzkqUZxGlavssVXSrVBbc2Vwjih69EiqGmxyn/hjiIqznSaF4Keti8rGd Q==;
X-CSE-ConnectionGUID: jOksIiJGS9SmzNs18ALzbQ==
X-CSE-MsgGUID: 9caQ6/CmQTe6ezTYXKUtjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5341213"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5341213"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 22:53:32 -0800
X-CSE-ConnectionGUID: BCvoq++tRemwO2czKU1tfA==
X-CSE-MsgGUID: /QjBKFOeQaW+HygwVow0Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13917097"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 22:53:30 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, himal.prasad.ghimiray@intel.com
Subject: [PATCH v2 1/2] drm/xe: Snapshot inline DMA addresses before staging
 page tables
Date: Fri,  4 Dec 2026 12:23:17 +0530
Message-ID: <20261204065318.1785149-2-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204065318.1785149-1-arvind.yadav@intel.com>
References: <20261204065318.1785149-1-arvind.yadav@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

For invalidated userptrs, return -EAGAIN in fault mode. Otherwise,
stage cleared PTEs and keep those tiles marked invalidated at commit
until exec or the rebind worker repins and rebinds them.

This prepares Xe for clearing inline DMA storage during unmap.

v2:
 - Add a preparatory Xe patch to protect DMA lookup and snapshot
   inline entries for userptr and SVM binds.

Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_pt.c       | 82 ++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_pt_types.h |  2 +
 2 files changed, 76 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 0e0bf428df0f..4a6135ab2c8d 100644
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
@@ -842,6 +844,11 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 			bool contiguous;
 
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
 			bool contiguous;
 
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
@@ -2234,7 +2269,7 @@ static int bind_range_prepare(struct xe_vm *vm, struct xe_tile *tile,
 	pt_op->rebind = BIT(tile->id) & range->tile_present;
 
 	err = xe_pt_prepare_bind(tile, vma, range, pt_op->entries,
-				 &pt_op->num_entries, false);
+				 &pt_op->num_entries, false, &pt_op->pt_cleared);
 	if (!err) {
 		xe_tile_assert(tile, pt_op->num_entries <=
 			       ARRAY_SIZE(pt_op->entries));
@@ -2869,7 +2904,6 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
 			xe_pt_commit(pt_op->vma, pt_op->entries,
 				     pt_op->num_entries,
 				     &pt_update_ops->pt_job_ops->deferred);
-			pt_op->vma = NULL;	/* skip in xe_pt_update_ops_abort */
 			tile_mask |= BIT(tile->id);
 		}
 	}
@@ -2905,6 +2939,38 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
 				  tile_mask);
 	}
 
+	/*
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
+		if (pt_mirroring_disabled_for_tile(vm, j))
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
index 0d4bac22ee6c..56f8c2a00762 100644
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
-- 
2.43.0

