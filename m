Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4AD606A333
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAs2Hsfx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 121A410F5EC;
	Mon,  7 Dec 2026 19:19:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9C4D10F600
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:19:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5E92940D4D;
 Mon,  7 Dec 2026 19:19:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C3F1F00A10;
 Mon,  7 Dec 2026 19:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796671173;
 bh=al8RnApvZctO6yDkGeVUFi+g9uGqs2KT7BwgbCET00c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aAs2HsfxoXVQaGZZu3gHTAX1e/YAD5hrAR+KfPs9ewvHdxv4M+oQxzhoDmlk3HD2B
 G69EgKv91Dd4eYG4ca9qobDuc53syB9+hU3cyT+Iu89byzJmqEnJVPL40Bw65Y2y2I
 jl1JQs9yDbx8oc3G9nK0GVJTaKPzOoY2IMA7JfofTScPO7Te1RCDR2QUYyv4PEvHvK
 2mTr9mIJ71enrh6Hopm2mTEA2fmLGdAOginC9J+57Y0kHQcP3btNkqhPjWjFv9SHMy
 Ir7XdbYHqHaaOmFpwVHEDK2uOGNdTKz/gcHFDYMtd2LHO1uWO6zooTmb021G8VEV34
 J3WnD0uBYajKg==
Message-ID: <sashiko-outbox-254866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 22/33] iommu/virtio: implement iova_to_phys_length
To: "Guanghui Feng" <guanghuifeng@linux.alibaba.com>
Cc: dri-devel@lists.freedesktop.org, kvm@vger.kernel.org
In-Reply-To: <20261207115651.989223-23-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-23-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:19:31 +0000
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
- [Low] iommu/virtio: range length overflow in
  viommu_iova_to_phys_length()
--

commit 9285b6fe3b3b4b70c9b19b4e2b21ed265b6897d4
Author: Guanghui Feng <guanghuifeng@linux.alibaba.com>

iommu/virtio: implement iova_to_phys_length

This commit converts the virtio-iommu driver from iova_to_phys to
iova_to_phys_length, returning PHYS_ADDR_MAX on translation failure and
reporting the contiguous mapped length clamped to last_iova.

> diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
> index 7fde3ddf231af..00579e8a0b858 100644
> --- a/drivers/iommu/virtio-iommu.c
> +++ b/drivers/iommu/virtio-iommu.c
> @@ -912,10 +912,12 @@ static size_t viommu_unmap_pages(struct iommu_domai=
n *domain, unsigned long iova
>  	return ret ? 0 : unmapped;
>  }
> =20
> -static phys_addr_t viommu_iova_to_phys(struct iommu_domain *domain,
> -				       dma_addr_t iova)
> +static phys_addr_t viommu_iova_to_phys_length(struct iommu_domain *domai=
n,
> +					       dma_addr_t iova,
> +					       dma_addr_t last_iova,
> +					       size_t *mapped_length)
>  {
> -	u64 paddr =3D 0;
> +	u64 paddr =3D PHYS_ADDR_MAX;
>  	unsigned long flags;
>  	struct viommu_mapping *mapping;
>  	struct interval_tree_node *node;
> @@ -926,6 +928,15 @@ static phys_addr_t viommu_iova_to_phys(struct iommu_=
domain *domain,
>  	if (node) {
>  		mapping =3D container_of(node, struct viommu_mapping, iova);
>  		paddr =3D mapping->paddr + (iova - mapping->iova.start);
> +
> +		/*
> +		 * The reported length is measured from @iova to the end of
> +		 * the mapping, clamped to @last_iova.
> +		 */
> +		if (mapped_length)
> +			*mapped_length =3D min_t(size_t,
> +						 mapping->iova.last - iova + 1,
> +						 last_iova - iova + 1);

[Severity: Low]
Can this overflow or truncate *mapped_length to 0?

When iova is 0 and last_iova is ~(dma_addr_t)0, last_iova - iova + 1
wraps around to 0.  On 32-bit x86 with CONFIG_X86_PAE, dma_addr_t is
64-bit while size_t is 32-bit, so min_t(size_t, ...) also truncates any
4 GiB multiple to 0 before comparing.

In both cases, a zero *mapped_length triggers WARN_ON_ONCE(!len) in
iommu_iova_to_phys_length() and fails a valid translation with
PHYS_ADDR_MAX.  Using iommu_iova_range_len() for the range lengths
avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207115651.9892=
23-1-guanghuifeng@linux.alibaba.com?part=3D22
