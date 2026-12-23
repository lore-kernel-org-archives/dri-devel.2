Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17DE606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOCA77Vs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 245FF10E355;
	Wed, 23 Dec 2026 10:16:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D287110E355
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 10:16:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B22E4220D;
 Wed, 23 Dec 2026 10:16:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 179DF1F000D9;
 Wed, 23 Dec 2026 10:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798020969;
 bh=0XsB/UPfXH7cH0QCxqYAI5X0XJox5pQ/lBasemNDqas=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=lOCA77Vs8CsNZx9ZHq1JD82rUKiEf5cnPZOuWe9w1etVDVWA6MReGtcWBtYUve5Wd
 RnwEa8DByt4znQk2Yg3siW/nOdAwv6FNYwBQ2mjAXxYlOZubS6yxCykGJuwRD0nTcV
 sBMWShV8R/OpJ7LWn7GbimzNzUzM+W7Smk0xS0FGd4RR5D9H+GuWFXzV2wZAH/X5UA
 7G/ZhvHDUi0DwFStakJKFKh/He1T7HFnbXZ/cL6fgK2m9CDe8IAQU6FvVZelOsjYQz
 DjP6QQsG2YQLTcYGApMOrDGYlP6MxKw9HTujLAU2LwXmIcxddOEueiV1lWcK4aeL5l
 r0eThy9KjkeFQ==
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
Subject: Re: [PATCH v12 14/37] drivers: hv: Allocate shared VMBus chunks
 with alloc_cc_shared_node
In-Reply-To: <sashiko-outbox-274540@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-15-aneesh.kumar@kernel.org>
 <sashiko-outbox-274540@kernel.org>
Date: Wed, 23 Dec 2026 15:45:55 +0530
Message-ID: <yq5a33rol2uc.fsf@kernel.org>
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

 [ ... 80 lines skipped ... ] 

>
>> +		page = virt_to_page(chunk);
>>  		chunks[chunk_cnt++] = page;
>>  
>>  		for (i = 0; i < (1U << order); i++)
>
> [Severity: Medium]
> Does vmbus_alloc_buffer() handle cc_shared_granule_size() larger than
> PAGE_SIZE properly?
>
> alloc_cc_shared_node() rounds len up to cc_shared_granule_size(), so its
> minimum order is granule_order = get_order(cc_shared_granule_size()).  If
> fragmentation drops order to 0, __GFP_NORETRY | __GFP_NOWARN is cleared on
> a multi-page granule and order stays latched at 0 for all remaining pages.
>
> Each remaining page then allocates, zeroes, and transitions a full granule
> just to map one page (16x memory and transition amplification on a 64 KiB
> granule for a netvsc receive buffer), and the inflated chunk_cnt multiplies
> free_cc_shared() transitions on teardown as well.
>
> Even without fragmentation, non-granule-aligned tails like the 255-page
> netvsc transmit buffer split across every set bit in remaining and allocate
> a separate granule for each piece.  During fallback, decrementing order from
> granule_order - 1 to 1 also repeats the same rounded-up allocation.
>
> Flooring the minimum order at granule_order (dropping __GFP_NORETRY |
> __GFP_NOWARN there) and consuming min(remaining,
> cc_shared_alloc_size(chunk) >> PAGE_SHIFT) pages per chunk would fix this.
>

How about the change below? It uses the actual allocation size without
requiring VMBus to know the CoCo sharing granule. The allocator sets
__GFP_COMP internally, so page_size() reports the full chunk capacity.

I have also updated alloc_cc_shared_node() to return ERR_PTR(ret) on
transition failure, while retaining NULL for allocation failure. The
loop now aborts on IS_ERR(chunk) instead of falling back to a smaller
order after a transition failure.


modified    drivers/hv/channel.c
@@ -696,6 +696,7 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 		goto err;
 
 	while (remaining) {
+		unsigned long nr_chunk_pages;
 		struct page *page;
 		void *chunk;
 		gfp_t gfp;
@@ -725,10 +726,11 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channel,
 		page = virt_to_page(chunk);
 		chunks[chunk_cnt++] = page;
 
-		for (i = 0; i < (1U << order); i++)
+		nr_chunk_pages = min(remaining, page_size(page) >> PAGE_SHIFT);
+		for (i = 0; i < nr_chunk_pages; i++)
 			pages[page_idx++] = page + i;
 
-		remaining -= 1U << order;
+		remaining -= nr_chunk_pages;
 	}
 
 	addr = vmap(pages, nr_pages, VM_MAP, pgprot_decrypted(PAGE_KERNEL));

