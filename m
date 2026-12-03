Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87D9606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=n7QvrhuB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1260E1129AE;
	Thu,  3 Dec 2026 15:36:53 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 767301129D9
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 15:36:47 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-386d1859e1cso964622eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 07:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796312207; x=1796917007; darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wLVI4hf5FgiHx4bzwLZ+buN63C9tMYWk3cL5reqjcXw=;
 b=n7QvrhuBf6ww7LYQXEaeCmhewHd9/tIUAVjcMLbRqu2VMxgyoMx21huQ0+4PnCrsZ/
 zPk31YicLaQK2y6NtNoYrrtyfxXXVlfqDavhDQJ8TQwKQqgC16nLCQBDG7muDki01YH9
 DTO6YE9wNqiAHiQxm+vQdE9SJj0yEiCGTrLRcXMIOoPKiB09NiSKVWVmOmeUjADJgiyf
 olJCO1Gd+5WQ7q59AYBsc+DmPt6R3sIzreoxY1mIzbi0iQ6FNonugLNj2h2Vc5yPbFSw
 Mitr8+scJEGXsNcAu7htm8UnSGalrCfxvhX+jyqVVb09axhazGsnsgHFQwuEj4C8wX9b
 z39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796312207; x=1796917007;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wLVI4hf5FgiHx4bzwLZ+buN63C9tMYWk3cL5reqjcXw=;
 b=E+xYyEa7AbpMpGOm3bQOyFnHNXejB/AClJ9JLnJU0actN/PdcUfoOwo6zNw8UHXExP
 37lT9OuuARntEzBUcuGDHauZIWmTRlvxSlatdvnxthiQoLStilpCW7nVerhrLj7aLTr6
 AcpWENhqtTFM/XuTqajWiZTPqfobrh8rUoAJoipMvG5Lnad7sR3tR7x/Z60jtm3VhYu2
 sAA1MHNSWBVcOCH/e94elwF7mLWgfHrnRYM9ObWY2RuT/AnXoTNRu60sHcgZRCzAnCpR
 BDEjZmFA5aZ1aK32JljFpsZlLRNVUxexMJsInaXzWzSW44ZqPiHyQLq44CwqJZoaSr9Y
 Inmw==
X-Forwarded-Encrypted: i=1;
 AL+hErGNwtootxTEaUcViUAHfFxuhTciyyqLqbwyw+WkPFDXUL1EPEEz1R+PRchFmurP3GMPxPflbgJkO/s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/AOEjG/NParY0fqafWCRxlxI6HJxxvuuZf6idfPJqL7NrLnKvL
 sDTJuvZ7aumJsStcrQAGLuvykafV1ReB63MA8/19kScSMr2KmIQTDLTmhx7v7U4YDK8=
X-Gm-Gg: AZFdTZeVbabQ4uOZNBI7/ZEUGz0iW+EXMbCjEMO2a0PWdNdN7Ar5uZsN2DI50cgJmaA
 cbr08d5fym/yi0QA61YnA3GPIH0u7KHTLNiYBz7ILL6HKPv3o7TORWV/lultJ3/ZqyVFW9Z1esy
 087ZLIkfm/V6QREa2Gubu0RNAp+yOiTAOEnWmbjMeADq4o6TH1TKFKWUMI1INUnhGvHsZ4sp5Mg
 wBE9SopllFyeM2IUatx2748ijwJbdBQArW5TGWwV4CjcbqpMfAIXudAjpi7ZYkNhoZiIaY0n89h
 9t6W2jpGGaGDYbOHGjd4bz8TnawSM0bWvBLX7jjuogi8Hzwi0mqdTAn11StuXE5YrdduiTerAs6
 fNetROPbIHx4pB3Zz/RtCmWb7ZnlEt+lUJOSdGTI1PgkQ5CsoAaatpvHgkdPtXsw/wOUFpEnCN/
 fXzZB17Lv3aZ7+MTw2oOLR8ytDQbQPbdHKyzuwncUrMSiAHX2RL+4GhcI+iK+mMKRuR6Cq1Dlmv
 Md5BlQtxlwljGAu+V4lA+akFoj3J9VE6d7fRf1HvFn2RyIJzYe2BT9w3WbWunAltV0cg8AYj8A7
 qRM=
X-Received: by 2002:a05:7301:4d02:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-38742cf7cfdmr2341854eec.5.1796312206401; 
 Thu, 03 Dec 2026 07:36:46 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385677c371esm130328725eec.23.2026.12.03.07.36.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:36:45 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xZ8rU-00000006lIB-2LN9;
 Thu, 03 Dec 2026 11:36:44 -0400
Date: Thu, 3 Dec 2026 11:36:44 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
 Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
 linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261203153644.GA1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:13:21PM +0100, Marek Szyprowski wrote:
> On 02.12.2026 10:54, Aneesh Kumar K.V (Arm) wrote:
> > Confidential-computing shared DMA allocations require CMA backing memory
> > to be aligned to the architecture shared-memory granule. Passing explicit
> > alignment orders through the DMA allocation stack exposes this derived
> > constraint to callers and requires separate preferred and mandatory values.
> >
> > The DMA core already records whether an allocation needs shared backing in
> > __DMA_ATTR_ALLOC_CC_SHARED. Pass allocation attributes to the DMA-contiguous
> > entry points and derive the mandatory alignment there before calling CMA.
> > Preserve the existing alignment clamping for ordinary allocations, while
> > rejecting shared allocations whose granule exceeds CONFIG_CMA_ALIGNMENT so
> > callers can fall back to the page allocator.
> 
> Do we really need to pass the information about required alignment to every
> low-level allocator? I think that all low-level allocator obey the common rule
> that the buffer is aligned to the nearest power-of-2 larger/equal to the
> requested size.

The CMA API is a little weird and doesn't do that..

dma_alloc_from_contiguous() is probably the wrong API for the users,
all of them are doing like this:

			page = dma_alloc_from_contiguous(NULL, 1 << order,
							 order,
							 false);

Which effectively makes everything aligned to the size in the first
place. 

I don't really understand why we have both

static inline struct page *dma_alloc_contiguous(struct device *dev, size_t size,
		gfp_t gfp, unsigned long attrs)

And

static inline struct page *dma_alloc_from_contiguous(struct device *dev,
		size_t count, unsigned int order, unsigned long attrs,
		bool no_warn)

Can't the atomic pool just use dma_alloc_contiguous with a size
instead of the other API?

I say this because:

> IMHO it would be much easier to ensure that the caller simply aligns the
> requested buffer size to the shared-memory granule size?

The overal design of this series is to hide the set_memory_decrypted()
inside the allocators.

So, IMHO, it is a mistake that cma_alloc() or related isn't calling
the set_memory_decrypted, and all the remaing calls to
cc_make_shared() look misplaced to me because they are not immediately
linked to a low level allocator.

dma_alloc_contiguous() has attrs in this series, and it can be updated
to call shared versions of both the plain and CMA allocators and just
return already shared memory directly.

This would eliminate the rest of the open coding of cc_make_shared(),
I think.

With another little fix to allow the NULL dev we can just use it in
the atomic pools directly. For example a little helper like this:

static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_pool,
					     unsigned int order, gfp_t gfp)
{
	unsigned long attrs = dma_pool->cc_shared ? __DMA_ATTR_ALLOC_CC_SHARED : 0;
	struct page *page;
	void *addr;

	if (cma_in_zone(gfp)) {
		page = dma_alloc_contiguous(NULL, PAGE_SIZE << order, gfp, attrs);
		if (page)
			return page;
	}

	if (dma_pool->cc_shared) {
		addr = alloc_cc_shared(gfp | __GFP_NOWARN, PAGE_SIZE << order);
		return addr ? virt_to_page(addr) : NULL;
	}

	return alloc_pages(gfp | __GFP_NOWARN, order);
}

Shows how it would be organized.

This helper is quite close to what __dma_direct_alloc_pages() does, so
perhaps there is some room for further sharing in this twisty maze of
allocator paths we have :\

Jason
