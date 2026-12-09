Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD445606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A08vZn+B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3059F10E4EA;
	Wed,  9 Dec 2026 10:22:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E02D010E4EA
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 10:22:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BF646611DD;
 Wed,  9 Dec 2026 10:22:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627B21F0092B;
 Wed,  9 Dec 2026 10:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796811759;
 bh=vH8o3gWwT4PAs8w962+IeyBERoxJOkuQFR2AS9sodTg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A08vZn+Bj7H6NfQLOCALGaIoeWWGWM5PKp6oY4HvX9Y2U+iPOHqViY3qsNDrcT8Wt
 SbS0yfo7NFiK+0+L3Y60+w/dOfpFNqj9zBVjhRSfZR0S4jLds6XsZKOTZQFlakOf/R
 Wqo7vg7fiQwEcoJcKDaB//TtD+QrtRDegRu7cMx3+8HKvbchKxZ0wtvBeRgR9okK+s
 HyFOLasjDOgLgCiSbmpL8CVwilGVz7+3gl2EQv1AQMd4wY8QCCCOQHSgJ8n9ZXG/g7
 vG5/z37un+rg2HIu6kPU/A9Z9zUHeYQzvF58PO/AzyV2Z3R+Xocm7zsEhWwRWx6QUv
 ZbbybyZw4bW5A==
Message-ID: <sashiko-outbox-258501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] misc: fastrpc: claim a reusable remote heap before
 assigning it to the DSP
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
References: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:22:39 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] misc: fastrpc: mutating res.start corrupts size in
  qcom_scm_assign_mem()
- [High] misc: fastrpc: reusable CMA check breaks DMA_CMA=3Dn and allows
  DMA fallback
- [Medium] misc: fastrpc: full-pool dma_alloc_attrs() fails when
  CMA_ALIGNMENT > 10
- [Medium] misc: fastrpc: DMA_ATTR_NO_KERNEL_MAPPING leaks unzeroed
  pages to DSP VMs
--

commit 15150db7073d78ee1a468c4ea641852e1b75614c
Author: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>

misc: fastrpc: claim a reusable remote heap before assigning it to the DSP

This commit allocates reusable Audio PD reserved-memory regions via
dma_alloc_attrs() before assigning them to the DSP with
qcom_scm_assign_mem(), and frees them on probe error or remove once
reassigned back to HLOS.  It also moves DMA mask setup earlier in
fastrpc_rpmsg_probe().

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index cdc2627bdaf2e..4b112c181fd2f 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2530,16 +2532,88 @@ static int fastrpc_init_reserved_mem(struct fastr=
pc_channel_ctx *cctx,
>  	 * userspace.
>  	 */
>  	if (domain_id =3D=3D ADSP_DOMAIN_ID) {
> -		cctx->remote_heap_addr =3D res.start;
> +		struct device_node *np;
> +		bool reusable;
> +
> +		np =3D of_parse_phandle(rdev->of_node, "memory-region", 0);
> +		reusable =3D of_property_read_bool(np, "reusable");
> +		of_node_put(np);
> +
>  		cctx->remote_heap_size =3D resource_size(&res);
> +		cctx->remote_heap_addr =3D res.start;
> +
> +		/*
> +		 * A reusable region is a CMA pool: its pages stay with the page
> +		 * allocator until they are allocated. Claim the whole pool before
> +		 * handing it to the DSP, or HLOS keeps getting pages it can no
> +		 * longer access once the hypervisor has reassigned them.
> +		 */
> +		if (reusable) {
> +			dma_addr_t dma;
> +
> +			cctx->remote_heap_cookie =3D
> +				dma_alloc_attrs(rdev, cctx->remote_heap_size,
> +						&dma, GFP_KERNEL,
> +						DMA_ATTR_NO_KERNEL_MAPPING);

[Severity: Medium]
Can this full-pool dma_alloc_attrs() call fail with -ENOMEM when
CONFIG_CMA_ALIGNMENT is 11 or 12, even if the CMA pool is completely free?

In-tree reusable Audio PD remote heap nodes (such as sm8750.dtsi at 12 MiB)
only guarantee 4 MiB alignment, whereas cma_alloc_aligned() requests
min(get_order(size), CONFIG_CMA_ALIGNMENT) alignment.

If the pool sits on a 4 MiB boundary that is not 8 MiB or 16 MiB aligned,
cma_range_alloc() gets a non-zero alignment offset and fails immediately
because the request needs every page in the pool, breaking ADSP probe or
forcing a fallback.

[Severity: Medium]
Does DMA_ATTR_NO_KERNEL_MAPPING leak unzeroed HLOS pages to the DSP VMs?

On arm64, dma_direct_alloc() routes DMA_ATTR_NO_KERNEL_MAPPING to
dma_direct_alloc_no_mapping(), which strips __GFP_ZERO and skips the
memset() that normal coherent allocations perform.

Because reusable CMA pages may have previously held userspace or file-cache
data, handing them to the DSP VMs via qcom_scm_assign_mem() under default
kernel settings (init_on_alloc and init_on_free disabled) exposes stale
HLOS memory across the VM boundary.

> +			if (!cctx->remote_heap_cookie)
> +				return -ENOMEM;
> +			cctx->remote_heap_addr =3D dma;
> +		}

[Severity: High]
Does gating dma_alloc_attrs() solely on the DT reusable property break
CONFIG_DMA_CMA=3Dn builds and allow fallback outside the reserved region?

QCOM_FASTRPC does not select DMA_CMA.  With CONFIG_DMA_CMA=3Dn, the reusable
region stays statically reserved in memblock with rmem->ops =3D=3D NULL, so
devm_of_reserved_mem_device_init() fails with -EINVAL (ignored in
fastrpc_rpmsg_probe()) and rdev->cma_area remains NULL.

dma_alloc_attrs() then falls back to buddy allocation, which exceeds
MAX_PAGE_ORDER on 4 KiB pages for an 8-12 MiB heap and fails ADSP probe
with -ENOMEM.  Even with CONFIG_DMA_CMA=3Dy, a failed cma_alloc_aligned() c=
an
silently fall back to global CMA or buddy memory outside the DT region.

Checking that rdev->cma_area is attached and validating dma =3D=3D res.start
avoids both regressions.

> +
> +		res.start =3D cctx->remote_heap_addr;
>  	}
> =20
>  	if (!cctx->vmcount)
>  		return 0;
> =20
>  	src_perms =3D BIT(QCOM_SCM_VMID_HLOS);
> -	return qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
> +	err =3D qcom_scm_assign_mem(res.start, resource_size(&res), &src_perms,
>  				  cctx->vmperms, cctx->vmcount);

[Severity: High]
Does overwriting res.start without updating res.end corrupt the size passed
to qcom_scm_assign_mem() when dma differs from the original res.start?

resource_size(&res) computes res.end - res.start + 1.  If dma_alloc_attrs()
falls back outside the reserved region (for example when rdev->cma_area is
NULL or __dma_direct_alloc_pages() falls back to alloc_pages_exact_nid()),
dma no longer matches the original res.start.

When dma < original res.start, resource_size(&res) grows to span up to the
old res.end, revoking HLOS access to unrelated live RAM and mismatching
cctx->remote_heap_size in fastrpc_free_remote_heap() so teardown fails and
leaks the buffer.  When dma > res.end, resource_size(&res) underflows.

Using a saved size (or resource_set_range()) instead of mutating res.start
alone avoids corrupting the length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b192743.b3d8fc89.1=
ab502.b187@mx.google.com?part=3D1
