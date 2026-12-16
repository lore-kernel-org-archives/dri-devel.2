Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4890606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inUYGuPR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D8CB10FFC7;
	Wed, 16 Dec 2026 05:46:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6429B10FDBD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:45:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE06C6244F;
 Wed, 16 Dec 2026 05:45:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF491F0156A;
 Wed, 16 Dec 2026 05:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399946;
 bh=eC6r5I6mGly4ECZgJg5FzulKHM72U84BIOdb7bAjXUQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=inUYGuPRtmXKCAHnVUmvrHS1G2FclK7HytmPHUXJim+HUrgF5DRfy0srIz6ldrtrk
 SH6GrdUGc/06X3S0VINJfwwTZhc9TmqBQcIGKtS6hnajY5BuFWCqJUCGGw17TTK3ak
 I1nRsvUh2AAp+5zEzLzWcFNdAGxQm35ZNuGzooXoduq0V5dK0OkYKGcDP4G0cVTkGO
 wfCNa+2lYCumkB51UxnVWrMVaT8nJ7BDUVZwCq8rZs8VPN6+VeGMFmwDNNZ8I1NRAa
 3DmitWr+VykeaFKxoPR2r5GAxVwJr/MTfIRBzKa42vFdwx1QcIdJvTDsGaADhXARgi
 ttpMB736PXWbg==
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
Subject: [PATCH v12 30/37] swiotlb: Use the shared allocator for the late
 default pool
Date: Wed, 16 Dec 2026 11:08:00 +0530
Message-ID: <20261216053807.127524-31-aneesh.kumar@kernel.org>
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

Allocate shared late default-pool memory with alloc_cc_shared() and use
cc_shared_alloc_size() to derive its usable slab count. Leave granule
rounding and memory transitions to the common allocator.

Use the requested order rather than the actual allocation size for
allocation and remap retries, so each retry makes progress even when the
sharing granule is larger than the request.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 79 ++++++++++++++++++++++++++------------------
 1 file changed, 47 insertions(+), 32 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 14c5ecfad1dc..c9468bbcb40b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -549,8 +549,8 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
 	unsigned long nslabs = ALIGN(size >> IO_TLB_SHIFT, IO_TLB_SEGSIZE);
 	unsigned int order, area_order, slot_order;
-	bool leak_pages = false;
 	unsigned int nareas;
+	size_t alloc_size;
 	unsigned char *vstart = NULL;
 	bool retried = false;
 	int rc = 0;
@@ -582,10 +582,16 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	nslabs = SLABS_PER_PAGE << order;
 
 	while ((SLABS_PER_PAGE << order) > IO_TLB_MIN_SLABS) {
-		vstart = (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
-						  order);
+		alloc_size = PAGE_SIZE << order;
+		if (io_tlb_default_mem.cc_shared)
+			vstart = alloc_cc_shared(gfp_mask | __GFP_NOWARN,
+						 alloc_size);
+		else
+			vstart = (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
+							  order);
 		if (vstart)
 			break;
+
 		order--;
 		nslabs = SLABS_PER_PAGE << order;
 		retried = true;
@@ -594,21 +600,37 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	if (!vstart)
 		return -ENOMEM;
 
-	if (remap)
-		rc = remap(vstart, nslabs);
-	if (rc) {
-		free_pages((unsigned long)vstart, order);
+	if (io_tlb_default_mem.cc_shared)
+		alloc_size = cc_shared_alloc_size(vstart);
 
-		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
-		if (nslabs < IO_TLB_MIN_SLABS)
-			return rc;
-		retried = true;
-		goto retry;
+	nslabs = alloc_size >> IO_TLB_SHIFT;
+
+	if (remap) {
+		rc = remap(vstart, nslabs);
+		if (rc) {
+			if (io_tlb_default_mem.cc_shared)
+				free_cc_shared(vstart);
+			else
+				free_pages((unsigned long)vstart, order);
+			/*
+			 * order records the requested size; nslabs
+			 * includes allocation rounding. Halve the request
+			 * so retries reach IO_TLB_MIN_SLABS. Halving
+			 * nslabs could repeat the same request
+			 * indefinitely.
+			 */
+			nslabs = ALIGN((SLABS_PER_PAGE << order) >> 1, IO_TLB_SEGSIZE);
+			if (nslabs <= IO_TLB_MIN_SLABS)
+				return rc;
+
+			retried = true;
+			goto retry;
+		}
 	}
 
 	if (retried) {
 		pr_warn("only able to allocate %ld MB\n",
-			(PAGE_SIZE << order) >> 20);
+			(nslabs << IO_TLB_SHIFT) >> 20);
 	}
 
 	rc = -ENOMEM;
@@ -625,15 +647,6 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	if (!mem->slots)
 		goto error_slots;
 
-	if (io_tlb_default_mem.cc_shared) {
-		rc = set_memory_decrypted((unsigned long)vstart,
-					  (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
-		if (rc) {
-			leak_pages = true;
-			goto error_decrypt;
-		}
-	}
-
 	swiotlb_init_io_tlb_pool(mem, virt_to_phys(vstart), vstart, nslabs, true,
 				 nareas);
 	add_mem_pool(&io_tlb_default_mem, mem);
@@ -641,12 +654,12 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	swiotlb_print_info();
 	return 0;
 
-error_decrypt:
-	free_pages((unsigned long)mem->slots, slot_order);
 error_slots:
 	free_pages((unsigned long)mem->areas, area_order);
 error_area:
-	if (!leak_pages)
+	if (io_tlb_default_mem.cc_shared)
+		free_cc_shared(vstart);
+	else
 		free_pages((unsigned long)vstart, order);
 	return rc;
 }
@@ -654,7 +667,6 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 void __init swiotlb_exit(void)
 {
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
-	bool leak_pages = false;
 	unsigned long tbl_vaddr;
 	size_t tbl_size, slots_size;
 	unsigned int area_order;
@@ -681,19 +693,22 @@ void __init swiotlb_exit(void)
 	tbl_size = PAGE_ALIGN(mem->end - mem->start);
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
-	if (io_tlb_default_mem.cc_shared) {
-		if (set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
-			leak_pages = true;
-	}
-
 	if (mem->late_alloc) {
 		area_order = get_order(array_size(sizeof(*mem->areas),
 			mem->nareas));
 		free_pages((unsigned long)mem->areas, area_order);
-		if (!leak_pages)
+		if (io_tlb_default_mem.cc_shared)
+			free_cc_shared((void *)tbl_vaddr);
+		else
 			free_pages(tbl_vaddr, get_order(tbl_size));
 		free_pages((unsigned long)mem->slots, get_order(slots_size));
 	} else {
+		bool leak_pages = false;
+
+		if (io_tlb_default_mem.cc_shared &&
+		    set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
+			leak_pages = true;
+
 		memblock_free(mem->areas,
 			array_size(sizeof(*mem->areas), mem->nareas));
 		if (!leak_pages)
-- 
2.43.0

