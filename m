Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F832606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=FOZ8NjiP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D56710EFCB;
	Thu, 17 Dec 2026 13:57:10 +0000 (UTC)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com
 [209.85.167.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E42910E37F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:23:11 +0000 (UTC)
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-5c565c047fcso132622e87.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:23:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513789; cv=none;
 d=google.com; s=arc-20260327;
 b=sxTSg3mxyTqcQrfLGqIqmrA+M9jhBSUo4G4Q5hOGAu2M34EtRjwA4e4VRLu1VxKHsb
 569wfbAqyRefguGk1z5OCGqp5r9X4wuJtg3IJVNKiqamU4np22iNGcxBHAMipKQEl5O5
 x3oFOLtddelbErZIjTlUIFKp+ZW7OOahkv9r86r7dS8jTMtHwJnxO4VsJpAZXgcr+WGP
 p+4bXeaCtxDMokUmPYcs65ZYFourIsDfR4PKd9oiXEL4CoZ5cRVwkVGIF4YLOmVhanUj
 ub4JF9Y9hxB1t/z8YJtiPKirHEkC6HAVWxR+ZvdRacoQdg9lnHEW6VmL6+oGLMmar2K9
 N+rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=aqVSmGe0ux5sfWKR4NglWEAHbNdBIFz7zCSav0Rowxw=;
 fh=rjG+Kd1fUHEUMANwNXAkvsvWWe/dkMpT7RwNtwdUU3I=;
 b=EiqxIX40oOizrH5gZiLi0p3S/ctr4tgKu9PPICeiEtb90BeUT3ZaPbWjOnJ9owa5vI
 Rt9HAXTlbZ9J09Cxm0qxmR06zKdZoCS6h5CoalcejC1eUlB3Iu1qrE50GQqcBuI+ua3Y
 lq4lnD2dSMB0IjW1fJvlrizBeuiLEgrd0WIFBXbghoqNLkPjNNqX9ewneaYiX0l2JrCZ
 iEYj6UP5cZW2dsFVdDm67b1G36+WIqmM3KPdfdEt1NROy8/pAg9o3532wARp7Fi43jPr
 IjyGsrMSvptNldC1PTRrhuNdA3GI5G3slGNWpaPaZ4PomryzKpalKRXWKYwMyNbRh0qn
 qvXg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bagus.my.id; s=google; t=1797513789; x=1798118589; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aqVSmGe0ux5sfWKR4NglWEAHbNdBIFz7zCSav0Rowxw=;
 b=FOZ8NjiPO+ZOng7As60uPu89QK6Lzy2T2wNnxMr2YcT1nUlC6mT1Hw4reDryMY83kp
 GoUG7h38hOFRc6ypBEUlbZCPh1PPDxuRJjp07M8hRqivyqKD8AOWqLec7lQWSWWVkXZx
 qPcLqvQx7KPe/gOY+W/h4fIKdDBLHN7krfRtM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513789; x=1798118589;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aqVSmGe0ux5sfWKR4NglWEAHbNdBIFz7zCSav0Rowxw=;
 b=1H3CTBtj+7sAaJgwUw9GzJNDb1HzvjwXgvrgyRbFs6dTox2tikEyh0SUhmtcaRQxtQ
 AOlzCNxBXaxIWPvRAGCYx1Gq4jZZ0aRimw+Wv3IyzzR0KLZYyblXLYsSRtCjPchPLJgQ
 bWOtUT1G6uDTDhU0Bda8nYllBG6qdC3QQqZf7e6/zf/sf4D093i+aiRtthaE6f36KPVS
 uycZcVud0mAr+5nE7gD/GdE4nv11QPMfBwS78JChRLHYcdOMGAT2l0Ylblm4pZQrUC3+
 PKX29K+sR8fcsAhygFn77qEepOvJ+r8l3Etfefxwp89hV6oPCXqxram6bM6YKUX8eXNF
 BXGw==
X-Forwarded-Encrypted: i=1;
 AL+hErHe+sqQZCHZQK2aB2V+hhPNVKuvKHhBij0lWBkOXwUqSM+Wx9KRgnvHd6AdZc2L7fC00Mtje8Fq8IE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHo9zZNvrs7egb1f/uzjbglV7Man+USnbbRvXdXFt/BYgibonXd
 LHhoHE8mj3lnXYKHvRVItojPgffyCuO1UO56lFDL0CDl8bM0W+kKOgM/gUbBeCibFwrcFtEym7I
 LiYlrdjIlLROdQmSlXL/OHUPIZUHYjUZN3w8iEvly8g==
X-Gm-Gg: AZFdTZeY7wcFyt1KsjHQRTN6fFnD1sNrs8Ycna5PSgnW44GRCjTnb/IMEzrOj/aHpkT
 8Y9eHjUTAw5a9d0SiN3LPKN7EVyt1koFQ+pVv4K02rHMyV5XwYsB/ROyCqvIe23nj15ftew+FIQ
 NjSAQ4pcHH50nPAPj4jR/YBZ5hnagzp8ure0V/IkmxwlZ515PMT0tCYsaheQjoYwhumktRDvZuZ
 meY4fVpkxlcmC5sv1a01uQVBKn+saTw8RH9PFS9XAvLYEYhnPefOzH5ARgqXDHqNd9ux/NPCxtZ
 wOMhSKFqJViljwQO0D0NX62vlwH2NBXT7g15k6B7fbOxgtmC+NoyOrGe8gJtWLObtkZVJJGshOQ
 472VD7hMet95xCItUa4Mo5xs9P2CDVfbEJRA2RP+KMnCDINVXqNSLnB2Q+Q==
X-Received: by 2002:a05:6512:6192:b0:5c3:9bb4:a30e with SMTP id
 2adb3069b0e04-5c55b02da5dmr512148e87.56.1797513788937; Thu, 17 Dec 2026
 05:23:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
 <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
 <6ea77e23-d2b7-441b-aee0-3fdeb87a6d2a@arm.com>
 <CAPAXV5=tTzKEHz3xPi-c-HKxZv3EXet1qi7_CfOdtmzp5rsMow@mail.gmail.com>
 <e972f065-e896-4080-8d9e-ce92f4e5b2aa@amd.com>
 <f94d9af4-bb61-4867-a6a3-07fff3fa129f@arm.com>
 <760fee64-d35a-4447-a7a5-25f4cef98b21@amd.com>
In-Reply-To: <760fee64-d35a-4447-a7a5-25f4cef98b21@amd.com>
From: Bagus Hanindhito <hanindhito@bagus.my.id>
Date: Thu, 17 Dec 2026 07:22:32 -0600
X-Gm-Features: Aa3M54rDT7IAMUBsGVCzK8MsITBMICoBc-PgMOLaxhkHqeBUY1vYmkP-07OpHXM
Message-ID: <CAPAXV5m=uBJznY013BW6=7_H653qZJ6dh3Y7AgLEdnXDBMZj1A@mail.gmail.com>
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Robin Murphy <robin.murphy@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:56:59 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 13:57, Christian K=C3=B6nig wrote:
> So trying to make the sg_tables the DRM subsystem produces work for
> anybody else is probably fruitless, that stuff is in the process of
> being removed anyway.

Thanks both. One more thing I noticed while going through this: the
table built by drm_prime_pages_to_sg() is limited with the exporter's
device, drm_dev_dma_dev(obj->dev), but drm_gem_map_dma_buf() then maps
it with dma_map_sgtable(attach->dev, ...), i.e. with the importer. So
my v1 used the max_seg_size of the wrong device in general; it only
helped in my case because exporter and importer were both xe.

That leaves a static limit in drm_prime_pages_to_sg(), as Christian
suggested, but it has to be 2 GiB rather than UINT_MAX. The UINT_MAX
limit is effectively there already: sg_alloc_table_from_pages_segment()
takes max_segment as an unsigned int, so SIZE_MAX becomes UINT_MAX,
aligned down to 4 GiB - 4 KiB. When the importer sits behind an IOMMU,
iommu_dma_map_sg() adds the padding for the 4 GiB segment boundary to
the previous segment, which can pass 4 GiB and now fails the mapping
with -EOVERFLOW. With segments of at most 2 GiB it fits.

So v2 would be: cap the segments at min(dma_max_mapping_size(), SZ_2G),
with a comment about the padding, and no use of max_seg_size. Does
that work for both of you?

Thanks,
Bagus

On Thu, Dec 17, 2026 at 6:57=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/17/26 12:36, Robin Murphy wrote:
> > On 2026-12-17 9:02 am, Christian K=C3=B6nig wrote:
> >>
> >>
> >> On 12/16/26 21:27, Bagus Hanindhito wrote:
> >>> On Wed, Dec 16, 2026 at 05:08:05PM +0000, Robin Murphy wrote:
> >>>> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> >>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> >>> [...]
> >>>>>> Drivers that do not call dma_set_max_seg_size() get the default li=
mit
> >>>>>> of 64 KiB, which is also the PCI default, so their exported sg tab=
les
> >>>>>> can have more and smaller segments than before.
> >>>>>
> >>>>> Yeah that is clearly a no-go.
> >>>> TBH, for the regularity with which this seems to come up, if we don'=
t
> >>>> anticipate any real DRM device having the DMA limitations of a 1990s=
 ATA
> >>>> controller, I wonder whether we shouldn't just do something like the
> >>>> below...
> >>>
> >>> Thanks, that would solve the 64 KiB problem. For PCI devices the
> >>> default boundary of 0xffffffff gives 2 GiB, which also keeps a segmen=
t
> >>> plus its boundary padding below 4 GiB, so drm_prime_pages_to_sg() cou=
ld
> >>> then use dma_get_max_seg_size() without hurting drivers that never se=
t
> >>> it.
> >>
> >> I think drm_prime_pages_to_sg() should *not* use dma_get_max_seg_size(=
) in the first place.
> >>
> >> As far as I understand it that function is really only for >20 year ol=
d HW and affects how the sg table should be used and *not* how it should be=
 constructed. See arch/x86/kernel/amd_gart_64.c for an example.
> >
> > How it is constructed is an inherent part of how it is used. If you're =
building a scatterlist for a DMA operation, you have to take the constraint=
s of that DMA operation into account.
>
> Nope, that is a bug I have pointed out many times :) See DMA-buf is abusi=
ng the sg_table as container for DMA addresses and that is what drm_prime_p=
ages_to_sg() is good for.
>
> How those addresses need to be spitted is irrelevant for this use of the =
container.
>
> You only need to take that into account when iterating over the addresses=
 inside the container again, and that is an intentional and very important =
optimization.
>
> > Yes, the dma_map_sg() implementation may merge multiple physical segmen=
ts into a single DMA segment within the given device's segment size/boundar=
y limits, but it cannot do the opposite. If you pass a scatterlist of a sin=
gle 128KB segment while also saying that no DMA segment may be more than 64=
KB long or cross a 64KB boundary, there is nothing that any dma_map_sg() im=
plementation can do to correctly satisfy that impossible request, and this =
is why dma-debug warns about it.
> >
> > See how max_segment_size is used all through the block layer when const=
ructing requests, e.g. bvec_split_segs() - yes it uses its own internal que=
ue_limits representation of the value, but that is synced to dma_parms in s=
csi_init_limits().
>
> Yeah, I know. It's just that DRM/DMA-buf is using (abusing) sg_tables in =
a completely different way which is incompatible with the block layer for e=
xample.
>
> > Sure you can say "oh but that doesn't matter for DRM because no support=
ed DRM device would have such limitations", but for as long as DRM continue=
s to use dma_map_sg(), the way to communicate that to the DMA layer is by s=
etting the limits to large-enough-to-not-really-matter values, either in ev=
ery individual driver, and/or as some centralised policy.
> >
> > Note that in practice it's only IOMMU-based DMA API implementations whi=
ch bother with segment merging, so yes, at a glance the 20-year-old "legacy=
" architectures might appear overrepresented in this respect, but only beca=
use all the modern ones have now converged on iommu-dma.
>
> Well it's actually documented that you *can't* use the sg_tables the DRM =
subsystem and DMA-buf produce with the iommu API, it's just that some drive=
rs did it anyway before anybody had a chance to stop them.
>
> We now have debug code to bail out and prevent iommu_map_sg() from workin=
g and are in the process of deprecating all that abuse of sg_tables, but th=
at will take more time.
>
> So trying to make the sg_tables the DRM subsystem produces work for anybo=
dy else is probably fruitless, that stuff is in the process of being remove=
d anyway.
>
> Regards,
> Christian.
>
> >> We should either have a static limit which prevents sg->length from ov=
erflowing in drm_prime_pages_to_sg(), similar to what i915, amdgpu and pret=
ty much all other drivers do.
> >>
> >> See function i915_sg_segment_size() as example: size_t max =3D min_t(s=
ize_t, UINT_MAX, dma_max_mapping_size(dev));
> >>
> >> As an alternative we could change dma_max_mapping_size() to not return=
 SIZE_MAX by default when iommu_dma_map_sg() can't handle it. That should m=
ost likely be UINT_MAX instead.
> >
> > It's not really about overflow in one particular DMA API implementation=
, this is a fundamental aspect of the scatterlist design. Sure it's a bit o=
f a pain, and certainly one of the many reasons why nobody likes scatterlis=
ts much any more, but it is what it is.
> >
> > Thanks,
> > Robin.
> >
> >>
> >> Regards,
> >> Christian.
> >>
> >>>
> >>> One detail: drm_prime_pages_to_sg() uses drm_dev_dma_dev(dev), which =
is
> >>> dev->dma_dev for drivers like udl and gud, so the check would need to
> >>> look at that device rather than dev->dev.
> >>>
> >>> Christian, thanks for the swiotlb note. I will drop that comment.
> >>>
> >>> If you are both fine with this direction, I can send a v2 as a series
> >>> with Robin's change first and the drm_prime change on top, and test i=
t
> >>> on the B70 setup again. Robin, would you rather send your patch
> >>> yourself, or may I include it with your Signed-off-by?
> >>>
> >>> Thanks,
> >>> Bagus
> >>>
> >>> On Wed, Dec 16, 2026 at 11:08=E2=80=AFAM Robin Murphy <robin.murphy@a=
rm.com> wrote:
> >>>>
> >>>> On 16/12/2026 12:14 pm, Christian K=C3=B6nig wrote:
> >>>>> On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> >>>>>> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> >>>>>>
> >>>>>> drm_prime_pages_to_sg() limits the segments of the sg table it bui=
lds
> >>>>>> with dma_max_mapping_size(). That is the largest mapping the DMA b=
ackend
> >>>>>> can handle, and the direct and IOMMU backends return SIZE_MAX for =
it
> >>>>>> unless swiotlb bounce buffering is used. The segment size limit th=
at
> >>>>>> drivers set with dma_set_max_seg_size() is not used, so physically
> >>>>>> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
> >>>>>>
> >>>>>> xe sets that limit to 2 GiB - 4 KiB, because with larger segments =
the
> >>>>>> padding that iommu_dma_map_sg() adds for the segment boundary can
> >>>>>> overflow the 32-bit sg->length. Its dma-buf exports of system memo=
ry
> >>>>>> BOs did not get the limit, and a second GPU behind an IOMMU failed=
 to
> >>>>>> import BOs larger than 4 GiB. A pending xe fix builds that sg tabl=
e
> >>>>>> itself [1].
> >>>>>>
> >>>>>> Use the smaller of the two limits, min_not_zero() of
> >>>>>> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested fo=
r
> >>>>>> the same code in videobuf2 [2].
> >>>>>>
> >>>>>> Drivers that do not call dma_set_max_seg_size() get the default li=
mit
> >>>>>> of 64 KiB, which is also the PCI default, so their exported sg tab=
les
> >>>>>> can have more and smaller segments than before.
> >>>>>
> >>>>> Yeah that is clearly a no-go.
> >>>> TBH, for the regularity with which this seems to come up, if we don'=
t
> >>>> anticipate any real DRM device having the DMA limitations of a 1990s=
 ATA
> >>>> controller, I wonder whether we shouldn't just do something like the
> >>>> below...
> >>>>
> >>>> Cheers,
> >>>> Robin.
> >>>>
> >>>>
> >>>> diff --git a/drivers/gpu/drm/drm_drv.c b/drivers/gpu/drm/drm_drv.c
> >>>> index 0cdc606af8d1..d52be252fc31 100644
> >>>> --- a/drivers/gpu/drm/drm_drv.c
> >>>> +++ b/drivers/gpu/drm/drm_drv.c
> >>>> @@ -29,6 +29,7 @@
> >>>>    #include <linux/bitops.h>
> >>>>    #include <linux/cgroup_dmem.h>
> >>>>    #include <linux/debugfs.h>
> >>>> +#include <linux/dma-mapping.h>
> >>>>    #include <linux/export.h>
> >>>>    #include <linux/fs.h>
> >>>>    #include <linux/module.h>
> >>>> @@ -1055,6 +1056,22 @@ static void remove_compat_control_link(struct=
 drm_device *dev)
> >>>>          kfree(name);
> >>>>    }
> >>>>
> >>>> +/* Drivers forgetting to set max_seg_size is a common issue */
> >>>> +static void drm_dev_check_dma_parms(struct device *dev)
> >>>> +{
> >>>> +       size_t sz;
> >>>> +
> >>>> +       if (!dev->dma_parms || dma_get_max_seg_size(dev) !=3D SZ_64K=
)
> >>>> +               return;
> >>>> +
> >>>> +       sz =3D rounddown_pow_of_two(dma_get_seg_boundary(dev));
> >>>> +       if (sz =3D=3D SZ_64K)
> >>>> +               return;
> >>>> +
> >>>> +       dma_set_max_seg_size(dev, sz);
> >>>> +       dev_warn(dev, "max_seg_size apparently not set by driver; ad=
justed to %zu\n", sz);
> >>>> +}
> >>>> +
> >>>>    /**
> >>>>     * drm_dev_register - Register DRM device
> >>>>     * @dev: Device to register
> >>>> @@ -1126,6 +1143,8 @@ int drm_dev_register(struct drm_device *dev, u=
nsigned long flags)
> >>>>          drm_panic_register(dev);
> >>>>          drm_client_sysrq_register(dev);
> >>>>
> >>>> +       drm_dev_check_dma_parms(dev->dev);
> >>>> +
> >>>>          DRM_INFO("Initialized %s %d.%d.%d for %s on minor %d\n",
> >>>>                   driver->name, driver->major, driver->minor,
> >>>>                   driver->patchlevel,
> >>>>
> >>>
> >>> Bagus sent from smartphone; Apologize for brevity.
> >>
> >
>


--=20
Bagus sent from smartphone; Apologize for brevity.
