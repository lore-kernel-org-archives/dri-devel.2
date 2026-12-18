Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F20606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XhFmAAqX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7E2C11382A;
	Fri, 18 Dec 2026 15:56:13 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id A5AB5113859
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:56:07 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 576C81476;
 Fri, 18 Dec 2026 07:56:04 -0800 (PST)
Received: from [10.0.128.178] (e122027.cambridge.arm.com [10.0.128.178])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E2EAD3F86F;
 Fri, 18 Dec 2026 07:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797609367; bh=A02MphIrj/8P0DPCo25V5yUCFQ7fC3juPYHtxGG0w3o=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=XhFmAAqXaHH1q7cNwOdI5XzPxIFGOttbUCiTg2NXjX4xpAb4S0wQNKLpNVlhb+5fv
 yKRZjYhtcKvvz3SuvH0ZKUB8UdlMcAeYAjsPh4UKdHY6EVIsKSa2xCbSotm+YhE0Jx
 4QQqqg4Y+VLSphhSuO5xw+pCdNQU/t0LAgCuQraE=
Message-ID: <fd3f06e0-b2dd-4822-8ecb-09eec7464f4c@arm.com>
Date: Fri, 18 Dec 2026 15:56:03 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/panthor: Check DMA scatterlist for huge page unmap
 alignment
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Dominik Maier <dmnk@google.com>
Cc: Liviu Dudau <liviu.dudau@arm.com>, dri-devel@lists.freedesktop.org,
 dmnk+artist@google.com, Akash Goel <akash.goel@arm.com>
References: <20261203020418.3571762-1-dmnk@google.com>
 <20261203092925.566bbb67@fedora1.home>
 <20261207122438.3a862f6e@fedora-25.home>
 <20261207132852.4caa3843@fedora-25.home>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207132852.4caa3843@fedora-25.home>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 12:28, Boris Brezillon wrote:
> On Mon, 7 Dec 2026 12:24:38 +0100
> Boris Brezillon <boris.brezillon@collabora.com> wrote:
> 
>> +Akash
>>
>> Hi Dominik,
>>
>> On Thu, 3 Dec 2026 09:29:25 +0100
>> Boris Brezillon <boris.brezillon@collabora.com> wrote:
>>
>>> On Thu,  3 Dec 2026 02:04:18 +0000
>>> Dominik Maier <dmnk@google.com> wrote:
>>>   
>>>> panthor_gpu_init() sets the maximum DMA segment size to UINT_MAX, so
>>>> contiguous base pages coalesce into 2 MiB scatterlist segments mapped
>>>> with block PTEs. However, iova_mapped_as_huge_page() only checks the
>>>> backing folio size, which stays at PAGE_SIZE and is NULL on imported
>>>> DMA-BUF objects.
>>>>
>>>> Splitting such a mapping skips 2 MiB alignment and causes io-pgtable to
>>>> reject the partial block unmap while drm_gpuvm still unlinks the VMAs.
>>>> This leaves freed physical pages mapped read-write in the GPU page
>>>> tables after the buffer object is closed, and dereferences NULL on
>>>> imported buffers.
>>>>
>>>> Check the pre-split VMA range and walk bo->dmap.sgt in
>>>> iova_mapped_as_huge_page() to test whether the 2 MiB region is backed by
>>>> an aligned DMA segment.
>>>>
>>>> Fixes: 8e7460eac786 ("drm/panthor: Support partial unmaps of huge pages")
>>>> Cc: stable@vger.kernel.org
>>>> Signed-off-by: Dominik Maier <dmnk@google.com>
>>>> ---
>>>> Found with an AI-assisted code review tool (ARTIST) and verified in an
>>>> ARM64 QEMU guest by splitting a coalesced 2 MiB shmem mapping.  
>>>
>>> Uh sorry. We do have a fix for that here [1], it just never got pushed
>>> to drm-misc-fixes :-(.  
>>
>> After a quick chat with Akash, it appears that my assumption regarding
>> how the buddy allocator would have us covered for smaller pages was
>> wrong. Yes, for any given shmem allocation with no interference from the
>> outside world, contiguous folio entries on a shmem-file would normally
>> not be physically contiguous. But an attacker might be able to make that
>> happen by allocating a large amount of small pages, and then carefully
>> releasing them at the right time.
>>
>> Here's the sequence Akash shared that would take advantage of this
>> loophole (I don't have a reproducer to share yet):
>>     
>> - attacker allocates 512 4k pages which happen to be backed by the
>>   same physically contiguous region, which is also 2M aligned
>> - attacker releases the page at the bottom of the physically
>>   contiguous 2M section (likely at index page 1 in the block given
>>   how the buddy alloctor splits things up). Let's call this page
>>   X. How the attacker figures out which section to the allocation
>>   to release is TBD, but I guess page_alloc() is predictable on an
>>   idle system
>> - shmem calls alloc_pages() for page index 0
>> - kernel returns page X from the order0 free list
>> - page X + 1 is freed by the attacker
>> - shmem calls alloc_pages() for page index 1
>> - kernel returns page X + 1 from the order0 free list
>> - page X + 2 is freed by the attacker
>> - shmem calls alloc_pages() for page index 2
>> - kernel returns page X + 2 from the order0 free list
>> ....
>> - page X + 511 is freed by the attacker
>> - shmem calls alloc_pages() page index 511
>> - kernel returns page X + 511 from the order0 free list
>>
>> TL;DR The problem seems to be existing even after [1] is applied. The
>> question is, do we want to keep the current fast-path for shmem-backed
>> GEMs (see below for a solution that does that), or do we take the hit
>> and walk the SGT unconditionally. Long term, I really hope we'll have
>> a way to extract the kind of PT entry out of a virtual address without
>> having to walk the SGT, but I'm not sure I want to change the iopgtable
>> code to support this,
> 
> Looks like this is exactly what's being proposed here [2]. So we might
> be better off going for the unconditional SGT walk as a backport, and
> then an optimized version calling ::iova_to_phys_length().
> 
>> especially if we plan to fork the implementation
>> to support stage1 MMUs anyway. So maybe the best option for now is to
>> go for Dominik's solution.
>>
>> Steve, Akash, any opinion?

I think you're right with the approach of doing the easy thing as a
backport (unconditional SGT walk) and then looking at an optimized
version to merge for newer kernels.

Fundamentally what we want to check is the actual page table, and I
think this is one reason why forking the implementation makes sense. In
a private implementation it should be possible to notice the block
mapping, allocate the new table and populate it, and then switch over to
the new table in one operation (minimizing the time the MMU must lock
out the range).

Thanks,
Steve

>> Regards,
>>
>> Boris
>>
>> [1]https://lore.kernel.org/dri-devel/20260924-panthor-fix-partial-unmap-v2-0-59a68a1f9e14@collabora.com/
> 
> [2]https://lore.kernel.org/all/20261207115651.989223-1-guanghuifeng@linux.alibaba.com/

