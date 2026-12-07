Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD15606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isFkRkT6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D48B10E5FF;
	Mon,  7 Dec 2026 18:35:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5406310E5FF
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:35:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B782C4474C;
 Mon,  7 Dec 2026 18:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8075E1F00936;
 Mon,  7 Dec 2026 18:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796668509;
 bh=aXn/3G2y6BpIEFY0u4fVF2hEtYIGw3NlcSqAvFLq4xw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=isFkRkT68Ap4ZbQQQyQ4687Avq2A2iNRNTgEQ+zp1p241j4ItccDBfrNDcQNjHUkD
 FkFIp9a0g1aVtYL8uddLWkWPp3SFpD95F+2aWaLiihBna7uasROj/fVTwiRdIUf6Km
 thWc79qh4cubGQxN9Xp9jniz9KtQr4Ymax5LBoHtzteLMq7VUucGOParyitwm9kz6T
 /YJV+SJiJuuVj+s/P3lAw7Wr7OcBcBqrMyz1rAc+mzmrKIBelakw2eyhhxqWB+oA5E
 JQ0soY1cU2FUrrlNuqWvM1QohNXuaOpk/H7D5qqhN+CswFBJcwiiL0luJp/V9/BGei
 hgdwjpvTi0YhQ==
Message-ID: <sashiko-outbox-254749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 20/33] iommu/sun50i: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-21-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-21-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:35:09 +0000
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
- [Low] iommu/sun50i: range length overflow in
  sun50i_iommu_iova_to_phys_length()
--

commit 3033d3ed3d13ec6ceb12e177d6af42223c379d71
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/sun50i: implement iova_to_phys_length

This commit replaces sun50i_iommu_iova_to_phys() with
sun50i_iommu_iova_to_phys_length(), returning PHYS_ADDR_MAX on failed
translations and reporting the mapped length up to the end of the 4 KiB
page clamped to last_iova.

> diff --git a/drivers/iommu/sun50i-iommu.c b/drivers/iommu/sun50i-iommu.c
> index acdccb7c9eefa..50e443e80baa9 100644
> --- a/drivers/iommu/sun50i-iommu.c
> +++ b/drivers/iommu/sun50i-iommu.c
> @@ -659,26 +659,38 @@ static size_t sun50i_iommu_unmap(struct iommu_domai=
n *domain, unsigned long iova
>  	return SZ_4K;
>  }
> =20
> -static phys_addr_t sun50i_iommu_iova_to_phys(struct iommu_domain *domain,
> -					     dma_addr_t iova)
> +static phys_addr_t
> +sun50i_iommu_iova_to_phys_length(struct iommu_domain *domain,
> +				 dma_addr_t iova,
> +				 dma_addr_t last_iova,
> +				 size_t *mapped_length)
>  {

[ ... ]

> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t,
> +				       SZ_4K - offset,
> +				       last_iova - iova + 1);

[Severity: Low]
Can last_iova - iova + 1 overflow or truncate to 0 here?

For a full-range query like [0, ~(dma_addr_t)0] (or [0, DMA_BIT_MASK(32)] on
32-bit builds), last_iova - iova + 1 wraps or narrows to 0 in min_t().  That
sets *mapped_length to 0, so iommu_iova_to_phys_length() hits
WARN_ON_ONCE(!len) and fails the translation with PHYS_ADDR_MAX.

Using iommu_iova_range_len(iova, last_iova) instead handles the full
inclusive range without wraparound or truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D20
