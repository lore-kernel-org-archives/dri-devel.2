Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9B1606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 04:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLQj30sq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEE1E10E046;
	Wed, 16 Dec 2026 04:01:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0175110E046;
 Wed, 16 Dec 2026 04:01:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2795461F07;
 Wed, 16 Dec 2026 04:01:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B784D1F00936;
 Wed, 16 Dec 2026 04:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797393675;
 bh=Ez9xMGY0BY+utoe0i597IjYaA7RTpZO32st3P4gzRp4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NLQj30sqLmOQnOmZmRzkPVc8e/CkJageCA0i/aA8tBOsVjdBu7cjMvSjDPwScI4yM
 +yu8M/XE8qQ7bGlYiWUydRq9/y8p2zlwrq7a8exayunCjrbrkkDlLI9o2Hmm4lMVY/
 qyu090i3wUY2RlHCW8GQG9oc35tHleT5R1d/BQ47y+P6CafwAe/6gHlHWa9bYYn6CB
 e1Dc3RQJXUnb1Eqr7ZWPlBh4IDf+7cQMkWFfbDipSY/IfavUJk0yHgBJmnYZfZxS18
 +hW5vxaLkCbWO3B+mVz0pRERtH1h6RZQr2I61mQ8YO0e66ml/oe8oOO+p8Y3diWmyb
 8nXBBYZOfr73g==
Message-ID: <sashiko-outbox-272027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: "Bagus Hanindhito" <hanindhito@bagus.my.id>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:01:15 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/prime: drm_prime_pages_to_sg() checks exporter instead of
  importer limit
- [Medium] drm/prime: max_segment < PAGE_SIZE causes WARN_ON in
  drm_prime_pages_to_sg()
- [Medium] drm/prime: 64 KiB segment split breaks direct-DMA contiguous
  buffer importers
- [Medium] drm/prime: virtual and non-DMA devices clamped to 64 KiB with
  no opt-out
- [Medium] drm/prime: undisclosed 64 KiB clamping of local non-exported
  GEM allocations
- [Medium] drm/prime: 64 KiB clamp bloats sg tables and demotes GPU huge
  pages
--

commit 1b898717afbed1cc4234398e2f5f4e6b1202cbd0
Author: Bagus Hanindhito <hanindhito@bagus.my.id>

drm/prime: Respect the max segment size in drm_prime_pages_to_sg()

This commit updates drm_prime_pages_to_sg() to bound scatterlist segment
sizes by the smaller of dma_max_mapping_size() and dma_get_max_seg_size()
on the device's DMA device.

> Drivers that do not call dma_set_max_seg_size() get the default limit
> of 64 KiB, which is also the PCI default, so their exported sg tables
> can have more and smaller segments than before.

[Severity: Medium]
Does this change affect more than exported sg tables?

Several drivers that do not call dma_set_max_seg_size() use
drm_prime_pages_to_sg() for local, non-exported GEM allocations, such as
rockchip_gem_get_pages(), tegra_bo_get_pages(), and amdxdna_dma_map_bo()
via drm_gem_shmem_get_pages_sgt().  Those local allocations are now
clamped to 64 KiB segments as well, which the commit message does not
mention.

> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index e27bda3423ed0..e35274db71bc4 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -858,8 +858,17 @@ struct sg_table *drm_prime_pages_to_sg(struct drm_de=
vice *dev,
>  	if (!sg)
>  		return ERR_PTR(-ENOMEM);
> =20
> -	if (dev)
> -		max_segment =3D dma_max_mapping_size(drm_dev_dma_dev(dev));
> +	if (dev) {
> +		struct device *dma_dev =3D drm_dev_dma_dev(dev);

[Severity: Medium]
Should drm_prime_pages_to_sg() query the importer's attach->dev rather
than the exporter's drm_dev_dma_dev(dev)?

In drm_gem_map_dma_buf() and amdgpu_dma_buf_map(), the sg table built
from obj->dev is mapped for attach->dev.  An exporter using UINT_MAX
(such as amdgpu) still creates segments up to 4 GiB - PAGE_SIZE for a
>4 GiB buffer, so iommu_dma_map_sg() on xe still returns -EOVERFLOW.

Under direct DMA, this mismatch can also exceed an importer's smaller
segment or swiotlb limit.  Querying attach->dev instead, as
map_udmabuf() does, would match the device passed to dma_map_sgtable().

> +
> +		/*
> +		 * Respect both the largest mapping the DMA backend can handle
> +		 * (limited when swiotlb bounces) and the segment size limit
> +		 * that the driver sets with dma_set_max_seg_size().
> +		 */
> +		max_segment =3D min_not_zero(dma_max_mapping_size(dma_dev),
> +					   (size_t)dma_get_max_seg_size(dma_dev));
> +	}

[Severity: Medium]
Does clamping unconfigured exporters to 64 KiB break direct-DMA
importers that require contiguous buffers?

Splitting physically contiguous buffers larger than 64 KiB produces
multiple sg entries, and dma_direct_map_sg() maps them 1:1 without
coalescing.

Importers such as armada_gem_map_import() and non-IOMMU
tegra_vde_dmabuf_cache_map() then reject sgt->nents > 1 with -EINVAL,
and tegra_bo_pin() fails on buffers larger than 128 KiB because
sg_dma_count_chunks() miscounts three or more contiguous entries.

[Severity: Medium]
Can the 64 KiB default bloat sg tables and prevent 2 MiB GPU huge pages?

Splitting 2 MiB contiguous runs at 64 KiB expands scatterlist tables by
32x for unconfigured callers, including local mappings in amdxdna,
rockchip, and tegra.

Under direct DMA, dma_direct_map_sg() preserves the 64 KiB segment cap.
When xe or i915 imports those buffers, __xe_res_sg_next() ->
xe_pt_hugepte_possible() and i915_sg_dma_sizes() can no longer form
2 MiB GPU PTEs.

>  	if (max_segment =3D=3D 0)
>  		max_segment =3D UINT_MAX;

[Severity: Medium]
Does dma_get_max_seg_size() clamp virtual and non-DMA devices to 64 KiB
with no way to opt out?

Because dma_get_max_seg_size() returns SZ_64K whenever dev->dma_parms is
NULL, the max_segment =3D=3D 0 fallback to UINT_MAX becomes unreachable when
dev !=3D NULL.

Virtual faux_device drivers such as vgem and vkms, and non-DMA devices
with !dev->dma_mask, have dev->dma_parms =3D=3D NULL.  They are now clamped
to 64 KiB and cannot call dma_set_max_seg_size(), which hits
WARN_ON_ONCE(!dev->dma_parms) and returns.

>  	err =3D sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,

[Severity: Medium]
Can passing max_segment < PAGE_SIZE here trigger WARN_ON() and fail
allocation with -EINVAL?

On kernels with 256 KiB pages (such as CONFIG_PPC_256K_PAGES),
dma_get_max_seg_size() defaults to SZ_64K.  In
sg_alloc_append_table_from_pages(), ALIGN_DOWN(max_segment, PAGE_SIZE)
becomes 0, firing WARN_ON(max_segment < PAGE_SIZE) and returning -EINVAL.

Checking max_segment < PAGE_SIZE before calling
sg_alloc_table_from_pages_segment(), as drivers/dma-buf/udmabuf.c does,
would avoid the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm-prime-=
max-seg-v1-1-7d2d3894730b@bagus.my.id?part=3D1
