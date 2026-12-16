Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD90E606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UMQZLEBk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CA5D10FF0B;
	Wed, 16 Dec 2026 05:46:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6852810F695;
 Wed, 16 Dec 2026 05:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399914; x=1828935914;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QN7il8LuLsCYaEsbSTZtYiIl5Ltnv3bPvNm1gmlxL2c=;
 b=UMQZLEBkEJU0RHh967UpA4BufVohz0nCEozPFjwsmNiYam4qnOreHlbr
 TpM6ePizK4gdc4CBdDxH8HGnl5B26gAIcR8z6/gznhO1o2vCnB/6yQwhd
 1LgI4p7BzduiRDvtxQ4jgxdV4l+Emo9dtAlwIWvJ+K3SyFPJfkaIvsZNr
 mWtQRrpD18uHRZvg6zZQ44GcndXWqx62vT1juUmmxT50pxPTExe2KbDRw
 dtO8I4TPli9CwOWC6tVqZ/DpXXvoaU8dww2Zew+Z+DtfeIXg+dmTdgWNc
 n23Lugpu6Rb1whFjye8xLyUnlkNssyu0XjUp3CZz48enNeCO8xQ5fhZC6 A==;
X-CSE-ConnectionGUID: tWhzuYr8QMCO7FfjANukFw==
X-CSE-MsgGUID: 7Mb3fvusQmSg7S1qPgYxLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354663"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354663"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:38 -0800
X-CSE-ConnectionGUID: /o7ZhRPgTDmBnO1kKNYPfw==
X-CSE-MsgGUID: ez3BRFPWSuGcVlxFwuih2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339266"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Matthew Auld <matthew.auld@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 29/29] drm/xe: Make BO defrag tunables configurable via
 sysfs
Date: Tue, 15 Dec 2026 21:44:29 -0800
Message-Id: <20261216054429.1443990-30-matthew.brost@intel.com>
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

The BO defrag per-run size limit, default worker interval and maximum
backed off worker interval are currently fixed at build time via
Kconfig. Tuning them requires a rebuild, which makes experimenting with
defrag behaviour on a running system painful.

Add defrag_size_limit, defrag_interval_ms and defrag_interval_max_ms
device sysfs attributes, defaulting to the Kconfig values. Writes are
validated against the Kconfig ranges, the size limit must be 2M aligned,
and the default interval may not exceed the maximum interval. Lowering
the size limit below 2M (compiling out defrag) remains a build time only
decision, so the attributes are only exposed when defrag is supported.

Also add a defrag_mode attribute to switch defrag at runtime for quick
A/B comparisons. "on" (default) runs the worker with new allocations
backing off reclaim at beneficial order. "off_backoff" stops the worker
but keeps the reclaim backoff, isolating the cost of the worker itself.
"off" stops the worker and makes new allocations take beneficial-order
pages up front, as if defrag were not supported. BOs are still tracked
in either off mode, so switching back on kicks the worker to upgrade any
that remain sub-optimal.

Report the runtime values in the bo_defrag debugfs entry.

v6:
 - Add defrag_enabled to toggle defrag at runtime for A/B comparisons

v7:
 - Replace defrag_enabled with tri-state defrag_mode (on, off_backoff,
   off)
v8:
 - Stop the worker's budget loop when suspended or switched off
   (Sashiko)

Cc: Carlos Santa <carlos.santa@intel.com>
Cc: Ryan Neph <ryanneph@google.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/Kconfig.profile   |   9 +-
 drivers/gpu/drm/xe/xe_bo.c           | 207 ++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_bo.h           |   7 +
 drivers/gpu/drm/xe/xe_device_sysfs.c | 166 +++++++++++++++++++++
 drivers/gpu/drm/xe/xe_device_types.h |  47 +++++-
 5 files changed, 409 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
index 32bc358e6968..ea46e34e3957 100644
--- a/drivers/gpu/drm/xe/Kconfig.profile
+++ b/drivers/gpu/drm/xe/Kconfig.profile
@@ -115,7 +115,9 @@ config DRM_XE_BO_DEFRAG_SIZE_LIMIT
 	  number of BOs become eligible at once, processing them all in one
 	  worker run would hold things up for a long, unbounded stretch.
 	  Instead, cap the work done per run and requeue, spreading the defrag
-	  effort out over time.
+	  effort out over time. This is the default; when defrag is enabled it
+	  can be changed at runtime (2M to 1G) via the defrag_size_limit
+	  device sysfs attribute.
 
 config DRM_XE_BO_DEFRAG_INTERVAL_MS
 	int "Default delay before defrag worker run (ms)"
@@ -123,6 +125,8 @@ config DRM_XE_BO_DEFRAG_INTERVAL_MS
 	range 1 1000
 	help
 	  Default delay before (re)running the defrag worker, in milliseconds.
+	  Can be changed at runtime via the defrag_interval_ms device sysfs
+	  attribute.
 
 config DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
 	int "Upper bound for defrag worker interval (ms)"
@@ -131,4 +135,5 @@ config DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
 	help
 	  Upper bound for the (exponentially backed off) defrag worker interval,
 	  in milliseconds, so repeated failures don't push the retry arbitrarily
-	  far out. 15000 ms = 15 seconds.
+	  far out. 15000 ms = 15 seconds. Can be changed at runtime via the
+	  defrag_interval_max_ms device sysfs attribute.
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index ead30d287bfe..452ab136295a 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -99,6 +99,15 @@
 #define XE_BO_DEFRAG_INTERVAL_MAX_MS		15000	/* 15 seconds */
 #endif
 
+/*
+ * Bounds for the values tunable at runtime via sysfs. These match the bounds
+ * for the Kconfig options in Kconfig.profile.
+ */
+#define XE_BO_DEFRAG_SIZE_LIMIT_MAX		SZ_1G
+#define XE_BO_DEFRAG_INTERVAL_MS_MAX		1000
+#define XE_BO_DEFRAG_INTERVAL_MAX_MS_MIN	100
+#define XE_BO_DEFRAG_INTERVAL_MAX_MS_MAX	1000000
+
 static void xe_bo_defrag_worker(struct work_struct *w);
 
 const char *const xe_mem_type_to_name[TTM_NUM_MEM_TYPES]  = {
@@ -1692,7 +1701,15 @@ static struct ttm_tt *xe_ttm_tt_create(struct ttm_buffer_object *ttm_bo,
 	return tt;
 }
 
-static bool xe_bo_defrag_supported(struct xe_device *xe);
+/*
+ * Whether allocations should back off reclaim at beneficial order: only if
+ * defrag is supported and the mode isn't %XE_BO_DEFRAG_MODE_OFF.
+ */
+static bool xe_bo_defrag_reclaim_backoff(struct xe_device *xe)
+{
+	return xe_bo_defrag_supported(xe) &&
+		READ_ONCE(xe->mem.defrag.mode) != XE_BO_DEFRAG_MODE_OFF;
+}
 
 static int xe_ttm_tt_populate(struct ttm_device *ttm_dev, struct ttm_tt *tt,
 			      struct ttm_operation_ctx *ctx)
@@ -1710,11 +1727,11 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm_dev, struct ttm_tt *tt,
 		return 0;
 
 	/*
-	 * Back off reclaim at the beneficial order: the defrag worker upgrades
-	 * sub-optimal pages later, with the beneficial-order allocations done
-	 * outside of any lock.
+	 * Back off reclaim at the beneficial order unless defrag is off: the
+	 * defrag worker upgrades sub-optimal pages later, with the
+	 * beneficial-order allocations done outside of any lock.
 	 */
-	ctx->beneficial_reclaim_backoff = xe_bo_defrag_supported(xe);
+	ctx->beneficial_reclaim_backoff = xe_bo_defrag_reclaim_backoff(xe);
 
 	if (ttm_tt_is_backed_up(tt) && !xe_tt->purgeable) {
 		err = ttm_tt_restore(ttm_dev, tt, ctx);
@@ -2264,7 +2281,11 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
 
 	spin_lock_init(&xe->mem.defrag.lock);
 	INIT_LIST_HEAD(&xe->mem.defrag.list);
+	xe->mem.defrag.size_limit = XE_BO_DEFRAG_SIZE_LIMIT;
+	xe->mem.defrag.interval_default_ms = XE_BO_DEFRAG_INTERVAL_MS;
+	xe->mem.defrag.interval_max_ms = XE_BO_DEFRAG_INTERVAL_MAX_MS;
 	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+	xe->mem.defrag.mode = XE_BO_DEFRAG_MODE_ON;
 	INIT_DELAYED_WORK(&xe->mem.defrag.worker, xe_bo_defrag_worker);
 
 	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini_early, xe);
@@ -2323,7 +2344,8 @@ static void xe_bo_defrag_schedule_locked(struct xe_device *xe, bool kick)
 	lockdep_assert_held(&xe->mem.defrag.lock);
 	xe_assert(xe, XE_BO_DEFRAG_ENABLED);
 
-	if (xe->mem.defrag.suspended)
+	if (xe->mem.defrag.suspended ||
+	    xe->mem.defrag.mode != XE_BO_DEFRAG_MODE_ON)
 		return;
 
 	delay = msecs_to_jiffies(xe->mem.defrag.interval_ms);
@@ -2342,7 +2364,7 @@ static void xe_bo_defrag_kick_locked(struct xe_device *xe)
 	if (list_empty(&xe->mem.defrag.list))
 		return;
 
-	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+	xe->mem.defrag.interval_ms = xe->mem.defrag.interval_default_ms;
 	xe_bo_defrag_schedule_locked(xe, true);
 }
 
@@ -2426,11 +2448,14 @@ void xe_bo_defrag_kick(struct xe_device *xe)
 	xe_bo_defrag_kick_locked(xe);
 }
 
-/*
+/**
  * xe_bo_defrag_supported() - Whether background defragmentation is usable
  * @xe: xe device instance
  *
- * Defragmentation is not supported if XE_BO_DEFRAG_SIZE_LIMIT is less than 2M.
+ * Defragmentation is not supported if the default size limit
+ * (CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT) is less than 2M. The runtime size limit
+ * can't be lowered below 2M, so it can't change whether defragmentation is
+ * supported.
  *
  * Defragmentation forces TTM moves that reallocate a BO's backing. On a VF
  * platform that requires CCS save/restore this interacts badly with CCS
@@ -2439,12 +2464,129 @@ void xe_bo_defrag_kick(struct xe_device *xe)
  * backoff that assumes a later in-place upgrade. This is a static platform
  * check so the answer can't change during probe, after BOs have been
  * allocated or tracked.
+ *
+ * Return: true if background defragmentation is supported, false otherwise.
  */
-static bool xe_bo_defrag_supported(struct xe_device *xe)
+bool xe_bo_defrag_supported(struct xe_device *xe)
 {
 	return XE_BO_DEFRAG_ENABLED && !IS_VF_CCS_NEEDED(xe);
 }
 
+const char *const xe_bo_defrag_mode_names[XE_BO_DEFRAG_MODE_COUNT] = {
+	[XE_BO_DEFRAG_MODE_ON] = "on",
+	[XE_BO_DEFRAG_MODE_OFF_BACKOFF] = "off_backoff",
+	[XE_BO_DEFRAG_MODE_OFF] = "off",
+};
+
+/**
+ * xe_bo_defrag_set_mode() - Change the defragmentation mode at runtime
+ * @xe: xe device instance
+ * @mode: New defragmentation mode
+ *
+ * Intended for quick A/B comparisons. Leaving %XE_BO_DEFRAG_MODE_ON stops the
+ * defrag worker (waiting for a running instance to finish).
+ * %XE_BO_DEFRAG_MODE_OFF_BACKOFF keeps allocations backing off reclaim at
+ * beneficial order, isolating the cost of the worker itself, while
+ * %XE_BO_DEFRAG_MODE_OFF makes them take beneficial-order pages up front, as if
+ * defragmentation were not supported. BOs are still tracked in either off mode,
+ * so switching back on kicks the worker to upgrade any that remain sub-optimal.
+ */
+void xe_bo_defrag_set_mode(struct xe_device *xe, enum xe_bo_defrag_mode mode)
+{
+	scoped_guard(spinlock, &xe->mem.defrag.lock) {
+		WRITE_ONCE(xe->mem.defrag.mode, mode);
+		if (mode == XE_BO_DEFRAG_MODE_ON)
+			xe_bo_defrag_kick_locked(xe);
+	}
+
+	if (mode == XE_BO_DEFRAG_MODE_ON)
+		return;
+
+	cancel_delayed_work_sync(&xe->mem.defrag.worker);
+
+	/* A racing switch to on may have had its kick cancelled above. */
+	guard(spinlock)(&xe->mem.defrag.lock);
+	if (xe->mem.defrag.mode == XE_BO_DEFRAG_MODE_ON)
+		xe_bo_defrag_kick_locked(xe);
+}
+
+/**
+ * xe_bo_defrag_set_size_limit() - Set the defrag worker per-run byte budget
+ * @xe: xe device instance
+ * @size_limit: New maximum number of bytes to defrag per worker run
+ *
+ * Takes effect from the next worker run.
+ *
+ * Return: 0 on success, -EINVAL if @size_limit is out of range or not 2M
+ * aligned.
+ */
+int xe_bo_defrag_set_size_limit(struct xe_device *xe, u64 size_limit)
+{
+	if (size_limit < SZ_2M || size_limit > XE_BO_DEFRAG_SIZE_LIMIT_MAX ||
+	    !IS_ALIGNED(size_limit, SZ_2M))
+		return -EINVAL;
+
+	WRITE_ONCE(xe->mem.defrag.size_limit, size_limit);
+
+	return 0;
+}
+
+/**
+ * xe_bo_defrag_set_interval_ms() - Set the default defrag worker interval
+ * @xe: xe device instance
+ * @interval_ms: New default delay before (re)running the defrag worker
+ *
+ * The new value is used the next time the worker interval is reset, i.e. on
+ * forward progress or when the defrag list transitions to non-empty.
+ *
+ * Return: 0 on success, -EINVAL if @interval_ms is out of range or exceeds
+ * the maximum interval.
+ */
+int xe_bo_defrag_set_interval_ms(struct xe_device *xe, unsigned int interval_ms)
+{
+	if (!interval_ms || interval_ms > XE_BO_DEFRAG_INTERVAL_MS_MAX)
+		return -EINVAL;
+
+	guard(spinlock)(&xe->mem.defrag.lock);
+
+	if (interval_ms > xe->mem.defrag.interval_max_ms)
+		return -EINVAL;
+
+	WRITE_ONCE(xe->mem.defrag.interval_default_ms, interval_ms);
+
+	return 0;
+}
+
+/**
+ * xe_bo_defrag_set_interval_max_ms() - Set the maximum defrag worker interval
+ * @xe: xe device instance
+ * @interval_max_ms: New upper bound for the backed off worker interval
+ *
+ * The current interval is clamped to the new maximum, taking effect the next
+ * time the worker is scheduled.
+ *
+ * Return: 0 on success, -EINVAL if @interval_max_ms is out of range or is
+ * less than the default interval.
+ */
+int xe_bo_defrag_set_interval_max_ms(struct xe_device *xe,
+				     unsigned int interval_max_ms)
+{
+	if (interval_max_ms < XE_BO_DEFRAG_INTERVAL_MAX_MS_MIN ||
+	    interval_max_ms > XE_BO_DEFRAG_INTERVAL_MAX_MS_MAX)
+		return -EINVAL;
+
+	guard(spinlock)(&xe->mem.defrag.lock);
+
+	if (interval_max_ms < xe->mem.defrag.interval_default_ms)
+		return -EINVAL;
+
+	WRITE_ONCE(xe->mem.defrag.interval_max_ms, interval_max_ms);
+	xe->mem.defrag.interval_ms = min(xe->mem.defrag.interval_ms,
+					 interval_max_ms);
+
+	return 0;
+}
+
 static bool xe_bo_needs_defrag(struct xe_bo *bo)
 {
 	struct ttm_buffer_object *ttm_bo = &bo->ttm;
@@ -2567,7 +2709,7 @@ int xe_bo_defrag_print(struct xe_device *xe, struct drm_printer *p)
 	struct delayed_work *dwork = &xe->mem.defrag.worker;
 	u64 total_size = 0, total_subopt = 0;
 	unsigned int count = 0, nr = 0, i;
-	unsigned int interval_ms;
+	unsigned int interval_ms, interval_default_ms, interval_max_ms;
 	struct xe_bo **bos, *bo;
 	bool pending, running;
 	long delay;
@@ -2581,6 +2723,8 @@ int xe_bo_defrag_print(struct xe_device *xe, struct drm_printer *p)
 	/* The worker's timer is only (re)armed under the lock. */
 	scoped_guard(spinlock, &xe->mem.defrag.lock) {
 		interval_ms = xe->mem.defrag.interval_ms;
+		interval_default_ms = xe->mem.defrag.interval_default_ms;
+		interval_max_ms = xe->mem.defrag.interval_max_ms;
 		pending = delayed_work_pending(dwork);
 		delay = (long)(dwork->timer.expires - jiffies);
 		running = work_busy(&dwork->work) & WORK_BUSY_RUNNING;
@@ -2588,11 +2732,14 @@ int xe_bo_defrag_print(struct xe_device *xe, struct drm_printer *p)
 			count++;
 	}
 
+	drm_printf(p, "mode: %s\n",
+		   xe_bo_defrag_mode_names[READ_ONCE(xe->mem.defrag.mode)]);
 	drm_printf(p, "beneficial_order: %u\n",
 		   ttm_pool_prealloc_order(&xe->ttm.pool));
-	drm_printf(p, "size_limit: %llu\n", (u64)XE_BO_DEFRAG_SIZE_LIMIT);
+	drm_printf(p, "size_limit: %llu\n",
+		   READ_ONCE(xe->mem.defrag.size_limit));
 	drm_printf(p, "interval_ms: %u (default %u, max %u)\n", interval_ms,
-		   XE_BO_DEFRAG_INTERVAL_MS, XE_BO_DEFRAG_INTERVAL_MAX_MS);
+		   interval_default_ms, interval_max_ms);
 	if (pending)
 		drm_printf(p, "worker: pending, next run in %u ms\n",
 			   jiffies_to_msecs(max(delay, 0L)));
@@ -2775,6 +2922,7 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 	struct delayed_work *dwork = to_delayed_work(w);
 	struct xe_device *xe =
 		container_of(dwork, struct xe_device, mem.defrag.worker);
+	u64 size_limit = READ_ONCE(xe->mem.defrag.size_limit);
 	u64 defrag_bytes = 0;
 	bool requeue = false;
 	int idx, rpm;
@@ -2820,14 +2968,14 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 
 			xe->mem.defrag.interval_ms =
 				min(xe->mem.defrag.interval_ms * 2,
-				    (unsigned int)XE_BO_DEFRAG_INTERVAL_MAX_MS);
+				    xe->mem.defrag.interval_max_ms);
 			xe_bo_defrag_schedule_locked(xe, false);
 		}
 		goto out;
 	}
 
 	/*
-	 * Process at most XE_BO_DEFRAG_SIZE_LIMIT bytes of newly (re)allocated
+	 * Process at most @mem.defrag.size_limit bytes of newly (re)allocated
 	 * backing per run rather than draining the whole list in one go. Only
 	 * the pages a move actually reallocates are charged - pages harvested
 	 * (borrowed) from the old backing are free and do not count - so the
@@ -2838,7 +2986,7 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 	 * active work make progress; any remaining work is handled by a
 	 * follow-up run scheduled below.
 	 */
-	while (defrag_bytes < XE_BO_DEFRAG_SIZE_LIMIT) {
+	while (defrag_bytes < size_limit) {
 		struct xe_bo *first, *bo;
 		u64 consumed = 0;
 		bool needs_more = false;
@@ -2849,7 +2997,19 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 
 			/* Progress, reset interval */
 			if (defrag_bytes)
-				xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+				xe->mem.defrag.interval_ms =
+					xe->mem.defrag.interval_default_ms;
+
+			/*
+			 * Suspending or switching the worker off waits for it
+			 * to finish, which shouldn't take the rest of the
+			 * budget: stop after the current BO. Resume, or
+			 * switching it back on, kicks the worker again.
+			 */
+			bo = NULL;
+			if (xe->mem.defrag.suspended ||
+			    xe->mem.defrag.mode != XE_BO_DEFRAG_MODE_ON)
+				break;
 
 			do {
 				first = list_first_entry_or_null(&xe->mem.defrag.list,
@@ -2872,7 +3032,7 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 		 * beneficial harvests, so each run only spends budget on new
 		 * forward progress.
 		 */
-		ret = xe_bo_defrag_one(xe, bo, XE_BO_DEFRAG_SIZE_LIMIT - defrag_bytes,
+		ret = xe_bo_defrag_one(xe, bo, size_limit - defrag_bytes,
 				       &consumed, &needs_more);
 		defrag_bytes += consumed;
 
@@ -2886,10 +3046,11 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 					 */
 					xe->mem.defrag.interval_ms =
 						min(xe->mem.defrag.interval_ms * 2,
-						    (unsigned int)XE_BO_DEFRAG_INTERVAL_MAX_MS);
+						    xe->mem.defrag.interval_max_ms);
 				else
 					/* Progress, reset interval */
-					xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+					xe->mem.defrag.interval_ms =
+						xe->mem.defrag.interval_default_ms;
 			}
 
 			xe_bo_put(bo);
@@ -2904,7 +3065,7 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 	 * Decide whether to reschedule:
 	 *
 	 *  - The loop hit its per-run limit (defrag_bytes >=
-	 *    XE_BO_DEFRAG_SIZE_LIMIT): we stopped early to spread the work out,
+	 *    size_limit): we stopped early to spread the work out,
 	 *    so requeue at the default interval (reset here since this run made
 	 *    progress) whenever the list still has entries.
 	 *
@@ -2914,10 +3075,10 @@ static void xe_bo_defrag_worker(struct work_struct *w)
 	 *  - The loop drained the list (broke on the empty list): nothing left to
 	 *    do, so stop scheduling. A fresh enqueue will kick the worker again.
 	 */
-	if (defrag_bytes >= XE_BO_DEFRAG_SIZE_LIMIT) {
+	if (defrag_bytes >= size_limit) {
 		guard(spinlock)(&xe->mem.defrag.lock);
 
-		xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
+		xe->mem.defrag.interval_ms = xe->mem.defrag.interval_default_ms;
 		if (!list_empty(&xe->mem.defrag.list))
 			xe_bo_defrag_schedule_locked(xe, false);
 	} else if (requeue) {
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index aae79246de36..bc890985c5d4 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -237,6 +237,13 @@ int xe_bo_defrag_init(struct xe_device *xe);
 void xe_bo_defrag_suspend(struct xe_device *xe);
 void xe_bo_defrag_resume(struct xe_device *xe);
 void xe_bo_defrag_kick(struct xe_device *xe);
+bool xe_bo_defrag_supported(struct xe_device *xe);
+extern const char *const xe_bo_defrag_mode_names[XE_BO_DEFRAG_MODE_COUNT];
+void xe_bo_defrag_set_mode(struct xe_device *xe, enum xe_bo_defrag_mode mode);
+int xe_bo_defrag_set_size_limit(struct xe_device *xe, u64 size_limit);
+int xe_bo_defrag_set_interval_ms(struct xe_device *xe, unsigned int interval_ms);
+int xe_bo_defrag_set_interval_max_ms(struct xe_device *xe,
+				     unsigned int interval_max_ms);
 int xe_bo_defrag_print(struct xe_device *xe, struct drm_printer *p);
 int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 		   struct drm_exec *exec);
diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
index 62ecd4009a20..ab753980b51c 100644
--- a/drivers/gpu/drm/xe/xe_device_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 
 #include "regs/xe_regs.h"
+#include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_device_sysfs.h"
 #include "xe_mmio.h"
@@ -61,6 +62,33 @@
  * back it up. BOs evicted to system memory are never protected. Defaults to
  * CONFIG_DRM_XE_SHRINKER_MIN_AGE_MS, 0 disables. This applies at every
  * reclaim priority, so a non-zero value can lead to OOM.
+ *
+ * defrag_mode - Report/change the BO defragmentation mode at runtime, for
+ * quick A/B comparisons. Reading lists all modes with the current one in
+ * brackets. "on" (default) runs the defragmentation worker and lets new
+ * allocations back off reclaim at beneficial order, leaving the upgrade to the
+ * worker. "off_backoff" stops the worker but keeps the reclaim backoff. "off"
+ * stops the worker and makes new allocations take beneficial-order pages up
+ * front, as if defragmentation were not supported. Exposed only if BO
+ * defragmentation is supported.
+ *
+ * defrag_size_limit - Report/change the maximum number of bytes the BO
+ * defragmentation worker reallocates per run. Valid values are 2M aligned,
+ * 2M to 1G.
+ * Defaults to CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT. Exposed only if BO
+ * defragmentation is supported.
+ *
+ * defrag_interval_ms - Report/change the default delay, in milliseconds,
+ * before (re)running the BO defragmentation worker. Valid values are 1 to
+ * 1000 and must not exceed defrag_interval_max_ms. Defaults to
+ * CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS. Exposed only if BO defragmentation is
+ * supported.
+ *
+ * defrag_interval_max_ms - Report/change the upper bound, in milliseconds, of
+ * the exponentially backed off BO defragmentation worker interval. Valid
+ * values are 100 to 1000000 and must not be less than defrag_interval_ms.
+ * Defaults to CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS. Exposed only if BO
+ * defragmentation is supported.
  */
 
 static ssize_t
@@ -483,6 +511,138 @@ static const struct attribute_group userptr_attr_group = {
 	.attrs = userptr_attrs,
 };
 
+static ssize_t
+defrag_mode_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	enum xe_bo_defrag_mode cur = READ_ONCE(xe->mem.defrag.mode);
+	int i, len = 0;
+
+	for (i = 0; i < XE_BO_DEFRAG_MODE_COUNT; i++)
+		len += sysfs_emit_at(buf, len, i == cur ? "[%s] " : "%s ",
+				     xe_bo_defrag_mode_names[i]);
+	buf[len - 1] = '\n';
+
+	return len;
+}
+
+static ssize_t
+defrag_mode_store(struct device *dev, struct device_attribute *attr,
+		  const char *buf, size_t count)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	int mode;
+
+	mode = __sysfs_match_string(xe_bo_defrag_mode_names,
+				    XE_BO_DEFRAG_MODE_COUNT, buf);
+	if (mode < 0)
+		return mode;
+
+	xe_bo_defrag_set_mode(xe, mode);
+
+	return count;
+}
+
+static DEVICE_ATTR_RW(defrag_mode);
+
+static ssize_t
+defrag_size_limit_show(struct device *dev, struct device_attribute *attr,
+		       char *buf)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+
+	return sysfs_emit(buf, "%llu\n", READ_ONCE(xe->mem.defrag.size_limit));
+}
+
+static ssize_t
+defrag_size_limit_store(struct device *dev, struct device_attribute *attr,
+			const char *buf, size_t count)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	u64 size_limit;
+	int ret;
+
+	ret = kstrtou64(buf, 0, &size_limit);
+	if (ret)
+		return ret;
+
+	ret = xe_bo_defrag_set_size_limit(xe, size_limit);
+
+	return ret ?: count;
+}
+
+static DEVICE_ATTR_RW(defrag_size_limit);
+
+static ssize_t
+defrag_interval_ms_show(struct device *dev, struct device_attribute *attr,
+			char *buf)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+
+	return sysfs_emit(buf, "%u\n",
+			  READ_ONCE(xe->mem.defrag.interval_default_ms));
+}
+
+static ssize_t
+defrag_interval_ms_store(struct device *dev, struct device_attribute *attr,
+			 const char *buf, size_t count)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	unsigned int interval_ms;
+	int ret;
+
+	ret = kstrtouint(buf, 0, &interval_ms);
+	if (ret)
+		return ret;
+
+	ret = xe_bo_defrag_set_interval_ms(xe, interval_ms);
+
+	return ret ?: count;
+}
+
+static DEVICE_ATTR_RW(defrag_interval_ms);
+
+static ssize_t
+defrag_interval_max_ms_show(struct device *dev, struct device_attribute *attr,
+			    char *buf)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+
+	return sysfs_emit(buf, "%u\n",
+			  READ_ONCE(xe->mem.defrag.interval_max_ms));
+}
+
+static ssize_t
+defrag_interval_max_ms_store(struct device *dev, struct device_attribute *attr,
+			     const char *buf, size_t count)
+{
+	struct xe_device *xe = pdev_to_xe_device(to_pci_dev(dev));
+	unsigned int interval_max_ms;
+	int ret;
+
+	ret = kstrtouint(buf, 0, &interval_max_ms);
+	if (ret)
+		return ret;
+
+	ret = xe_bo_defrag_set_interval_max_ms(xe, interval_max_ms);
+
+	return ret ?: count;
+}
+
+static DEVICE_ATTR_RW(defrag_interval_max_ms);
+
+static struct attribute *defrag_attrs[] = {
+	&dev_attr_defrag_mode.attr,
+	&dev_attr_defrag_size_limit.attr,
+	&dev_attr_defrag_interval_ms.attr,
+	&dev_attr_defrag_interval_max_ms.attr,
+	NULL
+};
+
+static const struct attribute_group defrag_attr_group = {
+	.attrs = defrag_attrs,
+};
+
 int xe_device_sysfs_init(struct xe_device *xe)
 {
 	struct device *dev = xe->drm.dev;
@@ -496,6 +656,12 @@ int xe_device_sysfs_init(struct xe_device *xe)
 	if (ret)
 		return ret;
 
+	if (xe_bo_defrag_supported(xe)) {
+		ret = devm_device_add_group(dev, &defrag_attr_group);
+		if (ret)
+			return ret;
+	}
+
 	if (xe->d3cold.capable) {
 		ret = devm_device_add_group(dev, &vram_attr_group);
 		if (ret)
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 9daec7120b6b..726badda4001 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -90,6 +90,23 @@ enum xe_page_size_alloc_ctrl_mode {
 
 #define XE_MAX_ASID	(BIT(20))
 
+/**
+ * enum xe_bo_defrag_mode - Runtime BO defragmentation mode
+ * @XE_BO_DEFRAG_MODE_ON: Defrag worker runs; allocations back off reclaim at
+ * beneficial order and leave the upgrade to the worker. Default.
+ * @XE_BO_DEFRAG_MODE_OFF_BACKOFF: Defrag worker stopped; allocations still back
+ * off reclaim at beneficial order, so sub-optimal backing is never upgraded.
+ * @XE_BO_DEFRAG_MODE_OFF: Defrag worker stopped; allocations take
+ * beneficial-order pages up front, as if defrag were not supported.
+ * @XE_BO_DEFRAG_MODE_COUNT: Number of modes.
+ */
+enum xe_bo_defrag_mode {
+	XE_BO_DEFRAG_MODE_ON,
+	XE_BO_DEFRAG_MODE_OFF_BACKOFF,
+	XE_BO_DEFRAG_MODE_OFF,
+	XE_BO_DEFRAG_MODE_COUNT,
+};
+
 /**
  * struct xe_device - Top level struct of Xe device
  */
@@ -352,10 +369,36 @@ struct xe_device {
 			 */
 			struct delayed_work worker;
 			/**
-			 * @mem.defrag.interval_ms: Reschedule interval for
-			 * @mem.defrag.worker, in milliseconds.
+			 * @mem.defrag.interval_ms: Current (possibly backed off)
+			 * reschedule interval for @mem.defrag.worker, in
+			 * milliseconds. Protected by @mem.defrag.lock.
 			 */
 			unsigned int interval_ms;
+			/**
+			 * @mem.defrag.interval_default_ms: Interval that
+			 * @mem.defrag.interval_ms is reset to on forward progress,
+			 * in milliseconds. Tunable via sysfs. Written under
+			 * @mem.defrag.lock.
+			 */
+			unsigned int interval_default_ms;
+			/**
+			 * @mem.defrag.interval_max_ms: Upper bound for the
+			 * backed off @mem.defrag.interval_ms, in milliseconds.
+			 * Tunable via sysfs. Written under @mem.defrag.lock.
+			 */
+			unsigned int interval_max_ms;
+			/**
+			 * @mem.defrag.size_limit: Maximum number of newly
+			 * (re)allocated bytes the worker defrags per run.
+			 * Tunable via sysfs.
+			 */
+			u64 size_limit;
+			/**
+			 * @mem.defrag.mode: Runtime defragmentation mode. The
+			 * worker is only queued in %XE_BO_DEFRAG_MODE_ON.
+			 * Tunable via sysfs. Written under @mem.defrag.lock.
+			 */
+			enum xe_bo_defrag_mode mode;
 			/**
 			 * @mem.defrag.suspended: Number of
 			 * xe_bo_defrag_suspend() calls not yet undone by
-- 
2.34.1

