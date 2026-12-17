Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8E6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8iR1TVp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3964E10FFBE;
	Thu, 17 Dec 2026 05:49:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0CC310FCE5
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:48:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23E8161FA6;
 Thu, 17 Dec 2026 05:48:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265E91F01565;
 Thu, 17 Dec 2026 05:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486490;
 bh=JKPvnRUQzBNaEcwxYgm8eYDR83qMMhi68bTIrVh6mLk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=M8iR1TVp5Xyv4h8tjjDg76pWv+syeNg+2rOD2f6qmG8cj/FyOVOEPfyyc5vXoZ0Ht
 LTwEtQ0j7qv3ozpCnbfbnZ1rHquPZWNc0EJa1fxXkxLRPcK8h8hWmnJVeO8R5JZldy
 kGHRnxIm8d3G1ZwwhA3ahmlmFaDGdJsP249S3NkzQSAtXfj1p47DyIHfro39TfLPDt
 QCREG0lWe/u6Xc3BAaRu5vbDHs+QZiQk3kKmsr5UJJOfWcLcZQc6cieIffccZ/7Dfj
 9ZOXie5oGuMRPLStScBPVaWdJpx9ofgk6iWVSOobHjHcJ+bsMWRLgZvvhMJ/mV9Fao
 yKueDc3iJYMyg==
Message-ID: <sashiko-outbox-274556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 30/37] swiotlb: Use the shared allocator for the
 late default pool
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, 
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>,
 "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>,
 "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Heiko Carstens" <hca@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>,
 "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>,
 x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-31-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-31-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:48:08 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] swiotlb: retry loop in swiotlb_init_late() leaks blocks on
  share failure
--

commit 0a82150e60518d7c866e9dd8f839ff32f8bbb44e
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

swiotlb: Use the shared allocator for the late default pool

This commit switches late default SWIOTLB pool allocation and teardown
for shared pools to alloc_cc_shared() and free_cc_shared(), and bases
retry halving on the requested order rather than the rounded slab count.

> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 14c5ecfad1dc2..c9468bbcb40be 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c

[ ... ]

> @@ -582,10 +582,16 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
>  	nslabs =3D SLABS_PER_PAGE << order;
> =20
>  	while ((SLABS_PER_PAGE << order) > IO_TLB_MIN_SLABS) {
> -		vstart =3D (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
> -						  order);
> +		alloc_size =3D PAGE_SIZE << order;
> +		if (io_tlb_default_mem.cc_shared)
> +			vstart =3D alloc_cc_shared(gfp_mask | __GFP_NOWARN,
> +						 alloc_size);
> +		else
> +			vstart =3D (void *)__get_free_pages(gfp_mask | __GFP_NOWARN,
> +							  order);
>  		if (vstart)
>  			break;
> +
>  		order--;
>  		nslabs =3D SLABS_PER_PAGE << order;
>  		retried =3D true;
> @@ -594,21 +600,37 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
>  	if (!vstart)
>  		return -ENOMEM;
> =20
> -	if (remap)
> -		rc =3D remap(vstart, nslabs);
> -	if (rc) {
> -		free_pages((unsigned long)vstart, order);
> +	if (io_tlb_default_mem.cc_shared)
> +		alloc_size =3D cc_shared_alloc_size(vstart);
> =20
> -		nslabs =3D ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
> -		if (nslabs < IO_TLB_MIN_SLABS)
> -			return rc;
> -		retried =3D true;
> -		goto retry;
> +	nslabs =3D alloc_size >> IO_TLB_SHIFT;
> +
> +	if (remap) {
> +		rc =3D remap(vstart, nslabs);
> +		if (rc) {
> +			if (io_tlb_default_mem.cc_shared)
> +				free_cc_shared(vstart);
> +			else
> +				free_pages((unsigned long)vstart, order);
> +			/*
> +			 * order records the requested size; nslabs
> +			 * includes allocation rounding. Halve the request
> +			 * so retries reach IO_TLB_MIN_SLABS. Halving
> +			 * nslabs could repeat the same request
> +			 * indefinitely.
> +			 */
> +			nslabs =3D ALIGN((SLABS_PER_PAGE << order) >> 1, IO_TLB_SEGSIZE);
> +			if (nslabs <=3D IO_TLB_MIN_SLABS)
> +				return rc;
> +
> +			retried =3D true;
> +			goto retry;
> +		}
>  	}

[Severity: Medium]
Can this retry loop leak multiple blocks of physical memory when
cc_make_shared() fails?

alloc_cc_shared_node() returns NULL both on page allocation failure and
when cc_make_shared() fails after permanently leaking the block.  Because
swiotlb_init_late() cannot distinguish the two, a persistent transition
failure (for example via xen_mm_init()) leaks a block on every iteration.

Previously set_memory_decrypted() ran once outside the loop, leaking at
most one allocation and returning its error code rather than -ENOMEM.

Also, when cc_shared_granule_size() exceeds alloc_size, neither retry
loop stops at the sharing granule.  cc_shared_round_size() then rounds
each smaller request back up, repeating identical granule-sized
allocations and transitions down to IO_TLB_MIN_SLABS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D30
