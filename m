Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFCF606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Su1CTetY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C860510FC53;
	Wed, 16 Dec 2026 05:45:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27D5910F62C;
 Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399888; x=1828935888;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=C7yIOodO2v6yLig2iifMoUKsp7xHDnVz1tAzUVGv3NM=;
 b=Su1CTetYORLKab/y1fmnYKy8FPQ7iBP9MAj63crdU6gCRxg9i4fUyzh+
 jCoNd7Zs8kNEIWq0t4PXWh3sjGKIh4p+vBrv4d//+L/0k6EkTMbaSfd3j
 +f+LPpkN6E6f7EZZffTDr7Cj1A9lX1HMpTex0oW+FFNAgSLxdFam77ZaF
 1ySwpoEaHuJOLA1PWPcz976Vp/gnLmgUA/8hySJr5u4RG/19URAEoiBdB
 TxMv4c9Z1RsurhWMnL8qSaV7gm3r1lsjcgzJ6ThMUE8OcJavsDwASA0ug
 CkLTDayTCrENqB0O8kag8t8OJ6IrckR73A1B6BoAWK4w7fLNZ7943ptNQ A==;
X-CSE-ConnectionGUID: 3nmCmJg6RUyMVnEUKXYryg==
X-CSE-MsgGUID: F9dl3N2TSY6bJyS8pO+5Bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354519"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354519"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:36 -0800
X-CSE-ConnectionGUID: uYk7pxRJSHSuQ1S0ggdNNQ==
X-CSE-MsgGUID: BgFIconaTROZnXE6uvQQZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339197"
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
Subject: [PATCH v9 08/29] drm/ttm: Add ttm_bo_defrag()
Date: Tue, 15 Dec 2026 21:44:08 -0800
Message-Id: <20261216054429.1443990-9-matthew.brost@intel.com>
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

A buffer object whose pages had to fall back below the pool's beneficial
order (see ttm_tt_suboptimal_pages()) keeps those sub-optimal
pages for its whole lifetime, costing GPU and IOMMU TLB efficiency.

Add ttm_bo_defrag(), a dedicated entry point that re-backs such an
object with beneficial-order pages. Unlike a move it leaves the
resource untouched and does not go through ttm_bo_validate():

- A new tt is created for the object and populated by TTM itself, through
  the new ttm_tt_defrag() rather than ttm_tt_populate() and the driver
  populate hook: each beneficial-order aligned region backed by
  sub-optimal chunks gets a chunk preallocated with
  ttm_pool_prealloc_fill(), and every other chunk is borrowed from the
  old tt (same page, same dma address) rather than reallocated. No
  beneficial-order allocation happens under the dma-resv lock: when the
  preallocated chunks run out the rest is borrowed and the new tt stays
  flagged for another pass. Upgrading nothing fails with -ENOMEM.
- A tt is only charged for the pages it owns, see ttm_tt_owned_pages():
  the new tt for the chunks it did not borrow and, once the
  defragmentation succeeded, the old tt for the chunks that were
  replaced. Nothing is swapped out to make room: if the new chunks would
  exceed the global page limit the defragmentation fails with -ENOMEM.
- The new, optional ttm_device_funcs.defrag callback then lets the
  driver copy the replaced chunks, fence the copy into the object's
  dma-resv and switch its device mappings over to the new tt. It also
  does for the new tt whatever the driver's populate hook does besides
  allocating pages, such as mapping and accounting them.
- On success the borrowed chunks are disowned from the old tt, which is
  released on a ghost object once the copy has signaled. On failure the
  borrowed chunks are disowned from the new tt instead, the new tt is
  freed without the driver's unpopulate hook and the object is left as
  it was.

v7:
 - New patch (Natalie)
v8:
 - Add kernel fences to the ghost one by one, not as a container (Sashiko)
 - Add TODO for double-counted borrowed pages (Sashiko)
 - Document NULL pages and populate unwind requirements of .defrag
   (Sashiko)
 - Don't defrag if the beneficial order exceeds MAX_PAGE_ORDER (Sashiko)
 - Adjust for TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED removal (Sashiko)
 - Keep TTM_TT_FLAG_ZERO_ALLOC on the new tt
v9:
 - Add ttm_tt_defrag() rather than populating the new tt through
   ttm_tt_populate() (Natalie)
 - Don't call the driver populate / unpopulate hooks for the new tt,
   which also removes the populate unwind requirement of .defrag
   (Natalie, Sashiko)
 - Only charge a tt for the pages it owns, drop the double-counting
   TODO (Natalie)
 - Fail rather than swap out if the new chunks exceed the global page
   limit (Natalie)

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
 drivers/gpu/drm/ttm/ttm_bo_internal.h   |   7 ++
 drivers/gpu/drm/ttm/ttm_bo_util.c       | 140 +++++++++++++++++++++
 drivers/gpu/drm/ttm/ttm_pool.c          | 155 ++++++++++++++++++++++++
 drivers/gpu/drm/ttm/ttm_pool_internal.h |   5 +
 drivers/gpu/drm/ttm/ttm_tt.c            | 125 ++++++++++++++++++-
 include/drm/ttm/ttm_bo.h                |   2 +
 include/drm/ttm/ttm_device.h            |  40 ++++++
 include/drm/ttm/ttm_tt.h                |  25 ++++
 8 files changed, 494 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/ttm/ttm_bo_internal.h b/drivers/gpu/drm/ttm/ttm_bo_internal.h
index e0d48eac74b0..2ffc3a2730fc 100644
--- a/drivers/gpu/drm/ttm/ttm_bo_internal.h
+++ b/drivers/gpu/drm/ttm/ttm_bo_internal.h
@@ -57,4 +57,11 @@ ttm_bo_get_unless_zero(struct ttm_buffer_object *bo)
 
 void ttm_bo_put(struct ttm_buffer_object *bo);
 
+/* ttm_tt.c */
+int ttm_tt_defrag(struct ttm_device *bdev, struct ttm_tt *ttm,
+		  struct ttm_tt *src, struct ttm_pool_prealloc *pp);
+void ttm_tt_defrag_commit(struct ttm_tt *ttm, struct ttm_tt *src);
+void ttm_tt_defrag_abort(struct ttm_device *bdev, struct ttm_tt *ttm,
+			 struct ttm_tt *src, struct ttm_pool_prealloc *pp);
+
 #endif
diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
index 8c5de3a0506f..e484e4f9bb0c 100644
--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -663,6 +663,146 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_object *bo,
 	return 0;
 }
 
+/*
+ * Release @old_tt once the copy out of it has finished: hang it on a ghost
+ * object fenced by @bo's kernel fences (which include the defrag copy), or
+ * tear it down synchronously if the ghost can't be created.
+ */
+static void ttm_bo_defrag_release_old_tt(struct ttm_buffer_object *bo,
+					 struct ttm_tt *old_tt)
+{
+	struct ttm_resource *res = bo->resource;
+	struct ttm_buffer_object *ghost;
+	struct dma_resv_iter cursor;
+	struct dma_fence *fence;
+	int ret;
+
+	if (dma_resv_test_signaled(bo->base.resv, DMA_RESV_USAGE_KERNEL))
+		goto destroy;
+
+	/* The ghost holds only @old_tt, @bo keeps its resource. */
+	bo->resource = NULL;
+	ret = ttm_buffer_object_transfer(bo, &ghost);
+	bo->resource = res;
+	if (ret)
+		goto wait;
+
+	/* Copy fences one by one, dma_resv_add_fence() rejects containers. */
+	dma_resv_for_each_fence(&cursor, bo->base.resv, DMA_RESV_USAGE_KERNEL,
+				fence) {
+		if (dma_fence_is_signaled(fence))
+			continue;
+
+		ret = dma_resv_reserve_fences(&ghost->base._resv, 1);
+		if (ret)
+			break;
+
+		dma_resv_add_fence(&ghost->base._resv, fence,
+				   DMA_RESV_USAGE_KERNEL);
+	}
+
+	/* Couldn't fence the ghost, so make sure the copy is done instead. */
+	if (ret)
+		dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_KERNEL,
+				      false, MAX_SCHEDULE_TIMEOUT);
+
+	ghost->ttm = old_tt;
+	dma_resv_unlock(&ghost->base._resv);
+	ttm_bo_put(ghost);
+	return;
+
+wait:
+	dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_KERNEL, false,
+			      MAX_SCHEDULE_TIMEOUT);
+destroy:
+	ttm_tt_unpopulate(bo->bdev, old_tt);
+	ttm_tt_destroy(bo->bdev, old_tt);
+}
+
+/**
+ * ttm_bo_defrag() - Re-back a buffer object with beneficial-order pages
+ * @bo: The buffer object, with its dma-resv lock held.
+ * @ctx: The operation context.
+ * @pp: Beneficial-order chunks preallocated with ttm_pool_prealloc_fill().
+ *
+ * Build a new tt for @bo in which every beneficial-order region currently
+ * backed by sub-optimal chunks gets one of the chunks from @pp, while all
+ * other chunks are shared with the current tt rather than reallocated. The
+ * driver's &ttm_device_funcs.defrag callback then copies the replaced chunks
+ * and switches the device mappings over, after which the old tt is released
+ * once the copy has signaled. The resource of @bo is left untouched.
+ *
+ * No memory is allocated at the beneficial order under the lock: if @pp runs
+ * out, the remaining sub-optimal regions are kept and the new tt stays flagged
+ * with ttm_tt_is_beneficial_order_failed() for another pass.
+ *
+ * Return: 0 on success or if there was nothing to defragment, -ENOMEM if no
+ * region could be upgraded or the new chunks would exceed the global page
+ * limit, -EBUSY if @bo can't currently be defragmented,
+ * -EOPNOTSUPP if the driver doesn't support it, or another negative error code
+ * on failure. On failure @bo is left as it was.
+ */
+int ttm_bo_defrag(struct ttm_buffer_object *bo, struct ttm_operation_ctx *ctx,
+		  struct ttm_pool_prealloc *pp)
+{
+	struct ttm_device *bdev = bo->bdev;
+	struct ttm_tt *old_tt = bo->ttm;
+	struct ttm_tt *new_tt;
+	int ret;
+
+	dma_resv_assert_held(bo->base.resv);
+
+	if (!bdev->funcs->defrag)
+		return -EOPNOTSUPP;
+
+	if (!old_tt || !ttm_tt_suboptimal_pages(old_tt))
+		return 0;
+
+	if (bo->type == ttm_bo_type_sg || bo->pin_count || !bo->resource ||
+	    !ttm_manager_type(bdev, bo->resource->mem_type)->use_tt ||
+	    !ttm_tt_is_populated(old_tt) || ttm_tt_is_swapped(old_tt))
+		return -EBUSY;
+
+	if (pp->used >= pp->count)
+		return -ENOMEM;
+
+	/*
+	 * The new tt stays with @bo, so it must keep clearing pages on later
+	 * populates if the old one did.
+	 */
+	bo->ttm = NULL;
+	ret = ttm_tt_create(bo, old_tt->page_flags & TTM_TT_FLAG_ZERO_ALLOC);
+	new_tt = bo->ttm;
+	bo->ttm = old_tt;
+	if (ret)
+		return ret;
+
+	ret = ttm_tt_defrag(bdev, new_tt, old_tt, pp);
+	if (ret)
+		goto err_destroy;
+
+	/* CPU mappings of @old_tt must not outlive the copy out of it. */
+	ttm_bo_unmap_virtual(bo);
+
+	bo->ttm = new_tt;
+	ret = bdev->funcs->defrag(bo, old_tt, ctx);
+	if (ret) {
+		bo->ttm = old_tt;
+		ttm_tt_defrag_abort(bdev, new_tt, old_tt, pp);
+		goto err_destroy;
+	}
+
+	ttm_tt_defrag_commit(new_tt, old_tt);
+	ttm_bo_defrag_release_old_tt(bo, old_tt);
+
+	return 0;
+
+err_destroy:
+	ttm_tt_destroy(bdev, new_tt);
+	return ret;
+}
+EXPORT_SYMBOL(ttm_bo_defrag);
+
 static void ttm_bo_move_pipeline_evict(struct ttm_buffer_object *bo,
 				       struct dma_fence *fence)
 {
diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
index 882d0a3d73e8..ab4e5e80d07a 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -1044,6 +1044,161 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 	return r;
 }
 
+/*
+ * Borrow the @nr page chunk at @off of @src into @alloc. The pages stay owned
+ * by @src until ttm_bo_defrag() commits.
+ */
+static void ttm_pool_defrag_borrow(const struct ttm_tt *src, pgoff_t off,
+				   pgoff_t nr, struct ttm_pool_alloc_state *alloc)
+{
+	ttm_pool_account_chunk(alloc, nr);
+
+	memcpy(alloc->pages, &src->pages[off], nr * sizeof(*alloc->pages));
+	alloc->pages += nr;
+	alloc->remaining_pages -= nr;
+
+	if (alloc->dma_addr) {
+		memcpy(alloc->dma_addr, &src->dma_address[off],
+		       nr * sizeof(*alloc->dma_addr));
+		alloc->dma_addr += nr;
+	}
+}
+
+/* Install the next preallocated chunk of @pp into @alloc. */
+static int ttm_pool_defrag_install(struct ttm_pool *pool,
+				   struct ttm_pool_prealloc *pp,
+				   struct ttm_pool_alloc_state *alloc)
+{
+	unsigned int i = pp->used++;
+	struct page *p = pp->pages[i];
+	dma_addr_t dma = 0;
+	int r;
+
+	if (alloc->dma_addr) {
+		if (pp->dma_addrs) {
+			dma = pp->dma_addrs[i];
+		} else {
+			r = ttm_pool_map(pool, pp->order, p, &dma);
+			if (r) {
+				ttm_pool_free_page(pool, pp->caching, pp->order,
+						   p, false);
+				return r;
+			}
+		}
+	} else if (pp->dma_addrs) {
+		ttm_pool_unmap(pool, pp->dma_addrs[i], 1U << pp->order);
+	}
+
+	ttm_pool_allocated_page_commit(p, dma, alloc, 1UL << pp->order);
+
+	return 0;
+}
+
+/**
+ * ttm_pool_defrag_disown() - Drop the chunks a tt shares with another tt
+ * @tt: The tt to clear the shared slots of.
+ * @src: The tt the chunks may be shared with.
+ *
+ * A defragmented tt borrows chunks of its source tt (the same struct page at
+ * the same index) instead of reallocating them. Clear @tt's slots for every
+ * chunk it shares with @src, so tearing @tt down leaves those pages to @src.
+ * Used to unwind a failed defragmentation (disown from the new tt) and to
+ * commit a successful one (disown from the old tt).
+ */
+void ttm_pool_defrag_disown(struct ttm_tt *tt, const struct ttm_tt *src)
+{
+	pgoff_t i = 0, nr;
+
+	/* Defrag never runs on DMA-alloc pools, so page->private is the order. */
+	for (i = 0; i < tt->num_pages; i += nr) {
+		struct page *p = src->pages[i];
+
+		nr = p ? 1UL << ttm_pool_page_order_nodma(p) : 1;
+		nr = min(nr, tt->num_pages - i);
+		if (p && tt->pages[i] == p)
+			memset(&tt->pages[i], 0, nr * sizeof(*tt->pages));
+	}
+}
+
+/**
+ * ttm_pool_defrag_alloc() - Fill a tt as a defragmented copy of another tt
+ * @pool: The pool @src and @pp were allocated from.
+ * @tt: The unpopulated tt to fill.
+ * @src: The populated tt being defragmented.
+ * @pp: Preallocated beneficial-order chunks to upgrade @src with.
+ *
+ * Every beneficial-order aligned region of @src backed by sub-optimal chunks
+ * gets a chunk from @pp, everything else is borrowed from @src as is. Once the
+ * bag runs dry the remainder is borrowed and @tt is left flagged as
+ * sub-optimal. The caller, ttm_tt_defrag(), validates the arguments.
+ *
+ * Source chunks are self-aligned (see __ttm_pool_alloc()), so a sub-optimal
+ * chunk at a beneficial-order boundary means the whole region is made of
+ * sub-optimal chunks, and every offset visited here is a source chunk head.
+ *
+ * Return: 0 on success, -ENOMEM if no region could be upgraded, or another
+ * negative error code on failure, in which case @tt holds no pages.
+ */
+int ttm_pool_defrag_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
+			  const struct ttm_tt *src,
+			  struct ttm_pool_prealloc *pp)
+{
+	unsigned int beneficial = ttm_pool_tracked_order(pool);
+	pgoff_t bnr = 1UL << beneficial;
+	struct ttm_pool_alloc_state alloc;
+	bool upgraded = false;
+	pgoff_t off = 0;
+	int r;
+
+	ttm_pool_alloc_state_init(pool, tt, &alloc);
+
+	while (alloc.remaining_pages) {
+		struct page *p = src->pages[off];
+		unsigned int order;
+		pgoff_t nr;
+
+		if (WARN_ON_ONCE(!p)) {
+			r = -EINVAL;
+			goto err_free;
+		}
+
+		order = ttm_pool_page_order_nodma(p);
+		nr = 1UL << order;
+		if (WARN_ON_ONCE(!IS_ALIGNED(off, nr) ||
+				 nr > alloc.remaining_pages)) {
+			r = -EINVAL;
+			goto err_free;
+		}
+
+		if (order < beneficial && IS_ALIGNED(off, bnr) &&
+		    bnr <= alloc.remaining_pages && pp->used < pp->count) {
+			r = ttm_pool_defrag_install(pool, pp, &alloc);
+			if (r)
+				goto err_free;
+			upgraded = true;
+			off += bnr;
+			continue;
+		}
+
+		ttm_pool_defrag_borrow(src, off, nr, &alloc);
+		off += nr;
+	}
+
+	if (!upgraded) {
+		r = -ENOMEM;
+		goto err_free;
+	}
+
+	ttm_pool_alloc_state_finish(tt, &alloc);
+
+	return 0;
+
+err_free:
+	ttm_pool_defrag_disown(tt, src);
+	ttm_pool_free_range(pool, tt, tt->caching, 0, off);
+	return r;
+}
+
 /**
  * ttm_pool_alloc - Fill a ttm_tt object
  *
diff --git a/drivers/gpu/drm/ttm/ttm_pool_internal.h b/drivers/gpu/drm/ttm/ttm_pool_internal.h
index cbb17a2129fe..4cd7efda05a4 100644
--- a/drivers/gpu/drm/ttm/ttm_pool_internal.h
+++ b/drivers/gpu/drm/ttm/ttm_pool_internal.h
@@ -30,4 +30,9 @@ static inline unsigned int ttm_pool_beneficial_order(struct ttm_pool *pool)
  */
 bool ttm_backup_fault_inject_folio(void);
 
+int ttm_pool_defrag_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
+			  const struct ttm_tt *src,
+			  struct ttm_pool_prealloc *pp);
+void ttm_pool_defrag_disown(struct ttm_tt *tt, const struct ttm_tt *src);
+
 #endif
diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
index 748f67995097..2985c39846b2 100644
--- a/drivers/gpu/drm/ttm/ttm_tt.c
+++ b/drivers/gpu/drm/ttm/ttm_tt.c
@@ -46,6 +46,7 @@
 #include <drm/ttm/ttm_bo.h>
 #include <drm/ttm/ttm_tt.h>
 
+#include "ttm_bo_internal.h"
 #include "ttm_module.h"
 #include "ttm_pool_internal.h"
 
@@ -165,6 +166,7 @@ static void ttm_tt_init_fields(struct ttm_tt *ttm,
 	ttm->restore = NULL;
 	ttm->backup = NULL;
 	ttm->nr_suboptimal_pages = 0;
+	ttm->nr_unowned_pages = 0;
 }
 
 int ttm_tt_init(struct ttm_tt *ttm, struct ttm_buffer_object *bo,
@@ -369,6 +371,18 @@ int ttm_tt_swapout(struct ttm_device *bdev, struct ttm_tt *ttm,
 }
 EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_swapout);
 
+/* Charge @nr pages of @ttm to (or with @nr < 0 uncharge from) the global count. */
+static void ttm_tt_charge(struct ttm_device *bdev, const struct ttm_tt *ttm,
+			  long nr)
+{
+	if (ttm->page_flags & TTM_TT_FLAG_EXTERNAL)
+		return;
+
+	atomic_long_add(nr, &ttm_pages_allocated);
+	if (ttm_pool_uses_dma32(&bdev->pool))
+		atomic_long_add(nr, &ttm_dma32_pages_allocated);
+}
+
 int ttm_tt_populate(struct ttm_device *bdev,
 		    struct ttm_tt *ttm, struct ttm_operation_ctx *ctx)
 {
@@ -441,15 +455,116 @@ void ttm_tt_unpopulate(struct ttm_device *bdev, struct ttm_tt *ttm)
 	else
 		ttm_pool_free(&bdev->pool, ttm);
 
-	if (!(ttm->page_flags & TTM_TT_FLAG_EXTERNAL)) {
-		atomic_long_sub(ttm->num_pages, &ttm_pages_allocated);
-		if (ttm_pool_uses_dma32(&bdev->pool))
-			atomic_long_sub(ttm->num_pages,
-					&ttm_dma32_pages_allocated);
+	/* A defragmented tt was only charged for the pages it still owns. */
+	ttm_tt_charge(bdev, ttm, -(long)ttm_tt_owned_pages(ttm));
+
+	ttm->page_flags &= ~TTM_TT_FLAG_PRIV_POPULATED;
+	ttm->nr_suboptimal_pages = 0;
+	ttm->nr_unowned_pages = 0;
+}
+
+/**
+ * ttm_tt_defrag() - Populate a tt as a defragmented copy of another tt
+ * @bdev: The ttm device.
+ * @ttm: The new, unpopulated tt.
+ * @src: The populated tt being defragmented.
+ * @pp: Beneficial-order chunks preallocated with ttm_pool_prealloc_fill().
+ *
+ * The defragmentation counterpart of ttm_tt_populate(): every beneficial-order
+ * region of @src backed by sub-optimal chunks gets a chunk from @pp, all other
+ * chunks are borrowed from @src. Nothing is allocated and nothing is swapped
+ * out, and the driver's &ttm_device_funcs.ttm_tt_populate hook is not called.
+ *
+ * @ttm is only charged for the chunks taken from @pp, the borrowed ones stay
+ * owned by, and charged to, @src. Follow up with ttm_tt_defrag_commit() to hand
+ * them over to @ttm, or with ttm_tt_defrag_abort() to tear @ttm down again.
+ *
+ * Return: 0 on success, -ENOMEM if no region could be upgraded or the chunks
+ * would exceed the global page limit, or another negative error code on
+ * failure. On failure @ttm is left unpopulated.
+ */
+int ttm_tt_defrag(struct ttm_device *bdev, struct ttm_tt *ttm,
+		  struct ttm_tt *src, struct ttm_pool_prealloc *pp)
+{
+	struct ttm_pool *pool = pp->pool;
+	unsigned int used = pp->used;
+	unsigned int order;
+	int ret;
+
+	if (WARN_ON_ONCE(!pool))
+		return -EINVAL;
+
+	order = ttm_pool_prealloc_order(pool);
+	if (WARN_ON_ONCE(!order || ttm_pool_uses_dma_alloc(pool) ||
+			 pp->order != order || pp->caching != ttm->caching ||
+			 src->caching != ttm->caching ||
+			 src->num_pages != ttm->num_pages ||
+			 !src->dma_address != !ttm->dma_address ||
+			 !ttm_tt_is_populated(src) || ttm_tt_is_swapped(src) ||
+			 src->nr_unowned_pages || ttm_tt_is_populated(ttm)))
+		return -EINVAL;
+
+	ret = ttm_pool_defrag_alloc(pool, ttm, src, pp);
+	if (ret)
+		return ret;
+
+	ttm->nr_unowned_pages = ttm->num_pages -
+		((pgoff_t)(pp->used - used) << pp->order);
+	ttm->page_flags |= TTM_TT_FLAG_PRIV_POPULATED;
+	ttm_tt_charge(bdev, ttm, ttm_tt_owned_pages(ttm));
+
+	/*
+	 * Defragmentation is opportunistic: rather than swapping out other
+	 * buffer objects to make room for the new chunks, give up.
+	 */
+	if (!(ttm->page_flags & TTM_TT_FLAG_EXTERNAL) &&
+	    (atomic_long_read(&ttm_pages_allocated) > ttm_pages_limit ||
+	     atomic_long_read(&ttm_dma32_pages_allocated) >
+	     ttm_dma32_pages_limit)) {
+		ttm_tt_defrag_abort(bdev, ttm, src, pp);
+		return -ENOMEM;
 	}
 
+	return 0;
+}
+
+/**
+ * ttm_tt_defrag_commit() - Hand the borrowed chunks over to a defragmented tt
+ * @ttm: The tt populated with ttm_tt_defrag().
+ * @src: The tt it was defragmented from.
+ *
+ * @src gives up the chunks it shares with @ttm and is left owning only the
+ * chunks that were replaced, to be released once nothing uses them anymore.
+ * The charge for the shared chunks moves with them.
+ */
+void ttm_tt_defrag_commit(struct ttm_tt *ttm, struct ttm_tt *src)
+{
+	ttm_pool_defrag_disown(src, ttm);
+	src->nr_unowned_pages = ttm->nr_unowned_pages;
+	ttm->nr_unowned_pages = 0;
+}
+
+/**
+ * ttm_tt_defrag_abort() - Tear down a tt populated with ttm_tt_defrag()
+ * @bdev: The ttm device.
+ * @ttm: The tt populated with ttm_tt_defrag().
+ * @src: The tt it was defragmented from.
+ * @pp: The preallocated chunks passed to ttm_tt_defrag().
+ *
+ * Free the chunks @ttm got from @pp and leave the borrowed ones to @src, which
+ * is unaffected. As for ttm_tt_defrag(), the driver's
+ * &ttm_device_funcs.ttm_tt_unpopulate hook is not called.
+ */
+void ttm_tt_defrag_abort(struct ttm_device *bdev, struct ttm_tt *ttm,
+			 struct ttm_tt *src, struct ttm_pool_prealloc *pp)
+{
+	ttm_tt_charge(bdev, ttm, -(long)ttm_tt_owned_pages(ttm));
+	ttm_pool_defrag_disown(ttm, src);
+	ttm_pool_free(pp->pool, ttm);
+
 	ttm->page_flags &= ~TTM_TT_FLAG_PRIV_POPULATED;
 	ttm->nr_suboptimal_pages = 0;
+	ttm->nr_unowned_pages = 0;
 }
 EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_unpopulate);
 
diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
index cd3d3980dbce..6f0a37911bdd 100644
--- a/include/drm/ttm/ttm_bo.h
+++ b/include/drm/ttm/ttm_bo.h
@@ -457,6 +457,8 @@ int ttm_bo_mem_space(struct ttm_buffer_object *bo,
 		     struct ttm_operation_ctx *ctx);
 
 void ttm_bo_unmap_virtual(struct ttm_buffer_object *bo);
+int ttm_bo_defrag(struct ttm_buffer_object *bo, struct ttm_operation_ctx *ctx,
+		  struct ttm_pool_prealloc *pp);
 /*
  * ttm_bo_util.c
  */
diff --git a/include/drm/ttm/ttm_device.h b/include/drm/ttm/ttm_device.h
index 5618aef462f2..f1c692384f99 100644
--- a/include/drm/ttm/ttm_device.h
+++ b/include/drm/ttm/ttm_device.h
@@ -208,6 +208,46 @@ struct ttm_device_funcs {
 	 * adding fences that may force a delayed delete
 	 */
 	void (*release_notify)(struct ttm_buffer_object *bo);
+
+	/**
+	 * @defrag: Switch a buffer object over to a defragmented tt.
+	 *
+	 * @bo: The buffer object. @bo->ttm already points at the new tt,
+	 * populated by TTM.
+	 * @old_tt: The tt @bo was backed by. Chunks shared between @old_tt and
+	 * @bo->ttm (the same struct page at the same index) already hold the
+	 * right content and need no copy.
+	 * @ctx: The operation context.
+	 *
+	 * Called by ttm_bo_defrag() with @bo's dma-resv lock held. The driver
+	 * must copy the content of every chunk of @old_tt that is not shared
+	 * into @bo->ttm, ordered after all existing accesses to @bo, add a
+	 * DMA_RESV_USAGE_KERNEL fence covering the copy to @bo's dma-resv, and
+	 * point all device mappings of @bo at @bo->ttm. @old_tt is kept
+	 * populated until @bo's kernel fences signal.
+	 *
+	 * TTM populates @bo->ttm itself, &ttm_device_funcs.ttm_tt_populate is
+	 * not called for it. Whatever that hook does for a tt besides
+	 * allocating its pages, such as mapping or accounting them, is up to
+	 * this callback. At this point @bo->ttm only owns the chunks that
+	 * replace sub-optimal ones, see ttm_tt_owned_pages(); the chunks it
+	 * shares with @old_tt become its own once the callback succeeds.
+	 *
+	 * On error the driver must leave no device mapping referencing, and
+	 * nothing in flight writing to, @bo->ttm, and must have undone
+	 * everything it set up for it. TTM then frees @bo->ttm without calling
+	 * &ttm_device_funcs.ttm_tt_unpopulate and restores @old_tt.
+	 *
+	 * On success @old_tt is unpopulated as usual once the copy is done, but
+	 * by then only owns the chunks that were replaced: its
+	 * &ttm_device_funcs.ttm_tt_unpopulate hook must tolerate NULL entries
+	 * in &ttm_tt.pages and account ttm_tt_owned_pages() rather than
+	 * &ttm_tt.num_pages.
+	 *
+	 * Optional. Without it ttm_bo_defrag() returns -EOPNOTSUPP.
+	 */
+	int (*defrag)(struct ttm_buffer_object *bo, struct ttm_tt *old_tt,
+		      struct ttm_operation_ctx *ctx);
 };
 
 /**
diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
index 920f98315324..f7584e6ad6bf 100644
--- a/include/drm/ttm/ttm_tt.h
+++ b/include/drm/ttm/ttm_tt.h
@@ -133,6 +133,14 @@ struct ttm_tt {
 	 * ttm_tt_suboptimal_pages() to access.
 	 */
 	pgoff_t nr_suboptimal_pages;
+	/**
+	 * @nr_unowned_pages: Number of page slots whose pages this tt does not
+	 * own, and is not charged for: borrowed from the tt being defragmented
+	 * while ttm_bo_defrag() runs, or handed over to its replacement once it
+	 * succeeded. Always 0 outside of defragmentation. Use
+	 * ttm_tt_owned_pages() to access.
+	 */
+	pgoff_t nr_unowned_pages;
 };
 
 /**
@@ -215,6 +223,23 @@ static inline pgoff_t ttm_tt_suboptimal_pages(const struct ttm_tt *tt)
 	return tt->nr_suboptimal_pages;
 }
 
+/**
+ * ttm_tt_owned_pages() - Number of pages a tt owns
+ * @tt: The struct ttm_tt.
+ *
+ * This is &ttm_tt.num_pages, except for the two tts involved in a
+ * ttm_bo_defrag(): the new tt only owns the chunks it did not borrow from the
+ * old one until the defragmentation succeeds, after which the old tt only owns
+ * the chunks that were replaced. Drivers that account the pages of their tts
+ * themselves must use this rather than &ttm_tt.num_pages for both.
+ *
+ * Return: The number of pages owned by @tt.
+ */
+static inline pgoff_t ttm_tt_owned_pages(const struct ttm_tt *tt)
+{
+	return tt->num_pages - tt->nr_unowned_pages;
+}
+
 /**
  * ttm_tt_create
  *
-- 
2.34.1

