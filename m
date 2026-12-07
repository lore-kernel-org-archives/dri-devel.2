Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFFC606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O/VysQQK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6155B10F025;
	Mon,  7 Dec 2026 07:52:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4604B10F025;
 Mon,  7 Dec 2026 07:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796629920; x=1828165920;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=uedjg1T3HRGhKAfjwV1eofXDluz0M+6kXRR9bWfBmw8=;
 b=O/VysQQK0KSSwH7l5FBUc1seL6IO1fry8BAeXOO/Jpw9nXsWD26R0RZY
 L8rRPyVkp1A1MSB7z5Vbq7CH+U5IXh73hckTFq6pzhREYGIax14XnnM9v
 aeTyXr3KxqZG83SPShOmoYETbmfsEgTY3kobjxRGIFTYNy7TYoaLyxJNv
 7kb8m4dtpvjIrgFiYa+8m9mtXpIZQCaHZ91mO6Jqk2IeLFuKMrsY7pUuS
 ID5lZDTbIrlh3cXJsWrgf/LqyHhyTBApaVd3do6c6XNeTYWYH+YjF27M8
 JY+Q26KpG0PmGrQZR6qW+mBavfn9EK+W/xh7m7DD50/o5obuFf1afh7/T Q==;
X-CSE-ConnectionGUID: jY8xGcBmQFCP0Gtw1KEmFg==
X-CSE-MsgGUID: 8Hbt1voxRPW6gZY0o7Opow==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5471326"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5471326"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:52:00 -0800
X-CSE-ConnectionGUID: 3G25tfCcSVep1hnIdgFPqw==
X-CSE-MsgGUID: OcOGtdSMTmyLyJUUmaijfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14897791"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:51:56 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v3 2/2] drm/gpusvm: Clear inline DMA mapping state on unmap
Date: Mon,  7 Dec 2026 13:21:41 +0530
Message-ID: <20261207075141.2437394-3-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207075141.2437394-1-arvind.yadav@intel.com>
References: <20261207075141.2437394-1-arvind.yadav@intel.com>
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

Unmap clears has_dma_mapping but leaves the inline DMA address and
inline_dma_mapping flag intact.

When a devmem callback is present, get_pages() continues through HMM
even with a valid DMA mapping. Invalidation during HMM can leave stale
inline state while HMM refreshes notifier_seq. The later sequence
check can then pass, but DMA array allocation is skipped. The mapper
treats the stored DMA address as an array pointer.

  BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
  Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
  Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]

Clear the inline address and flag during unmap so the allocation pass
after HMM can allocate a DMA array. Update the helper documentation
to describe the inline entry's lifetime.

Protect DMA storage checks and array installation with notifier_lock
because invalidation now clears the shared union. Allocate outside
the lock to allow reclaim.

The GPUSVM change depends on the preceding Xe patch to handle inline
storage being cleared during invalidation. Both patches must be
included when backporting this fix.

v2:
- Clear inline DMA mapping state in __drm_gpusvm_unmap_pages()
  instead of adding a retry in drm_gpusvm_get_pages() (Matt).
- Update the inline DMA helper's lifetime documentation. (Sashiko)

v3: (Sashiko)
 - Protect DMA storage checks and array installation with notifier_lock
   to avoid racing with inline storage clearing during invalidation.
 - Allocate outside notifier_lock and free unused allocations after
   unlocking.
 - Update the get_pages() comment to remove the stale-inline explanation.

Fixes: 8d242e452ed7 ("drm/gpusvm: keep a single DMA mapping inline for THP")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/drm_gpusvm.c | 35 +++++++++++++++++++++++++++--------
 include/drm/drm_gpusvm.h     | 14 ++++++++------
 2 files changed, 35 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index de2fa2684e84..9508eca0ddad 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -1286,6 +1286,11 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
 			i += 1 << addr->order;
 		}
 
+		if (flags.inline_dma_mapping) {
+			svm_pages->inline_addr = (struct drm_pagemap_addr){};
+			flags.inline_dma_mapping = false;
+		}
+
 		/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
 		flags.has_devmem_pages = false;
 		flags.has_dma_mapping = false;
@@ -1815,10 +1820,8 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
 	hmm_range.notifier_seq = mmu_interval_read_begin(notifier);
 
 	/*
-	 * drm_gpusvm_pages_valid_unlocked() also resets any instance whose
-	 * mapping was invalidated, so it must run on the map_dma path even when
-	 * devmem_fn suppresses the fast path; otherwise a stale inline mapping
-	 * is later mistaken for a dma_addr array by drm_gpusvm_dma_map_pages().
+	 * Reset invalid instances before HMM. A devmem callback still needs
+	 * the HMM walk even when all DMA mappings are valid.
 	 */
 	if (map_dma) {
 		bool pages_valid = drm_gpusvm_pages_valid_unlocked(gpusvm,
@@ -1846,14 +1849,30 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
 
 	if (map_dma) {
 		for (p = 0; p < num_pages; ++p) {
-			if (drm_gpusvm_pages_first_dma(&svm_pages[p], NULL))
+			struct drm_pagemap_addr *dma_addr;
+			bool needs_alloc;
+
+			/* Invalidation can clear the inline storage. */
+			drm_gpusvm_notifier_lock(gpusvm);
+			needs_alloc = !drm_gpusvm_pages_first_dma(&svm_pages[p], NULL);
+			drm_gpusvm_notifier_unlock(gpusvm);
+			if (!needs_alloc)
 				continue;
-			svm_pages[p].dma_addr =
-				kvzalloc_objs(*svm_pages[p].dma_addr, npages);
-			if (!svm_pages[p].dma_addr) {
+
+			/* Allocate outside the notifier lock to allow reclaim. */
+			dma_addr = kvzalloc_objs(*dma_addr, npages);
+			if (!dma_addr) {
 				err = -ENOMEM;
 				goto err_free;
 			}
+
+			drm_gpusvm_notifier_lock(gpusvm);
+			if (!drm_gpusvm_pages_first_dma(&svm_pages[p], NULL)) {
+				svm_pages[p].dma_addr = dma_addr;
+				dma_addr = NULL;
+			}
+			drm_gpusvm_notifier_unlock(gpusvm);
+			kvfree(dma_addr);
 		}
 	}
 
diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
index b43432af5637..9d55c34ffbb8 100644
--- a/include/drm/drm_gpusvm.h
+++ b/include/drm/drm_gpusvm.h
@@ -428,12 +428,14 @@ drm_gpusvm_pages_read_retry(struct drm_gpusvm *gpusvm,
  * from the order. The order still states what one PTE may cover: the range
  * length for a huge page, PAGE_SIZE for an IOVA mapped range of single pages.
  *
- * Only get_pages() and the free path switch between the two union members.
- * Both hold the notifier lock for read, so taking that lock does not stop
- * them; callers need the driver lock that does, which every reader of the
- * addresses holds anyway. The notifier never touches the union, so the
- * pointer returned here stays good and can then be used under the notifier
- * lock.
+ * Callers must hold the driver lock that serializes get_pages() and the
+ * free path. Invalidation can clear inline storage under the notifier
+ * lock, so callers must also hold that lock while resolving and copying
+ * an inline entry.
+ *
+ * To use an inline entry after releasing the notifier lock, copy it while
+ * holding the lock and use the copy. The copy does not keep the DMA mapping
+ * valid. Callers must still validate it before committing GPU access.
  *
  * Return: Pointer to the first device address, NULL if none is populated.
  */
-- 
2.43.0

