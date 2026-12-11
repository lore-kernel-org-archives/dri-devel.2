Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514B9606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz8YQZMw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6A0B113238;
	Fri, 11 Dec 2026 08:58:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17AB0113238;
 Fri, 11 Dec 2026 08:58:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE29E44108;
 Fri, 11 Dec 2026 08:58:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8BE1F0092B;
 Fri, 11 Dec 2026 08:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796979497;
 bh=UJ5HzDsekkXoCUepzvudxQpTwMXWb1y9cTRwnQkUMMc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Bz8YQZMwkE57KgXqxbAB2RGjuLZcRXrlx0IJKhZmeFeTIgRzL22NqXLh3DCWgthRM
 wm1uflu1n2gpRaJQoJY/X0FkzZbh+O2df2Wd5P+yRBFt0KeNXOfsd7jyRZFbxB5Jth
 RYgeWAQcdZRF+iqjgsYAX2Rr4rPHTy2OEr8geVLpah/h1WzIsspzyp3Jwb701GiE8Y
 DsUx4nEMb+HM+kuWqeUxV1OCQK++xgVJ+6eqsHJROcQui+SmVRsRxugXu6aqju5gIh
 XMnULFvyR39IF+nuxU2AgHazAth35UbETcgCWbQeXFDHn1bq67DbjNJ77EWC+lepgu
 PX9GagJzP6S1g==
Message-ID: <sashiko-outbox-262934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/17] dma-shared-buf: Add dma_shared_buf_map_sgt()
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-4-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-4-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:58:16 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] dma-shared-buf: dma_addr_list_to_sgt() ignores device DMA
  segment limits
- [Medium] dma-buf: NULL deref from sg_set_page() with NULL page in
  fill_sg_entry()
- [Medium] dma-buf: dma_shared_buf_map_list_sgt() over-allocates and
  retains addrs
- [Low] dma-buf: redundant __GFP_ZERO in dma_addr_list_to_sgt()
  sg_alloc_table()
--

commit 38ea05b1823e17700cb1515503072033080258f1
Author: Alistair Popple <apopple@nvidia.com>

dma-shared-buf: Add dma_shared_buf_map_sgt()

This commit adds the DMA_SHARED_BUF_SGT and DMA_SHARED_BUF_P2P_SGT mapping
types along with dma_shared_buf_map_sgt() and dma_shared_buf_map_p2p_sgt()
so exporters using the dma_shared_buf helpers can build DMA-only sg_tables
for legacy dma_buf_map_sgt() importers.

> diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-share=
d-buf.c
> index e89c724753ebd..567d01f1b4563 100644
> --- a/drivers/dma-buf/dma-shared-buf.c
> +++ b/drivers/dma-buf/dma-shared-buf.c

[ ... ]

> @@ -291,6 +298,162 @@ dma_shared_buf_map_p2p_dma_list(struct device *dev,=
 enum dma_data_direction dir,
>  }
>  EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_dma_list, "DMA_BUF");
> =20
> +#define MAX_SG_ENT_SZ ALIGN_DOWN(UINT_MAX, PAGE_SIZE)
> +
> +static struct scatterlist *fill_sg_entry(struct scatterlist *sgl, size_t=
 length,
> +					 dma_addr_t addr)
> +{
> +	size_t len;
> +
> +	while (length) {
> +		len =3D min(length, MAX_SG_ENT_SZ);
> +		length -=3D len;
> +		/*
> +		 * The scatterlist has no CPU list, only the DMA list. Always
> +		 * set the page related values to NULL to ensure importers
> +		 * can't use them. The phys_addr based DMA API does not
> +		 * require the CPU list for mapping or unmapping.
> +		 */
> +		sg_set_page(sgl, NULL, 0, 0);

[Severity: Medium]
Can calling sg_set_page() with a NULL page cause a NULL pointer dereference
under CONFIG_DEBUG_VM?

sg_set_page() executes VM_WARN_ON_ONCE(!page_range_contiguous(page, ...)).
With CONFIG_SPARSEMEM enabled and CONFIG_SPARSEMEM_VMEMMAP disabled,
page_range_contiguous() in mm/util.c calls page_to_pfn(page) before
checking nr_pages, which dereferences ((struct page *)NULL)->flags in
memdesc_section().

Using sg_assign_page(sgl, NULL) and setting sgl->offset and sgl->length to
zero directly avoids this, matching dma_buf_wrap_sg_table().

[ ... ]

> +static int dma_addr_list_to_sgt(struct sg_table *sgt,
> +				const struct dma_addr_list *addrs)
> +{
> +	struct scatterlist *sgl;
> +	unsigned int nents =3D 0;
> +	unsigned int i;
> +	int ret;
> +
> +	for (i =3D 0; i < addrs->nr_ranges; i++) {
> +		u64 added =3D DIV_ROUND_UP_ULL(addrs->ranges[i].len,
> +					     MAX_SG_ENT_SZ);
> +
> +		if (check_add_overflow(nents, added, &nents))
> +			return -E2BIG;
> +	}

[Severity: High]
Should dma_addr_list_to_sgt() enforce dma_get_max_seg_size(dev) and
dma_get_seg_boundary(dev) instead of splitting only at MAX_SG_ENT_SZ?

Under an IOMMU, dma_shared_buf_map_addrs() coalesces the buffer into a
single contiguous IOVA range, whereas dma_map_sgtable() previously split
segments according to dev->dma_parms (such as the 64 KiB max segment size
and 4 GiB boundary defaults for PCI devices).

Legacy dma_buf_map_sgt() importers rely on those limits.  For example, USB
FunctionFS passes the mapped sg_table straight to cdns3_ep_run_transfer(),
which masks sg_dma_len(s) into a 17-bit TRB_LEN() field without splitting,
silently truncating coalesced buffers of 128 KiB or more.

Passing shared_buf->dev into dma_addr_list_to_sgt() and splitting ranges to
respect both dma_get_max_seg_size(dev) and dma_get_seg_boundary(dev) would
preserve the dma_buf_ops contract.

> +
> +	ret =3D sg_alloc_table(sgt, nents, GFP_KERNEL | __GFP_ZERO);

[Severity: Low]
Is __GFP_ZERO needed here?

__sg_alloc_table() unconditionally calls sg_init_table() right after
sg_kmalloc(), which memsets every allocated chunk to zero, so __GFP_ZERO
zeroes the entire scatterlist table twice.

[ ... ]

> +static struct dma_shared_buf *
> +dma_shared_buf_map_list_sgt(enum dma_shared_buf_type type, struct device=
 *dev,
> +			    enum dma_data_direction dir,
> +			    struct p2pdma_provider *provider,
> +			    const struct phys_vec *ranges, size_t nr_ranges,
> +			    unsigned long attrs)
> +{
> +	struct dma_shared_buf *shared_buf;
> +	int ret;
> +
> +	shared_buf =3D dma_shared_buf_map_list(type, dev, dir, provider, ranges,
> +					     nr_ranges, attrs);
> +	if (IS_ERR(shared_buf))
> +		return shared_buf;
> +
> +	ret =3D dma_addr_list_to_sgt(&shared_buf->sgt, shared_buf->addrs);

[Severity: Medium]
Does dma_shared_buf_map_list_sgt() over-allocate and retain a large
vmalloc-backed shared_buf->addrs alongside shared_buf->sgt for the lifetime
of the mapping?

dma_shared_buf_map_addrs() calls kvzalloc(struct_size(addrs, ranges,
nr_ranges), GFP_KERNEL) before dma_iova_try_alloc().  For a fragmented
1 GiB buffer (up to 262,144 ranges), that allocates over 4 MiB via vmalloc.
Even when the IOMMU collapses the mapping to a single IOVA range and a
1-entry sg_table, that allocation stays pinned until dma_shared_buf_unmap()
even though dma_shared_buf_unmap_addrs() never reads addrs->ranges[] on the
IOVA or P2P bus-address paths.

Without an IOMMU, both the vmalloc addrs array and the full sg_table remain
allocated together, and kvfree(addrs) on unmap triggers vfree() TLB
shootdowns that the previous chained order-0 sg_alloc_table() path avoided.
Building the sg_table directly after dma_iova_try_alloc() (or sizing addrs
after the IOVA attempt) would avoid this overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D4
