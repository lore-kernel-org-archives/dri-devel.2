Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB98606A697
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4KNCKtN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74F4911321E;
	Fri, 11 Dec 2026 08:46:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70D6C113241;
 Fri, 11 Dec 2026 08:46:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 15F30411D1;
 Fri, 11 Dec 2026 08:46:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950F41F0092B;
 Fri, 11 Dec 2026 08:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796978799;
 bh=qWHyw+KD3NKnSrRrkh6zLSo3yj0cqNTVZZfKeLLimFs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A4KNCKtNeLtRLmtSmCoiIskybEibsbcOnCPLsFhXt3itKljTpMYxYTr/aGbRRRKB5
 gFmKa+sMZWPoc5LgIjU4V2d6T8S2zbxT5u2YmMUMYwf1/z/4BEDDfMuOsb2dLn418i
 JXBVvdfHYO2KcCGbFal3MxxYB3Bz1qGbICABFykvz4thlFzibSp8xEmdYNAgl/KD57
 yczxGs9hyfdG3j1QxcigUOJzbEVEIWgHFdklMwotUT3yIelDzwPCkRqiHWrH7vsGgj
 gxQpnXv+emJ9KgHxufE3uN0zXFS6qVfHgj5A73TsxMGgiqmnEJsgGzd0IG682W8dFZ
 ZWqq3SBI4WU2w==
Message-ID: <sashiko-outbox-262903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/17] vfio/pci: Map with the dma_shared_buf helpers
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-11-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-11-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:46:38 +0000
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
- [Medium] vfio/pci: O(nr_ranges) allocation regression in
  vfio_pci_dma_buf_map()
--

commit d493a1bd737953828dadb9045fb6c8a1d085c76d
Author: Alistair Popple <apopple@nvidia.com>

vfio/pci: Map with the dma_shared_buf helpers

This commit switches vfio-pci dma-buf mapping from map_dma_buf()/unmap_dma_=
buf()
to the dma_shared_buf map()/unmap() callbacks using dma_shared_buf_map() and
dma_shared_buf_unmap().

> diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_p=
ci_dmabuf.c
> index c16f460c01d68..c7b7eaa8f5c29 100644
> --- a/drivers/vfio/pci/vfio_pci_dmabuf.c
> +++ b/drivers/vfio/pci/vfio_pci_dmabuf.c

[ ... ]

> @@ -47,37 +47,37 @@ static void vfio_pci_dma_buf_done(struct kref *kref)
>  	complete(&priv->comp);
>  }
> =20
> -static struct sg_table *
> -vfio_pci_dma_buf_map(struct dma_buf_attachment *attachment,
> +static struct dma_shared_buf *
> +vfio_pci_dma_buf_map(struct dma_buf_attachment *attachment, unsigned int=
 types,
>  		     enum dma_data_direction dir)
>  {
>  	struct vfio_pci_dma_buf *priv =3D attachment->dmabuf->priv;
> -	struct sg_table *ret;
> +	struct dma_shared_buf *shared_buf;
> =20
>  	dma_resv_assert_held(priv->dmabuf->resv);
> =20
>  	if (priv->revoked)
>  		return ERR_PTR(-ENODEV);
> =20
> -	ret =3D dma_buf_phys_vec_to_sgt(attachment, priv->provider,
> -				      priv->phys_vec, priv->nr_ranges,
> -				      priv->size, dir);
> -	if (IS_ERR(ret))
> -		return ret;
> -
> -	kref_get(&priv->kref);
> -	return ret;
> +	/* The buffer is MMIO so the system memory types can't be mapped */
> +	types &=3D DMA_SHARED_BUF_IOMMUFD | DMA_SHARED_BUF_P2P_DMA_LIST |
> +		 DMA_SHARED_BUF_P2P_SGT;
> +	shared_buf =3D dma_shared_buf_map(attachment->dev, dir, types,
> +					priv->provider, priv->phys_vec,
> +					priv->nr_ranges, 0);
> +	if (!IS_ERR(shared_buf))
> +		kref_get(&priv->kref);
> +	return shared_buf;
>  }

[Severity: Medium]
Does switching to dma_shared_buf_map() regress per-mapping memory usage from
O(1) to O(nr_ranges) on the IOMMU IOVA path?

Previously, dma_buf_phys_vec_to_sgt() tried dma_iova_try_alloc() before siz=
ing
the sg_table, keeping the allocation O(1) regardless of priv->nr_ranges when
IOVA mapping succeeded.  Now dma_shared_buf_map() routes both P2P DMA-list =
and
P2P SGT mappings through dma_shared_buf_map_addrs():

drivers/dma-buf/dma-shared-buf.c:dma_shared_buf_map_addrs() {
    ...
	addrs =3D kvzalloc(struct_size(addrs, ranges, nr_ranges), GFP_KERNEL);
    ...
	if (dma_iova_try_alloc(dev, &addrs->state, 0, size)) {
		...
		addrs->ranges[0].addr =3D addrs->state.addr;
		addrs->ranges[0].len =3D mapped;
		addrs->nr_ranges =3D 1;
		goto out;
	}
    ...
}

Because addrs is allocated for all nr_ranges before attempting IOVA allocat=
ion
and never shrunk when collapsed to a single entry, the unused tail stays
pinned until unmap.  Since userspace controls nr_ranges in
vfio_pci_core_feature_dma_buf() up to the kmalloc limit, each attachment of=
 a
large multi-range BAR dma-buf allocates and zeroes up to ~4 MiB of mostly
unused memory, falling back to vmalloc with vfree() TLB shootdowns on unmap
or revoke.

Could dma_shared_buf_map_addrs() check pci_p2pdma_map_type() and attempt
dma_iova_try_alloc() into a stack dma_iova_state first, so the IOVA path on=
ly
allocates room for one range?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D11
