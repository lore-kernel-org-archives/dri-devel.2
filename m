Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03158606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdkZ2045
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39E8B10E350;
	Mon,  7 Dec 2026 12:38:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9ECEB10E350
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:38:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6E4AD44974;
 Mon,  7 Dec 2026 12:38:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365111F00A07;
 Mon,  7 Dec 2026 12:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796647084;
 bh=iI4a4ss7DjjGO6UBURPdzsYRrTlMQCYlpKKCs4Eizlk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jdkZ2045j/ligw1Z0p15lXHJuxltNqA7qmrWPLw35y07BswlZP+IuVKHsB91p+QEe
 cX67ROp3GIprCAqJEEHf1DhzrORd9W1f2iYK3BV6bZhqeuHiz+E/KFw4vbLflr9+qv
 1nSTXVRNXplB41ByDeepKUoOihHJQw6rAJuSqjSeCcCu3jkKwpXhlFWU5YTkWBwWJR
 T5ROxwfHbZ0HeEP5+8E5ICCIjGgY8rNe2YTtM/AXXBSYk+B/0prrD8ZeQypXp0VCD4
 FDD6CP9nKu5UTAL7RcD+QFgvUgQCu8LgviimFHka21etuh/3L3krQ++vb09OUP/pOv
 olfGrAxQmsvGA==
Message-ID: <sashiko-outbox-254033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/33] iommu/io-pgtable-arm: add iova_to_phys_length
 in io_pgtable_ops
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-3-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-3-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:38:03 +0000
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
- [High] iommu/io-pgtable-arm: build failure with CONFIG_IOMMU_API=3Dn
- [Low] iommu/io-pgtable: iova_to_phys_length() kernel-doc omits
  single-entry rule
--

commit a1d1c759bfbaaf7b1ee07ce25e0fbc26b1bd58ae
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/io-pgtable-arm: add iova_to_phys_length in io_pgtable_ops

This commit adds the iova_to_phys_length callback to struct io_pgtable_ops
and implements it for the ARM LPAE page table format, turning
arm_lpae_iova_to_phys() into a wrapper around it.

> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-ar=
m.c
> index 476c0e25631af..efad2c873644a 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c

[ ... ]

> @@ -776,16 +778,38 @@ static phys_addr_t arm_lpae_iova_to_phys(struct io_=
pgtable_ops *ops,
>  		.addr =3D iova,
>  		.end =3D iova + 1,
>  	};
> +	size_t block_size;
>  	int ret;
> =20
>  	ret =3D __arm_lpae_iopte_walk(data, &walk_data, data->pgd, data->start_=
level);
>  	if (ret)
> -		return 0;
> +		return PHYS_ADDR_MAX;
> +
> +	/*
> +	 * The walk stops at the level of the entry translating @iova, its
> +	 * block size is the mapping granularity. Only a single entry is
> +	 * reported, the IOMMU core code continues to accumulate on top of
> +	 * that.
> +	 */
> +	block_size =3D ARM_LPAE_BLOCK_SIZE(d.lvl, data);
> +	if (mapped_length) {
> +		size_t len =3D block_size - (iova & (block_size - 1));
> +
> +		*mapped_length =3D min(len, iommu_iova_range_len(iova, last_iova));
> +	}

[Severity: High]
Does this break builds when CONFIG_IOMMU_IO_PGTABLE_LPAE=3Dy and
CONFIG_IOMMU_API=3Dn?

iommu_iova_range_len() is only defined under #ifdef CONFIG_IOMMU_API in
include/linux/iommu.h, with no #else fallback.  IOMMU_IO_PGTABLE_LPAE does
not select IOMMU_API (e.g., DRM_PANFROST enables it alone), so building
io-pgtable-arm.c with CONFIG_IOMMU_API=3Dn fails with an undeclared functio=
n.

Moving iommu_iova_range_len() outside the CONFIG_IOMMU_API guard in
include/linux/iommu.h would avoid this.

[ ... ]

> diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
> index e19872e37e067..91eb3868d2d52 100644
> --- a/include/linux/io-pgtable.h
> +++ b/include/linux/io-pgtable.h
> @@ -203,6 +203,16 @@ struct arm_lpae_io_pgtable_walk_data {
>   * @map_pages:    Map a physically contiguous range of pages of the same=
 size.
>   * @unmap_pages:  Unmap a range of virtually contiguous pages of the sam=
e size.
>   * @iova_to_phys: Translate iova to physical address.
> + * @iova_to_phys_length: Translate the iova range starting at @iova and =
ending
> + *			at @last_iova (inclusive) to a physical address, and
> + *			optionally report the mapped length. Returns the physical
> + *			address corresponding to @iova, including any offset of
> + *			@iova within its mapping granularity, or PHYS_ADDR_MAX if
> + *			the translation fails. When @mapped_length is non-NULL it
> + *			is set to the number of bytes starting at @iova that map
> + *			physically contiguously, up to the first physical
> + *			discontiguity or @last_iova, whichever comes first. When
> + *			@mapped_length is NULL only a single entry is translated.

[Severity: Low]
Does this kernel-doc match what arm_lpae_iova_to_phys_length() actually
guarantees?

The comment promises the full contiguous length up to the first physical
discontiguity or last_iova when mapped_length is non-NULL, but
arm_lpae_iova_to_phys_length() only reports the remaining length of a
single entry.

Unlike iommu_domain_ops::iova_to_phys_length in include/linux/iommu.h,
this omits the allowance to report only one entry and let the IOMMU core
accumulate, which could mislead direct callers of struct io_pgtable_ops.

It also leaves *mapped_length unspecified when PHYS_ADDR_MAX is returned,
whereas arm_lpae_iova_to_phys_length() leaves *mapped_length untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D2
