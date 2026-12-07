Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1BC606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwPFN0nI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77F2810F688;
	Mon,  7 Dec 2026 21:16:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8700610F688
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:16:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3BBFF411F6;
 Mon,  7 Dec 2026 21:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047421F00936;
 Mon,  7 Dec 2026 21:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796678208;
 bh=UPQ3IH3Px2H5iArrhPFe3tj18jjzlBB/rG77UCexYa0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jwPFN0nI01SUa0JJ9wCuoZE0YkQOY38zZnFAVRmINRmup0gdxjOeWkw/sYS0abXU2
 TCsCn+gqnjq72Uh7hIPZGC6O4nrEs52pbV82FaCOxHNh00l4TB/ZOxxMa7k6gTBu/D
 ExUnSdfIxk3ZpuU2cYjyWgiVjEyP5J9g8lmokKk+aMBx4rykdHT8+FfCN4cOs9IO0q
 CcXdL6nu5r9tMym/IGBm2xeo62QvCnsXgVMLy2dJ70sLxuW/CfYyTHTHtQHKqvzEjR
 E1OCq82+2qy2dH5T3Kr+/HUJ30jzY9Wwgw4RdAFJiidqbY2JtOd6NtGPOloQjR683O
 /3MjYcYZE6tig==
Message-ID: <sashiko-outbox-255142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 31/33] iommu/io-pgtable-arm-v7s: remove deprecated
 iova_to_phys wrapper
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-32-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-32-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:16:47 +0000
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
- [Medium] iommu/arm-v7s: wraparound and truncation in
  arm_v7s_iova_to_phys_length()
--

commit 77ad05034f3a4068258830f5f52d0707fecbd21c
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/io-pgtable-arm-v7s: remove deprecated iova_to_phys wrapper

This commit removes the arm_v7s_iova_to_phys() wrapper and its .iova_to_phys
callback assignment from the ARM v7s io-pgtable ops, leaving
arm_v7s_iova_to_phys_length() as the sole translation callback.

> diff --git a/drivers/iommu/io-pgtable-arm-v7s.c b/drivers/iommu/io-pgtabl=
e-arm-v7s.c
> index 00f3c8f957adf..6cd31997ac589 100644
> --- a/drivers/iommu/io-pgtable-arm-v7s.c
> +++ b/drivers/iommu/io-pgtable-arm-v7s.c

[ ... ]

> @@ -736,8 +728,7 @@ static struct io_pgtable *arm_v7s_alloc_pgtable(struc=
t io_pgtable_cfg *cfg,
>  	data->iop.ops =3D (struct io_pgtable_ops) {
>  		.map_pages	=3D arm_v7s_map_pages,
>  		.unmap_pages	=3D arm_v7s_unmap_pages,
> -		.iova_to_phys	=3D arm_v7s_iova_to_phys,
> -		.iova_to_phys_length =3D arm_v7s_iova_to_phys_length,
> +		.iova_to_phys_length	=3D arm_v7s_iova_to_phys_length,

[Severity: Medium]
Can arm_v7s_iova_to_phys_length() wrap or truncate *mapped_length to 0 on
large IOVA ranges?

drivers/iommu/io-pgtable-arm-v7s.c:arm_v7s_iova_to_phys_length() {
    ...
	if (mapped_length) {
		size_t entry_size =3D ~mask + 1UL;
		size_t len =3D entry_size - (iova & ~mask);

		*mapped_length =3D min_t(size_t, len, last_iova - iova + 1);
	}
    ...
}

For a full-address-space query (such as [0, 0xffffffff] on 32-bit
dma_addr_t, or a 4 GiB range on 32-bit size_t with 64-bit dma_addr_t),
min_t(size_t, len, last_iova - iova + 1) wraps or truncates to 0.

iommu_iova_to_phys_length() then hits WARN_ON_ONCE(!len) and returns
PHYS_ADDR_MAX, causing callers like vfio_unmap_unpin() to skip unmapping and
unpinning the page.

Replacing this with min(len, iommu_iova_range_len(iova, last_iova)), as in
arm_lpae_iova_to_phys_length(), avoids both wraparound and truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D31
