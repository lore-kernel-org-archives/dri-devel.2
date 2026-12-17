Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7203606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e1n2NBhY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3937510E4EC;
	Thu, 17 Dec 2026 11:36:11 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id BFA3D10E4CA;
 Thu, 17 Dec 2026 11:36:04 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 909C81476;
 Thu, 17 Dec 2026 03:36:01 -0800 (PST)
Received: from [10.57.35.237] (unknown [10.57.35.237])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A8F7C3F86F;
 Thu, 17 Dec 2026 03:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797507364; bh=6LhZ4+bLXGwt5vInaZD/7NVTt3mW25tzrJOMGWenLQU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=e1n2NBhYF5aACsWDFAISxxiXsCd10n6n0l6BWd2Rdv1NSMHi7C2SNdZMf2MfMR2eG
 x/iZW0lUJgHZq/T5b3b3gEzixAsAcOVU4oc6vXUb4YynXExcvbyL8TRCuL29M6qOGY
 teO+ZuJ6v3VhiR/28Uf3rbX0ZoFF+ylZyUcrmz20=
Message-ID: <f94d9af4-bb61-4867-a6a3-07fff3fa129f@arm.com>
Date: Thu, 17 Dec 2026 11:36:01 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Bagus Hanindhito <hanindhito@bagus.my.id>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
 <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
 <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
 <e972f065-e896-4080-8d9e-ce92f4e5b2aa@amd.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <e972f065-e896-4080-8d9e-ce92f4e5b2aa@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 9:02 am, Christian König wrote:
> 
> 
> On 12/16/26 21:27, Bagus Hanindhito wrote:
>> On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
>>> On 16/12/2026 12:14 pm, Christian König wrote:
>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>> [...]
>>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>>> can have more and smaller segments than before.
>>>>
>>>> Yeah that is clearly a no-go.
>>> TBH, for the regularity with which this seems to come up, if we don't
>>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>>> controller, I wonder whether we shouldn't just do something like the
>>> below...
>>
>> Thanks, that would solve the 64 KiB problem. For PCI devices the
>> default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
>> plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
>> then use dma_get_max_seg_size() without hurting drivers that never set
>> it.
> 
> I think drm_prime_pages_to_sg() should *not* use dma_get_max_seg_size() in the first place.
> 
> As far as I understand it that function is really only for >20 year old HW and affects how the sg table should be used and *not* how it should be constructed. See arch/x86/kernel/amd_gart_64.c for an example.

How it is constructed is an inherent part of how it is used. If you're 
building a scatterlist for a DMA operation, you have to take the 
constraints of that DMA operation into account. Yes, the dma_map_sg() 
implementation may merge multiple physical segments into a single DMA 
segment within the given device's segment size/boundary limits, but it 
cannot do the opposite. If you pass a scatterlist of a single 128KB 
segment while also saying that no DMA segment may be more than 64KB long 
or cross a 64KB boundary, there is nothing that any dma_map_sg() 
implementation can do to correctly satisfy that impossible request, and 
this is why dma-debug warns about it.

See how max_segment_size is used all through the block layer when 
constructing requests, e.g. bvec_split_segs() - yes it uses its own 
internal queue_limits representation of the value, but that is synced to 
dma_parms in scsi_init_limits().

Sure you can say "oh but that doesn't matter for DRM because no 
supported DRM device would have such limitations", but for as long as 
DRM continues to use dma_map_sg(), the way to communicate that to the 
DMA layer is by setting the limits to large-enough-to-not-really-matter 
values, either in every individual driver, and/or as some centralised 
policy.

Note that in practice it's only IOMMU-based DMA API implementations 
which bother with segment merging, so yes, at a glance the 20-year-old 
"legacy" architectures might appear overrepresented in this respect, but 
only because all the modern ones have now converged on iommu-dma.

> We should either have a static limit which prevents sg->length from overflowing in drm_prime_pages_to_sg(), similar to what i915, amdgpu and pretty much all other drivers do.
> 
> See function i915_sg_segment_size() as example: size_t max = min_t(size_t, UINT_MAX, dma_max_mapping_size(dev));
> 
> As an alternative we could change dma_max_mapping_size() to not return SIZE_MAX by default when iommu_dma_map_sg() can't handle it. That should most likely be UINT_MAX instead.

It's not really about overflow in one particular DMA API implementation, 
this is a fundamental aspect of the scatterlist design. Sure it's a bit 
of a pain, and certainly one of the many reasons why nobody likes 
scatterlists much any more, but it is what it is.

Thanks,
Robin.

> 
> Regards,
> Christian.
> 
>>
>> One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
>> dev->dma_dev for drivers like udl and gud, so the check would need to
>> look at that device rather than dev->dev.
>>
>> Christian, thanks for the swiotlb note. I will drop that comment.
>>
>> If you are both fine with this direction, I can send a v2 as a series
>> with Robin's change first and the drm_prime change on top, and test it
>> on the B70 setup again. Robin, would you rather send your patch
>> yourself, or may I include it with your Signed-off-by?
>>
>> Thanks,
>> Bagus
>>
>> On Wed, Dec 16, 2026 at 11:08 AM Robin Murphy <robin.murphy@arm.com> wrote:
>>>
>>> On 16/12/2026 12:14 pm, Christian König wrote:
>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>>>>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
>>>>>
>>>>> drm_prime_pages_to_sg() limits the segments of the sg table it builds
>>>>> with dma_max_mapping_size(). That is the largest mapping the DMA backend
>>>>> can handle, and the direct and IOMMU backends return SIZE_MAX for it
>>>>> unless swiotlb bounce buffering is used. The segment size limit that
>>>>> drivers set with dma_set_max_seg_size() is not used, so physically
>>>>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
>>>>>
>>>>> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
>>>>> padding that iommu_dma_map_sg() adds for the segment boundary can
>>>>> overflow the 32-bit sg->length. Its dma-buf exports of system memory
>>>>> BOs did not get the limit, and a second GPU behind an IOMMU failed to
>>>>> import BOs larger than 4 GiB. A pending xe fix builds that sg table
>>>>> itself [1].
>>>>>
>>>>> Use the smaller of the two limits, min_not_zero() of
>>>>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
>>>>> the same code in videobuf2 [2].
>>>>>
>>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>>> can have more and smaller segments than before.
>>>>
>>>> Yeah that is clearly a no-go.
>>> TBH, for the regularity with which this seems to come up, if we don't
>>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>>> controller, I wonder whether we shouldn't just do something like the
>>> below...
>>>
>>> Cheers,
>>> Robin.
>>>
>>>
>>> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
>>> index 0cdc606af8d1..d52be252fc31 100644
>>> --- a/drivers/gpu/drm/drm_drv.c
>>> +++ b/drivers/gpu/drm/drm_drv.c
>>> @@ -29,6 +29,7 @@
>>>    #include <linux/bitops.h>
>>>    #include <linux/cgroup_dmem.h>
>>>    #include <linux/debugfs.h>
>>> +#include <linux/dma-mapping.h>
>>>    #include <linux/export.h>
>>>    #include <linux/fs.h>
>>>    #include <linux/module.h>
>>> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_device *dev)
>>>          kfree(name);
>>>    }
>>>
>>> +/* Drivers forgetting to set max_seg_size is a common issue */
>>> +static void drm_dev_check_dma_parms(struct device *dev)
>>> +{
>>> +       size_t sz;
>>> +
>>> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) != SZ_64K)
>>> +               return;
>>> +
>>> +       sz = rounddown_pow_of_two(dma_get_seg_boundary(dev));
>>> +       if (sz == SZ_64K)
>>> +               return;
>>> +
>>> +       dma_set_max_seg_size(dev, sz);
>>> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjusted to %zu\n", sz);
>>> +}
>>> +
>>>    /**
>>>     * drm_dev_register - Register DRM device
>>>     * @dev: Device to register
>>> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsigned long flags)
>>>          drm_panic_register(dev);
>>>          drm_client_sysrq_register(dev);
>>>
>>> +       drm_dev_check_dma_parms(dev->dev);
>>> +
>>>          DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>>>                   driver->name, driver->major, driver->minor,
>>>                   driver->patchlevel,
>>>
>>
>> Bagus sent from smartphone; Apologize for brevity.
> 

