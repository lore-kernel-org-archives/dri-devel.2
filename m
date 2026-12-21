Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88449606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSxYqWro
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E865210E949;
	Mon, 21 Dec 2026 12:33:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71B8F10E949
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:33:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2C6B543903;
 Mon, 21 Dec 2026 12:33:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48491F000D9;
 Mon, 21 Dec 2026 12:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856417;
 bh=eIdS3Y32Jh3Ytiri2Cc7Y/ZL6tuXbVtGijOGmY7Vn8I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jSxYqWro8wzLCntk8j3VSnxMco6I4U4xM7e7KXW2HOMhUoN/l4gl5GM4FIkgJJLXL
 ARV/S19i6PbxSP3x41PqVVLCjT1XtJgN427nYogJgfS7yEegrKsSlwX4neQCCj97Qu
 FWXz+EZ1Wot9LkCQxDvIEH7l5jQhUd9mbJ15Yobu7khOGN0A58/5pAVEHRX05W0QbO
 SHxt4YE38/CtkubE7wlgYDrsoX6cYTJ6octPDvdOLeZz3EoGdya/YJT5kBWKxzX2z9
 G7XVe2WgzU+Hdpp2ZNG1cTjB+xFJJqbD7xAfLa/eJcIA0xycTrIkyKdPp+N+j1UumM
 D5q7YjlFS22rg==
Message-ID: <sashiko-outbox-281625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/09] accel: rocket: Keep the IOMMU domain attached
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221115702.99742-6-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
 <20261221115702.99742-6-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:33:34 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] accel/rocket: core->vm_lock mutex is never initialized
- [High] accel/rocket: rocket_postclose() races rocket_reset() to detach
  active IOMMU
- [Medium] accel/rocket: unclocked MMIO writes in rocket_core_fini()
- [Medium] accel/rocket: rocket_core_fini() leaks in-flight job PM ref
  and clocks
- [Medium] accel/rocket: IRQ teardown race in rocket_core_fini() before
  reset
- [Medium] accel/rocket: idle fd close wakes suspended cores under
  reset_lock
- [Medium] accel/rocket: kept-attached domain triggers per-page IOTLB
  zap storms on BO ops
--

commit 2041e25202c2381e59991925fb340a78ca980f4c
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep the IOMMU domain attached

This commit keeps each NPU core's IOMMU domain attached across jobs by
caching a reference-counted rocket_vm pointer under a new per-core
vm_lock, detaching it on VM switch, reset, fd close, and core teardown.

> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/ro=
cket_core.c
> index 1d96db868c6e6..a932c3e1fd398 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c

[ ... ]

> @@ -98,13 +100,75 @@ int rocket_core_init(struct rocket_core *core)
>  	return 0;
>  }
> =20
> +/* Caller must hold core->vm_lock. */
> +void rocket_core_detach_vm(struct rocket_core *core)
> +{
> +	struct rocket_vm *vm =3D core->attached_vm;
> +	bool pm_held =3D false;
> +
> +	if (!vm)
> +		return;
> +
> +	/*
> +	 * Serialize with rk_iommu_resume()/rk_iommu_enable(), which run as
> +	 * part of core->dev's runtime resume chain and dereference the
> +	 * attached domain: wait for any in-progress resume to finish before
> +	 * detaching and dropping the VM reference, or the domain could be
> +	 * freed while the IOMMU is still reading it.
> +	 */
> +	pm_held =3D pm_runtime_enabled(core->dev) &&
> +		  pm_runtime_resume_and_get(core->dev) =3D=3D 0;
> +
> +	iommu_detach_group(NULL, core->iommu_group);
> +
> +	if (pm_held)
> +		pm_runtime_put_autosuspend(core->dev);
> +
> +	rocket_vm_put(vm);
> +	core->attached_vm =3D NULL;
> +}

[Severity: Medium]
Does pm_runtime_resume_and_get() wake already-suspended cores on an idle
fd close while holding rdev->reset_lock?

When a client closes its fd after the 50 ms autosuspend delay,
rocket_postclose() holds the device-global rdev->reset_lock across all
cores and calls rocket_core_detach_vm().  For each runtime-suspended core
this powers up the NPU and IOMMU, runs rk_iommu_enable() immediately
followed by rk_iommu_disable(), and re-arms the 50 ms autosuspend timer,
stalling concurrent rocket_ioctl_create_bo() and rocket_gem_bo_free()
calls for other clients.

rk_iommu_identity_attach() already skips hardware disable when the IOMMU
is suspended, so calling iommu_detach_group() followed by
pm_runtime_barrier(core->dev) would synchronize with an in-progress
resume without waking idle cores.

> =20
>  void rocket_core_fini(struct rocket_core *core)
>  {
> +	bool pm_held;
> +
> +	/*
> +	 * Stop the scheduler before tearing down the IOMMU so an in-flight
> +	 * job can no longer touch the (about to be detached) domain.
> +	 */
> +	rocket_job_fini(core);
> +
> +	/*
> +	 * Quiesce the core under the reset lock so no BO map/unmap can race
> +	 * the reset, then detach under the VM lock.  Take a runtime PM
> +	 * reference first (which also resumes the IOMMU through the device
> +	 * link), synchronize the IRQ, and put the reference synchronously so
> +	 * the clocks are really off before pm_runtime_disable().  The IRQ is
> +	 * not disabled here: the line is shared between cores and that would
> +	 * unbalance the disable count for the next user.
> +	 */
> +	pm_held =3D pm_runtime_enabled(core->dev) &&
> +		  pm_runtime_resume_and_get(core->dev) =3D=3D 0;
> +
> +	/* Mask and clear the NPU interrupts so no IRQ fires mid-teardown. */
> +	scoped_guard(mutex, &core->job_lock) {
> +		rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
> +		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
> +	}

[Severity: Medium]
Can these rocket_pc_writel() calls access unclocked and unpowered
registers when pm_held is false?

If pm_runtime_resume_and_get() fails during rocket_core_init(), it calls
rocket_core_fini() with clocks off and runtime_error set, so pm_held is
false here.  Writing to core->pc_iomem in that state can trigger a bus
hang or SError on Rockchip SoCs.  Guarding these two writes with
if (pm_held), as rocket_reset() does, avoids unclocked MMIO.

> +	synchronize_irq(core->irq);
> +	scoped_guard(mutex, &core->rdev->reset_lock) {
> +		rocket_core_reset(core);
> +	}

[Severity: Medium]
Can rocket_job_handle_irq() re-enable interrupts and submit another task
during or after synchronize_irq()?

rocket_job_fini() leaves core->in_flight_job set and core->reset.pending
at zero while the NPU is still running.  On a multi-task job, an
already-woken IRQ thread can acquire core->job_lock while
synchronize_irq() waits and call rocket_job_hw_submit(), re-enabling
INTERRUPT_MASK and starting the next task before rocket_core_reset() and
rocket_core_detach_vm() run:

CPU0                                    CPU1 (IRQ thread)
rocket_core_fini()
  rocket_job_fini(core)
  rocket_pc_writel(INTERRUPT_MASK, 0)
  synchronize_irq(core->irq)
                                        rocket_job_handle_irq()
                                          if (core->in_flight_job)
                                            rocket_job_hw_submit()
                                              <-- re-enables IRQ & task
  rocket_core_reset(core)
  rocket_core_detach_vm(core)

Even on a single-task job, a task completing between synchronize_irq()
and rocket_core_reset() latches unmasked INTERRUPT_RAW_STATUS, so a
shared interrupt on the same line can wake the IRQ thread after
synchronize_irq() returns.  Setting core->reset.pending, clearing
core->in_flight_job, and resetting the core before synchronizing the IRQ
would close this window.

> +	scoped_guard(mutex, &core->vm_lock) {
> +		rocket_core_detach_vm(core);
> +	}
> +	if (pm_held)
> +		pm_runtime_put_sync(core->dev);
> +
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);

[Severity: Medium]
Does rocket_core_fini() leak the in-flight job's runtime PM reference and
leave core->clks enabled if a core is unbound while a job is running?

rocket_sched_ops has no .cancel_job callback, so drm_sched_fini() leaves
an in-flight job uncanceled with core->in_flight_job set and
core->sched.credit_count non-zero.  Resetting the core prevents
rocket_job_handle_irq() from ever signaling done_fence or dropping the
job's runtime PM reference, so waiters on done_fence hang and
pm_runtime_put_sync() cannot drop usage_count to zero.

Even if usage_count reached zero, rocket_device_runtime_suspend() checks
rocket_job_is_idle() and returns -EBUSY while credit_count is non-zero,
leaving core->clks prepared and enabled across pm_runtime_disable().

> diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/ro=
cket_core.h
> index 2fd114adbf5bb..6ab62b08d6c71 100644
> --- a/drivers/accel/rocket/rocket_core.h
> +++ b/drivers/accel/rocket/rocket_core.h

[ ... ]

> @@ -63,10 +65,19 @@ struct rocket_core {
>  	struct reset_control_bulk_data resets[2];
> =20
>  	struct iommu_group *iommu_group;
> +	/*
> +	 * VM whose IOMMU domain is currently attached to this core.  A
> +	 * reference on the VM is held for as long as its domain is attached,
> +	 * so the domain cannot be freed under us when a client closes its fd.
> +	 */
> +	struct rocket_vm *attached_vm;
> =20
>  	struct mutex job_lock;
>  	struct rocket_job *in_flight_job;
> =20
> +	/* Serializes accesses to @attached_vm. */
> +	struct mutex vm_lock;

[Severity: Critical]
Is core->vm_lock ever initialized?

There is no mutex_init() or drmm_mutex_init() call for core->vm_lock
anywhere in drivers/accel/rocket/.  Because rdev->cores is
zero-allocated, the first lock acquisition fails under lock debugging,
and the first contention triggers a NULL pointer dereference in
list_add_tail().

Since rocket_postclose() iterates up to rdev->max_cores before all cores
may have probed, every cores[i].vm_lock needs to be initialized in
rocket_device_init() before drm_dev_register().

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index ac38dcde7403b..b37ea0f42df9f 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -121,8 +121,39 @@ static void
>  rocket_postclose(struct drm_device *dev, struct drm_file *file)
>  {
>  	struct rocket_file_priv *rocket_priv =3D file->driver_priv;
> +	struct rocket_device *rdev =3D to_rocket_device(dev);
> +	unsigned int i;
> =20
>  	rocket_job_close(rocket_priv);
> +
> +	/*
> +	 * Detach the closing fd's VM from any core still holding it, so the
> +	 * domain's page tables are not pinned until the next job on that
> +	 * core.  Skip cores with an in-flight job: detaching mid-DMA would
> +	 * fault the walker; the next job or reset switches VMs anyway.
> +	 * Take the reset lock around the detach so it cannot race a core
> +	 * reset, and loop over max_cores so a partially unbound multi-core
> +	 * device cannot skip live cores.  (No continue inside the scoped
> +	 * guards: it would bind to the guard's own loop and reach
> +	 * to the detach.)
> +	 */
> +	scoped_guard(mutex, &rdev->reset_lock) {
> +		for (i =3D 0; i < rdev->max_cores; i++) {
> +			struct rocket_core *core =3D &rdev->cores[i];
> +			bool detach =3D false;
> +
> +			scoped_guard(mutex, &core->vm_lock) {
> +				if (core->attached_vm =3D=3D rocket_priv->vm) {
> +					scoped_guard(mutex, &core->job_lock) {
> +						detach =3D !core->in_flight_job;
> +					}
> +					if (detach)
> +						rocket_core_detach_vm(core);
> +				}
> +			}
> +		}
> +	}

[Severity: High]
Can rocket_postclose() detach the IOMMU domain while rocket_reset() has
not yet reset the timed-out core?

rocket_reset() clears core->in_flight_job before acquiring
rdev->reset_lock and calling rocket_core_reset().  If a client closes its
fd during that window, rocket_postclose() sees !core->in_flight_job and
detaches the domain while the NPU may still be executing DMA or wedged on
AXI:

CPU0                                    CPU1
rocket_reset()
  core->in_flight_job =3D NULL
                                        rocket_postclose()
                                          lock(&rdev->reset_lock)
                                          lock(&core->vm_lock)
                                          detach =3D !core->in_flight_job
                                          rocket_core_detach_vm(core)
                                            <-- detaches before reset
  lock(&rdev->reset_lock)
  rocket_core_reset(core)

On a wedged core, rk_iommu_enable_stall() can time out and trigger a
WARN_ON in __iommu_group_set_domain_nofail().  Worse,
rk_iommu_attach_device() transitions through rk_iommu_disable(), which
disables paging and unstalls the IOMMU before re-enabling it (or falls
back to rk_identity_domain on failure), exposing an untranslated DMA
window while the un-reset NPU is still running.

Checking !atomic_read(&core->reset.pending) alongside
!core->in_flight_job, or clearing core->in_flight_job only after
rocket_core_reset(), would prevent detaching before the reset.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 21d0094d6d92f..83b74aff2d683 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -388,7 +404,6 @@ static void rocket_job_handle_irq(struct rocket_core =
*core)
>  				return;
>  			}
> =20
> -			iommu_detach_group(NULL, core->iommu_group);
>  			dma_fence_signal(core->in_flight_job->done_fence);
>  			pm_runtime_put_autosuspend(core->dev);
>  			core->in_flight_job =3D NULL;

[Severity: Medium]
Does keeping the domain attached across the 50 ms autosuspend window
regress BO map and unmap latency with per-page IOTLB shootdowns?

Previously, detaching at job completion removed the IOMMU from
rk_domain->iommus, so BO map and unmap between jobs skipped hardware
IOTLB zapping.  With the domain kept attached while cores remain
runtime-active, rk_iommu_unmap() and rk_iommu_map_iova() call
rk_iommu_zap_lines() under spin_lock_irqsave(&rk_domain->iommus_lock)
without batched iotlb_sync, issuing one synchronous RK_MMU_ZAP_ONE_LINE
write per 4 KiB page per active MMU bank (4 banks across 3 cores on
RK3588).

Because rocket_gem_bo_free() and rocket_ioctl_create_bo() hold the
device-global rdev->reset_lock across the entire map or unmap, freeing a
64 MiB BO while all three cores are active runs 65,536 synchronous MMIO
writes with IRQs disabled in chunks, stalling both interrupts and other
clients' BO operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115702.9974=
2-1-midgy971@gmail.com?part=3D5
