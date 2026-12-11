Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A37B60A2636
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=edfImiRw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A188C11312B;
	Fri, 11 Dec 2026 01:57:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2BCE10E03C;
 Fri, 11 Dec 2026 01:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796954260; x=1828490260;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yWt/n77F5f1Ye2PmotCMZurSHan828l0WXK0vEOfOpw=;
 b=edfImiRws2U2aELgKbgKeoIFpNDpcLFEHha6sB/8FfFJuLLqnaqdMb2/
 lG98Ovo3WV17qiAQqDBwWrqj62mtrkOQJaGQ9ZMMGn7D6PUqsGQV5eFs0
 qXYbfKwp9f78fM6299NnfydlDLShsgcV7jed38MsU+6iP5wLulBmr3yrb
 TEGm0wKp6nsjyy45pm+hAvJjInSSPWdmY0pXY0UzvcgHYdv4FR/7jCfN+
 dJgo95CkFqV8VdIYJAHqUZDJKBWvSL9cTtoxf6ZZAyC89cBNr6eo2mvom
 tNJpOklnZDXUl4BW9FksIH9A9IHCwdy6jJ3Zj6WaEIwedCiOYO+P+t8FH A==;
X-CSE-ConnectionGUID: XnrbWxnTS/ygBBU92Ndneg==
X-CSE-MsgGUID: ut9Ni6ArRAGv7TAWcVIE8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958117"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958117"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:57:35 -0800
X-CSE-ConnectionGUID: R3Gm2HygRMqR/71NxboVpw==
X-CSE-MsgGUID: UyUh5Ae1R+eENGwICJ4Nlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228801"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:57:34 -0800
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
Subject: [PATCH v7 03/30] drm/ttm: Record sub-optimal page order allocations
 in ttm_tt
Date: Thu, 10 Dec 2026 17:57:01 -0800
Message-Id: <20261211015728.724000-4-matthew.brost@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211015728.724000-1-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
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

When __ttm_pool_alloc() fails to allocate a chunk at the device's
beneficial order and falls back to a smaller order, the object ends up
backed by a sub-optimal set of pages. Nothing currently records this, so
a driver has no way to know an object would benefit from being re-backed
with beneficial-order pages later.

Add TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED to struct ttm_tt page_flags,
cleared at the start of every fresh allocation (in both ttm_pool_alloc()
and ttm_pool_restore_and_alloc()). Set it in __ttm_pool_alloc() when an
allocation at exactly the beneficial order fails before dropping to a
lower order.

Drivers can use this hint to queue the buffer object for later
defragmentation.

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
 drivers/gpu/drm/ttm/ttm_pool.c | 85 ++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/ttm/ttm_tt.c   |  1 +
 include/drm/ttm/ttm_tt.h       | 44 +++++++++++++++++-
 3 files changed, 124 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index c6fbcdba9bdb..cc8f02ffe7b7 100644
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
@@ -587,6 +596,41 @@ static pgoff_t ttm_pool_unmap_and_free(struct ttm_pool *pool, struct page *page,
 	return nr;
 }
 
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
+/*
+ * Publish the sub-optimal accounting of a completed allocation to @tt, and
+ * derive the beneficial-order failed flag from it so the two never disagree,
+ * e.g. after a resumed restore that cleared the flag.
+ */
+static void ttm_pool_alloc_state_finish(struct ttm_tt *tt,
+					const struct ttm_pool_alloc_state *alloc)
+{
+	tt->nr_suboptimal_pages = alloc->nr_suboptimal_pages;
+	if (alloc->nr_suboptimal_pages)
+		tt->page_flags |= TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
+	else
+		tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
+}
+
 /* Populate the page-array using the most recent allocated multi-order page. */
 static void ttm_pool_allocated_page_commit(struct page *allocated,
 					   dma_addr_t first_dma,
@@ -595,6 +639,8 @@ static void ttm_pool_allocated_page_commit(struct page *allocated,
 {
 	pgoff_t i;
 
+	ttm_pool_account_chunk(alloc, nr);
+
 	for (i = 0; i < nr; ++i)
 		*alloc->pages++ = allocated++;
 
@@ -787,7 +833,8 @@ static void ttm_pool_free_range(struct ttm_pool *pool, struct ttm_tt *tt,
 	}
 }
 
-static void ttm_pool_alloc_state_init(const struct ttm_tt *tt,
+static void ttm_pool_alloc_state_init(struct ttm_pool *pool,
+				      const struct ttm_tt *tt,
 				      struct ttm_pool_alloc_state *alloc)
 {
 	alloc->pages = tt->pages;
@@ -795,6 +842,10 @@ static void ttm_pool_alloc_state_init(const struct ttm_tt *tt,
 	alloc->dma_addr = tt->dma_address;
 	alloc->remaining_pages = tt->num_pages;
 	alloc->tt_caching = tt->caching;
+	alloc->nr_suboptimal_pages = 0;
+	alloc->first_page = tt->pages;
+	alloc->num_pages = tt->num_pages;
+	alloc->beneficial_order = ttm_pool_beneficial_order(pool);
 }
 
 /*
@@ -812,6 +863,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 			    struct ttm_pool_alloc_state *alloc,
 			    struct ttm_pool_tt_restore *restore)
 {
+	const unsigned int beneficial_order = ttm_pool_beneficial_order(pool);
 	enum ttm_caching page_caching;
 	gfp_t gfp_flags = GFP_USER;
 	pgoff_t caching_divide;
@@ -862,6 +914,16 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		/* If that fails, lower the order if possible and retry. */
 		if (!p) {
 			if (order) {
+				/*
+				 * Failing to allocate at the device's beneficial
+				 * order means we are about to back this object
+				 * with a sub-optimal (smaller order) set of
+				 * pages. Record it so the driver can later try to
+				 * defragment the object back to beneficial order.
+				 */
+				if (beneficial_order && order == beneficial_order)
+					tt->page_flags |=
+						TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
 				--order;
 				page_caching = tt->caching;
 				allow_pools = true;
@@ -922,13 +984,19 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		   struct ttm_operation_ctx *ctx)
 {
 	struct ttm_pool_alloc_state alloc;
+	int ret;
 
 	if (WARN_ON(ttm_tt_is_backed_up(tt)))
 		return -EINVAL;
 
-	ttm_pool_alloc_state_init(tt, &alloc);
+	tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
+	ttm_pool_alloc_state_init(pool, tt, &alloc);
+
+	ret = __ttm_pool_alloc(pool, tt, ctx, &alloc, NULL);
+	if (!ret)
+		ttm_pool_alloc_state_finish(tt, &alloc);
 
-	return __ttm_pool_alloc(pool, tt, ctx, &alloc, NULL);
+	return ret;
 }
 EXPORT_SYMBOL(ttm_pool_alloc);
 
@@ -958,7 +1026,8 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 	if (!restore) {
 		gfp_t gfp = GFP_KERNEL | __GFP_NOWARN;
 
-		ttm_pool_alloc_state_init(tt, &alloc);
+		tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
+		ttm_pool_alloc_state_init(pool, tt, &alloc);
 		if (ctx->gfp_retry_mayfail)
 			gfp |= __GFP_RETRY_MAYFAIL;
 
@@ -973,6 +1042,7 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 		tt->restore = restore;
 	} else {
 		alloc = restore->snapshot_alloc;
+
 		if (ttm_pool_restore_valid(restore)) {
 			ret = ttm_pool_restore_commit(restore, tt->backup,
 						      ctx, &alloc);
@@ -988,11 +1058,16 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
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
index b645a1818184..66d86c45fc2a 100644
--- a/drivers/gpu/drm/ttm/ttm_tt.c
+++ b/drivers/gpu/drm/ttm/ttm_tt.c
@@ -164,6 +164,7 @@ static void ttm_tt_init_fields(struct ttm_tt *ttm,
 	ttm->caching = caching;
 	ttm->restore = NULL;
 	ttm->backup = NULL;
+	ttm->nr_suboptimal_pages = 0;
 }
 
 int ttm_tt_init(struct ttm_tt *ttm, struct ttm_buffer_object *bo,
diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
index 406437ad674b..4e428ec3c8be 100644
--- a/include/drm/ttm/ttm_tt.h
+++ b/include/drm/ttm/ttm_tt.h
@@ -90,6 +90,14 @@ struct ttm_tt {
 	 * TTM_TT_FLAG_BACKED_UP: TTM internal only. This is set if the
 	 * struct ttm_tt has been (possibly partially) backed up.
 	 *
+	 * TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED: Set by the TTM pool allocator
+	 * when at least one chunk that could have been allocated at the pool's
+	 * beneficial order had to fall back to a smaller order. This indicates
+	 * that a sub-optimal set of pages was chosen for this object, and can
+	 * be used by drivers to queue the buffer object for later
+	 * defragmentation. Drivers should access this via the
+	 * ttm_tt_is_beneficial_order_failed() helper.
+	 *
 	 * TTM_TT_FLAG_PRIV_POPULATED: TTM internal only. DO NOT USE. This is
 	 * set by TTM after ttm_tt_populate() has successfully returned, and is
 	 * then unset when TTM calls ttm_tt_unpopulate().
@@ -101,8 +109,9 @@ struct ttm_tt {
 #define TTM_TT_FLAG_EXTERNAL_MAPPABLE	BIT(3)
 #define TTM_TT_FLAG_DECRYPTED		BIT(4)
 #define TTM_TT_FLAG_BACKED_UP	        BIT(5)
+#define TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED	BIT(6)
 
-#define TTM_TT_FLAG_PRIV_POPULATED	BIT(6)
+#define TTM_TT_FLAG_PRIV_POPULATED	BIT(7)
 	uint32_t page_flags;
 	/** @num_pages: Number of pages in the page array. */
 	uint32_t num_pages;
@@ -126,6 +135,12 @@ struct ttm_tt {
 	enum ttm_caching caching;
 	/** @restore: Partial restoration from backup state. TTM private */
 	struct ttm_pool_tt_restore *restore;
+	/**
+	 * @nr_suboptimal_pages: Number of pages backed below the pool's
+	 * beneficial order that could be upgraded to it. Recorded by the pool
+	 * allocator on populate. Use ttm_tt_suboptimal_pages() to access.
+	 */
+	pgoff_t nr_suboptimal_pages;
 };
 
 /**
@@ -179,6 +194,33 @@ static inline void ttm_tt_clear_backed_up(struct ttm_tt *tt)
 	tt->page_flags &= ~TTM_TT_FLAG_BACKED_UP;
 }
 
+/**
+ * ttm_tt_is_beneficial_order_failed() - Whether the tt is backed at a
+ * sub-optimal page order
+ * @tt: The struct ttm_tt.
+ *
+ * Return: true if the pool allocator had to fall back below the pool's
+ * beneficial order when backing this tt, false otherwise.
+ */
+static inline bool ttm_tt_is_beneficial_order_failed(const struct ttm_tt *tt)
+{
+	return tt->page_flags & TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
+}
+
+/**
+ * ttm_tt_suboptimal_pages() - Pages backed below the pool's beneficial order
+ * @tt: The struct ttm_tt.
+ *
+ * Only chunks in a beneficial-order aligned region that fully fits in @tt are
+ * counted, i.e. pages that could be upgraded to the beneficial order.
+ *
+ * Return: The number of such pages recorded on the last populate.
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

