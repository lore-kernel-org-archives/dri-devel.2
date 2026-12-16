Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5099D606A32F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MczdpY+f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85A7210F97A;
	Wed, 16 Dec 2026 05:44:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E69AD10F62C;
 Wed, 16 Dec 2026 05:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399882; x=1828935882;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qUEz9kMIwMfVjm8GZLRqqpR9Aj5/JwLxqH3j6LWxgQM=;
 b=MczdpY+fRpYO0HhB1nhdXNs7yxxli1T7RHjUQxkjW/8vlcEGfxmHJd4I
 mWISrvtKfLmg7PgzIHflpe23aSrdrlbTr6ZB94U3RSeQqFjFl+LyfgElh
 xgEyb2MCIWsQ9inV08f1V/zOaARzxicMAGoTe3MUk9DRyfTQD8oMR10BK
 yQAadRSzRgjPj7WWomZJNIdLNji/J5ftlRTFVBnQX7dXWNzhWTaa7fJgq
 M6qUgMJrt1eSG9lgE/R9YlmMcgE87PcXhYai/VUXGZgxqzwqmsO9uCIv1
 EGRRNtVW0dNgnez5IzY1bRoitwzsYOKKliVScHzWi5zwUlf0qd+x84hg/ Q==;
X-CSE-ConnectionGUID: ecInVuluSLSdy8Dc7NssjA==
X-CSE-MsgGUID: +v2mAzxvSEygCaHjXwkX4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354472"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354472"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:36 -0800
X-CSE-ConnectionGUID: xFNg2aihTUyUgbfTY5CUKQ==
X-CSE-MsgGUID: pNrg3OunRjS2c8XsKmNKPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339182"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:35 -0800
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
Subject: [PATCH v9 03/29] drm/ttm: Record sub-optimal page order allocations
 in ttm_tt
Date: Tue, 15 Dec 2026 21:44:03 -0800
Message-Id: <20261216054429.1443990-4-matthew.brost@intel.com>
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

When __ttm_pool_alloc() fails to allocate a chunk at the device's
beneficial order and falls back to a smaller order, the object ends up
backed by a sub-optimal set of pages. Nothing currently records this, so
a driver has no way to know an object would benefit from being re-backed
with beneficial-order pages later.

Add struct ttm_tt.nr_suboptimal_pages, the number of pages backed below
the pool's beneficial order that could be upgraded to it. The pool
allocator accounts each chunk as it is committed: only chunks below the
beneficial order lying in a beneficial-order aligned region that fully
fits in the tt are counted, as the unaligned trailing tail can never be
backed at the beneficial order. Accounting at commit time keeps the count
intact across an interrupted and resumed restore. The count is published
to the tt when a populate or restore completes and reset when its pages
are released by unpopulate or backup.

Tracking is disabled when the beneficial order exceeds MAX_PAGE_ORDER, as
the allocator can never satisfy it.

Add ttm_tt_suboptimal_pages() to read the count, and
ttm_tt_is_beneficial_order_failed() as a shorthand for a non-zero count.
Drivers can use these to queue the buffer object for later
defragmentation.

v8:
 - Drop TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED, derive it from
   nr_suboptimal_pages and reset the count on unpopulate/backup (Sashiko)
 - Disable tracking if the beneficial order exceeds MAX_PAGE_ORDER
   (Sashiko)
 - Update commit message (Sashiko)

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
Reviewed-by: Natalie Vock <nat@pixelcluster.dev>
---
 drivers/gpu/drm/ttm/ttm_pool.c | 76 +++++++++++++++++++++++++++++++---
 drivers/gpu/drm/ttm/ttm_tt.c   |  3 ++
 include/drm/ttm/ttm_tt.h       | 36 ++++++++++++++++
 3 files changed, 110 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index c6fbcdba9bdb..1753529b9a01 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -91,6 +91,11 @@ struct ttm_pool_dma {
  * @dma_addr: Pointer to the next tt dma_address entry to populate if any.
  * @remaining_pages: Remaining pages to populate.
  * @tt_caching: The requested cpu-caching for the pages allocated.
+ * @nr_suboptimal_pages: Number of pages backed below the pool's beneficial
+ * order that could be upgraded (see ttm_pool_account_chunk()).
+ * @first_page: The tt's first page pointer, to derive the current offset.
+ * @num_pages: Number of pages in the tt.
+ * @beneficial_order: The pool's beneficial order.
  */
 struct ttm_pool_alloc_state {
 	struct page **pages;
@@ -98,6 +103,10 @@ struct ttm_pool_alloc_state {
 	dma_addr_t *dma_addr;
 	pgoff_t remaining_pages;
 	enum ttm_caching tt_caching;
+	pgoff_t nr_suboptimal_pages;
+	struct page **first_page;
+	pgoff_t num_pages;
+	unsigned int beneficial_order;
 };
 
 /**
@@ -587,6 +596,45 @@ static pgoff_t ttm_pool_unmap_and_free(struct ttm_pool *pool, struct page *page,
 	return nr;
 }
 
+/*
+ * The beneficial order sub-optimal pages are tracked against. Allocations are
+ * capped at MAX_PAGE_ORDER, so a larger beneficial order can never be
+ * satisfied and tracking is disabled rather than flagging every region.
+ */
+static unsigned int ttm_pool_tracked_order(struct ttm_pool *pool)
+{
+	unsigned int order = ttm_pool_beneficial_order(pool);
+
+	return order <= MAX_PAGE_ORDER ? order : 0;
+}
+
+/*
+ * Account a chunk of @nr pages about to be committed at the current offset.
+ * Only chunks below the beneficial order that sit in a beneficial-order aligned
+ * region fully inside the tt count as sub-optimal: the unaligned trailing tail
+ * can never be backed at the beneficial order.
+ *
+ * Called from the commit step itself (before any restore snapshot is taken), so
+ * the count is never lost when an interrupted restore is resumed.
+ */
+static void ttm_pool_account_chunk(struct ttm_pool_alloc_state *alloc,
+				   pgoff_t nr)
+{
+	pgoff_t bnr = 1UL << alloc->beneficial_order;
+	pgoff_t off = alloc->pages - alloc->first_page;
+
+	if (alloc->beneficial_order && nr < bnr &&
+	    round_down(off, bnr) + bnr <= alloc->num_pages)
+		alloc->nr_suboptimal_pages += nr;
+}
+
+/* Publish the sub-optimal accounting of a completed allocation to @tt. */
+static void ttm_pool_alloc_state_finish(struct ttm_tt *tt,
+					const struct ttm_pool_alloc_state *alloc)
+{
+	tt->nr_suboptimal_pages = alloc->nr_suboptimal_pages;
+}
+
 /* Populate the page-array using the most recent allocated multi-order page. */
 static void ttm_pool_allocated_page_commit(struct page *allocated,
 					   dma_addr_t first_dma,
@@ -595,6 +643,8 @@ static void ttm_pool_allocated_page_commit(struct page *allocated,
 {
 	pgoff_t i;
 
+	ttm_pool_account_chunk(alloc, nr);
+
 	for (i = 0; i < nr; ++i)
 		*alloc->pages++ = allocated++;
 
@@ -787,7 +837,8 @@ static void ttm_pool_free_range(struct ttm_pool *pool, struct ttm_tt *tt,
 	}
 }
 
-static void ttm_pool_alloc_state_init(const struct ttm_tt *tt,
+static void ttm_pool_alloc_state_init(struct ttm_pool *pool,
+				      const struct ttm_tt *tt,
 				      struct ttm_pool_alloc_state *alloc)
 {
 	alloc->pages = tt->pages;
@@ -795,6 +846,10 @@ static void ttm_pool_alloc_state_init(const struct ttm_tt *tt,
 	alloc->dma_addr = tt->dma_address;
 	alloc->remaining_pages = tt->num_pages;
 	alloc->tt_caching = tt->caching;
+	alloc->nr_suboptimal_pages = 0;
+	alloc->first_page = tt->pages;
+	alloc->num_pages = tt->num_pages;
+	alloc->beneficial_order = ttm_pool_tracked_order(pool);
 }
 
 /*
@@ -922,13 +977,18 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		   struct ttm_operation_ctx *ctx)
 {
 	struct ttm_pool_alloc_state alloc;
+	int ret;
 
 	if (WARN_ON(ttm_tt_is_backed_up(tt)))
 		return -EINVAL;
 
-	ttm_pool_alloc_state_init(tt, &alloc);
+	ttm_pool_alloc_state_init(pool, tt, &alloc);
+
+	ret = __ttm_pool_alloc(pool, tt, ctx, &alloc, NULL);
+	if (!ret)
+		ttm_pool_alloc_state_finish(tt, &alloc);
 
-	return __ttm_pool_alloc(pool, tt, ctx, &alloc, NULL);
+	return ret;
 }
 EXPORT_SYMBOL(ttm_pool_alloc);
 
@@ -958,7 +1018,7 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 	if (!restore) {
 		gfp_t gfp = GFP_KERNEL | __GFP_NOWARN;
 
-		ttm_pool_alloc_state_init(tt, &alloc);
+		ttm_pool_alloc_state_init(pool, tt, &alloc);
 		if (ctx->gfp_retry_mayfail)
 			gfp |= __GFP_RETRY_MAYFAIL;
 
@@ -973,6 +1033,7 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		tt->restore = restore;
 	} else {
 		alloc = restore->snapshot_alloc;
+
 		if (ttm_pool_restore_valid(restore)) {
 			ret = ttm_pool_restore_commit(restore, tt->backup,
 						      ctx, &alloc);
@@ -988,11 +1049,16 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 			kfree(tt->restore);
 			tt->restore = NULL;
 
+			ttm_pool_alloc_state_finish(tt, &alloc);
 			return 0;
 		}
 	}
 
-	return __ttm_pool_alloc(pool, tt, ctx, &alloc, restore);
+	ret = __ttm_pool_alloc(pool, tt, ctx, &alloc, restore);
+	if (!ret)
+		ttm_pool_alloc_state_finish(tt, &alloc);
+
+	return ret;
 }
 
 /**
diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
index b645a1818184..748f67995097 100644
--- a/drivers/gpu/drm/ttm/ttm_tt.c
+++ b/drivers/gpu/drm/ttm/ttm_tt.c
@@ -164,6 +164,7 @@ static void ttm_tt_init_fields(struct ttm_tt *ttm,
 	ttm->caching = caching;
 	ttm->restore = NULL;
 	ttm->backup = NULL;
+	ttm->nr_suboptimal_pages = 0;
 }
 
 int ttm_tt_init(struct ttm_tt *ttm, struct ttm_buffer_object *bo,
@@ -290,6 +291,7 @@ long ttm_tt_backup(struct ttm_device *bdev, struct ttm_tt *tt,
 	if (ret > 0) {
 		tt->page_flags &= ~TTM_TT_FLAG_PRIV_POPULATED;
 		tt->page_flags |= TTM_TT_FLAG_BACKED_UP;
+		tt->nr_suboptimal_pages = 0;
 	}
 
 	return ret;
@@ -447,6 +449,7 @@ void ttm_tt_unpopulate(struct ttm_device *bdev, struct ttm_tt *ttm)
 	}
 
 	ttm->page_flags &= ~TTM_TT_FLAG_PRIV_POPULATED;
+	ttm->nr_suboptimal_pages = 0;
 }
 EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_unpopulate);
 
diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
index 406437ad674b..920f98315324 100644
--- a/include/drm/ttm/ttm_tt.h
+++ b/include/drm/ttm/ttm_tt.h
@@ -126,6 +126,13 @@ struct ttm_tt {
 	enum ttm_caching caching;
 	/** @restore: Partial restoration from backup state. TTM private */
 	struct ttm_pool_tt_restore *restore;
+	/**
+	 * @nr_suboptimal_pages: Number of pages backed below the pool's
+	 * beneficial order that could be upgraded to it. Recorded by the pool
+	 * allocator on populate and reset when the pages are released. Use
+	 * ttm_tt_suboptimal_pages() to access.
+	 */
+	pgoff_t nr_suboptimal_pages;
 };
 
 /**
@@ -179,6 +186,35 @@ static inline void ttm_tt_clear_backed_up(struct ttm_tt *tt)
 	tt->page_flags &= ~TTM_TT_FLAG_BACKED_UP;
 }
 
+/**
+ * ttm_tt_is_beneficial_order_failed() - Whether the tt is backed at a
+ * sub-optimal page order
+ * @tt: The struct ttm_tt.
+ *
+ * Return: true if the pool allocator had to fall back below the pool's
+ * beneficial order for any region of @tt that could be upgraded to it, i.e.
+ * the object may benefit from being defragmented. False otherwise, including
+ * when @tt isn't populated.
+ */
+static inline bool ttm_tt_is_beneficial_order_failed(const struct ttm_tt *tt)
+{
+	return tt->nr_suboptimal_pages;
+}
+
+/**
+ * ttm_tt_suboptimal_pages() - Pages backed below the pool's beneficial order
+ * @tt: The struct ttm_tt.
+ *
+ * Only chunks in a beneficial-order aligned region that fully fits in @tt are
+ * counted, i.e. pages that could be upgraded to the beneficial order.
+ *
+ * Return: The number of such pages, 0 if @tt isn't populated.
+ */
+static inline pgoff_t ttm_tt_suboptimal_pages(const struct ttm_tt *tt)
+{
+	return tt->nr_suboptimal_pages;
+}
+
 /**
  * ttm_tt_create
  *
-- 
2.34.1

