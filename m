Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDF1606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LVD+9R9g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2334F113120;
	Fri, 11 Dec 2026 01:57:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79CC2113118;
 Fri, 11 Dec 2026 01:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796954267; x=1828490267;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=lDRhqBFDoLCFveDezKf5tViTdUF43ehXVk+EEtLm1NQ=;
 b=LVD+9R9gGmAEkEWggUy4L6F9Loln13j171/58a39JbRLeju1svNEo1vZ
 ZiDkFYc63J9PBzFYcBt4eFioYtrZ0Cehj1OeViVfELQPRvkOr+22L6i47
 P1yF1jXf4XNH9OjwapFx87+YVibZ4AZ8rBqFczhYkzlVFBfd2jP2a3JK2
 pGJW4aJpB1cvPUMiqCzVxvzrEFGNHlXA3BbDRGmXIRXuEmp/+4vPwTvRO
 gJrRe1vjwe5KK/T3w4v+FVp77UnwTfb/uWjhxCM3cFVYvs7+Pbu1xLXpH
 yKmoHfimmzcJOvxWULLkFwF1zITMJk9OQhilSvCfCpoDUGRcOT9pg9Xjc w==;
X-CSE-ConnectionGUID: QXVz3IUbQvOFWgYs8uw5Rw==
X-CSE-MsgGUID: E2wXmzdjQIuDpegTgUS+Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5958164"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5958164"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:57:35 -0800
X-CSE-ConnectionGUID: sx2WQrLeRpe0JVXMu2dJzg==
X-CSE-MsgGUID: 1C1UcbimRrugF5x7xtu2WQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7228816"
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
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: [PATCH v7 08/30] drm/ttm: Add ttm_bo_defrag()
Date: Thu, 10 Dec 2026 17:57:06 -0800
Message-Id: <20261211015728.724000-9-matthew.brost@intel.com>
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

A buffer object whose pages had to fall back below the pool's beneficial
order (see TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED) keeps those sub-optimal
pages for its whole lifetime, costing GPU and IOMMU TLB efficiency.

Add ttm_bo_defrag(), a dedicated entry point that re-backs such an
object with beneficial-order pages. Unlike a move it leaves the
resource untouched and does not go through ttm_bo_validate():

- A new tt is created for the object and populated through the normal
  driver populate hook. ttm_pool_alloc() recognises the defrag state
  attached to the tt and builds it from the old tt: each beneficial-order
  aligned region backed by sub-optimal chunks gets a chunk preallocated
  with ttm_pool_prealloc_fill(), and every other chunk is borrowed from
  the old tt (same page, same dma address) rather than reallocated. No
  beneficial-order allocation happens under the dma-resv lock: when the
  preallocated chunks run out the rest is borrowed and the new tt stays
  flagged for another pass. Upgrading nothing fails with -ENOMEM.
- The new, optional ttm_device_funcs.defrag callback then lets the
  driver copy the replaced chunks, fence the copy into the object's
  dma-resv and switch its device mappings over to the new tt.
- On success the borrowed chunks are disowned from the old tt, which is
  released on a ghost object once the copy has signaled. On failure the
  borrowed chunks are disowned from the new tt instead, the new tt is
  torn down and the object is left as it was.

v7:
 - New patch (Natalie)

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
 drivers/gpu/drm/ttm/ttm_bo_util.c       | 139 +++++++++++++++++++++
 drivers/gpu/drm/ttm/ttm_pool.c          | 159 ++++++++++++++++++++++++
 drivers/gpu/drm/ttm/ttm_pool_internal.h |   2 +
 drivers/gpu/drm/ttm/ttm_tt.c            |   1 +
 include/drm/ttm/ttm_bo.h                |   2 +
 include/drm/ttm/ttm_device.h            |  25 ++++
 include/drm/ttm/ttm_pool.h              |  14 +++
 include/drm/ttm/ttm_tt.h                |   5 +
 8 files changed, 347 insertions(+)

diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
index 8c5de3a0506f..f83d8bce6c6b 100644
--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
@@ -40,6 +40,7 @@
 #include <drm/drm_cache.h>
 
 #include "ttm_bo_internal.h"
+#include "ttm_pool_internal.h"
 
 struct ttm_transfer_obj {
 	struct ttm_buffer_object base;
@@ -663,6 +664,144 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_object *bo,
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
+	struct dma_fence *fence = NULL;
+	int ret;
+
+	ret = dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_KERNEL,
+				     &fence);
+	if (!ret && fence) {
+		/* The ghost holds only @old_tt, @bo keeps its resource. */
+		bo->resource = NULL;
+		ret = ttm_buffer_object_transfer(bo, &ghost);
+		bo->resource = res;
+		if (!ret) {
+			ghost->ttm = old_tt;
+			dma_resv_add_fence(&ghost->base._resv, fence,
+					   DMA_RESV_USAGE_KERNEL);
+			dma_resv_unlock(&ghost->base._resv);
+			ttm_bo_put(ghost);
+			dma_fence_put(fence);
+			return;
+		}
+	}
+
+	if (fence) {
+		dma_fence_wait(fence, false);
+		dma_fence_put(fence);
+	} else if (ret) {
+		dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_KERNEL,
+				      false, MAX_SCHEDULE_TIMEOUT);
+	}
+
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
+ * region could be upgraded, -EBUSY if @bo can't currently be defragmented,
+ * -EOPNOTSUPP if the driver doesn't support it, or another negative error code
+ * on failure. On failure @bo is left as it was.
+ */
+int ttm_bo_defrag(struct ttm_buffer_object *bo, struct ttm_operation_ctx *ctx,
+		  struct ttm_pool_prealloc *pp)
+{
+	struct ttm_device *bdev = bo->bdev;
+	struct ttm_tt *old_tt = bo->ttm;
+	struct ttm_pool_defrag defrag = {
+		.src = old_tt,
+		.pp = pp,
+	};
+	struct ttm_operation_ctx populate_ctx;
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
+	bo->ttm = NULL;
+	ret = ttm_tt_create(bo, false);
+	new_tt = bo->ttm;
+	bo->ttm = old_tt;
+	if (ret)
+		return ret;
+
+	/*
+	 * Populating may swap out other BOs to stay within the global page
+	 * limit. @old_tt is the copy source, so @bo itself must never be picked,
+	 * even if @ctx allows evicting reserved BOs.
+	 */
+	populate_ctx = *ctx;
+	populate_ctx.allow_res_evict = false;
+
+	new_tt->defrag = &defrag;
+	ret = ttm_tt_populate(bdev, new_tt, &populate_ctx);
+	new_tt->defrag = NULL;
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
+		ttm_pool_defrag_disown(new_tt, old_tt);
+		ttm_tt_unpopulate(bdev, new_tt);
+		goto err_destroy;
+	}
+
+	ttm_pool_defrag_disown(old_tt, new_tt);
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
index 8a6aa0c28b41..757777642801 100644
--- a/drivers/gpu/drm/ttm/ttm_pool.c
+++ b/drivers/gpu/drm/ttm/ttm_pool.c
@@ -1055,6 +1055,162 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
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
+/*
+ * Populate @tt as a defragmented copy of @defrag->src: every beneficial-order
+ * aligned region of the source backed by sub-optimal chunks gets a chunk from
+ * @defrag->pp, everything else is borrowed from the source as is. Once the bag
+ * runs dry the remainder is borrowed and @tt is left flagged as sub-optimal.
+ *
+ * Source chunks are self-aligned (see __ttm_pool_alloc()), so a sub-optimal
+ * chunk at a beneficial-order boundary means the whole region is made of
+ * sub-optimal chunks, and every offset visited here is a source chunk head.
+ */
+static int ttm_pool_defrag_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
+				 const struct ttm_pool_defrag *defrag)
+{
+	unsigned int beneficial = ttm_pool_beneficial_order(pool);
+	struct ttm_pool_prealloc *pp = defrag->pp;
+	struct ttm_tt *src = defrag->src;
+	pgoff_t bnr = 1UL << beneficial;
+	struct ttm_pool_alloc_state alloc;
+	bool upgraded = false;
+	pgoff_t off = 0;
+	int r;
+
+	if (WARN_ON_ONCE(!beneficial || ttm_pool_uses_dma_alloc(pool) ||
+			 pp->order != beneficial || pp->caching != tt->caching ||
+			 src->caching != tt->caching ||
+			 src->num_pages != tt->num_pages ||
+			 !src->dma_address != !tt->dma_address ||
+			 !ttm_tt_is_populated(src) || ttm_tt_is_swapped(src)))
+		return -EINVAL;
+
+	tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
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
@@ -1076,6 +1232,9 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
 	if (WARN_ON(ttm_tt_is_backed_up(tt)))
 		return -EINVAL;
 
+	if (tt->defrag)
+		return ttm_pool_defrag_alloc(pool, tt, tt->defrag);
+
 	tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
 	ttm_pool_alloc_state_init(pool, tt, &alloc);
 
diff --git a/drivers/gpu/drm/ttm/ttm_pool_internal.h b/drivers/gpu/drm/ttm/ttm_pool_internal.h
index cbb17a2129fe..6f234ceb7a34 100644
--- a/drivers/gpu/drm/ttm/ttm_pool_internal.h
+++ b/drivers/gpu/drm/ttm/ttm_pool_internal.h
@@ -30,4 +30,6 @@ static inline unsigned int ttm_pool_beneficial_order(struct ttm_pool *pool)
  */
 bool ttm_backup_fault_inject_folio(void);
 
+void ttm_pool_defrag_disown(struct ttm_tt *tt, const struct ttm_tt *src);
+
 #endif
diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
index 66d86c45fc2a..7e1038daa972 100644
--- a/drivers/gpu/drm/ttm/ttm_tt.c
+++ b/drivers/gpu/drm/ttm/ttm_tt.c
@@ -165,6 +165,7 @@ static void ttm_tt_init_fields(struct ttm_tt *ttm,
 	ttm->restore = NULL;
 	ttm->backup = NULL;
 	ttm->nr_suboptimal_pages = 0;
+	ttm->defrag = NULL;
 }
 
 int ttm_tt_init(struct ttm_tt *ttm, struct ttm_buffer_object *bo,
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
index 5618aef462f2..174ce518fa9d 100644
--- a/include/drm/ttm/ttm_device.h
+++ b/include/drm/ttm/ttm_device.h
@@ -208,6 +208,31 @@ struct ttm_device_funcs {
 	 * adding fences that may force a delayed delete
 	 */
 	void (*release_notify)(struct ttm_buffer_object *bo);
+
+	/**
+	 * @defrag: Switch a buffer object over to a defragmented tt.
+	 *
+	 * @bo: The buffer object. @bo->ttm already points at the new,
+	 * populated tt.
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
+	 * On error the driver must leave no device mapping referencing, and
+	 * nothing in flight writing to, @bo->ttm; TTM then restores @old_tt.
+	 *
+	 * Optional. Without it ttm_bo_defrag() returns -EOPNOTSUPP.
+	 */
+	int (*defrag)(struct ttm_buffer_object *bo, struct ttm_tt *old_tt,
+		      struct ttm_operation_ctx *ctx);
 };
 
 /**
diff --git a/include/drm/ttm/ttm_pool.h b/include/drm/ttm/ttm_pool.h
index c7727ff63dcd..ec1f20278a3a 100644
--- a/include/drm/ttm/ttm_pool.h
+++ b/include/drm/ttm/ttm_pool.h
@@ -37,6 +37,7 @@ struct seq_file;
 struct ttm_backup_flags;
 struct ttm_operation_ctx;
 struct ttm_pool;
+struct ttm_pool_prealloc;
 struct ttm_tt;
 
 /**
@@ -107,6 +108,19 @@ struct ttm_pool_prealloc {
 	unsigned int used;
 };
 
+/**
+ * struct ttm_pool_defrag - Defragmentation state for populating a tt
+ * @src: The populated tt being defragmented.
+ * @pp: Preallocated beneficial-order chunks to upgrade @src with.
+ *
+ * Set on the new tt by ttm_bo_defrag() for the duration of its populate. TTM
+ * private.
+ */
+struct ttm_pool_defrag {
+	struct ttm_tt *src;
+	struct ttm_pool_prealloc *pp;
+};
+
 int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching caching,
 			   struct ttm_pool_prealloc *pp, unsigned int count);
 int ttm_pool_prealloc_dma_map(struct ttm_pool *pool,
diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
index 4e428ec3c8be..3fdb616e7d1b 100644
--- a/include/drm/ttm/ttm_tt.h
+++ b/include/drm/ttm/ttm_tt.h
@@ -141,6 +141,11 @@ struct ttm_tt {
 	 * allocator on populate. Use ttm_tt_suboptimal_pages() to access.
 	 */
 	pgoff_t nr_suboptimal_pages;
+	/**
+	 * @defrag: Defragmentation state, set only while ttm_bo_defrag()
+	 * populates this tt. TTM private.
+	 */
+	struct ttm_pool_defrag *defrag;
 };
 
 /**
-- 
2.34.1

