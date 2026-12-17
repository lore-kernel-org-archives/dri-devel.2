Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8425D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fer8BRud
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC08410E889;
	Thu, 17 Dec 2026 00:46:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8091D10E889
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:46:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C749C60E46;
 Thu, 17 Dec 2026 00:46:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7A91F00936;
 Thu, 17 Dec 2026 00:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797468403;
 bh=1fvRWqhguTkK5OYaPornwHu0tPODgUkFEd4LQEGYjV4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fer8BRud/POXhNgZ7UyomLiZ8Zjk+FsLajAPotlHTynATcGXo+vEJ5/4pjIjuD7bw
 Hu7dEtRaMYLo29/AbFObGXk8lCjKoXxOdTGm//PGW+IoR0TAMxtYCrN/LRvn1slYuX
 YTz7+VcqzU2WIjjGOJQtB96/qop6Y/k8c8FPXFTKWL3p3WYa+BXX6LHwtOO8qn1LX0
 wu2xUgMWvI/TyqUFGuYegdbBc4q4FMJykaz/K+SANBf84JZpDghojVe52Y6i4eCkTo
 BEdlV/MWSS2YuZcvJOMBLLR/z49ETg1uQ7Rc1/BEF+jt7fTuNqXH11Qm8FmL+DJreL
 V/sH6+78IrptQ==
Message-ID: <sashiko-outbox-274280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/13] accel: rocket: Reset the NPU before detaching
 the IOMMU on timeout
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001735.3242899-9-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-9-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:46:42 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] accel/rocket: rocket_reset() omits rdev->reset_lock around core
  reset
- [Medium] accel/rocket: missing reset_lock on err_unmap in
  rocket_ioctl_create_bo()
- [Medium] accel/rocket: rocket_ioctl_create_bo() loops on num_cores
  instead of max_cores
- [Medium] accel/rocket: devm_mutex_init() destroys reset_lock before
  DRM device release
- [Medium] accel/rocket: create_bo() allocates and discards shmem pages
  on -EAGAIN retry
- [Medium] accel/rocket: exclusive reset_lock serializes all concurrent
  BO map/unmap ops
- [Medium] accel/rocket: unconditional rocket_core_reset() when core is
  not RPM_ACTIVE
- [Medium] accel/rocket: unmasked shared rk_iommu/NPU IRQ races with
  rocket_core_reset()
--

commit 5092eea07ab3b14816f80f62a135267f08f7a326
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Reset the NPU before detaching the IOMMU on timeout

This commit moves iommu_detach_group() after rocket_core_reset() in
rocket_reset(), holds a runtime PM reference across the reset, and adds a
per-device reset_lock to serialize BO IOMMU map/unmap operations against
core resets.

> diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/=
rocket_device.c
> index 6753faca95f71..82e796ea398f2 100644
> --- a/drivers/accel/rocket/rocket_device.c
> +++ b/drivers/accel/rocket/rocket_device.c
> @@ -42,6 +42,10 @@ struct rocket_device *rocket_device_init(struct platfo=
rm_device *pdev,
>  	if (err)
>  		return ERR_PTR(-ENOMEM);
> =20
> +	err =3D devm_mutex_init(dev, &rdev->reset_lock);
> +	if (err)
> +		return ERR_PTR(-ENOMEM);

[Severity: Medium]
Can devm_mutex_init() destroy rdev->reset_lock while userspace still holds
open file descriptors or GEM BOs?

rdev is allocated with devm_drm_dev_alloc(), so struct rocket_device stays
alive until the final drm_dev_put().  When the last core is unbound in
rocket_remove(), devres_release_group(&drm_dev->dev, rdev_group) runs
immediately and calls mutex_destroy(&rdev->reset_lock).  Any subsequent
rocket_gem_bo_free() or rocket_ioctl_create_bo() then locks an already
destroyed mutex, triggering CONFIG_DEBUG_MUTEXES warnings.

Using drmm_mutex_init(ddev, &rdev->reset_lock) would tie the mutex lifetime
to struct drm_device.

> diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/=
rocket_device.h
> index 922d667cb58c5..5a60bfdfe32a1 100644
> --- a/drivers/accel/rocket/rocket_device.h
> +++ b/drivers/accel/rocket/rocket_device.h
> @@ -16,6 +16,7 @@ struct rocket_device {
>  	struct drm_device ddev;
> =20
>  	struct mutex sched_lock;
> +	struct mutex reset_lock;

[Severity: Medium]
Does an exclusive device-wide mutex serialize all concurrent BO map and unm=
ap
operations across independent clients?

Each open DRM file has its own iommu_domain, and both iommu_map_sgtable() a=
nd
iommu_unmap() are O(BO size) operations; rk_iommu_zap_lines() issues an MMIO
write for every 4 KiB page.  Holding reset_lock exclusively across those
calls stalls unrelated clients' CREATE_BO ioctls and drm_sched free_job
teardowns in rocket_job_cleanup() even when no reset is happening.

Since map and unmap only need exclusion against the rare core reset path, a
rw_semaphore (or percpu_rw_semaphore) with shared locking on map/unmap and
exclusive locking on reset would preserve concurrency.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 8f802df3e0f14..5443e4c167058 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -94,10 +100,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, v=
oid *data, struct drm_file *
>  	if (ret)
>  		goto err;
> =20
> -	ret =3D iommu_map_sgtable(vm->domain,
> -				rkt_obj->mm.start,
> -				shmem_obj->sgt,
> -				IOMMU_READ | IOMMU_WRITE);
> +	/*
> +	 * Don't program the IOMMU while a core reset is in progress:
> +	 * rocket_core_reset() asserts the AHB/AXI lines and concurrent IOMMU
> +	 * MMIO can be lost.  Hold the reset lock across the check and the map
> +	 * so the reset cannot start in between; fail with -EAGAIN so
> +	 * userspace retries.
> +	 */
> +	scoped_guard(mutex, &rdev->reset_lock) {
> +		for (i =3D 0; i < rdev->num_cores; i++) {
> +			if (atomic_read(&rdev->cores[i].reset.pending)) {
> +				ret =3D -EAGAIN;
> +				goto err_remove_node;
> +			}
> +		}

[Severity: Medium]
Can iterating up to rdev->num_cores race with probe/remove and miss active
cores?

rocket_probe() and rocket_remove() mutate rdev->num_cores without locking,
and rocket_remove() decrements it without compacting rdev->cores[].  On a
multi-core SoC such as RK3588, unbinding core 0 drops rdev->num_cores to 2
while core 2 remains active at rdev->cores[2], so this loop skips checking
core 2's reset.pending.

Iterating up to immutable rdev->max_cores avoids both issues, as unused slo=
ts
are zero-initialized and sibling helpers find_core_for_dev() and
sched_to_core() already do the same.

[Severity: Medium]
Does returning -EAGAIN here cause userspace retry loops to repeatedly
allocate and discard BO backing pages?

This check runs after drm_gem_shmem_create() and
drm_gem_shmem_get_pages_sgt() have already allocated, pinned, and DMA-mapped
all backing pages for args->size.  Because reset.pending stays set across a=
ll
of rocket_reset() (including drm_sched_stop() and synchronize_irq()), a
libdrm drmIoctl() retry loop will thrash full buffer allocations until the
reset finishes, and direct ioctl callers see an undocumented -EAGAIN even on
unrelated clients.

Since rocket_core_reset() only asserts reset for udelay(10), holding
reset_lock around iommu_map_sgtable() (as rocket_gem_bo_free() already does
for iommu_unmap()) avoids -EAGAIN altogether; if -EAGAIN is kept, the pendi=
ng
check should run before allocating backing pages.

> +
> +		ret =3D iommu_map_sgtable(vm->domain,
> +					rkt_obj->mm.start,
> +					shmem_obj->sgt,
> +					IOMMU_READ | IOMMU_WRITE);
> +	}

[Severity: Medium]
Should the err_unmap unwind path later in rocket_ioctl_create_bo() also hold
rdev->reset_lock?

If drm_gem_handle_create() fails after the lock is dropped, err_unmap calls
iommu_unmap() without reset_lock:

drivers/accel/rocket/rocket_gem.c:rocket_ioctl_create_bo() {
    ...
err_unmap:
	iommu_unmap(vm->domain,
		    rkt_obj->mm.start, rkt_obj->size);
    ...
}

That leaves an unserialized rk_iommu_zap_iova() MMIO path against
rocket_core_reset().

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 454d465a39e37..288bd6452fd2f 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -424,13 +424,22 @@ rocket_reset(struct rocket_core *core, struct drm_s=
ched_job *bad)
>  	scoped_guard(mutex, &core->job_lock) {
>  		put_job_ref =3D core->in_flight_job;
> =20
> -		iommu_detach_group(NULL, core->iommu_group);
> -
>  		core->in_flight_job =3D NULL;
>  	}
> =20
> -	/* Proceed with reset now. */
> +	/*
> +	 * Reset first: a wedged AXI master would make the IOMMU detach stall
> +	 * time out.  Hold a runtime PM reference while asserting the reset
> +	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
> +	 * also wipes the page-table base, so the domain is detached below to
> +	 * force re-attach.
> +	 */
> +	pm_active =3D pm_runtime_get_if_active(core->dev) > 0;
>  	rocket_core_reset(core);
> +	if (pm_active)
> +		pm_runtime_put_autosuspend(core->dev);

[Severity: High]
Does rocket_reset() omit acquiring rdev->reset_lock around the core reset?

Neither rocket_reset() nor rocket_core_reset() acquires rdev->reset_lock in
this commit, directly contradicting the commit message.  With
iommu_detach_group() moved after rocket_core_reset(), the resetting core's
rk_iommu stays attached and powered on while srst_a and srst_h are asserted,
so a concurrent rocket_gem_bo_free() calling iommu_unmap() (or a create_bo
passing the pending check before reset.pending is set) executes
rk_iommu_zap_iova() -> rk_iommu_zap_lines() during reset.

Commit "accel: rocket: Keep the IOMMU domain attached across jobs" later ad=
ds
scoped_guard(mutex, &core->rdev->reset_lock) in rocket_reset(), but omitting
it here breaks bisectability and any standalone backport of this Fixes
commit.

The commit message also refers to rocket_gem_bo_free() as
rocket_gem_free_object().

[Severity: Medium]
Can rocket_core_reset() still run while runtime suspend is gating clocks or
after the core is already suspended?

pm_runtime_get_if_active() returns 0 immediately without waiting whenever
runtime_status is RPM_SUSPENDING or RPM_SUSPENDED, yet rocket_core_reset()
is called unconditionally:

CPU0                              CPU1
rocket_reset()
  drm_sched_stop()
    /* credit_count -> 0 */
  <irq> rocket_job_handle_irq()
    pm_runtime_put_autosuspend()
    core->in_flight_job =3D NULL
                                  pm_runtime autosuspend
                                    /* RPM_SUSPENDING */
                                    rocket_device_runtime_suspend()
                                      rocket_job_is_idle() -> true
  pm_runtime_get_if_active() -> 0
  rocket_core_reset()               clk_bulk_disable_unprepare()
    reset_control_bulk_assert()       <-- clocks gated mid-reset

Asserting and deasserting synchronous srst_a and srst_h lines with clocks
being disabled or off can leave the NPU core improperly reset or hung.  Usi=
ng
pm_runtime_resume_and_get(core->dev) (or synchronizing with suspend before
deciding whether to reset) would prevent this race.

> +
> +	iommu_detach_group(NULL, core->iommu_group);

[Severity: Medium]
Can a shared rk_iommu/NPU interrupt fire and issue MMIO while
rocket_core_reset() holds the AHB/AXI reset lines asserted?

Previously, iommu_detach_group() ran rk_iommu_disable() and cleared
RK_MMU_INT_MASK before rocket_core_reset().  With detach moved below the
reset, rk_iommu interrupts remain enabled on the shared GIC_SPI line (shared
between each rknn_core_X and rknn_mmu_X with IRQF_SHARED on RK3588 and
RK3568) without disable_irq(core->irq):

CPU0                              <hardirq>
rocket_reset()
  synchronize_irq(core->irq)
  rocket_core_reset()
    reset_control_bulk_assert()
                                  rk_iommu_irq()
                                    rk_iommu_read(..., RK_MMU_INT_STATUS)
                                  rocket_job_irq_handler()
                                    rocket_pc_readl(..., INTERRUPT_RAW_STAT=
US)
                                      <-- hardirq MMIO during AHB/AXI reset

Because hardirq handlers cannot take rdev->reset_lock, bracketing
rocket_core_reset() with disable_irq(core->irq) and enable_irq(core->irq)
would prevent concurrent IRQ MMIO during reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001735.3242=
899-1-midgy971@gmail.com?part=3D8
