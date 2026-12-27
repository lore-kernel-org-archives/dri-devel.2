Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C02606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 04:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLaHzFlE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3150810E1D4;
	Sun, 27 Dec 2026 04:44:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDDA210E1D4
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:44:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 03C0D60D9B;
 Sun, 27 Dec 2026 04:44:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94EF61F000D9;
 Sun, 27 Dec 2026 04:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798346654;
 bh=Fvl9vTKBpgLoxZfQeJL4E5ipDIcCSZZe+wWAl/zgeck=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TLaHzFlE/aCrMRbdRA7EDTdaUDC054EGvNN3DvhOwyLUnG1jDMASUbX9/mRph+4Oo
 8+rJ0nf0kb52N4Ij0wEDzcvvZpwA7c+AX8DHndLYxxEDIMRFaWBlb4i/LqLGDPZwjq
 2Hxadc/pm2aI/tFLeGHx54MDCgsv1yFoqwzbNVqRDMRdHXURP/l7kv/ikigtiXE5cx
 L6hblhTjtuGaDAP3HL1wTeaDnJoxzItBmqKvVlglDgco7j33Aj75NOLOVoh79toTEk
 nyUKUazCYFkugN9x0d3MAWeRbB91wf21BDpEQFYnABbYKRJrsmWRlpo7c7o89TYe/b
 o15AaLq279l6Q==
Message-ID: <sashiko-outbox-289405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/msm/gem: Don't unmap shared buffers from a
 shared GPU VM on close
To: "Olivier Pinard" <olivierpinard92@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
References: <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
 <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 04:44:14 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm: msm_gem_share_put() adds VM lock contention on
  non-shared VMs
- [Medium] drm/msm: msm_gem_share_put() leaks shared VMA and BO on
  -ENOMEM
- [Medium] drm/msm: unbounded wait in msm_gem_dmabuf_release() stalls
  delayed_fput
--

commit 225af312b4c1f543af47c0b1e327bf64536aaa40
Author: Olivier Pinard <olivierpinard92@gmail.com>

drm/msm/gem: Don't unmap shared buffers from a shared GPU VM on close

This commit marks gpu->vm as shared and keeps its VMAs alive across
msm_gem_close() until the last userspace handle and exported dma-buf are
released via a new share_ref counter.

> diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.c
> index 6ee0e7d146157..c949dd2b3b6c6 100644
> --- a/drivers/gpu/drm/msm/msm_gem.c
> +++ b/drivers/gpu/drm/msm/msm_gem.c

[ ... ]

> +void msm_gem_share_put(struct drm_gem_object *obj)
> +{
> +	struct msm_gem_object *msm_obj =3D to_msm_bo(obj);
> +	struct drm_gpuvm *vm;
> +	struct drm_exec exec;
> +	unsigned int gen;
> +
> +	msm_gem_vma_put(obj);
> +
> +	/* Fast path, this isn't the last one: */
> +	if (atomic_add_unless(&msm_obj->share_ref, -1, 1))
> +		return;
> +
> +	/*
> +	 * A submit that had the obj lock before us has added its fence by now,
> +	 * and later ones fail in get_user_vma_locked().
> +	 */
> +	msm_gem_lock(obj);
> +	if (!atomic_dec_and_test(&msm_obj->share_ref)) {
> +		msm_gem_unlock(obj);
> +		return;
> +	}
> +	gen =3D ++msm_obj->share_gen;
> +	vm =3D get_shared_vm_locked(obj);
> +	msm_gem_unlock(obj);

[Severity: Medium]
Can this unconditional msm_gem_lock(obj) add VM-wide lock contention on
VM_BIND and per-process VM workloads?

For MSM_BO_NO_SHARE buffers, msm_gem_new() aliases obj->resv to the
context VM lock (drm_gpuvm_resv(ctx->vm)).  Because msm_gem_close() calls
msm_gem_share_put() before the msm_context_is_vmbind(ctx) early return,
closing private buffers now contends with VM_BIND submits and ioctls.

Gating this path on priv->gpu and whether the object was ever mapped in a
shared VM would avoid locking obj->resv on non-shared VM and display-only
paths.

[ ... ]

> +	if (!msm_gem_lock_vm_and_obj(&exec, obj, vm) &&
> +	    !atomic_read(&msm_obj->share_ref) && msm_obj->share_gen =3D=3D gen)
> +		put_iova_spaces(obj, vm, true, "share_put");
> +
> +	drm_exec_fini(&exec);     /* drop locks */
> +	drm_gpuvm_put(vm);
> +}

[Severity: Medium]
Will this leak the shared VMA and GEM object if msm_gem_lock_vm_and_obj()
fails with -ENOMEM?

drm_exec_init() and drm_exec_lock_obj() allocate with GFP_KERNEL.  Under
OOM process teardown, a failed allocation skips put_iova_spaces() after
share_ref has already dropped to zero.

Because msm_gem_share_put() will not run again, the remaining
drm_gpuvm_bo holds references to obj and gpu->vm, permanently leaking the
VMA, VA range, and backing pages.

Locking drm_gpuvm_resv(vm) and obj->resv directly with a stack-allocated
ww_acquire_ctx would avoid fallible allocations on this teardown path.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/msm_gem_prime.c b/drivers/gpu/drm/msm/ms=
m_gem_prime.c
> index e1e74e9b7e6a6..90e750449ac38 100644
> --- a/drivers/gpu/drm/msm/msm_gem_prime.c
> +++ b/drivers/gpu/drm/msm/msm_gem_prime.c
> @@ -47,7 +47,7 @@ static void msm_gem_dmabuf_release(struct dma_buf *dma_=
buf)
>  {
>  	struct drm_gem_object *obj =3D dma_buf->priv;
> =20
> -	msm_gem_vma_put(obj);
> +	msm_gem_share_put(obj);
>  	drm_gem_dmabuf_release(dma_buf);
>  }

[Severity: Medium]
Is it safe to run an unbounded uninterruptible dma_resv_wait_timeout()
inside dma_buf_ops.release?

When the final fput() on an exported dma-buf runs from a kernel thread
(such as a foreign importer calling drm_prime_gem_destroy()) or an exiting
task, it executes on the single global delayed_fput_work worker, which
drains deferred file releases serially.

Because exp_info.resv shares obj->resv, msm_gem_share_put() waits
uninterruptibly with MAX_SCHEDULE_TIMEOUT on all GPU, foreign, and
DMA_BUF_IOCTL_IMPORT_SYNC_FILE fences.  This stalls all unrelated
deferred file releases system-wide until those fences signal.

Offloading the fence wait and VMA teardown to a dedicated workqueue would
avoid blocking delayed_fput_work and userspace callers closing the last
dma-buf fd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0e98b021-6b81-49bb-=
95ca-3a91547e4431@gmail.com?part=3D1
