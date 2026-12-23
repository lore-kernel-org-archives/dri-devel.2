Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189AE606A337
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSdmrv4k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6314C10E4B6;
	Wed, 23 Dec 2026 10:30:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1B8B10E4B6
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:30:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E27B417B3;
 Wed, 23 Dec 2026 10:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2901F000DA;
 Wed, 23 Dec 2026 10:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798021807;
 bh=C7y/zd1aNBjIZGRDn/E6DvuELCr18stT9+fKStqHTuc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=WSdmrv4kqWvY5NB7ws4GouTZ7+Opvjrhw3xSPin6WWbnco9EB6zUHEH08a/qxhOBk
 jmrcK92x2DVZv7BhenA1kKZllnzYELwvczubP9jS7u/0HFk2Kr4cymXIAcp2wxC6u8
 +GgdLRYWqKz2Q+fvUgPYK5B63WnZVrTPPlMCsd2uROLufrExE8TR54gTfPzgZTqEs5
 xjxu/PetgTNR5M98Ci23DMFh6tv9xrmXVzEPEamubBSL1Jre63TGxPJtBCgXUzQ4P4
 Kyj2HO7nTAQ+L0V2/UbUY4AQcwBYVxrW3qN1k4y6sRbxHGapSjX18ARwqbMAxV83tW
 mzFWbPgM/jSCQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
 dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
 media-ci@linuxtv.org
Subject: Re: [PATCH v12 29/37] swiotlb: Use the shared allocator for dynamic
 pools
In-Reply-To: <sashiko-outbox-274555@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-30-aneesh.kumar@kernel.org>
 <sashiko-outbox-274555@kernel.org>
Date: Wed, 23 Dec 2026 15:59:53 +0530
Message-ID: <yq5awlp0jnmm.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

 [ ... 89 lines skipped ... ] 

>> @@ -865,7 +883,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
>>  
>>  	tlb_size = nslabs << IO_TLB_SHIFT;
>>  	while (!(tlb = swiotlb_alloc_tlb(dev, mem, tlb_size,
>> -					 phys_limit, gfp, &tlb_vaddr))) {
>> +					 phys_limit, gfp, &tlb_vaddr, &tlb_size))) {
>>  		if (nslabs <= minslabs)
>>  			goto error_tlb;
>>  		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>> @@ -873,6 +891,8 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
>>  		tlb_size = nslabs << IO_TLB_SHIFT;
>>  	}
>>  
>> +	nslabs = tlb_size >> IO_TLB_SHIFT;
>
> [Severity: Medium]
> Can expanding nslabs to the full allocation size cause mem->total_used to
> underflow when a transient pool is unmapped?
>
> For non-cc_shared transient pools requested by swiotlb_find_slots(),
> alloc_dma_pages() rounds *alloc_size up to PAGE_SIZE << order, making
> pool->nslabs larger than nr_slots(alloc_size) whenever the bounce buffer is
> not a power-of-two multiple of PAGE_SIZE (for example, a 2 KiB mapping on
> 4 KiB pages yields pool->nslabs of 2 instead of 1).
>
> swiotlb_search_pool_area() only adds the requested nslots to
> mem->total_used via inc_used_and_hiwater(), and the extra slabs in a
> transient pool are never allocated.  On unmap, swiotlb_del_transient()
> calls dec_used(dev->dma_io_tlb_mem, pool->nslabs), subtracting the inflated
> pool->nslabs.
>
> Once mem->total_used drops below zero, inc_used_and_hiwater_real() assigns
> the negative count to unsigned long new_used, wrapping near ULONG_MAX and
> permanently corrupting mem->used_hiwater and io_tlb_used in debugfs.
> Keeping the requested nslabs for transient pools, or decrementing by
> pool->areas[0].used in swiotlb_del_transient(), would avoid the underflow.
>

Updated as 

modified    kernel/dma/swiotlb.c
@@ -1778,7 +1778,8 @@ static bool swiotlb_del_transient(struct device *dev, phys_addr_t tlb_addr,
 	if (!pool->transient)
 		return false;
 
-	dec_used(dev->dma_io_tlb_mem, pool->nslabs);
+	/* A transient pool has only one area. */
+	dec_used(dev->dma_io_tlb_mem, pool->areas[0].used);
 	swiotlb_del_pool(dev, pool);
 	dec_transient_used(dev->dma_io_tlb_mem, pool->nslabs);
 	return true;

