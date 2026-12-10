Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D708F606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=CgjcaSLk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BCEC11319A;
	Fri, 11 Dec 2026 08:00:21 +0000 (UTC)
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com
 [209.85.208.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B606112EA2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:05:57 +0000 (UTC)
Received: by mail-lj1-f179.google.com with SMTP id
 38308e7fff4ca-3ae854fd0f5so311771fa.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936755; cv=none;
 d=google.com; s=arc-20260327;
 b=SPD/rBq/UR5dVzAshkiINu7LhMRsA+AQ4V8fZ5VD+o13zSBnlHA4eYp5l25lU+Kqq2
 62hUH0bdXmDgHj1uuunJbG2xQSnoGszmW8uqOj7trwkpHpfw5x1hOWTm/kiyI4rUKLYE
 5OGXYC1vTq/kD3qupd+4okvtmAROCueJcOROJIB6QEk8j41I1bWW6WIoF5UA0xO9YoHn
 Fp2bHRlaP+uGdgmnyU7jHHLS5nunM35Xh9XDUgP9+H7ETg5HjzzqEckbbUNr6CWiraVd
 Aiep8vRE+LQff2mWVWa0CUtnZU0W+K9LwQvoFYsyBJn6QrAw5BYG6ObIB31DwHAThsTR
 0q9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=K2s3f8UGV5Alcgrw+62WTEf2Ha1qiAehI2lqsbylVvY=;
 fh=wkfnsnPIUec+chKUsFNHbPC1SzRZk6D9HmwoPGXamkY=;
 b=X28b3EcZpU/uUeKwQeuVkbV1Buz/7q3ZeK8+39DOKnEbeeJhIPLnKi3zBcHzQWYGMH
 vYa7cKufd7SikaEWRTmeHqLvcMt/wz3W2LaPK17EncsB/keqnNmxndGT+B8bIIQpVSb6
 H0DJyL1C+82W0hEgBWr1RERNilfPE5k0VooBpVIMGBKR+HEjJNOsOJP9kMz8/JKvXo6y
 5Y1MvzO4eIwp5AJgK5SPTS2NWE+tXayZGUKgh2tsC6y/UVRpkxs9CDYBRuU5YwmeARWH
 loMocwx7FsW7H2NyUxc42g6c8FCuYyv4tiJp23BIBsKMfZMXqF3DFYG5o+f8AVzPl8Iu
 rohQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bagus.my.id; s=google; t=1796936755; x=1797541555; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=K2s3f8UGV5Alcgrw+62WTEf2Ha1qiAehI2lqsbylVvY=;
 b=CgjcaSLklK042AsDBfQT3JWOwsmpkDLeUceyVYyQaLOpPrgBZdRWEv9vH2g983XkpI
 CtLEplsEqqew5uShcd3XCS4njNMZ4yF2JCjuFrAucGhX+03B6CB2QYO/hCwInFs9L9Bg
 9Hlb7aFlbZNGWVh7fuTq8v24uOUdV+GjllIiQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796936755; x=1797541555;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=K2s3f8UGV5Alcgrw+62WTEf2Ha1qiAehI2lqsbylVvY=;
 b=Dto6pntpIXIO4sBGENX2z0Ne0VuHuVqTeYVoYkMDOF66YD3NJ1mCf8p52gsirZdHB3
 X5zxOlza1vgCvu0Z5WYfIde2WJTts9JTrK76pSZumBR2tbg86Nc3eDTojCXC3TyHhMAp
 H8qrY7J6gNK9aRm2QE++KjpLXINxYrlr/gkdiyCqE6ZCXU4Q6HkbGCL+kJYaiKRPDFcE
 lYB7sf9dgvobzsCm2RkhyPSUXx8Tpm46F60hF/J3RXHu2Hjh4AZLYqHhrXfMqhH95LIK
 Q0LlX0spnfDYIa6yByJZ/noazJvQaBs409OevZSzF7/9hp4ngGEaNaV4PGn0HK98oh3G
 djGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHN1YK0Sd6Z1athSxJgmrhQXAcDcR4UN3H95QCtKGuLlNdL47d3dnoEik/eA4680q0yHK3wc/nTAfc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEej/RbBaMsfobi1CZnVXwQHEBZ1XewJHjpyGgsPdW+L4YLfRXl
 GlppM5o3tezk5bgV0iNSd0n9hq6u8Gzy+gzOdV1OwNwUY+xs17BMb+zrNt4g6M1+Z7v2QtXXGmT
 9N/gaPSGuWIaXtgbTXxgvdYrGL69lu2q3QbzOo7QccA==
X-Gm-Gg: AZFdTZeSfM0ArhVX32zN8hMVxK6PsX7ovnmZ0BTCdBdD9iHO+i31vZJ+lfuTN6P8r9V
 lb/ccYUvjpJSqy5lfIe1AFakwJy1liayrqFBsBEMldI1ZVjvUemSHWGULVE+kcCgy/204OmBINq
 7BCDJRIduTgOUPMHBreTag5459nyrK/w32+H6gLXQVIYKvs9VuMr5M4bJQ/puIdwR0QX/UQ0axt
 S9t3VO2ilXsQ1JVwCmz3ZILsZCBt4Xq7OfskCAl2XLhv5A4QjFSLx4edQuYoztiIV3O0/zAoQa0
 9mbsCnteUnPWz0B5aHHyf+ysR5Qm4kJB7c4ZNS8jEGyv4a52IpXE8zfyKD0rCKvlFq8t7VYt1sz
 pd7pjsRaXXn3Sp9cgayjjr6cMTmIrMHsCGyHcB4yHizt7oV4rSPh6Mjva6qOPA5iT9nX/3tA=
X-Received: by 2002:a05:651c:a183:b0:3ab:3f1c:c2c9 with SMTP id
 38308e7fff4ca-3b2a6a901b5mr1266001fa.0.1796936755156; Thu, 10 Dec 2026
 13:05:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
 <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
 <axonTU2xuyd+3fW/@gsse-cloud1.jf.intel.com>
In-Reply-To: <axonTU2xuyd+3fW/@gsse-cloud1.jf.intel.com>
From: Bagus Hanindhito <hanindhito@bagus.my.id>
Date: Thu, 10 Dec 2026 13:05:43 -0800
X-Gm-Features: Aa3M54pAU8LH0RT6CnI_xgJmRfHyz2i5uMWSsj_rBvHjzVIWxDcDgNOL9_nyNBU
Message-ID: <CAPAXV5=sFOTj4io347L-Vvd856AqMmBSfp_0Vn6nNX-8RuBjiA@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/xe: Limit the sg segment size of dma-buf mappings
 of TT BOs
To: Matthew Brost <matthew.brost@intel.com>
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000f9a49406624df0d8"
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000f9a49406624df0d8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

Thank you for the review, and for the Reviewed-by on patch 2.

On Wed, Dec 09, 2026 at 08:15:09PM -0800, Matthew Brost wrote:
> On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay
wrote:

[commit message and diff trimmed]

> I'm little confused by the problem here.
>
> Xe set dma-segment size here:
>
> 677 static int xe_set_dma_info(struct xe_device *xe)
> 678 {
> 679 unsigned int mask_size =3D xe->info.dma_mask_size;
> 680 int err;
> 681
> 682 dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm.dev));

Yes, and that part works: dma_set_max_seg_size() stores the value in
dev->dma_parms->max_segment_size, and dma_get_max_seg_size() reads it
back (include/linux/dma-mapping.h). On this machine it is 0x7ffff000
for both GPUs.

> And drm_prime_pages_to_sg should fish out this value, right?
>
[...]
> 861 if (dev)
> 862 max_segment =3D dma_max_mapping_size(drm_dev_dma_dev(dev));
> 863 if (max_segment =3D=3D 0)
> 864 max_segment =3D UINT_MAX;
> 865 err =3D sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
> 866 (unsigned long)nr_pages << PAGE_SHIFT,
> 867 max_segment, GFP_KERNEL);
[...]
>
> i.e., after Xe calls dma_set_max_seg_size, shouldn't
> dma_max_mapping_size return the same value as xe_sg_segment_size?

Good question. The short answer is no: they are two separate limits,
and drm_prime_pages_to_sg() only looks at the one that xe does not
set.

dma_max_mapping_size() never looks at dma_parms. It asks the DMA
backend instead (kernel/dma/mapping.c):

        if (dma_map_direct(dev, ops))
                size =3D dma_direct_max_mapping_size(dev);
        else if (use_dma_iommu(dev))
                size =3D iommu_dma_max_mapping_size(dev);

This is the largest single mapping the backend can handle. In the
direct and IOMMU backends it is only limited when swiotlb bounce
buffering is involved: iommu_dma_max_mapping_size() returns SIZE_MAX
unless the device is untrusted, and dma_direct_max_mapping_size()
returns SIZE_MAX unless swiotlb bounces for the device.

On this machine, the IOMMU is in DMA translation mode and both GPUs
are trusted, so dma_max_mapping_size() returns SIZE_MAX. At line 865,
that is passed to sg_alloc_table_from_pages_segment(), whose
max_segment argument is an unsigned int. That truncates it to
UINT_MAX, and sg_alloc_append_table_from_pages() aligns it down to
0xfffff000. So a single segment can be up to 4 GiB - 4 KiB long.

I also checked this on the running kernel. A bpftrace probe on
dma_max_mapping_size() shows both values for the same device: it
returns SIZE_MAX, while dma_parms->max_segment_size is 0x7ffff000. The
result is the same for both GPUs.

xe_sg_segment_size() itself shows that the two limits differ. It
starts from min(UINT_MAX, dma_max_mapping_size(dev)) and then halves
the result, to 0x7ffff000 here. The comment in xe_bo.h gives the
reason: the padding in iommu_dma_map_sg() can overflow sg->length. xe
passes that halved value to dma_set_max_seg_size() at line 682 above,
but drm_prime_pages_to_sg() never reads it. So the TT dma-buf export
path does not get the cap that xe applies to its own TT sg tables.

Why the size matters: iommu_dma_map_sg() makes sure that no segment
crosses the importer's segment boundary, which is 4 GiB here (the PCI
default). When a segment would cross it, the IOVA of that segment is
moved up to the boundary, and the gap is added to the previous
segment's 32-bit sg->length. With segments of up to 2 GiB - 4 KiB, a
segment plus its padding stays below 4 GiB. With segments close to
4 GiB, the sum can overflow.

Two more details:

- The limit has to come from the importer. drm_prime_pages_to_sg()
  takes it from the exporter's device, drm_dev_dma_dev(obj->dev), but
  the table is mapped with dma_map_sgtable(attach->dev, ...), and the
  padding follows the importer's dma_get_seg_boundary(). That is why
  the patch uses xe_sg_segment_size(attach->dev). With the two B70s
  here, both devices give the same value, so either would work on this
  machine, but they need not be the same in general.

- The IOMMU code does not fix this later. iommu_dma_map_sg() does
  consult max_segment_size, in __finalise_sg(): it checks the limit
  before merging segments. But it has no step that splits a segment
  that is already too long. And the overflow happens before that, in
  the padding loop, where the overflows_type() and check_add_overflow()
  checks added by 1c8f6308e557 catch it.

These are the symptoms we saw in issue 9944 without the patch:

- On 6.17 (without 1c8f6308e557), the hung process was in
  xe_vm_bind_ioctl -> ... -> xe_dma_buf_map -> iommu_dma_map_sg ->
  intel_iommu_map_pages, and the log was flooded with "DMA PTE ...
  already set" warnings.

- On drm-tip, the process was killed after 56 minutes. A stack sample
  showed VM_BIND in xe_dma_buf_map(), building the sg table in
  drm_prime_pages_to_sg().

With the patches applied, the same tests pass (patch 1 on 6.17,
patches 1 and 2 on drm-tip).

One change for v2: I will round the limit down to a multiple of 2 MiB.
Sashiko pointed out a side effect of the v1 cap of 0x7ffff000, and I
was able to confirm it:

- The v1 cap can cause padding at a 4 GiB boundary that is not a
  multiple of 2 MiB. That padding shifts the DMA address relative to
  the offset in the BO, modulo 2 MiB.

- For a BO bound at a 2 MiB-aligned GPU VA, the shifted ranges cannot
  use 2 MiB GPU pages, because xe_pt_hugepte_possible() needs the DMA
  address to be aligned where the VA is.

To check this, I traced the sg tables returned by xe_dma_buf_map() in
two tests on the second GPU: a probe that maps a 12 GiB host USM buffer
(run three times), and a copy test that copies 4 GiB + 4 MiB, 8 GiB and
12 GiB between host USM buffers and a device buffer:

- With v1, in one of the three 12 GiB probe runs, there was 8 KiB of
  padding after two consecutive 0x7ffff000 segments, and the last
  5.04 GiB of that buffer was shifted.

- With v2, TT input segments are capped at 0x7fe00000 on these GPUs. I
  checked all 12 traced tables of 4 GiB or more from the two tests. In
  every one of them, the DMA address minus the BO offset stayed
  constant modulo 2 MiB.

- The copy test passes at all three sizes with both versions.

In v2 I will also add the dma_max_mapping_size() versus
max_segment_size explanation to the commit message of patch 1, and
carry your Reviewed-by on patch 2.

Thanks again,
Bagus

Bagus sent from smartphone; apologize for brevity.

On Wed, Dec 9, 2026, 8:15=E2=80=AFPM Matthew Brost <matthew.brost@intel.com=
> wrote:

> On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay
> wrote:
> > From: Bagus Hanindhito <hanindhito@bagus.my.id>
> >
> > xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
> > drm_prime_pages_to_sg(), which merges physically contiguous pages into
> > segments of up to UINT_MAX & PAGE_MASK bytes. When the importer is
> > behind an IOMMU, iommu_dma_map_sg() pads segments so that none of them
> > crosses the importer's DMA segment boundary (4 GiB for PCI devices) and
> > adds the padding to the length of the previous segment. With segments
> > larger than 2 GiB this overflows the 32-bit sg->length.
> >
> > Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
> > overflows") the length wraps, iommu_map_sg() maps less than the
> > allocated IOVA range and the error path frees the IOVA range without
> > unmapping it. Every retry of the mapping then logs
> > "DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
> > that commit the mapping fails with -EINVAL. Either way a second GPU
> > cannot import the BO.
> >
> > This is the overflow that xe_sg_segment_size() already avoids for the
> > sg tables of xe's own TT mappings. Build the dma-buf sg table with
> > sg_alloc_table_from_pages_segment() and the segment size limit of the
> > importing device.
> >
> > Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
> > mode: an 8 GiB host USM allocation in a Level Zero context spanning bot=
h
> > GPUs, used from the second GPU, made VM_BIND on that GPU fail. With thi=
s
> > patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly t=
o
> > and from the second GPU, with no DMAR errors.
> >
> > Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs=
")
> > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
>
> I'm little confused by the problem here.
>
> Xe set dma-segment size here:
>
>  677 static int xe_set_dma_info(struct xe_device *xe)
>  678 {
>  679         unsigned int mask_size =3D xe->info.dma_mask_size;
>  680         int err;
>  681
>  682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->
> drm.dev));
>  683
>  684         err =3D dma_set_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
>  685         if (err)
>  686                 goto mask_err;
>  687
>  688         err =3D dma_set_coherent_mask(xe->drm.dev,
> DMA_BIT_MASK(mask_size));
>  689         if (err)
>  690                 goto mask_err;
>  691
>  692         return 0;
>  693
>  694 mask_err:
>  695         drm_err(&xe->drm, "Can't set DMA mask/consistent mask
> (%d)\n", err);
>  696         return err;
>  697 }
>
> And drm_prime_pages_to_sg should fish out this value, right?
>
>  850 struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
>  851                                        struct page **pages, unsigned
> int nr_pages)
>  852 {
>  853         struct sg_table *sg;
>  854         size_t max_segment =3D 0;
>  855         int err;
>  856
>  857         sg =3D kmalloc_obj(struct sg_table);
>  858         if (!sg)
>  859                 return ERR_PTR(-ENOMEM);
>  860
>  861         if (dev)
>  862                 max_segment =3D
> dma_max_mapping_size(drm_dev_dma_dev(dev));
>  863         if (max_segment =3D=3D 0)
>  864                 max_segment =3D UINT_MAX;
>  865         err =3D sg_alloc_table_from_pages_segment(sg, pages, nr_page=
s,
> 0,
>  866                                                 (unsigned
> long)nr_pages << PAGE_SHIFT,
>  867                                                 max_segment,
> GFP_KERNEL);
>  868         if (err) {
>  869                 kfree(sg);
>  870                 sg =3D ERR_PTR(err);
>  871         }
>  872         return sg;
>  873 }
>  874 EXPORT_SYMBOL(drm_prime_pages_to_sg);
>
> i.e., after Xe calls dma_set_max_seg_size, shouldn't
> dma_max_mapping_size return the same value as xe_sg_segment_size?
>
> Matt
>
> > ---
> >  drivers/gpu/drm/xe/xe_dma_buf.c | 24 +++++++++++++++++++-----
> >  1 file changed, 19 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c
> b/drivers/gpu/drm/xe/xe_dma_buf.c
> > index 90c9b90de..1339b0b48 100644
> > --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> > +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> > @@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct
> dma_buf_attachment *attach,
> >
> >       switch (bo->ttm.resource->mem_type) {
> >       case XE_PL_TT:
> > -             sgt =3D drm_prime_pages_to_sg(obj->dev,
> > -                                         bo->ttm.ttm->pages,
> > -                                         obj->size >> PAGE_SHIFT);
> > -             if (IS_ERR(sgt))
> > -                     return sgt;
> > +             sgt =3D kmalloc_obj(*sgt);
> > +             if (!sgt)
> > +                     return ERR_PTR(-ENOMEM);
> > +
> > +             /*
> > +              * Limit the segment size for the importer:
> iommu_dma_map_sg()
> > +              * pads segments so that none of them crosses the
> importer's DMA
> > +              * segment boundary, and the padding of a segment close t=
o
> 4 GiB
> > +              * overflows sg->length. See xe_sg_segment_size().
> > +              */
> > +             r =3D sg_alloc_table_from_pages_segment(sgt,
> bo->ttm.ttm->pages,
> > +                                                   obj->size >>
> PAGE_SHIFT, 0,
> > +                                                   obj->size,
> > +
>  xe_sg_segment_size(attach->dev),
> > +                                                   GFP_KERNEL);
> > +             if (r) {
> > +                     kfree(sgt);
> > +                     return ERR_PTR(r);
> > +             }
> >
> >               if (dma_map_sgtable(attach->dev, sgt, dir,
> >                                   DMA_ATTR_SKIP_CPU_SYNC))
> >
> > --
> > 2.51.0
> >
> >
>

--000000000000f9a49406624df0d8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div>Hi Matt,</div><div dir=3D"auto"><br></div><div =
dir=3D"auto">Thank you for the review, and for the Reviewed-by on patch 2.<=
/div><div dir=3D"auto"><br></div><div dir=3D"auto">On Wed, Dec 09, 2026 at =
08:15:09PM -0800, Matthew Brost wrote:</div><div dir=3D"auto">&gt; On Tue, =
Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay wrote:</div=
><div dir=3D"auto"><br></div><div dir=3D"auto">[commit message and diff tri=
mmed]</div><div dir=3D"auto"><br></div><div dir=3D"auto">&gt; I&#39;m littl=
e confused by the problem here.</div><div dir=3D"auto">&gt;</div><div dir=
=3D"auto">&gt; Xe set dma-segment size here:</div><div dir=3D"auto">&gt;</d=
iv><div dir=3D"auto">&gt;  677 static int xe_set_dma_info(struct xe_device =
*xe)</div><div dir=3D"auto">&gt;  678 {</div><div dir=3D"auto">&gt;  679   =
      unsigned int mask_size =3D xe-&gt;info.dma_mask_size;</div><div dir=
=3D"auto">&gt;  680         int err;</div><div dir=3D"auto">&gt;  681</div>=
<div dir=3D"auto">&gt;  682         dma_set_max_seg_size(xe-&gt;<a href=3D"=
http://drm.dev">drm.dev</a>, xe_sg_segment_size(xe-&gt;<a href=3D"http://dr=
m.dev">drm.dev</a>));</div><div dir=3D"auto"><br></div><div dir=3D"auto">Ye=
s, and that part works: dma_set_max_seg_size() stores the value in</div><di=
v dir=3D"auto">dev-&gt;dma_parms-&gt;max_segment_size, and dma_get_max_seg_=
size() reads it</div><div dir=3D"auto">back (include/linux/dma-mapping.h). =
On this machine it is 0x7ffff000</div><div dir=3D"auto">for both GPUs.</div=
><div dir=3D"auto"><br></div><div dir=3D"auto">&gt; And drm_prime_pages_to_=
sg should fish out this value, right?</div><div dir=3D"auto">&gt;</div><div=
 dir=3D"auto">[...]</div><div dir=3D"auto">&gt;  861         if (dev)</div>=
<div dir=3D"auto">&gt;  862                 max_segment =3D dma_max_mapping=
_size(drm_dev_dma_dev(dev));</div><div dir=3D"auto">&gt;  863         if (m=
ax_segment =3D=3D 0)</div><div dir=3D"auto">&gt;  864                 max_s=
egment =3D UINT_MAX;</div><div dir=3D"auto">&gt;  865         err =3D sg_al=
loc_table_from_pages_segment(sg, pages, nr_pages, 0,</div><div dir=3D"auto"=
>&gt;  866                                                 (unsigned long)n=
r_pages &lt;&lt; PAGE_SHIFT,</div><div dir=3D"auto">&gt;  867              =
                                   max_segment, GFP_KERNEL);</div><div dir=
=3D"auto">[...]</div><div dir=3D"auto">&gt;</div><div dir=3D"auto">&gt; i.e=
., after Xe calls dma_set_max_seg_size, shouldn&#39;t</div><div dir=3D"auto=
">&gt; dma_max_mapping_size return the same value as xe_sg_segment_size?</d=
iv><div dir=3D"auto"><br></div><div dir=3D"auto">Good question. The short a=
nswer is no: they are two separate limits,</div><div dir=3D"auto">and drm_p=
rime_pages_to_sg() only looks at the one that xe does not</div><div dir=3D"=
auto">set.</div><div dir=3D"auto"><br></div><div dir=3D"auto">dma_max_mappi=
ng_size() never looks at dma_parms. It asks the DMA</div><div dir=3D"auto">=
backend instead (kernel/dma/mapping.c):</div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (dma_map_direct(dev, ops))</=
div><div dir=3D"auto">=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 size =3D dma_direct_max_mapping_size(dev);</div><div dir=3D"auto">=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 else if (use_dma_iommu(dev))</div><div dir=3D"auto=
">=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 size =3D iommu_dm=
a_max_mapping_size(dev);</div><div dir=3D"auto"><br></div><div dir=3D"auto"=
>This is the largest single mapping the backend can handle. In the</div><di=
v dir=3D"auto">direct and IOMMU backends it is only limited when swiotlb bo=
unce</div><div dir=3D"auto">buffering is involved: iommu_dma_max_mapping_si=
ze() returns SIZE_MAX</div><div dir=3D"auto">unless the device is untrusted=
, and dma_direct_max_mapping_size()</div><div dir=3D"auto">returns SIZE_MAX=
 unless swiotlb bounces for the device.</div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">On this machine, the IOMMU is in DMA translation mode and b=
oth GPUs</div><div dir=3D"auto">are trusted, so dma_max_mapping_size() retu=
rns SIZE_MAX. At line 865,</div><div dir=3D"auto">that is passed to sg_allo=
c_table_from_pages_segment(), whose</div><div dir=3D"auto">max_segment argu=
ment is an unsigned int. That truncates it to</div><div dir=3D"auto">UINT_M=
AX, and sg_alloc_append_table_from_pages() aligns it down to</div><div dir=
=3D"auto">0xfffff000. So a single segment can be up to 4 GiB - 4 KiB long.<=
/div><div dir=3D"auto"><br></div><div dir=3D"auto">I also checked this on t=
he running kernel. A bpftrace probe on</div><div dir=3D"auto">dma_max_mappi=
ng_size() shows both values for the same device: it</div><div dir=3D"auto">=
returns SIZE_MAX, while dma_parms-&gt;max_segment_size is 0x7ffff000. The</=
div><div dir=3D"auto">result is the same for both GPUs.</div><div dir=3D"au=
to"><br></div><div dir=3D"auto">xe_sg_segment_size() itself shows that the =
two limits differ. It</div><div dir=3D"auto">starts from min(UINT_MAX, dma_=
max_mapping_size(dev)) and then halves</div><div dir=3D"auto">the result, t=
o 0x7ffff000 here. The comment in xe_bo.h gives the</div><div dir=3D"auto">=
reason: the padding in iommu_dma_map_sg() can overflow sg-&gt;length. xe</d=
iv><div dir=3D"auto">passes that halved value to dma_set_max_seg_size() at =
line 682 above,</div><div dir=3D"auto">but drm_prime_pages_to_sg() never re=
ads it. So the TT dma-buf export</div><div dir=3D"auto">path does not get t=
he cap that xe applies to its own TT sg tables.</div><div dir=3D"auto"><br>=
</div><div dir=3D"auto">Why the size matters: iommu_dma_map_sg() makes sure=
 that no segment</div><div dir=3D"auto">crosses the importer&#39;s segment =
boundary, which is 4 GiB here (the PCI</div><div dir=3D"auto">default). Whe=
n a segment would cross it, the IOVA of that segment is</div><div dir=3D"au=
to">moved up to the boundary, and the gap is added to the previous</div><di=
v dir=3D"auto">segment&#39;s 32-bit sg-&gt;length. With segments of up to 2=
 GiB - 4 KiB, a</div><div dir=3D"auto">segment plus its padding stays below=
 4 GiB. With segments close to</div><div dir=3D"auto">4 GiB, the sum can ov=
erflow.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Two more details=
:</div><div dir=3D"auto"><br></div><div dir=3D"auto">- The limit has to com=
e from the importer. drm_prime_pages_to_sg()</div><div dir=3D"auto">=C2=A0 =
takes it from the exporter&#39;s device, drm_dev_dma_dev(obj-&gt;dev), but<=
/div><div dir=3D"auto">=C2=A0 the table is mapped with dma_map_sgtable(atta=
ch-&gt;dev, ...), and the</div><div dir=3D"auto">=C2=A0 padding follows the=
 importer&#39;s dma_get_seg_boundary(). That is why</div><div dir=3D"auto">=
=C2=A0 the patch uses xe_sg_segment_size(attach-&gt;dev). With the two B70s=
</div><div dir=3D"auto">=C2=A0 here, both devices give the same value, so e=
ither would work on this</div><div dir=3D"auto">=C2=A0 machine, but they ne=
ed not be the same in general.</div><div dir=3D"auto"><br></div><div dir=3D=
"auto">- The IOMMU code does not fix this later. iommu_dma_map_sg() does</d=
iv><div dir=3D"auto">=C2=A0 consult max_segment_size, in __finalise_sg(): i=
t checks the limit</div><div dir=3D"auto">=C2=A0 before merging segments. B=
ut it has no step that splits a segment</div><div dir=3D"auto">=C2=A0 that =
is already too long. And the overflow happens before that, in</div><div dir=
=3D"auto">=C2=A0 the padding loop, where the overflows_type() and check_add=
_overflow()</div><div dir=3D"auto">=C2=A0 checks added by 1c8f6308e557 catc=
h it.</div><div dir=3D"auto"><br></div><div dir=3D"auto">These are the symp=
toms we saw in issue 9944 without the patch:</div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto">- On 6.17 (without 1c8f6308e557), the hung process was=
 in</div><div dir=3D"auto">=C2=A0 xe_vm_bind_ioctl -&gt; ... -&gt; xe_dma_b=
uf_map -&gt; iommu_dma_map_sg -&gt;</div><div dir=3D"auto">=C2=A0 intel_iom=
mu_map_pages, and the log was flooded with &quot;DMA PTE ...</div><div dir=
=3D"auto">=C2=A0 already set&quot; warnings.</div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto">- On drm-tip, the process was killed after 56 minutes.=
 A stack sample</div><div dir=3D"auto">=C2=A0 showed VM_BIND in xe_dma_buf_=
map(), building the sg table in</div><div dir=3D"auto">=C2=A0 drm_prime_pag=
es_to_sg().</div><div dir=3D"auto"><br></div><div dir=3D"auto">With the pat=
ches applied, the same tests pass (patch 1 on 6.17,</div><div dir=3D"auto">=
patches 1 and 2 on drm-tip).</div><div dir=3D"auto"><br></div><div dir=3D"a=
uto">One change for v2: I will round the limit down to a multiple of 2 MiB.=
</div><div dir=3D"auto">Sashiko pointed out a side effect of the v1 cap of =
0x7ffff000, and I</div><div dir=3D"auto">was able to confirm it:</div><div =
dir=3D"auto"><br></div><div dir=3D"auto">- The v1 cap can cause padding at =
a 4 GiB boundary that is not a</div><div dir=3D"auto">=C2=A0 multiple of 2 =
MiB. That padding shifts the DMA address relative to</div><div dir=3D"auto"=
>=C2=A0 the offset in the BO, modulo 2 MiB.</div><div dir=3D"auto"><br></di=
v><div dir=3D"auto">- For a BO bound at a 2 MiB-aligned GPU VA, the shifted=
 ranges cannot</div><div dir=3D"auto">=C2=A0 use 2 MiB GPU pages, because x=
e_pt_hugepte_possible() needs the DMA</div><div dir=3D"auto">=C2=A0 address=
 to be aligned where the VA is.</div><div dir=3D"auto"><br></div><div dir=
=3D"auto">To check this, I traced the sg tables returned by xe_dma_buf_map(=
) in</div><div dir=3D"auto">two tests on the second GPU: a probe that maps =
a 12 GiB host USM buffer</div><div dir=3D"auto">(run three times), and a co=
py test that copies 4 GiB + 4 MiB, 8 GiB and</div><div dir=3D"auto">12 GiB =
between host USM buffers and a device buffer:</div><div dir=3D"auto"><br></=
div><div dir=3D"auto">- With v1, in one of the three 12 GiB probe runs, the=
re was 8 KiB of</div><div dir=3D"auto">=C2=A0 padding after two consecutive=
 0x7ffff000 segments, and the last</div><div dir=3D"auto">=C2=A0 5.04 GiB o=
f that buffer was shifted.</div><div dir=3D"auto"><br></div><div dir=3D"aut=
o">- With v2, TT input segments are capped at 0x7fe00000 on these GPUs. I</=
div><div dir=3D"auto">=C2=A0 checked all 12 traced tables of 4 GiB or more =
from the two tests. In</div><div dir=3D"auto">=C2=A0 every one of them, the=
 DMA address minus the BO offset stayed</div><div dir=3D"auto">=C2=A0 const=
ant modulo 2 MiB.</div><div dir=3D"auto"><br></div><div dir=3D"auto">- The =
copy test passes at all three sizes with both versions.</div><div dir=3D"au=
to"><br></div><div dir=3D"auto">In v2 I will also add the dma_max_mapping_s=
ize() versus</div><div dir=3D"auto">max_segment_size explanation to the com=
mit message of patch 1, and</div><div dir=3D"auto">carry your Reviewed-by o=
n patch 2.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks again,=
</div><div dir=3D"auto">Bagus</div><div><br></div><div data-smartmail=3D"gm=
ail_signature">Bagus sent from smartphone; apologize for brevity.</div><br>=
<div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"=
gmail_attr">On Wed, Dec 9, 2026, 8:15=E2=80=AFPM Matthew Brost &lt;<a href=
=3D"mailto:matthew.brost@intel.com">matthew.brost@intel.com</a>&gt; wrote:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">On Tue, Dec 08, 2026 at 07:55:24PM =
+0000, Bagus Hanindhito via B4 Relay wrote:<br>
&gt; From: Bagus Hanindhito &lt;<a href=3D"mailto:hanindhito@bagus.my.id" t=
arget=3D"_blank" rel=3D"noreferrer">hanindhito@bagus.my.id</a>&gt;<br>
&gt; <br>
&gt; xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with<br>
&gt; drm_prime_pages_to_sg(), which merges physically contiguous pages into=
<br>
&gt; segments of up to UINT_MAX &amp; PAGE_MASK bytes. When the importer is=
<br>
&gt; behind an IOMMU, iommu_dma_map_sg() pads segments so that none of them=
<br>
&gt; crosses the importer&#39;s DMA segment boundary (4 GiB for PCI devices=
) and<br>
&gt; adds the padding to the length of the previous segment. With segments<=
br>
&gt; larger than 2 GiB this overflows the 32-bit sg-&gt;length.<br>
&gt; <br>
&gt; Without commit 1c8f6308e557 (&quot;iommu/dma: Catch scatterlist length=
<br>
&gt; overflows&quot;) the length wraps, iommu_map_sg() maps less than the<b=
r>
&gt; allocated IOVA range and the error path frees the IOVA range without<b=
r>
&gt; unmapping it. Every retry of the mapping then logs<br>
&gt; &quot;DMAR: ERROR: DMA PTE for vPFN 0x... already set&quot; once per p=
age. With<br>
&gt; that commit the mapping fails with -EINVAL. Either way a second GPU<br=
>
&gt; cannot import the BO.<br>
&gt; <br>
&gt; This is the overflow that xe_sg_segment_size() already avoids for the<=
br>
&gt; sg tables of xe&#39;s own TT mappings. Build the dma-buf sg table with=
<br>
&gt; sg_alloc_table_from_pages_segment() and the segment size limit of the<=
br>
&gt; importing device.<br>
&gt; <br>
&gt; Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation<=
br>
&gt; mode: an 8 GiB host USM allocation in a Level Zero context spanning bo=
th<br>
&gt; GPUs, used from the second GPU, made VM_BIND on that GPU fail. With th=
is<br>
&gt; patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly =
to<br>
&gt; and from the second GPU, with no DMAR errors.<br>
&gt; <br>
&gt; Fixes: dd08ebf6c352 (&quot;drm/xe: Introduce a new DRM driver for Inte=
l GPUs&quot;)<br>
&gt; Closes: <a href=3D"https://gitlab.freedesktop.org/drm/xe/kernel/-/issu=
es/9944" rel=3D"noreferrer noreferrer" target=3D"_blank">https://gitlab.fre=
edesktop.org/drm/xe/kernel/-/issues/9944</a><br>
&gt; Cc: <a href=3D"mailto:stable@vger.kernel.org" target=3D"_blank" rel=3D=
"noreferrer">stable@vger.kernel.org</a><br>
&gt; Signed-off-by: Bagus Hanindhito &lt;<a href=3D"mailto:hanindhito@bagus=
.my.id" target=3D"_blank" rel=3D"noreferrer">hanindhito@bagus.my.id</a>&gt;=
<br>
<br>
I&#39;m little confused by the problem here.<br>
<br>
Xe set dma-segment size here:<br>
<br>
=C2=A0677 static int xe_set_dma_info(struct xe_device *xe)<br>
=C2=A0678 {<br>
=C2=A0679=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int mask_size =3D xe-&g=
t;info.dma_mask_size;<br>
=C2=A0680=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int err;<br>
=C2=A0681<br>
=C2=A0682=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dma_set_max_seg_size(xe-&gt;<a h=
ref=3D"http://drm.dev" rel=3D"noreferrer noreferrer" target=3D"_blank">drm.=
dev</a>, xe_sg_segment_size(xe-&gt;<a href=3D"http://drm.dev" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">drm.dev</a>));<br>
=C2=A0683<br>
=C2=A0684=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D dma_set_mask(xe-&gt;<a h=
ref=3D"http://drm.dev" rel=3D"noreferrer noreferrer" target=3D"_blank">drm.=
dev</a>, DMA_BIT_MASK(mask_size));<br>
=C2=A0685=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
=C2=A0686=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto=
 mask_err;<br>
=C2=A0687<br>
=C2=A0688=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D dma_set_coherent_mask(xe=
-&gt;<a href=3D"http://drm.dev" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">drm.dev</a>, DMA_BIT_MASK(mask_size));<br>
=C2=A0689=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
=C2=A0690=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto=
 mask_err;<br>
=C2=A0691<br>
=C2=A0692=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0693<br>
=C2=A0694 mask_err:<br>
=C2=A0695=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0drm_err(&amp;xe-&gt;drm, &quot;C=
an&#39;t set DMA mask/consistent mask (%d)\n&quot;, err);<br>
=C2=A0696=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
=C2=A0697 }<br>
<br>
And drm_prime_pages_to_sg should fish out this value, right?<br>
<br>
=C2=A0850 struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,<br=
>
=C2=A0851=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 s=
truct page **pages, unsigned int nr_pages)<br>
=C2=A0852 {<br>
=C2=A0853=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct sg_table *sg;<br>
=C2=A0854=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0size_t max_segment =3D 0;<br>
=C2=A0855=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int err;<br>
=C2=A0856<br>
=C2=A0857=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sg =3D kmalloc_obj(struct sg_tab=
le);<br>
=C2=A0858=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!sg)<br>
=C2=A0859=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0retu=
rn ERR_PTR(-ENOMEM);<br>
=C2=A0860<br>
=C2=A0861=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dev)<br>
=C2=A0862=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max_=
segment =3D dma_max_mapping_size(drm_dev_dma_dev(dev));<br>
=C2=A0863=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (max_segment =3D=3D 0)<br>
=C2=A0864=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max_=
segment =3D UINT_MAX;<br>
=C2=A0865=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D sg_alloc_table_from_page=
s_segment(sg, pages, nr_pages, 0,<br>
=C2=A0866=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(unsigned long)nr_pages &lt;&lt; PAGE_SHI=
FT,<br>
=C2=A0867=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max_segment, GFP_KERNEL);<br>
=C2=A0868=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err) {<br>
=C2=A0869=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0kfre=
e(sg);<br>
=C2=A0870=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sg =
=3D ERR_PTR(err);<br>
=C2=A0871=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0872=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return sg;<br>
=C2=A0873 }<br>
=C2=A0874 EXPORT_SYMBOL(drm_prime_pages_to_sg);<br>
<br>
i.e., after Xe calls dma_set_max_seg_size, shouldn&#39;t<br>
dma_max_mapping_size return the same value as xe_sg_segment_size?<br>
<br>
Matt<br>
<br>
&gt; ---<br>
&gt;=C2=A0 drivers/gpu/drm/xe/xe_dma_buf.c | 24 +++++++++++++++++++-----<br=
>
&gt;=C2=A0 1 file changed, 19 insertions(+), 5 deletions(-)<br>
&gt; <br>
&gt; diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_d=
ma_buf.c<br>
&gt; index 90c9b90de..1339b0b48 100644<br>
&gt; --- a/drivers/gpu/drm/xe/xe_dma_buf.c<br>
&gt; +++ b/drivers/gpu/drm/xe/xe_dma_buf.c<br>
&gt; @@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct dm=
a_buf_attachment *attach,<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0switch (bo-&gt;ttm.resource-&gt;mem_type) {<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0case XE_PL_TT:<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sgt =3D drm_prime_pag=
es_to_sg(obj-&gt;dev,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0bo-&gt;ttm.ttm-&gt;pages,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0obj-&gt;size &gt;&gt; PAGE_SHIFT);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (IS_ERR(sgt))<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0return sgt;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sgt =3D kmalloc_obj(*=
sgt);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!sgt)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0return ERR_PTR(-ENOMEM);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Limit the segment =
size for the importer: iommu_dma_map_sg()<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * pads segments so t=
hat none of them crosses the importer&#39;s DMA<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * segment boundary, =
and the padding of a segment close to 4 GiB<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * overflows sg-&gt;l=
ength. See xe_sg_segment_size().<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0r =3D sg_alloc_table_=
from_pages_segment(sgt, bo-&gt;ttm.ttm-&gt;pages,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0obj-&gt;size &gt;&gt; PAGE_SHIFT, 0,<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0obj-&gt;size,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xe_sg_segment_size(attach-&gt;dev),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0GFP_KERNEL);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (r) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0kfree(sgt);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0return ERR_PTR(r);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dma_map_sgta=
ble(attach-&gt;dev, sgt, dir,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DMA_ATTR_SKIP_CPU_SY=
NC))<br>
&gt; <br>
&gt; -- <br>
&gt; 2.51.0<br>
&gt; <br>
&gt; <br>
</blockquote></div></div></div>

--000000000000f9a49406624df0d8--
