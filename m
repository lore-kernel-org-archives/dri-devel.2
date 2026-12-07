Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57964606A333
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVP9gwYo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD07910F461;
	Mon,  7 Dec 2026 16:11:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EDE510F461
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:10:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 00678410D5;
 Mon,  7 Dec 2026 16:10:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9611F01D5E;
 Mon,  7 Dec 2026 16:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796659852;
 bh=LqMBFkLHKAC6mKRXaRJmGe7rdp/i0YkyL95anRyJSTE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iVP9gwYooXf3boIfEeDGBD0b7JfAy5MrBCMGNx2dLjyCjJ5iAVfL14Afi8HwZ7Q/l
 2L+8NSMpuTtFZhwrO1NEwsKBozfPTbu7wsd7/aK3qmFczRtazE3Saz3TfkMxJhReh1
 mHRQt+dq2dfsN8zQwDx8amzeXOfNnjxaVg/FU9IMC1dKrfV8mB+qnJRy4FS5LojPFq
 5gfscDxE5Z4vidm3BaYYg/NQelLSo1arnpb9JExHMARH7QOumsxYVG0O4MKG/tup6H
 MZb7Q+DhWRdFjabR+OEPee87Aj6FTbYjXhbNZDk/T4Av19zolZ2tDAS0kLkfv8suYc
 8hiLEFD4NXvhw==
Message-ID: <sashiko-outbox-254433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/33] iommu/fsl_pamu: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-14-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-14-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:10:52 +0000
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
- [Medium] iommu/fsl_pamu: u64 wraparound in
  fsl_pamu_iova_to_phys_length()
--

commit a7d6a6af249a3ab94f477fb4f929d198792933ee
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/fsl_pamu: implement iova_to_phys_length

This commit replaces fsl_pamu_iova_to_phys() with
fsl_pamu_iova_to_phys_length() in the FSL PAMU IOMMU driver, reporting the
remaining contiguous bytes in the single identity-mapped aperture window
clamped to last_iova.

> diff --git a/drivers/iommu/fsl_pamu_domain.c b/drivers/iommu/fsl_pamu_dom=
ain.c
> index 9664ef9840d2c..70b6765167cb7 100644
> --- a/drivers/iommu/fsl_pamu_domain.c
> +++ b/drivers/iommu/fsl_pamu_domain.c
> @@ -169,12 +169,34 @@ static void attach_device(struct fsl_dma_domain *dm=
a_domain, int liodn, struct d
>  	spin_unlock_irqrestore(&device_domain_lock, flags);
>  }
> =20
> -static phys_addr_t fsl_pamu_iova_to_phys(struct iommu_domain *domain,
> -					 dma_addr_t iova)
> +static phys_addr_t fsl_pamu_iova_to_phys_length(struct iommu_domain *dom=
ain,
> +					   dma_addr_t iova,
> +					   dma_addr_t last_iova,
> +					   size_t *mapped_length)
>  {
>  	if (iova < domain->geometry.aperture_start ||
>  	    iova > domain->geometry.aperture_end)
> -		return 0;
> +		return PHYS_ADDR_MAX;
> +
> +	/*
> +	 * PAMU configures exactly one Primary PAACE entry per LIODN with the
> +	 * Multi-Window (MW) bit cleared and ATM =3D PAACE_ATM_WINDOW_XLATE,
> +	 * WBAL/TWBAL =3D 0. That is, every LIODN is backed by a single hardware
> +	 * mapping window of fixed size (1ULL << 36, i.e. 64GB, see
> +	 * pamu_config_ppaace()) performing an identity translation. The driver
> +	 * does not split this window into SPAACE sub-windows, so the entire
> +	 * aperture is one PAACE "PTE" entry. The mapping is an identity
> +	 * mapping, so the bytes starting at @iova are physically contiguous,
> +	 * report the remaining bytes of the window, clamped to @last_iova.
> +	 */
> +	if (mapped_length) {
> +		u64 remain =3D min_t(u64,
> +				   domain->geometry.aperture_end - iova + 1,
> +				   last_iova - iova + 1);
> +
> +		*mapped_length =3D (size_t)min_t(u64, remain, (u64)SIZE_MAX);
> +	}
> +
>  	return iova;
>  }

[Severity: Medium]
Can last_iova - iova + 1 wrap around to 0 when iova is 0 and last_iova is
U64_MAX?

fsl_pamu_domain_alloc() sets aperture_start to 0, so iova =3D 0 passes the
bounds check, and dma_addr_t is 64-bit under CONFIG_FSL_PAMU.  When
last_iova - iova + 1 overflows to 0, min_t() stores *mapped_length =3D 0
while returning 0 as the physical address.

iommu_iova_to_phys_length() then hits WARN_ON_ONCE(!len) and fails the
translation with PHYS_ADDR_MAX.  Using
iommu_iova_range_len(iova, min(domain->geometry.aperture_end, last_iova))
avoids the overflow and handles the SIZE_MAX clamp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D13
