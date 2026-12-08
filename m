Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719A0606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bcmb8SXR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D356D10E6ED;
	Tue,  8 Dec 2026 18:54:24 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id DFDBD10EB28
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:54:17 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6FF7A1476;
 Tue,  8 Dec 2026 10:54:14 -0800 (PST)
Received: from [10.57.91.164] (unknown [10.57.91.164])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E3EFE3F86F;
 Tue,  8 Dec 2026 10:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796756057; bh=k7N8hIuJN/wudwpJYYdPvl9OsYwPT43vezZRRyEntxM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=bcmb8SXRzLsClm8fT7XgaifwsXHor0/G74uYqoU1r4T+8dK5eQdOUbttPY9LlQx7Y
 d62bUMLsxO8ugcc16iQmOu3QoElmpnV3f2swf0vB37Z8k52o4oo4sE4qp2LkqDPpN2
 bkgqcbMgTdHfRAZPbblSomPV4TqsVbJ+1fvU8I8s=
Message-ID: <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
Date: Tue, 8 Dec 2026 18:54:07 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
 adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
 kevin.tian@intel.com, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, shiyu.zsq@linux.alibaba.com,
 steven.price@arm.com, suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com,
 Mostafa Saleh <smostafa@google.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261208000127.GQ1074888@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-08 12:01 am, Jason Gunthorpe wrote:
> On Mon, Dec 07, 2026 at 06:27:52PM +0000, Robin Murphy wrote:
>> On 07/12/2026 11:56 am, Guanghui Feng wrote:
>>> This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
>>> that returns both the physical address and the length of the maximal
>>> physically contiguous mapping starting at a given IOVA, bounded by a
>>> caller-supplied endpoint. This allows VFIO and iommufd to efficiently
>>> traverse large IOVA ranges by actual mapping granularity instead of
>>> fixed PAGE_SIZE steps.
>>>
>>> The core IOMMU layer accumulates across entries for drivers that only
>>> report single-entry lengths, so callers always get the maximal
>>> contiguous range from a single call.
>>
>> I can't say I'm much of a fan of churning all the drivers with a fiddly
>> interface which only helps one very specific usage, which most of those
>> drivers will never do anyway...
> 
> IIRC the DMA API had one of these loops too, so I think is it more
> broad that just vfio.

Oh, right, in the new unlink stuff. But that's slightly different as it 
can't do arbitrary accumulation - SWIOTLB slots backing one granule may 
happen to be physically adjacent to other slots or unrelated memory 
backing an adjacent granule.

>> We already have the pgtable_walk interface in io-pgtable, so why not just
>> generalise that up to the IOMMU API level, and have VFIO accumulate physical
>> ranges with its own callback?
> 
> I wanted to do this additionally.
> 
>> reducing the number of IOMMU API calls, then surely having the ability to
>> accumulate multiple physical ranges within a single walk call, without
>> having to restart walking each time, and then make just one combined unmap
>> at the end, is the ultimate?
> 
> It is, but it is more tricky since you have to journal the ranges and
> then be able to restart your walk. Or maybe unmap can be done inside
> the walk without disturbing it, or something.
> 
> Not sure how much benefit it brings, many vfio cases are large page
> and just being able to read the large page alone is already a huge
> optimization.
> 
> Even if we had a walker I'd still want to offer a better interface for
> getting back the iova with a size since that seems to be a common ask
> and is easy to use.

Sure, we don't necessarily have to expose a public API for arbitrary 
walks right away, but since the ideal interfaces for "what size/level is 
this IOVA mapped as?" vs. "tell me the total physically-contiguous 
output range starting from this IOVA" are already slightly different, 
I'd still rather have just the one low-level walk interface between the 
IOMMU core and drivers.

>> obviously be trivial), so initially you'd only need to bother with the
>> VFIO-relevant drivers, but I could see a complete conversion of all the
>> other "embedded" drivers being of some potential benefit to iommu-dma too.
> 
> You see a use case there for walking?

It's small, but in iommu_dma_sync_single_*() and iommu_dma_unmap() it 
would be neat to be able to stuff the non-coherent/SWIOTLB flow inside a 
conditional pagetable walk, to streamline the current iova_to_phys() 
clunkiness.

There's a further idea I had in mind but didn't mention, but chatting 
with Mostafa earlier apparently he's been thinking about too, is that 
for iommu_dma_unmap() and probably various other "do the thing for every 
PA we want to unmap" cases we'd rather not have an extra walk at all, if 
only we could give this same "walk" callback to iommu_unmap() itself, to 
call for each PTE as it's removed. Plus that starts to look quite 
attractive for all those partial-unmap-failure handling cases to be able 
to inherently know that they have definitely done the thing for whatever 
was unmapped, and not done it for what wasn't...

Thanks,
Robin.

> That said, I'm also not keen on seeing all the drivers converted like
> this. It is interesting to look at, and maybe fine, but we should
> start out smaller by adding the new API and then implementing in on
> top of the existing ops, and then optimizing it, possibly only in
> iommupt..
> 
> Then if we add the walk op the call just becomes implemented that way.
> 
> Jason

