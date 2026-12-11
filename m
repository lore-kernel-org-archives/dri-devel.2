Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB819606A68D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5IVC/In
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5632B10E2AF;
	Fri, 11 Dec 2026 08:52:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4EEE10E2AF;
 Fri, 11 Dec 2026 08:52:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FFFD601FE;
 Fri, 11 Dec 2026 08:52:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724B11F0093B;
 Fri, 11 Dec 2026 08:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796979146;
 bh=y0RGHXkXKkS813OKSDTmvBR4i34cC9ggvrjSyhLGKXY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N5IVC/InPjDuEyiyayEbS2YSPxgqDFyvbrQKweZNReCdtLS2Hp8M29VfIMKlTUa9+
 JBGxNJQmxLZu+jYqhTEJr0ltOTeymQx7p44dDGlYdpQfu4UTK6LVDaS+J/Vd3esLZS
 ZANlu0j9uu5fj9KJkdp0/+nDAjduhnl2xYFi3TYpEw21lIIbNqSkyN/b9pR7HpC9Ta
 Ai0vHHbK2VxyempK7Kj5fVNHkHzjnGk+XvVijVtQB4RnMs+QXMGQGTO9pyBTb11qzF
 OstBZbLTXjRTg7VIfCLE9Xcob1f+WMdhiWKBYrkmUQy1MhD0Qk4oYf+5ya8XFO0IyF
 SlupcsRN2LbGg==
Message-ID: <sashiko-outbox-262925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/17] dma-shared-buf: Add struct dma_shared_buf
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-3-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-3-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:52:26 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-shared-buf: over-allocates dma_addr_list in
  dma_shared_buf_map_addrs()
--

commit 268cd22de4956e5ace5715308601c627a7c82780
Author: Alistair Popple <apopple@nvidia.com>

dma-shared-buf: Add struct dma_shared_buf

This commit introduces the dma-shared-buf helper library to map physical
memory ranges (system memory or PCI P2P MMIO) into an opaque
dma_shared_buf holding a dma_addr_list for dma-buf importers.

> diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-share=
d-buf.c
> new file mode 100644
> index 0000000000000..e89c724753ebd
> --- /dev/null
> +++ b/drivers/dma-buf/dma-shared-buf.c
> @@ -0,0 +1,338 @@

[ ... ]

> +static int dma_shared_buf_map_addrs(struct dma_shared_buf *shared_buf,
> +				    struct p2pdma_provider *provider,
> +				    const struct phys_vec *ranges,
> +				    size_t nr_ranges, unsigned long attrs)
> +{

[ ... ]

> +	addrs =3D kvzalloc(struct_size(addrs, ranges, nr_ranges), GFP_KERNEL);
> +	if (!addrs)
> +		return -ENOMEM;
> +	addrs->size =3D size;
> +	addrs->nr_ranges =3D nr_ranges;
> +	addrs->attrs =3D attrs;
> +
> +	if (provider) {
> +		switch (pci_p2pdma_map_type(provider, dev)) {
> +		case PCI_P2PDMA_MAP_BUS_ADDR:
> +			for (i =3D 0; i < nr_ranges; i++) {
> +				addrs->ranges[i].addr =3D
> +					pci_p2pdma_bus_addr_map(provider,
> +								ranges[i].paddr);
> +				addrs->ranges[i].len =3D ranges[i].len;
> +			}
> +			addrs->bus_addr =3D true;
> +			goto out;
> +		case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
> +			addrs->attrs |=3D DMA_ATTR_MMIO;
> +			break;
> +		default:
> +			ret =3D -EINVAL;
> +			goto err_free;
> +		}
> +	}
> +
> +	if (dma_iova_try_alloc(dev, &addrs->state, 0, size)) {
> +		for (i =3D 0; i < nr_ranges; i++) {
> +			ret =3D dma_iova_link(dev, &addrs->state,
> +					    ranges[i].paddr, mapped,
> +					    ranges[i].len, dir, addrs->attrs);
> +			if (ret)
> +				goto err_iova;
> +			mapped +=3D ranges[i].len;
> +		}
> +		ret =3D dma_iova_sync(dev, &addrs->state, 0, mapped);
> +		if (ret)
> +			goto err_iova;
> +		addrs->ranges[0].addr =3D addrs->state.addr;
> +		addrs->ranges[0].len =3D mapped;
> +		addrs->nr_ranges =3D 1;
> +		goto out;
> +	}

[Severity: Medium]
Does this over-allocate addrs on the IOMMU path?  When dma_iova_try_alloc()
succeeds, all nr_ranges segments coalesce into a single IOVA entry
(addrs->nr_ranges =3D 1), while the full nr_ranges allocation stays pinned
until dma_shared_buf_unmap() frees it.

For a fragmented 1 GiB buffer of 4 KiB pages (262,144 ranges), this falls
back to vmalloc and pins ~4 MiB of unused memory per mapping when only one
range entry is needed.  Unsupported pci_p2pdma_map_type() results also
allocate and zero addrs only to free it immediately.

Checking pci_p2pdma_map_type() and calling dma_iova_try_alloc() with a local
struct dma_iova_state before kvzalloc() (as dma_buf_phys_vec_to_sgt() does)
would size addrs to 1 entry on the IOVA path and skip allocation when P2P
routing is unsupported.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D3
