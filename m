Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0BE606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9hX78Ia
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 228B310E044;
	Mon,  7 Dec 2026 19:53:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E78E10E044
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:53:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD1F74497E;
 Mon,  7 Dec 2026 19:53:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982731F00A04;
 Mon,  7 Dec 2026 19:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796673194;
 bh=kgxbMZ2blxn0+m3ffsYDD7BPk9kdYfyXAwCE7Dtrwms=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E9hX78Iab1gX2rQbzRe4GFnwDPYX6jwY1aCAYgvV43A1++cfY5mzeCLJ8aCLY7qyz
 mUliPXuqjQZ44gCYiBdKqKh4UBQGmbzKqksW+tg9kqupEvUXnJ+qoh+A7ErJACQcnC
 J82QUWjXUf3/3NfIyDArstLxi+GJtYPZ4Wbm1uenH0s7pc/0WICLtWv3IEZ/K1q+/V
 r9CZXLeMxzh6EuOTKo39pBcMpvx3lrbxuL3kVJVO20S04PuOKLQYf5qWU7vSpZNSNK
 0eFqNYnEHkJ08WjR/e6QZ8E248LRHkMsgyWdngIHcA040XK7oQemoJKW+a0GzbFpoU
 X/8wVhDDpUGIw==
Message-ID: <sashiko-outbox-254943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 24/33] vfio: use iova_to_phys_length for efficient
 unmap and replay
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-25-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-25-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:53:14 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] vfio/type1: redundant walk and scan on generic_pt via
  iova_to_phys_length()
- [Medium] vfio/type1: 4KB stride amplification in vfio_unmap_unpin()
  and replay
- [Low] vfio/type1: duplicated iommu_iova_to_phys_length() clamping
  boilerplate
--

commit 7cf31d13d6d756b985eee7e233c759d8ce101798
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

vfio: use iova_to_phys_length for efficient unmap and replay

This commit replaces the per-page iommu_iova_to_phys() merging loops in
vfio_unmap_unpin() and vfio_iommu_replay() with
iommu_iova_to_phys_length().

> diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_ty=
pe1.c
> index f7addfbe1aab4..454465d2bac14 100644
> --- a/drivers/vfio/vfio_iommu_type1.c
> +++ b/drivers/vfio/vfio_iommu_type1.c
> @@ -1181,26 +1181,36 @@ static long vfio_unmap_unpin(struct vfio_iommu *i=
ommu, struct vfio_dma *dma,
> =20
>  	iommu_iotlb_gather_init(&iotlb_gather);
>  	while (pos < dma->size) {
> -		size_t unmapped, len;
> -		phys_addr_t phys, next;
> +		size_t unmapped, len =3D 0;
> +		phys_addr_t phys;
>  		dma_addr_t iova =3D dma->iova + pos;
> =20
> -		phys =3D iommu_iova_to_phys(domain->domain, iova);
> -		if (WARN_ON(!phys)) {
> -			pos +=3D PAGE_SIZE;
> -			continue;
> -		}
> -
>  		/*
>  		 * To optimize for fewer iommu_unmap() calls, each of which
>  		 * may require hardware cache flushing, try to find the
> -		 * largest contiguous physical memory chunk to unmap.
> +		 * largest contiguous physical memory chunk to unmap.  The
> +		 * core reports both the physical address and the length of
> +		 * the largest physically contiguous chunk starting at iova,
> +		 * bounded by the end of the dma range, in a single page
> +		 * table walk, so there is no need to open code the merging
> +		 * of following pages here.
>  		 */
> -		for (len =3D PAGE_SIZE; pos + len < dma->size; len +=3D PAGE_SIZE) {
> -			next =3D iommu_iova_to_phys(domain->domain, iova + len);
> -			if (next !=3D phys + len)
> -				break;
> +		phys =3D iommu_iova_to_phys_length(domain->domain, iova,
> +						 dma->iova + dma->size - 1,
> +						 &len);

[Severity: Medium]
Does this trigger a redundant page-table walk and leaf scan at every
physical discontiguity on generic_pt IOMMUs?

On generic_pt drivers (such as Intel VT-d and AMD IOMMU), the first call
into __do_iova_to_phys_length() already scans sibling leaf PTEs and stops
at the first physical discontiguity.  Back in iommu_iova_to_phys_length(),
the loop cannot distinguish that from a leaf-table boundary, so while
len < range_len it calls domain->ops->iova_to_phys_length() again with a
non-NULL &next_len.

That second walk scans all contiguous leaf PTEs of the next chunk (up to
512 entries) only for iommu_iova_to_phys_length() to see
next_phys !=3D phys + len and discard both results, after which the next
VFIO iteration repeats the same walk and scan.  On fragmented 4KB
mappings, vfio_unmap_unpin() and vfio_iommu_replay() still do two walks
per page while doubling leaf PTE loads.

[Severity: Medium]
Can delegating the stride to iommu_iova_to_phys_length() cause a
performance regression when the IOMMU page size is smaller than the host
PAGE_SIZE?

VFIO pins and maps at host PAGE_SIZE granularity even when
vfio_update_pgsize_bitmap() accepts sub-PAGE_SIZE IOMMU pages, so the old
loop stepped by PAGE_SIZE and needed one lookup per host page.
iommu_iova_to_phys_length() advances by the driver's single-entry length
instead, which is 4KB for arm_lpae_iova_to_phys_length() on 4KB-granule
tables and hardcoded to SZ_4K in arm_smmu_iova_to_phys_length() for
hardware ATOS translations.

On a 64KB host kernel (CONFIG_ARM64_64K_PAGES), each 64KB host page now
triggers 16 page-table walks (or 16 hardware ATOS MMIO translations,
spinlock acquisitions, and runtime PM refcount cycles on arm-smmu)
instead of one.

> +		if (WARN_ON_ONCE(phys =3D=3D PHYS_ADDR_MAX)) {
> +			/* Skip the failed page and keep cleaning the rest. */
> +			pos +=3D PAGE_SIZE;
> +			continue;
>  		}
> +		/*
> +		 * Keep the unmap length page aligned, as VFIO requires,
> +		 * and never let a bogus length make the loop spin.
> +		 */
> +		if (WARN_ON_ONCE(!len || len < PAGE_SIZE))
> +			len =3D PAGE_SIZE;
> +		else
> +			len &=3D PAGE_MASK;

[Severity: Low]
Could this lookup and length-clamping logic be extracted into a small
static helper?

The same pattern is repeated in both loops of vfio_iommu_replay().  All
three copies have a redundant zero check (!len || len < PAGE_SIZE is
equivalent to len < PAGE_SIZE for unsigned size_t, and
iommu_iova_to_phys_length() already warns and returns PHYS_ADDR_MAX on a
zero length), and the two copies in vfio_iommu_replay() have already
drifted by omitting WARN_ON_ONCE() when clamping a bogus sub-PAGE_SIZE
length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D24
