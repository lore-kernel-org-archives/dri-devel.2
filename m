Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C655606A33C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K0DILUPW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4BBF10FAB2;
	Wed, 16 Dec 2026 05:45:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C3FA10F695;
 Wed, 16 Dec 2026 05:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399889; x=1828935889;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yNBLDoc+wmwN7MW9OQofSVE3fmDqbbLrw7v0zaF+sHU=;
 b=K0DILUPW00mJ4pSEMbRm2uo9N2/6srgm+orVWBoKTa/M3b3+fR7uVLAt
 b9J6Aq1Av4iY74JhP/SvUWrGnWzbFF7lHHDqZYpG2tCLDw1CR1+YsP1XP
 6je/8rjBW94Z8k3dHx++OYEp3MjvG4vSAvzAup6lBcn1P5mrwhUwwMPDJ
 k2V3SSB8MeE3xxtWNFoW179GriwwACQ24FzSCNcTTPbuG0diz7d5tUyqK
 r39dzSlQq/nuPn17d6GQYnIE/7rYeiqOILOzG7uVDVqA/zF3LdbKgLKKH
 lIaegaA2t0jgmuax1UPh3v29Pora4xNiTUk8MeZwfFEY9+drjwlRMAyOG A==;
X-CSE-ConnectionGUID: 9C6Uk5LXQEqFDqorxvYDJg==
X-CSE-MsgGUID: w6cudXQ4QjGGNutNpL9s3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6354538"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6354538"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:37 -0800
X-CSE-ConnectionGUID: 6g6qzIagQvSARz4cFV7o+A==
X-CSE-MsgGUID: nQUSVNQWQce5gujbSeuzMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17339200"
Received: from gsse-cloud1.jf.intel.com ([10.54.39.91])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:44:36 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9 09/29] drm/gpusvm: Add a DMA-mapping accounting callback
Date: Tue, 15 Dec 2026 21:44:09 -0800
Message-Id: <20261216054429.1443990-10-matthew.brost@intel.com>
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

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

Drivers that use the GPU SVM core to DMA-map system memory for GPU
access may want to keep track of how many pages they have mapped, for
example to expose statistics or to detect leaks. Doing this accounting
in the driver around drm_gpusvm_get_pages() / drm_gpusvm_unmap_pages()
is error prone: the number, order and kind of the dma_addr[] entries can
change between map and unmap (migration, partial unmaps, the iova vs
non-iova paths), which makes symmetric accounting hard to get right.

Add an optional @dma_map_account callback to struct drm_gpusvm_ops and
invoke it at the exact points where chunks are DMA-mapped (positive
count) in drm_gpusvm_get_pages() and unmapped (negative count) in
__drm_gpusvm_unmap_pages(), once per &drm_pagemap_addr entry or once for
all chunks of a range folded to a single entry. Since the map error path
and every unmap/free path funnel through __drm_gpusvm_unmap_pages() for
the entries that were actually mapped, the accounting is symmetric by
construction. The callback receives the full &drm_pagemap_addr so the
driver can use the order and the proto field to distinguish system
memory mappings from device interconnect mappings.

The callback must also be usable by the core drm_gpusvm_pages-only API
(mm == NULL), as used e.g. for userptr-style mappings. Relax
drm_gpusvm_init() to allow such users to pass a restricted @ops that
only implements the page-level hooks; the full-SVM hooks (@invalidate)
and the chunk configuration must still be unset in that mode.

v8:
 - Reject notifier_alloc/notifier_free ops without an mm (Sashiko)
 - Pass a signed chunk count rather than a sign, account a folded IOVA
   range in one call (Sashiko)
 - Document locking and context of dma_map_account() (Sashiko)

Cc: Natalie Vock <nat@pixelcluster.dev>
Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
---
 drivers/gpu/drm/drm_gpusvm.c | 46 +++++++++++++++++++++++++++++-------
 include/drm/drm_gpusvm.h     | 30 +++++++++++++++++++++++
 2 files changed, 67 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index de2fa2684e84..1d2688fafa15 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -503,8 +503,17 @@ int drm_gpusvm_init(struct drm_gpusvm *gpusvm,
 			return -EINVAL;
 		mmgrab(mm);
 	} else {
-		/* No full SVM mode, only core drm_gpusvm_pages API. */
-		if (ops || num_chunks || mm_range || notifier_size)
+		/*
+		 * No full SVM mode, only core drm_gpusvm_pages API. A
+		 * restricted @ops that only implements the page-level hooks
+		 * (e.g. @dma_map_account) is allowed; the full-SVM hooks must
+		 * not be set.
+		 */
+		if (num_chunks || mm_range || notifier_size)
+			return -EINVAL;
+		if (ops && (ops->notifier_alloc || ops->notifier_free ||
+			    ops->range_alloc || ops->range_free ||
+			    ops->invalidate))
 			return -EINVAL;
 	}
 
@@ -1240,9 +1249,12 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
 		struct drm_gpusvm_pages_flags flags = {
 			.__flags = svm_pages->flags.__flags,
 		};
+		bool contiguous;
 		const struct drm_pagemap_addr *addrs =
-			drm_gpusvm_pages_first_dma(svm_pages, NULL);
+			drm_gpusvm_pages_first_dma(svm_pages, &contiguous);
 		bool use_iova = dma_use_iova(&svm_pages->state);
+		bool needs_account = gpusvm->ops &&
+			gpusvm->ops->dma_map_account;
 
 		/*
 		 * IOVA is reserved for the whole range but only the linked
@@ -1260,14 +1272,21 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
 
 		/*
 		 * With IOVA and no device page the unlink above tore every
-		 * entry down, and that is also when the range may be folded
-		 * to one entry, which must not be walked per entry. dpagemap
-		 * is set before the first device_map(), so it is also right
-		 * on the error path, where the flags are not published yet.
+		 * entry down, so the walk is only needed when the driver
+		 * accounts the mappings. A folded (inline) mapping has a
+		 * single entry describing the whole range, so it is handled in
+		 * one iteration covering all of its chunks rather than walked
+		 * per chunk. dpagemap is set before the first device_map(), so
+		 * it is also right on the error path, where the flags are not
+		 * published yet.
 		 */
 		for (i = 0, j = 0;
-		     (!use_iova || dpagemap) && i < npages; j++) {
+		     (!use_iova || dpagemap || needs_account) && i < npages; j++) {
 			const struct drm_pagemap_addr *addr = &addrs[j];
+			unsigned long nr = 1;
+
+			if (contiguous)
+				nr = max(npages >> addr->order, 1UL);
 
 			if (addr->proto == DRM_INTERCONNECT_SYSTEM) {
 				/*
@@ -1283,7 +1302,12 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
 			} else if (dpagemap && dpagemap->ops->device_unmap)
 				dpagemap->ops->device_unmap(dpagemap,
 							    dev, addr);
-			i += 1 << addr->order;
+
+			if (needs_account)
+				gpusvm->ops->dma_map_account(gpusvm, addr,
+							     -(long)nr);
+
+			i += nr << addr->order;
 		}
 
 		/* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
@@ -1705,6 +1729,10 @@ static int drm_gpusvm_dma_map_pages(struct drm_gpusvm *gpusvm,
 				(addr, DRM_INTERCONNECT_SYSTEM, order,
 				 dma_dir);
 		}
+		if (gpusvm->ops && gpusvm->ops->dma_map_account)
+			gpusvm->ops->dma_map_account(gpusvm,
+						     &svm_pages->dma_addr[j],
+						     1);
 		i += 1 << order;
 		num_dma_mapped = i;
 		flags.has_dma_mapping = true;
diff --git a/include/drm/drm_gpusvm.h b/include/drm/drm_gpusvm.h
index b43432af5637..46170786e4f6 100644
--- a/include/drm/drm_gpusvm.h
+++ b/include/drm/drm_gpusvm.h
@@ -75,6 +75,36 @@ struct drm_gpusvm_ops {
 	void (*invalidate)(struct drm_gpusvm *gpusvm,
 			   struct drm_gpusvm_notifier *notifier,
 			   const struct mmu_notifier_range *mmu_range);
+
+	/**
+	 * @dma_map_account: Account a DMA-mapping change (optional)
+	 * @gpusvm: Pointer to the GPU SVM
+	 * @addr: The address descriptor of the first chunk being (un)mapped
+	 * @nr: Number of consecutive chunks of @addr->order starting at
+	 *      @addr->addr, positive when they have just been DMA-mapped,
+	 *      negative when they are being unmapped
+	 *
+	 * Called when chunks are DMA-mapped by drm_gpusvm_get_pages() (@nr > 0)
+	 * and when they are unmapped (@nr < 0), so the driver can keep
+	 * symmetric accounting of the pages it has mapped for GPU access. The
+	 * chunks accounted over all calls balance, the calls themselves need
+	 * not pair up: chunks mapped one call each may be unmapped by a single
+	 * call covering all of them. The @addr->proto field can be used to
+	 * distinguish system-memory mappings from device interconnect
+	 * mappings. May be provided in both full SVM mode and the core
+	 * drm_gpusvm_pages-only mode.
+	 *
+	 * Called with the GPU SVM notifier lock held: in read mode when
+	 * mapping and when unmapping outside of an MMU notifier, in write mode
+	 * when unmapping from an MMU notifier. Calls can therefore run
+	 * concurrently, so the driver must update its accounting atomically or
+	 * under its own lock. As the MMU notifier path runs in reclaim
+	 * context, the callback must not allocate memory, nor take a lock
+	 * under which memory is allocated or the notifier lock is taken.
+	 */
+	void (*dma_map_account)(struct drm_gpusvm *gpusvm,
+				const struct drm_pagemap_addr *addr,
+				long nr);
 };
 
 /**
-- 
2.34.1

