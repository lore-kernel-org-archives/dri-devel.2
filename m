Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CEE606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghA9GoNF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4409C112092;
	Wed,  9 Dec 2026 09:18:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 623FB112092
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:18:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C063A601B7;
 Wed,  9 Dec 2026 09:18:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625AA1F00A07;
 Wed,  9 Dec 2026 09:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796807899;
 bh=MtfwUliIEaD4HCqCT8WfQa404G2M2L2e/uFrbdcF+MM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ghA9GoNF1UsXT2iSidAf0QSMfQRPD/TF24SHb8Xh9L3RjSSJDSpQzEsRxoklfhozh
 GcIdW2t/MOWkFnwPen5anQY5iGd92eazqKWEKTcnXRCtuK9MdMZ5npP0FNFZ7ubjTx
 jHu0vmb4TU560AKGhoMBuiWD/XUAQB2kCJkqm35hqVaX/WLAcVT9NidZGZ84nFsmnT
 JRtmXfpCzCa4TztjhbkjvpMVUeQ+tiH+XX+2L1ARTc7eKS7djMqlVizzl7EfH4MESV
 MYzXV2Lne9lDX6hmCn6YNFXoBqVeBE7dzAnAQLyPHX/4wImiIJj6B+HoGg4Rd1hU/N
 ES/UV04mERFqQ==
Message-ID: <sashiko-outbox-258372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/nouveau: don't wait for buffer idle on every move
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-nouveau-bo-wait-v2-1-ebf21c4d9026@redhat.com>
References: <20261209-nouveau-bo-wait-v2-1-ebf21c4d9026@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:18:19 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/nouveau: nouveau_bo_move() skips fence wait before memcpy
  fallback
- [Medium] drm/nouveau: nouveau_bo_vm_cleanup() leaks fences and uses
  uninit ptr
--

commit e97bf3e25d17aeddb1789e2ef82b92d198a0424f
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: don't wait for buffer idle on every move

This commit moves the ttm_bo_wait_ctx() call in nouveau_bo_move() earlier
and limits it to moves where old_reg is present and not TTM_PL_SYSTEM,
avoiding waits on null moves and moves from system memory.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouve=
au/nouveau_bo.c
> index 6dcb92575eb46..6f4fc45fe398d 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1154,6 +1154,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool=
 evict,
>  	struct nouveau_drm_tile *new_tile =3D NULL;
>  	int ret =3D 0;
> =20
> +	if (old_reg && old_reg->mem_type !=3D TTM_PL_SYSTEM) {
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (ret)
> +			return ret;
> +	}
> +

[Severity: High]
Can a TTM_PL_SYSTEM to TTM_PL_VRAM move reach ttm_bo_move_memcpy() with
unsignaled fences still on bo->base.resv?

When drm->ttm.move is NULL (such as with nouveau.noaccel=3D1) and bo->ttm
is set, a TTM_PL_SYSTEM to TTM_PL_VRAM move skips both ttm_bo_move_null()
branches and the -EMULTIHOP path, falling back to ttm_bo_move_memcpy().

A BO in TTM_PL_SYSTEM can still hold unsignaled fences, such as a
bookkeeping fence from an async DRM_GPUVA_OP_UNMAP VM_BIND job that
skips validation in bind_lock_validate().

ttm_bo_move_memcpy() copies the pages before waiting, racing with
unsignaled writers, and then calls ttm_bo_move_sync_cleanup() ->
ttm_bo_wait_free_node(), which waits uninterruptibly ignoring
ctx->interruptible and ctx->no_wait_gpu.

If that wait times out, ttm_bo_move_sync_cleanup() warns and skips
ttm_bo_assign_mem() while ttm_bo_move_memcpy() still returns 0.  That
leaks the VRAM ttm_resource while it stays on the VRAM LRU list with
res->bo pointing at bo, causing a use-after-free once bo is freed.

Calling ttm_bo_wait_ctx() before ttm_bo_move_memcpy() (or whenever
new_reg->mem_type =3D=3D TTM_PL_VRAM) would avoid this.

>  	if (new_reg->mem_type =3D=3D TTM_PL_TT) {
>  		ret =3D nouveau_ttm_tt_bind(bo->bdev, bo->ttm, new_reg);
>  		if (ret)
> @@ -1162,9 +1168,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool =
evict,
> =20
>  	drm_gpuvm_bo_gem_evict(obj, evict);
>  	nouveau_bo_move_ntfy(bo, new_reg);
> -	ret =3D ttm_bo_wait_ctx(bo, ctx);
> -	if (ret)
> -		goto out_ntfy;
> =20
>  	if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
>  		ret =3D nouveau_bo_vm_bind(bo, new_reg, &new_tile);

[Severity: Medium]
On pre-Tesla GPUs (family < NV_DEVICE_INFO_V0_TESLA), does skipping
ttm_bo_wait_ctx() leak dma_fence references in nouveau_bo_vm_cleanup()?

Previously, ttm_bo_wait_ctx() ensured bo->base.resv had no unsignaled
fences when label out called nouveau_bo_vm_cleanup().  Now !old_reg moves
(such as a busy PRIME import in nouveau_gem_prime_import_sg_table()) and
TTM_PL_SYSTEM moves reach it with unsignaled write fences:

drivers/gpu/drm/nouveau/nouveau_bo.c:nouveau_bo_vm_cleanup() {
	...
	struct dma_fence *fence;
	int ret;

	ret =3D dma_resv_get_singleton(bo->base.resv, DMA_RESV_USAGE_WRITE,
				     &fence);
	if (ret)
		dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_WRITE,
				      false, MAX_SCHEDULE_TIMEOUT);

	nv10_bo_put_tile_region(dev, *old_tile, fence);
	*old_tile =3D new_tile;
}

nv10_bo_put_tile_region() either ignores fence when *old_tile is NULL or
takes another reference via dma_fence_get(fence), and
nouveau_bo_vm_cleanup() never calls dma_fence_put(fence), leaking the
reference returned by dma_resv_get_singleton().

This also exposes an uninitialized pointer use: if
dma_resv_get_singleton() fails with -ENOMEM, fence is left uninitialized
and passed to dma_fence_get() when *old_tile is set (after an
uninterruptible MAX_SCHEDULE_TIMEOUT wait).

Finally, if drm->ttm.move is NULL and a tiled TTM_PL_SYSTEM to
TTM_PL_VRAM move fails after nouveau_bo_vm_bind(),
nv10_bo_put_tile_region() casts a foreign or array fence to struct
nouveau_fence *, causing an out-of-bounds read in nouveau_fence_done().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nouveau-bo=
-wait-v2-1-ebf21c4d9026@redhat.com?part=3D1
