Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21288606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zl6KGqYZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BEEA112AD1;
	Thu, 10 Dec 2026 18:31:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFD1D112D8F;
 Thu, 10 Dec 2026 18:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796927503; x=1828463503;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4lmUxOcuTlQwdmRHOmM2V7qElQL+/ICL4WHTabvT1PU=;
 b=Zl6KGqYZYNrHHiq7fUmh7GOrd/6m9G0jjDyaEy5AEbWy6xpfkkmbTKMv
 tAXcWN9FDevALMOHOMljmv2gsdMi3mTtGDk4MUNo2P1lVaqNfe0nsUzcd
 B6q8pohc8yZBU1IfQy3rmtzAXLdRa90VAL34W6GtIu71p6lYksxNZdA8Y
 mMSLjXc3DJlR4avkXCIfbvhjsQZdOtg7f6wJOn8Eanr+tDPeNQ5rFcT9i
 RFxi5RRHcORBH2EuW+PvDQgZLsEHPJI1RCQi8erCChF0ku1rziXUERsat
 u6Hq6tinYrm5fTQYx4DM30rVT/9U1OUQ7aVo/GPO3ABtKU/jPLxf99onH Q==;
X-CSE-ConnectionGUID: GPf5FpqRSYeejGIppxIsoQ==
X-CSE-MsgGUID: aSTEjkmCRYe/jUuGY7mwJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5815697"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5815697"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:31:43 -0800
X-CSE-ConnectionGUID: q38tDRZJQqOopt7gI3wapA==
X-CSE-MsgGUID: NRyaP4OtS2+w+zCABpJkhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15783824"
Received: from rabbit.fm.intel.com ([10.36.54.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:31:42 -0800
From: Jonathan Cavitt <jonathan.cavitt@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: alex.zuo@intel.com, jonathan.cavitt@intel.com,
 intel-xe@lists.freedesktop.org
Subject: [PATCH v2 1/2] drm/drm_gpusvm: Convert drm_gpusvm_pages flags to u16
Date: Fri, 11 Dec 2026 02:31:40 +0800
Message-ID: <20261210183141.1333124-2-jonathan.cavitt@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210183141.1333124-1-jonathan.cavitt@intel.com>
References: <20261210183141.1333124-1-jonathan.cavitt@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Currently, drm_gpusvm_pages stores its flags as a drm_gpusvm_pages_flags
structure, which uses a union to store specific flag identifiers in the
same place the raw flag value is used.  This allows users to type pun
specific flag properties to or from the raw flag value using struct
variables in the union.

Unfortunately, this can cause confusion with some static analyzers that
aren't configured to recognize type punning, and doesn't offer any
additional beneficial features that couldn't be accomplished using a
BITMASK.  We also probably shouldn't be using a union for this task
anyways as it's inconsistent with the way we manage flags in almost
every other case.

Just use a u16 and some defined BIT masks to represent and read the
flags for drm_gpusvm_pages.

v2:
- Fix checkpatch issues
- Update amdxdna_gem functions (Sashiko)
- Update drm_gpusvm_pages kernel docs correctly (Sashiko)

Signed-off-by: Jonathan Cavitt <jonathan.cavitt@intel.com>
---
 drivers/accel/amdxdna/amdxdna_gem.c | 13 ++++---
 drivers/gpu/drm/drm_gpusvm.c        | 48 +++++++++++--------------
 drivers/gpu/drm/xe/xe_svm.c         |  8 +----
 drivers/gpu/drm/xe/xe_svm.h         |  2 +-
 include/drm/drm_gpusvm.h            | 55 +++++++++++------------------
 5 files changed, 51 insertions(+), 75 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/amdxdna_gem.c
index 3de8e1b55aea..269dc29a5c38 100644
--- a/drivers/accel/amdxdna/amdxdna_gem.c
+++ b/drivers/accel/amdxdna/amdxdna_gem.c
@@ -248,7 +248,8 @@ static bool amdxdna_hmm_invalidate(struct mmu_interval_notifier *mni,
 	 * Flag the mapping as gone before the wait below, so that a submission
 	 * racing with the unmap does not try to fault it in again.
 	 */
-	unreg = !mapp->pages.flags.unmapped && range->event == MMU_NOTIFY_UNMAP;
+	unreg = !(mapp->pages.flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED) &&
+		range->event == MMU_NOTIFY_UNMAP;
 	if (unreg)
 		drm_gpusvm_pages_set_unmapped(&xdna->gpusvm, &mapp->pages, 1);
 	up_write(&xdna->gpusvm.notifier_lock);
@@ -285,7 +286,8 @@ static bool amdxdna_umap_match(struct amdxdna_umap *mapp,
 			       struct mm_struct *mm,
 			       unsigned long start, unsigned long end)
 {
-	return !mapp->pages.flags.unmapped && mapp->notifier.mm == mm &&
+	return !(mapp->pages.flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED) &&
+		mapp->notifier.mm == mm &&
 		mapp->start == start && mapp->end == end;
 }
 
@@ -298,7 +300,8 @@ static bool amdxdna_umap_stale(struct drm_gpusvm *gpusvm,
 	 * accesses through it are rejected by the IOMMU, so there is nothing
 	 * to fault in for it.
 	 */
-	return mapp->abo->mem.map_invalid && !mapp->pages.flags.unmapped &&
+	return mapp->abo->mem.map_invalid &&
+		!(mapp->pages.flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED) &&
 		drm_gpusvm_pages_read_retry(gpusvm, &mapp->pages, &mapp->notifier);
 }
 
@@ -340,7 +343,7 @@ void amdxdna_hmm_unreg_umaps(struct amdxdna_gem_obj *abo, bool force)
 
 	down_write(&xdna->gpusvm.notifier_lock);
 	list_for_each_entry_safe(mapp, tmp, &abo->mem.umap_list, node) {
-		if (!force && !mapp->pages.flags.unmapped)
+		if (!force && !(mapp->pages.flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED))
 			continue;
 
 		drm_gpusvm_pages_set_unmapped(&xdna->gpusvm, &mapp->pages, 1);
@@ -418,7 +421,7 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj *abo,
 					   mapp->start, mapp->end, &ctx);
 		if (ret == -EFAULT) {
 			drm_gpusvm_notifier_lock(gpusvm);
-			unmapped = mapp->pages.flags.unmapped;
+			unmapped = mapp->pages.flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED;
 			drm_gpusvm_notifier_unlock(gpusvm);
 			if (unmapped)
 				ret = 0;
diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index de2fa2684e84..7980c25f806d 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -1236,10 +1236,8 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
 
 	dev = svm_pages->drm->dev;
 
-	if (svm_pages->flags.has_dma_mapping) {
-		struct drm_gpusvm_pages_flags flags = {
-			.__flags = svm_pages->flags.__flags,
-		};
+	if (svm_pages->flags & DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING) {
+		u16 flags = svm_pages->flags;
 		const struct drm_pagemap_addr *addrs =
 			drm_gpusvm_pages_first_dma(svm_pages, NULL);
 		bool use_iova = dma_use_iova(&svm_pages->state);
@@ -1287,9 +1285,9 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
 		}
 
 		/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
-		flags.has_devmem_pages = false;
-		flags.has_dma_mapping = false;
-		WRITE_ONCE(svm_pages->flags.__flags, flags.__flags);
+		flags &= ~(DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES |
+			   DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING);
+		WRITE_ONCE(svm_pages->flags, flags);
 
 		drm_pagemap_put(svm_pages->dpagemap);
 		svm_pages->dpagemap = NULL;
@@ -1308,15 +1306,12 @@ static void __drm_gpusvm_free_pages(struct drm_gpusvm *gpusvm,
 {
 	lockdep_assert_held(&gpusvm->notifier_lock);
 
-	if (svm_pages->flags.inline_dma_mapping) {
-		struct drm_gpusvm_pages_flags flags = {
-			.__flags = svm_pages->flags.__flags,
-		};
+	if (svm_pages->flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING) {
+		u16 flags = svm_pages->flags & ~DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING;
 
 		svm_pages->inline_addr = (struct drm_pagemap_addr){};
-		flags.inline_dma_mapping = false;
 		/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
-		WRITE_ONCE(svm_pages->flags.__flags, flags.__flags);
+		WRITE_ONCE(svm_pages->flags, flags);
 		return;
 	}
 
@@ -1460,7 +1455,8 @@ bool drm_gpusvm_pages_valid(struct drm_gpusvm *gpusvm,
 {
 	lockdep_assert_held(&gpusvm->notifier_lock);
 
-	return svm_pages->flags.has_devmem_pages || svm_pages->flags.has_dma_mapping;
+	return svm_pages->flags & (DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES |
+				   DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING);
 }
 EXPORT_SYMBOL_GPL(drm_gpusvm_pages_valid);
 
@@ -1598,7 +1594,7 @@ static int drm_gpusvm_dma_map_pages(struct drm_gpusvm *gpusvm,
 	int err = 0;
 	struct dev_pagemap *pagemap = NULL;
 	struct drm_pagemap *dpagemap;
-	struct drm_gpusvm_pages_flags flags;
+	u16 flags;
 	struct dma_iova_state *state = &svm_pages->state;
 
 	lockdep_assert_held(&gpusvm->notifier_lock);
@@ -1606,7 +1602,7 @@ static int drm_gpusvm_dma_map_pages(struct drm_gpusvm *gpusvm,
 	*state = (struct dma_iova_state){};
 	svm_pages->state_offset = 0;
 
-	flags.__flags = svm_pages->flags.__flags;
+	flags = svm_pages->flags;
 
 	for (i = 0, j = 0; i < npages; ++j) {
 		struct page *page = hmm_pfn_to_page(pfns[i]);
@@ -1707,7 +1703,7 @@ static int drm_gpusvm_dma_map_pages(struct drm_gpusvm *gpusvm,
 		}
 		i += 1 << order;
 		num_dma_mapped = i;
-		flags.has_dma_mapping = true;
+		flags |= DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING;
 	}
 
 	if (dma_use_iova(state)) {
@@ -1718,23 +1714,23 @@ static int drm_gpusvm_dma_map_pages(struct drm_gpusvm *gpusvm,
 	}
 
 	if (pagemap)
-		flags.has_devmem_pages = true;
+		flags |= DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES;
 
 	if (drm_gpusvm_pages_inlinable(svm_pages, j, npages)) {
 		struct drm_pagemap_addr addr = svm_pages->dma_addr[0];
 
 		kvfree(svm_pages->dma_addr);
 		svm_pages->inline_addr = addr;
-		flags.inline_dma_mapping = true;
+		flags |= DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING;
 	}
 
 	/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
-	WRITE_ONCE(svm_pages->flags.__flags, flags.__flags);
+	WRITE_ONCE(svm_pages->flags, flags);
 
 	return 0;
 
 err_unmap:
-	svm_pages->flags.has_dma_mapping = true;
+	svm_pages->flags |= DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING;
 	__drm_gpusvm_unmap_pages(gpusvm, svm_pages, num_dma_mapped);
 	return err;
 }
@@ -1868,7 +1864,7 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
 	 * drm_gpusvm_range_set_unmapped() flags the whole array in one go under
 	 * the write lock, so any instance answers for all of them here.
 	 */
-	if (svm_pages[0].flags.unmapped) {
+	if (svm_pages[0].flags & DRM_GPUSVM_PAGES_FLAGS_UNMAPPED) {
 		drm_gpusvm_notifier_unlock(gpusvm);
 		err = -EFAULT;
 		goto err_free;
@@ -2041,13 +2037,9 @@ void drm_gpusvm_pages_set_unmapped(struct drm_gpusvm *gpusvm,
 	lockdep_assert_held_write(&gpusvm->notifier_lock);
 
 	for (i = 0; i < pages_count; ++i) {
-		struct drm_gpusvm_pages_flags flags = {
-			.__flags = pages[i].flags.__flags,
-		};
-
-		flags.unmapped = true;
+		u16 flags = pages[i].flags | DRM_GPUSVM_PAGES_FLAGS_UNMAPPED;
 		/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
-		WRITE_ONCE(pages[i].flags.__flags, flags.__flags);
+		WRITE_ONCE(pages[i].flags, flags);
 	}
 }
 EXPORT_SYMBOL_GPL(drm_gpusvm_pages_set_unmapped);
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..ec788fcd7e56 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -66,13 +66,7 @@ static bool xe_svm_range_in_vram(struct xe_svm_range *range)
 	 * Advisory only check whether the range is currently backed by VRAM
 	 * memory.
 	 */
-
-	struct drm_gpusvm_pages_flags flags = {
-		/* Pairs with WRITE_ONCE in drm_gpusvm.c */
-		.__flags = READ_ONCE(range->pages.flags.__flags),
-	};
-
-	return flags.has_devmem_pages;
+	return READ_ONCE(range->pages.flags) & DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES;
 }
 
 static bool xe_svm_range_has_vram_binding(struct xe_svm_range *range)
diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
index ffc1cc808102..e07707a867b4 100644
--- a/drivers/gpu/drm/xe/xe_svm.h
+++ b/drivers/gpu/drm/xe/xe_svm.h
@@ -163,7 +163,7 @@ void *xe_svm_private_page_owner(struct xe_vm *vm, bool force_smem);
 static inline bool xe_svm_range_has_dma_mapping(struct xe_svm_range *range)
 {
 	lockdep_assert_held(&range->base.gpusvm->notifier_lock);
-	return range->pages.flags.has_dma_mapping;
+	return range->pages.flags & DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING;
 }
 
 /**
diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
index b43432af5637..70ac53fea2ea 100644
--- a/include/drm/drm_gpusvm.h
+++ b/include/drm/drm_gpusvm.h
@@ -106,46 +106,35 @@ struct drm_gpusvm_notifier {
 	} flags;
 };
 
-/**
- * struct drm_gpusvm_pages_flags - Structure representing a GPU SVM pages flags
- *
- * @unmapped: Flag indicating if the pages has been unmapped
- * @has_devmem_pages: Flag indicating if the pages has devmem pages
- * @has_dma_mapping: Flag indicating if the pages has a DMA mapping
- * @inline_dma_mapping: Flag indicating if the pages have an inline DMA mapping
- * @__flags: Flags for pages in u16 form (used for READ_ONCE)
- */
-struct drm_gpusvm_pages_flags {
-	union {
-		struct {
-			/* All flags below must be set / cleared under notifier lock */
-			u16 unmapped : 1;
-			u16 has_devmem_pages : 1;
-			u16 has_dma_mapping : 1;
-			u16 inline_dma_mapping : 1;
-		};
-		u16 __flags;
-	};
-};
+/* All flags below must be set / cleared under notifier lock */
+#define DRM_GPUSVM_PAGES_FLAGS_UNMAPPED			BIT(0)
+#define DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES		BIT(1)
+#define DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING		BIT(2)
+#define DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING	BIT(3)
 
 /**
  * struct drm_gpusvm_pages - Structure representing a GPU SVM mapped pages
  *
  * @drm: The DRM device that owns the dma mappings
- * @dma_addr: Device address array, valid while @flags.inline_dma_mapping is
- *            not set
+ * @dma_addr: Device address array, valid while
+ *	      @flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING is not set.
  * @inline_addr: Device address inline address, valid while
- *               @flags.inline_dma_mapping is set
+ *               @flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING is set.
  * @dpagemap: The struct drm_pagemap of the device pages we're dma-mapping.
  *            Note this is assuming only one drm_pagemap per range is allowed.
  * @state: DMA IOVA state for mapping.
  * @state_offset: DMA IOVA offset for mapping.
  * @notifier_seq: Notifier sequence number of the range's pages
- * @flags: Flags for the range; see &struct drm_gpusvm_pages_flags
+ * @flags: Flags for the range; The flags are
+ * - DRM_GPUSVM_PAGES_FLAGS_UNMAPPED: Flag indicating if the pages has been unmapped
+ * - DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES: Flag indicating if the pages has devmem pages
+ * - DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING: Flag indicating if the pages has a DMA mapping
+ * - DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING: Flag indicating if the pages have an inline
+ *						DMA mapping
  *
  * @dma_addr and @inline_addr share storage, discriminated by
- * @flags.inline_dma_mapping. Driver should use drm_gpusvm_pages_first_dma()
- * to access the correct DMA address.
+ * @flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING. Driver should use
+ * drm_gpusvm_pages_first_dma() to access the correct DMA address.
  */
 struct drm_gpusvm_pages {
 	struct drm_device *drm;
@@ -157,7 +146,7 @@ struct drm_gpusvm_pages {
 	struct dma_iova_state state;
 	unsigned long state_offset;
 	unsigned long notifier_seq;
-	struct drm_gpusvm_pages_flags flags;
+	u16 flags;
 };
 
 /**
@@ -441,15 +430,13 @@ static inline const struct drm_pagemap_addr *
 drm_gpusvm_pages_first_dma(const struct drm_gpusvm_pages *svm_pages,
 			   bool *contiguous)
 {
-	struct drm_gpusvm_pages_flags flags = {
-		/* READ_ONCE pairs with the WRITE_ONCE of the flag writers */
-		.__flags = READ_ONCE(svm_pages->flags.__flags),
-	};
+	/* READ_ONCE pairs with the WRITE_ONCE of the flag writers */
+	u16 flags = READ_ONCE(svm_pages->flags);
 
 	if (contiguous)
-		*contiguous = flags.inline_dma_mapping;
+		*contiguous = flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING;
 
-	if (flags.inline_dma_mapping)
+	if (flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING)
 		return &svm_pages->inline_addr;
 
 	return READ_ONCE(svm_pages->dma_addr);
-- 
2.43.0

