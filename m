Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619F8606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jthAPHOB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9476112477;
	Wed, 16 Dec 2026 07:35:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8186F112477
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:35:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6741A42D9D;
 Wed, 16 Dec 2026 07:35:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3157D1F00936;
 Wed, 16 Dec 2026 07:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797406553;
 bh=ntKXHdzgINh4BGig0FkiJmrCOZ5FBfY0ag3MD1D+JwU=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=jthAPHOB/EEaMX4R84ygxDHedAEjKrjfKLwddr7Nl0dBovAYwTu0FrP4Hu4oHhVkA
 jQH53DSnHdMD/twhy9c3mJUOO8ar7Sd79S5sxMv3qOzHMKyPwEfzdNbS9lQKFJyTL3
 x/CJdZOjrB7EBNrxtN7HXShkwPEz++YfJZnuCqCn2QOetEptNByUeqlXN9TY5pm+LE
 N+AvR/UZOFbgSYAO6MVKs0M78H+es9RO0B0PFhOnFHsseK+DuA8lLGgfiMcepfnM7I
 VDoHJfQlzwN5KpoDVq7huCQyQui5xMqGDDmZwNxvKIsvkH8TrMAJRu4sNvioi8EY2U
 lWk0Z2prVFtow==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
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
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org,
 kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity
 allocatable
In-Reply-To: <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
Date: Wed, 16 Dec 2026 13:05:35 +0530
Message-ID: <yq5ah5gdk794.fsf@kernel.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 117 lines skipped ... ] 

>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>   		swiotlb_adjust_nareas(num_possible_cpus());
>>   
>>   	nslabs = default_nslabs;
>> -	nareas = limit_nareas(default_nareas, nslabs);
>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>> +					     remap)) == NULL) {
>>   		if (nslabs <= IO_TLB_MIN_SLABS)
>>   			return;
>>   		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>
>
> The loop is trying to allocate 2 times fewer memory on every iteration
> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
> the requested memory for nslabs is smaller than
> cc_shared_granule_size()). Hardly possible in the real life I suppose
> (although I am considering making cc_shared_granule_size() return 2MB
> on AMD) but confusing, do I miss something?
>


No, you are correct. Once the request becomes smaller than the sharing
granule, reducing it further does not necessarily reduce the backing
allocation.

In the series, rounding to cc_shared_granule_size() is internal to the
allocation APIs. Callers retain their requested sizes and existing
fallback policies. After a successful allocation, callers that can use
the additional capacity obtain the actual size with
cc_shared_alloc_size().

The dma-buf system heap is the other example. alloc_largest_available()
tries the existing candidate orders even when rounding produces the same
backing size. Those attempts are still useful because the final fallback
allows reclaim and does not set __GFP_NORETRY.

Other examples are atomic_pool_expand(), which reduces the requested
order, and the SWIOTLB allocation loops, which retain their
IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
the requested order rather than the rounded allocation size.

So these loops still make progress through their requested sizes or
allocation policies. However, as you point out, some attempts can
request the same backing size after rounding.

-aneesh
