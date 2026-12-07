Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FDE606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaybzMs5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C65A10F378;
	Mon,  7 Dec 2026 13:13:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D434A10E698
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:13:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 56A9D6205B;
 Mon,  7 Dec 2026 13:13:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F241F00936;
 Mon,  7 Dec 2026 13:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796649226;
 bh=xlFga9anJ0Q7Qi5ahjulhTdcmuNb7sUxQaqyoREpaeI=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=ZaybzMs51fluwtkNFDDDXe9KcZRwtoeR9arNd2ZADWkEQnom70StcYJr6i7z8aEVO
 8bSlOgRX7cs6anv36/wnreuyE2WALWDshhb+xNGNB9S+fpiPEIetxUNVNRVVwg/Yim
 KxDGO5uxNFmR76BOVNNJadExhFMUTxRQ4u4irp0FvOoDzReAB6L35/ebuDQbuLIblX
 QsJj/axl61p21ipj0yvTAxitmj0U1ua6XyKOHzxUsB4/1dTau2pO/6mgs1ztTNDQcr
 5lzwWTCpAhrA+vZ265QourpH4i95OQ6zghlOwBkT3nCZC9/SEjm+6fm8/jOJrz2my0
 NPQipbql8/BGg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Marek Szyprowski <m.szyprowski@samsung.com>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
 linux-media@vger.kernel.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
In-Reply-To: <20261203153644.GA1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
Date: Mon, 07 Dec 2026 18:43:29 +0530
Message-ID: <yq5aa4mhterq.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jason Gunthorpe <jgg@ziepe.ca> writes:

> On Thu, Dec 03, 2026 at 02:13:21PM +0100, Marek Szyprowski wrote:
>> On 02.12.2026 10:54, Aneesh Kumar K.V (Arm) wrote:
>> > Confidential-computing shared DMA allocations require CMA backing memo=
ry
>> > to be aligned to the architecture shared-memory granule. Passing expli=
cit
>> > alignment orders through the DMA allocation stack exposes this derived
>> > constraint to callers and requires separate preferred and mandatory va=
lues.
>> >
>> > The DMA core already records whether an allocation needs shared backin=
g in
>> > __DMA_ATTR_ALLOC_CC_SHARED. Pass allocation attributes to the DMA-cont=
iguous
>> > entry points and derive the mandatory alignment there before calling C=
MA.
>> > Preserve the existing alignment clamping for ordinary allocations, whi=
le
>> > rejecting shared allocations whose granule exceeds CONFIG_CMA_ALIGNMEN=
T so
>> > callers can fall back to the page allocator.
>>=20
>> Do we really need to pass the information about required alignment to ev=
ery
>> low-level allocator? I think that all low-level allocator obey the commo=
n rule
>> that the buffer is aligned to the nearest power-of-2 larger/equal to the
>> requested size.
>
> The CMA API is a little weird and doesn't do that..
>
> dma_alloc_from_contiguous() is probably the wrong API for the users,
> all of them are doing like this:
>
> 			page =3D dma_alloc_from_contiguous(NULL, 1 << order,
> 							 order,
> 							 false);
>
> Which effectively makes everything aligned to the size in the first
> place.=20
>
> I don't really understand why we have both
>
> static inline struct page *dma_alloc_contiguous(struct device *dev, size_=
t size,
> 		gfp_t gfp, unsigned long attrs)
>
> And
>
> static inline struct page *dma_alloc_from_contiguous(struct device *dev,
> 		size_t count, unsigned int order, unsigned long attrs,
> 		bool no_warn)
>
> Can't the atomic pool just use dma_alloc_contiguous with a size
> instead of the other API?
>
> I say this because:
>
>> IMHO it would be much easier to ensure that the caller simply aligns the
>> requested buffer size=C2=A0to the shared-memory granule size?
>
> The overal design of this series is to hide the set_memory_decrypted()
> inside the allocators.
>
> So, IMHO, it is a mistake that cma_alloc() or related isn't calling
> the set_memory_decrypted, and all the remaing calls to
> cc_make_shared() look misplaced to me because they are not immediately
> linked to a low level allocator.
>
> dma_alloc_contiguous() has attrs in this series, and it can be updated
> to call shared versions of both the plain and CMA allocators and just
> return already shared memory directly.
>
> This would eliminate the rest of the open coding of cc_make_shared(),
> I think.
>
> With another little fix to allow the NULL dev we can just use it in
> the atomic pools directly. For example a little helper like this:
>
> static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_poo=
l,
> 					     unsigned int order, gfp_t gfp)
> {
> 	unsigned long attrs =3D dma_pool->cc_shared ? __DMA_ATTR_ALLOC_CC_SHARED=
 : 0;
> 	struct page *page;
> 	void *addr;
>
> 	if (cma_in_zone(gfp)) {
> 		page =3D dma_alloc_contiguous(NULL, PAGE_SIZE << order, gfp, attrs);
> 		if (page)
> 			return page;
> 	}
>
> 	if (dma_pool->cc_shared) {
> 		addr =3D alloc_cc_shared(gfp | __GFP_NOWARN, PAGE_SIZE << order);
> 		return addr ? virt_to_page(addr) : NULL;
> 	}
>
> 	return alloc_pages(gfp | __GFP_NOWARN, order);
> }
>
> Shows how it would be organized.
>
> This helper is quite close to what __dma_direct_alloc_pages() does, so
> perhaps there is some room for further sharing in this twisty maze of
> allocator paths we have :\

I can make that switch for the atomic pools. Backing memory successfully
added to a pool is never released, so we only need to remember whether
it came from CMA or alloc_cc_shared() locally, for pool expansion failure
cleanup.

For dma_direct_alloc(), the allocations are freed later. On release, CMA
backing needs its size rounded to the sharing granule, restored to
private state, and released to CMA. Buddy backing from alloc_cc_shared()
needs free_cc_shared(), which restores and releases the entire
allocation.

Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
rounds to the sharing granule, while alloc_cc_shared() rounds further to
a power-of-two number of pages for the compound allocation.

To use the same size when making either allocation private, we would
also need to round CMA allocations to that power-of-two size. Otherwise,
we still need to distinguish CMA from buddy backing before freeing it.

I guess we can limit this conversion to the atomic pools for now and
avoid all the complexity?

-aneesh
