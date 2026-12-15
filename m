Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429D6606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaw+0FVR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A795C10FFE4;
	Tue, 15 Dec 2026 15:09:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A14D10FFFB;
 Tue, 15 Dec 2026 15:09:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F530457DA;
 Tue, 15 Dec 2026 15:09:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97831F01568;
 Tue, 15 Dec 2026 15:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347350;
 bh=XLFW4rMa1z1vkD+zy+1+Wwk3yWJaHMB5i/ZX3qinjM4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Uaw+0FVREhb+G6ZC7uoe/A9qrkEgF8KAavDP0ORAFiXrldhio/CM03EDogoKzdwbP
 IgHex8zWBZ/q9N6plTcAizMMxnJxQCSOTEvdAzSZ5tQvVgpi4+/1F/WDYJUqoqHyA+
 sZteEYmGrpzjHVe7tURj5hXvOgrFR9mMQnvz4TBTO9Tr793d5o36mpTwcLjoTldDdH
 vYcpfNTvp6JZwjvVkcm0JK6k1lN0DNUS/e7CBkOORlXCGCzxK5qseRy7SRRZkET46O
 F0xZFQEHSGZdTTZYJ9SDy9AaNRX0lDwT8fIrTTU29dcaTF0hYqj/SAB1+2JRMyM6om
 UTw156iFpXeOA==
Message-ID: <sashiko-outbox-270910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/xe: Limit the sg segment size of dma-buf
 mappings of TT BOs
To: "Bagus Hanindhito" <hanindhito@bagus.my.id>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id>
References: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
 <20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:09:10 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: 2 MiB max_seg rounding in xe_dma_buf_map() demotes 1
  GiB huge pages
--

commit 52967abeacc226f8d81f505c912222498af1a14a
Author: Bagus Hanindhito <hanindhito@bagus.my.id>

drm/xe: Limit the sg segment size of dma-buf mappings of TT BOs

This commit replaces drm_prime_pages_to_sg() in xe_dma_buf_map() with
sg_alloc_table_from_pages_segment(), capping the segment size using
xe_sg_segment_size(attach->dev) rounded down to 2 MiB.

> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_=
buf.c
> index 90c9b90de552c..25961d8ee7af8 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c

[ ... ]

> @@ -138,11 +139,34 @@ static struct sg_table *xe_dma_buf_map(struct dma_b=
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
> +		 * iommu_dma_map_sg() pads segments so that none of them crosses
> +		 * the importer's DMA segment boundary, and the padding of a
> +		 * segment close to 4 GiB can overflow sg->length. Limit the
> +		 * segments to xe_sg_segment_size() of the importer instead of
> +		 * the dma_max_mapping_size() that drm_prime_pages_to_sg() uses.
> +		 *
> +		 * Also round the limit down to 2 MiB. Otherwise the padding after
> +		 * full-size segments can be a non-multiple of 2 MiB, which shifts
> +		 * the DMA addresses of the rest of the BO off their 2 MiB phase
> +		 * and rules out 2 MiB GPU pages for it in the importer.
> +		 */
> +		max_seg =3D xe_sg_segment_size(attach->dev);
> +		if (max_seg >=3D SZ_2M)
> +			max_seg =3D round_down(max_seg, SZ_2M);
> +		r =3D sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
> +						      obj->size >> PAGE_SHIFT, 0,
> +						      obj->size,
> +						      max_seg,
> +						      GFP_KERNEL);

[Severity: Medium]
Does rounding max_seg down to 2 MiB demote 1 GiB huge pages on large
contiguous TT BOs?

On PCIe devices where dma_max_mapping_size() returns SIZE_MAX,
xe_sg_segment_size() returns 0x7ffff000, making max_seg 0x7fe00000 (2 GiB
minus 2 MiB).  A contiguous 2 GiB run is split into 0x7fe00000 and 0x200000,
which __finalise_sg() cannot re-merge under xe's 0x7ffff000 max_segment_siz=
e.

Because __xe_res_sg_next() does not coalesce adjacent segments,
xe_pt_hugepte_possible() sees 0x3fe00000 bytes remaining at the 1 GiB mark
and demotes [1 GiB, 2 GiB) from 1 GiB to 2 MiB GPU PTEs.

For BOs larger than 4 GiB, two 0x7fe00000 segments fall 4 MiB short of 4 Gi=
B,
so iommu_dma_map_sg() inserts 4 MiB of IOVA padding.  That +4 MiB shift
blocks 1 GiB IOMMU superpages in iommu_pgsize() and fails the 1 GiB alignme=
nt
check in xe_pt_hugepte_possible() for the rest of the BO.

Separately, calling xe_sg_segment_size() unconditionally halves smaller
dma_max_mapping_size() limits such as SWIOTLB (e.g. 256 KiB to 128 KiB),
even when far below 32-bit sg->length overflow.

Rounding max_seg down to SZ_1G when max_seg >=3D SZ_1G, or capping
xe_sg_segment_size() at SZ_2G instead of halving dma_max_mapping_size(),
would eliminate the padding, preserve 1 GiB huge pages, and keep SWIOTLB
limits intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-xe-dmabuf-=
segsize-v2-0-bfeb50d8494d@bagus.my.id?part=3D1
