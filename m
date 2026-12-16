Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BDE606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lix+IzHN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA6AF10FC62;
	Wed, 16 Dec 2026 05:45:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D79A310F7EC;
 Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399889; x=1828935889;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=f7SSZmiR4c33amxpHpzLa7OlLDu/wvdxFUGb7WTMYhg=;
 b=Lix+IzHNoN55VFbWtXYO0CQunmY0/99iKsn9X3CJucqAzHNdIBh7Ed8U
 OCoSmSv81lCaUUJHGVHgs5SvvKtWMT9aeC0g/93i5l80XGOuq1ThtA4F5
 Iyir+WtPebHnWBfQolpyea/vDGXkDkv8jdNXFSpkEKlrlUvIDe4jc5Dqw
 PnI5AYv1rUZmmnm4Wv9X+9Z0MVvUi83xhwjsnb02Z8aSWA+X0iULGznND
 Mlh+4LU/VUFLNHuizF5rdHEOxuyNGJywq0+NB5TMhRbnI5XLp0K9gZbiL
 soNr/wBut0cReTbRZxxL66F1pN/Tbeb4mUnPCTnZJvzjime6mYftXeznQ Q==;
X-CSE-ConnectionGUID: kcPEHOVGR9KvwHXrf8jwrw==
X-CSE-MsgGUID: pUFpBwmSQvKGnr3i2oo4bQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354544"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354544"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: AbaQkyzpSG61/8hsiSvfMw==
X-CSE-MsgGUID: QmAmJIuGRZSpyMn5KjpItw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339203"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:36 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 10/29] drm/xe: Add debugfs stats for DMA-mapped pages per
 order
Date: Tue, 15 Dec 2026 21:44:10 -0800
Message-Id: <20261216054429.1443990-11-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216054429.1443990-1-matthew.brost@intel.com>
References: <20261216054429.1443990-1-matthew.brost@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

Expose per-page-order DMA mapping counts for the system memory that the
xe driver maps for GPU access, split into two categories: TTM buffer
objects, and the GPU SVM / userptr ranges (which share a single
drm_gpusvm instance per VM).

The stats are visible at:

  <debugfs>/dri/<N>/dma_mapped_pages

and are broken out into two rows (bo, svm/userptr), one column per page
order, mirroring the layout of the TTM pool page_pool stat.

For TTM BOs the per-order counts are derived from the DMA scatter-gather
table: each mapped segment is physically contiguous, so its page count is
split into the largest power-of-two runs (a segment of N pages contributes
a 2^k chunk for the largest k with 2^k <= N, repeated for the remainder).
Driving the accounting off the sg table rather than the pages[] array keeps
it correct even when pages[] entries are cleared while still DMA-mapped,
as happens on the defrag page-borrowing path. Dma-buf BOs are not
accounted for in dma_mapped_pages stats.

For the SVM and userptr ranges the accounting is driven by the drm_gpusvm
@dma_map_account callback, which fires at the exact point chunks are
DMA-mapped and unmapped. This makes the accounting symmetric by
construction and avoids driver-side walks that could drift across
migration, partial unmaps and the iova vs non-iova paths. Only
DRM_INTERCONNECT_SYSTEM entries are real DMA maps and counted; device
interconnect (VRAM, P2P) entries are skipped, so the counter reflects only
system pages actually mapped through the DMA layer.

The callback is shared between the full SVM instance (fault mode) and the
core drm_gpusvm_pages-only instance used for userptr, so userptr
mappings are accounted in both the CONFIG_DRM_XE_GPUSVM=y and =n (but
CONFIG_DRM_GPUSVM=y) configurations, into the same svm/userptr counter.

The counters are per-CPU, so the map and unmap paths do not contend on
shared cachelines; only their sum over all CPUs is meaningful.

Since the counts are only ever consumed through debugfs, gate the counter
storage and all accounting on CONFIG_DEBUG_FS so that builds without
debugfs carry no extra accounting or device state; the drm_gpusvm callback
is simply left unregistered in that case.

On device teardown assert that every counter has returned to zero, to
catch any unbalanced accounting (a leaked DMA mapping) during testing.

v8:
 - Adjust for dma_map_account() taking a chunk count (Sashiko)
 - Use per-CPU counters rather than device-global atomics (Sashiko)
v9:
 - Annotate the racy per-CPU counter read with data_race() (Sashiko)

Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c           | 54 ++++++++++++++++--
 drivers/gpu/drm/xe/xe_debugfs.c      | 26 +++++++++
 drivers/gpu/drm/xe/xe_device.c       | 84 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_device.h       |  4 ++
 drivers/gpu/drm/xe/xe_device_types.h | 20 +++++++
 drivers/gpu/drm/xe/xe_svm.c          |  8 ++-
 drivers/gpu/drm/xe/xe_svm.h          |  4 +-
 drivers/gpu/drm/xe/xe_userptr.c      | 65 +++++++++++++++++++++
 drivers/gpu/drm/xe/xe_userptr.h      |  7 +++
 9 files changed, 264 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..d55cddaa529a 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -8,6 +8,7 @@
 #include <linux/dma-buf.h>
 #include <linux/nodemask.h>
 #include <linux/nospec.h>
+#include <linux/percpu.h>
 
 #include <drm/drm_drv.h>
 #include <drm/drm_dumb_buffers.h>
@@ -398,6 +399,50 @@ struct xe_ttm_tt {
 	bool purgeable;
 };
 
+/*
+ * xe_tt_account_dma_pages - account DMA-mapped tt pages per order
+ * @xe: the xe device
+ * @xe_tt: the xe_ttm_tt whose sg table to walk
+ * @sign: +1 to add, -1 to subtract
+ *
+ * Walk the tt's DMA scatter-gather table and split each (physically
+ * contiguous) segment into the largest power-of-two page runs: a segment of N
+ * pages contributes a 2^k chunk for the largest k with 2^k <= N, repeated for
+ * the remainder. Accumulate the count of 2^k pages into
+ * xe->mem.dma_mapped_pages[k]. Driving this off the sg table rather than
+ * tt->pages keeps the accounting correct even when pages[] entries are cleared
+ * while still DMA-mapped (e.g. the defrag page-borrowing path).
+ */
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+static void xe_tt_account_dma_pages(struct xe_device *xe,
+				    struct xe_ttm_tt *xe_tt, int sign)
+{
+	struct scatterlist *sg;
+	unsigned int i;
+
+	for_each_sgtable_sg(xe_tt->sg, sg, i) {
+		unsigned long nr_pages = sg->length >> PAGE_SHIFT;
+
+		while (nr_pages) {
+			unsigned int order = min_t(unsigned int,
+						   __fls(nr_pages),
+						   MAX_PAGE_ORDER);
+			unsigned long chunk = 1UL << order;
+
+			this_cpu_add(xe->mem.dma_mapped_pages[order],
+				     (long)chunk * sign);
+
+			nr_pages -= chunk;
+		}
+	}
+}
+#else
+static void xe_tt_account_dma_pages(struct xe_device *xe,
+				    struct xe_ttm_tt *xe_tt, int sign)
+{
+}
+#endif
+
 static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
 {
 	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
@@ -427,6 +472,7 @@ static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
 		return ret;
 	}
 
+	xe_tt_account_dma_pages(xe, xe_tt, 1);
 	return 0;
 }
 
@@ -435,6 +481,7 @@ static void xe_tt_unmap_sg(struct xe_device *xe, struct ttm_tt *tt)
 	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
 
 	if (xe_tt->sg) {
+		xe_tt_account_dma_pages(xe, xe_tt, -1);
 		dma_unmap_sgtable(xe->drm.dev, xe_tt->sg,
 				  DMA_BIDIRECTIONAL, 0);
 		sg_free_table(xe_tt->sg);
@@ -1890,11 +1937,8 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 			ttm_bo->sg = NULL;
 			xe_tt->sg = NULL;
 		} else if (xe_tt->sg) {
-			dma_unmap_sgtable(ttm_to_xe_device(ttm_bo->bdev)->drm.dev,
-					  xe_tt->sg,
-					  DMA_BIDIRECTIONAL, 0);
-			sg_free_table(xe_tt->sg);
-			xe_tt->sg = NULL;
+			xe_tt_unmap_sg(ttm_to_xe_device(ttm_bo->bdev),
+				       &xe_tt->ttm);
 		}
 	}
 
diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 52c50496fa35..1cf21988db1f 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -8,6 +8,7 @@
 #include <linux/array_size.h>
 #include <linux/bits.h>
 #include <linux/debugfs.h>
+#include <linux/mmzone.h>
 #include <linux/fault-inject.h>
 #include <linux/string_helpers.h>
 
@@ -349,6 +350,28 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
 	return 0;
 }
 
+static int dma_mapped_pages_show(struct seq_file *m, void *data)
+{
+	struct xe_device *xe = m->private;
+	unsigned int i;
+
+	seq_printf(m, "%-11s ", "");
+	for (i = 0; i < NR_PAGE_ORDERS; i++)
+		seq_printf(m, " ---%2u---", i);
+	seq_printf(m, "\n%-11s:", "bo");
+	for (i = 0; i < NR_PAGE_ORDERS; i++)
+		seq_printf(m, " %8ld", xe_device_dma_mapped_pages_sum
+			   (xe->mem.dma_mapped_pages, i));
+	seq_printf(m, "\n%-11s:", "svm/userptr");
+	for (i = 0; i < NR_PAGE_ORDERS; i++)
+		seq_printf(m, " %8ld", xe_device_dma_mapped_pages_sum
+			   (xe->mem.dma_mapped_pages_svm, i));
+	seq_puts(m, "\n");
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(dma_mapped_pages);
+
 static const struct drm_info_list debugfs_list[] = {
 	{"info", info, 0},
 	{ .name = "sriov_info", .show = sriov_info, },
@@ -768,6 +791,9 @@ void xe_debugfs_register(struct xe_device *xe)
 
 	xe_ttm_vram_debugfs_init(xe, root);
 
+	debugfs_create_file("dma_mapped_pages", 0444, root, xe,
+			    &dma_mapped_pages_fops);
+
 	for_each_tile(tile, xe, tile_id)
 		xe_tile_debugfs_register(tile);
 
diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d1a6ed2d1500..9de9bff05fce 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -8,7 +8,9 @@
 #include <linux/aperture.h>
 #include <linux/delay.h>
 #include <linux/error-injection.h>
+#include <linux/mmzone.h>
 #include <linux/nodemask.h>
+#include <linux/percpu.h>
 #include <linux/units.h>
 #include <linux/workqueue.h>
 
@@ -382,6 +384,82 @@ bool xe_device_is_admin_only(const struct xe_device *xe)
 /* Number of allocated struct xe_device */
 static atomic_t xe_device_count;
 
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+/**
+ * xe_device_dma_mapped_pages_sum() - Sum a per-CPU DMA-mapped pages counter
+ * @counters: The per-CPU counter array, &xe_device.mem.dma_mapped_pages or
+ * &xe_device.mem.dma_mapped_pages_svm
+ * @order: The page order to sum
+ *
+ * Not synchronized against concurrent updates, so the result is a snapshot.
+ *
+ * Return: The number of DMA-mapped pages of @order over all CPUs.
+ */
+long xe_device_dma_mapped_pages_sum(long __percpu *counters, unsigned int order)
+{
+	long sum = 0;
+	int cpu;
+
+	for_each_possible_cpu(cpu) {
+		/* Races with this_cpu_add() on @cpu, fine for a snapshot. */
+		sum += data_race(per_cpu_ptr(counters, cpu)[order]);
+	}
+
+	return sum;
+}
+
+static void xe_device_dma_mapped_pages_fini(struct drm_device *dev, void *dummy)
+{
+	struct xe_device *xe = to_xe_device(dev);
+
+	free_percpu(xe->mem.dma_mapped_pages);
+	free_percpu(xe->mem.dma_mapped_pages_svm);
+}
+
+static int xe_device_dma_mapped_pages_init(struct xe_device *xe)
+{
+	size_t size = array_size(NR_PAGE_ORDERS, sizeof(long));
+
+	xe->mem.dma_mapped_pages = __alloc_percpu(size, __alignof__(long));
+	xe->mem.dma_mapped_pages_svm = __alloc_percpu(size, __alignof__(long));
+	if (!xe->mem.dma_mapped_pages || !xe->mem.dma_mapped_pages_svm) {
+		xe_device_dma_mapped_pages_fini(&xe->drm, NULL);
+		return -ENOMEM;
+	}
+
+	/* Registered first, so released after xe_device_destroy() */
+	return drmm_add_action_or_reset(&xe->drm,
+					xe_device_dma_mapped_pages_fini, NULL);
+}
+
+static void xe_device_assert_dma_pages_zero(struct xe_device *xe)
+{
+	unsigned int i;
+
+	/*
+	 * All BOs, userptr VMAs and SVM ranges must have been torn down by the
+	 * time the device is destroyed, so every DMA-mapped-pages counter must
+	 * have returned to zero. A non-zero value indicates unbalanced
+	 * accounting, i.e. a missing unmap-side decrement.
+	 */
+	for (i = 0; i < NR_PAGE_ORDERS; i++) {
+		xe_assert(xe, !xe_device_dma_mapped_pages_sum
+			  (xe->mem.dma_mapped_pages, i));
+		xe_assert(xe, !xe_device_dma_mapped_pages_sum
+			  (xe->mem.dma_mapped_pages_svm, i));
+	}
+}
+#else
+static int xe_device_dma_mapped_pages_init(struct xe_device *xe)
+{
+	return 0;
+}
+
+static void xe_device_assert_dma_pages_zero(struct xe_device *xe)
+{
+}
+#endif
+
 static void xe_device_destroy(struct drm_device *dev, void *dummy)
 {
 	struct xe_device *xe = to_xe_device(dev);
@@ -405,6 +483,8 @@ static void xe_device_destroy(struct drm_device *dev, void *dummy)
 
 	ttm_device_fini(&xe->ttm);
 
+	xe_device_assert_dma_pages_zero(xe);
+
 	if (atomic_dec_and_test(&xe_device_count))
 		wake_up_var(&xe_device_count);
 }
@@ -473,6 +553,10 @@ int xe_device_init_early(struct xe_device *xe)
 {
 	int err;
 
+	err = xe_device_dma_mapped_pages_init(xe);
+	if (err)
+		return err;
+
 	err = ttm_device_init(&xe->ttm, &xe_ttm_funcs, xe->drm.dev,
 			      xe->drm.anon_inode->i_mapping,
 			      xe->drm.vma_offset_manager,
diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
index 6b1e48369bdd..eede8d6f8718 100644
--- a/drivers/gpu/drm/xe/xe_device.h
+++ b/drivers/gpu/drm/xe/xe_device.h
@@ -57,6 +57,10 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr);
 
 void xe_device_wmb(struct xe_device *xe);
 
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+long xe_device_dma_mapped_pages_sum(long __percpu *counters, unsigned int order);
+#endif
+
 static inline struct xe_file *to_xe_file(const struct drm_file *file)
 {
 	return file->driver_priv;
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index b1674a9e6c8c..fd163510c8e2 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -311,6 +311,26 @@ struct xe_device {
 		struct xe_shrinker *shrinker;
 		/** @mem.stolen_mgr: stolen memory manager. */
 		struct xe_ttm_stolen_mgr *stolen_mgr;
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+		/**
+		 * @mem.dma_mapped_pages: number of DMA-mapped pages per page
+		 * order currently live for this device, for TTM BOs. A per-CPU
+		 * array of NR_PAGE_ORDERS counters, of which only the sum over
+		 * all CPUs is meaningful as a mapping can be accounted on one
+		 * CPU and unaccounted on another. Only accounted when
+		 * CONFIG_DEBUG_FS is enabled, since it is solely exposed
+		 * through debugfs.
+		 */
+		long __percpu *dma_mapped_pages;
+		/**
+		 * @mem.dma_mapped_pages_svm: number of DMA-mapped pages per
+		 * page order currently live for this device, for SVM ranges
+		 * and userptr VMAs (both share a single drm_gpusvm instance).
+		 * Per-CPU like @mem.dma_mapped_pages. Only accounted when
+		 * CONFIG_DEBUG_FS is enabled.
+		 */
+		long __percpu *dma_mapped_pages_svm;
+#endif
 	} mem;
 
 	/** @sriov: device level virtualization data */
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..3f90b8314132 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -24,6 +24,7 @@
 #include "xe_tile.h"
 #include "xe_tlb_inval.h"
 #include "xe_ttm_vram_mgr.h"
+#include "xe_userptr.h"
 #include "xe_vm.h"
 #include "xe_vm_types.h"
 #include "xe_vram_types.h"
@@ -850,6 +851,9 @@ static const struct drm_gpusvm_ops gpusvm_ops = {
 	.range_alloc = xe_svm_range_alloc,
 	.range_free = xe_svm_range_free,
 	.invalidate = xe_svm_invalidate,
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+	.dma_map_account = xe_userptr_dma_map_account,
+#endif
 };
 
 static const unsigned long fault_chunk_sizes[] = {
@@ -947,8 +951,8 @@ int xe_svm_init(struct xe_vm *vm)
 		}
 	} else {
 		err = drm_gpusvm_init(&vm->svm.gpusvm, "Xe SVM (simple)",
-				      NULL, 0, 0, 0, NULL,
-				      NULL, 0);
+				      NULL, 0, 0, 0,
+				      xe_userptr_gpusvm_ops_get(), NULL, 0);
 		if (err)
 			goto out_err;
 	}
diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
index ffc1cc808102..f8b908a74ba9 100644
--- a/drivers/gpu/drm/xe/xe_svm.h
+++ b/drivers/gpu/drm/xe/xe_svm.h
@@ -249,6 +249,7 @@ struct drm_pagemap *xe_drm_pagemap_from_fd(int fd, u32 region_instance);
 
 #else
 #include <linux/interval_tree.h>
+#include "xe_userptr.h"
 #include "xe_vm.h"
 
 struct drm_pagemap_addr;
@@ -296,7 +297,8 @@ int xe_svm_init(struct xe_vm *vm)
 {
 #if IS_ENABLED(CONFIG_DRM_GPUSVM)
 	return drm_gpusvm_init(&vm->svm.gpusvm, "Xe SVM (simple)",
-			       NULL, 0, 0, 0, NULL, NULL, 0);
+			       NULL, 0, 0, 0,
+			       xe_userptr_gpusvm_ops_get(), NULL, 0);
 #else
 	return 0;
 #endif
diff --git a/drivers/gpu/drm/xe/xe_userptr.c b/drivers/gpu/drm/xe/xe_userptr.c
index 39806ca9f54a..3a3f2ec34fa6 100644
--- a/drivers/gpu/drm/xe/xe_userptr.c
+++ b/drivers/gpu/drm/xe/xe_userptr.c
@@ -7,10 +7,75 @@
 #include "xe_userptr.h"
 
 #include <linux/mm.h>
+#include <linux/percpu.h>
+
+#include <drm/drm_pagemap.h>
 
 #include "xe_tlb_inval.h"
 #include "xe_trace_bo.h"
 
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+/*
+ * xe_userptr_dma_map_account() - drm_gpusvm DMA-mapping accounting callback
+ * @gpusvm: The GPU SVM the mapping belongs to
+ * @addr: The address descriptor of the first chunk being (un)mapped
+ * @nr: Number of consecutive chunks of @addr->order, positive when they were
+ *      DMA-mapped, negative when they are being unmapped
+ *
+ * Account, per page order, the system-memory pages DMA-mapped for GPU access
+ * through the drm_gpusvm_pages instance shared by userptr (and, in fault mode,
+ * SVM). Only DRM_INTERCONNECT_SYSTEM entries are real DMA maps and counted;
+ * device interconnect (VRAM, P2P) entries are skipped. The counts are solely
+ * exposed through debugfs, so the callback is only registered when
+ * CONFIG_DEBUG_FS is enabled.
+ */
+void xe_userptr_dma_map_account(struct drm_gpusvm *gpusvm,
+				const struct drm_pagemap_addr *addr,
+				long nr)
+{
+	struct xe_vm *vm = container_of(gpusvm, struct xe_vm, svm.gpusvm);
+	unsigned int order = addr->order;
+
+	if (addr->proto != DRM_INTERCONNECT_SYSTEM)
+		return;
+
+	/*
+	 * The CPU-PTE map order reported by hmm can exceed MAX_PAGE_ORDER
+	 * (e.g. an order-18 1GB mapping), so clamp the array index to avoid an
+	 * out-of-bounds access. Clamping is symmetric across the map and unmap
+	 * calls, so the per-order counters stay balanced.
+	 */
+	order = min(order, (unsigned int)NR_PAGE_ORDERS - 1);
+
+	this_cpu_add(vm->xe->mem.dma_mapped_pages_svm[order],
+		     (long)(1UL << addr->order) * nr);
+}
+
+static const struct drm_gpusvm_ops xe_userptr_gpusvm_ops = {
+	.dma_map_account = xe_userptr_dma_map_account,
+};
+#endif
+
+/**
+ * xe_userptr_gpusvm_ops_get() - Accounting ops for the simple gpusvm instance
+ *
+ * The core drm_gpusvm_pages-only instance used for userptr (and, in fault
+ * mode, shared with SVM) is initialised with these ops so that DMA-mapped
+ * system pages are accounted and exposed through debugfs. Returns NULL when
+ * CONFIG_DEBUG_FS is disabled, in which case no accounting is kept and the
+ * instance is initialised without ops.
+ *
+ * Return: Pointer to the restricted &drm_gpusvm_ops, or NULL.
+ */
+const struct drm_gpusvm_ops *xe_userptr_gpusvm_ops_get(void)
+{
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+	return &xe_userptr_gpusvm_ops;
+#else
+	return NULL;
+#endif
+}
+
 static void xe_userptr_assert_in_notifier(struct xe_vm *vm)
 {
 	lockdep_assert(lockdep_is_held_type(&vm->svm.gpusvm.notifier_lock, 0) ||
diff --git a/drivers/gpu/drm/xe/xe_userptr.h b/drivers/gpu/drm/xe/xe_userptr.h
index 179f2aca26a3..cd343fd3e776 100644
--- a/drivers/gpu/drm/xe/xe_userptr.h
+++ b/drivers/gpu/drm/xe/xe_userptr.h
@@ -151,6 +151,12 @@ struct xe_userptr {
 };
 
 #if IS_ENABLED(CONFIG_DRM_GPUSVM)
+
+#if IS_ENABLED(CONFIG_DEBUG_FS)
+void xe_userptr_dma_map_account(struct drm_gpusvm *gpusvm,
+				const struct drm_pagemap_addr *addr, long nr);
+#endif
+
 void xe_userptr_remove(struct xe_userptr_vma *uvma);
 int xe_userptr_setup(struct xe_userptr_vma *uvma, unsigned long start,
 		     unsigned long range);
@@ -161,6 +167,7 @@ int __xe_vm_userptr_needs_repin(struct xe_vm *vm);
 int xe_vm_userptr_check_repin(struct xe_vm *vm);
 int xe_vma_userptr_pin_pages(struct xe_userptr_vma *uvma);
 int xe_vma_userptr_check_repin(struct xe_userptr_vma *uvma);
+const struct drm_gpusvm_ops *xe_userptr_gpusvm_ops_get(void);
 #else
 static inline void xe_userptr_remove(struct xe_userptr_vma *uvma) {}
 
-- 
2.34.1

