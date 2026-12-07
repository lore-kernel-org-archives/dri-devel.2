Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9DA606A330
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGoAJ+en
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8830E10E682;
	Mon,  7 Dec 2026 15:43:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E86110F440
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:43:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B1FA94129A;
 Mon,  7 Dec 2026 15:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E9F1F0093B;
 Mon,  7 Dec 2026 15:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796658206;
 bh=Ev5YnVV7WMBhQFTyhXJrxfYbyxV4pSClxpt5f4UCo1c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QGoAJ+enEuLayfWTRPHc+0oNOuhV0KZoSD3QU9e8/b32v8Rnv9mb2FkJmHN4IJ31v
 IAOJjRdY4SEtjosHn2fuqSIubes59tnFc1NY1b5wv6NwrwsaK621Jz3AG6PsI4Gskc
 oGeA/GZGCOCexuWVeZclRCD+TnuTnQ1IVR/IgvF0qdxn79MMVu0fGdJbX5xq7GVm0w
 RiGyN3elUpoJHM3t27z0rVEimPjO11IkxLgn0PcMBmdWK/ov2NqWbMgyHgehb5rqm5
 5CV4VT5XhoLWtvsi+0eCZTwnzTP5UUFl+SOINwRym1j0hTmbHsJ/Pnq+adXrpeyp8s
 s77wSjImBZnQg==
Message-ID: <sashiko-outbox-254381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/33] iommu/mtk_iommu: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-12-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-12-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:43:26 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommu/mtk_iommu: missing upper bound in
  mtk_iommu_iova_to_phys_length() clamp
- [Low] iommu/mtk_iommu: dead BIT_ULL(33) clamp and wrong 4GB-mode remap
  comment
--

commit bb39f19fb4890d606b7c098a709cd3a040bb06ad
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/mtk_iommu: implement iova_to_phys_length

This commit migrates MediaTek IOMMU from iova_to_phys to
iova_to_phys_length, passing mapped_length through from io-pgtable and
clamping it at BIT_ULL(33) during the 4GB-mode remap.

> diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
> index e3d471701c2fa..6f5a71bd18eb1 100644
> --- a/drivers/iommu/mtk_iommu.c
> +++ b/drivers/iommu/mtk_iommu.c
> @@ -858,17 +858,33 @@ static int mtk_iommu_sync_map(struct iommu_domain *=
domain, unsigned long iova,
>  	return 0;
>  }
> =20
> -static phys_addr_t mtk_iommu_iova_to_phys(struct iommu_domain *domain,
> -					  dma_addr_t iova)
> +static phys_addr_t mtk_iommu_iova_to_phys_length(struct iommu_domain *do=
main,
> +					  dma_addr_t iova,
> +					  dma_addr_t last_iova,
> +					  size_t *mapped_length)
>  {
>  	struct mtk_iommu_domain *dom =3D to_mtk_domain(domain);
>  	phys_addr_t pa;
> =20
> -	pa =3D dom->iop->iova_to_phys(dom->iop, iova);
> +	pa =3D dom->iop->iova_to_phys_length(dom->iop, iova, last_iova,
> +					    mapped_length);
> +	if (pa =3D=3D PHYS_ADDR_MAX)
> +		return PHYS_ADDR_MAX;
> +
>  	if (IS_ENABLED(CONFIG_PHYS_ADDR_T_64BIT) &&
>  	    dom->bank->parent_data->enable_4GB &&
> -	    pa >=3D MTK_IOMMU_4GB_MODE_REMAP_BASE)
> +	    pa >=3D MTK_IOMMU_4GB_MODE_REMAP_BASE) {
> +		/*
> +		 * The 4GB-mode remap clears bit 32, which acts as a uniform
> +		 * shift only while the whole reported run stays inside the
> +		 * bit-32 window [BIT(32), BIT(33)). Clamp @mapped_length so it
> +		 * never claims contiguity past BIT(33), where the shift would
> +		 * no longer map the tail of the run correctly.
> +		 */
> +		if (mapped_length && pa + *mapped_length > BIT_ULL(33))
> +			*mapped_length =3D BIT_ULL(33) - pa;
>  		pa &=3D ~BIT_ULL(32);
> +	}

[Severity: Medium]
Can BIT_ULL(33) - pa zero out or underflow *mapped_length when
pa >=3D BIT_ULL(33)?

Even with cfg.oas =3D 33 in 4GB mode, a multi-page mapping crossing 4 GiB c=
an
install PTEs with pa >=3D BIT_ULL(33): mtk_iommu_map() sets BIT_ULL(32) on =
the
start paddr, arm_v7s_map_pages() only checks cfg.oas before looping with
paddr +=3D pgsize, and iopte_to_paddr() decodes ARM_V7S_ATTR_MTK_PA_BIT33.

At pa =3D=3D BIT_ULL(33), *mapped_length becomes 0, hitting WARN_ON_ONCE(!l=
en)
in iommu_iova_to_phys_length().  Above BIT_ULL(33), size_t underflow causes
iommu_iova_to_phys_length() to skip its contiguity loop and report the full
range as contiguous, letting VFIO or iommufd unpin wrong PFNs.

Checking pa < BIT_ULL(33) in the 4GB-mode remap condition avoids both cases.

[Severity: Low]
Is the BIT_ULL(33) clamp needed here, and does the comment describe the
wrong 4GB-mode remap window?

For valid 33-bit cfg.oas entries, arm_v7s_iova_to_phys_length() only
reports one naturally aligned entry (at most 16 MiB), so the BIT_ULL(33)
clamp is dead code.  If meant for future multi-entry backends, it misses
the 5 GiB discontinuity at MTK_IOMMU_4GB_MODE_REMAP_BASE for Region E runs.

The comment also describes the bit-32-cleared window as [BIT(32), BIT(33)),
but this driver leaves Region E [4G, 5G) unshifted and only clears bit 32
on [MTK_IOMMU_4GB_MODE_REMAP_BASE, BIT(33)).  The commit message also omits
this clamping logic.

Either drop the clamp and comment, or clamp Region E runs at
MTK_IOMMU_4GB_MODE_REMAP_BASE, fix the comment window, and note the
clamping in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D11
