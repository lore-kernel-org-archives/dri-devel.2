Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A96606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaICbKfT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9804E10FEF6;
	Wed, 16 Dec 2026 05:46:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C755810FB25
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:45:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD768624F5;
 Wed, 16 Dec 2026 05:45:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBF111F0157A;
 Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399902;
 bh=xeujEG6P5Vs4Ct69bthR13hMZdCatXqj40F+w4zleic=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=YaICbKfTZRyWpxI+v15uDl8oub58JcTGuesJnXwXdgJ7kSl+3Hr6N+uXSGneD3Wpz
 Iby3zjPG3id8BIvwh5rQ50YKb0Q9byf6BptcHNc3Ej4MsA+RR8oc4USWHQP6nrduqv
 UNFiBT5zw5MGMUP2U7oGq0k0JJqiMlhzy5ea1CUUQ6s6K3wwoYZ7e1tPzkSj5z1cCX
 fwM2eRmqmdosaV8ihEZQPKKuofaQRzBOa+dWf+BFyuJfNk/WT085yk1J6ORRRaTT0b
 L9/SLed+zTC3NEzQy4g9Xr52aY9lWkQU24/Kci8eNTCZVKRSw9rPCb2aVBDo9xhz+o
 g0gBdJDoPsqMA==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
Subject: [PATCH v12 27/37] dma-contiguous: Identify shared CMA allocations
 before release
Date: Wed, 16 Dec 2026 11:07:57 +0530
Message-ID: <20261216053807.127524-28-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add cma_contains() to check a page range against a CMA area's memory
ranges. Add dma_is_cma_page() to check the device, per-NUMA or default
CMA areas selected by the DMA contiguous allocator.

A page lying within a CMA area does not necessarily belong to a CMA
allocation: movable buddy pages can borrow CMA pageblocks. Shared buddy
allocations from alloc_cc_shared_node() are nonmovable, so this lookup
can distinguish them from shared CMA allocations before selecting a
private transition and release helper.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 include/linux/cma.h         |  2 ++
 include/linux/dma-map-ops.h |  6 ++++++
 kernel/dma/contiguous.c     | 29 +++++++++++++++++++++++++++++
 mm/cma.c                    | 17 +++++++++++++++++
 4 files changed, 54 insertions(+)

diff --git a/include/linux/cma.h b/include/linux/cma.h
index 8555d38a97b1..bd783b32d47c 100644
--- a/include/linux/cma.h
+++ b/include/linux/cma.h
@@ -49,6 +49,8 @@ extern int cma_init_reserved_mem(phys_addr_t base, phys_addr_t size,
 					struct cma **res_cma);
 extern struct page *cma_alloc(struct cma *cma, unsigned long count, unsigned int align,
 			      bool no_warn);
+bool cma_contains(struct cma *cma, const struct page *pages,
+		unsigned long count);
 extern bool cma_release(struct cma *cma, const struct page *pages, unsigned long count);
 
 struct page *cma_alloc_frozen(struct cma *cma, unsigned long count,
diff --git a/include/linux/dma-map-ops.h b/include/linux/dma-map-ops.h
index 7bf99f837bbf..5022987e6c56 100644
--- a/include/linux/dma-map-ops.h
+++ b/include/linux/dma-map-ops.h
@@ -91,6 +91,7 @@ static inline void set_dma_ops(struct device *dev,
 #endif /* CONFIG_ARCH_HAS_DMA_OPS */
 
 #ifdef CONFIG_DMA_CMA
+bool dma_is_cma_page(struct device *dev, struct page *page);
 struct cma *dev_get_cma_area(struct device *dev);
 struct cma *dma_contiguous_get_area_by_idx(unsigned int idx);
 
@@ -109,6 +110,11 @@ void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
 
 void dma_contiguous_early_fixup(phys_addr_t base, unsigned long size);
 #else /* CONFIG_DMA_CMA */
+static inline bool dma_is_cma_page(struct device *dev, struct page *page)
+{
+	return false;
+}
+
 static inline struct cma *dev_get_cma_area(struct device *dev)
 {
 	return NULL;
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 4cb3c3cde1a8..6864c3aba18d 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -465,6 +465,35 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp, align);
 }
 
+/**
+ * dma_is_cma_page() - check the DMA CMA areas for a page
+ * @dev: Device used for allocation, or NULL.
+ * @page: Page to check.
+ *
+ * Match the area selection in dma_free_contiguous(). Range membership alone
+ * does not establish CMA ownership: movable buddy pages can also use CMA
+ * pageblocks. Shared buddy allocations from alloc_cc_shared_node() are
+ * nonmovable, so they cannot come from these areas.
+ *
+ * Return: true if @page lies in one of the selected CMA areas.
+ */
+bool dma_is_cma_page(struct device *dev, struct page *page)
+{
+	struct cma *cma;
+
+	if (dev && dev->cma_area)
+		return cma_contains(dev->cma_area, page, 1);
+
+#ifdef CONFIG_DMA_NUMA_CMA
+	cma = dma_contiguous_numa_area[page_to_nid(page)];
+	if (cma_contains(cma, page, 1))
+		return true;
+
+#endif
+	cma = dma_contiguous_default_area;
+	return cma_contains(cma, page, 1);
+}
+
 static void __dma_free_contiguous(struct device *dev, struct page *page,
 		size_t size)
 {
diff --git a/mm/cma.c b/mm/cma.c
index 9ec1d1fd5dff..14f9a9ff8fb3 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -997,6 +997,23 @@ static struct cma_memrange *find_cma_memrange(struct cma *cma,
 	return cmr;
 }
 
+/**
+ * cma_contains() - check whether a page range lies within a CMA area
+ * @cma: CMA area, or NULL.
+ * @pages: First page of the range.
+ * @count: Number of pages in the range.
+ *
+ * This does not distinguish CMA allocations from movable pages temporarily
+ * allocated from CMA pageblocks by the buddy allocator.
+ *
+ * Return: true if the range lies within a single CMA memory range.
+ */
+bool cma_contains(struct cma *cma, const struct page *pages,
+		unsigned long count)
+{
+	return find_cma_memrange(cma, pages, count) != NULL;
+}
+
 static void __cma_release_frozen(struct cma *cma, struct cma_memrange *cmr,
 		const struct page *pages, unsigned long count)
 {
-- 
2.43.0

