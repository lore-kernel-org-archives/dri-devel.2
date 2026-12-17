Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42402606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JBau0G1a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82A78112FFD;
	Thu, 17 Dec 2026 12:42:06 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 424EA10EFD2;
 Thu, 17 Dec 2026 12:42:00 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D21091476;
 Thu, 17 Dec 2026 04:41:56 -0800 (PST)
Received: from [10.57.35.237] (unknown [10.57.35.237])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E118B3F628;
 Thu, 17 Dec 2026 04:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797511319; bh=X9iwW42zBiSwsoK0THft2CAch+txqzyy1YVZu3J1cFw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=JBau0G1aa0rhSpIL6YBXmGgLDTE3v09f0j+/C2+doiY5Laq5lLraRgit3dXSEzXmo
 fG8YFxdWpA/gZIKLfqP3e8tSayB6xef4TGCmgYPSGAeurFK+bYItndktml1JvVkPja
 ZMO2heOdRwsS8rWHsfwFMlXYoKnEIae4k2PKzL5g=
Message-ID: <59b7eee7-20c8-4186-867f-eb9dc8676681@arm.com>
Date: Thu, 17 Dec 2026 12:41:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: Bagus Hanindhito <hanindhito@bagus.my.id>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
 <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
 <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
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

On 2026-12-16 8:27 pm, Bagus Hanindhito wrote:
> On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
>> On 16/12/2026 12:14 pm, Christian König wrote:
>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> [...]
>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>> can have more and smaller segments than before.
>>>
>>> Yeah that is clearly a no-go.
>> TBH, for the regularity with which this seems to come up, if we don't
>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>> controller, I wonder whether we shouldn't just do something like the
>> below...
> 
> Thanks, that would solve the 64 KiB problem. For PCI devices the
> default boundary of 0xffffffff gives 2 GiB, which also keeps a segment
> plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() could
> then use dma_get_max_seg_size() without hurting drivers that never set
> it.
> 
> One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which is
> dev->dma_dev for drivers like udl and gud, so the check would need to
> look at that device rather than dev->dev.

Oh, that's a good point - we should *not* be messing with DMA proxy 
devices like USB host controllers that are not owned by a DRM driver, so 
maybe this idea doesn't really work anyway. In fact from memory I think 
USB 2.0 *is* genuinely limited to 64KB segments, so all the more reason 
to respect the constraints of dma_dev in case it isn't the GPU/display 
itself.

Thanks,
Robin.

> 
> Christian, thanks for the swiotlb note. I will drop that comment.
> 
> If you are both fine with this direction, I can send a v2 as a series
> with Robin's change first and the drm_prime change on top, and test it
> on the B70 setup again. Robin, would you rather send your patch
> yourself, or may I include it with your Signed-off-by?
> 
> Thanks,
> Bagus
> 
> On Wed, Dec 16, 2026 at 11:08 AM Robin Murphy <robin.murphy@arm.com> wrote:
>>
>> On 16/12/2026 12:14 pm, Christian König wrote:
>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
>>>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
>>>>
>>>> drm_prime_pages_to_sg() limits the segments of the sg table it builds
>>>> with dma_max_mapping_size(). That is the largest mapping the DMA backend
>>>> can handle, and the direct and IOMMU backends return SIZE_MAX for it
>>>> unless swiotlb bounce buffering is used. The segment size limit that
>>>> drivers set with dma_set_max_seg_size() is not used, so physically
>>>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
>>>>
>>>> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
>>>> padding that iommu_dma_map_sg() adds for the segment boundary can
>>>> overflow the 32-bit sg->length. Its dma-buf exports of system memory
>>>> BOs did not get the limit, and a second GPU behind an IOMMU failed to
>>>> import BOs larger than 4 GiB. A pending xe fix builds that sg table
>>>> itself [1].
>>>>
>>>> Use the smaller of the two limits, min_not_zero() of
>>>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
>>>> the same code in videobuf2 [2].
>>>>
>>>> Drivers that do not call dma_set_max_seg_size() get the default limit
>>>> of 64 KiB, which is also the PCI default, so their exported sg tables
>>>> can have more and smaller segments than before.
>>>
>>> Yeah that is clearly a no-go.
>> TBH, for the regularity with which this seems to come up, if we don't
>> anticipate any real DRM device having the DMA limitations of a 1990s ATA
>> controller, I wonder whether we shouldn't just do something like the
>> below...
>>
>> Cheers,
>> Robin.
>>
>>
>> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
>> index 0cdc606af8d1..d52be252fc31 100644
>> --- a/drivers/gpu/drm/drm_drv.c
>> +++ b/drivers/gpu/drm/drm_drv.c
>> @@ -29,6 +29,7 @@
>>    #include <linux/bitops.h>
>>    #include <linux/cgroup_dmem.h>
>>    #include <linux/debugfs.h>
>> +#include <linux/dma-mapping.h>
>>    #include <linux/export.h>
>>    #include <linux/fs.h>
>>    #include <linux/module.h>
>> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct drm_device *dev)
>>          kfree(name);
>>    }
>>
>> +/* Drivers forgetting to set max_seg_size is a common issue */
>> +static void drm_dev_check_dma_parms(struct device *dev)
>> +{
>> +       size_t sz;
>> +
>> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) != SZ_64K)
>> +               return;
>> +
>> +       sz = rounddown_pow_of_two(dma_get_seg_boundary(dev));
>> +       if (sz == SZ_64K)
>> +               return;
>> +
>> +       dma_set_max_seg_size(dev, sz);
>> +       dev_warn(dev, "max_seg_size apparently not set by driver; adjusted to %zu\n", sz);
>> +}
>> +
>>    /**
>>     * drm_dev_register - Register DRM device
>>     * @dev: Device to register
>> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, unsigned long flags)
>>          drm_panic_register(dev);
>>          drm_client_sysrq_register(dev);
>>
>> +       drm_dev_check_dma_parms(dev->dev);
>> +
>>          DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
>>                   driver->name, driver->major, driver->minor,
>>                   driver->patchlevel,
>>
> 
> Bagus sent from smartphone; Apologize for brevity.

