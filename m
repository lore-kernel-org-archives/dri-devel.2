Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2458360A381B
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4FMdzDc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89ABC10ECD1;
	Tue, 15 Dec 2026 01:13:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7019210ECD1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:13:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 12E8B4571A;
 Tue, 15 Dec 2026 01:13:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5CC1F02818;
 Tue, 15 Dec 2026 01:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797297206;
 bh=92kdba09DMBZk7rQPrdDWCaAp3BixRB6qEDZS09eVxc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l4FMdzDcdgq6Jq9f48oc7D+UsbXI5AYWe77PT2oPo6js+qoERKyNylDkvLnnF7WLL
 KlAB4dT7mLmkDqnlNRklC31bL4lXj/UxRLxkxI2jVwaDCV13+XUqFju45lhGRQ+jx4
 rYzzWdTeYVXVye9f0hPVdxcn/cLB91F8jTY03S0Lq4woCbfYvyQfAnq6rwW4najrvP
 g+rwJrkYPErakV1Elb/kLr/jyX2rquIIYZIdB32wcLuvojxX5+/+Dx0FTwgSJRAfoA
 QaUIuJAcWvPzmYdvAbphGfCiPNvo+Is8rjKS2gkqg/ne8YGalj/ETIXGZYACwp8Fd6
 el/LpLf/bznSw==
Message-ID: <sashiko-outbox-269743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 8/9] drm/tyr: add VM-related ioctls
To: "Alvin Sun" <alvin.sun@linux.dev>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261215-tyr-ioctls-v8-8-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
 <20261215-tyr-ioctls-v8-8-d37cfdea70e6@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 01:13:25 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/tyr: unbounded VM_BIND count triggers kvmalloc WARN_ON_ONCE
  and OOM
- [Medium] drm/tyr: mark_unusable() in vm_bind_exec_op() races and
  poisons intact VMs
- [Medium] drm/tyr: per-element copy_from_user and non-yielding loops in
  vm_bind()
- [Medium] drm/tyr: skipped deferred_cleanup() on alloc error in
  Vm::map_bo_range()
- [Low] drm/tyr: missing clippy::as_conversions expect in
  VmBindOpType::MASK
--

commit 043c3fe5037ad944a6ac272b2844dfd070949abe
Author: Alvin Sun <alvin.sun@linux.dev>

drm/tyr: add VM-related ioctls

This commit adds the PANTHOR_VM_CREATE, PANTHOR_VM_DESTROY,
PANTHOR_VM_BIND, and PANTHOR_VM_GET_STATE ioctls to Tyr, along with
per-file VM pool wiring and an unusable-state flag on Vm.

> diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
> index 54a3fc836ee3d..e5a12c9a7ee72 100644
> --- a/drivers/gpu/drm/tyr/file.rs
> +++ b/drivers/gpu/drm/tyr/file.rs

[ ... ]

> +        let count =3D usize::from_safe_cast(vmbind.ops.count);

[ ... ]

> +            let mut ops =3D KVVec::with_capacity(count, GFP_KERNEL)?;

[Severity: High]
Can an unprivileged user trigger a kvmalloc WARN_ON_ONCE or exhaust
unaccounted kernel memory by passing a large vmbind.ops.count?

PANTHOR_VM_BIND is registered with ioctl::RENDER_ALLOW, and count is
taken straight from userspace without an upper bound.  KVVec::with_capacity=
()
runs before any user memory is read and calls __kvmalloc_node_noprof()
with GFP_KERNEL (no __GFP_NOWARN and no __GFP_ACCOUNT).

With size_of::<VmBindOp>() at 48 bytes, passing count >=3D 44739243 makes
the allocation exceed INT_MAX and hits WARN_ON_ONCE(!(flags & __GFP_NOWARN))
in __kvmalloc_node_noprof(), panicking systems with panic_on_warn=3D1.
Counts just below INT_MAX / 48 allocate nearly 2 GiB of unaccounted
vmalloc memory per ioctl before touching userspace, bypassing memcg
limits.

Processing the operations in bounded chunks, or capping the allocation
and using GFP_KERNEL_ACCOUNT | __GFP_NOWARN, would avoid both.

> +            for _ in 0..count {
> +                ops.push(reader.read::<VmBindOp>()?, GFP_KERNEL)?;
> +            }
> +
> +            for (i, op) in (0u32..).zip(ops.iter()) {
> +                if let Err(e) =3D vm_bind_exec_op(&vm, file, op) {
> +                    dev_dbg!(ddev.as_ref(), "VM_BIND op {} failed: {:?}\=
n", i, e);
> +                    vmbind.ops.count =3D i;
> +                    return Err(e);
> +                }
> +            }

[Severity: Medium]
Does this loop do count separate _copy_from_user() calls and run without
preemption points on large batches?

vm_bind() already enforces vmbind.ops.stride =3D=3D size_of::<VmBindOp>(), =
so
the user array is contiguous, yet reader.read::<VmBindOp>() calls
_copy_from_user() for 48 bytes on every iteration instead of doing a bulk
copy as C Panthor does in panthor_get_uobj_array().

In the execution loop below, a batch of op.size =3D=3D 0 entries returns
immediately from vm_bind_exec_op() without locking, sleeping, or calling
cond_resched().  On PREEMPT_NONE or PREEMPT_VOLUNTARY kernels, a large
batch can monopolize the CPU without yielding.

[ ... ]

> +            vm.map_bo_range(&bo, op.bo_offset, op.size, op.va, map_flags)
> +                .inspect_err(|_| vm.mark_unusable())
> +        }
> +        Ok(VmBindOpType::Unmap) =3D> {
> +            // Unmap must not carry map-specific flags or BO references.
> +            if op.flags & !VmBindOpType::MASK !=3D 0 || op.bo_handle !=
=3D 0 || op.bo_offset !=3D 0 {
> +                dev_dbg!(
> +                    vm.dev(),
> +                    "VM_BIND UNMAP carries flags/BO refs: flags=3D{:#x} =
bo_handle=3D{} bo_offset=3D{}\n",
> +                    op.flags,
> +                    op.bo_handle,
> +                    op.bo_offset
> +                );
> +                return Err(EINVAL);
> +            }
> +            vm.unmap_range(op.va, op.size)
> +                .inspect_err(|_| vm.mark_unusable())

[Severity: Medium]
Can calling vm.mark_unusable() here race with a concurrent VM_BIND MAP
and also poison an intact VM on pre-lock allocation failures?

Vm::map_bo_range() and Vm::unmap_range() release gpuvm_unique and run
gpuvm.deferred_cleanup() before returning an exec_op() error.  During
that unlocked window, another thread on the same vm_id can pass both
is_unusable() checks and map into an out-of-sync page table:

CPU0                              CPU1
vm_bind_exec_op()
  map_bo_range()
    lock(gpuvm_unique)
    exec_op() -> Err
      (pt_out_of_sync set)
    unlock(gpuvm_unique)
    deferred_cleanup()
                                  vm_bind_exec_op()
                                    is_unusable() -> false
                                    map_bo_range()
                                      lock(gpuvm_unique)
                                      is_unusable() -> false
                                      exec_op()  <-- maps over stale PTE
  mark_unusable()

Because VmAsData::new() configures IoPageTable with quirks: 0, mapping
over a stale leaf PTE hits WARN_ON in arm_lpae_init_pte() or leaves
inconsistent mappings.

In addition, if pre-lock allocations in map_bo_range() or unmap_range()
(gpuvm.obtain() or GpuVaAlloc::new()) fail with ENOMEM before touching
the VM, chaining inspect_err() here permanently marks an untouched VM
unusable.

Calling self.mark_unusable() under gpuvm_unique when exec_op() fails
would serialize the transition against concurrent maps and avoid
poisoning intact VMs on pre-lock ENOMEM.

> diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
> index b28868627646e..b2f5c0ab5bf69 100644
> --- a/drivers/gpu/drm/tyr/vm.rs
> +++ b/drivers/gpu/drm/tyr/vm.rs

[ ... ]

> +impl VmBindOpType {
> +    /// Bits occupied by the op type in `drm_panthor_vm_bind_op::flags`.
> +    pub(crate) const MASK: u32 =3D {
> +        // CAST: The binding is `i32`; same width and a bitmask, so `as =
u32` keeps the bits.
> +        uapi::drm_panthor_vm_bind_op_flags_DRM_PANTHOR_VM_BIND_OP_TYPE_M=
ASK as u32
> +    };
> +}

[Severity: Low]
Does this cast need #[expect(clippy::as_conversions)]?

drivers/gpu/drm/tyr/tyr.rs sets #![deny(clippy::as_conversions)], so
omitting the expect attribute breaks CLIPPY=3D1 builds of the driver.

[ ... ]

> @@ -777,7 +830,22 @@ pub(crate) fn map_bo_range(
>          };
>          let result =3D {
>              let mut gpuvm_unique =3D self.gpuvm_unique.lock();
> -            self.exec_op(gpuvm_unique.as_mut().get_mut(), req, &mut reso=
urces)
> +            // Check under the GPUVM lock, which the kill path also take=
s to
> +            // unmap, so this serializes against a concurrent teardown.
> +            if self.is_unusable() {
> +                dev_err!(
> +                    self.dev,
> +                    "Failed to map VA {:#x}..{:#x}: VM is unusable\n",
> +                    req.region.start,
> +                    req.region.end
> +                );
> +                // Drop the vm_bo reference before the deferred cleanup
> +                // below runs; otherwise the vm_bo would leak.
> +                drop(req);
> +                Err(EINVAL)
> +            } else {
> +                self.exec_op(gpuvm_unique.as_mut().get_mut(), req, &mut =
resources)
> +            }
>          };
>          // We flush the defer cleanup list now. Things will be different=
 in
>          // the asynchronous VM_BIND path, where we want the cleanup to

[Severity: Medium]
Can Vm::map_bo_range() still leak a zombie GpuVmBo on gpuvm->bo_defer if
one of the GpuVaAlloc::new() allocations right above this hunk fails?

Just before locking gpuvm_unique, map_bo_range() obtains the vm_bo and
then allocates three GpuVaAlloc slots:

drivers/gpu/drm/tyr/vm.rs:Vm::map_bo_range() {
    ...
        let req =3D VmOpRequest {
            op_type: VmOpType::Map(VmMapArgs {
                vm_bo: self.gpuvm.obtain(bo, ())?,
                flags,
                bo_offset,
            }),
            region: va..va_end,
        };
        let mut resources =3D VmOpResources {
            preallocated_gpuvas: [
                Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
    ...
}

If GpuVaAlloc::new() returns ENOMEM, map_bo_range() returns early without
calling self.gpuvm.deferred_cleanup(), leaving the dropped vm_bo queued on
gpuvm->bo_defer.  With PANTHOR_VM_BIND and PANTHOR_VM_DESTROY now running
concurrently, if Vm::kill() finishes its deferred_cleanup() before that
early return drops req, the zombie vm_bo still holds a drm_gpuvm reference
and forms an unbreakable reference cycle, leaking the drm_gpuvm, the BO,
and a drm_device reference.

Allocating resources before calling self.gpuvm.obtain() would avoid
needing deferred cleanup on allocation failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tyr-ioctls=
-v8-0-d37cfdea70e6@linux.dev?part=3D8
