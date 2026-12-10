Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8021A606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SswN9zQd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C17E1112CDB;
	Thu, 10 Dec 2026 17:24:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47A1910ED61;
 Thu, 10 Dec 2026 17:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796923471; x=1828459471;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=blLQh7DM5dmCcUBDv5+VQ4Uf6yzyXah/PwrrmgPlvLo=;
 b=SswN9zQdNO0X/z0YE/DbaY8RxcdbcdxYq9si6TrDdytIDPgWPeQbJCkv
 MLhLjXT1DrvBjG6etIk1zK69icTPACjkwrDPlvcoNoR74h/92RCHW4vAK
 u8iH5WGzp/OAedgSBg3SU1272lbo6qVMBWiaeU6zfmUlYon6j+/XyBp6g
 MgYnQzAGbWL2owYadk3JuED40ZqzjCg8wssVC1ldOhEFBt32XnITAF2Gn
 ReTH3fanoPhy6hUGYPBn2Hhp1A5jLbbmgaAZ5cMByzLDDThyuFydcIUIx
 5wb8zLqrSFtpBMOw7zT7MxSUR+s7lX5FTyztQjTinbu2LDk30ob1baAq/ w==;
X-CSE-ConnectionGUID: /mOTcYq9Q2iw2Gc+vV3xZQ==
X-CSE-MsgGUID: YZ4Wv0yCTn+1bNI+Zxja3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5935767"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5935767"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:24:25 -0800
X-CSE-ConnectionGUID: lpUiSA8EScGofGoiG429pg==
X-CSE-MsgGUID: cilxsEyEQ16ZQbRR/rXG/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16182152"
Received: from rabbit.fm.intel.com ([10.36.54.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:24:24 -0800
From: Jonathan Cavitt <jonathan.cavitt@intel.com>
To: dri-devel@lists.freedesktop.org
Cc: alex.zuo@intel.com, jonathan.cavitt@intel.com,
 intel-xe@lists.freedesktop.org
Subject: [PATCH 1/2] drm/drm_gpusvm: Convert drm_gpusvm_pages flags to u16
Date: Fri, 11 Dec 2026 01:24:23 +0800
Message-ID: <20261210172424.1280627-2-jonathan.cavitt@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210172424.1280627-1-jonathan.cavitt@intel.com>
References: <20261210172424.1280627-1-jonathan.cavitt@intel.com>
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

Signed-off-by: Jonathan Cavitt <jonathan.cavitt@intel.com>
---
 drivers/gpu/drm/drm_gpusvm.c | 48 +++++++++++++++---------------------
 drivers/gpu/drm/xe/xe_svm.c  |  8 +-----
 drivers/gpu/drm/xe/xe_svm.h  |  2 +-
 include/drm/drm_gpusvm.h     | 48 +++++++++++++-----------------------
 4 files changed, 39 insertions(+), 67 deletions(-)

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
index b43432af5637..a78fec1cd3f5 100644
--- a/include/drm/drm_gpusvm.h
+++ b/include/drm/drm_gpusvm.h
@@ -106,27 +106,10 @@ struct drm_gpusvm_notifier {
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
+#define DRM_GPUSVM_PAGES_FLAGS_UNMAPPED			BIT(0)
+#define DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES		BIT(1)
+#define DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING		BIT(2)
+#define DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING	BIT(3)
 
 /**
  * struct drm_gpusvm_pages - Structure representing a GPU SVM mapped pages
@@ -141,11 +124,16 @@ struct drm_gpusvm_pages_flags {
  * @state: DMA IOVA state for mapping.
  * @state_offset: DMA IOVA offset for mapping.
  * @notifier_seq: Notifier sequence number of the range's pages
- * @flags: Flags for the range; see &struct drm_gpusvm_pages_flags
+ * @flags: Flags for the range; The flags are
+ * - DRM_GPUSVM_PAGES_FLAGS_UNMAPPED: Flag indicating if the pages has been unmapped
+ * - DRM_GPUSVM_PAGES_FLAGS_HAS_DEVMEM_PAGES: Flag indicating if the pages has devmem pages
+ * - DRM_GPUSVM_PAGES_FLAGS_HAS_DMA_MAPPING: Flag indicating if the pages has a DMA mapping
+ * - DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING: Flag indicating if the pages have an inline
+ *   						DMA mapping
  *
  * @dma_addr and @inline_addr share storage, discriminated by
- * @flags.inline_dma_mapping. Driver should use drm_gpusvm_pages_first_dma()
- * to access the correct DMA address.
+ * flags & DRM_GPUSVM_PAGES_FLAGS_INLINE_DMA_MAPPING. Driver should use
+ * drm_gpusvm_pages_first_dma() to access the correct DMA address.
  */
 struct drm_gpusvm_pages {
 	struct drm_device *drm;
@@ -157,7 +145,7 @@ struct drm_gpusvm_pages {
 	struct dma_iova_state state;
 	unsigned long state_offset;
 	unsigned long notifier_seq;
-	struct drm_gpusvm_pages_flags flags;
+	u16 flags;
 };
 
 /**
@@ -441,15 +429,13 @@ static inline const struct drm_pagemap_addr *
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

