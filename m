Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F5C606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOaQjjx2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8001710F42D;
	Mon,  7 Dec 2026 15:58:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87A7010F448
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:58:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 76DC56022C;
 Mon,  7 Dec 2026 15:58:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395621F00936;
 Mon,  7 Dec 2026 15:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796659116;
 bh=7g3OxjcNhjD1vkQOWuHSioqXfXEOBWGHVtC4AhJ1pY8=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=QOaQjjx2KsBbTY2Mg0OvE6xJ5CWKPWCMqWsXP6udGfmSdrtyN+WbcMPq9dtDmEFOP
 Yredx/t0+GoahKOzG87kmSMc83BbfhKmqyWMrJ+dgNjdkyemY4hPJDEfT0ABe4vHcP
 NA5vi07JDu5PVj9rXINX7MSf6Xex+BswTx6U4oMOrPu+QWLEohr2w1vMJrBQg2BkxO
 gxH4xl/9QtNggcyr30tijYmhXmj5roBjMadfKo82lU/k6jQQ/fK0/Sg6d9GJGQOT5Z
 SUJGUQeUfxfHRfi66dvLdw/AWM0OtyRnaopcOcvQ9VuM+vQMlXFSuLncO+1bJiptYX
 IQOt+hmCc/tqA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca> <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
Date: Mon, 07 Dec 2026 21:28:19 +0530
Message-ID: <yq5a7bhlt750.fsf@kernel.org>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jason Gunthorpe <jgg@ziepe.ca> writes:

> On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
>> > This helper is quite close to what __dma_direct_alloc_pages() does, so
>> > perhaps there is some room for further sharing in this twisty maze of
>> > allocator paths we have :\
>> 
>> I can make that switch for the atomic pools. Backing memory successfully
>> added to a pool is never released, so we only need to remember whether
>> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
>> cleanup.
>> 
>> For dma_direct_alloc(), the allocations are freed later. On release, CMA
>> backing needs its size rounded to the sharing granule, restored to
>> private state, and released to CMA. Buddy backing from alloc_cc_shared()
>> needs free_cc_shared(), which restores and releases the entire
>> allocation.
>> 
>> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
>> rounds to the sharing granule, while alloc_cc_shared() rounds further to
>> a power-of-two number of pages for the compound allocation.
>
> Just like the normal allocator this should all be hidden inside CMA's
> API and not leak out.
>
> Since the CMA free takes a size it should also be able to compute the
> matching rounding that the alloc did.
>
>> To use the same size when making either allocation private, we would
>> also need to round CMA allocations to that power-of-two size. Otherwise,
>> we still need to distinguish CMA from buddy backing before freeing it.
>
> ? We already have dedicated free paths from CMA, you need just to
> trigger a CC free in all these case.
>

The current allocation path tries CMA:

	page = dma_alloc_contiguous(dev, size, gfp);

and falls back to:

	va = alloc_pages_exact_nid(node, size, gfp);

For shared memory, both use the same granule-rounded size. The free
path can therefore make the memory private before identifying the
backing:

	dma_set_encrypted(dev, lm_addr, size);

	if (cma_release(dev->cma_area, page, count))
		return;

	free_pages_exact(page_address(page), size);

If we replace the buddy fallback with alloc_cc_shared(), the shared
free path would conceptually become:

	cma = find_cma_area_for_page(dev, page);
	if (cma) {
		if (cc_shared_round_size(size, &size))
			return;

		if (cc_make_private(page_address(page), size))
			return;

		cma_release(cma, page, size >> PAGE_SHIFT);
	} else {
		free_cc_shared(page_address(page));
	}

Here, find_cma_area_for_page() determines whether the memory was
allocated from a CMA area, allowing us to compute the correct size for
cc_make_private() before calling cma_release().

The distinction I was trying to explain is that the current code
identifies CMA backing by trying cma_release() after making the memory
private. With the shared allocator, we need to identify the backing
before that transition: CMA uses the granule-rounded size, while
free_cc_shared() restores and frees the entire compound allocation.

-aneesh
