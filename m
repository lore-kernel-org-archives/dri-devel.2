Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF52606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDh8NW/v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06F1A10E638;
	Mon,  7 Dec 2026 18:56:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B4E910E638
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:56:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 83DAD60D4A;
 Mon,  7 Dec 2026 18:56:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FBBD1F0093B;
 Mon,  7 Dec 2026 18:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796669784;
 bh=2GM3MaKaWauN72PmIr/HiOxNhlaz9jL9ZGohN+XXAmI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LDh8NW/vUm2/fJwlAIsRxKSU9lMeQ9sHARE0j07Vr3fOOxA0SSF7ocTR5Uz+X+8Ms
 54fbqkWpGUSSRV3LLn1YHACRnvZZeeyuHmVdz0jqRLkp0GPpMmzq5GKZjcsJxC+k4+
 zhOx6ICcExv8HakAtuyXT7VCIKHkzjYJlQZBZ8QelTPvnaBo5MExug30viITdYbykS
 0N0TKGcxVuFKPBtAJVJwkBVdB62+Y5zSGD491P9Us9XISAERPhTUTfOt1S6ToeyJ1y
 4WVnobfD6xjujOOakAmbDACSDqWm3sASc0aMO+PkUt5w6KvIgEUx2GucRhOyJ0ZNF/
 AhpTaojO3uE6Q==
Message-ID: <sashiko-outbox-254802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/33] iommu/tegra-smmu: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-22-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-22-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:56:23 +0000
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
- [Medium] iommu/tegra-smmu: length wraparound in
  tegra_smmu_iova_to_phys_length()
--

commit 3afa0624f5ea670306a5b701c4789cf467273113
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/tegra-smmu: implement iova_to_phys_length

This commit replaces tegra_smmu_iova_to_phys() with
tegra_smmu_iova_to_phys_length() to return the mapped contiguous length
clamped to last_iova and PHYS_ADDR_MAX on translation failure.

> diff --git a/drivers/iommu/tegra-smmu.c b/drivers/iommu/tegra-smmu.c
> index c7e407d741577..8c0a73bb5dec7 100644
> --- a/drivers/iommu/tegra-smmu.c
> +++ b/drivers/iommu/tegra-smmu.c
> @@ -803,21 +803,33 @@ static size_t tegra_smmu_unmap(struct iommu_domain =
*domain, unsigned long iova,
>  	return size;
>  }
> =20
> -static phys_addr_t tegra_smmu_iova_to_phys(struct iommu_domain *domain,
> -					   dma_addr_t iova)
> +static phys_addr_t tegra_smmu_iova_to_phys_length(struct iommu_domain *d=
omain,
> +						  dma_addr_t iova,
> +						  dma_addr_t last_iova,
> +						  size_t *mapped_length)
>  {
>  	struct tegra_smmu_as *as =3D to_smmu_as(domain);
>  	unsigned long pfn;
> +	unsigned long offset =3D SMMU_OFFSET_IN_PAGE(iova);
>  	dma_addr_t pte_dma;
>  	u32 *pte;
> =20
>  	pte =3D tegra_smmu_pte_lookup(as, iova, &pte_dma);
>  	if (!pte || !*pte)
> -		return 0;
> +		return PHYS_ADDR_MAX;
> =20
>  	pfn =3D *pte & as->smmu->pfn_mask;
> =20
> -	return SMMU_PFN_PHYS(pfn) + SMMU_OFFSET_IN_PAGE(iova);
> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t,
> +				       SZ_4K - offset,
> +				       last_iova - iova + 1);

[Severity: Medium]
Can last_iova - iova + 1 wrap or truncate to 0 here?

tegra_smmu_domain_alloc_paging() configures the aperture as [0, 0xffffffff],
so a full-aperture query with iova =3D 0 and last_iova =3D 0xffffffff produ=
ces 0
after the size_t cast on 32-bit Tegra builds.  iommu_iova_to_phys_length()
then hits WARN_ON_ONCE(!len) and fails the translation with PHYS_ADDR_MAX.

Using iommu_iova_range_len(iova, last_iova) instead of last_iova - iova + 1
avoids the overflow and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D21
