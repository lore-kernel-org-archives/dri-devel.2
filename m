Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8972E606A331
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTGKt/bl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D475810E6CB;
	Sat, 19 Dec 2026 07:54:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D455510E6CB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:54:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A19F64196C;
 Sat, 19 Dec 2026 07:54:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669B91F000D9;
 Sat, 19 Dec 2026 07:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797666880;
 bh=tvYB2EAeUsXs5jlX/1ajRZ/9Bx8E4Wzkkgt7pPN21Qs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BTGKt/bl8Gl8esEAt684EdRafnP1ypOw5oCMjUEL1cwHi8ivet+XoRIFLrTmYDsOp
 z/88n+qX2qozI/8bJhgw1GhQ74WMEiniUPuImtr1wn5hs1USBaye92ZLhOLkYw7QRd
 G1FEsvfk3UDbWJ0cx72TLs/RAAw89YoTgS5SUBBcCVzGFfXddzoLc9olrybfIHKJpM
 6s0RvE3KAAaWTP1FaAZEtmqLziypOfIcu7EvfR06Z2qlFTZDGgcGHItfONfGbR6xjK
 l4e0hO9UJ/GH7st8tOlhSwoOWZlPrbNVJSmhnkY+WdyjEnWX2EKRhPXAjeyMjohtTI
 5r6ugSlEuVyaA==
Message-ID: <sashiko-outbox-279209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] drm/imagination: Route map and unmap through
 pvr_vm_bind()
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-7-fc2a400f9e83@gmail.com>
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
 <20261219-pvr-vm-bind-v3-prep-v1-7-fc2a400f9e83@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:54:39 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/imagination: GFP_KERNEL_ACCOUNT in pvr_vm_bind_ops_create()
  breaks unmaps
- [Medium] drm/imagination: pvr_vm_bind_ops_apply() violates
  fence-signalling contract
- [Medium] drm/imagination: per-op and ENOENT MMU flushes in
  pvr_vm_bind_ops_apply()
- [Low] drm/imagination: pvr_vm_bind_ops_fini() doc falsely allows
  unprepared ops
- [Low] drm/imagination: unused linux/sched.h include added in pvr_vm.c
--

commit 07984fab766c459302c309388fafd3103ff1c871
Author: Gyeyoung Baek <gye976@gmail.com>

drm/imagination: Route map and unmap through pvr_vm_bind()

This commit consolidates VM map and unmap paths into pvr_vm_bind() with
separate create, apply, and fini stages so that allocations happen outside
vm_ctx->lock and the apply stage can be shared with a future asynchronous
VM_BIND path.

> - apply (under the lock): executes, syncs and flushes. It does not
>   allocate, release or take a dma_resv.
> - fini (outside the lock): only releases.
>
> The run_job() of the upcoming asynchronous VM_BIND is in the fence
> signalling path, where it cannot allocate, release or take a dma_resv.
> Allocation therefore goes to create and release to fini, and apply
> keeps only what is allowed there.

[Severity: Medium]
Does pvr_vm_bind_ops_apply() actually stay within the fence-signalling
contract described here?

pvr_vm_bind_ops_apply() calls pvr_vm_bind_op_sync(), which invokes
pvr_mmu_flush_exec() for unmaps and overlapping maps.  On a flush failure,
pvr_mmu_flush_exec() escalates to pvr_power_reset().

pvr_power_reset() calls pvr_fw_hard_reset() -> pvr_fw_object_vmap() ->
pvr_gem_object_vmap(), which takes dma_resv_lock() and allocates via
drm_gem_shmem_vmap_locked().  It also calls pvr_queue_device_pre_reset(),
which would deadlock if invoked from a drm_sched run_job() worker.

> diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagi=
nation/pvr_vm.c
> index 43f0f5786a23f..14e7075b7b484 100644
> --- a/drivers/gpu/drm/imagination/pvr_vm.c
> +++ b/drivers/gpu/drm/imagination/pvr_vm.c
> @@ -21,6 +21,8 @@
>  #include <linux/gfp_types.h>
>  #include <linux/kref.h>
>  #include <linux/mutex.h>
> +#include <linux/sched.h>
> +#include <linux/slab.h>
>  #include <linux/stddef.h>

[Severity: Low]
Is <linux/sched.h> needed here?  No symbols from it appear to be used in
pvr_vm.c; kvzalloc_objs() and kvfree() come from <linux/slab.h>, and
GFP_KERNEL_ACCOUNT comes from <linux/gfp_types.h>.

[ ... ]

> @@ -232,6 +238,23 @@ static void pvr_vm_bind_op_sync(struct pvr_vm_bind_o=
p *op)
>  		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
>  }
> =20
> +static int pvr_vm_bind_ops_apply(struct pvr_vm_context *vm_ctx,
> +				 struct pvr_vm_bind_op *ops, u32 count)
> +{
> +	lockdep_assert_held(&vm_ctx->lock);
> +
> +	for (u32 i =3D 0; i < count; i++) {
> +		int err =3D pvr_vm_bind_op_exec(&ops[i]);
> +
> +		/* A failed op may already have changed page tables. */
> +		pvr_vm_bind_op_sync(&ops[i]);
> +		if (err)
> +			return err;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Should pvr_mmu_flush_exec() be coalesced after the loop rather than called
on every iteration of pvr_vm_bind_ops_apply()?

Because removed VAs and freed page tables stay alive until
pvr_vm_bind_ops_fini() runs after vm_ctx->lock is released, flushing
inside the loop performs O(N) synchronous firmware KCCB round-trips while
holding vm_ctx->lock instead of a single flush for the batch.

Calling pvr_vm_bind_op_sync() unconditionally also causes a failing exact
unmap (-ENOENT) to flush the MMU when prior deferred maps left flags in
pvr_dev->mmu_flush_cache_flags, since pvr_vm_bind_op_sync() checks
op->type =3D=3D PVR_VM_BIND_TYPE_UNMAP even when no page tables changed.

[ ... ]

> @@ -249,29 +272,42 @@ static void pvr_vm_bind_op_unlink_vas(struct pvr_vm=
_bind_op *bind_op)
>  	}
>  }
> =20
> -static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
> +/**
> + * pvr_vm_bind_ops_fini() - Release what an array of bind ops holds.
> + * @bind_ops: Array of bind ops, prepared or not.
> + * @count: Number of entries in @bind_ops.
> + *
> + * Release prepared and executed ops alike. The apply stage must finish
> + * syncing all modified tables under the VM lock before dropping it.
> + * Does not free @bind_ops itself, which can be a single op on the stack.
> + */
> +static void pvr_vm_bind_ops_fini(struct pvr_vm_bind_op *bind_ops, u32 co=
unt)
>  {
> -	pvr_vm_bind_op_unlink_vas(bind_op);
> +	for (u32 i =3D 0; i < count; i++) {
> +		struct pvr_vm_bind_op *bind_op =3D &bind_ops[i];
> +
> +		pvr_vm_bind_op_unlink_vas(bind_op);

[Severity: Low]
Can pvr_vm_bind_ops_fini() really accept unprepared ops as documented?

pvr_vm_bind_op_unlink_vas() unconditionally traverses bind_op->unlink_vas,
which dereferences a NULL next pointer on a zero-initialized op before
INIT_LIST_HEAD() has run.  Either the doc should require initialized ops,
or pvr_vm_bind_op_unlink_vas() should guard against a NULL unlink_vas.next.

[ ... ]

> +static struct pvr_vm_bind_op *
> +pvr_vm_bind_ops_create(struct pvr_vm_context *vm_ctx,
> +		       const struct pvr_vm_bind_desc *descs, u32 desc_count)
>  {
> -	struct pvr_vm_bind_op bind_op =3D {0};
> -
> -	int err =3D pvr_vm_bind_op_map_init(&bind_op, vm_ctx, pvr_obj,
> -					  pvr_obj_offset, device_addr,
> -					  size);
> -
> -	if (err)
> -		return err;
> +	struct pvr_vm_bind_op *bind_ops;
> +	int err;
> =20
> -	pvr_gem_object_get(pvr_obj);
> +	bind_ops =3D kvzalloc_objs(*bind_ops, desc_count, GFP_KERNEL_ACCOUNT);
> +	if (!bind_ops)
> +		return ERR_PTR(-ENOMEM);

[Severity: High]
Can GFP_KERNEL_ACCOUNT here break unmaps and firmware object teardown when
a process hits its memcg limit?

When a client hits memory.max or exits as a memcg OOM victim,
kvzalloc_objs() fails with -ENOMEM.  pvr_meta_vm_unmap() and
pvr_riscv_vm_unmap() now call pvr_vm_unmap() and discard its error, so
pvr_fw_object_fw_unmap() removes fw_obj->fw_mm_node and returns 0.

That bypasses the guard in pvr_fw_object_destroy(), leaving stale page
table entries and a leaked fw_obj->gem reference in kernel_vm_ctx while
the firmware VA range is freed back to fw_dev->fw_mm.  Userspace
DRM_IOCTL_PVR_VM_UNMAP calls also fail with -ENOMEM at the cgroup limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-pvr-vm-bin=
d-v3-prep-v1-0-fc2a400f9e83@gmail.com?part=3D7
