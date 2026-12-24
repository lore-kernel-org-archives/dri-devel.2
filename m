Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE12606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsaWfFcg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4081B10E62A;
	Thu, 24 Dec 2026 08:39:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C4C610E62A
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:39:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5122D40B8B;
 Thu, 24 Dec 2026 08:39:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4881F000D9;
 Thu, 24 Dec 2026 08:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798101547;
 bh=kgkf5YMfM1as9R1fRiS+3a4JtuuBI00TDJbI8jjmE0s=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=QsaWfFcgYcl5y8187nZUkiVg3t0YM8nen6yPQ5vK9L3LLCeee20Gj5IAXbNCZdtmH
 dSWAb898vAKa1+2oWKpb0aUZjt4PKNH3uf5cUqjvO1dlT/rPlbUtxKZC2tG39aQ29c
 +PjowSNePfILCIR8GYO7+I+Evf8pJv4pDXo5c20jQ2R+BH1grL1G7ZZiIPn6G67nkD
 /SupwUr0k+8QdV9YTrzjoQQ+BsDYXDCueYjTQ31unFSAxGFPLPq7lpjgOxQhsyqOIb
 i8rNgqfvlypMbScaUS1Ysc7RgIn4EUZk2HAc15/+1YO1Umc1b8bc7Yig0UAsa71t5+
 vUHbMT0NJv0wA==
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
In-Reply-To: <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
 <yq5ah5gdk794.fsf@kernel.org>
 <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com>
Date: Thu, 24 Dec 2026 14:08:52 +0530
Message-ID: <yq5ah5g33wf7.fsf@kernel.org>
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

Alexey Kardashevskiy <aik@amd.com> writes:

> On 16/12/26 18:35, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>> 
>>   [ ... 117 lines skipped ... ]
>> 
>>>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>>>    		swiotlb_adjust_nareas(num_possible_cpus());
>>>>    
>>>>    	nslabs = default_nslabs;
>>>> -	nareas = limit_nareas(default_nareas, nslabs);
>>>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>>>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>>>> +					     remap)) == NULL) {
>>>>    		if (nslabs <= IO_TLB_MIN_SLABS)
>>>>    			return;
>>>>    		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>>>
>>>
>>> The loop is trying to allocate 2 times fewer memory on every iteration
>>> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
>>> the requested memory for nslabs is smaller than
>>> cc_shared_granule_size()). Hardly possible in the real life I suppose
>>> (although I am considering making cc_shared_granule_size() return 2MB
>>> on AMD) but confusing, do I miss something?
>>>
>> 
>> 
>> No, you are correct. Once the request becomes smaller than the sharing
>> granule, reducing it further does not necessarily reduce the backing
>> allocation.
>> 
>> In the series, rounding to cc_shared_granule_size() is internal to the
>> allocation APIs. Callers retain their requested sizes and existing
>> fallback policies. After a successful allocation, callers that can use
>> the additional capacity obtain the actual size with
>> cc_shared_alloc_size().
>> 
>> The dma-buf system heap is the other example. alloc_largest_available()
>> tries the existing candidate orders even when rounding produces the same
>> backing size. Those attempts are still useful because the final fallback
>> allows reclaim and does not set __GFP_NORETRY.
>> 
>> Other examples are atomic_pool_expand(), which reduces the requested
>> order, and the SWIOTLB allocation loops, which retain their
>> IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
>> the requested order rather than the rounded allocation size.
>
>
> May be make IO_TLB_MIN_SLABS = max(IO_TLB_MIN_SLABS, cc_shared_granule_size()) ? thanks,
>

The intent, as mentioned in my earlier reply, is to keep rounding to
cc_shared_granule_size() inside the allocation APIs. Callers retain
their requested sizes and existing fallback policies. After a successful
allocation, callers that can use the additional capacity obtain the
actual size through cc_shared_alloc_size(). Allocating more than the
requested size is an implementation detail;

Using a granule-aware minimum would avoid some repeated attempts, as you
suggest. I would prefer to keep that as a separate optimization rather
than make callers depend on the rounding policy as part of this series.

-aneesh

