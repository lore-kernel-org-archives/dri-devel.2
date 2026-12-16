Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0C3606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aI9HI0zT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C19C910FF1C;
	Wed, 16 Dec 2026 05:46:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EEB210FA8A;
 Wed, 16 Dec 2026 05:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399909; x=1828935909;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0cFdxlQv8cEm80iok8WknfQbL2OHvoUWOmhQ8B1mQTk=;
 b=aI9HI0zTEngvD01xMqaskyVIW8rt7RXbNlouqJ6vjaK4K1hBw10TNXOe
 iwydndB8SuZZTFrZLElcAUr/pIaljWxewKhemQCiwaL68YmmcY3Ah9OBt
 1qDro7lE+AnQ0xKI96yNVN0K8nIzGy40iOwJJz9ekAlKH46ydQ8AaACIh
 PS1MpVk//Nf0hz7sU/tuia91lKF5iaFOLibWTmzrsKnpHThiyS09KuXqq
 vfPOSIpRM2lUDfsEt0Rk/HrK9p/MHf0OBNa0hcx7ieINFlCuvhHpY2WEw
 YD/sUj38uE+1uU8F7x/ItFfGkCIDfamMstv6+Z/q3B90EcxqUxcSCEQ6C Q==;
X-CSE-ConnectionGUID: 1m4xNO8PSlKmyG71Bd62oA==
X-CSE-MsgGUID: 1K5Vu7VKRRyaobSmiabnGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354660"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354660"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:38 -0800
X-CSE-ConnectionGUID: 77avdsNBQXSrtleWD3Z3Pw==
X-CSE-MsgGUID: CDpx9rhVTl2z9fCCAmM3Fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339255"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 26/29] drm/xe: Finalize defrag-IOVA copies with post-copy
 job
Date: Tue, 15 Dec 2026 21:44:26 -0800
Message-Id: <20261216054429.1443990-27-matthew.brost@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire up end-to-end defrag for IOVA-mapped BOs. A defrag
is eligible whenever the destination TT is IOVA mapped. The
packed-copy step moves only changed pages; the IOVA reservation
is transferred to the new backing so device-visible addresses
are preserved, avoiding GPU rebind overhead.

Add xe_bo_defrag_use_iova() to select the IOVA defrag path.
Add xe_bo_defrag_iova_copy() to drive the copy: diff new vs
stashed old TT, link changed pages packed, blit them, then
queue a post-copy finalize job.

The finalize job tears down the temporary packed mapping,
transfers the full old TT reservation to the new one, and
relinks the copied pages at natural offsets.

Borrowed pages skip the copy and simply adopt the old
reservation.

Since reservation transfer preserves device-visible addresses,
xe_bo_trigger_rebind() skips drm_gpuvm_bo_evict() marking for
dma-fence mode VMs; GPU PTEs stay valid, and exec already waits
on the kernel fences of all external BOs.

Preempt-fence mode VMs are still marked evicted. For an external
BO the move's kernel fence lands in the BO's own dma-resv, and
only the rebind chains it into the VM's dma-resv, which is what
the preempt rebind worker and xe_vm_add_compute_exec_queue()
wait on. Defrag targets 3D (dma-fence mode) workloads, so the
needless rebind of compute VMs is accepted rather than teaching
the preempt paths to wait on external BO kernel fences.

v5:
 - Assert of move always happens (Sashiko)
 - All call drm_gpuvm_bo_evict a preempt VMs (Sashiko)
v7:
 - Pass the old tt to xe_bo_defrag_use_iova() (Natalie)
 - Hook into the ttm_device_funcs.defrag callback
v8:
 - Adjust comment for the smaller copy-step reservation (Sashiko)
 - Wait for kernel fences before unmapping a pinned BO, a defrag
   finalize job may still relink its IOVA mapping (Sashiko)
v9:
 - Fix kernel-doc of __xe_bo_move_notify() (Sashiko)
 - Adjust for the defrag callback unmapping the new tt itself
   (Natalie)

Cc: Carlos Santa <carlos.santa@intel.com>
Cc: Ryan Neph <ryanneph@google.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 374 ++++++++++++++++++++++++++++++++++---
 1 file changed, 351 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 25a31852764c..22e2c88b6994 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -19,6 +19,7 @@
 #include <drm/drm_gem_ttm_helper.h>
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
+#include <drm/gpu_scheduler.h>
 #include <drm/ttm/ttm_backup.h>
 #include <drm/ttm/ttm_device.h>
 #include <drm/ttm/ttm_placement.h>
@@ -31,6 +32,7 @@
 #include <trace/events/gpu_mem.h>
 
 #include "xe_device.h"
+#include "xe_dep_job_types.h"
 #include "xe_dep_scheduler.h"
 #include "xe_dma_buf.h"
 #include "xe_drm_client.h"
@@ -575,7 +577,6 @@ static void xe_tt_unaccount_iova(struct xe_device *xe,
  * @xe_tt->iova_dma_pages[]. Used to (re)derive accounting that exactly matches
  * the pages a tt is actually mapped with.
  */
-__maybe_unused
 static void xe_tt_account_iova_pages(struct xe_device *xe,
 				     struct xe_ttm_tt *xe_tt)
 {
@@ -600,7 +601,6 @@ static void xe_tt_unaccount_iova(struct xe_device *xe,
 {
 }
 
-__maybe_unused
 static void xe_tt_account_iova_pages(struct xe_device *xe,
 				     struct xe_ttm_tt *xe_tt)
 {
@@ -927,7 +927,6 @@ struct xe_tt_iova_copy {
  * differ. Coalesce contiguous changed folios into runs and, for each run,
  * invoke @fn. Returns the total number of changed pages.
  */
-__maybe_unused
 static pgoff_t xe_tt_iova_walk_changed(struct ttm_tt *new_tt,
 				       struct ttm_tt *old_tt,
 				       void (*fn)(pgoff_t start, pgoff_t count,
@@ -976,7 +975,6 @@ struct xe_tt_iova_run_collect {
 };
 
 /* Geometrically grow @arr (element size @elem) to hold at least @need slots. */
-__maybe_unused
 static int xe_tt_iova_grow(void **arr, unsigned int *cap, unsigned int need,
 			   size_t elem)
 {
@@ -999,7 +997,6 @@ static int xe_tt_iova_grow(void **arr, unsigned int *cap, unsigned int need,
 	return 0;
 }
 
-__maybe_unused
 static void xe_tt_iova_store_run(pgoff_t start, pgoff_t count, void *arg)
 {
 	struct xe_tt_iova_run_collect *c = arg;
@@ -1038,7 +1035,7 @@ static void xe_tt_iova_store_run(pgoff_t start, pgoff_t count, void *arg)
 /**
  * xe_tt_iova_copy_init() - Compute the changed-page subset of a defrag move
  * @new_tt: The freshly (re)allocated destination tt.
- * @old_tt: The stashed source tt (ctx->defrag_old_tt).
+ * @old_tt: The source tt being defragmented.
  * @copy: Output description of the changed pages.
  *
  * Diff @new_tt against @old_tt and record the runs of changed (non-borrowed)
@@ -1054,7 +1051,6 @@ static void xe_tt_iova_store_run(pgoff_t start, pgoff_t count, void *arg)
  *
  * Return: 0 on success, -ENOMEM on allocation failure.
  */
-__maybe_unused
 static int xe_tt_iova_copy_init(struct ttm_tt *new_tt, struct ttm_tt *old_tt,
 				struct xe_tt_iova_copy *copy)
 {
@@ -1090,7 +1086,6 @@ static int xe_tt_iova_copy_init(struct ttm_tt *new_tt, struct ttm_tt *old_tt,
  * xe_tt_iova_copy_fini() - Release a struct xe_tt_iova_copy
  * @copy: The copy description to release.
  */
-__maybe_unused
 static void xe_tt_iova_copy_fini(struct xe_tt_iova_copy *copy)
 {
 	kfree(copy->runs);
@@ -1120,7 +1115,6 @@ static void xe_tt_iova_copy_fini(struct xe_tt_iova_copy *copy)
  * Return: 0 on success, negative error code on failure (any partial linkage is
  * unwound).
  */
-__maybe_unused
 static int xe_tt_map_iova_copy(struct xe_device *xe, struct ttm_tt *new_tt,
 			       const struct xe_tt_iova_copy *copy)
 {
@@ -1169,6 +1163,130 @@ static int xe_tt_map_iova_copy(struct xe_device *xe, struct ttm_tt *new_tt,
 	return ret;
 }
 
+/**
+ * struct xe_iova_defrag_job - Post-copy finalize job for an IOVA defrag move.
+ *
+ * After the GPU defrag copy into the packed copy-step mapping completes, this
+ * dependency job runs the CPU-side IOMMU fixups at the point of no failure:
+ * tear down the temporary packed mapping, then per changed run unlink the old
+ * pages and link the new pages into the (transferred) reservation at their
+ * natural offset.
+ */
+struct xe_iova_defrag_job {
+	/** @dep: base generic dependency Xe job. */
+	struct xe_dep_job dep;
+	/** @xe: The xe device. */
+	struct xe_device *xe;
+	/** @new_tt: The destination tt being finalized (owns the reservation). */
+	struct ttm_tt *new_tt;
+	/**
+	 * @copy_iova: Snapshot of the new tt's temporary IOVA reservation that
+	 * held the packed copy-step mapping. Destroyed by the job (the new tt
+	 * itself adopts the old tt's reservation at job creation).
+	 */
+	struct dma_iova_state copy_iova;
+	/** @copy_bytes: Byte length of the packed copy-step mapping. */
+	size_t copy_bytes;
+	/** @copy: Changed-page description; the job owns and frees @copy.runs. */
+	struct xe_tt_iova_copy copy;
+};
+
+static struct dma_fence *xe_iova_defrag_job_run(struct xe_dep_job *dep_job)
+{
+	struct xe_iova_defrag_job *job =
+		container_of(dep_job, typeof(*job), dep);
+	struct xe_device *xe = job->xe;
+	struct device *dev = xe->drm.dev;
+	struct xe_ttm_tt *xe_tt =
+		container_of(job->new_tt, struct xe_ttm_tt, ttm);
+	unsigned int r, l;
+
+	/*
+	 * Tear down the temporary packed copy-step mapping and free its
+	 * reservation. The new tt has already adopted the old tt's full
+	 * reservation (transferred at job creation), so this only touches the
+	 * snapshot taken before the transfer.
+	 *
+	 * This mapping was the GPU blit's write destination, so tear it down
+	 * with attrs 0 (not DMA_ATTR_SKIP_CPU_SYNC): for non-coherent or
+	 * bounced (SWIOTLB) mappings the device->CPU copy-back / cache sync of
+	 * the freshly copied data happens during unlink, exactly as
+	 * xe_tt_unmap_iova() does. Skipping it would silently drop the
+	 * defragmented data on those configs.
+	 */
+	dma_iova_destroy(dev, &job->copy_iova, job->copy_bytes,
+			 DMA_BIDIRECTIONAL, 0);
+
+	/*
+	 * For each changed run, unlink the old pages (still linked from the
+	 * adopted reservation).
+	 */
+	for (r = 0; r < job->copy.nr_runs; r++) {
+		size_t off = (size_t)job->copy.runs[r].start << PAGE_SHIFT;
+		size_t len = (size_t)job->copy.runs[r].count << PAGE_SHIFT;
+
+		dma_iova_unlink(dev, &xe_tt->iova, off, len,
+				DMA_BIDIRECTIONAL, DMA_ATTR_SKIP_CPU_SYNC);
+	}
+
+	/*
+	 * Relink the freshly copied new pages from the snapshot captured at job
+	 * creation. The destination tt's page array may have been mutated (or
+	 * torn down) by TTM since then, so it is never dereferenced here.
+	 * Borrowed pages are shared with the old tt and stay correctly linked
+	 * for free, so the snapshot only covers the changed runs.
+	 */
+	for (l = 0; l < job->copy.nr_links; l++) {
+		int ret = dma_iova_link(dev, &xe_tt->iova,
+					job->copy.links[l].phys,
+					job->copy.links[l].offset,
+					job->copy.links[l].len,
+					DMA_BIDIRECTIONAL,
+					DMA_ATTR_SKIP_CPU_SYNC);
+		/*
+		 * Point of no failure: the data is already copied and the
+		 * reservation ownership has been transferred. A relink failure
+		 * leaves a hole in the mapping; there is no safe recovery, so
+		 * just warn.
+		 */
+		drm_WARN_ON(&xe->drm, ret);
+	}
+
+	/* Sync the relinked changed runs into the device's view. */
+	for (r = 0; r < job->copy.nr_runs; r++) {
+		size_t off = (size_t)job->copy.runs[r].start << PAGE_SHIFT;
+		size_t len = (size_t)job->copy.runs[r].count << PAGE_SHIFT;
+
+		/*
+		 * Point of no failure (as with the relink above): warn on a
+		 * sync error so a stale IOMMU cache does not fail silently.
+		 */
+		drm_WARN_ON(&xe->drm, dma_iova_sync(dev, &xe_tt->iova, off, len));
+	}
+
+	/*
+	 * All work is synchronous CPU-side IOMMU fixup, so there is no hardware
+	 * fence to wait on; returning NULL makes the scheduler signal the job's
+	 * finished fence immediately.
+	 */
+	return NULL;
+}
+
+static void xe_iova_defrag_job_free(struct xe_dep_job *dep_job)
+{
+	struct xe_iova_defrag_job *job =
+		container_of(dep_job, typeof(*job), dep);
+
+	xe_tt_iova_copy_fini(&job->copy);
+	drm_sched_job_cleanup(&job->dep.drm);
+	kfree(job);
+}
+
+static const struct xe_dep_job_ops xe_iova_defrag_job_ops = {
+	.run_job = xe_iova_defrag_job_run,
+	.free_job = xe_iova_defrag_job_free,
+};
+
 /*
  * xe_tt_iova_transfer - Transfer a full IOVA reservation old_tt -> new_tt.
  *
@@ -1185,7 +1303,6 @@ static int xe_tt_map_iova_copy(struct xe_device *xe, struct ttm_tt *new_tt,
  * folio walk of the new tt keeps xe->mem.dma_mapped_pages[] exact while the new
  * mapping lives, rather than carrying the old tt's stale distribution.
  */
-__maybe_unused
 static void xe_tt_iova_transfer(struct xe_device *xe,
 				struct xe_ttm_tt *new_tt,
 				struct xe_ttm_tt *old_tt)
@@ -1201,6 +1318,158 @@ static void xe_tt_iova_transfer(struct xe_device *xe,
 	old_tt->use_iova = false;
 }
 
+/*
+ * xe_bo_defrag_iova_copy - Run an IOVA defrag move with a packed copy mapping.
+ *
+ * Only the changed (non-borrowed) pages of @new_tt are DMA mapped, packed
+ * contiguously into a temporary reservation of their own, the GPU copy blits
+ * them from the old tt at natural offsets, and a post-copy finalize job adopts
+ * the old tt's full reservation and relinks the changed runs. Returns the
+ * finalize job's finished fence (the fence the move waits on), or an ERR_PTR on
+ * failure with all partial state unwound.
+ */
+static struct dma_fence *
+xe_bo_defrag_iova_copy(struct xe_device *xe, struct xe_migrate *migrate,
+		       struct xe_bo *bo, struct ttm_resource *old_mem,
+		       struct ttm_resource *new_mem, struct ttm_tt *old_tt,
+		       bool handle_system_ccs)
+{
+	struct ttm_tt *new_tt = bo->ttm.ttm;
+	struct xe_ttm_tt *new_xe_tt = container_of(new_tt, struct xe_ttm_tt, ttm);
+	struct xe_ttm_tt *old_xe_tt = container_of(old_tt, struct xe_ttm_tt, ttm);
+	struct drm_sched_entity *entity =
+		xe_dep_scheduler_entity(xe->mem.defrag.iova_sched);
+	struct xe_iova_defrag_job *job;
+	struct dma_fence *copy_fence;
+	struct dma_fence *fence;
+	struct xe_tt_iova_copy copy;
+	int err;
+
+	xe_assert(xe, new_xe_tt->iova_eligible && !new_xe_tt->use_iova);
+	xe_assert(xe, old_xe_tt->use_iova && old_xe_tt->iova_linked);
+
+	err = xe_tt_iova_copy_init(new_tt, old_tt, &copy);
+	if (err)
+		return ERR_PTR(err);
+
+	/*
+	 * TTM fails a defrag move that (re)allocates no chunk, so at least one
+	 * page always differs from the old tt.
+	 */
+	if (XE_WARN_ON(!copy.nr_changed)) {
+		err = -EINVAL;
+		goto err_copy;
+	}
+
+	err = xe_tt_map_iova_copy(xe, new_tt, &copy);
+	if (err)
+		goto err_copy;
+
+	copy_fence = xe_migrate_copy_defrag_iova(migrate, bo, old_mem, new_mem,
+						 old_tt, copy.nr_changed,
+						 handle_system_ccs);
+	if (IS_ERR(copy_fence)) {
+		err = PTR_ERR(copy_fence);
+		goto err_unmap;
+	}
+
+	job = kzalloc(sizeof(*job), GFP_KERNEL);
+	if (!job) {
+		err = -ENOMEM;
+		goto err_fence;
+	}
+
+	job->dep.ops = &xe_iova_defrag_job_ops;
+	job->xe = xe;
+	job->new_tt = new_tt;
+	job->copy_iova = new_xe_tt->iova;
+	job->copy_bytes = (size_t)copy.nr_changed << PAGE_SHIFT;
+	job->copy = copy;
+
+	err = drm_sched_job_init(&job->dep.drm, entity, 1, NULL, 0);
+	if (err)
+		goto err_job;
+
+	err = drm_sched_job_add_dependency(&job->dep.drm,
+					   dma_fence_get(copy_fence));
+	if (err)
+		goto err_job_init;
+
+	/*
+	 * Point of no failure: transfer the old tt's full reservation to the
+	 * new tt. The finalize job (already armed below) destroys the packed
+	 * copy mapping snapshot and relinks the changed runs.
+	 */
+	xe_tt_iova_transfer(xe, new_xe_tt, old_xe_tt);
+	memset(&copy, 0, sizeof(copy)); /* ownership moved to the job */
+
+	drm_sched_job_arm(&job->dep.drm);
+	fence = dma_fence_get(&job->dep.drm.s_fence->finished);
+	drm_sched_entity_push_job(&job->dep.drm);
+
+	dma_fence_put(copy_fence);
+
+	return fence;
+
+err_job_init:
+	drm_sched_job_cleanup(&job->dep.drm);
+err_job:
+	kfree(job);
+err_fence:
+	/*
+	 * The GPU copy into the packed destination mapping was already
+	 * submitted; it must finish before we tear that mapping down below,
+	 * otherwise the blit would fault or scribble on unmapped IOVA. (Reached
+	 * only with a valid, submitted copy_fence; the IS_ERR(copy_fence) case
+	 * jumps straight to err_unmap with no GPU work in flight.)
+	 */
+	dma_fence_wait(copy_fence, false);
+	dma_fence_put(copy_fence);
+err_unmap:
+	dma_iova_unlink(xe->drm.dev, &new_xe_tt->iova, 0,
+			(size_t)copy.nr_changed << PAGE_SHIFT,
+			DMA_BIDIRECTIONAL, DMA_ATTR_SKIP_CPU_SYNC);
+	dma_iova_free(xe->drm.dev, &new_xe_tt->iova);
+	new_xe_tt->use_iova = false;
+err_copy:
+	xe_tt_iova_copy_fini(&copy);
+	return ERR_PTR(err);
+}
+
+/*
+ * xe_bo_defrag_use_iova - Whether a defrag move should use the packed IOVA path.
+ *
+ * Eligible when the move is a defrag (stashed old tt) and the destination tt is
+ * IOVA mapped. The IOVA reservation is transferred to the new backing, so the
+ * device-visible addresses are preserved and no GPU rebind is needed (see
+ * xe_bo_trigger_rebind()); this makes the path worthwhile regardless of BO
+ * size. A flat-CCS aux pass, if needed, is migrated packed alongside the data
+ * (changed pages only), so it does not disqualify the path. Otherwise the
+ * full-mapping defrag path is used.
+ */
+static bool xe_bo_defrag_use_iova(struct ttm_buffer_object *ttm_bo,
+				  struct ttm_tt *old_tt)
+{
+	struct xe_ttm_tt *xe_tt, *old_xe_tt;
+
+	if (!old_tt || !ttm_bo->ttm)
+		return false;
+
+	xe_tt = container_of(ttm_bo->ttm, struct xe_ttm_tt, ttm);
+	old_xe_tt = container_of(old_tt, struct xe_ttm_tt, ttm);
+
+	/*
+	 * The old tt must hold a live IOVA mapping (the packed copy reads its
+	 * IOVA and the finalize job transfers its reservation to the new tt),
+	 * and the new tt must be eligible to take the temporary copy-step
+	 * reservation. Eligibility is a deterministic per-device decision taken
+	 * at tt creation, so for a given BO the old and new tt always agree;
+	 * the explicit old-tt check guards against ever routing a sg-fallback
+	 * old tt into xe_tt_iova_transfer() (which would copy an invalid iova).
+	 */
+	return xe_tt->iova_eligible && old_xe_tt->use_iova;
+}
+
 /*
  * Account ttm pages against the device shrinker's shrinkable and
  * purgeable counts.
@@ -1566,7 +1835,8 @@ static int xe_ttm_io_mem_reserve(struct ttm_device *bdev,
 }
 
 static int xe_bo_trigger_rebind(struct xe_device *xe, struct xe_bo *bo,
-				const struct ttm_operation_ctx *ctx)
+				const struct ttm_operation_ctx *ctx,
+				bool defrag_iova)
 {
 	struct dma_resv_iter cursor;
 	struct dma_fence *fence;
@@ -1585,18 +1855,46 @@ static int xe_bo_trigger_rebind(struct xe_device *xe, struct xe_bo *bo,
 		dma_resv_iter_end(&cursor);
 	}
 
+	/*
+	 * A defrag (@defrag_iova) of IOVA-mapped backing preserves the
+	 * device-visible addresses: the IOVA reservation is transferred from
+	 * the old to the new tt, so the existing GPU PTEs stay valid and the
+	 * BO must not be marked evicted (the rebind paths in xe_exec_ioctl()
+	 * and preempt_rebind_work_func() would otherwise needlessly rebind).
+	 * Preempt fences still need to be triggered, and fault-mode / L2
+	 * flush-optimized configs still need a TLB invalidation below, so only
+	 * the eviction marking is skipped (except on L2 flush-optimized HW,
+	 * where that invalidation zaps the PTEs of a dma-resv VM).
+	 *
+	 * Preempt-fence mode VMs are still marked evicted: for an external BO
+	 * the move's kernel fence lands in the BO's own dma-resv, which only
+	 * the rebind (chaining it into the VM's dma-resv) makes
+	 * preempt_rebind_work_func() and xe_vm_add_compute_exec_queue() wait
+	 * for. Defrag targets 3D (dma-fence mode) workloads, whose exec waits
+	 * on the kernel fences of all external BOs, so the needless rebind of
+	 * compute VMs is accepted rather than teaching the preempt paths to
+	 * wait as well.
+	 */
 	drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
 		struct xe_vm *vm = gpuvm_to_vm(vm_bo->vm);
 		struct drm_gpuva *gpuva;
 
 		if (!xe_vm_in_fault_mode(vm)) {
-			drm_gpuvm_bo_evict(vm_bo, true);
+			if (!defrag_iova || xe_vm_in_preempt_fence_mode(vm))
+				drm_gpuvm_bo_evict(vm_bo, true);
 			/*
 			 * L2 cache may not be flushed, so ensure that is done in
 			 * xe_vm_invalidate_vma() below
 			 */
 			if (!xe_device_is_l2_flush_optimized(xe))
 				continue;
+
+			/*
+			 * The invalidation below zaps the PTEs, so a defrag-IOVA
+			 * BO must be rebound after all.
+			 */
+			if (defrag_iova && !xe_vm_in_preempt_fence_mode(vm))
+				drm_gpuvm_bo_evict(vm_bo, true);
 		}
 
 		if (!idle) {
@@ -1684,9 +1982,11 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 }
 
 /**
- * xe_bo_move_notify - Notify subsystems of a pending move
+ * __xe_bo_move_notify - Notify subsystems of a pending move
  * @bo: The buffer object
  * @ctx: The struct ttm_operation_ctx controlling locking and waits.
+ * @defrag_iova: Whether this is a defrag move of IOVA-mapped backing, which
+ * preserves the device-visible addresses, see xe_bo_trigger_rebind().
  *
  * This function notifies subsystems of an upcoming buffer move.
  * Upon receiving such a notification, subsystems should schedule
@@ -1701,8 +2001,9 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
  * Return: 0 on success, -EINTR or -ERESTARTSYS if interrupted in fault mode,
  * negative error code on error.
  */
-static int xe_bo_move_notify(struct xe_bo *bo,
-			     const struct ttm_operation_ctx *ctx)
+static int __xe_bo_move_notify(struct xe_bo *bo,
+			       const struct ttm_operation_ctx *ctx,
+			       bool defrag_iova)
 {
 	struct ttm_buffer_object *ttm_bo = &bo->ttm;
 	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
@@ -1719,7 +2020,7 @@ static int xe_bo_move_notify(struct xe_bo *bo,
 		return -EINVAL;
 
 	xe_bo_vunmap(bo);
-	ret = xe_bo_trigger_rebind(xe, bo, ctx);
+	ret = xe_bo_trigger_rebind(xe, bo, ctx, defrag_iova);
 	if (ret)
 		return ret;
 
@@ -1742,6 +2043,12 @@ static int xe_bo_move_notify(struct xe_bo *bo,
 	return 0;
 }
 
+static int xe_bo_move_notify(struct xe_bo *bo,
+			     const struct ttm_operation_ctx *ctx)
+{
+	return __xe_bo_move_notify(bo, ctx, false);
+}
+
 /**
  * xe_bo_set_purgeable_shrinker() - Update shrinker accounting for purgeable state
  * @bo: Buffer object
@@ -2831,6 +3138,7 @@ static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct ttm_resource *res = ttm_bo->resource;
 	bool need_ccs = !IS_DGFX(xe) && xe_bo_needs_ccs_pages(bo);
+	bool defrag_iova = xe_bo_defrag_use_iova(ttm_bo, old_tt);
 	struct xe_migrate *migrate;
 	struct dma_fence *fence;
 	int ret;
@@ -2864,13 +3172,17 @@ static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
 	/*
 	 * TTM populated the new tt without xe_ttm_tt_populate(), and frees it
 	 * without xe_ttm_tt_unpopulate() if this fails, so mapping, unmapping
-	 * and accounting it is done here.
+	 * and accounting it is done here. On the packed IOVA path only the
+	 * changed pages are mapped, for the copy, and the finalize job
+	 * establishes the full mapping.
 	 */
-	ret = xe_tt_map(xe, ttm_bo->ttm);
-	if (ret)
-		return ret;
+	if (!defrag_iova) {
+		ret = xe_tt_map(xe, ttm_bo->ttm);
+		if (ret)
+			return ret;
+	}
 
-	ret = xe_bo_move_notify(bo, ctx);
+	ret = __xe_bo_move_notify(bo, ctx, defrag_iova);
 	if (ret)
 		goto err_unmap;
 
@@ -2883,7 +3195,12 @@ static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
 	else
 		xe_pm_runtime_get_noresume(xe);
 
-	fence = xe_migrate_copy_defrag(migrate, bo, res, res, old_tt, need_ccs);
+	if (defrag_iova)
+		fence = xe_bo_defrag_iova_copy(xe, migrate, bo, res, res, old_tt,
+					       need_ccs);
+	else
+		fence = xe_migrate_copy_defrag(migrate, bo, res, res, old_tt,
+					       need_ccs);
 	xe_pm_runtime_put(xe);
 	if (IS_ERR(fence)) {
 		ret = PTR_ERR(fence);
@@ -2908,7 +3225,8 @@ static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
 	return 0;
 
 err_unmap:
-	xe_tt_unmap(xe, ttm_bo->ttm);
+	if (!defrag_iova)
+		xe_tt_unmap(xe, ttm_bo->ttm);
 	return ret;
 }
 
@@ -3437,6 +3755,16 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 	 * same tt.
 	 */
 	xe_bo_lock(bo, false);
+
+	/*
+	 * A defrag move may still be in flight: its GPU copy writes through
+	 * the tt's DMA mapping and, on the IOVA path, its finalize job relinks
+	 * pages into the tt's reservation. Neither takes the bo lock, so let
+	 * them finish before tearing the mapping down.
+	 */
+	dma_resv_wait_timeout(ttm_bo->base.resv, DMA_RESV_USAGE_KERNEL, false,
+			      MAX_SCHEDULE_TIMEOUT);
+
 	tt = ttm_bo->ttm;
 	if (tt) {
 		struct xe_ttm_tt *xe_tt = container_of(tt, typeof(*xe_tt), ttm);
-- 
2.34.1

