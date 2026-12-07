Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5068606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NM3xI6ji
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DB4D10F486;
	Mon,  7 Dec 2026 16:27:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C41A110F47F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:27:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7B1D741211;
 Mon,  7 Dec 2026 16:27:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4870A1F00936;
 Mon,  7 Dec 2026 16:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796660821;
 bh=0+MDG5K/bt3J7uOlc9KXwZ4/xVz+6lHJR+xmdGtGf/s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NM3xI6jiwM4LtJIu1e8qX5ihV9oXqfp/q+/T89orAnPhn08gl412JpTpucUFVSj4u
 mAFkQh8dx5hhwBDyhEkCFNWKY7wV2dYoGg8+MbajbFlsiEN6U8wR0EmZsZ7G3oNNqu
 4mtv6N2aooA4RokBlz675JRKZT0EmjPzsZoiIa2Svc7dpyLpLv9V42DUIflvQdX109
 eKpbpbzMUnqL/DN6h1dy67ojppgz8bseOE5xSAaslDqknYFf8QmGL+ld0Sjw5Cp/9E
 cwZr6zvcn/NRdWBgqbgW8mvrhNugApOTco3UEqsaTkpj1UTOz1yIAt+s0oWkJ6/tj2
 g/xzsyhA5MzaA==
Message-ID: <sashiko-outbox-254469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/33] iommu/msm: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-15-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-15-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:27:00 +0000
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
- [Medium] iommu/msm: 32-bit overflow/truncation in
  msm_iommu_iova_to_phys_length()
--

commit f861e609047b692a36f35d888facb049eeb4a9d9
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/msm: implement iova_to_phys_length

This commit replaces msm_iommu_iova_to_phys() with
msm_iommu_iova_to_phys_length() to report the contiguous length within the
current supersection or 4K page clamped to last_iova, returning
PHYS_ADDR_MAX on translation failure.

> diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
> index d79d5ff2a5517..abe9d4b6dbc70 100644
> --- a/drivers/iommu/msm_iommu.c
> +++ b/drivers/iommu/msm_iommu.c

[ ... ]

> @@ -558,13 +563,23 @@ static phys_addr_t msm_iommu_iova_to_phys(struct io=
mmu_domain *domain,
>  	par =3D GET_PAR(iommu->base, master->num);
> =20
>  	/* We are dealing with a supersection */
> -	if (GET_NOFAULT_SS(iommu->base, master->num))
> +	if (GET_NOFAULT_SS(iommu->base, master->num)) {
>  		ret =3D (par & 0xFF000000) | (va & 0x00FFFFFF);
> -	else	/* Upper 20 bits from PAR, lower 12 from VA */
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +					 SZ_16M - (va & (SZ_16M - 1)),
> +					 last_iova - va + 1);
> +	} else {
> +		/* Upper 20 bits from PAR, lower 12 from VA */
>  		ret =3D (par & 0xFFFFF000) | (va & 0x00000FFF);
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +					 SZ_4K - (va & (SZ_4K - 1)),
> +					 last_iova - va + 1);
> +	}

[Severity: Medium]
Can last_iova - va + 1 overflow or truncate to 0 in size_t here?

MSM_IOMMU only builds on 32-bit ARM where size_t is 32 bits, while the
domain aperture spans 0 to 0xFFFFFFFF.  For a full-aperture lookup
(va =3D 0, last_iova =3D 0xFFFFFFFF), last_iova - va + 1 wraps or truncates
to 0 in min_t(size_t, ...), setting *mapped_length to 0.

iommu_iova_to_phys_length() then hits WARN_ON_ONCE(!len) and fails the
valid translation with PHYS_ADDR_MAX.  iommu_iova_range_len(va, last_iova)
avoids this by saturating the inclusive range length at SIZE_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D14
