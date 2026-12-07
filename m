Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E7E606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knk2bwQr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6BF8F10E43A;
	Mon,  7 Dec 2026 19:38:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 355C010E43A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:38:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E1AB343ACB;
 Mon,  7 Dec 2026 19:38:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54D11F00A11;
 Mon,  7 Dec 2026 19:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796672280;
 bh=d2l0ZIkVIPRqjCembngO2VdJadrSPuA36yttqiNCG5I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Knk2bwQr+mdyEaqLMvsh11GJnQw0n6BhD41kDoNPs5QgA/htbThdFI0e06oTOW39j
 dBVnxIrbyR0+vJ2Q1QLYePKfvoxKznGFI23vKgu4DLMYns79h24rZrV52wwvmA8y/l
 aY5ior2VbP4NXwVwGk1Iw12YwZXHZpYTIUaalf2pj62+YlM7IPSllDqqfCWx5vDnZv
 hDMMUsU0Zusk8Tm3SGfWqL2H/1la92dncxeTVY0zr3vs69zcFiLTZTgBbJRrAakj39
 YpmJndfpVYBkyWHhgqSeqV7Rjxz1BjAR+JgnNjUS70ETlPloFUzHwPexTTpclDFSTc
 ZxLsWQfmlbzhg==
Message-ID: <sashiko-outbox-254904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 23/33] iommu/vsi-iommu: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-24-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-24-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:38:00 +0000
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
- [Low] iommu/vsi-iommu: vsi_iommu_iova_to_phys_length() open-codes
  range length
--

commit 635be539448d9409594272326979ff08fefdcb3d
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/vsi-iommu: implement iova_to_phys_length

This commit replaces vsi_iommu_iova_to_phys() with
vsi_iommu_iova_to_phys_length(), returning PHYS_ADDR_MAX on lookup failure
and reporting the remaining mapped length within the 4 KiB page clamped to
last_iova.

> diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
> index f0963e0406c7e..f6cf47eda4655 100644
> --- a/drivers/iommu/vsi-iommu.c
> +++ b/drivers/iommu/vsi-iommu.c

[ ... ]

> @@ -310,10 +314,22 @@ static phys_addr_t vsi_iommu_iova_to_phys(struct io=
mmu_domain *domain,
>  	if (!vsi_pte_is_page_valid(pte))
>  		goto unlock;
> =20
> -	phys =3D vsi_pte_page_address(pte) + vsi_iova_page_offset(iova);
> +	phys =3D vsi_pte_page_address(pte) + offset;
> +	found =3D true;
> =20
>  unlock:
>  	spin_unlock_irqrestore(&vsi_domain->lock, flags);
> +	if (!found)
> +		return PHYS_ADDR_MAX;
> +
> +	/*
> +	 * The reported length is measured from @iova to the end of the
> +	 * page, clamped to @last_iova.
> +	 */
> +	if (mapped_length)
> +		*mapped_length =3D min_t(size_t, SPAGE_SIZE - offset,
> +				       last_iova - iova + 1);

[Severity: Low]
Can last_iova - iova + 1 wrap to 0 or truncate in min_t(size_t, ...)?

On a full-address-space query [0, ~(dma_addr_t)0], last_iova - iova + 1
wraps to 0, and on 32-bit size_t builds with 64-bit dma_addr_t a 2^32-byte
range truncates to 0.  Returning a zero mapped_length makes
iommu_iova_to_phys_length() hit WARN_ON_ONCE(!len) and fail the valid
translation with PHYS_ADDR_MAX.

Commit "iommu: introduce iova_to_phys_length in iommu_domain_ops" added
iommu_iova_range_len() to compute this length with saturation; using
min_t(size_t, SPAGE_SIZE - offset, iommu_iova_range_len(iova, last_iova))
avoids the wraparound and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D23
