Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2114F606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZiPr4GQd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3473D10E563;
	Tue, 22 Dec 2026 13:17:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CC3010E563;
 Tue, 22 Dec 2026 13:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797945435; x=1829481435;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xeQep9Utb+i7F3vcedRSZF5QZnTzxb3JlScOabrCBIs=;
 b=ZiPr4GQdvepmZpI6tqa7+XsBng3sSINn1axRwg+oaeKp/6FvavKk7BdR
 9O+alPp2rGahZv+j/7rU3ET+BLrmwibOZcIeM8rLLxSjeuObW7vJsla+R
 ncqmd+lzJX32ylQXq69RsH+T5oFguib9WwTdHZ1eupSICtWUo3vt65MOw
 f91eJEzqDwOeU7LYachZ36eJGjuntpjCeUfejQiBKdolVnTn2NqlTFEzT
 iATz1kA/2nYDMKMQfwyIXc1FwVIWwRIOLK+1gSj6s2FuwoKOftND5KS18
 cd8mDmAFDuclUV4YOEmvBlsiV4If2pWsNbPhIExZSPxuAvgUm6r3s00ns A==;
X-CSE-ConnectionGUID: DenF154qSJWbhM7WmCKJLQ==
X-CSE-MsgGUID: s2e0bSrVQ1yd04/brkm2Cw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7055100"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7055100"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:15 -0800
X-CSE-ConnectionGUID: 2VWvaoTHSRiwgCST4S1X4w==
X-CSE-MsgGUID: 11YSUH1JQBK9cPhZyVL/Xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20992967"
Received: from abityuts-desk1.ger.corp.intel.com (HELO fedora)
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:13 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v3 7/7] drm/xe: Only defer shrinker work a more capable
 context might do
Date: Tue, 22 Dec 2026 14:16:33 +0100
Message-ID: <20261222131633.187645-8-thomas.hellstrom@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The xe shrinkers return SHRINK_STOP if they didn't scan any pages, and
otherwise report the actual number of pages scanned, even if the walk
ran out of shrinkable bos or backup memory before reaching
nr_to_scan. In both cases the core defers the remaining scan work to
subsequent shrinker invocations, capped at twice the shrinker count.
However, the count includes all populated, unpinned bos, also those
that can't currently be shrunk, so the deferred work can grow very
large and cause excessive shrinking later.

Deferring work is only useful if a more capable reclaim context might
be able to do it. So if the walk ends early, defer the remaining work
only if the last walk pass skipped bos because
- the context doesn't allow waiting for the gpu, and the bos would
  otherwise be shrinkable, or
- the device was runtime suspended and couldn't be woken, or
- backup ran out of memory without may_writeback, so that kernel
  reserves couldn't be used.

Otherwise report all shrinkable (or purgeable) pages as scanned, which
normally ends the core's scan loop without deferring any work.

Note that this also adds those pages to the core's slabs_scanned vm event
count and to the scanned count of the mm_shrink_slab_end tracepoint,
although they weren't actually scanned. This is intentional: the reported
count is what tells the core that there is no point in scanning further.

When deferring, report the pages actually scanned, and return
SHRINK_STOP only if there were none, since the core discards the
progress of a SHRINK_STOP call.

Have xe_bo_shrink() return -EAGAIN rather than 0 when skipping a bo
because the device is runtime suspended, so that the walk can tell.

v3:
- Don't discard the progress of a walk when deferring. (Sashiko)
- Don't defer for busy bos that xe_bo_shrink() would reject anyway,
  factoring out xe_bo_shrinkable(). (Sashiko)
- Don't defer on -ENOMEM while purging, also when the regular shrinker
  purges a bo, since that means the kernel reserves are depleted, nor
  on other fatal errors. (Sashiko)
- Also stop or defer on -ENOMEM after a bo was partially backed up,
  using the new xe_bo_shrink() interface. (Sashiko)
- Note in the commit message that reporting all shrinkable pages as
  scanned intentionally inflates the scanned statistics. (Sashiko)
- Don't claim that the shrinker will wake a runtime suspended device
  in a later call. (Sashiko)
- Say that reporting all shrinkable pages as scanned normally, rather
  than always, ends the core's scan loop. (Sashiko)

Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c       |  63 ++++++++++++++--
 drivers/gpu/drm/xe/xe_bo.h       |   3 +
 drivers/gpu/drm/xe/xe_shrinker.c | 126 ++++++++++++++++++++++++++-----
 3 files changed, 164 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index a29e9c32dcac..16064f92381d 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1557,6 +1557,48 @@ xe_bo_eviction_valuable(struct ttm_buffer_object *bo, const struct ttm_place *pl
 	return true;
 }
 
+/**
+ * xe_bo_shrink_purges() - Whether xe_bo_shrink() purges a bo
+ * @bo: The TTM buffer object, reserved by the caller, with a ttm_tt.
+ *
+ * Mirrors the choice xe_bo_shrink() makes between purging and backing up
+ * @bo. A bo whose GEM refcount drops to zero after that choice is reported
+ * as purged.
+ *
+ * Return: true if xe_bo_shrink() purges rather than backs up @bo.
+ */
+bool xe_bo_shrink_purges(struct ttm_buffer_object *bo)
+{
+	struct xe_ttm_tt *xe_tt = container_of(bo->ttm, struct xe_ttm_tt, ttm);
+
+	return !xe_bo_is_xe_bo(bo) || !kref_read(&bo->base.refcount) ||
+		xe_tt->purgeable;
+}
+
+/**
+ * xe_bo_shrinkable() - Whether xe_bo_shrink() would consider a bo
+ * @bo: The TTM buffer object, reserved by the caller, with a ttm_tt.
+ * @flags: Flags governing the shrink behaviour.
+ *
+ * Checks the conditions for which xe_bo_shrink() rejects @bo with -EBUSY
+ * regardless of the reclaim context.
+ *
+ * Return: true if xe_bo_shrink() would attempt to shrink @bo.
+ */
+bool xe_bo_shrinkable(struct ttm_buffer_object *bo,
+		      const struct xe_bo_shrink_flags flags)
+{
+	struct ttm_tt *tt = bo->ttm;
+	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
+	struct ttm_place place = {.mem_type = bo->resource->mem_type};
+
+	if (!(tt->page_flags & TTM_TT_FLAG_EXTERNAL_MAPPABLE) ||
+	    (flags.purge && !xe_tt->purgeable))
+		return false;
+
+	return xe_bo_eviction_valuable(bo, &place);
+}
+
 /**
  * xe_bo_shrink() - Try to shrink an xe bo.
  * @ctx: The struct ttm_operation_ctx used for shrinking.
@@ -1574,7 +1616,10 @@ xe_bo_eviction_valuable(struct ttm_buffer_object *bo, const struct ttm_place *pl
  * is updated. The value pointed to by @freed is updated with the
  * pages shrunken or purged, also on failure.
  *
- * Return: 0 on success, negative error code on failure.
+ * Return: 0 on success, negative error code on failure. In particular,
+ * -EBUSY if the bo can't be shrunk at this point, -EAGAIN if the bo can't
+ * be shrunk since the device is runtime suspended, and -ENOMEM if out of
+ * backup memory.
  */
 int xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		 const struct xe_bo_shrink_flags flags,
@@ -1582,20 +1627,16 @@ int xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 {
 	struct ttm_tt *tt = bo->ttm;
 	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
-	struct ttm_place place = {.mem_type = bo->resource->mem_type};
 	struct xe_bo *xe_bo = ttm_to_xe_bo(bo);
 	struct xe_device *xe = ttm_to_xe_device(bo->bdev);
 	pgoff_t old_remaining, nr_shrunk;
 	bool needs_rpm;
 	int ret = 0;
 
-	if (!(tt->page_flags & TTM_TT_FLAG_EXTERNAL_MAPPABLE) ||
-	    (flags.purge && !xe_tt->purgeable))
-		return -EBUSY;
-
-	if (!xe_bo_eviction_valuable(bo, &place))
+	if (!xe_bo_shrinkable(bo, flags))
 		return -EBUSY;
 
+	/* Keep in sync with xe_bo_shrink_purges(). */
 	if (!xe_bo_is_xe_bo(bo) || !xe_bo_get_unless_zero(xe_bo))
 		return xe_bo_shrink_purge(ctx, bo, scanned, freed);
 
@@ -1616,8 +1657,14 @@ int xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 	/* System CCS needs gpu copy when moving PL_TT -> PL_SYSTEM */
 	needs_rpm = (!IS_DGFX(xe) && bo->resource->mem_type != XE_PL_SYSTEM &&
 		     xe_bo_needs_ccs_pages(xe_bo));
-	if (needs_rpm && !xe_pm_runtime_get_if_active(xe))
+	if (needs_rpm && !xe_pm_runtime_get_if_active(xe)) {
+		/*
+		 * A later shrinker call, or another user, may wake the
+		 * device, so that the bo can be shrunk.
+		 */
+		ret = -EAGAIN;
 		goto out_unref;
+	}
 
 	old_remaining = ttm_tt_remaining_pages(tt);
 	*scanned += old_remaining;
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 993d37fc0545..a7b9dafe5ed0 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -639,6 +639,9 @@ void xe_bo_bump_lru_locked(struct xe_bo *bo);
 bool xe_bo_shrink_backup_candidate(struct ttm_buffer_object *bo);
 bool xe_bo_shrink_too_young(struct ttm_buffer_object *bo, unsigned long min_age);
 
+bool xe_bo_shrink_purges(struct ttm_buffer_object *bo);
+bool xe_bo_shrinkable(struct ttm_buffer_object *bo,
+		      const struct xe_bo_shrink_flags flags);
 int xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		 const struct xe_bo_shrink_flags flags,
 		 unsigned long *scanned, unsigned long *freed);
diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shrinker.c
index eb244e398b73..d897fea1e26f 100644
--- a/drivers/gpu/drm/xe/xe_shrinker.c
+++ b/drivers/gpu/drm/xe/xe_shrinker.c
@@ -104,18 +104,37 @@ static void xe_shrinker_runtime_pm_put(struct xe_shrinker *shrinker, bool runtim
 		xe_pm_runtime_put(shrinker->xe);
 }
 
+/*
+ * Whether @bo is unsuitable for shrinking only because @ctx doesn't allow
+ * waiting for the gpu.
+ */
+static bool xe_shrinker_needs_wait(struct ttm_buffer_object *bo,
+				   struct ttm_operation_ctx *ctx,
+				   const struct xe_bo_shrink_flags flags)
+{
+	struct ttm_operation_ctx wait_ctx = *ctx;
+
+	if (!ctx->no_wait_gpu)
+		return false;
+
+	wait_ctx.no_wait_gpu = false;
+	return ttm_bo_shrink_suitable(bo, &wait_ctx) &&
+		xe_bo_shrinkable(bo, flags);
+}
+
 static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 			      struct ttm_operation_ctx *ctx,
 			      const struct xe_bo_shrink_flags flags,
 			      unsigned long min_age,
 			      unsigned long to_scan, unsigned long *scanned,
-			      unsigned long *freed)
+			      unsigned long *freed, bool *defer)
 {
 	struct xe_device *xe = shrinker->xe;
 	unsigned int mem_type;
 	bool rpm = false;
 	int ret = 0, err;
 
+	*defer = false;
 	for (mem_type = XE_PL_SYSTEM; mem_type <= XE_PL_TT; ++mem_type) {
 		struct ttm_resource_manager *man = ttm_manager_type(&xe->ttm, mem_type);
 		struct ttm_bo_lru_cursor curs;
@@ -130,8 +149,10 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 
 		if (mem_type != XE_PL_SYSTEM && !rpm &&
 		    xe_device_is_l2_flush_optimized(xe)) {
-			if (!__xe_shrinker_runtime_pm_get(shrinker))
+			if (!__xe_shrinker_runtime_pm_get(shrinker)) {
+				*defer = true;
 				break;
+			}
 			rpm = true;
 		}
 
@@ -149,16 +170,34 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 				continue;
 			}
 
-			if (!ttm_bo_shrink_suitable(ttm_bo, ctx))
+			if (!ttm_bo_shrink_suitable(ttm_bo, ctx)) {
+				*defer |= xe_shrinker_needs_wait(ttm_bo, ctx, flags);
 				continue;
+			}
 
 			err = xe_bo_shrink(ctx, ttm_bo, flags, scanned, freed);
 			/*
 			 * Like the TTM LRU walk, skip bos we can't shrink now.
 			 * They may have been partly shrunk, so check the scan
-			 * target also when skipping.
+			 * target also when skipping. On -EAGAIN, a more
+			 * capable reclaim context might shrink the bo.
 			 */
-			if (err && err != -EBUSY) {
+			if (err == -EAGAIN) {
+				*defer = true;
+			} else if (err && err != -EBUSY) {
+				/*
+				 * Fatal error, so skipped bos don't matter.
+				 * Override any earlier defer. Only a backup
+				 * running out of memory without may_writeback
+				 * might succeed in a more capable context,
+				 * which could use the kernel reserves. Purging
+				 * allocates with access to the reserves, so
+				 * running out of memory there means that
+				 * they are depleted.
+				 */
+				*defer = err == -ENOMEM && !flags.purge &&
+					!flags.may_writeback &&
+					!xe_bo_shrink_purges(ttm_bo);
 				ret = err;
 				goto out;
 			}
@@ -182,13 +221,16 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
  * add writeback. This avoids stalls and explicit writebacks with light or
  * moderate memory pressure. If allowed by @flags, backups dipping into the
  * kernel reserves are written back also in the earlier passes.
+ *
+ * On return, @defer is set if the last pass skipped bos that a more capable
+ * reclaim context might be able to shrink.
  */
 static int xe_shrinker_walk(struct xe_shrinker *shrinker,
 			    struct ttm_operation_ctx *ctx,
 			    const struct xe_bo_shrink_flags flags,
 			    unsigned long min_age,
 			    unsigned long to_scan, unsigned long *scanned,
-			    unsigned long *freed)
+			    unsigned long *freed, bool *defer)
 {
 	bool no_wait_gpu = true;
 	struct xe_bo_shrink_flags save_flags = flags;
@@ -197,21 +239,21 @@ static int xe_shrinker_walk(struct xe_shrinker *shrinker,
 	swap(no_wait_gpu, ctx->no_wait_gpu);
 	save_flags.force_writeback = false;
 	ret = __xe_shrinker_walk(shrinker, ctx, save_flags, min_age,
-				 to_scan, scanned, freed);
+				 to_scan, scanned, freed, defer);
 	swap(no_wait_gpu, ctx->no_wait_gpu);
 	if (ret || *scanned >= to_scan)
 		return ret;
 
 	if (!ctx->no_wait_gpu) {
 		ret = __xe_shrinker_walk(shrinker, ctx, save_flags, min_age,
-					 to_scan, scanned, freed);
+					 to_scan, scanned, freed, defer);
 		if (ret || *scanned >= to_scan)
 			return ret;
 	}
 
 	if (flags.force_writeback)
 		ret = __xe_shrinker_walk(shrinker, ctx, flags, min_age,
-					 to_scan, scanned, freed);
+					 to_scan, scanned, freed, defer);
 
 	return ret;
 }
@@ -404,6 +446,48 @@ static bool xe_shrinker_runtime_pm_get(struct xe_shrinker *shrinker)
 	return __xe_shrinker_runtime_pm_get(shrinker);
 }
 
+/*
+ * Complete a scan. If the walk ended before scanning sc->nr_to_scan pages,
+ * because it ran out of shrinkable bos or backup memory, only defer the
+ * remaining scan work to the core if @defer indicates that a more capable
+ * reclaim context might do better. Then report what was actually scanned,
+ * returning SHRINK_STOP only if nothing was, since the core discards the
+ * progress of a SHRINK_STOP call. Otherwise, report all shrinkable (or with
+ * @purge, purgeable) pages as scanned, which normally ends the core's scan
+ * loop without deferring work: the count includes bos that can't currently
+ * be shrunk and would otherwise inflate the deferred work.
+ */
+static unsigned long xe_shrinker_scan_done(struct xe_shrinker *shrinker,
+					   struct shrink_control *sc, int ret,
+					   unsigned long nr_scanned,
+					   unsigned long freed, bool defer,
+					   bool purge)
+{
+	long population;
+
+	if (!ret && nr_scanned >= sc->nr_to_scan) {
+		sc->nr_scanned = nr_scanned;
+		return freed;
+	}
+
+	if (defer) {
+		if (!nr_scanned)
+			return SHRINK_STOP;
+
+		sc->nr_scanned = nr_scanned;
+		return freed;
+	}
+
+	read_lock(&shrinker->lock);
+	population = purge ? shrinker->purgeable_pages :
+		shrinker->shrinkable_pages;
+	read_unlock(&shrinker->lock);
+
+	sc->nr_scanned = max3(nr_scanned, sc->nr_to_scan,
+			      (unsigned long)max(population, 0L));
+	return freed;
+}
+
 static unsigned long xe_shrinker_scan_purgeable(struct shrinker *shrink,
 						struct shrink_control *sc)
 {
@@ -416,13 +500,14 @@ static unsigned long xe_shrinker_scan_purgeable(struct shrinker *shrink,
 	struct xe_bo_shrink_flags shrink_flags = {
 		.purge = true,
 	};
+	bool defer;
+	int ret;
 
-	xe_shrinker_walk(shrinker, &ctx, shrink_flags, 0, nr_to_scan, &nr_scanned,
-			 &freed);
-
-	sc->nr_scanned = nr_scanned;
+	ret = xe_shrinker_walk(shrinker, &ctx, shrink_flags, 0, nr_to_scan,
+			       &nr_scanned, &freed, &defer);
 
-	return nr_scanned ? freed : SHRINK_STOP;
+	return xe_shrinker_scan_done(shrinker, sc, ret, nr_scanned, freed,
+				     defer, true);
 }
 
 static unsigned long xe_shrinker_scan(struct shrinker *shrink, struct shrink_control *sc)
@@ -439,19 +524,20 @@ static unsigned long xe_shrinker_scan(struct shrinker *shrink, struct shrink_con
 		.may_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
 		.force_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
 	};
-	bool runtime_pm;
+	bool runtime_pm, defer;
+	int ret;
 
 	/* Might need runtime PM to access backed-up or CCS-compressed data. */
 	runtime_pm = xe_shrinker_runtime_pm_get(shrinker);
 
-	xe_shrinker_walk(shrinker, &ctx, shrink_flags,
-			 xe_shrinker_min_age(shrinker), nr_to_scan, &nr_scanned,
-			 &freed);
+	ret = xe_shrinker_walk(shrinker, &ctx, shrink_flags,
+			       xe_shrinker_min_age(shrinker), nr_to_scan,
+			       &nr_scanned, &freed, &defer);
 
-	sc->nr_scanned = nr_scanned;
 	xe_shrinker_runtime_pm_put(shrinker, runtime_pm);
 
-	return nr_scanned ? freed : SHRINK_STOP;
+	return xe_shrinker_scan_done(shrinker, sc, ret, nr_scanned, freed,
+				     defer, false);
 }
 
 /* Wake up the device for shrinking. */
-- 
2.56.1

