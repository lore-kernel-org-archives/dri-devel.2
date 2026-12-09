Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754FE606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vucwg6tg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEA3210E61D;
	Wed,  9 Dec 2026 04:11:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DFD910E670
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 04:11:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B55460F9E;
 Wed,  9 Dec 2026 04:11:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A491F0092B;
 Wed,  9 Dec 2026 04:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796789462;
 bh=VC2kpXGgZSvQcmurm+jPmkRccepJopPcHXfuei4uOko=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Vucwg6tgCTYsGws/CtRHduxEEY2VluV+nB21Sq0aLcpRFkc5a7PMcp1nYB5iiG9Jm
 bDhDoXMqYDfKdiTM1DfRwRErLWUPD9b5oF8MfHKP20+C+adRYASE3B3mocYAVsg3q1
 hPLa64yN8Ok1ImjAHghtGLsfkCgkmo7rTcO2X/NUs+hAsLzk719CYmZ1LtlysSMFtM
 KXQf+DHeLXKGQO03uGMOYp/P6vmB1MW07B0+mabZCvXdJ0GUxDlmc48T4E08t4Jbjb
 4Tlb+tDMDBwZaGlWDoibNNtwZ1Nr0wepf4SRuqAs1Zc80iVT5G7vbJSFuAalcKrT9q
 q3hrWOfCQ1tqw==
Message-ID: <sashiko-outbox-258018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau: don't wait for buffer idle on every move
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-nouveau-bo-wait-v1-1-f4634e4071cd@redhat.com>
References: <20261209-nouveau-bo-wait-v1-1-f4634e4071cd@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 04:11:01 +0000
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
- [Critical] drm/nouveau: hardware BO moves skip DMA_RESV_USAGE_BOOKKEEP
  fences
- [High] drm/nouveau: busy-spin and untimed fence waits under client
  mutex in BO move
- [High] drm/nouveau: interrupted BO move leaks kernel VMAs and demotes
  to CPU memcpy
- [Medium] drm/nouveau: TT-to-SYSTEM wait failure jumps to out and calls
  vm cleanup
--

commit 7ff0b44e6944d67730de427334f793d9104e37b9
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: don't wait for buffer idle on every move

This commit removes the unconditional ttm_bo_wait_ctx() call from
nouveau_bo_move() and instead waits only on the TT-to-SYSTEM and
software-copy fallback paths.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouve=
au/nouveau_bo.c
> index 6dcb92575eb46..56af54c15666b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1162,9 +1162,6 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool =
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

[Severity: Critical]
Can hardware-assisted moves now race with DMA_RESV_USAGE_BOOKKEEP fences and
free old_reg while an async VM_BIND job is still using it?

With the upfront ttm_bo_wait_ctx() removed, nouveau_bo_move_m2mf() relies
only on nouveau_fence_sync(nouveau_bo(bo), chan, true, ctx->interruptible).
That iterates fences with dma_resv_usage_rw(true), which is
DMA_RESV_USAGE_READ and skips DMA_RESV_USAGE_BOOKKEEP fences.

Async DRM_NOUVEAU_VM_BIND jobs attach their completion fences as
DMA_RESV_USAGE_BOOKKEEP and run op_map() without holding bo->base.resv.  On
a non-eviction move, ttm_bo_move_accel_cleanup() transfers old_reg to a
ghost BO carrying only the already-signaled copy fence and frees old_reg
immediately:

CPU0 (nouveau_bo_move)                CPU1 (nouveau_uvmm_bind_job_run)
                                      op_map()
                                        mem =3D nouveau_mem(bo->resource)
nouveau_bo_move_m2mf()
  nouveau_fence_sync() /* skips BOOKKEEP */
  drm->ttm.move()
  ttm_bo_move_accel_cleanup()
    ttm_bo_move_to_ghost()
      ttm_bo_put(ghost_obj)
        nouveau_mem_del(old_reg)
                                        nouveau_uvma_map(uvma, mem)
                                          <-- use-after-free

This causes a use-after-free on struct nouveau_mem, a NULL pointer
dereference if bo->resource is cleared first, or stale GPU PTEs pointing to
freed VRAM or host pages.

[Severity: High]
Does entering nouveau_bo_move_m2mf() with unsignaled fences now hold
drm->client.mutex across busy-spin and untimed fence waits?

Previously, ttm_bo_wait_ctx() slept interruptibly with a 15-second timeout
before cli->mutex was taken.  Without it, nouveau_bo_move_m2mf() takes
drm->client.mutex and calls nouveau_fence_sync(), exposing two regressions:

For pipelined local fences, nouveau_fence_wait(fence, false, false) runs
nouveau_fence_wait_busy(fence, false) while holding drm->client.mutex,
spinning at 100% CPU in TASK_UNINTERRUPTIBLE without yielding for up to 15
seconds and ignoring both ctx->interruptible and any -EBUSY timeout.

For non-local fences such as DRM_NOUVEAU_EXEC drm_sched fences or foreign
dma-buf fences, nouveau_fence_sync() calls dma_fence_wait() with
MAX_SCHEDULE_TIMEOUT while holding drm->client.mutex, serializing all GPU
buffer moves and risking unbounded hangs on non-interruptible move paths.

> @@ -1187,6 +1184,9 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool =
evict,
> =20
>  	if (old_reg->mem_type =3D=3D TTM_PL_TT &&
>  	    new_reg->mem_type =3D=3D TTM_PL_SYSTEM) {
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (ret)
> +			goto out;
>  		nouveau_ttm_tt_unbind(bo->bdev, bo->ttm);
>  		ttm_resource_free(bo, &bo->resource);
>  		ttm_bo_assign_mem(bo, new_reg);

[Severity: Medium]
Should this error path jump to out_ntfy instead of out?

For TT-to-SYSTEM moves, nouveau_bo_vm_bind() always leaves new_tile NULL.
Jumping to out on pre-Tesla GPUs calls nouveau_bo_vm_cleanup(bo, NULL,
&new_tile) on a still-busy BO, where dma_resv_get_singleton() returns a
refcounted dma_fence that nv10_bo_put_tile_region() ignores and never puts.

That leaks a dma_fence on every failed wait (such as no_wait_gpu swapout
retries) and falls back to an uninterruptible MAX_SCHEDULE_TIMEOUT wait on
-ENOMEM.

Similarly, if the fallback ttm_bo_wait_ctx() fails on a VRAM move with a
non-NULL new_tile, reaching out can store an unsignaled dma_fence_array or
foreign fence in tile->fence, which nouveau_fence_done() later treats as a
struct nouveau_fence.

> @@ -1211,8 +1211,9 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool =
evict,
>  		ret =3D -ENODEV;
> =20
>  	if (ret) {
> -		/* Fallback to software copy. */
> -		ret =3D ttm_bo_move_memcpy(bo, ctx, new_reg);
> +		ret =3D ttm_bo_wait_ctx(bo, ctx);
> +		if (!ret)
> +			ret =3D ttm_bo_move_memcpy(bo, ctx, new_reg);
>  	}
> =20
>  out:

[Severity: High]
Can a signal interrupting nouveau_fence_sync() leak kernel VMAs and
nvkm_memory on Tesla+ GPUs, or silently fall back to CPU memcpy?

On Tesla+ GPUs, nouveau_bo_move_m2mf() calls nouveau_bo_move_prep() to
allocate and map old_mem->vma[0..1] (taking nvkm_memory_ref() on new_reg)
before calling interruptible nouveau_fence_sync().  When a signal interrupts
that wait, out_unlock returns -ERESTARTSYS without releasing those VMAs.

Because this fallback block does not bail out on -ERESTARTSYS, a failing
ttm_bo_wait_ctx() lets TTM free new_reg while old_mem->vma[1] stays mapped
in drm->client.vmm.vmm; a retried move then overwrites old_mem->vma[0..1] in
nvif_vmm_get(), leaking the VMM ranges, page tables, and backing memory.

If the fence finishes signaling before ttm_bo_wait_ctx() runs, the fallback
swallows -ERESTARTSYS and silently demotes the hardware copy to CPU
ttm_bo_move_memcpy().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nouveau-bo=
-wait-v1-1-f4634e4071cd@redhat.com?part=3D1
