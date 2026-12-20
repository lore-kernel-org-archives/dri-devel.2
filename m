Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080AC606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 18:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYb+ViqK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 573D710E90B;
	Sun, 20 Dec 2026 18:09:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D909510E90B
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 18:09:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4F05160ED5;
 Sun, 20 Dec 2026 18:09:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4911F000D9;
 Sun, 20 Dec 2026 18:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797790190;
 bh=uAToCYniHn3a6AjNcsuvyssDaY0n9UD+SzDG7ZMFbzA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fYb+ViqK9jjL/zZ/llcfNVqMVqgpBq1o7xBlwqo6zhnjrqq/cxHsUitAwJrI0GGHl
 qKuoWeFTIcN2CnMNaU1NzMV36Wwa653fU0ukNr8LYREeyRKpSyfvXzu5hAblO+qU6M
 DAkJrsGCksdb16uQBhHp5EnFA6W2CszYAvdyGMxMd/iglqOpUDYVu2Nsu+Mtiaug64
 B9Ws0rAWdOre7+RLOziYaJ8g4j0gPr4bEoGqS6qsK5gO6upF87SXmBf27JkuLjN0lD
 I6Nio3R162fXL1Sv5HbzwjV3cC/PcegB/neJm0xjbNC1kJQlOuJSbyOmNubldjV8yM
 3LNB+7cYc4tBg==
Message-ID: <sashiko-outbox-280593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] misc: fastrpc: allocate reusable CMA heap before
 SCM assign
To: "Jialin Yang" <zeshimengxin71453@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-fastrpc-reusable-cma-v3-1-7eae4da1d12b@gmail.com>
References: <20261220-fastrpc-reusable-cma-v3-0-7eae4da1d12b@gmail.com>
 <20261220-fastrpc-reusable-cma-v3-1-7eae4da1d12b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:09:49 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] misc: fastrpc: UAF on fl->sctx->dev after remove clears
  remote_heap
- [Medium] misc: fastrpc: dma_alloc_coherent() fails when CMA_ALIGNMENT
  exceeds DT
- [Medium] misc: fastrpc: DMA UAF/TOCTOU freeing CMA heap in
  fastrpc_rpmsg_remove()
- [Medium] misc: fastrpc: dev_err() called under spinlock_irqsave on
  cctx->lock
- [Low] misc: fastrpc: initialize __free(device_node) rmem_np at point
  of use
--

commit 649caa0a4a1095bdab4b82044a0bc99a62862c2b
Author: Jialin Yang <zeshimengxin71453@gmail.com>

misc: fastrpc: allocate reusable CMA heap before SCM assign

This commit allocates reusable CMA reserved-memory regions for the Audio
PD via dma_alloc_coherent() before SCM memory assignment and releases
them through a shared helper on probe failure and remove.  It also guards
remote_heap_addr and remote_heap_size checks in
fastrpc_init_create_static_process() with cctx->lock.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ca5af64f39315..a91c311cbdf61 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -1571,14 +1573,14 @@ static int fastrpc_init_create_static_process(str=
uct fastrpc_user *fl,
>  		u32 pageslen;
>  	} inbuf;
>  	u32 sc;
> -	unsigned long flags;
>  	bool sent_heap =3D false;
> =20
> -	if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
> -		err =3D -ENOMEM;
> -		dev_err(fl->sctx->dev,
> -			"remote heap memory region is not added\n");
> -		return err;
> +	scoped_guard(spinlock_irqsave, &cctx->lock) {
> +		if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
> +			dev_err(fl->sctx->dev,
> +				"remote heap memory region is not added\n");
> +			return -ENOMEM;
> +		}
>  	}

[Severity: High]
Can dev_err(fl->sctx->dev, ...) use-after-free the child device after
fastrpc_rpmsg_remove()?

fastrpc_cb_probe() stores sess->dev without get_device(), and
fastrpc_rpmsg_remove() now clears remote_heap_addr and remote_heap_size
before of_platform_depopulate() frees the child platform_device.  A user
holding an open fd who calls FASTRPC_IOCTL_INIT_CREATE_STATIC after
removal will enter this branch and dereference the freed fl->sctx->dev
(also returning -ENOMEM instead of -EPIPE).

Checking !cctx->rpdev under cctx->lock and returning -EPIPE first would
avoid touching fl->sctx->dev after teardown.

[Severity: Medium]
Should dev_err() be called outside cctx->lock?

cctx->lock is taken with IRQs disabled in hot paths such as
fastrpc_context_alloc() and fastrpc_rpmsg_callback().  Calling an
unratelimited dev_err() under spinlock_irqsave(&cctx->lock) stalls local
interrupts and blocks concurrent RPCs across console output whenever
userspace invokes FASTRPC_IOCTL_INIT_CREATE_STATIC on a domain without a
remote heap.

[ ... ]

> +static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cct=
x,
> +					 struct device *rdev)
> +{

[ ... ]

> +	if (virt)
> +		dma_free_coherent(rdev, size, virt, addr);
> +}

[Severity: Medium]
Can dma_free_coherent() return CMA pages to the buddy allocator while a
live ADSP is still using or about to receive them?

fastrpc_rpmsg_remove() sets cctx->rpdev =3D NULL and immediately calls
fastrpc_release_reserved_mem() without draining in-flight
fastrpc_init_create_static_process() calls, and rpmsg_dev_remove() only
destroys rpdev->ept after remove() returns:

CPU0                                   CPU1
fastrpc_init_create_static_process()
  lock(&cctx->lock)
  pages[0] =3D remote_heap_addr/size
  unlock(&cctx->lock)
  fastrpc_internal_invoke()
    check cctx->rpdev !=3D NULL
                                       fastrpc_rpmsg_remove()
                                         cctx->rpdev =3D NULL
                                         fastrpc_release_reserved_mem()
                                           dma_free_coherent(...)
    rpmsg_send(rpdev->ept, ...)  <-- sends freed pages to DSP

Unbinding or unloading fastrpc_driver (which does not set
suppress_bind_attrs) while ADSP is live with an already-initialized static
Audio PD also frees actively used heap pages back to HLOS, risking DMA
corruption when cctx->vmcount =3D=3D 0 or DSP faults.

> +
>  static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
> -				     struct device *rdev, u32 domain_id)
> +				     struct device *rdev, u32 domain_id,
> +				     int rmem_init_err)
>  {
> +	struct device_node *rmem_np __free(device_node) =3D NULL;

[Severity: Low]
rmem_np is only used inside the if (domain_id =3D=3D ADSP_DOMAIN_ID) block
below.  Per cleanup.h conventions, it can be defined and initialized in a
single statement there so the device_node reference is dropped upon
leaving that block instead of being held across qcom_scm_assign_mem().

[ ... ]

> +			virt =3D dma_alloc_coherent(rdev, resource_size(&res),
> +						  &dma_addr, GFP_KERNEL);

[Severity: Medium]
Can dma_alloc_coherent() fail with -ENOMEM here when CONFIG_CMA_ALIGNMENT
exceeds the reserved-memory region's DT alignment?

On the dma-direct path, dma_alloc_coherent() -> dma_alloc_contiguous() ->
cma_alloc_aligned() requests alignment min(get_order(size),
CONFIG_CMA_ALIGNMENT).  Because this call allocates 100% of the device's
CMA pool, any base address less aligned than that order gives a non-zero
cma_bitmap_aligned_offset() and makes cma_range_alloc() return -EBUSY.

For example, arch/arm64/boot/dts/qcom/sdm630.dtsi defines a reusable
adsp_mem region with 4 MiB alignment and 8 MiB size.  With
CONFIG_CMA_ALIGNMENT set to 11 or 12, fastrpc_rpmsg_probe() fails with
-ENOMEM whenever memblock places the region on a 4 MiB boundary that is
not 8 MiB aligned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-fastrpc-re=
usable-cma-v3-0-7eae4da1d12b@gmail.com?part=3D1
