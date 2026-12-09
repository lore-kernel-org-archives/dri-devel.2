Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C58F606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bkWGMQRN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B63B112079;
	Wed,  9 Dec 2026 08:38:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA19E10E4EF;
 Wed,  9 Dec 2026 08:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796805499; x=1828341499;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=s43gVCLfGL7h1fLw9v3l/SjviNe62JhsmAxN2YOM5QY=;
 b=bkWGMQRNaJpZZNUM4XpqdOiDHfsf9FL3qYWoen8ZZKBemyQyxvM4X7Sh
 UmREkt8kmPkKP58M81ugZ2Ck0w71SmdVu/wKOwlefUR2NdFIeEr8PHwJq
 2mBCSFpA+Wy+fyqlJp7pDJzOx/ttvPEBZSf9xMSRM7e4NV3nPX/hCUWJ4
 nULskxUVl8+JrLz4IpMOG1fi7ikGRPnTFBRVDE8svOHF4F/uDFZkQB9YN
 eEVHCWrkI8+0y9mys3Jt6rQR6twH5W7sWM2bFsAXRBR4AupGQGRfrWH4E
 M90DQp/13h3XZfsbyHP5+3PpK2xOmym0YV5SfaX9I98e0LuoI3gpo/s2e g==;
X-CSE-ConnectionGUID: GgR2YCC+THuFTsI2hYwbxA==
X-CSE-MsgGUID: BWMQMVEDRdGO6u2tX+/ZMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5786152"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5786152"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:19 -0800
X-CSE-ConnectionGUID: SHJu+UcKSiar5POemhgiGw==
X-CSE-MsgGUID: wudlZid0RkWmkfBkv5SU3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15311167"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:38:17 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: matthew.brost@intel.com, himal.prasad.ghimiray@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v2 2/3] drm/xe/svm: Fix VMA use-after-free during AUTORESET
Date: Wed,  9 Dec 2026 14:07:54 +0530
Message-ID: <20261209083755.3298600-3-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209083755.3298600-1-arvind.yadav@intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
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

Fault service and SVM garbage collection both hold vm->lock for read.
AUTORESET can replace and free a VMA while a fault worker still uses
it, causing a use-after-free in __xe_svm_handle_pagefault().

SVM prefetch can also retain VMA pointers after xe_vm_bind_ioctl()
downgrades vm->lock, allowing GC to replace those VMAs.

Hold VMA references during fault handling and SVM prefetch. Keep the
fault reference until error tracing is complete.

Replace AUTORESET VMAs instead of changing their attributes in place.
Under the GC mutex, check that the fault VMA is still current before
acquiring an SVM range. If it was replaced, look it up again and
repeat the permission and memory placement checks.

The VMA lifetime race was reported as:

  BUG: KASAN: slab-use-after-free in __xe_svm_handle_pagefault+0x297/0x1460 [xe]
  Read of size 8 at addr ffff88813f879b70 by task kworker/u65:3/3115
  Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]

Fixes: 941bcc1a4bbf ("drm/xe: Fine grained page fault locking")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c |  5 +-
 drivers/gpu/drm/xe/xe_svm.c       | 94 +++++++++++++++++--------------
 drivers/gpu/drm/xe/xe_svm.h       |  4 +-
 drivers/gpu/drm/xe/xe_vm.c        | 76 +++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_vm.h        |  2 +
 drivers/gpu/drm/xe/xe_vm_types.h  | 11 +++-
 6 files changed, 139 insertions(+), 53 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index fdc20ddfac27..5597f1ca47b9 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -308,7 +308,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 		goto unlock_vm;
 	}
 
-	vma = xe_vm_find_vma_by_addr(vm, xe_pagefault_addr(pf));
+	vma = xe_vm_get_vma_by_addr(vm, xe_pagefault_addr(pf));
 	if (!vma) {
 		err = -EINVAL;
 		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_NOT_FOUND);
@@ -325,7 +325,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 	atomic = xe_pagefault_access_is_atomic(pf->consumer.access_type);
 
 	if (xe_vma_is_cpu_addr_mirror(vma))
-		err = xe_svm_handle_pagefault(vm, vma, pf, gt,
+		err = xe_svm_handle_pagefault(vm, &vma, pf, gt,
 					      xe_pagefault_addr(pf), atomic);
 	else
 		err = xe_pagefault_handle_vma(gt, vma, pf, atomic);
@@ -336,6 +336,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 					xe_pagefault_addr(pf),
 					xe_pagefault_get_error(pf), err);
 
+	xe_vma_put(vma);
 	up_read(&vm->lock);
 	xe_vm_put(vm);
 
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..ca06c692b922 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -342,20 +342,6 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
 	return 0;
 }
 
-static void xe_vma_set_default_attributes(struct xe_vma *vma)
-{
-	struct xe_vma_mem_attr default_attr = {
-		.preferred_loc.devmem_fd = DRM_XE_PREFERRED_LOC_DEFAULT_DEVICE,
-		.preferred_loc.migration_policy = DRM_XE_MIGRATE_ALL_PAGES,
-		.default_pat_index = vma->attr.default_pat_index,
-		.pat_index = vma->attr.default_pat_index,
-		.atomic_access = DRM_XE_ATOMIC_UNDEFINED,
-		.purgeable_state = XE_MADV_PURGEABLE_WILLNEED,
-	};
-
-	xe_vma_mem_attr_copy(&vma->attr, &default_attr);
-}
-
 static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
 {
 	struct xe_vma *vma;
@@ -379,8 +365,6 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
 	if (has_default_attr) {
 		start = xe_vma_start(vma);
 		end = xe_vma_end(vma);
-	} else if (xe_vma_start(vma) == start && xe_vma_end(vma) == end) {
-		xe_vma_set_default_attributes(vma);
 	}
 
 	xe_vm_find_cpu_addr_mirror_vma_range(vm, &start, &end);
@@ -390,6 +374,7 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
 
 	vm_dbg(&vm->xe->drm, "New VMA start=0x%016llx, vma_end=0x%016llx",  start, end);
 
+	/* Replace the VMA so existing readers keep their original attributes. */
 	err = xe_vm_alloc_cpu_addr_mirror_vma(vm, start, end - start);
 	if (err) {
 		drm_warn(&vm->xe->drm, "New VMA MAP failed: %pe\n", ERR_PTR(err));
@@ -1302,19 +1287,27 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 	if (range) {
 		mutex_unlock(&range->lock);
 		drm_gpusvm_range_put(&range->base);
-	}
+		range = NULL;
 
-	/* Always process UNMAPs first so view SVM ranges is current */
-	err = xe_svm_garbage_collector(vm);
-	if (err) {
-		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
-		return err;
+		/* Retry: process UNMAPs queued since the previous attempt. */
+		err = xe_svm_garbage_collector(vm);
+		if (err && err != -EAGAIN) {
+			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
+			return err;
+		}
+		err = 0;
 	}
 
-	dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
-		xe_vma_resolve_pagemap(vma, tile);
-	ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
-	range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
+	/* Check that GC has not replaced this VMA before acquiring a range. */
+	scoped_guard(mutex, &vm->svm.garbage_collector.lock) {
+		if (xe_vm_find_vma_by_addr(vm, fault_addr) != vma)
+			return -EAGAIN;
+
+		dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
+			xe_vma_resolve_pagemap(vma, tile);
+		ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
+		range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
+	}
 
 	if (IS_ERR(range)) {
 		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND);
@@ -1459,42 +1452,61 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 /**
  * xe_svm_handle_pagefault() - SVM handle page fault
  * @vm: The VM.
- * @vma: The CPU address mirror VMA.
+ * @vmap: Referenced CPU address mirror VMA, replaced on retry.
  * @pf: Pagefault structure
  * @gt: The gt upon the fault occurred.
  * @fault_addr: The GPU fault address.
  * @atomic: The fault atomic access bit.
  *
  * Create GPU bindings for a SVM page fault. Optionally migrate to device
- * memory.
+ * memory. Caller holds vm->lock for read and owns the reference in *@vmap,
+ * which it must drop with xe_vma_put() on return, including on error.
  *
  * Return: 0 on success, negative error code on error.
  */
-int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
+int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
 			    struct xe_pagefault *pf, struct xe_gt *gt,
 			    u64 fault_addr, bool atomic)
 {
+	struct xe_vma *vma;
+	bool lookup_vma = false;
 	int need_vram, ret;
+
 retry:
+	ret = xe_svm_garbage_collector(vm);
+	if (ret && ret != -EAGAIN) {
+		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
+		return ret;
+	}
+
+	/* The inner handler revalidates the VMA before acquiring backing. */
+	if (lookup_vma || ret == -EAGAIN) {
+		vma = xe_vm_get_vma_by_addr(vm, fault_addr);
+		xe_vma_put(*vmap);
+		*vmap = vma;
+	}
+	vma = *vmap;
+	if (!vma) {
+		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
+		return -EINVAL;
+	}
+
+	if (xe_vma_read_only(vma) &&
+	    pf->consumer.access_type != XE_PAGEFAULT_ACCESS_TYPE_READ) {
+		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_READ_ONLY_VIOLATION);
+		return -EPERM;
+	}
+
 	need_vram = xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
 	if (need_vram < 0) {
 		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK);
 		return need_vram;
 	}
 
-	ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr,
-					 need_vram ? true : false);
+	ret = __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr, !!need_vram);
 	if (ret == -EAGAIN) {
-		/*
-		 * Retry once on -EAGAIN to re-lookup the VMA, as the original VMA
-		 * may have been split by xe_svm_range_set_default_attr.
-		 */
-		vma = xe_vm_find_vma_by_addr(vm, fault_addr);
-		if (!vma) {
-			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
-			return -EINVAL;
-		}
-
+		/* Look up the replacement VMA and retry with its attributes. */
+		lookup_vma = true;
 		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
 		goto retry;
 	}
diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
index ffc1cc808102..07b9e44309b9 100644
--- a/drivers/gpu/drm/xe/xe_svm.h
+++ b/drivers/gpu/drm/xe/xe_svm.h
@@ -109,7 +109,7 @@ void xe_svm_fini(struct xe_vm *vm);
 
 void xe_svm_close(struct xe_vm *vm);
 
-int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
+int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
 			    struct xe_pagefault *pf, struct xe_gt *gt,
 			    u64 fault_addr, bool atomic);
 
@@ -317,7 +317,7 @@ void xe_svm_close(struct xe_vm *vm)
 }
 
 static inline
-int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
+int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
 			    struct xe_pagefault *pf, struct xe_gt *gt,
 			    u64 fault_addr, bool atomic)
 {
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 132c46142f58..9b4f05e4f162 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -794,10 +794,18 @@ static void xe_vma_svm_prefetch_op_fini(struct xe_vma_op *op)
 {
 	struct xe_vma *vma;
 
+	if (op->base.op != DRM_GPUVA_OP_PREFETCH)
+		return;
+
 	vma = gpuva_to_vma(op->base.prefetch.va);
 
-	if (op->base.op == DRM_GPUVA_OP_PREFETCH && xe_vma_is_cpu_addr_mirror(vma))
+	if (xe_vma_is_cpu_addr_mirror(vma))
 		xe_vma_svm_prefetch_ranges_fini(op);
+
+	if (op->flags & XE_VMA_OP_PREFETCH_VMA_REF) {
+		op->flags &= ~XE_VMA_OP_PREFETCH_VMA_REF;
+		xe_vma_put(vma);
+	}
 }
 
 static void xe_vma_svm_prefetch_ops_fini(struct xe_vma_ops *vops)
@@ -2424,6 +2432,53 @@ struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr)
 	return xe_vm_find_overlapping_vma(vm, page_addr, SZ_4K);
 }
 
+/**
+ * xe_vm_get_vma_by_addr() - Find and reference a VMA by its address
+ * @vm: the xe_vm, vm->lock held
+ * @page_addr: address to look up
+ *
+ * Reference non-mirror VMAs under snap_mutex without waiting for GC.
+ * For mirror VMAs or a lookup miss, repeat lookup under the GC mutex so an
+ * intermediate split/merge state cannot be returned to fault service.
+ *
+ * Return: Referenced VMA or NULL. Release with xe_vma_put().
+ */
+struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr)
+{
+	struct drm_gpuva *gpuva;
+	struct xe_vma *vma;
+
+	lockdep_assert_held(&vm->lock);
+
+	if (xe_vm_is_closed_or_banned(vm))
+		return NULL;
+
+	xe_assert(vm->xe, page_addr + SZ_4K <= vm->size);
+
+	mutex_lock(&vm->snap_mutex);
+	gpuva = drm_gpuva_find_first(&vm->gpuvm, page_addr, SZ_4K);
+	vma = gpuva ? gpuva_to_vma(gpuva) : NULL;
+	if (vma && !xe_vma_is_cpu_addr_mirror(vma)) {
+		xe_vma_get(vma);
+		mutex_unlock(&vm->snap_mutex);
+		return vma;
+	}
+	mutex_unlock(&vm->snap_mutex);
+
+	/* GC takes snap_mutex: drop it before taking the GC mutex. */
+	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
+		mutex_lock(&vm->svm.garbage_collector.lock);
+
+	vma = xe_vm_find_vma_by_addr(vm, page_addr);
+	if (vma)
+		xe_vma_get(vma);
+
+	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
+		mutex_unlock(&vm->svm.garbage_collector.lock);
+
+	return vma;
+}
+
 static const u32 region_to_mem_type[] = {
 	XE_PL_TT,
 	XE_PL_VRAM0,
@@ -3104,11 +3159,17 @@ static int vm_bind_ioctl_ops_parse(struct xe_vm *vm, struct drm_gpuva_ops *ops,
 					return err;
 			}
 
-			if (xe_vma_is_cpu_addr_mirror(vma))
+			if (xe_vma_is_cpu_addr_mirror(vma)) {
+				/* GC may replace the VMA once vm->lock is downgraded. */
+				xe_vma_get(vma);
+				op->flags |= XE_VMA_OP_PREFETCH_VMA_REF;
+				/* Run SVM cleanup even when no ranges were queued. */
+				vops->flags |= XE_VMA_OPS_FLAG_HAS_SVM_PREFETCH;
 				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
 							      op->prefetch_range.ranges_count);
-			else
+			} else {
 				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask, 1);
+			}
 
 			break;
 		default:
@@ -3361,7 +3422,7 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
 	int err = 0, idx = 0;
 	bool skip_threads;
 
-	if (!xe_vma_is_cpu_addr_mirror(vma))
+	if (!xe_vma_is_cpu_addr_mirror(vma) || !op->prefetch_range.ranges_count)
 		return 0;
 
 	ctx.read_only = xe_vma_read_only(vma);
@@ -5011,7 +5072,12 @@ static int xe_vm_alloc_vma(struct xe_vm *vm,
 		if (!is_madvise) {
 			if (__op->op == DRM_GPUVA_OP_UNMAP) {
 				vma = gpuva_to_vma(op->base.unmap.va);
-				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma));
+				/*
+				 * AUTORESET GC replaces the VMA without clearing
+				 * attributes still used by referenced fault readers.
+				 */
+				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma) &&
+					   !(vma->gpuva.flags & XE_VMA_MADV_AUTORESET));
 				default_pat = vma->attr.default_pat_index;
 				vma_flags = vma->gpuva.flags;
 			}
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index 74140ef6cf21..1700c4a72fb8 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -186,6 +186,8 @@ static inline bool xe_vma_is_userptr(struct xe_vma *vma)
 
 struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr);
 
+struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr);
+
 /**
  * xe_vma_get() - Acquire a VMA reference
  * @vma: VMA whose lifetime is already protected
diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
index 4df49b803d9e..cd7eddca3838 100644
--- a/drivers/gpu/drm/xe/xe_vm_types.h
+++ b/drivers/gpu/drm/xe/xe_vm_types.h
@@ -183,7 +183,8 @@ struct xe_vma {
 
 	/**
 	 * @attr: The attributes of vma which determines the migration policy
-	 * and encoding of the PTEs for this vma.
+	 * and encoding of the PTEs for this vma. GC replaces CPU address
+	 * mirror VMAs rather than modifying attributes in place.
 	 */
 	struct xe_vma_mem_attr attr;
 };
@@ -240,8 +241,10 @@ struct xe_vm {
 		struct {
 			/**
 			 * @svm.garbage_collector.lock: Ensures only one thread
-			 * runs the garbage collector at a time. Locking order:
-			 * inside vm->lock, outside range->lock and dma-resv.
+			 * runs the garbage collector at a time. Also serializes
+			 * fault VMA lookup and range insertion against GC.
+			 * Locking order: inside vm->lock, outside range->lock,
+			 * range_lock, mmap_lock and dma-resv.
 			 */
 			struct mutex lock;
 			/**
@@ -526,6 +529,8 @@ enum xe_vma_op_flags {
 	XE_VMA_OP_PREV_COMMITTED	= BIT(1),
 	/** @XE_VMA_OP_NEXT_COMMITTED: Next VMA operation committed */
 	XE_VMA_OP_NEXT_COMMITTED	= BIT(2),
+	/** @XE_VMA_OP_PREFETCH_VMA_REF: SVM prefetch holds a VMA reference */
+	XE_VMA_OP_PREFETCH_VMA_REF	= BIT(3),
 };
 
 /** enum xe_vma_subop - VMA sub-operation */
-- 
2.43.0

