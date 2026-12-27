Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DDA606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 00:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xy2wmDEY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 108E610E204;
	Sun, 27 Dec 2026 00:58:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99C3910E204
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:58:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 738EA60008;
 Sun, 27 Dec 2026 00:58:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E191F000DA;
 Sun, 27 Dec 2026 00:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798333098;
 bh=HEsm2tSXvjUy4iGGPiNr7vrbaXYXbN2/JFUDV9p7wvQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Xy2wmDEYCS64M7oUYO2jrw+ZUcq0uAw8XgPphR/NYr6F5d83IS8sdmmga2gYKkmhn
 RBjYaTP4cEJdpPxqIUXDCeO9AvvBaeuMGWl8dneDyKhGfDucC5/At/HyLry/gpEe33
 8CXxPH0DlLs5MyYix9E/g/6MdCzmt6neoOg5M2hAfvZQ1vcvkvW9a83Zby9SoXMUxV
 1+zhf02vr9X+WUclz5BLnk/wqGrQ2qPRII1mPX16L92iWBt6T6nkRSv8KRzHHrZefT
 BrsDIkAGD1H27MVnoaQyZrcsZGLsWEKRXFPfsF6IR2KH/q195oqobjWQPb6G4fbvtD
 bxtNUJpSrGSUw==
Message-ID: <sashiko-outbox-289303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/gem: Don't unmap shared buffers from a shared
 GPU VM on close
To: "Olivier Pinard" <olivierpinard92@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
References: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 00:58:17 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/msm: TOCTOU race in msm_gem_vma_put() unmaps active GPU/KMS
  VMAs
- [High] drm/msm: unbounded wait in msm_gem_vma_put() blocks KMS and
  delayed_fput
- [Medium] drm/msm: msm_gem_shared_gpu_vm() misses a6xx+ fallback to
  shared gpu->vm
- [Medium] drm/msm: msm_gem_vma_put() ignores msm_gem_lock_vm_and_obj()
  error
- [Medium] drm/msm: UAF and NULL deref of priv->gpu in
  msm_gem_shared_gpu_vm()
- [Medium] drm/msm: msm_gem_vma_put() locks gpu->vm and waits on
  unmapped buffers
- [Low] drm/msm: stale kms->vm-only comments on vma_ref and
  msm_gem_vma_get()
--

commit 92592d0602a575de2078ac94ceb0a7c079a43c58
Author: Olivier Pinard <olivierpinard92@gmail.com>

drm/msm/gem: Don't unmap shared buffers from a shared GPU VM on close

On GPUs that share gpu->vm across all contexts, this patch skips VMA
teardown in msm_gem_close() and instead unmaps the shared GPU VM when
vma_ref drops to zero in msm_gem_vma_put().

> diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
> index 6ee0e7d146157..a91b9853097d3 100644
> --- a/drivers/gpu/drm/msm/msm_gem.c
> +++ b/drivers/gpu/drm/msm/msm_gem.c

[ ... ]

> @@ -98,13 +105,41 @@ void msm_gem_vma_get(struct drm_gem_object *obj)
>  	atomic_inc(&to_msm_bo(obj)->vma_ref);
>  }

[Severity: Low]
The comment above msm_gem_vma_get() still says "Get/put for kms->vm VMA",
and the kernel-doc for struct msm_gem_object::vma_ref in
drivers/gpu/drm/msm/msm_gem.h also mentions only kms->vm.  Should both be
updated now that vma_ref also governs teardown of shared gpu->vm VMAs?

> +/*
> + * Without per-process address spaces (a2xx..a5xx) all contexts use gpu-=
>vm, and
> + * userspace of any of them may have cached the iova of a shared buffer.=
  So one
> + * context closing its handle must not unmap the buffer for the others.
> + */
> +static struct drm_gpuvm *msm_gem_shared_gpu_vm(struct msm_drm_private *p=
riv)
> +{
> +	struct msm_gpu *gpu =3D priv->gpu;
> +
> +	if (!gpu || gpu->funcs->create_private_vm)
> +		return NULL;
> +
> +	return gpu->vm;
> +}

[Severity: Medium]
Can msm_gem_shared_gpu_vm() miss a6xx and newer GPUs that fall back to
sharing gpu->vm?

In msm_gpu_create_private_vm(), when gpu->funcs->create_private_vm()
fails (for example, msm_iommu_pagetable_create() returning -ENODEV when
ttbr1_cfg is absent), kernel-managed contexts fall back to
drm_gpuvm_get(gpu->vm).  Because create_private_vm is non-NULL,
msm_gem_shared_gpu_vm() returns NULL, so msm_gem_close() still unmaps
shared buffers out from under other contexts and triggers the same GPU
faults and lockups.

Existing helpers such as valid_per_process_vm() check vm !=3D gpu->vm
instead.  Recording shared-VM fallback usage on struct msm_gpu would let
both msm_gem_close() and msm_gem_vma_put() handle this case consistently
without leaking the gpu->vm VMA.

[Severity: Medium]
Can msm_gem_shared_gpu_vm() hit a use-after-free on priv->gpu or a NULL
pointer dereference on priv during device unbind?

Open GEM handles and exported dma-bufs can outlive drm_dev_unregister().
During msm_drm_uninit(), adreno_unbind() destroys and frees priv->gpu
without clearing priv->gpu, and msm_drm_uninit() then clears
ddev->dev_private:

CPU0                              CPU1
msm_drm_uninit()
  component_unbind_all()
    adreno_unbind()
      gpu->funcs->destroy(gpu)
      kfree(a3xx_gpu)
                                  msm_gem_close() / msm_gem_dmabuf_release()
                                    msm_gem_vma_put()
                                      msm_gem_shared_gpu_vm(priv)
                                        gpu->funcs->create_private_vm
                                          <-- use-after-free
  ddev->dev_private =3D NULL

Once ddev->dev_private is cleared, any later msm_gem_close() or
msm_gem_vma_put() also dereferences a NULL priv pointer in
msm_gem_shared_gpu_vm().

>  void msm_gem_vma_put(struct drm_gem_object *obj)
>  {
>  	struct msm_drm_private *priv =3D obj->dev->dev_private;
> +	struct drm_gpuvm *vm;
> =20
>  	if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
>  		return;
> =20
> +	vm =3D msm_gem_shared_gpu_vm(priv);
> +	if (vm) {
> +		struct drm_exec exec;
> +
> +		dma_resv_wait_timeout(obj->resv, DMA_RESV_USAGE_BOOKKEEP, false,
> +				      MAX_SCHEDULE_TIMEOUT);

[Severity: High]
Can this uninterruptible wait block KMS modeset locks or stall
delayed_fput_work?

Previously, dma_resv_wait_timeout() ran only in msm_gem_close(), but
msm_gem_vma_put() is also called from msm_framebuffer_cleanup() and
msm_gem_dmabuf_release().  On async updates, synchronous atomic commits,
or when drm_atomic_helper_wait_for_fences() is interrupted by a signal,
drm_atomic_helper_commit() invokes cleanup_fb synchronously while holding
DRM modeset locks, turning an interrupted wait into an uninterruptible
infinite wait under those locks.

When the last reference is dropped via msm_gem_dmabuf_release() from a
kthread or exiting task, the same infinite wait runs on the single global
delayed_fput_work worker, stalling deferred file closes system-wide.

[Severity: Medium]
Does this unnecessarily wait on obj->resv and contend on gpu->vm's
reservation lock for buffers that were never mapped into the GPU?

msm_open() loads priv->gpu unconditionally, and msm_gem_close() calls
msm_gem_vma_put() before checking ctx->vm, so dumb buffers and KMS-only
buffers still enter this path on a2xx..a5xx.  Because every GPU submit
locks drm_gpuvm_resv_obj(gpu->vm) in submit_lock_objects(), acquiring it
here without checking whether obj has any gpu->vm mapping serializes
non-GPU buffer teardown against active GPU submissions.

> +		msm_gem_lock_vm_and_obj(&exec, obj, vm);
> +		put_iova_spaces(obj, vm, true, "vma_put");
> +		drm_exec_fini(&exec);     /* drop locks */
> +	}

[Severity: Medium]
Does this ignore an -ENOMEM return from msm_gem_lock_vm_and_obj()?

If drm_exec_lock_obj() fails to grow exec->objects in
drm_exec_obj_locked(), msm_gem_lock_vm_and_obj() unlocks and returns
-ENOMEM.  Proceeding to put_iova_spaces() then mutates obj->gpuva.list
and the shared gpu->vm without holding either reservation lock.

[Severity: High]
Can a concurrent open, scanout prepare, or GPU submit race with
msm_gem_vma_put() and have its live VMA torn down?

vma_ref is decremented outside any lock, followed by an unlocked
dma_resv_wait_timeout(), and neither vma_ref nor obj->resv is re-checked
once msm_gem_lock_vm_and_obj() is acquired:

CPU0                              CPU1
drm_gem_object_release_handle()
  msm_gem_close()
    msm_gem_vma_put()
      vma_ref: 1 -> 0
      dma_resv_wait_timeout()
                                  drm_gem_open_ioctl()
                                    msm_gem_open()
                                      vma_ref: 0 -> 1
                                    MSM_INFO_GET_IOVA (caches iova)
      msm_gem_lock_vm_and_obj()
      put_iova_spaces(obj, vm, ...) <-- unmaps live gpu->vm VMA

The same window affects msm_framebuffer_prepare() (tearing down a pinned
kms->vm scanout VMA and leaking msm_obj->pin_count), and a concurrent
DRM_IOCTL_MSM_GEM_SUBMIT that pins obj and attaches a new fence between
dma_resv_wait_timeout() and msm_gem_lock_vm_and_obj() can have its IOMMU
mapping and IOVA node freed while GPU DMA is in flight.

Re-checking vma_ref =3D=3D 0 under the lock for both gpu->vm and kms->vm, a=
nd
verifying dma_resv_test_signaled() under the lock for gpu->vm (retrying
the wait if unsignaled fences appeared), would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cf4cb481-f091-4696-=
b265-9fe3c63f799b@gmail.com?part=3D1
