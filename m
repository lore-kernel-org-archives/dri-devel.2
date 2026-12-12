Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920FC606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbfNp489
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05ECE10E4F6;
	Sat, 12 Dec 2026 13:32:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC3BA10E4F6
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 13:32:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 94B44401B1;
 Sat, 12 Dec 2026 13:32:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659DA1F00936;
 Sat, 12 Dec 2026 13:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797082367;
 bh=n21lheuMA8qf4QRtb4JiBs96NwFkUHP9M6feTZ4imAc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QbfNp489etX1bRWMkUX9lYk/zSelctJzb83YysirWQKsugSgxIGmdxxOYr8OIdhRk
 ovSDqyQlqKEHkTjaaQFUhl6Iw2Xq74vY/np8iTm83PD0FqqMQ0rMbyd/Gq/r3ienSZ
 8qAYIly2Uz/2fNEvExuPaJ/asMtmftyMW8a7Ey7SRx9tQgCQh/wVwGS0u1s/MIxAED
 DHnadMznhh4k7yffsx3hgTR4cy1PirEDYQ3k0wyMGu6uTTjzBVj331S5U+g31WP+xz
 jZKz0SjcO4OoKFRfL1NPIiYggdII8rhXNrzmpszPlbKZ32T8Erwl3vVxZIm81wPMxr
 i4wSlIeq883IA==
Message-ID: <sashiko-outbox-265590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 13:32:45 +0000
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
- [Critical] drm/imagination: GPU DMA UAF on failed unmap in
  pvr_vm_unmap_all()
- [High] drm/imagination: L1/L0 page table leak on failed unmap in
  pvr_vm_unmap_all()
--

commit 946e3d9216acdcf7843437c32729406b4423b4cf
Author: Gyeyoung Baek <gye976@gmail.com>

drm/imagination: Don't retry a failed unmap in pvr_vm_unmap_all()

This commit changes pvr_vm_unmap_all() to advance past each VA instead of
retrying from the start of the address space. When pvr_vm_unmap_obj_locked()
fails, it warns and removes the VA in software while leaving the hardware
page tables in place.

> diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagi=
nation/pvr_vm.c
> index cbdd15ed74fdb..b90926bfcb63d 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm.c
> @@ -887,22 +887,49 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 dev=
ice_addr, u64 size)
>  void
>  pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
>  {

[ ... ]

> +		if (WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, va_addr,
> +						    va_range))) {
> +			struct drm_gem_object *obj =3D va->gem.obj;
> +
> +			/*
> +			 * Unmap failed, so only do the SW cleanup for now.
> +			 * TODO: PTE/page table cleanup needs an unmap path
> +			 * that cannot fail (e.g. allocation failure or an
> +			 * interrupted lock wait).
> +			 */
> +			drm_gpuva_remove(va);

[Severity: High]
Does removing the VA here permanently leak the L1 and L0 page tables?

Because pvr_mmu_unmap() did not run and the VA is gone from gpuvm_mgr, the
later pvr_vm_unmap_all() in pvr_vm_context_release() sees an empty tree.
pvr_mmu_context_destroy() only calls pvr_page_table_l2_fini() for the root
L2 table, leaking all child L1/L0 tables, backing pages, and DMA mappings.

Since pvr_vm_unmap_obj_locked() uses DRM_EXEC_INTERRUPTIBLE_WAIT, an
unprivileged user can hit this path with -EINTR on a contended dma_resv
without memory pressure.

> +
> +			/*
> +			 * drm_gpuva_unlink() may drop the last reference to obj
> +			 * through the vm_bo. Since obj->resv lives inside obj,
> +			 * keep obj alive until obj->resv is unlocked.
> +			 */
> +			drm_gem_object_get(obj);
> +			dma_resv_lock(obj->resv, NULL);
> +			drm_gpuva_unlink(va);
> +			dma_resv_unlock(obj->resv);
> +			drm_gem_object_put(obj);
> +
> +			kfree(to_pvr_vm_gpuva(va));
> +		}

[Severity: Critical]
Can dropping the GEM reference here cause a GPU DMA use-after-free?

On file close, drm_file_free() runs drm_gem_release() before postclose, so
the gpuvm mapping can hold the last reference to obj.
pvr_destroy_contexts_for_file() then calls pvr_vm_unmap_all() on contexts
still referenced by in-flight GPU jobs.

If pvr_vm_unmap_obj_locked() fails with -EINTR on a contended dma_resv,
drm_gpuva_unlink() and drm_gem_object_put() release the final reference.
drm_gem_shmem_release() then DMA-unmaps and frees the backing pages while
the hardware PTEs remain valid and MMU TLBs are unflushed for active jobs.

Since pvr_vm_unmap_all() always unmaps whole VAs and pvr_mmu_unmap()
allocates no page tables, could hardware PTE teardown and the MMU flush be
done with a stack pvr_mmu_op_context before dropping the GEM reference?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-pvr-unmap-=
all-loop-v2-1-e1a86e3d491e@gmail.com?part=3D1
