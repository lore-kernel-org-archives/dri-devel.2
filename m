Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D0F606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h5QA7PAh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3939F10F652;
	Wed, 16 Dec 2026 05:45:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B16410F7EC;
 Wed, 16 Dec 2026 05:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399894; x=1828935894;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=o9RnfkWhoy1Huafomew+f/NZGDlZY6BQqID2wpc+7cc=;
 b=h5QA7PAhYODlCmAaqbgH9V96ratzHtDtYaLoNq9egjxHfV4NGPQTjI3Y
 n9kDEB6EiYaA58544pcHUFDx07L4MknEkwBbF3i0AJ7GDdT0goQDGrRKq
 lr/07N3qels636VPhzyk7qdZdDlpDIXxrvIn8thD9kHcaJfl4HVuJxXoN
 Tf6XvTOwrsSQuZEMZL+lyU+rtzoRVv5ktPWf5L5Ib+o49ONwmhMktDoZx
 fr1KUU6LAZm5t0iDeGZ4wbp0DyOyZ8PX0KOZPjZb07si5c55sBLkMVNZi
 Ro4QcMy1/IjnUAJ7rqkW56f9XkJGVc7luo3Pf6x0vcKGj5kCszr+1fVss Q==;
X-CSE-ConnectionGUID: 94x5QB/UQ7qnCme4Q7dEWQ==
X-CSE-MsgGUID: JZdMlJDKR/aW+UexQU5UrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354588"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354588"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: xYEvtib1QJWBcEklH9G0/w==
X-CSE-MsgGUID: j4tu/1C1SGGJc9DS5aBtdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339216"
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
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 14/29] drm/xe: Skip self-copies for borrowed pages on
 defrag copies
Date: Tue, 15 Dec 2026 21:44:14 -0800
Message-Id: <20261216054429.1443990-15-matthew.brost@intel.com>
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

A defrag may harvest already beneficial-order chunks from the old
tt, so the freshly reallocated backing borrows (references) some of the
same physical pages. For those pages the source and destination GPU
mappings alias the same memory, making the data blit a pointless
self-copy.

Pass the source (old) tt into __xe_migrate_copy() instead of just its sg
table, so the data pass can compare the src and dst tt page arrays at the
matching offset and only blit runs of pages that actually differ. A new
emit_copy_chunks() helper walks each L0 chunk, skips borrowed-page runs,
and coalesces contiguous to-copy pages into a single emit_copy(). It runs
twice per chunk: once with a NULL batch buffer to count the blits for
batch sizing, then again to emit them.

When an entire L0 chunk turns out to be borrowed, skip it outright: no
batch buffer is allocated and no GPU commands are issued, the cursors are
just advanced past the chunk. A defrag always reallocates at least one
chunk, so a job carrying the resv dependencies is emitted unless that chunk
lies wholly in the trailing CCS backup pages beyond the BO data, whose
contents are stale while in TT. Then no copy is needed and an empty job
depending on the BO's existing resv fences is submitted instead, so the old
tt is not torn down under in-flight GPU work.

The comparison is a cheap per-page pointer test (src page != dst page)
that coalesces contiguous to-copy pages into a single blit. PTEs are
still emitted for partially borrowed chunks, since that setup is cheap and
only the data copies are worth skipping. Only the defrag data pass is
affected; the separate CCS pass still migrates all aux state.

Since the Xe tt sg lives in the xe_ttm_tt subclass rather than the base
ttm_tt, add an xe_tt_sg() helper to fetch it from a struct ttm_tt.

v3:
 - Fix start_page page-shift and blit pitch for src-natural to
   dst-packed copies (Sashiko)
v4:
 - Drop L0 naming (Niranjana)
 - Assert src_tt/dst_tt (Niranjana)
v5:
 - Assert a copy always occurs (Sashiko)
v6:
 - Return resv singleton when only CCS backup pages were reallocated,
   fix commit message (Sashiko)
v7:
 - Take the old tt from the ttm_device_funcs.defrag callback (Natalie)
v9:
 - Submit an empty job rather than returning a resv singleton when
   nothing needs copying, a container can't be added to a dma-resv
   (Sashiko)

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
 drivers/gpu/drm/xe/xe_bo.c      |  20 ++-
 drivers/gpu/drm/xe/xe_bo.h      |   2 +
 drivers/gpu/drm/xe/xe_migrate.c | 221 +++++++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_migrate.h |   3 +-
 4 files changed, 222 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 3a5c50263c00..f69b8702a990 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -497,6 +497,22 @@ struct sg_table *xe_bo_sg(struct xe_bo *bo)
 	return xe_tt->sg;
 }
 
+/**
+ * xe_tt_sg() - Return the DMA scatter-gather table backing a ttm_tt.
+ * @tt: The ttm_tt to query.
+ *
+ * Like xe_bo_sg(), but takes the ttm_tt directly. Used by the defrag copy
+ * path which needs the old (source) tt's sg table without a backing xe_bo.
+ *
+ * Return: The sg table, or NULL if the tt is not currently mapped.
+ */
+struct sg_table *xe_tt_sg(struct ttm_tt *tt)
+{
+	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
+
+	return xe_tt->sg;
+}
+
 /*
  * Account ttm pages against the device shrinker's shrinkable and
  * purgeable counts.
@@ -1573,7 +1589,6 @@ static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
 {
 	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
-	struct xe_ttm_tt *old_xe_tt = container_of(old_tt, struct xe_ttm_tt, ttm);
 	struct ttm_resource *res = ttm_bo->resource;
 	bool need_ccs = !IS_DGFX(xe) && xe_bo_needs_ccs_pages(bo);
 	struct xe_migrate *migrate;
@@ -1628,8 +1643,7 @@ static int xe_bo_defrag(struct ttm_buffer_object *ttm_bo,
 	else
 		xe_pm_runtime_get_noresume(xe);
 
-	fence = xe_migrate_copy_defrag(migrate, bo, res, res, old_xe_tt->sg,
-				       need_ccs);
+	fence = xe_migrate_copy_defrag(migrate, bo, res, res, old_tt, need_ccs);
 	xe_pm_runtime_put(xe);
 	if (IS_ERR(fence)) {
 		ret = PTR_ERR(fence);
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 4ec3a2dbaf68..f6b8b71228c6 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -114,6 +114,7 @@ enum xe_madv_purgeable_state {
 
 struct drm_printer;
 struct sg_table;
+struct ttm_tt;
 
 struct xe_bo *xe_bo_alloc(void);
 void xe_bo_free(struct xe_bo *bo);
@@ -565,6 +566,7 @@ void xe_bo_dev_init(struct xe_bo_dev *bo_device);
 void xe_bo_dev_fini(struct xe_bo_dev *bo_device);
 
 struct sg_table *xe_bo_sg(struct xe_bo *bo);
+struct sg_table *xe_tt_sg(struct ttm_tt *tt);
 
 /**
  * xe_bo_sg_is_contiguous() - Check if a BO's DMA address space is contiguous.
diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
index fd3fa50a8838..310bf4f0e3e3 100644
--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -1275,11 +1275,133 @@ static void emit_copy(struct xe_gt *gt, struct xe_bb *bb,
 		emit_xy_fast_copy(gt, bb, src_ofs, dst_ofs, size, pitch);
 }
 
+/*
+ * emit_copy_chunks() - Emit the data blits for one defrag chunk, skipping
+ * borrowed pages.
+ * @gt: The GT.
+ * @bb: The batch buffer to emit into, or NULL to only count the blits needed.
+ * @src_ofs: GPU offset of the source pages mapped for this chunk.
+ * @dst_ofs: GPU offset of the destination pages mapped for this chunk.
+ * @src_bytes: Byte size of the chunk (page aligned).
+ * @src_tt: Source (old) tt providing the page pointers.
+ * @dst_tt: Destination (new) tt providing the page pointers.
+ * @start_page: Page offset of this chunk within the tt page arrays.
+ *
+ * A defragmentation move may harvest already beneficial-order chunks from the
+ * old tt, so the new tt references (borrows) some of the same physical pages.
+ * For those pages the source and destination GPU mappings alias the same
+ * memory and the data blit is a pointless self-copy. Walk the chunk and
+ * only blit runs of pages that actually differ (src page != dst page),
+ * coalescing contiguous to-copy pages into a single blit.
+ *
+ * Return: The number of blits emitted (or that would be emitted when @bb is
+ * NULL).
+ */
+static u32 emit_copy_chunks(struct xe_gt *gt, struct xe_bb *bb,
+			    u64 src_ofs, u64 dst_ofs, u32 src_bytes,
+			    struct ttm_tt *src_tt, struct ttm_tt *dst_tt,
+			    pgoff_t start_page)
+{
+	u32 npages = src_bytes >> PAGE_SHIFT;
+	u32 i = 0, nblits = 0;
+
+	while (i < npages) {
+		u32 run = 0;
+
+		/* Skip a run of borrowed pages (src and dst alias). */
+		if (src_tt->pages[start_page + i] ==
+		    dst_tt->pages[start_page + i]) {
+			i++;
+			continue;
+		}
+
+		/* Coalesce a run of pages that actually need copying. */
+		while (i + run < npages &&
+		       src_tt->pages[start_page + i + run] !=
+		       dst_tt->pages[start_page + i + run])
+			run++;
+
+		if (bb)
+			emit_copy(gt, bb, src_ofs + (u64)i * PAGE_SIZE,
+				  dst_ofs + (u64)i * PAGE_SIZE,
+				  run * PAGE_SIZE, XE_PAGE_SIZE);
+		nblits++;
+		i += run;
+	}
+
+	return nblits;
+}
+
 static u64 xe_migrate_batch_base(struct xe_migrate *m, bool usm)
 {
 	return usm ? m->usm_batch_base_ofs : m->batch_base_ofs;
 }
 
+/*
+ * xe_migrate_nop() - Submit an empty migration job behind a BO's current users
+ * @m: The migration context.
+ * @bo: The buffer object whose dma-resv fences the job depends on.
+ * @intr: Whether the batch allocation may be interrupted.
+ *
+ * For a caller that has nothing to copy but still needs a fence ordered after
+ * all current users of @bo. A singleton of @bo's dma-resv fences would also
+ * be, but it can be a container, which can't be added back to a dma-resv.
+ *
+ * Return: A reference to the job's finished fence, or an ERR_PTR on failure.
+ */
+static struct dma_fence *xe_migrate_nop(struct xe_migrate *m, struct xe_bo *bo,
+					bool intr)
+{
+	struct xe_gt *gt = m->tile->primary_gt;
+	bool usm = gt_to_xe(gt)->info.has_usm;
+	struct xe_sched_job *job;
+	struct dma_fence *fence;
+	struct xe_bb *bb;
+	u32 update_idx;
+	int err;
+
+	bb = __xe_bb_new(gt, 2, usm, intr);
+	if (IS_ERR(bb))
+		return ERR_CAST(bb);
+
+	/*
+	 * A migration job runs two batches, both empty here. Terminate each
+	 * explicitly: the second starts at @update_idx, and nothing else
+	 * writes it.
+	 */
+	bb->cs[bb->len++] = MI_BATCH_BUFFER_END;
+	update_idx = bb->len;
+	bb->cs[bb->len++] = MI_BATCH_BUFFER_END;
+
+	job = xe_bb_create_migration_job(m->q, bb,
+					 xe_migrate_batch_base(m, usm),
+					 update_idx);
+	if (IS_ERR(job)) {
+		err = PTR_ERR(job);
+		goto err_bb;
+	}
+
+	err = xe_sched_job_add_deps(job, bo->ttm.base.resv,
+				    DMA_RESV_USAGE_BOOKKEEP);
+	if (err)
+		goto err_job;
+
+	mutex_lock(&m->job_mutex);
+	fence = xe_migrate_job_push(m, job);
+	xe_migrate_fence_set(m, fence);
+	mutex_unlock(&m->job_mutex);
+
+	xe_bb_free(bb, fence);
+
+	return fence;
+
+err_job:
+	xe_sched_job_put(job);
+err_bb:
+	xe_bb_free(bb, NULL);
+	return ERR_PTR(err);
+}
+
 static u32 xe_migrate_ccs_copy(struct xe_migrate *m,
 			       struct xe_bb *bb,
 			       u64 src_ofs, bool src_is_indirect,
@@ -1349,14 +1471,15 @@ static bool is_devmem(struct xe_bo *bo, struct ttm_resource *res)
  * @XE_MIGRATE_COPY_VRAM_RESOLVE: Decompression (VRAM -> system) resolve;
  * always uses the compression PAT index for the data copy.
  * @XE_MIGRATE_COPY_DEFRAG_DATA: Defrag move pass that copies the data pages
- * between two distinct page sets (old @src_sg pages -> new pages) without
- * touching the CCS aux state. The data pages are mapped without the
- * compression PAT so the (possibly compressed) bytes are copied verbatim
- * rather than being decompressed and recompressed, and no CCS aux copy is
- * appended; the aux state is migrated separately by the
- * @XE_MIGRATE_COPY_DEFRAG_CCS pass.
+ * between two distinct page sets (old @src_tt pages -> new pages) without
+ * touching the CCS aux state. Pages the new tt borrowed from @src_tt
+ * (harvested already beneficial-order chunks) alias the same memory on both
+ * sides and are skipped. The data pages are mapped without the compression PAT
+ * so the (possibly compressed) bytes are copied verbatim rather than being
+ * decompressed and recompressed, and no CCS aux copy is appended; the aux
+ * state is migrated separately by the @XE_MIGRATE_COPY_DEFRAG_CCS pass.
  * @XE_MIGRATE_COPY_DEFRAG_CCS: Defrag move pass that migrates only the CCS aux
- * state between two distinct page sets (old @src_sg pages -> new pages). The
+ * state between two distinct page sets (old @src_tt pages -> new pages). The
  * data blit is skipped (the data was copied by the
  * @XE_MIGRATE_COPY_DEFRAG_DATA pass) and both the source and destination data
  * pages are mapped with the compression PAT so the aux state is copied
@@ -1376,7 +1499,7 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 					   struct xe_bo *dst_bo,
 					   struct ttm_resource *src,
 					   struct ttm_resource *dst,
-					   struct sg_table *src_sg,
+					   struct ttm_tt *src_tt,
 					   enum xe_migrate_copy_mode mode,
 					   bool intr)
 {
@@ -1406,6 +1529,14 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 		!defrag_copy;
 	bool copy_system_ccs = copy_ccs && (!src_is_vram || !dst_is_vram) &&
 		!defrag_ccs && !defrag_copy;
+	/*
+	 * On the defrag data pass the new (destination) tt may have borrowed
+	 * already beneficial-order pages from the old (source) tt, so skip the
+	 * self-copy for any page they share. Compare the tt page arrays at the
+	 * matching offset.
+	 */
+	struct ttm_tt *dst_tt = dst_bo->ttm.ttm;
+	bool skip_borrowed = defrag_copy;
 
 	/*
 	 * For decompression operation, always use the compression PAT index.
@@ -1418,10 +1549,13 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 
 	/*
 	 * The defrag CCS pass migrates the aux state from the old pages
-	 * (@src_sg) to the new pages with both sides accessed indirectly, so
+	 * (@src_tt) to the new pages with both sides accessed indirectly, so
 	 * keep both src_is_pltt and dst_is_pltt set (no direct staging side).
 	 */
 
+	/* Defrag passes compare the old (@src_tt) and new tt page arrays. */
+	xe_assert(xe, !(defrag_copy || defrag_ccs) || (src_tt && dst_tt));
+
 	/* Copying CCS between two different BOs is not supported yet. */
 	if (XE_WARN_ON(copy_ccs && src_bo != dst_bo))
 		return ERR_PTR(-EINVAL);
@@ -1430,7 +1564,7 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 		return ERR_PTR(-EINVAL);
 
 	if (!src_is_vram && src->mem_type != XE_PL_STOLEN)
-		xe_res_first_sg(src_sg ? src_sg : xe_bo_sg(src_bo), 0, size, &src_it);
+		xe_res_first_sg(src_tt ? xe_tt_sg(src_tt) : xe_bo_sg(src_bo), 0, size, &src_it);
 	else
 		xe_res_first(src, 0, size, &src_it);
 	if (!dst_is_vram && dst->mem_type != XE_PL_STOLEN)
@@ -1439,7 +1573,7 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 		xe_res_first(dst, 0, size, &dst_it);
 
 	if (copy_system_ccs)
-		xe_res_first_sg(src_sg ? src_sg : xe_bo_sg(src_bo),
+		xe_res_first_sg(src_tt ? xe_tt_sg(src_tt) : xe_bo_sg(src_bo),
 				xe_bo_ccs_pages_start(src_bo),
 				PAGE_ALIGN(xe_device_ccs_bytes(xe, size)),
 				&ccs_it);
@@ -1453,6 +1587,8 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 		u64 ccs_ofs, ccs_size;
 		u32 ccs_pt;
 		u32 pte_flags;
+		pgoff_t start_page = (xe_bo_size(src_bo) - size) >> PAGE_SHIFT;
+		u32 ndata_blits = 1;
 
 		bool usm = xe->info.has_usm;
 		u32 avail_pts = max_mem_transfer_per_pass(xe) / LEVEL0_PAGE_TABLE_ENCODE_SIZE;
@@ -1490,9 +1626,30 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 			xe_assert(xe, IS_ALIGNED(ccs_it.start, PAGE_SIZE));
 		}
 
-		/* Add copy commands size here */
+		/*
+		 * Add copy commands size here. On the defrag data pass the blit
+		 * is split into one command per run of non-borrowed pages, so
+		 * size for the number of runs actually needed.
+		 */
+		if (skip_borrowed)
+			ndata_blits = emit_copy_chunks(gt, NULL, 0, 0, src_L0,
+						       src_tt, dst_tt, start_page);
+
+		/*
+		 * If every page in this chunk was borrowed there is nothing to
+		 * copy: don't build a batch or issue any GPU commands, just
+		 * advance the cursors past the chunk. The non-vram tt cursors
+		 * would otherwise be advanced by emit_pte().
+		 */
+		if (skip_borrowed && !ndata_blits) {
+			xe_res_next(&src_it, src_L0);
+			xe_res_next(&dst_it, src_L0);
+			size -= src_L0;
+			continue;
+		}
+
 		batch_size += ((copy_only_ccs || defrag_ccs) ? 0 :
-			       emit_copy_cmd_len(xe)) +
+			       ndata_blits * emit_copy_cmd_len(xe)) +
 			((needs_ccs_emit ? EMIT_COPY_CCS_DW : 0));
 
 		bb = __xe_bb_new(gt, batch_size, usm, !fence && intr);
@@ -1521,7 +1678,10 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 		bb->cs[bb->len++] = MI_BATCH_BUFFER_END;
 		update_idx = bb->len;
 
-		if (!copy_only_ccs && !defrag_ccs)
+		if (skip_borrowed)
+			emit_copy_chunks(gt, bb, src_L0_ofs, dst_L0_ofs, src_L0,
+					 src_tt, dst_tt, start_page);
+		else if (!copy_only_ccs && !defrag_ccs)
 			emit_copy(gt, bb, src_L0_ofs, dst_L0_ofs, src_L0, XE_PAGE_SIZE);
 
 		if (needs_ccs_emit)
@@ -1577,6 +1737,24 @@ static struct dma_fence *__xe_migrate_copy(struct xe_migrate *m,
 		return ERR_PTR(err);
 	}
 
+	/*
+	 * A defrag move always (re)allocates at least one chunk (TTM fails a
+	 * zero-progress defrag move), but that chunk may lie entirely in the
+	 * trailing CCS backup pages (extra_pages) beyond the BO data, which
+	 * hold stale contents while in TT and need no copy. Every data page
+	 * was then borrowed and no job was emitted, so submit an empty one: it
+	 * depends on exactly the fences a copy would have, where a signaled
+	 * stub would let the old tt be torn down under in-flight GPU work. Any
+	 * other copy always emits a job.
+	 */
+	if (!fence) {
+		if (XE_WARN_ON(!(defrag_copy || defrag_ccs) ||
+			       !xe_bo_needs_ccs_pages(src_bo)))
+			return ERR_PTR(-EINVAL);
+
+		fence = xe_migrate_nop(m, src_bo, intr);
+	}
+
 	return fence;
 }
 
@@ -1619,18 +1797,21 @@ struct dma_fence *xe_migrate_copy(struct xe_migrate *m,
  * @bo: The buffer object being defragmented. Both @src and @dst belong to @bo.
  * @src: The source TTM resource (the old backing).
  * @dst: The dst TTM resource (the freshly reallocated backing).
- * @src_sg: Scatter-gather table of the source (old) backing pages.
+ * @src_tt: The source (old) backing tt, providing both the scatter-gather
+ * table and page pointers of the old pages.
  * @need_ccs: Whether the BO has CCS aux state that must be migrated too.
  *
  * Used by the defrag path where a single BO has its backing reallocated at a
  * more beneficial page order. The contents are relocated from the old pages
- * (@src_sg) to the new pages (the BO's current backing) entirely on the GPU,
+ * (@src_tt) to the new pages (the BO's current backing) entirely on the GPU,
  * in up to two passes:
  *
  *  - Data pass (always): copy the data pages verbatim. The pages are mapped
  *    without the compression PAT, so the (possibly compressed) bytes are copied
  *    as-is rather than being decompressed and recompressed, and no CCS aux copy
- *    is appended.
+ *    is appended. Pages the new backing borrowed from @src_tt (harvested
+ *    already beneficial-order chunks) alias the same memory on both sides and
+ *    are skipped.
  *
  *  - CCS pass (@need_ccs): copy the CCS aux (compression) state. Both the old
  *    and new data pages are mapped with the compression PAT so the copy engine
@@ -1651,17 +1832,17 @@ struct dma_fence *xe_migrate_copy_defrag(struct xe_migrate *m,
 					 struct xe_bo *bo,
 					 struct ttm_resource *src,
 					 struct ttm_resource *dst,
-					 struct sg_table *src_sg,
+					 struct ttm_tt *src_tt,
 					 bool need_ccs)
 {
 	struct dma_fence *fence2, *fence =
-		__xe_migrate_copy(m, bo, bo, src, dst, src_sg,
+		__xe_migrate_copy(m, bo, bo, src, dst, src_tt,
 				  XE_MIGRATE_COPY_DEFRAG_DATA, false);
 
 	if (IS_ERR(fence) || !need_ccs)
 		return fence;
 
-	fence2 = __xe_migrate_copy(m, bo, bo, src, dst, src_sg,
+	fence2 = __xe_migrate_copy(m, bo, bo, src, dst, src_tt,
 				   XE_MIGRATE_COPY_DEFRAG_CCS, false);
 	if (IS_ERR(fence2))
 		dma_fence_wait(fence, false);
diff --git a/drivers/gpu/drm/xe/xe_migrate.h b/drivers/gpu/drm/xe/xe_migrate.h
index 70451392e0a7..c410652641f5 100644
--- a/drivers/gpu/drm/xe/xe_migrate.h
+++ b/drivers/gpu/drm/xe/xe_migrate.h
@@ -13,6 +13,7 @@ struct drm_pagemap_addr;
 struct iosys_map;
 struct sg_table;
 struct ttm_resource;
+struct ttm_tt;
 
 struct xe_bo;
 struct xe_gt;
@@ -64,7 +65,7 @@ struct dma_fence *xe_migrate_copy_defrag(struct xe_migrate *m,
 					 struct xe_bo *bo,
 					 struct ttm_resource *src,
 					 struct ttm_resource *dst,
-					 struct sg_table *src_sg,
+					 struct ttm_tt *src_tt,
 					 bool need_ccs);
 
 struct dma_fence *xe_migrate_resolve(struct xe_migrate *m,
-- 
2.34.1

