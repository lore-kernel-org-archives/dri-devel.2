Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC793606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQdxR3a8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B57210E03F;
	Mon,  7 Dec 2026 15:59:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E68B710F430
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:59:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B4C274238A;
 Mon,  7 Dec 2026 15:59:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9B31F00A10;
 Mon,  7 Dec 2026 15:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796659170;
 bh=9EigM9rLkk6pWRkg86DAomYFdozslhd3GLImxWZoW0I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aQdxR3a8kSF12trBS712TTQvEx58FdKqayO85V7Zs/xunW7htK87wV6H50teBzwn8
 IWsN839gEWqXGu4/ni7gTMdJOVYCv2qU7iea7tlG5n8NHxS9n63XHF6LZCyKQLMQvj
 60GVXXbGJzaIFb4U6KDZS/IjdO3lIl7mjv2kjsQeDVjSRiXguOjMLQb2U7VKKg+VT7
 aE/ii4/IE6frOiIB7je3NQU4F4CwJTiM/eXFfEwc1C0/2I4yTCGEhYsOcgEkkc6pnr
 fnn4izdb2TVSUDqN7bwC0FdVyRCnoaXDSankX8V3DdTWeC0+jGTnElapVrvkBZ7HLX
 /sPmWfnoQl2Rg==
Message-ID: <sashiko-outbox-254416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/33] iommu/exynos: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-13-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-13-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:59:30 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iommu/exynos: overflow and truncation in
  exynos_iommu_iova_to_phys_length()
--

commit df408a4bf89d7cfabd201e5fbc179502621b4a9d
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/exynos: implement iova_to_phys_length

This commit replaces exynos_iommu_iova_to_phys() with
exynos_iommu_iova_to_phys_length(), returning the contiguous mapped length
from iova within the matching page table entry clamped to last_iova, and
returning PHYS_ADDR_MAX on translation failure.

> diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
> index 7c337ba96a011..24be962e4c446 100644
> --- a/drivers/iommu/exynos-iommu.c
> +++ b/drivers/iommu/exynos-iommu.c
> @@ -1401,13 +1401,15 @@ static size_t exynos_iommu_unmap(struct iommu_dom=
ain *iommu_domain,
>  	return 0;
>  }
> =20
> -static phys_addr_t exynos_iommu_iova_to_phys(struct iommu_domain *iommu_=
domain,
> -					  dma_addr_t iova)
> +static phys_addr_t
> +exynos_iommu_iova_to_phys_length(struct iommu_domain *iommu_domain,
> +				    dma_addr_t iova, dma_addr_t last_iova,
> +				    size_t *mapped_length)
>  {
>  	struct exynos_iommu_domain *domain =3D to_exynos_domain(iommu_domain);
>  	sysmmu_pte_t *entry;
>  	unsigned long flags;
> -	phys_addr_t phys =3D 0;
> +	phys_addr_t phys =3D PHYS_ADDR_MAX;
> =20
>  	spin_lock_irqsave(&domain->pgtablelock, flags);
> =20
> @@ -1415,13 +1417,26 @@ static phys_addr_t exynos_iommu_iova_to_phys(stru=
ct iommu_domain *iommu_domain,
> =20
>  	if (lv1ent_section(entry)) {
>  		phys =3D section_phys(entry) + section_offs(iova);
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +					 SECT_SIZE - section_offs(iova),
> +					 last_iova - iova + 1);
>  	} else if (lv1ent_page(entry)) {
>  		entry =3D page_entry(entry, iova);
> =20
> -		if (lv2ent_large(entry))
> +		if (lv2ent_large(entry)) {
>  			phys =3D lpage_phys(entry) + lpage_offs(iova);
> -		else if (lv2ent_small(entry))
> +			if (mapped_length)
> +				*mapped_length =3D min_t(size_t,
> +						 LPAGE_SIZE - lpage_offs(iova),
> +						 last_iova - iova + 1);
> +		} else if (lv2ent_small(entry)) {
>  			phys =3D spage_phys(entry) + spage_offs(iova);
> +			if (mapped_length)
> +				*mapped_length =3D min_t(size_t,
> +						 SPAGE_SIZE - spage_offs(iova),
> +						 last_iova - iova + 1);
> +		}
>  	}

[Severity: Medium]
Can last_iova - iova + 1 overflow or truncate to 0 in all three mapping
branches?

When iova is 0 and last_iova is ~(dma_addr_t)0, last_iova - iova + 1 wraps
to 0.  On 32-bit ARM with CONFIG_ARCH_DMA_ADDR_T_64BIT, min_t(size_t, ...)
also casts the 64-bit dma_addr_t result to 32-bit size_t before comparing,
truncating [0, 0xffffffff] to 0 and narrowing larger ranges.

When *mapped_length is 0 on a valid translation, iommu_iova_to_phys_length()
triggers WARN_ON_ONCE(!len) and fails the lookup with PHYS_ADDR_MAX.

Using iommu_iova_range_len(iova, last_iova) avoids both the wraparound and
the 64-to-32-bit truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D12
