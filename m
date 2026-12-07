Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F9E606A32F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVbgiBxS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2958D10E274;
	Mon,  7 Dec 2026 12:59:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6151910E274
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:59:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2B7F94416F;
 Mon,  7 Dec 2026 12:59:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74671F00936;
 Mon,  7 Dec 2026 12:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796648347;
 bh=xUHJ6paJ93LieVtkUzza5l3MyE+R5Cqv0BsFIsSsIXo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LVbgiBxSN3yzPzE9URwzOAPk6kQw+a/Wxl/QWngK7mo+yWJshU9k6tvjDdOdAMSp3
 N0avI6SQ6GktgXJbAxLq59KrzCRc9xVvq7N6e4afp2xAoAEFgmC4PeQCdTlh8OmyYK
 mUubhdVoLsTwAdQNFymEDLM7HV7lEK9QmgyLe8M0kOVggs+a8OAvubvxgyEqIgiPk4
 6JHWa9PmjjekgmM0YlA6hjVMJwIg1lMumHdR8A9lIj3vJ2tCBpYIckQ+fhHnWPAzsk
 LCsxDcAjLTS/9Xgr6vp9UF3TKEKR+whDd8XQfVUDPPXmQRA7d129FYng9Xu5Ak6nvk
 OY8YcwgyU9iVw==
Message-ID: <sashiko-outbox-254078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/33] iommu/io-pgtable-arm-v7s: add
 iova_to_phys_length in io_pgtable_ops
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-4-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-4-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:59:06 +0000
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
- [Medium] iommu: overflow and truncation in
  arm_v7s_iova_to_phys_length()
--

commit a1b782635486dc18a6603c5b8f238915f722d161
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/io-pgtable-arm-v7s: add iova_to_phys_length in io_pgtable_ops

This commit implements the iova_to_phys_length callback for the ARM v7s
io-pgtable backend and turns arm_v7s_iova_to_phys() into a thin wrapper
around it.

> diff --git a/drivers/iommu/io-pgtable-arm-v7s.c b/drivers/iommu/io-pgtabl=
e-arm-v7s.c
> index 1dbef8c550073..749549fa162bf 100644
> --- a/drivers/iommu/io-pgtable-arm-v7s.c
> +++ b/drivers/iommu/io-pgtable-arm-v7s.c

[ ... ]

> @@ -656,14 +658,35 @@ static phys_addr_t arm_v7s_iova_to_phys(struct io_p=
gtable_ops *ops,
>  	} while (ARM_V7S_PTE_IS_TABLE(pte, lvl));
> =20
>  	if (!ARM_V7S_PTE_IS_VALID(pte))
> -		return 0;
> +		return PHYS_ADDR_MAX;
> =20
>  	mask =3D ARM_V7S_LVL_MASK(lvl);
>  	if (arm_v7s_pte_is_cont(pte, lvl))
>  		mask *=3D ARM_V7S_CONT_PAGES;
> +
> +	/*
> +	 * The contiguous entry mask derives the mapping granularity. Only a
> +	 * single entry is reported, the IOMMU core code continues to
> +	 * accumulate on top of that.
> +	 */
> +	if (mapped_length) {
> +		size_t entry_size =3D ~mask + 1UL;
> +		size_t len =3D entry_size - (iova & ~mask);
> +
> +		*mapped_length =3D min_t(size_t, len, last_iova - iova + 1);
> +	}

[Severity: Medium]
Can last_iova - iova + 1 overflow or truncate to 0 here?

When iova is 0 and last_iova is ~(dma_addr_t)0, last_iova - iova + 1 wraps
to 0.  On 32-bit kernels with CONFIG_ARCH_DMA_ADDR_T_64BIT=3Dy (such as
MediaTek 34-bit domains), min_t(size_t, ...) also truncates a 64-bit
length to 32 bits, turning a 4 GiB multiple into 0 or under-reporting len.

iommu_iova_to_phys_length() treats a zero length as a driver bug, hitting
WARN_ON_ONCE(!len) and failing a valid translation with PHYS_ADDR_MAX.

This could use min(len, iommu_iova_range_len(iova, last_iova)) like
arm_lpae_iova_to_phys_length() does, moving iommu_iova_range_len() outside
#ifdef CONFIG_IOMMU_API since CONFIG_IOMMU_IO_PGTABLE_ARMV7S does not
select it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D3
