Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B941606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS7pRaZE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D816E10E548;
	Sat, 19 Dec 2026 07:52:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDE9E10E6B1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:52:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A800942F3C;
 Sat, 19 Dec 2026 07:52:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C051F000D9;
 Sat, 19 Dec 2026 07:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797666723;
 bh=ewdptOnsdeOGV3i6I6lpev/0oKUnZZoUy3NeCBGJzxU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bS7pRaZEad2A/g+0bosTn2Bo5PMBFjI19No0h1WAZrJnSujTQztxMAzmuQfURxBLg
 ULxfgukDGJTTkYQP6j+D+544akJ3ep0+ULH82kDEnUij3LhfQUOdP0IqHU42Y1HdEH
 joFmskiRTLF/UR0YSoTv629N2ZLRMeJe+jJBrEOmMwPun1FzBn5f4icdiwtUtyUBgm
 xsKV/V4/O08YqBF7pLvCzDRow6BognnEy1MUhjj0hd6wzZz0sD9QuJGKTrsC3W+mNK
 IFa4+t04ToLa2Qzgxrp/MBv09Z5akPBps9myPrPYTZIHYHjLcmoKuloqIlkNNuGGxv
 8V2y1lh3SBMpg==
Message-ID: <sashiko-outbox-279208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] drm/imagination: Sync and flush the MMU before
 releasing bind resources
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-1-fc2a400f9e83@gmail.com>
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
 <20261219-pvr-vm-bind-v3-prep-v1-1-fc2a400f9e83@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:52:03 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/imagination: pvr_vm_bind_op_sync() under
  drm_gpuvm_exec_lock() deadlocks
--

commit 717d73f1f002a1720ed852e22566e7aaf6a8e6c1
Author: Gyeyoung Baek <gye976@gmail.com>

drm/imagination: Sync and flush the MMU before releasing bind resources

This commit moves page-table DMA syncing and synchronous MMU flushing out
of pvr_mmu_op_context_destroy() into a new pvr_vm_bind_op_sync() helper,
called right after pvr_vm_bind_op_exec() in pvr_vm_map() and
pvr_vm_unmap_obj_locked().

> diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagi=
nation/pvr_vm.c
> index 7b9701466c1fd..7640867ed276a 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm.c
> @@ -212,6 +212,15 @@ static int pvr_vm_bind_op_exec(struct pvr_vm_bind_op=
 *bind_op)
>  	return -EINVAL;
>  }
> =20
> +static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
> +{
> +	pvr_mmu_op_context_sync(op->mmu_op_ctx);
> +
> +	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
> +	if (op->type =3D=3D PVR_VM_BIND_TYPE_UNMAP)
> +		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
> +}
> +
>  static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
>  {
>  	drm_gpuvm_bo_put(bind_op->gpuvm_bo);

[ ... ]

> @@ -733,6 +742,7 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_=
gem_object *pvr_obj,
>  		goto err_cleanup;
> =20
>  	err =3D pvr_vm_bind_op_exec(&bind_op);
> +	pvr_vm_bind_op_sync(&bind_op);
> =20
>  	drm_gpuvm_exec_unlock(&vm_exec);
> =20
> @@ -789,6 +799,7 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
>  		goto err_cleanup;
> =20
>  	err =3D pvr_vm_bind_op_exec(&bind_op);
> +	pvr_vm_bind_op_sync(&bind_op);
> =20
>  	drm_gpuvm_exec_unlock(&vm_exec);

[Severity: High]
Can calling pvr_vm_bind_op_sync() before drm_gpuvm_exec_unlock() deadlock
with the GPU IRQ thread on a free-list BO's dma_resv?

pvr_device_irq_thread_handler() runs pvr_fwccb_process() before
pvr_kccb_wake_up_waiters().  When a free-list BO is unmapped while the
firmware sends a freelist grow or reconstruction command:

CPU0                          irq thread
----                          ----------
pvr_vm_unmap_obj_locked()
  drm_gpuvm_exec_lock()
    lock(free_list->obj->resv)
  pvr_mmu_flush_exec()
    pvr_kccb_wait_for_completion()
                              pvr_device_irq_thread_handler()
                                pvr_fwccb_process()
                                  ...
                                    pvr_gem_object_vmap(free_list->obj)
                                      dma_resv_lock(obj->resv) <-- blocks
    (times out)
    pvr_power_reset(..., true)
      disable_irq(pvr_dev->irq) <-- waits for irq thread

This hangs the IRQ thread with reset_sem held for writing, wedging GPU
operations and system suspend or shutdown.

On any KCCB error or timeout, pvr_power_reset() also calls
pvr_fw_hard_reset() -> pvr_fw_object_vmap() -> dma_resv_lock(..., NULL)
while drm_gpuvm_exec_lock() already holds reservation locks, violating
ww_mutex nesting and inverting lock order with reset_sem and fw_objs.lock.

Holding the reservation locks across pvr_vm_bind_op_sync() also stalls
concurrent dma_resv waiters across the blocking KCCB round-trip (and
across page-table DMA sync in pvr_vm_map()).

Later in this series, commit "drm/imagination: Stop locking reservations
around map and unmap" removes drm_gpuvm_exec_lock() from both functions,
but this patch introduces the deadlock across intermediate commits and
carries a Fixes tag that could backport it without that change.

Calling pvr_vm_bind_op_sync() right after drm_gpuvm_exec_unlock() (still
under vm_ctx->lock and before pvr_vm_bind_op_fini()) avoids holding the
reservation locks across the sync and flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-pvr-vm-bin=
d-v3-prep-v1-0-fc2a400f9e83@gmail.com?part=3D1
