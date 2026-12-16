Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77605606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHEvGkP/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0AF810FC5E;
	Wed, 16 Dec 2026 05:45:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A03410F652
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3027941217;
 Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E761F01568;
 Wed, 16 Dec 2026 05:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399888;
 bh=KFp9/czl0uVMLWy1UWeQDU+4aDKReNBXez3TSiFnFNU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=LHEvGkP/sSYSOJW+nxwGwlz1XJL1oqKlBKbWulJnghu7fPP0cY5xDOJUbv3KV/Bwy
 MSMX/X6asET/syRAtB124KdVEou7AKMUBydH1+UTU2dPTBMkWOV54B9S8Vcszy1zdI
 NFnve9zvlQwhXO3/kcTCYEvoloheAky576jVnzVkKQ5gqRdBA3Dns4Y96Acq/GWx09
 Ds3ODBcF8GjF8rHebXFjSkbX2clzJsetyJVeeuyaQHauk37XD8RwIXB6N0cSellew4
 Rec9C+12Uv2pTToB2FOeuJ4A/lAKhtNObDlQlG4luW2kQdWSvCrE03nQJAd1Pd4nQG
 26YBPReutzuHQ==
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
Subject: [PATCH v12 26/37] dma-direct: Add __dma_direct_free_pages()
Date: Wed, 16 Dec 2026 11:07:56 +0530
Message-ID: <20261216053807.127524-27-aneesh.kumar@kernel.org>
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

Introduce __dma_direct_free_pages() to centralize freeing pages returned
by __dma_direct_alloc_pages().

This prepares for a follow-up patch that selects the release path based
on the allocation source and whether the memory is shared. No functional
change.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/direct.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index b892592ee831..16c3144004ad 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -114,6 +114,13 @@ static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
 	return page;
 }
 
+/* Backing can come from CMA or the exact-size buddy fallback. */
+static void __dma_direct_free_pages(struct device *dev, struct page *page,
+		size_t size, unsigned long attrs)
+{
+	dma_free_contiguous(dev, page, size, attrs);
+}
+
 static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 		gfp_t gfp, bool allow_highmem)
 {
@@ -131,7 +138,7 @@ static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 		    (allow_highmem || !PageHighMem(page)))
 			return page;
 
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 	}
 
 	while ((va = alloc_pages_exact_nid(node, size, gfp)) &&
@@ -369,7 +376,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		goto out_leak_pages;
 
 	if (!swiotlb_free(dev, page, size))
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 	return NULL;
 out_leak_pages:
 	return NULL;
@@ -395,7 +402,7 @@ void dma_direct_free(struct device *dev, size_t size,
 
 	if (dma_direct_use_no_mapping(dev, attrs)) {
 		/* cpu_addr is a struct page cookie, not a kernel address */
-		dma_free_contiguous(dev, cpu_addr, size, 0);
+		__dma_direct_free_pages(dev, cpu_addr, size, 0);
 		return;
 	}
 
@@ -444,8 +451,8 @@ void dma_direct_free(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, dma_direct_to_page(dev, dma_addr),
-				    size, 0);
+		__dma_direct_free_pages(dev, dma_direct_to_page(dev, dma_addr),
+					size, 0);
 }
 
 struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
@@ -524,7 +531,7 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 }
 
 #if defined(CONFIG_ARCH_HAS_SYNC_DMA_FOR_DEVICE) || \
-- 
2.43.0

