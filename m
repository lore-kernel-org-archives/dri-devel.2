Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0B5606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSSmMwiH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0C6010EB20;
	Tue,  8 Dec 2026 20:15:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A951610EB20;
 Tue,  8 Dec 2026 20:15:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5CEBC44F30;
 Tue,  8 Dec 2026 20:15:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249091F0092B;
 Tue,  8 Dec 2026 20:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796760940;
 bh=+WyMg8OKe71/JKH3Wh3RMoYvsYaJNu8a2WhIhod1ifU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gSSmMwiHMnJ25t10TVJt2leDItRMMQRACuvrJZ0XVVs/oJcssKLg/QtQxCQ6JLHv9
 BO6f6M6/8vJuCDk/HG9sLij0OlbAnH2BJdpE1op7bBCZY4ba72p9G0XiPfy1U7pD52
 t9x70sfCarwPSEscVNsTo5+zRVb+Jnsr47VTFvLpDTJWUKEjMRisrKMvn/hhNWyF2R
 yoVQ3LzQd0FihiYMvBnNHXbbK2q0awVpiZMZ97wsMmsdmd7dGZv8s3xl0GIDmWthfJ
 992L7Mm1areqIKnp9PbRwUGR/w29OqXYqmE/W3rkCpeYBqVjg4EI15cfK+/Wk6oF1M
 3hAg3f9QFdqxA==
Message-ID: <sashiko-outbox-257397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/xe: Limit the sg segment size of dma-buf
 mappings of TT BOs
To: "Bagus Hanindhito" <hanindhito@bagus.my.id>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
 <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 20:15:39 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: 0x7ffff000 sg cap in xe_dma_buf_map() demotes huge
  pages to 4 KiB
- [Low] drm/xe: commit message misstates 1c8f6308e557 error code as
  -EINVAL
--

commit 6c3bddd11bf01e22769503713fc684a633928553
Author: Bagus Hanindhito <hanindhito@bagus.my.id>

drm/xe: Limit the sg segment size of dma-buf mappings of TT BOs

This commit replaces drm_prime_pages_to_sg() in xe_dma_buf_map() with
sg_alloc_table_from_pages_segment() using xe_sg_segment_size(attach->dev)
to bound scatterlist segment sizes for exported XE_PL_TT BOs.

> "DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
> that commit the mapping fails with -EINVAL. Either way a second GPU
> cannot import the BO.

[Severity: Low]
Does the mapping actually fail with -EINVAL?  Commit 1c8f6308e557
("iommu/dma: Catch scatterlist length overflows") returns -EOVERFLOW
from iommu_dma_map_sg(), which __dma_map_sg_attrs() converts to -EIO
after a WARN_ON_ONCE(), and xe_dma_buf_map() turns any dma_map_sgtable()
failure into -EBUSY.

> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_=
buf.c
> index 90c9b90de552c..1339b0b488343 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct dma_b=
uf_attachment *attach,
> =20
>  	switch (bo->ttm.resource->mem_type) {
>  	case XE_PL_TT:
> -		sgt =3D drm_prime_pages_to_sg(obj->dev,
> -					    bo->ttm.ttm->pages,
> -					    obj->size >> PAGE_SHIFT);
> -		if (IS_ERR(sgt))
> -			return sgt;
> +		sgt =3D kmalloc_obj(*sgt);
> +		if (!sgt)
> +			return ERR_PTR(-ENOMEM);
> +
> +		/*
> +		 * Limit the segment size for the importer: iommu_dma_map_sg()
> +		 * pads segments so that none of them crosses the importer's DMA
> +		 * segment boundary, and the padding of a segment close to 4 GiB
> +		 * overflows sg->length. See xe_sg_segment_size().
> +		 */
> +		r =3D sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
> +						      obj->size >> PAGE_SHIFT, 0,
> +						      obj->size,
> +						      xe_sg_segment_size(attach->dev),
> +						      GFP_KERNEL);

[Severity: Medium]
Can passing xe_sg_segment_size(attach->dev) here demote IOMMU and GPU
huge pages to 4 KiB on multi-GiB contiguous TT BOs?

xe_sg_segment_size() returns round_down(0xffffffff / 2, PAGE_SIZE) =3D
0x7ffff000 (4 KiB short of 2 GiB).  For a >4 GiB contiguous BO under an
IOMMU, two 0x7ffff000 segments span 0xffffe000, so iommu_dma_map_sg()
inserts 8 KiB of IOVA padding at the 4 GiB PCI segment boundary.

That +8 KiB shift misaligns IOVA against physical address and GPU VA
across the next 4 GiB, so iommu_pgsize() falls back to 4 KiB IOMMU PTEs
and xe_pt_hugepte_possible() / xe_pt_scan_64K() on an importing xe GPU
reject 1 GiB, 2 MiB, and 64 KiB PTEs.

On 2 GiB to <4 GiB contiguous BOs, splitting at 0x7ffff000 also blocks
1 GiB huge PTEs on the second gigabyte because xe_set_dma_info() caps
max_segment_size at 0x7ffff000, preventing __finalise_sg() from
re-merging the segments.

xe_sg_segment_size() also halves smaller dma_max_mapping_size() limits
such as SWIOTLB's 256 KiB.

Capping at round_down(min_t(size_t, SZ_2G, dma_max_mapping_size(dev)),
PAGE_SIZE) (as xe_ttm_vram_mgr_alloc_sgt() does) still avoids 32-bit
sg->length overflow while aligning two segments cleanly to 4 GiB with no
padding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-xe-dmabuf-=
segsize-v1-0-e2c3d54001b5@bagus.my.id?part=3D1
