Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83DE606A697
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sny/MSCe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D89610E8B0;
	Fri, 11 Dec 2026 08:52:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75B8310E352;
 Fri, 11 Dec 2026 08:52:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C09544128;
 Fri, 11 Dec 2026 08:52:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B22C1F0092B;
 Fri, 11 Dec 2026 08:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796979131;
 bh=pPJEyEUVX80eUiHw4czaOsmeqNLaCR0FOPEAJ6snh9E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Sny/MSCexfFo3NqbWAaQg8k5QW1pDwGOhqKj6ecxQ95QufpMSQeqRkUbi1djGBb+c
 cCu0H2wT14Ug13B8PSwjvQHi0kOJQlp5+XXSwiafdE1Y3eyjD9QFwH8dOlGKdYey8I
 SSzHo9jSEpanm+z3MY0Q5AMSPclCx/u9kulzpKuao610hR2cQzs96eVh4Un0LI0tBc
 Oa/15VzVtxx1PBadTYqB2C/cqCGNdLAiHCnQddV6gGmPAEu5iGdT09MWzT6D0z68xy
 ORzQvlkgwREvMK6MsQ1QcSAbbHDyeaZNIGXn2+pCDPoN5pxFZ5bSLU3duJJklkFAXq
 vFnPrFUoNwcmw==
Message-ID: <sashiko-outbox-262923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/17] dma-shared-buf: Add dma_shared_buf_map()
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-7-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-7-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:52:10 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dma-buf: commit message and kernel-doc contradict
  dma_shared_buf_map()
--

commit 2902a588d7675e3fac5cb20859c7cad9f42acf68
Author: Alistair Popple <apopple@nvidia.com>

dma-shared-buf: Add dma_shared_buf_map()

This commit adds dma_shared_buf_map(), a helper for dma-buf exporters to
map a buffer using a default type preference order.

> diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-share=
d-buf.c
> index 969703f1c47af..4c74f1b0bde3a 100644
> --- a/drivers/dma-buf/dma-shared-buf.c
> +++ b/drivers/dma-buf/dma-shared-buf.c
> @@ -522,6 +522,63 @@ dma_shared_buf_map_iommufd(struct p2pdma_provider *p=
rovider,
>  }
>  EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_iommufd, "DMA_BUF");
> =20
> +/**
> + * dma_shared_buf_map - Helper for an exporter to call to map a buffer
> + *                      according to mutually accepted types
> + * @dev: The importing device
> + * @dir: Direction of the DMA transfer
> + * @types: Mask of enum dma_shared_buf_type describing which types the
> + *         exporter accepts.
> + * @provider: The p2pdma provider of all of @ranges when they are PCI MM=
IO,
> + *            NULL for system memory
[ ... ]
> + * Convenience function for exporters that can map more than one type. P=
2P
> + * types are chosen in preference to system memory types when permitted.
> + * Exporters with a different preference order can call the map helpers
> + * directly.
> + *
> + * The P2P types are for MMIO only and require @provider so are skipped =
if none
> + * is provided.
[ ... ]
> +struct dma_shared_buf *
> +dma_shared_buf_map(struct device *dev, enum dma_data_direction dir,
> +		   unsigned int types, struct p2pdma_provider *provider,
> +		   const struct phys_vec *ranges, size_t nr_ranges,
> +		   unsigned long attrs)
> +{
> +	if (types & DMA_SHARED_BUF_IOMMUFD)
> +		return dma_shared_buf_map_iommufd(provider, ranges, nr_ranges);
> +
> +	if (provider) {
> +		if (types & DMA_SHARED_BUF_P2P_DMA_LIST)
> +			return dma_shared_buf_map_p2p_dma_list(dev, dir,
> +							       provider, ranges,
> +							       nr_ranges);
> +		if (types & DMA_SHARED_BUF_P2P_SGT)
> +			return dma_shared_buf_map_p2p_sgt(dev, dir, provider,
> +							  ranges, nr_ranges);
> +
> +		/* MMIO is never mapped as a system memory type */
> +		return ERR_PTR(-EOPNOTSUPP);
> +	}
> +
> +	if (types & DMA_SHARED_BUF_DMA_LIST)
> +		return dma_shared_buf_map_dma_list(dev, dir, ranges, nr_ranges,
> +						   attrs);
> +	if (types & DMA_SHARED_BUF_SGT)
> +		return dma_shared_buf_map_sgt(dev, dir, ranges, nr_ranges,
> +					      attrs);
> +	return ERR_PTR(-EOPNOTSUPP);
> +}

[Severity: Low]
Do the commit message and kernel-doc match what dma_shared_buf_map()
actually does?

The commit message and kernel-doc say P2P types are preferred over system
memory types with fallback to system memory.  Instead, the helper checks
DMA_SHARED_BUF_IOMMUFD first, partitions P2P and system memory strictly by
@provider without fallback, and prefers DMA_LIST over SGT within each.

Also, @types is documented as the types the exporter accepts rather than
the mutually accepted types (importer types filtered by exporter support).
Clarifying both prevents exporter authors from passing an unfiltered mask
or assuming P2P falls back to system memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D7
