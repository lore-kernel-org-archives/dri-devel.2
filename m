Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745C3606A321
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvGzpg+V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C59EB10ED7C;
	Thu, 24 Dec 2026 10:00:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2111610ED7C
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:00:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD02943FCC;
 Thu, 24 Dec 2026 10:00:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45DF1F000D9;
 Thu, 24 Dec 2026 10:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798106435;
 bh=8fyOEZ9teaDOqxGKgNrqLadvyE5gE7741Jht0aTiCXU=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=YvGzpg+VH4WTRRoOtCNlsQY0inpzGeBnPDahYifvtAGEDhD/pNU4vu1YO5syuyYOX
 Sg3Rda2iEpO3VvzDgZNS7PRq+F8wqv7/9s2PJRCnNunMtWum0iM4XEfT5yVam8Z6KN
 CkduP+KJcvenZ/CsKbQf1TmSEl/nJw4n6BIPNL52jxpwsOfBjf5aqiwgx3nqcK6SkK
 00UdcrFlB8g3iisVaYvAeZlFiZ/zq50fJlRgFeN1YR02WcveN/ItjrozEtE3ZJxvHo
 +u45WViZQAzfj3ccD7KTYN0K1ADtNkvg8wsr+wytko7cMQIB4YlcY10+vEqhdXmvbS
 SWvJiaaAR5rqg==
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
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <b02e82b2-24aa-42a4-8491-a35e7975b115@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
 <yq5a1p7gjsga.fsf@kernel.org>
 <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
 <yq5ajykz3wzg.fsf@kernel.org>
 <b02e82b2-24aa-42a4-8491-a35e7975b115@amd.com>
Date: Thu, 24 Dec 2026 15:30:21 +0530
Message-ID: <yq5abj6b3sne.fsf@kernel.org>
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

> On 24/12/26 19:26, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>
>>>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>>>
>>>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>>>
>>>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>>>>
>>>>    [ ... 141 lines skipped ... ]
>>>>
>>>>>
>>>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>>>> enforcing it right away would be easier to follow.
>>>>>
>>>>
>>>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>>>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>>>> follow that field rather than assume that every SWIOTLB allocation is
>>>> shared.
>>>
>>> sure but returning modified attrs from an allocator is just weird imho
>>> - the caller asked one thing and got something else. thanks,
>>>
>> 
>> Another option is to reject allocations from a decrypted swiotlb pool
>> when the device's allocation request requires private memory, instead of
>> changing the requested attributes to match the pool.
>> 
>> The pool's cc_shared state would then have to match the allocation
>> request; otherwise, the allocation would fail. We do this already.
>> 
>> struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
>> ...
>> 	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
>> 		return NULL;
>
> That's worse. I am doing only semi-legit thing:
>
> ===
> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index 53119065ab630..fb1898cdd9c12 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
> @@ -506,6 +506,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>                  return;
>
>          io_tlb_default_mem.force_bounce = swiotlb_force_bounce;
> +       io_tlb_default_mem.for_alloc = true;
> ===
>
> it is not so unimaginable config...

I don't follow you here. If we want to allow an allocation request
without __DMA_ATTR_ALLOC_CC_SHARED to use a shared SWIOTLB pool, we need
to account for the returned memory being shared when constructing the
DMA address and CPU mappings.

My patch updates the local allocation attributes to reflect that.
Otherwise, we need to reject the allocation. I am not sure what other
option you are suggesting.

-aneesh
