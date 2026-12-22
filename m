Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DEC606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VlcIWUwY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8EB910FAEB;
	Tue, 22 Dec 2026 13:17:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CCF110FAE0;
 Tue, 22 Dec 2026 13:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797945429; x=1829481429;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6adgtkidp+OOAEN7kb/8ALrQtJKrZKLlDjy798iCtjY=;
 b=VlcIWUwYOKB/zzcCSPrixet/01MXy6dQKIbXfUi01Ke36i4Iej3YTxwl
 eOJoty9GkaLLU8Lm2jrXKqsvzeYjqifblUK0vxQq8y0MQHEHsrpIM1Ny4
 WsUFfEYm0lP/YkXuWolW4A3VkM21htV32Ieqesuydf8IcrNMRu1KOCW/o
 HDwpwpnOeKAhxjInobz7obI1Un1FABhPmK4UBeRO1DLq3sfmYMO6c2+4L
 oKGUik4e5NHxO0KGoqf3vr/SiB+ivCc4acMZEyFDfPhHlacxvno04i3kZ
 q9kK/kJvHW1us/6AIclJUIDfR0R5oybHGb5bBZFIvV4M/l4sap4Dg4PbX Q==;
X-CSE-ConnectionGUID: FsXGuIYfS9ecp91fmIiS3Q==
X-CSE-MsgGUID: IT12ztnHQjS1SIvd2yuTLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7055088"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7055088"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:08 -0800
X-CSE-ConnectionGUID: bJ+PcQ/wTFCcbmrGKBW0Xg==
X-CSE-MsgGUID: rTXJzLEBRge7F1fc7wdbvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20992949"
Received: from abityuts-desk1.ger.corp.intel.com (HELO fedora)
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:17:07 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH v3 4/7] drm/ttm,
 drm/xe: Gate reserve-dipping backup on may_writeback
Date: Tue, 22 Dec 2026 14:16:30 +0100
Message-ID: <20261222131633.187645-5-thomas.hellstrom@linux.intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backup of order-0 pages may dip into the kernel memory reserves,
regardless of whether writeback is requested. Without writeback, that
only exchanges TTM pages for dirty shmem pages, while shmem metadata
memory usage may grow, rather than relieving the memory pressure that
the shrinker is trying to relieve.

Ensure that we only dip into the kernel reserves while requesting
writeback of the dirty shmem pages. If the shrinker context is such
that writeback is not allowed, don't dip into the kernel reserves.

To that end, split the writeback flag into two:
- may_writeback: Writeback is allowed, and backup may then dip into the
  kernel reserves, but only with writeback.
- force_writeback: The old writeback flag, renamed.

The xe shrinker sets may_writeback whenever writeback is allowed, also
in the early passes where force_writeback is cleared.

v3:
- Also gate __GFP_HIGH, which gives access to part of the kernel
  reserves regardless of __GFP_NOMEMALLOC. (Sashiko)
- With force_writeback, back up order-0 pages directly with reserve
  access rather than first trying without. (Sashiko)
- Document that writeout failures aren't detected, so backup keeps
  using the reserves. (Sashiko)

v2:
- Only dip into the kernel reserves with writeback. (Sashiko, Natalie
  Vock)
- Only allow order-0 pages to use the kernel reserves. (Sashiko)
- Set may_writeback also in the early xe shrinker passes, and drop the
  allow_writeback parameter. (Sashiko)
- Keep backing up the remaining sub-pages after a partial high-order
  backup failure.
- Use alloc_gfp rather than a separate bool. (Natalie Vock)
- Rewrite the commit message.

Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
---
 drivers/gpu/drm/ttm/ttm_bo_util.c |  3 +-
 drivers/gpu/drm/ttm/ttm_pool.c    | 51 ++++++++++++++++++++++++-------
 drivers/gpu/drm/xe/xe_bo.c        |  6 ++--
 drivers/gpu/drm/xe/xe_bo.h        |  7 +++--
 drivers/gpu/drm/xe/xe_shrinker.c  | 10 +++---
 include/drm/ttm/ttm_bo.h          |  7 +++--
 include/drm/ttm/ttm_tt.h          |  8 +++--
 7 files changed, 67 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
index d2fba06c9b4b..544ced7cbb14 100644
--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -1161,7 +1161,8 @@ long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 
 	lret = ttm_tt_backup(bdev, bo->ttm, (struct ttm_backup_flags)
 			     {.purge = flags.purge,
-			      .writeback = flags.writeback});
+			      .may_writeback = flags.may_writeback,
+			      .force_writeback = flags.force_writeback});
 
 	if (lret > 0 && !ttm_tt_is_partial(bo->ttm)) {
 		spin_lock(&bdev->lru_lock);
diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 7d228b78cc7a..dde98c33b2f6 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -1182,7 +1182,8 @@ static void ttm_pool_restore_abort(struct ttm_tt *tt)
  * If backup of a page fails for whatever reason, @ttm will still be
  * partially backed up, retaining those pages for which backup fails.
  * In that case, this function can be retried, possibly after freeing up
- * memory resources.
+ * memory resources. Backup only dips into the kernel reserves while
+ * requesting writeback, and only if @flags->may_writeback is set.
  *
  * Return: Number of pages actually backed up or freed, or negative
  * error code on error.
@@ -1192,7 +1193,7 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 {
 	struct file *backup = tt->backup;
 	struct page *page;
-	gfp_t alloc_gfp;
+	gfp_t alloc_gfp, reserve_gfp;
 	gfp_t gfp;
 	int ret = 0;
 	pgoff_t shrunken = 0;
@@ -1291,7 +1292,22 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 	else
 		gfp = GFP_HIGHUSER;
 
-	alloc_gfp = GFP_KERNEL | __GFP_HIGH | __GFP_NOWARN | __GFP_RETRY_MAYFAIL;
+	/*
+	 * Don't dip into kernel reserves, including the part __GFP_HIGH
+	 * gives access to, unless @flags->may_writeback is set.
+	 *
+	 * Note that writeout failures aren't detected, so backup keeps
+	 * dipping into the reserves also if the backed-up pages stay
+	 * resident. This happens if shmem_write_folio() returns
+	 * AOP_WRITEPAGE_ACTIVATE, for example if swap is full or zswap
+	 * can't store the page and its writeback is disabled, and with
+	 * asynchronously reported write errors, for example from zram
+	 * running out of memory. Since swap space availability is checked
+	 * before backing up, this is considered rare enough to not
+	 * warrant handling.
+	 */
+	reserve_gfp = GFP_KERNEL | __GFP_HIGH | __GFP_NOWARN |
+		      __GFP_RETRY_MAYFAIL;
 
 	num_pages = tt->num_pages;
 
@@ -1316,12 +1332,14 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 		npages = 1UL << order;
 
 		/*
-		 * We don't allow dipping kernel reserves for high order backup
+		 * Only order-0 pages are allowed to dip into reserves. With
+		 * writeback forced, the allocator tries above the watermarks
+		 * before dipping, so go directly for the reserves.
 		 */
-		if (order)
-			alloc_gfp |= __GFP_NOMEMALLOC;
+		if (!order && flags->may_writeback && flags->force_writeback)
+			alloc_gfp = reserve_gfp;
 		else
-			alloc_gfp &= ~__GFP_NOMEMALLOC;
+			alloc_gfp = (reserve_gfp & ~__GFP_HIGH) | __GFP_NOMEMALLOC;
 
 		/*
 		 * Back up the compound atomically at its native order. If
@@ -1331,10 +1349,21 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
 		if (unlikely(i + npages > num_pages))
 			break;
 
-		handle = ttm_backup_backup_folio(backup, page_folio(page),
-						 order, flags->writeback, i,
-						 gfp, alloc_gfp,
-						 &nr_backed);
+retry:
+		/*
+		 * Dipping into the kernel reserves implies writeback, so the
+		 * folio doesn't just add to the memory pressure.
+		 */
+		handle = ttm_backup_backup_folio(backup, page_folio(page), order,
+						 flags->force_writeback ||
+						 alloc_gfp == reserve_gfp,
+						 i, gfp, alloc_gfp, &nr_backed);
+		if (unlikely(handle == -ENOMEM && !order &&
+			     alloc_gfp != reserve_gfp && flags->may_writeback)) {
+			alloc_gfp = reserve_gfp;
+			goto retry;
+		}
+
 		/*
 		 * Zero progress on this compound (whether order 0 or a
 		 * high-order compound that failed before backing up even
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 5d5162b02dc2..48b70038b5d5 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1530,7 +1530,6 @@ static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
 	*scanned += old_remaining;
 	lret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
 			     {.purge = true,
-			      .writeback = false,
 			      .allow_move = false});
 
 	xe_ttm_tt_account_shrunk(bo->bdev, bo->ttm, old_remaining);
@@ -1619,8 +1618,9 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
 	*scanned += old_remaining;
 	lret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
 			     {.purge = false,
-			      .writeback = flags.writeback,
-			      .allow_move = true});
+			      .allow_move = true,
+			      .may_writeback = flags.may_writeback,
+			      .force_writeback = flags.force_writeback});
 	if (needs_rpm)
 		xe_pm_runtime_put(xe);
 
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 8b984e2911c1..8394ee5277a8 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -624,11 +624,14 @@ static inline unsigned int xe_sg_segment_size(struct device *dev)
 /**
  * struct xe_bo_shrink_flags - flags governing the shrink behaviour.
  * @purge: Only purging allowed. Don't shrink if bo not purgeable.
- * @writeback: Attempt to immediately move content to swap.
+ * @may_writeback: Writeback is allowed. Backup may then dip into the
+ * kernel reserves, but only with writeback. See struct ttm_backup_flags.
+ * @force_writeback: Attempt to immediately move content to swap.
  */
 struct xe_bo_shrink_flags {
 	u32 purge : 1;
-	u32 writeback : 1;
+	u32 may_writeback : 1;
+	u32 force_writeback : 1;
 };
 
 void xe_bo_bump_lru_locked(struct xe_bo *bo);
diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shrinker.c
index 64e5e684f591..28dbc0291a7a 100644
--- a/drivers/gpu/drm/xe/xe_shrinker.c
+++ b/drivers/gpu/drm/xe/xe_shrinker.c
@@ -180,7 +180,8 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
  * Try shrinking idle objects without writeback first, then if not sufficient,
  * try also non-idle objects and finally if that's not sufficient either,
  * add writeback. This avoids stalls and explicit writebacks with light or
- * moderate memory pressure.
+ * moderate memory pressure. If allowed by @flags, backups dipping into the
+ * kernel reserves are written back also in the earlier passes.
  */
 static int xe_shrinker_walk(struct xe_shrinker *shrinker,
 			    struct ttm_operation_ctx *ctx,
@@ -194,7 +195,7 @@ static int xe_shrinker_walk(struct xe_shrinker *shrinker,
 	int ret;
 
 	swap(no_wait_gpu, ctx->no_wait_gpu);
-	save_flags.writeback = false;
+	save_flags.force_writeback = false;
 	ret = __xe_shrinker_walk(shrinker, ctx, save_flags, min_age,
 				 to_scan, scanned, freed);
 	swap(no_wait_gpu, ctx->no_wait_gpu);
@@ -208,7 +209,7 @@ static int xe_shrinker_walk(struct xe_shrinker *shrinker,
 			return ret;
 	}
 
-	if (flags.writeback)
+	if (flags.force_writeback)
 		ret = __xe_shrinker_walk(shrinker, ctx, flags, min_age,
 					 to_scan, scanned, freed);
 
@@ -435,7 +436,8 @@ static unsigned long xe_shrinker_scan(struct shrinker *shrink, struct shrink_con
 	struct xe_bo_shrink_flags shrink_flags = {
 		.purge = false,
 		/* Don't request writeback without __GFP_IO. */
-		.writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
+		.may_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
+		.force_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
 	};
 	bool runtime_pm;
 
diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
index 53d130a02111..cd2c0158eeaf 100644
--- a/include/drm/ttm/ttm_bo.h
+++ b/include/drm/ttm/ttm_bo.h
@@ -249,15 +249,18 @@ s64 ttm_lru_walk_for_evict(struct ttm_lru_walk *walk, struct ttm_device *bdev,
 /**
  * struct ttm_bo_shrink_flags - flags to govern the bo shrinking behaviour
  * @purge: Purge the content rather than backing it up.
- * @writeback: Attempt to immediately write content to swap space.
  * @allow_move: Allow moving to system before shrinking. This is typically
  * not desired for zombie- or ghost objects (with zombie object meaning
  * objects with a zero gem object refcount)
+ * @may_writeback: Writeback is allowed. Backup may then dip into the
+ * kernel reserves, but only with writeback. See struct ttm_backup_flags.
+ * @force_writeback: Attempt to immediately write content to swap space.
  */
 struct ttm_bo_shrink_flags {
 	u32 purge : 1;
-	u32 writeback : 1;
 	u32 allow_move : 1;
+	u32 may_writeback : 1;
+	u32 force_writeback : 1;
 };
 
 long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
index ddc9e25c10dd..2bb14b2ed0de 100644
--- a/include/drm/ttm/ttm_tt.h
+++ b/include/drm/ttm/ttm_tt.h
@@ -319,12 +319,16 @@ unsigned long ttm_tt_pages_limit(void);
 /**
  * struct ttm_backup_flags - Flags to govern backup behaviour.
  * @purge: Free pages without backing up. Bypass pools.
- * @writeback: Attempt to copy contents directly to swap space, even
+ * @may_writeback: Writeback is allowed. Backup may then dip into the
+ * kernel reserves, but only while requesting writeback of the resulting
+ * dirty shmem pages. If not set, kernel reserves are never used.
+ * @force_writeback: Attempt to copy contents directly to swap space, even
  * if that means blocking on writes to external memory.
  */
 struct ttm_backup_flags {
 	u32 purge : 1;
-	u32 writeback : 1;
+	u32 may_writeback : 1;
+	u32 force_writeback : 1;
 };
 
 long ttm_tt_backup(struct ttm_device *bdev, struct ttm_tt *tt,
-- 
2.56.1

