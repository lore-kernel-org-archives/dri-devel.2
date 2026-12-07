Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A61D606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJwQZ1VM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70DB510E272;
	Mon,  7 Dec 2026 17:37:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 805C510E431
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:37:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CA9860DF4;
 Mon,  7 Dec 2026 17:37:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172D11F00936;
 Mon,  7 Dec 2026 17:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796665049;
 bh=B2sicurG2IcsSsOort9Dt32u3yalo8h2wHiqGqaqvwg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gJwQZ1VMuP7TFGEhQ/xfiuAqz/if6U9Cq1cBKFDn0WGhixtJeGL/inpHxpNKbhpcx
 IH1Vsiws2fJt+fcbmV2xnSIEfJKrkaEnleCyuV2Vw93I7EeUCFniZ8AOsMG1gf+3nI
 x7DFpGu7BUJFnH/OJdz9296qL2f4lN55I9k7PIaOMv4yP6cfK3x4QSPclCsC3nvG18
 xVcrxvX1vcGAeR0iF/ELx+dWXuZSlPoVjy0SdI/E2cRy/+33x963mWqNFupetMLmqJ
 vDygQTHzXp9gwHiDcgHN3VlHgbo8pfPCYaBnXvnvJRUm0Y8fEBI+GGFEW391vg6LnC
 VeaXgN8aFqUfA==
Message-ID: <sashiko-outbox-254623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/33] iommu/rockchip: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-18-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-18-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:37:28 +0000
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
- [Medium] iommu/rockchip: overflow/truncation in
  rk_iommu_iova_to_phys_length()
--

commit ffa6adfbfd79105db35fd7ce7fc0c83dbacdeb92
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/rockchip: implement iova_to_phys_length

This commit replaces rk_iommu_iova_to_phys() with
rk_iommu_iova_to_phys_length(), returning PHYS_ADDR_MAX on translation
failure and reporting the contiguous mapped length within the page clamped
to last_iova.

> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iomm=
u.c
> index 1fa3110b142ad..8ec74350c23ff 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c

[ ... ]

> @@ -681,6 +683,15 @@ static phys_addr_t rk_iommu_iova_to_phys(struct iomm=
u_domain *domain,
>  		goto out;
> =20
>  	phys =3D rk_domain->rk_ops->pt_address(pte) + rk_iova_page_offset(iova);
> +
> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t,
> +				       SPAGE_SIZE - rk_iova_page_offset(iova),
> +				       last_iova - iova + 1);

[Severity: Medium]
Can last_iova - iova + 1 wrap or truncate to 0 here?

rk_iommu_domain_alloc_paging() advertises the full 32-bit aperture [0,
DMA_BIT_MASK(32)].  On 32-bit ARM, querying [0, 0xffffffff] makes
last_iova - iova + 1 wrap to 0 (or truncate 0x100000000ULL to 0 in
min_t(size_t, ...) with 64-bit dma_addr_t), setting *mapped_length to 0.

iommu_iova_to_phys_length() then hits WARN_ON_ONCE(!len) and fails the
valid translation with PHYS_ADDR_MAX.  Clamping against
iommu_iova_range_len(iova, last_iova) instead avoids both the wraparound
and narrowing truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D17
