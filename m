Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64DA606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fQSN61DL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D48FE10FAED;
	Tue, 22 Dec 2026 13:17:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5761710FAE3;
 Tue, 22 Dec 2026 13:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797945431; x=1829481431;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jIIxxxVHIJvZst8wGaWng+wkYaRH+tNogZIVuqY8vU4=;
 b=fQSN61DLgJ/0sXEM3Zs83N874Fv6wzf1lDyCi0zQanV93IEgIxgplbgf
 LcotSUv55bUAKoBvOOrWrT+GwvdALWuEpokUqNfsL0NI71jb3Oqk+QU75
 K6vRwySDy9KMXyXjhaWWwF2aI8GQteZfejJxxz1Cuu6+LSDQYNOUIKw1A
 mOb0THu/pRDPe5RCqyaM4NvK3EAJh7Abfl6grA7JR3+Lhe+ZNKB+NW4AL
 pZ8LbYNdj2sHWfyoxlIib6mAOIlCJtwtPItgS+S3exO+jTTPEI0C9a4jP
 ZuFX7oPiiSYn42LzfQvLTryieBSgz08OY/kkH+sPHaKjim9OYu9dpyyhi Q==;
X-CSE-ConnectionGUID: 0FQm3qGURV+UM21pPPEg1w==
X-CSE-MsgGUID: gZnXPYnyR9qY2fBD0V2iMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7055092"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7055092"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:11 -0800
X-CSE-ConnectionGUID: HO0yub6DQK6mEc+1g+A8mg==
X-CSE-MsgGUID: wUva4cRGQJ6YpeEaZgd6Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20992954"
Received: from abityuts-desk1.ger.corp.intel.com (HELO fedora)
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:09 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v3 5/7] drm/ttm,
 drm/xe: Report backup progress separately from errors
Date: Tue, 22 Dec 2026 14:16:31 +0100
Message-ID: <20261222131633.187645-6-thomas.hellstrom@linux.intel.com>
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

ttm_pool_backup(), ttm_tt_backup(), ttm_bo_shrink() and xe_bo_shrink()
return either the number of pages shrunken or a negative error code.
If backing up a tt fails part-way through, for example because the
backup runs out of memory after some pages were backed up, the pages
already backed up are reported and the error is lost. Callers can
therefore not tell a partial success from a backup failure that
should stop or defer the shrinker walk.

Return 0 or a negative error code from these functions instead, and
report the number of pages shrunken through a separate pointer
argument, which is valid also on error. The xe shrinker accumulates
the shrunken pages directly into its freed count, matching how the
scanned count is already handled.

ttm_bo_shrink() still maps errors other than -EINTR to -EBUSY, so
there is no functional change.

v3:
- New patch, to make a mid-object -ENOMEM visible to the xe
  shrinker (Sashiko).

Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
---
 drivers/gpu/drm/ttm/ttm_bo_util.c | 37 ++++++++-------
 drivers/gpu/drm/ttm/ttm_pool.c    | 20 ++++++---
 drivers/gpu/drm/ttm/ttm_tt.c      | 23 +++++-----
 drivers/gpu/drm/xe/xe_bo.c        | 75 +++++++++++++++++--------------
 drivers/gpu/drm/xe/xe_bo.h        |  6 +--
 drivers/gpu/drm/xe/xe_shrinker.c  | 18 ++++----
 include/drm/ttm/ttm_bo.h          |  4 +-
 include/drm/ttm/ttm_pool.h        |  4 +-
 include/drm/ttm/ttm_tt.h          |  4 +-
 9 files changed, 106 insertions(+), 85 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
index 544ced7cbb14..92db138f8b07 100644
--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -1117,16 +1117,19 @@ EXPORT_SYMBOL(ttm_bo_lru_cursor_first);
  * @ctx: The struct ttm_operation_ctx used for the shrinking operation.
  * @bo: The buffer object.
  * @flags: Flags governing the shrinking behaviour.
+ * @nr_shrunk: Pointer to where the number of pages shrunken or purged is
+ * returned, also on failure.
  *
  * The function uses the ttm_tt_back_up functionality to back up or
  * purge a struct ttm_tt. If the bo is not in system, it's first
  * moved there.
  *
- * Return: The number of pages shrunken or purged, or
- * negative error code on failure.
+ * Return: 0 on success, negative error code on failure. Shrinking may
+ * fail after shrinking some of the pages, in which case @nr_shrunk is
+ * non-zero.
  */
-long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
-		   const struct ttm_bo_shrink_flags flags)
+int ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
+		  const struct ttm_bo_shrink_flags flags, pgoff_t *nr_shrunk)
 {
 	static const struct ttm_place sys_placement_flags = {
 		.fpfn = 0,
@@ -1139,12 +1142,13 @@ long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		.placement = &sys_placement_flags,
 	};
 	struct ttm_device *bdev = bo->bdev;
-	long lret;
+	int ret;
 
+	*nr_shrunk = 0;
 	dma_resv_assert_held(bo->base.resv);
 
 	if (flags.allow_move && bo->resource->mem_type != TTM_PL_SYSTEM) {
-		int ret = ttm_bo_validate(bo, &sys_placement, ctx);
+		ret = ttm_bo_validate(bo, &sys_placement, ctx);
 
 		/* Consider -ENOMEM and -ENOSPC non-fatal. */
 		if (ret) {
@@ -1155,26 +1159,27 @@ long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 	}
 
 	ttm_bo_unmap_virtual(bo);
-	lret = ttm_bo_wait_ctx(bo, ctx);
-	if (lret < 0)
-		return lret;
+	ret = ttm_bo_wait_ctx(bo, ctx);
+	if (ret)
+		return ret;
 
-	lret = ttm_tt_backup(bdev, bo->ttm, (struct ttm_backup_flags)
-			     {.purge = flags.purge,
-			      .may_writeback = flags.may_writeback,
-			      .force_writeback = flags.force_writeback});
+	ret = ttm_tt_backup(bdev, bo->ttm, (struct ttm_backup_flags)
+			    {.purge = flags.purge,
+			     .may_writeback = flags.may_writeback,
+			     .force_writeback = flags.force_writeback},
+			    nr_shrunk);
 
-	if (lret > 0 && !ttm_tt_is_partial(bo->ttm)) {
+	if (*nr_shrunk && !ttm_tt_is_partial(bo->ttm)) {
 		spin_lock(&bdev->lru_lock);
 		ttm_resource_del_bulk_move_unevictable(bo->resource, bo);
 		ttm_resource_move_to_lru_tail(bo->resource);
 		spin_unlock(&bdev->lru_lock);
 	}
 
-	if (lret < 0 && lret != -EINTR)
+	if (ret && ret != -EINTR)
 		return -EBUSY;
 
-	return lret;
+	return ret;
 }
 EXPORT_SYMBOL(ttm_bo_shrink);
 
diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index dde98c33b2f6..8a9dab30047a 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -1171,6 +1171,8 @@ static void ttm_pool_restore_abort(struct ttm_tt *tt)
  * @pool: The pool used when allocating the struct ttm_tt.
  * @tt: The struct ttm_tt.
  * @flags: Flags to govern the backup behaviour.
+ * @nr_shrunk: Pointer to where the number of pages backed up or freed is
+ * returned, also on failure.
  *
  * Back up or purge a struct ttm_tt. If @purge is true, then
  * all pages will be freed directly to the system rather than to the pool
@@ -1185,11 +1187,11 @@ static void ttm_pool_restore_abort(struct ttm_tt *tt)
  * memory resources. Backup only dips into the kernel reserves while
  * requesting writeback, and only if @flags->may_writeback is set.
  *
- * Return: Number of pages actually backed up or freed, or negative
- * error code on error.
+ * Return: 0 on success, negative error code on failure. Backup may fail
+ * after backing up some of the pages, in which case @nr_shrunk is non-zero.
  */
-long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
-		     const struct ttm_backup_flags *flags)
+int ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
+		    const struct ttm_backup_flags *flags, pgoff_t *nr_shrunk)
 {
 	struct file *backup = tt->backup;
 	struct page *page;
@@ -1200,6 +1202,7 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 	pgoff_t i, j, num_pages, npages;
 	pgoff_t nr_backed;
 
+	*nr_shrunk = 0;
 	if (WARN_ON(ttm_tt_is_backed_up(tt)))
 		return -EINVAL;
 
@@ -1276,8 +1279,10 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 		}
 	}
 
-	if (flags->purge)
-		return shrunken;
+	if (flags->purge) {
+		*nr_shrunk = shrunken;
+		return 0;
+	}
 
 	/*
 	 * The resident pages are now cached and unmapped, which is the state
@@ -1398,7 +1403,8 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 		__free_pages_gpu_account(page, order, false);
 	}
 
-	return shrunken ? shrunken : ret;
+	*nr_shrunk = shrunken;
+	return ret;
 }
 
 /**
diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
index 6b561d70c9d5..dd10861239f5 100644
--- a/drivers/gpu/drm/ttm/ttm_tt.c
+++ b/drivers/gpu/drm/ttm/ttm_tt.c
@@ -271,28 +271,31 @@ EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_swapin);
  * @bdev: The TTM device.
  * @tt: The struct ttm_tt.
  * @flags: Flags that govern the backup behaviour.
+ * @nr_shrunk: Pointer to where the number of pages freed or backed up is
+ * returned, also on failure.
  *
- * Update the page accounting and call ttm_pool_shrink_tt to free pages
+ * Update the page accounting and call ttm_pool_backup() to free pages
  * or back them up.
  *
- * Return: Number of pages freed or swapped out, or negative error code on
- * error.
+ * Return: 0 on success, negative error code on failure. Backup may fail
+ * after backing up some of the pages, in which case @nr_shrunk is non-zero.
  */
-long ttm_tt_backup(struct ttm_device *bdev, struct ttm_tt *tt,
-		   const struct ttm_backup_flags flags)
+int ttm_tt_backup(struct ttm_device *bdev, struct ttm_tt *tt,
+		  const struct ttm_backup_flags flags, pgoff_t *nr_shrunk)
 {
-	long ret;
+	int ret;
 
+	*nr_shrunk = 0;
 	if (WARN_ON(IS_ERR_OR_NULL(tt->backup)))
 		return 0;
 
-	ret = ttm_pool_backup(&bdev->pool, tt, &flags);
-	if (ret > 0) {
+	ret = ttm_pool_backup(&bdev->pool, tt, &flags, nr_shrunk);
+	if (*nr_shrunk) {
 		tt->page_flags &= ~TTM_TT_FLAG_PRIV_POPULATED;
-		if (ret >= tt->remaining_pages)
+		if (*nr_shrunk >= tt->remaining_pages)
 			tt->remaining_pages = 0;
 		else
-			tt->remaining_pages -= ret;
+			tt->remaining_pages -= *nr_shrunk;
 
 		if (tt->remaining_pages) {
 			tt->page_flags &= ~TTM_TT_FLAG_BACKED_UP;
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 48b70038b5d5..a29e9c32dcac 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1502,25 +1502,25 @@ bool xe_bo_shrink_too_young(struct ttm_buffer_object *bo, unsigned long min_age)
 	return stamp && time_before(jiffies, stamp + min_age);
 }
 
-static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
-			       struct ttm_buffer_object *bo,
-			       unsigned long *scanned)
+static int xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
+			      struct ttm_buffer_object *bo,
+			      unsigned long *scanned, unsigned long *freed)
 {
 	struct xe_device *xe = ttm_to_xe_device(bo->bdev);
-	pgoff_t old_remaining;
-	long lret;
+	pgoff_t old_remaining, nr_shrunk;
+	int ret;
 
 	/* Fake move to system, without copying data. */
 	if (bo->resource->mem_type != XE_PL_SYSTEM) {
 		struct ttm_resource *new_resource;
 
-		lret = ttm_bo_wait_ctx(bo, ctx);
-		if (lret)
-			return lret;
+		ret = ttm_bo_wait_ctx(bo, ctx);
+		if (ret)
+			return ret;
 
-		lret = ttm_bo_mem_space(bo, &sys_placement, &new_resource, ctx);
-		if (lret)
-			return lret;
+		ret = ttm_bo_mem_space(bo, &sys_placement, &new_resource, ctx);
+		if (ret)
+			return ret;
 
 		xe_tt_unmap_sg(xe, bo->ttm);
 		ttm_bo_move_null(bo, new_resource);
@@ -1528,13 +1528,14 @@ static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
 
 	old_remaining = ttm_tt_remaining_pages(bo->ttm);
 	*scanned += old_remaining;
-	lret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
-			     {.purge = true,
-			      .allow_move = false});
+	ret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
+			    {.purge = true,
+			     .allow_move = false}, &nr_shrunk);
+	*freed += nr_shrunk;
 
 	xe_ttm_tt_account_shrunk(bo->bdev, bo->ttm, old_remaining);
 
-	return lret;
+	return ret;
 }
 
 static bool
@@ -1563,29 +1564,30 @@ xe_bo_eviction_valuable(struct ttm_buffer_object *bo, const struct ttm_place *pl
  * @flags: Flags governing the shrink behaviour.
  * @scanned: Pointer to a counter of the number of pages
  * attempted to shrink.
+ * @freed: Pointer to a counter of the number of pages shrunken or purged.
  *
  * Try to shrink- or purge a bo, and if it succeeds, unmap dma.
  * Note that we need to be able to handle also non xe bos
  * (ghost bos), but only if the struct ttm_tt is embedded in
  * a struct xe_ttm_tt. When the function attempts to shrink
  * the pages of a buffer object, The value pointed to by @scanned
- * is updated.
+ * is updated. The value pointed to by @freed is updated with the
+ * pages shrunken or purged, also on failure.
  *
- * Return: The number of pages shrunken or purged, or negative error
- * code on failure.
+ * Return: 0 on success, negative error code on failure.
  */
-long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
-		  const struct xe_bo_shrink_flags flags,
-		  unsigned long *scanned)
+int xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
+		 const struct xe_bo_shrink_flags flags,
+		 unsigned long *scanned, unsigned long *freed)
 {
 	struct ttm_tt *tt = bo->ttm;
 	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
 	struct ttm_place place = {.mem_type = bo->resource->mem_type};
 	struct xe_bo *xe_bo = ttm_to_xe_bo(bo);
 	struct xe_device *xe = ttm_to_xe_device(bo->bdev);
-	pgoff_t old_remaining;
+	pgoff_t old_remaining, nr_shrunk;
 	bool needs_rpm;
-	long lret = 0L;
+	int ret = 0;
 
 	if (!(tt->page_flags & TTM_TT_FLAG_EXTERNAL_MAPPABLE) ||
 	    (flags.purge && !xe_tt->purgeable))
@@ -1595,16 +1597,19 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 		return -EBUSY;
 
 	if (!xe_bo_is_xe_bo(bo) || !xe_bo_get_unless_zero(xe_bo))
-		return xe_bo_shrink_purge(ctx, bo, scanned);
+		return xe_bo_shrink_purge(ctx, bo, scanned, freed);
 
 	if (xe_tt->purgeable) {
+		unsigned long purged = 0;
+
 		if (bo->resource->mem_type != XE_PL_SYSTEM)
-			lret = xe_bo_move_notify(xe_bo, ctx);
-		if (!lret)
-			lret = xe_bo_shrink_purge(ctx, bo, scanned);
-		if (lret > 0 && xe_bo_madv_is_dontneed(xe_bo))
+			ret = xe_bo_move_notify(xe_bo, ctx);
+		if (!ret)
+			ret = xe_bo_shrink_purge(ctx, bo, scanned, &purged);
+		if (purged && xe_bo_madv_is_dontneed(xe_bo))
 			xe_bo_set_purgeable_state(xe_bo,
 						  XE_MADV_PURGEABLE_PURGED);
+		*freed += purged;
 		goto out_unref;
 	}
 
@@ -1616,11 +1621,13 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 
 	old_remaining = ttm_tt_remaining_pages(tt);
 	*scanned += old_remaining;
-	lret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
-			     {.purge = false,
-			      .allow_move = true,
-			      .may_writeback = flags.may_writeback,
-			      .force_writeback = flags.force_writeback});
+	ret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
+			    {.purge = false,
+			     .allow_move = true,
+			     .may_writeback = flags.may_writeback,
+			     .force_writeback = flags.force_writeback},
+			    &nr_shrunk);
+	*freed += nr_shrunk;
 	if (needs_rpm)
 		xe_pm_runtime_put(xe);
 
@@ -1629,7 +1636,7 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 out_unref:
 	xe_bo_put(xe_bo);
 
-	return lret;
+	return ret;
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 8394ee5277a8..993d37fc0545 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -639,9 +639,9 @@ void xe_bo_bump_lru_locked(struct xe_bo *bo);
 bool xe_bo_shrink_backup_candidate(struct ttm_buffer_object *bo);
 bool xe_bo_shrink_too_young(struct ttm_buffer_object *bo, unsigned long min_age);
 
-long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
-		  const struct xe_bo_shrink_flags flags,
-		  unsigned long *scanned);
+int xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
+		 const struct xe_bo_shrink_flags flags,
+		 unsigned long *scanned, unsigned long *freed);
 int xe_ttm_bo_purge(struct ttm_buffer_object *ttm_bo, struct ttm_operation_ctx *ctx);
 bool xe_bo_is_user(struct xe_bo *bo);
 
diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shrinker.c
index 28dbc0291a7a..eb244e398b73 100644
--- a/drivers/gpu/drm/xe/xe_shrinker.c
+++ b/drivers/gpu/drm/xe/xe_shrinker.c
@@ -114,8 +114,7 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 	struct xe_device *xe = shrinker->xe;
 	unsigned int mem_type;
 	bool rpm = false;
-	int ret = 0;
-	s64 lret;
+	int ret = 0, err;
 
 	for (mem_type = XE_PL_SYSTEM; mem_type <= XE_PL_TT; ++mem_type) {
 		struct ttm_resource_manager *man = ttm_manager_type(&xe->ttm, mem_type);
@@ -153,16 +152,17 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
 			if (!ttm_bo_shrink_suitable(ttm_bo, ctx))
 				continue;
 
-			lret = xe_bo_shrink(ctx, ttm_bo, flags, scanned);
-			/* Like the TTM LRU walk, skip bos we can't shrink now. */
-			if (lret == -EBUSY)
-				continue;
-			if (lret < 0) {
-				ret = lret;
+			err = xe_bo_shrink(ctx, ttm_bo, flags, scanned, freed);
+			/*
+			 * Like the TTM LRU walk, skip bos we can't shrink now.
+			 * They may have been partly shrunk, so check the scan
+			 * target also when skipping.
+			 */
+			if (err && err != -EBUSY) {
+				ret = err;
 				goto out;
 			}
 
-			*freed += lret;
 			if (*scanned >= to_scan)
 				goto out;
 		}
diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
index cd2c0158eeaf..eca0e51fcd58 100644
--- a/include/drm/ttm/ttm_bo.h
+++ b/include/drm/ttm/ttm_bo.h
@@ -263,8 +263,8 @@ struct ttm_bo_shrink_flags {
 	u32 force_writeback : 1;
 };
 
-long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
-		   const struct ttm_bo_shrink_flags flags);
+int ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
+		  const struct ttm_bo_shrink_flags flags, pgoff_t *nr_shrunk);
 
 bool ttm_bo_shrink_suitable(struct ttm_buffer_object *bo, struct ttm_operation_ctx *ctx);
 
diff --git a/include/drm/ttm/ttm_pool.h b/include/drm/ttm/ttm_pool.h
index bb6347e5b297..a4acaf9227ef 100644
--- a/include/drm/ttm/ttm_pool.h
+++ b/include/drm/ttm/ttm_pool.h
@@ -89,8 +89,8 @@ int ttm_pool_debugfs(struct ttm_pool *pool, struct seq_file *m);
 
 void ttm_pool_drop_backed_up(struct ttm_tt *tt);
 
-long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *ttm,
-		     const struct ttm_backup_flags *flags);
+int ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *ttm,
+		    const struct ttm_backup_flags *flags, pgoff_t *nr_shrunk);
 int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 			       const struct ttm_operation_ctx *ctx);
 
diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
index 2bb14b2ed0de..227cae1df491 100644
--- a/include/drm/ttm/ttm_tt.h
+++ b/include/drm/ttm/ttm_tt.h
@@ -331,8 +331,8 @@ struct ttm_backup_flags {
 	u32 force_writeback : 1;
 };
 
-long ttm_tt_backup(struct ttm_device *bdev, struct ttm_tt *tt,
-		   const struct ttm_backup_flags flags);
+int ttm_tt_backup(struct ttm_device *bdev, struct ttm_tt *tt,
+		  const struct ttm_backup_flags flags, pgoff_t *nr_shrunk);
 
 int ttm_tt_restore(struct ttm_device *bdev, struct ttm_tt *tt,
 		   const struct ttm_operation_ctx *ctx);
-- 
2.56.1

