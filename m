Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67600606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b+wmw2AL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE29310FEDF;
	Wed, 16 Dec 2026 05:45:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 972BC10F7E0;
 Wed, 16 Dec 2026 05:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399898; x=1828935898;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wqbxMeblroSbBBxWzf8Qp6HgZjsmy0abGWfhWFg6X9o=;
 b=b+wmw2ALfSCHy55IuCMG+JJLtG93Da5jn535xsY7J/ZnWW2sh08zGwWe
 KKolql94pABChakfBu5xjyB7OzXd59lXaogPUcK5glhhoyCZJNMrGs9K9
 dZekt3aPO/R8ux8UZuznsltxTJ3lk6F1tbmYdkBR+itDNl4cdqUt6DOP0
 NRu0QlTe4ILp0+il46OCDg5PaotzkjB/m4v0Qnv+zpsvpieYzbtkRktIs
 gkKCz62y2on+VPVXoQzE5dkNtTSct73pynho/X+gjMnMjfND4RZ0kPs9S
 PsRqb8lGwqtmhf8Qq34bzxKNFABhT5850UhHaWr15PBZNMj9msSrkAkBd w==;
X-CSE-ConnectionGUID: BXWFkbg1TRSxL3g6CcJ/pg==
X-CSE-MsgGUID: kyKVsoaXT6uuJGT5puzSoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354600"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354600"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: f+F7qWMWSyC6QT5MZSt6RA==
X-CSE-MsgGUID: r93O1vdZRsOcVbrhUcbfJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339221"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:36 -0800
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
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: [PATCH v9 15/29] drm/xe: Add a page defragmentation worker
Date: Tue, 15 Dec 2026 21:44:15 -0800
Message-Id: <20261216054429.1443990-16-matthew.brost@intel.com>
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

BOs whose backing TT pages were allocated below the device's beneficial
order are added to a per-device defrag list. Add a delayed worker that
periodically walks this list and re-backs each BO with beneficial-order
pages via ttm_bo_defrag(), improving TLB efficiency for long-lived
objects that were initially allocated under memory pressure.

Since the worker upgrades sub-optimal pages later, have Xe populates back
off reclaim at the beneficial order, keeping reclaim and compaction stalls
out of the foreground.

Each BO is defragmented in three phases so the expensive beneficial-order
allocations happen outside the BO dma-resv lock:

 1. Under the lock, re-check eligibility, capture the tt cpu-caching and
    size the preallocation from ttm_tt_suboptimal_pages(), bounded by
    the run budget.
 2. Drop the lock and preallocate that many beneficial-order chunks via
    ttm_pool_prealloc_fill(); reclaim/compaction stalls and the cpu
    caching change both happen here.
 3. Re-take the lock, re-check, and call ttm_bo_defrag() consuming the
    preallocation. Any shortfall keeps the old backing for the remaining
    regions, so the BO-lock hold time is copy-bound; the BO is requeued
    for a later pass.

The worker is kicked when the list first transitions to non-empty and
reschedules itself while work remains. On a failed pass it backs off
exponentially (XE_BO_DEFRAG_INTERVAL_MS up to
XE_BO_DEFRAG_INTERVAL_MAX_MS) and retries the whole list later; the
interval is reset to the default on the next fresh enqueue. The worker
stops scheduling once the list drains.

To avoid stalling concurrent active work when many BOs (or one very large
BO) become eligible at once, cap the number of newly installed bytes per
run to XE_BO_DEFRAG_SIZE_LIMIT and reschedule. Only the preallocated
chunks a defrag actually installs are charged - chunks shared with the
old backing are free - so the budget tracks real defrag work and an
object larger than the budget is upgraded in budget-sized slices across
runs.

The worker is paused across suspend / FLR, re-armed on runtime resume,
skips wedged devices and is stopped on shutdown and driver unbind.

v7:
 - Rebase on ttm_bo_defrag change (Natalie)
 - Drop RB as enough has changed
v8:
 - Queue the worker on system_dfl_long_wq (Sashiko)
 - Wait for queued defrag copies when suspending (Sashiko)
 - Make defrag suspend / resume nest (Sashiko)
 - Print ret as an integer in the debug message (Sashiko)
v9:
 - Don't wait for queued copies on a wedged device, a PCI reset
   prepare could block forever (Sashiko)
 - Reschedule the worker if it runs during a runtime PM transition
   rather than lose the kick, run it without runtime PM (Sashiko)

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
---
 drivers/gpu/drm/xe/xe_bo.c           | 473 ++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_bo.h           |   6 +-
 drivers/gpu/drm/xe/xe_device.c       |  25 +-
 drivers/gpu/drm/xe/xe_device_types.h |  20 ++
 drivers/gpu/drm/xe/xe_pm.c           |  12 +
 5 files changed, 527 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index f69b8702a990..844e419305c3 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -9,6 +9,7 @@
 #include <linux/nodemask.h>
 #include <linux/nospec.h>
 #include <linux/percpu.h>
+#include <linux/pm_runtime.h>
 
 #include <drm/drm_drv.h>
 #include <drm/drm_dumb_buffers.h>
@@ -35,6 +36,7 @@
 #include "xe_pat.h"
 #include "xe_pm.h"
 #include "xe_preempt_fence.h"
+#include "xe_printk.h"
 #include "xe_pxp.h"
 #include "xe_res_cursor.h"
 #include "xe_shrinker.h"
@@ -46,6 +48,34 @@
 #include "xe_vram_types.h"
 #include "xe_wedge.h"
 
+/*
+ * Maximum number of bytes of newly (re)allocated backing the defrag worker will
+ * produce in a single run before yielding and rescheduling itself.
+ *
+ * A defrag move synchronously reallocates and re-copies a BO's backing store,
+ * which is not free. If a large number of BOs (or one very large BO) become
+ * eligible at once (e.g. after a burst of memory pressure), processing them all
+ * in one worker run would hold things up for a long, unbounded stretch and can
+ * visibly starve concurrent active work (e.g. a large FPS drop). Instead, cap
+ * the bytes actually upgraded per run and requeue, spreading the defrag effort
+ * out over time so it stays in the background and yields to userspace progress.
+ * Only pages a move truly reallocates are charged; pages harvested from the old
+ * backing are free, so an object larger than the budget is upgraded in
+ * budget-sized slices across runs.
+ */
+#define XE_BO_DEFRAG_SIZE_LIMIT			SZ_32M
+
+/* Default delay before (re)running the defrag worker, in milliseconds. */
+#define XE_BO_DEFRAG_INTERVAL_MS		25
+
+/*
+ * Upper bound for the (exponentially backed off) defrag worker interval, in
+ * milliseconds, so repeated failures don't push the retry arbitrarily far out.
+ */
+#define XE_BO_DEFRAG_INTERVAL_MAX_MS		15000	/* 15 seconds */
+
+static void xe_bo_defrag_worker(struct work_struct *w);
+
 const char *const xe_mem_type_to_name[TTM_NUM_MEM_TYPES]  = {
 	[XE_PL_SYSTEM] = "system",
 	[XE_PL_TT] = "gtt",
@@ -730,9 +760,12 @@ static struct ttm_tt *xe_ttm_tt_create(struct ttm_buffer_object *ttm_bo,
 	return tt;
 }
 
+static bool xe_bo_defrag_supported(struct xe_device *xe);
+
 static int xe_ttm_tt_populate(struct ttm_device *ttm_dev, struct ttm_tt *tt,
 			      struct ttm_operation_ctx *ctx)
 {
+	struct xe_device *xe = ttm_to_xe_device(ttm_dev);
 	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
 	int err;
 
@@ -744,6 +777,13 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm_dev, struct ttm_tt *tt,
 	    !(tt->page_flags & TTM_TT_FLAG_EXTERNAL_MAPPABLE))
 		return 0;
 
+	/*
+	 * Back off reclaim at the beneficial order: the defrag worker upgrades
+	 * sub-optimal pages later, with the beneficial-order allocations done
+	 * outside of any lock.
+	 */
+	ctx->beneficial_reclaim_backoff = xe_bo_defrag_supported(xe);
+
 	if (ttm_tt_is_backed_up(tt) && !xe_tt->purgeable) {
 		err = ttm_tt_restore(ttm_dev, tt, ctx);
 	} else {
@@ -1186,17 +1226,179 @@ int xe_ttm_bo_purge(struct ttm_buffer_object *ttm_bo, struct ttm_operation_ctx *
 	return 0;
 }
 
+static void xe_bo_defrag_fini_early(void *arg)
+{
+	struct xe_device *xe = arg;
+
+	disable_delayed_work_sync(&xe->mem.defrag.worker);
+}
+
+static void xe_bo_defrag_fini(void *arg)
+{
+	struct xe_device *xe = arg;
+
+	disable_delayed_work_sync(&xe->mem.defrag.worker);
+
+	/*
+	 * A defragmented BO's old tt is released through a resource-less TTM
+	 * ghost, which eviction at unbind can't find. With the worker disabled,
+	 * all such ghosts have already been queued for delayed destruction, so
+	 * flush it to tear down the old tt's DMA mappings before the device
+	 * goes away.
+	 */
+	flush_workqueue(xe->ttm.wq);
+}
+
 /**
  * xe_bo_defrag_init_early() - Initialize the device defrag BO tracking
  * @xe: The xe device
  *
- * Initialize the list and lock used to track BOs whose backing TT
- * pages were allocated at a sub-optimal order.
+ * Initialize the list, lock and delayed worker used to track and
+ * defragment BOs whose backing TT pages were allocated at a sub-optimal order.
+ *
+ * Return: 0 on success, negative error code on failure.
  */
-void xe_bo_defrag_init_early(struct xe_device *xe)
+int xe_bo_defrag_init_early(struct xe_device *xe)
 {
 	spin_lock_init(&xe->mem.defrag.lock);
 	INIT_LIST_HEAD(&xe->mem.defrag.list);
+	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+	INIT_DELAYED_WORK(&xe->mem.defrag.worker, xe_bo_defrag_worker);
+
+	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini_early, xe);
+}
+
+/**
+ * xe_bo_defrag_init() - Register defrag worker teardown
+ * @xe: The xe device
+ *
+ * Register the devm action that disables and drains the defrag worker on
+ * device teardown. This must be called after xe_migrate_init() so that, with
+ * devm's reverse-order cleanup, the worker is stopped before the migrate
+ * contexts it relies on (via xe_bo_defrag_one() -> ttm_bo_defrag() ->
+ * xe_bo_defrag() -> xe_migrate_copy_defrag()) are torn down.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int xe_bo_defrag_init(struct xe_device *xe)
+{
+	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
+}
+
+/*
+ * Queue the defrag worker at the current interval. Called under
+ * @mem.defrag.lock so it cannot race xe_bo_defrag_suspend() setting
+ * @mem.defrag.suspended and cancelling the worker. A @kick (list became
+ * non-empty or the device resumed) uses mod_delayed_work() so that it pulls in
+ * a pending, backed-off timer rather than leaving it in place.
+ */
+static void xe_bo_defrag_schedule_locked(struct xe_device *xe, bool kick)
+{
+	unsigned long delay;
+
+	lockdep_assert_held(&xe->mem.defrag.lock);
+
+	if (xe->mem.defrag.suspended)
+		return;
+
+	delay = msecs_to_jiffies(xe->mem.defrag.interval_ms);
+	if (kick)
+		mod_delayed_work(system_dfl_long_wq, &xe->mem.defrag.worker,
+				 delay);
+	else
+		queue_delayed_work(system_dfl_long_wq, &xe->mem.defrag.worker,
+				   delay);
+}
+
+static void xe_bo_defrag_kick_locked(struct xe_device *xe)
+{
+	lockdep_assert_held(&xe->mem.defrag.lock);
+
+	if (list_empty(&xe->mem.defrag.list))
+		return;
+
+	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+	xe_bo_defrag_schedule_locked(xe, true);
+}
+
+/**
+ * xe_bo_defrag_suspend() - Stop the defragmentation worker for suspend / FLR
+ * @xe: xe device instance
+ *
+ * Block the defrag worker from being queued, wait for any running instance to
+ * finish and for the GPU copies it queued to complete, so no defrag move is in
+ * flight while the device is being suspended or reset. Calls nest; each one is
+ * undone by one xe_bo_defrag_resume().
+ */
+void xe_bo_defrag_suspend(struct xe_device *xe)
+{
+	struct xe_tile *tile;
+	u8 id;
+
+	scoped_guard(spinlock, &xe->mem.defrag.lock)
+		xe->mem.defrag.suspended++;
+
+	cancel_delayed_work_sync(&xe->mem.defrag.worker);
+
+	if (!xe_bo_defrag_supported(xe))
+		return;
+
+	/*
+	 * Not on a wedged device, which includes one being prepared for a PCI
+	 * reset: the hardware may be hung, and the GT reset that would complete
+	 * a hung copy is skipped while wedged, so the wait might never end.
+	 */
+	if (xe_wedged(xe))
+		return;
+
+	/*
+	 * The worker only queues the GPU copy of a defrag move. A copy killed
+	 * by a reset would leave the BO with uncopied backing, so let the
+	 * queued ones finish.
+	 */
+	for_each_tile(tile, xe, id)
+		xe_tile_migrate_wait(tile);
+}
+
+/**
+ * xe_bo_defrag_resume() - Re-enable the defragmentation worker
+ * @xe: xe device instance
+ *
+ * Undo one xe_bo_defrag_suspend() after system resume or FLR (or an aborted
+ * suspend). Once the last one is undone, re-arm the worker if BOs are still
+ * pending.
+ */
+void xe_bo_defrag_resume(struct xe_device *xe)
+{
+	guard(spinlock)(&xe->mem.defrag.lock);
+
+	if (XE_WARN_ON(!xe->mem.defrag.suspended))
+		return;
+
+	if (--xe->mem.defrag.suspended)
+		return;
+
+	xe_bo_defrag_kick_locked(xe);
+}
+
+/**
+ * xe_bo_defrag_kick() - Re-arm the defragmentation worker
+ * @xe: xe device instance
+ *
+ * The defrag worker bails without rescheduling when the device is runtime
+ * suspended. Call this when the device becomes runtime active again (runtime
+ * resume, or a failed runtime suspend) so the worker is re-armed if BOs are
+ * still pending, rather than polling a wakeup timer while suspended. The worker
+ * copes with running before the PM core has marked the device active, so this
+ * can be called from within the runtime PM callbacks. A no-op if the tracking
+ * list is empty (the next xe_bo_defrag_add() will kick the worker) or while
+ * xe_bo_defrag_suspend() is in effect.
+ */
+void xe_bo_defrag_kick(struct xe_device *xe)
+{
+	guard(spinlock)(&xe->mem.defrag.lock);
+
+	xe_bo_defrag_kick_locked(xe);
 }
 
 /*
@@ -1257,9 +1459,14 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
 	if (!list_empty(&bo->defrag_link))
 		return;
 
-	scoped_guard(spinlock, &xe->mem.defrag.lock) {
-		if (list_empty(&bo->defrag_link))
-			list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
+	guard(spinlock)(&xe->mem.defrag.lock);
+	if (list_empty(&bo->defrag_link)) {
+		/* Kick the worker when the list transitions to non-empty. */
+		bool kick = list_empty(&xe->mem.defrag.list);
+
+		list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
+		if (kick)
+			xe_bo_defrag_kick_locked(xe);
 	}
 }
 
@@ -1306,6 +1513,260 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
 		xe_bo_defrag_remove(bo);
 }
 
+/*
+ * Attempt to defragment a single BO by re-backing its sub-optimal regions with
+ * beneficial-order pages via ttm_bo_defrag(). @budget bounds how many bytes of
+ * new pages may be installed; the rest of the object keeps sharing its current
+ * backing, and the BO stays flagged for a later pass. On return *@consumed
+ * holds the bytes actually installed (0 on failure or when nothing needed
+ * upgrading). *@needs_more is set to true when the defrag succeeded but the BO
+ * still has sub-beneficial backing (partial upgrade) and should be revisited;
+ * it is computed under the BO lock so the caller does not need to re-inspect
+ * bo->ttm.ttm after the lock is dropped. Returns 0 if the BO no longer needs
+ * to be tracked (either defragmented or no longer eligible), or a negative
+ * error code if the attempt should be retried later.
+ *
+ * The beneficial-order pages are allocated, possibly stalling in reclaim and
+ * compaction, without the BO lock held, so the lock is only held for the
+ * (GPU-bound) copy setup:
+ *
+ *  1. Under the lock, re-check eligibility and size the preallocation from the
+ *     sub-optimal page count, bounded by @budget.
+ *  2. Drop the lock and preallocate the beneficial-order chunks.
+ *  3. Re-take the lock, re-check, and defrag consuming the preallocation. Any
+ *     shortfall keeps the old backing for those regions; the BO is requeued.
+ */
+static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
+			    u64 budget, u64 *consumed, bool *needs_more)
+{
+	struct ttm_operation_ctx ctx = {};
+	struct ttm_buffer_object *ttm_bo = &bo->ttm;
+	struct ttm_pool *pool = &ttm_bo->bdev->pool;
+	struct ttm_pool_prealloc pp = {};
+	enum ttm_caching caching;
+	unsigned int order, want;
+	pgoff_t suboptimal;
+	int ret = 0;
+
+	*consumed = 0;
+	*needs_more = false;
+
+	order = ttm_pool_prealloc_order(pool);
+
+	xe_bo_lock(bo, false);
+	if (!xe_bo_needs_defrag(bo))
+		goto remove;
+
+	caching = ttm_bo->ttm->caching;
+	suboptimal = min_t(u64, ttm_tt_suboptimal_pages(ttm_bo->ttm),
+			   budget >> PAGE_SHIFT);
+	want = order ? DIV_ROUND_UP(suboptimal, 1UL << order) : 0;
+
+	/*
+	 * Nothing that could be upgraded: drop the BO rather than retry it
+	 * forever. It is re-added if a later populate backs it sub-optimally
+	 * again.
+	 */
+	if (!want)
+		goto remove;
+	xe_bo_unlock(bo);
+
+	ret = ttm_pool_prealloc_fill(pool, caching, &pp, want);
+	if (ret)
+		goto out;
+	if (!pp.count) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	xe_bo_lock(bo, false);
+	if (!xe_bo_needs_defrag(bo))
+		goto remove;
+
+	/*
+	 * On success the BO is dropped from the defrag list unless only part of
+	 * it was upgraded. On failure the BO keeps its original backing and
+	 * stays on the list for a later retry.
+	 */
+	ret = ttm_bo_defrag(ttm_bo, &ctx, &pp);
+	if (!ret) {
+		*consumed = (u64)pp.used << (pp.order + PAGE_SHIFT);
+		*needs_more = ttm_tt_is_beneficial_order_failed(ttm_bo->ttm);
+	}
+
+	xe_dbg(xe, "Defrag attempt on BO size=%zu: ret=%d consumed=%llu\n",
+	       xe_bo_size(bo), ret, *consumed);
+	xe_bo_unlock(bo);
+	goto out;
+
+remove:
+	xe_bo_defrag_remove(bo);
+	xe_bo_unlock(bo);
+out:
+	ttm_pool_prealloc_fini(pool, &pp);
+	return ret;
+}
+
+static void xe_bo_defrag_worker(struct work_struct *w)
+{
+	struct delayed_work *dwork = to_delayed_work(w);
+	struct xe_device *xe =
+		container_of(dwork, struct xe_device, mem.defrag.worker);
+	u64 defrag_bytes = 0;
+	bool requeue = false;
+	int idx, rpm;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return;
+
+	/* Never resume from here. Without runtime PM the device stays powered. */
+	rpm = pm_runtime_get_if_active(xe->drm.dev);
+	if (!rpm) {
+		/*
+		 * The device is runtime suspended: do not spin a wakeup timer,
+		 * the worker is re-armed via xe_bo_defrag_kick() once the
+		 * device is runtime active again (runtime resume or a failed
+		 * runtime suspend), so tracked BOs are picked up without
+		 * polling while suspended.
+		 *
+		 * Otherwise it is in transition. That kick is issued from
+		 * within the runtime PM callbacks, before the PM core marks the
+		 * device active, and may be what got us here, so retry rather
+		 * than lose it.
+		 */
+		if (!pm_runtime_status_suspended(xe->drm.dev)) {
+			guard(spinlock)(&xe->mem.defrag.lock);
+
+			xe_bo_defrag_schedule_locked(xe, false);
+		}
+		drm_dev_exit(idx);
+		return;
+	}
+
+	/*
+	 * A wedged device (declared wedged or prepared for a PCI reset) skips
+	 * GPU submission, so a defrag move would commit uncopied backing and
+	 * free the old pages. Leave the BOs alone; retry with backoff if the
+	 * wedge may clear (PCI error recovery), stop if it is permanent.
+	 */
+	if (xe_wedged(xe)) {
+		if (!xe_wedged_permanent(xe)) {
+			guard(spinlock)(&xe->mem.defrag.lock);
+
+			xe->mem.defrag.interval_ms =
+				min(xe->mem.defrag.interval_ms * 2,
+				    (unsigned int)XE_BO_DEFRAG_INTERVAL_MAX_MS);
+			xe_bo_defrag_schedule_locked(xe, false);
+		}
+		goto out;
+	}
+
+	/*
+	 * Process at most XE_BO_DEFRAG_SIZE_LIMIT bytes of newly (re)allocated
+	 * backing per run rather than draining the whole list in one go. Only
+	 * the pages a move actually reallocates are charged - pages harvested
+	 * (borrowed) from the old backing are free and do not count - so the
+	 * budget tracks real defrag work. A single object larger than the
+	 * budget is upgraded in slices across successive runs. Each defrag is
+	 * synchronous and relatively expensive, so bounding the work per run
+	 * keeps the worker from monopolising resources and lets concurrent
+	 * active work make progress; any remaining work is handled by a
+	 * follow-up run scheduled below.
+	 */
+	while (defrag_bytes < XE_BO_DEFRAG_SIZE_LIMIT) {
+		struct xe_bo *first, *bo;
+		u64 consumed = 0;
+		bool needs_more = false;
+		int ret;
+
+		scoped_guard(spinlock, &xe->mem.defrag.lock) {
+			bool again;
+
+			/* Progress, reset interval */
+			if (defrag_bytes)
+				xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+
+			do {
+				first = list_first_entry_or_null(&xe->mem.defrag.list,
+								 struct xe_bo,
+								 defrag_link);
+				bo = first ? xe_bo_get_unless_zero(first) : NULL;
+				again = first && !bo;
+				if (again)
+					list_del_init(&first->defrag_link);
+			} while (again);
+		}
+
+		if (!bo)
+			break;
+
+		/*
+		 * Bound the per-BO move to the run's remaining byte budget. A
+		 * large object is upgraded in budget-sized slices across runs;
+		 * the slices already upgraded come back as free already-
+		 * beneficial harvests, so each run only spends budget on new
+		 * forward progress.
+		 */
+		ret = xe_bo_defrag_one(xe, bo, XE_BO_DEFRAG_SIZE_LIMIT - defrag_bytes,
+				       &consumed, &needs_more);
+		defrag_bytes += consumed;
+
+		if (ret || needs_more) {
+			scoped_guard(spinlock, &xe->mem.defrag.lock) {
+				if (ret)
+					/*
+					 * Abort the pass and retry the whole
+					 * list later, backing off exponentially
+					 * on every failure.
+					 */
+					xe->mem.defrag.interval_ms =
+						min(xe->mem.defrag.interval_ms * 2,
+						    (unsigned int)XE_BO_DEFRAG_INTERVAL_MAX_MS);
+				else
+					/* Progress, reset interval */
+					xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+			}
+
+			xe_bo_put(bo);
+			requeue = true;
+			break;
+		}
+
+		xe_bo_put(bo);
+	}
+
+	/*
+	 * Decide whether to reschedule:
+	 *
+	 *  - The loop hit its per-run limit (defrag_bytes >=
+	 *    XE_BO_DEFRAG_SIZE_LIMIT): we stopped early to spread the work out,
+	 *    so requeue at the default interval (reset here since this run made
+	 *    progress) whenever the list still has entries.
+	 *
+	 *  - The loop aborted on a failed defrag (requeue): retry later at the
+	 *    backed-off interval computed above.
+	 *
+	 *  - The loop drained the list (broke on the empty list): nothing left to
+	 *    do, so stop scheduling. A fresh enqueue will kick the worker again.
+	 */
+	if (defrag_bytes >= XE_BO_DEFRAG_SIZE_LIMIT) {
+		guard(spinlock)(&xe->mem.defrag.lock);
+
+		xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+		if (!list_empty(&xe->mem.defrag.list))
+			xe_bo_defrag_schedule_locked(xe, false);
+	} else if (requeue) {
+		guard(spinlock)(&xe->mem.defrag.lock);
+
+		xe_bo_defrag_schedule_locked(xe, false);
+	}
+
+out:
+	if (rpm > 0)
+		xe_pm_runtime_put(xe);
+	drm_dev_exit(idx);
+}
+
 static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 		      struct ttm_operation_ctx *ctx,
 		      struct ttm_resource *new_mem,
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index f6b8b71228c6..ff99bed7089b 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -232,7 +232,11 @@ void xe_bo_unpin_external(struct xe_bo *bo);
 void xe_bo_unpin(struct xe_bo *bo);
 void xe_bo_pin_account(struct xe_bo *bo);
 void xe_bo_unpin_account(struct xe_bo *bo);
-void xe_bo_defrag_init_early(struct xe_device *xe);
+int xe_bo_defrag_init_early(struct xe_device *xe);
+int xe_bo_defrag_init(struct xe_device *xe);
+void xe_bo_defrag_suspend(struct xe_device *xe);
+void xe_bo_defrag_resume(struct xe_device *xe);
+void xe_bo_defrag_kick(struct xe_device *xe);
 int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 		   struct drm_exec *exec);
 
diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 562ff2725e98..8d64b651f4de 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -609,7 +609,9 @@ int xe_device_init_early(struct xe_device *xe)
 	if (err)
 		return err;
 
-	xe_bo_defrag_init_early(xe);
+	err = xe_bo_defrag_init_early(xe);
+	if (err)
+		return err;
 
 	xe->preempt_fence_wq = alloc_ordered_workqueue("xe-preempt-fence-wq",
 						       WQ_MEM_RECLAIM);
@@ -1131,6 +1133,15 @@ int xe_device_probe(struct xe_device *xe)
 	if (err)
 		return err;
 
+	/*
+	 * Register the defrag worker teardown now that the migrate contexts it
+	 * depends on are initialized, so devm's reverse-order cleanup stops the
+	 * worker before those contexts are torn down.
+	 */
+	err = xe_bo_defrag_init(xe);
+	if (err)
+		return err;
+
 	err = xe_pagefault_init(xe);
 	if (err)
 		return err;
@@ -1252,6 +1263,9 @@ void xe_device_shutdown(struct xe_device *xe)
 
 	xe_hwmon_unregister(xe);
 
+	/* No defrag moves (GPU copies) across GT shutdown and FLR. */
+	xe_bo_defrag_suspend(xe);
+
 	xe_display_shutdown(xe);
 
 	xe_irq_suspend(xe);
@@ -1519,9 +1533,12 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 	u8 id;
 	int err;
 
+	/* No defrag moves (GPU copies) while suspending or across FLR. */
+	xe_bo_defrag_suspend(xe);
+
 	err = xe_pxp_pm_suspend(xe->pxp);
 	if (err)
-		return err;
+		goto err_defrag;
 
 	xe_late_bind_pm_suspend(&xe->late_bind);
 
@@ -1569,6 +1586,8 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 	xe_display_pm_resume(xe);
 	xe_pxp_pm_resume(xe->pxp);
 	xe_hwmon_suspend_abort(xe);
+err_defrag:
+	xe_bo_defrag_resume(xe);
 	return err;
 }
 
@@ -1666,5 +1685,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 	xe_late_bind_pm_resume(&xe->late_bind);
 	xe_hwmon_resume(xe, false);
 
+	xe_bo_defrag_resume(xe);
+
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 48a544dc93ff..3c6c09401f74 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -344,6 +344,26 @@ struct xe_device {
 			spinlock_t lock;
 			/** @mem.defrag.list: List of struct xe_bo defrag_link. */
 			struct list_head list;
+			/**
+			 * @mem.defrag.worker: Delayed worker that walks
+			 * @mem.defrag.list trying to reallocate BO backing
+			 * store at the device's beneficial order.
+			 */
+			struct delayed_work worker;
+			/**
+			 * @mem.defrag.interval_ms: Reschedule interval for
+			 * @mem.defrag.worker, in milliseconds.
+			 */
+			unsigned int interval_ms;
+			/**
+			 * @mem.defrag.suspended: Number of
+			 * xe_bo_defrag_suspend() calls not yet undone by
+			 * xe_bo_defrag_resume(). While non-zero the device is
+			 * suspending, suspended or undergoing FLR and
+			 * @mem.defrag.worker must not be queued. Protected by
+			 * @mem.defrag.lock.
+			 */
+			unsigned int suspended;
 		} defrag;
 	} mem;
 
diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index 19a46f3907fa..2aa99bf2c4db 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -387,6 +387,8 @@ static int xe_pm_notifier_callback(struct notifier_block *nb,
 		struct xe_validation_ctx ctx;
 
 		reinit_completion(&xe->pm_block);
+		/* Don't defrag BOs we are about to evict or tear down under. */
+		xe_bo_defrag_suspend(xe);
 		if (!xe_pm_needs_bo_evict(xe, action == PM_HIBERNATION_PREPARE))
 			break;
 
@@ -414,6 +416,8 @@ static int xe_pm_notifier_callback(struct notifier_block *nb,
 	case PM_POST_SUSPEND:
 		complete_all(&xe->pm_block);
 		xe_pm_wake_rebind_workers(xe);
+		/* Also covers a suspend aborted after PM_*_PREPARE. */
+		xe_bo_defrag_resume(xe);
 		if (!xe_pm_needs_bo_evict(xe, action == PM_POST_HIBERNATION))
 			break;
 
@@ -612,6 +616,12 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
 	xe_pxp_pm_resume(xe->pxp);
 	xe_hwmon_suspend_abort(xe);
 out:
+	/*
+	 * The runtime PM core puts the device back to active without calling
+	 * xe_pm_runtime_resume(), so re-arm a defrag worker that bailed while
+	 * we were suspending.
+	 */
+	xe_bo_defrag_kick(xe);
 	xe_rpm_lockmap_release(xe);
 	xe_pm_write_callback_task(xe, NULL);
 	return err;
@@ -700,6 +710,8 @@ int xe_pm_runtime_resume(struct xe_device *xe)
 	if (IS_VF_CCS_READY(xe))
 		xe_sriov_vf_ccs_register_context(xe);
 
+	xe_bo_defrag_kick(xe);
+
 out:
 	xe_rpm_lockmap_release(xe);
 	xe_pm_write_callback_task(xe, NULL);
-- 
2.34.1

