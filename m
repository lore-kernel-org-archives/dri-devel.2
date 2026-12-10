Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DF5606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c0ERI3Bk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F980112DA3;
	Thu, 10 Dec 2026 18:32:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 116D8112D8F;
 Thu, 10 Dec 2026 18:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796927509; x=1828463509;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pfF65MWV6li6QD7sMKv2v1W/ehXsn9qu0xGFTp/lNC0=;
 b=c0ERI3Bk0l/+bHc7tmvgl2GCnStfm2XUoGIQm2T+otI0rIhW4m7/coC3
 e2qquucDKdUXQOlCYmy5l8QZsLcux4ZOeD8m0vST5IM0wWHL6ApwCkVnw
 74iRAYHvBspXnmaEUUCEQsNENrnWNwWLGsG8X57Or14VuHwEI6FxKfDR8
 OUbv+gJnm7SqDzBnyBN4gQioVtgnlISKtrqNkx1l9MA1U2wn6bcdNKZaJ
 bEhkSul9piIcdRDUCO2hurakeO9HY6NWkVXFN6fgHtHQn9CK3Wr2Rb84N
 OND0y8c+JvWqJiLqNGOSEYGq2K86vY+kd6hoBmxNTkzn3NGOtxdf44P8g w==;
X-CSE-ConnectionGUID: YHhHcWdIRu23BF6S4zz6Ag==
X-CSE-MsgGUID: VQ4uCHG6QcaA9H0z71IcoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5815699"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5815699"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:31:43 -0800
X-CSE-ConnectionGUID: 8eUri61WRl2AqPKNiOqshw==
X-CSE-MsgGUID: NnS7IckzShCA9BoexZDMMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15783826"
Received: from rabbit.fm.intel.com ([10.36.54.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:31:42 -0800
From: Jonathan Cavitt <jonathan.cavitt@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: alex.zuo@intel.com, jonathan.cavitt@intel.com,
 intel-xe@lists.freedesktop.org
Subject: [PATCH v2 2/2] drm/drm_gpusvm: Convert drm_gpusvm_range flags to u16
Date: Fri, 11 Dec 2026 02:31:41 +0800
Message-ID: <20261210183141.1333124-3-jonathan.cavitt@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210183141.1333124-1-jonathan.cavitt@intel.com>
References: <20261210183141.1333124-1-jonathan.cavitt@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, drm_gpusvm_range stores its flags as a drm_gpusvm_range_flags
structure, which uses a union to store specific flag identifiers in the
same place the raw flag value is used.  This allows users to type pun
specific flag properties to or from the raw flag value using struct
variables in the union.

Unfortunately, this can cause confusion with some static analyzers that
aren't configured to recognize type punning, and doesn't offer any
additional beneficial features that couldn't be accomplished using a
BITMASK.  We also probably shouldn't be using a union for this task
anyways as it's inconsistent with the way we manage flags in almost
every other case.

Just use a u16 and some defined BIT masks to represent and read the
flags for drm_gpusvm_range.

v2:
- Fix checkpatch issues
- Update drm_gpusvm docs for __driver_garbage_collector() example
  (Sashiko)

Signed-off-by: Jonathan Cavitt <jonathan.cavitt@intel.com>
---
 drivers/gpu/drm/drm_gpusvm.c | 14 ++++++--------
 drivers/gpu/drm/xe/xe_svm.c  | 25 +++++++++++--------------
 include/drm/drm_gpusvm.h     | 34 ++++++++++++----------------------
 3 files changed, 29 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index 7980c25f806d..b2406615da0e 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -307,7 +307,7 @@
  *		assert_driver_svm_locked(gpusvm);
  *
  *		// Partial unmap, migrate any remaining device memory pages back to RAM
- *		if (range->flags.partial_unmap)
+ *		if (range->flags & DRM_GPUSVM_RANGE_FLAGS_PARTIAL_UNMAP)
  *			drm_gpusvm_range_evict(gpusvm, range);
  *
  *		driver_unbind_range(range);
@@ -749,7 +749,7 @@ drm_gpusvm_range_alloc(struct drm_gpusvm *gpusvm,
 	range->itree.start = ALIGN_DOWN(fault_addr, chunk_size);
 	range->itree.last = ALIGN(fault_addr + 1, chunk_size) - 1;
 	INIT_LIST_HEAD(&range->entry);
-	range->flags.migrate_devmem = migrate_devmem ? 1 : 0;
+	range->flags |= migrate_devmem ? DRM_GPUSVM_RANGE_FLAGS_MIGRATE_DEVMEM : 0;
 
 	return range;
 }
@@ -2059,18 +2059,16 @@ void drm_gpusvm_range_set_unmapped(struct drm_gpusvm_range *range,
 				   unsigned int pages_count,
 				   const struct mmu_notifier_range *mmu_range)
 {
-	struct drm_gpusvm_range_flags range_flags = {
-		.__flags = range->flags.__flags,
-	};
+	u16 flags = range->flags;
 
 	drm_gpusvm_pages_set_unmapped(range->gpusvm, pages, pages_count);
 
-	range_flags.unmapped = true;
+	flags |= DRM_GPUSVM_RANGE_FLAGS_UNMAPPED;
 	if (drm_gpusvm_range_start(range) < mmu_range->start ||
 	    drm_gpusvm_range_end(range) > mmu_range->end)
-		range_flags.partial_unmap = true;
+		flags |= DRM_GPUSVM_RANGE_FLAGS_PARTIAL_UNMAP;
 	/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
-	WRITE_ONCE(range->flags.__flags, range_flags.__flags);
+	WRITE_ONCE(range->flags, flags);
 }
 EXPORT_SYMBOL_GPL(drm_gpusvm_range_set_unmapped);
 
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index ec788fcd7e56..57449579cd5d 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -169,7 +169,7 @@ xe_svm_range_notifier_event_begin(struct xe_vm *vm, struct drm_gpusvm_range *r,
 	range_debug(range, "NOTIFIER");
 
 	/* Skip if already unmapped or if no binding exist */
-	if (range->base.flags.unmapped || !range->tile_present)
+	if ((range->base.flags & DRM_GPUSVM_RANGE_FLAGS_UNMAPPED) || !range->tile_present)
 		return 0;
 
 	range_debug(range, "NOTIFIER - EXECUTE");
@@ -1189,12 +1189,9 @@ bool xe_svm_range_needs_migrate_to_vram(struct xe_svm_range *range, struct xe_vm
 {
 	struct xe_vm *vm = range_to_vm(&range->base);
 	u64 range_size = xe_svm_range_size(range);
-	struct drm_gpusvm_range_flags flags = {
-		/* READ_ONCE pairs with WRITE_ONCE in drm_gpusvm_range_set_unmapped() */
-		.__flags = READ_ONCE(range->base.flags.__flags),
-	};
+	u16 range_flags = READ_ONCE(range->base.flags);
 
-	if (!flags.migrate_devmem || !dpagemap)
+	if (!(range_flags & DRM_GPUSVM_RANGE_FLAGS_MIGRATE_DEVMEM) || !dpagemap)
 		return false;
 
 	xe_assert(vm->xe, IS_DGFX(vm->xe));
@@ -1278,12 +1275,12 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 	struct xe_validation_ctx vctx;
 	struct drm_exec exec;
 	struct xe_svm_range *range = NULL;
-	struct drm_gpusvm_range_flags range_flags;
 	struct dma_fence *fence;
 	struct drm_pagemap *dpagemap;
 	struct xe_tile *tile = gt_to_tile(gt);
 	int migrate_try_count = ctx.devmem_only ? 3 : 1;
 	ktime_t start = xe_gt_stats_ktime_get(), bind_start, get_pages_start;
+	u16 range_flags;
 	int err = 0;
 
 	lockdep_assert_held(&vm->lock);
@@ -1323,8 +1320,9 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 		goto retry;
 
 	/* READ_ONCE pairs with WRITE_ONCE in drm_gpusvm_range_set_unmapped() */
-	range_flags.__flags = READ_ONCE(range->base.flags.__flags);
-	if (ctx.devmem_only && !range_flags.migrate_devmem) {
+	range_flags = READ_ONCE(range->base.flags);
+	if (ctx.devmem_only &&
+	    !(range_flags & DRM_GPUSVM_RANGE_FLAGS_MIGRATE_DEVMEM)) {
 		err = -EACCES;
 		goto err_out;
 	}
@@ -1794,13 +1792,12 @@ int xe_svm_alloc_vram(struct xe_svm_range *range, const struct drm_gpusvm_ctx *c
 	struct xe_device *xe = vm->xe;
 	int err, retries = 1;
 	bool write_locked = false;
-	struct drm_gpusvm_range_flags flags = {
-		/* READ_ONCE pairs with WRITE_ONCE in drm_gpusvm_range_set_unmapped() */
-		.__flags = READ_ONCE(range->base.flags.__flags),
-	};
+	/* READ_ONCE pairs with WRITE_ONCE in drm_gpusvm_range_set_unmapped() */
+	u16 range_flags = READ_ONCE(range->base.flags);
 
 	lockdep_assert_held(&range->lock);
-	xe_assert(range_to_vm(&range->base)->xe, flags.migrate_devmem);
+	xe_assert(range_to_vm(&range->base)->xe,
+		  range_flags & DRM_GPUSVM_RANGE_FLAGS_MIGRATE_DEVMEM);
 	range_debug(range, "ALLOCATE VRAM");
 
 	migration_state = drm_gpusvm_scan_mm(&range->base,
diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
index 70ac53fea2ea..2b241d4e21dc 100644
--- a/include/drm/drm_gpusvm.h
+++ b/include/drm/drm_gpusvm.h
@@ -149,26 +149,11 @@ struct drm_gpusvm_pages {
 	u16 flags;
 };
 
-/**
- * struct drm_gpusvm_range_flags - Range-level GPU SVM flags
- *
- * @migrate_devmem: Flag indicating whether the range can be migrated to device memory
- * @unmapped: Flag indicating if the range has been unmapped
- * @partial_unmap: Flag indicating if the range has been partially unmapped
- * @__flags: All flags in u16 form (used for READ_ONCE)
- */
-struct drm_gpusvm_range_flags {
-	union {
-		struct {
-			/* All flags below must be set upon creation */
-			u16 migrate_devmem	: 1;
-			/* All flags below must be set / cleared under notifier lock */
-			u16 unmapped		: 1;
-			u16 partial_unmap	: 1;
-		};
-		u16 __flags;
-	};
-};
+/* Migrate devmem flag must be set upon creation */
+#define DRM_GPUSVM_RANGE_FLAGS_MIGRATE_DEVMEM	BIT(0)
+/* All other flags must be set/cleared under notifier lock */
+#define DRM_GPUSVM_RANGE_FLAGS_UNMAPPED		BIT(1)
+#define DRM_GPUSVM_RANGE_FLAGS_PARTIAL_UNMAP	BIT(2)
 
 /**
  * struct drm_gpusvm_range - Structure representing a GPU SVM range
@@ -178,7 +163,12 @@ struct drm_gpusvm_range_flags {
  * @refcount: Reference count for the range
  * @itree: Interval tree node for the range (inserted in GPU SVM notifier)
  * @entry: List entry to fast interval tree traversal
- * @flags: Flags for range see &struct drm_gpusvm_range_flags
+ * @flags: Flags for range; The flags are
+ * - DRM_GPUSVM_RANGE_FLAGS_MIGRATE_DEVMEM: Flag indicating whether the range can be
+ *					    migrated to device memory
+ * - DRM_GPUSVM_RANGE_FLAGS_UNMAPPED: Flag indicating if the range has been unmapped
+ * - DRM_GPUSVM_RANGE_FLAGS_PARTIAL_UNMAP: Flag indicating if the range has been
+ *					   partially unmapped
  *
  * This structure represents a GPU SVM range used for tracking memory ranges
  * mapped in a DRM device.
@@ -189,7 +179,7 @@ struct drm_gpusvm_range {
 	struct kref refcount;
 	struct interval_tree_node itree;
 	struct list_head entry;
-	struct drm_gpusvm_range_flags flags;
+	u16 flags;
 };
 
 /**
-- 
2.43.0

