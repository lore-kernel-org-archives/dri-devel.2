Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5F1606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv9IgkDz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00BD710E5D0;
	Mon,  7 Dec 2026 17:15:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA76610E5D0
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:15:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B0DD62315;
 Mon,  7 Dec 2026 17:15:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABFAA1F0093B;
 Mon,  7 Dec 2026 17:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796663750;
 bh=Wu/9ZiCOl55+vKvE/vErswzqgWdw568/pwAVZ9rYRQQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mv9IgkDznrw8Tw0d9ZGgj2abhsIRRRpSJ8GM60SVL5ia+oKMZE6H84EjyJkWbC86q
 ecDmn33plBUCjA8VIlGAlZZgeNTH7QtMxpMInz9NywxB6J14oT3jyAu12jUvBiZk6b
 4DkZmLMVWg8Zc4OB78kAasLF6TyA03TqUU5Z7VQdq3+tC2iddAgNqWbqRLfeBoo5XL
 3Htxyako+k6KofcfWTx66IG1LBoSSTx4tsy94RUy/UU3fPYhxn2IrPQ1Wk//xDRDOE
 mfoZjS8LkxaPptTLt1uQk3gkSScgTo62M4S03HTCdqnDN580glikNmwukdXt7q1kCS
 R5m3iYgtB6iXg==
Message-ID: <sashiko-outbox-254574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/33] iommu/omap: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-17-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-17-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:15:50 +0000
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
- [Medium] iommu/omap: length overflow/truncation in
  omap_iommu_iova_to_phys_length()
- [Low] iommu/omap: spurious bogus pte/pgd error logs on unmapped zero
  entries
--

commit c82460bfad8a32a26950b9c71194c39cabcd7cf1
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/omap: implement iova_to_phys_length

This commit replaces omap_iommu_iova_to_phys() with
omap_iommu_iova_to_phys_length(), returning the contiguous length within
the translating page-table entry clamped to last_iova and PHYS_ADDR_MAX on
translation failure.

> diff --git a/drivers/iommu/omap-iommu.c b/drivers/iommu/omap-iommu.c
> index 8231d7d6bb6a9..28b938486860f 100644
> --- a/drivers/iommu/omap-iommu.c
> +++ b/drivers/iommu/omap-iommu.c

[ ... ]

> @@ -1609,23 +1612,36 @@ static phys_addr_t omap_iommu_iova_to_phys(struct=
 iommu_domain *domain,
>  	iopgtable_lookup_entry(oiommu, da, &pgd, &pte);
> =20
>  	if (pte) {
> -		if (iopte_is_small(*pte))
> +		if (iopte_is_small(*pte)) {
>  			ret =3D omap_iommu_translate(*pte, da, IOPTE_MASK);
> -		else if (iopte_is_large(*pte))
> +			entry_size =3D IOPTE_SIZE;
> +		} else if (iopte_is_large(*pte)) {
>  			ret =3D omap_iommu_translate(*pte, da, IOLARGE_MASK);
> -		else
> -			dev_err(dev, "bogus pte 0x%x, da 0x%llx", *pte,
> -				(unsigned long long)da);
> +			entry_size =3D IOLARGE_SIZE;
> +		} else
> +			dev_err_ratelimited(dev, "bogus pte 0x%x, da 0x%llx",
> +					    *pte, (unsigned long long)da);
>  	} else {
> -		if (iopgd_is_section(*pgd))
> +		if (iopgd_is_section(*pgd)) {
>  			ret =3D omap_iommu_translate(*pgd, da, IOSECTION_MASK);
> -		else if (iopgd_is_super(*pgd))
> +			entry_size =3D IOSECTION_SIZE;
> +		} else if (iopgd_is_super(*pgd)) {
>  			ret =3D omap_iommu_translate(*pgd, da, IOSUPER_MASK);
> -		else
> -			dev_err(dev, "bogus pgd 0x%x, da 0x%llx", *pgd,
> -				(unsigned long long)da);
> +			entry_size =3D IOSUPER_SIZE;
> +		} else
> +			dev_err_ratelimited(dev, "bogus pgd 0x%x, da 0x%llx",
> +					    *pgd, (unsigned long long)da);
>  	}

[Severity: Low]
Can these else branches log spurious errors on normal unmapped entries?

Unmapped OMAP page-table slots are zero, so querying past the end of a
mapping in iommu_iova_to_phys_length() hits these paths and emits bogus
pte/pgd error messages even though PHYS_ADDR_MAX is the expected stop
condition.  Guarding the logs with if (*pte) and if (*pgd) would restrict
them to corrupt non-zero descriptors.

Also, the switch from dev_err() to dev_err_ratelimited() is not mentioned
in the commit message.

> =20
> +	/*
> +	 * The reported length is measured from @da to the end of the entry
> +	 * that translates it, clamped to @last_iova.
> +	 */
> +	if (mapped_length && entry_size)
> +		*mapped_length =3D min_t(size_t,
> +				       entry_size - (da & (entry_size - 1)),
> +				       last_iova - da + 1);

[Severity: Medium]
Can last_iova - da + 1 wrap or truncate to 0 here on 32-bit ARM?

omap_iommu_domain_alloc_paging() advertises the full 32-bit aperture
[0, 0xffffffff].  When da is 0 and last_iova is 0xffffffff,
last_iova - da + 1 wraps to 0 with 32-bit dma_addr_t, and min_t(size_t,
...) truncates 0x100000000ULL to 0 on ARM32 LPAE where size_t is 32 bits.

Setting *mapped_length to 0 causes iommu_iova_to_phys_length() to trigger
WARN_ON_ONCE(!len) and turn a valid translation into a PHYS_ADDR_MAX
failure.  Using iommu_iova_range_len(da, last_iova) avoids the overflow
and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D16
