Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA0B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/RIZvjy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87CAA10FFF1;
	Wed, 16 Dec 2026 05:46:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B99710FFF1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:46:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5912960D03;
 Wed, 16 Dec 2026 05:46:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46AA81F00936;
 Wed, 16 Dec 2026 05:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399990;
 bh=MDXi2PFqqHA5LvwT+JWkRrmfELngks7bLJGJPOomrN4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=H/RIZvjy1fxzA1m2lXdmFP/++BAADgmI8t2WLdajYoOPwac37iUuEhImvEn8BAFb4
 nIVtX/SXc+HZD+ZgJPFuFG3gNgdUqjd2rrPfRyGj/6l40bnEVQX43UyE1KGS79QHrn
 gevY+aB0VW/kMyg8lFfFCWa/Se49OqgbwvPU8gjvW7fNt7dVSot5AoN60Gpgc1cTPa
 bE4dAcVeAix8C1ffn2Ep/a+ynbmm8k/PL2FqCG2VhrPS8KfuRTdBCKNclZ2Q5zDo1O
 RMahvS9vGpxdJ0mbaWVhOgmBPPFO1fbA70pfpcvV67n4QCZJGwRBWqsu3Bpl0mpN1L
 6XzrCPyh1W4Vw==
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
Subject: [PATCH v12 33/37] swiotlb: Avoid redundant clearing of shared pools
Date: Wed, 16 Dec 2026 11:08:03 +0530
Message-ID: <20261216053807.127524-34-aneesh.kumar@kernel.org>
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

The shared-memory transition helpers now return zero-filled memory. Pass
the shared state to swiotlb_init_io_tlb_pool() so shared pools do not
get cleared again. For early shared pools, defer clearing until the
private-to-shared transition, which happens before the pool is used.
Retain explicit clearing for pools that remain private.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 87902ae26a40..18ed9652aeb1 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -383,9 +383,9 @@ void __init swiotlb_update_mem_attributes(void)
 	}
 }
 
-static void swiotlb_init_io_tlb_pool(struct io_tlb_pool *mem, phys_addr_t start,
-		void *vaddr, unsigned long nslabs, bool late_alloc,
-		unsigned int nareas)
+static void swiotlb_init_io_tlb_pool(struct io_tlb_pool *mem,
+		phys_addr_t start, void *vaddr, unsigned long nslabs,
+		bool late_alloc, unsigned int nareas, bool cc_shared)
 {
 	unsigned long bytes = nslabs << IO_TLB_SHIFT, i;
 
@@ -410,7 +410,10 @@ static void swiotlb_init_io_tlb_pool(struct io_tlb_pool *mem, phys_addr_t start,
 		mem->slots[i].pad_slots = 0;
 	}
 
-	memset(vaddr, 0, bytes);
+	/* Shared pools are zeroed when transitioned to shared memory. */
+	if (!cc_shared)
+		memset(vaddr, 0, bytes);
+
 	mem->vaddr = vaddr;
 	return;
 }
@@ -526,7 +529,8 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 		return;
 	}
 
-	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas);
+	swiotlb_init_io_tlb_pool(mem, __pa(tlb), tlb, nslabs, false, nareas,
+				 cc_platform_has(CC_ATTR_MEM_ENCRYPT));
 	add_mem_pool(&io_tlb_default_mem, mem);
 
 	if (flags & SWIOTLB_VERBOSE)
@@ -648,7 +652,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 		goto error_slots;
 
 	swiotlb_init_io_tlb_pool(mem, virt_to_phys(vstart), vstart, nslabs, true,
-				 nareas);
+				 nareas, io_tlb_default_mem.cc_shared);
 	add_mem_pool(&io_tlb_default_mem, mem);
 
 	swiotlb_print_info();
@@ -915,7 +919,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 		goto error_slots;
 
 	swiotlb_init_io_tlb_pool(pool, page_to_phys(tlb), tlb_vaddr, nslabs,
-				 true, nareas);
+				 true, nareas, mem->cc_shared);
 	return pool;
 
 error_slots:
@@ -2111,7 +2115,7 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		}
 
 		swiotlb_init_io_tlb_pool(pool, rmem->base, phys_to_virt(rmem->base),
-					 nslabs, false, nareas);
+					 nslabs, false, nareas, mem->cc_shared);
 		mem->force_bounce = true;
 		mem->for_alloc = true;
 #ifdef CONFIG_SWIOTLB_DYNAMIC
-- 
2.43.0

