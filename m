Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D009606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn7ptamf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E772010E76E;
	Thu,  3 Dec 2026 14:57:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B249510E76E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:56:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD263629DB;
 Thu,  3 Dec 2026 14:56:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704B91F00896;
 Thu,  3 Dec 2026 14:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796309818;
 bh=7yKxDOec6lZ5eNsHBmNIccxzl1NLipeyxM3LTtisVjI=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=Tn7ptamfBM9UReVVX8bIbPvmIaiustHrVci4FMFQu9VmgPsB4A/G9lD5/Cs2QvSuV
 OdsX0RairNwAr8iN6wuWM9Mmve6QqwTdF2xSPt2w4NOowhgpgfoNKeF0S+kCQsyKNI
 fMspIarpbSXVCrzwfrDhG0xeHeni+ujj8wbzsMkXfWnBXbojAx1A5okX3TJVBgc/iX
 wDsZFhFZc/unYAI9Nrd28tFl5QxvCMSpz1dD81dn9+kere46uLb+je2WVQhQu0/mkn
 neI10U/YGP5tPUCgMNdR4nI79q4+29GdLFen/+24iycF65ueTMs9i7ZSRTDlv9u4DH
 3nGSpMmcXTLog==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Steven Price <steven.price@arm.com>,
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
In-Reply-To: <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
Date: Thu, 03 Dec 2026 20:26:42 +0530
Message-ID: <yq5acxri2z11.fsf@kernel.org>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marek Szyprowski <m.szyprowski@samsung.com> writes:

> On 02.12.2026 10:54, Aneesh Kumar K.V (Arm) wrote:
>> Confidential-computing shared DMA allocations require CMA backing memory
>> to be aligned to the architecture shared-memory granule. Passing explicit
>> alignment orders through the DMA allocation stack exposes this derived
>> constraint to callers and requires separate preferred and mandatory valu=
es.
>>
>> The DMA core already records whether an allocation needs shared backing =
in
>> __DMA_ATTR_ALLOC_CC_SHARED. Pass allocation attributes to the DMA-contig=
uous
>> entry points and derive the mandatory alignment there before calling CMA.
>> Preserve the existing alignment clamping for ordinary allocations, while
>> rejecting shared allocations whose granule exceeds CONFIG_CMA_ALIGNMENT =
so
>> callers can fall back to the page allocator.
>
> Do we really need to pass the information about required alignment to eve=
ry
> low-level allocator? I think that all low-level allocator obey the common=
 rule
> that the buffer is aligned to the nearest power-of-2 larger/equal to the
> requested size.
>
> IMHO it would be much easier to ensure that the caller simply aligns the
> requested buffer size=C2=A0to the shared-memory granule size?
>


We already round the size in paths such as dma_direct_alloc(), using
cc_shared_round_size() before passing the rounded size to
__dma_direct_alloc_pages() -> dma_alloc_contiguous().

	if (mark_mem_decrypt) {
		if (cc_shared_round_size(size, &shared_size))
			return NULL;
	}

	/* we always manually zero the memory once we are done */
	page =3D __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO,
					allow_highmem, attrs);


But dma_alloc_contiguous() caps the alignment at CONFIG_CMA_ALIGNMENT
(also documented in Kconfig). The rounded size alone cannot tell us the
required minimum alignment. We pass the DMA attribute so the CMA
allocation code can derive that minimum from the shared granule size and
check it against CONFIG_CMA_ALIGNMENT.

When the shared-memory granule's alignment order exceeds
CONFIG_CMA_ALIGNMENT, we need to skip CMA so that the caller can fall
back to the page allocator.

Rather than passing an explicit alignment value through the call chain,
I thought it was clearer to pass the DMA attribute and derive the
required alignment where we check the CMA limit.

-aneesh
