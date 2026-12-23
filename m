Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3BF606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMr9SuCB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11DD710EAD3;
	Wed, 23 Dec 2026 00:16:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AC8910EA89
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 00:16:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 68CBF6012A;
 Wed, 23 Dec 2026 00:16:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034131F000D9;
 Wed, 23 Dec 2026 00:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797984974;
 bh=f8gdjSf1WjCrKdrru6fKqcY21bLaOsJGtr3Qwej/f0U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QMr9SuCB0oIaCI+DG/8x9JXOf5tTV+zMV+vYdwTRbNC/M7WzTmRX9J1w5vI2eZwgo
 AMCbcBSv0wrvCbWrYp8OqTJaPw94gvuOe1tkl6mL+aCaXClpzk8p0+GGTbu0gyvuYV
 KGeo+A0EeZ6VZBw4KPpAn18BE4r3OQXjCX6QUHMhAmdtzaq6fLkwR6cBE0258mk2iH
 efrAYtQoRZ3Al48IrUDbJdaNCAKLkxZ13DDyE6uz5OtqM65iaBC07QZJeL/Piaomqm
 Rk72Pnn5QGRfADHecBlFna7c3FbhBfqWk96LImzOCV6xWOGJq+/8+M/5U8MJEuWLgs
 wwWUhNAetCuWw==
Message-ID: <sashiko-outbox-285165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] misc: fastrpc: allocate reusable CMA heap before
 SCM assign
To: "Jialin Yang" <zeshimengxin71453@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-fastrpc-reusable-cma-v4-1-061ab02e6c56@gmail.com>
References: <20261222-fastrpc-reusable-cma-v4-0-061ab02e6c56@gmail.com>
 <20261222-fastrpc-reusable-cma-v4-1-061ab02e6c56@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 00:16:13 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] misc: fastrpc: dma_alloc_coherent() fails when CMA_ALIGNMENT
  exceeds DT
- [Medium] misc: fastrpc: TOCTOU and CMA DMA UAF in
  fastrpc_rpmsg_remove()
--

commit 33d6fd1ce506bb3ce8958a3687b86a1114a418bf
Author: Jialin Yang <zeshimengxin71453@gmail.com>

misc: fastrpc: allocate reusable CMA heap before SCM assign

This commit allocates reusable CMA reserved-memory regions for ADSP
channels with dma_alloc_coherent() before SCM assignment and frees them
on probe failure and remove.  It also guards remote heap reads in
fastrpc_init_create_static_process() with cctx->lock.

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ca5af64f39315..fa63c68cc3e58 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c

[ ... ]

> @@ -2647,21 +2712,71 @@ static int fastrpc_init_reserved_mem(struct fastr=
pc_channel_ctx *cctx,

[ ... ]

> +			virt =3D dma_alloc_coherent(rdev, resource_size(&res),
> +						  &dma_addr, GFP_KERNEL);
> +			if (!virt)
> +				return -ENOMEM;
> +
> +			if (dma_addr !=3D res.start) {
> +				dev_err(rdev,
> +					"reserved heap allocated at %pad, expected %pa\n",
> +					&dma_addr, &res.start);
> +				dma_free_coherent(rdev, resource_size(&res),
> +						  virt, dma_addr);
> +				return -ENOMEM;
> +			}

[Severity: Medium]
Can this dma_alloc_coherent() call fail with -ENOMEM when
CONFIG_CMA_ALIGNMENT exceeds the reserved-memory region's DT alignment?

On arm64 direct DMA, dma_alloc_coherent() reaches cma_alloc_aligned(),
which passes align =3D min(get_order(size), CONFIG_CMA_ALIGNMENT) to
cma_alloc().  Because the request spans the entire CMA pool, any non-zero
alignment offset in cma_range_alloc() fails even when the pool is free.

__dma_direct_alloc_pages() then falls back to alloc_pages_exact_nid(),
which either fails or allocates outside res.start and trips the
dma_addr !=3D res.start check, failing fastrpc_rpmsg_probe().

For example, arch/arm64/boot/dts/qcom/sdm630.dtsi defines adsp_mem as a
reusable shared-dma-pool with 4 MiB alignment and 8 MiB size.  With
CONFIG_CMA_ALIGNMENT set to 11 or 12, placing adsp_mem on a 4 MiB
boundary that is not 8 MiB-aligned breaks ADSP FastRPC probe.

[ ... ]

> @@ -2836,25 +2958,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_devi=
ce *rpdev)
>  		fastrpc_notify_users(user);
>  	spin_unlock_irqrestore(&cctx->lock, flags);
> =20
> -	if (cctx->remote_heap_size && cctx->vmcount) {
> -		u64 src_perms =3D 0;
> -		int err, i;
> -		struct qcom_scm_vmperm dst_perms;
> -
> -		for (i =3D 0; i < cctx->vmcount; i++)
> -			src_perms |=3D BIT(cctx->vmperms[i].vmid);
> -
> -		dst_perms.vmid =3D QCOM_SCM_VMID_HLOS;
> -		dst_perms.perm =3D QCOM_SCM_PERM_RWX;
> -
> -		err =3D qcom_scm_assign_mem(cctx->remote_heap_addr,
> -					  cctx->remote_heap_size, &src_perms,
> -					  &dst_perms, 1);
> -		if (err)
> -			dev_err(&rpdev->dev,
> -				"Failed to assign memory back to HLOS: addr %pa size %#llx err %d\n",
> -				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
> -	}
> +	fastrpc_release_reserved_mem(cctx, &rpdev->dev);
> =20
>  	of_platform_depopulate(&rpdev->dev);

[Severity: Medium]
Can fastrpc_release_reserved_mem() free the CMA heap back to the buddy
allocator while a live ADSP is still using it?

fastrpc_driver does not set suppress_bind_attrs and allows module unload,
so fastrpc_rpmsg_remove() can run while the ADSP is still live.  Because
glink_device_ops has no announce_destroy callback, rpdev->ept stays open
throughout fastrpc_rpmsg_remove():

CPU0                                CPU1
fastrpc_init_create_static_process()
  lock(&cctx->lock)
  pages[0] =3D remote_heap
  unlock(&cctx->lock)
  fastrpc_internal_invoke()
    fastrpc_invoke_send()
      rpmsg_send(cctx->rpdev->ept, ...)
                                    fastrpc_rpmsg_remove()
                                      cctx->rpdev =3D NULL
                                      fastrpc_release_reserved_mem()
                                        dma_free_coherent(...)
                                          <-- freed while DSP uses it

Because fastrpc_rpmsg_remove() neither drains in-flight ioctls nor checks
whether the static Audio PD is still active, dma_free_coherent() returns
pages that the DSP is receiving or already using to the HLOS buddy
allocator, risking DMA corruption of HLOS memory (especially when
cctx->vmcount =3D=3D 0) or DSP faults.

Separately, because fastrpc_init_create_static_process() drops cctx->lock
before calling fastrpc_internal_invoke(), fastrpc_rpmsg_remove() can also
clear cctx->rpdev before fastrpc_invoke_send() dereferences
cctx->rpdev->ept, causing a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-fastrpc-re=
usable-cma-v4-0-061ab02e6c56@gmail.com?part=3D1
