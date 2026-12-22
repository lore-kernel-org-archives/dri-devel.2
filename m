Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36058606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMznow0W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CC5710EE71;
	Tue, 22 Dec 2026 12:50:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0CD210EE71
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:50:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89BC8406FE;
 Tue, 22 Dec 2026 12:50:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5158D1F000D9;
 Tue, 22 Dec 2026 12:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797943813;
 bh=v5Pep2XmBkLiL7R3WVSDZp8LNxRdtPvRfAWjUPM0K0U=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SMznow0WGXS7NbnV+Z7MpHunS7l8raaLlpUkUvWsYdDIvqlBNIm99SGksuvnJQnEj
 t/ZLalI83Iz0Lm5eEiJvQNVwIzFRAU0ntxhlUgop9IpD2MgxkRvmAZUspyAP5XHZ/b
 YPO/QrP8ESjJcC8pSm1rbjN1OEnEN06w67YmK8HIqHEpEqcL7lVu70QVKoJczACPmQ
 rLC0odD5cVvp1vXCuKZCmaGgNHjJ2SVpb6otEzcup/zGpk1EXNDsN327qopM6j9GJZ
 8O9U9aWFM72VN60tcSw5zJz8hZ3boTY03ShTv1CaktdQ73olW0kBnwQ6Gu/+dWhL+E
 Pw7Yx5zv9kdww==
Message-ID: <sashiko-outbox-284308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 04/09] accel: rocket: Reset the NPU before detaching
 the IOMMU on timeout
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222123341.89205-5-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
 <20261222123341.89205-5-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:50:12 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] accel/rocket: unmasked level IRQ in rocket_job_irq_handler()
  causes storm
- [High] accel/rocket: IRQ_NONE during reset.pending risks level-IRQ
  storm
- [High] accel/rocket: lockless pm_runtime_active() in
  rocket_job_irq_handler()
- [High] accel/rocket: rk_iommu_irq() races with rocket_core_reset()
- [Medium] accel/rocket: commit message omits IRQ changes and misnames
  free function
- [Medium] accel/rocket: unnecessary -EAGAIN in rocket_ioctl_create_bo()
  busy-spins
- [Medium] accel/rocket: exclusive rdev->reset_lock mutex serializes BO
  IOMMU map/unmap
- [Medium] accel/rocket: rocket_reset() resets core while suspending or
  suspended
- [Low] accel/rocket: early reset.pending check needlessly acquires
  reset_lock
--

commit 0be744ec9c81c78843c095ec0fe78531f54dc380
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Reset the NPU before detaching the IOMMU on timeout
>
> On a job timeout the NPU AXI master can be left wedged with
> outstanding transactions. rocket_reset() detached the IOMMU group
> before resetting the hardware, so iommu_detach_group() ->
> __iommu_group_set_core_domain() asked the rk_iommu to stall and wait
> for the in-flight transactions to drain. They never did, the stall
> request timed out (-ETIMEDOUT) and the IOMMU core WARNed:
>
>   WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
>     iommu_detach_group
>     rocket_reset
>     rocket_job_timedout
>
> Assert the core reset first: it quiesces the AXI master so the
> following IOMMU detach completes cleanly. Move the detach after
> rocket_core_reset() and out of the job_lock (it does not touch
> in_flight_job).
>
> While at it, close two races around the reset: hold a runtime PM
> reference across rocket_core_reset() so autosuspend cannot gate the
> clocks while the reset lines are asserted, and serialize the reset
> and the detach against BO map/unmap with a new per-device reset_lock,
> held by rocket_reset() around the reset+detach and by
> rocket_ioctl_create_bo() / rocket_gem_bo_free_object() around the
> pending check plus iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO
> can be issued while the AHB/AXI reset lines are asserted.  create_bo
> fails with -EAGAIN while a reset is pending on any core (checked
> before allocating the shmem pages, and again under the lock together
> with the map), so userspace retries.  The pending check loops over
> max_cores, not num_cores, so a partially unbound multi-core device
> cannot skip live cores.
>
> The device mutexes are initialized with drmm_mutex_init() so their
> lifetime follows the DRM device (open fds/GEM BOs can outlive the
> platform devres group of the last unbound core).
>
> Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
> Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Medium]
Should the commit message describe the IRQ handler changes and correct
the GEM free callback description?

The patch moves the INTERRUPT_MASK write out of rocket_job_irq_handler()
into rocket_job_handle_irq(), adds early IRQ_NONE returns for
core->reset.pending and !pm_runtime_active(core->dev), and moves
rdev->cores from devm_kzalloc_objs() to drmm_kzalloc(), none of which
are mentioned here.

Also, there is no rocket_gem_bo_free_object(): the modified function is
rocket_gem_bo_free(), and it only holds rdev->reset_lock around
iommu_unmap() without checking reset.pending.

[ ... ]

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
> =20
>  	const struct rocket_soc_data *soc_data;
>  	struct rocket_core *cores;

[Severity: Medium]
Does using an exclusive mutex for reset_lock needlessly serialize BO
mapping and unmapping across independent clients?

Previously each client had its own iommu_domain and could run
iommu_map_sgtable() and iommu_unmap() concurrently.  Holding an
exclusive device-wide mutex across those calls serializes all clients
and drm_sched free_job workers (rocket_job_free() -> rocket_job_put() ->
rocket_job_cleanup() -> drm_gem_object_put() -> rocket_gem_bo_free())
while rk_iommu_zap_lines() issues per-4KiB-page MMIO writes.

Because concurrent BO maps and unmaps only need exclusion against the
rare timeout reset in rocket_reset(), a rw_semaphore (or
percpu_rw_semaphore) with readers on map/unmap and a writer on reset
would avoid the contention.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 8f802df3e0f14..995807250a54e 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -65,9 +69,24 @@ int rocket_ioctl_create_bo(struct drm_device *dev, voi=
d *data, struct drm_file *
>  	struct rocket_gem_object *rkt_obj;
>  	struct drm_gem_object *gem_obj;
>  	struct rocket_vm *vm;
> +	struct rocket_device *rdev =3D to_rocket_device(dev);
>  	struct sg_table *sgt;
> +	unsigned int i;
>  	int ret;
> =20
> +	/*
> +	 * Fail fast while a reset is pending on any core, before allocating
> +	 * and faulting in the shmem pages (they would be discarded on the
> +	 * -EAGAIN retry anyway).  The definitive check is below, under the
> +	 * reset lock together with the map.
> +	 */
> +	scoped_guard(mutex, &rdev->reset_lock) {
> +		for (i =3D 0; i < rdev->max_cores; i++) {
> +			if (atomic_read(&rdev->cores[i].reset.pending))
> +				return -EAGAIN;
> +		}
> +	}

[Severity: Low]
Why does this advisory fail-fast check acquire rdev->reset_lock?

In rocket_reset(), core->reset.pending stays set until after reset_lock
is released, so callers arriving during an active reset block on
reset_lock only to wake up and return -EAGAIN anyway.  During normal
operation it also takes the device-wide lock twice per ioctl and stalls
shmem allocation behind unrelated IOMMU maps or unmaps; an unlocked
atomic_read() loop is sufficient for a hint.

[ ... ]

> @@ -94,10 +113,26 @@ int rocket_ioctl_create_bo(struct drm_device *dev, v=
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
> +		for (i =3D 0; i < rdev->max_cores; i++) {
> +			if (atomic_read(&rdev->cores[i].reset.pending)) {
> +				ret =3D -EAGAIN;
> +				goto err_remove_node;
> +			}
> +		}
> +
> +		ret =3D iommu_map_sgtable(vm->domain,
> +					rkt_obj->mm.start,
> +					shmem_obj->sgt,
> +					IOMMU_READ | IOMMU_WRITE);
> +	}

[Severity: Medium]
Is returning -EAGAIN from DRM_IOCTL_ROCKET_CREATE_BO necessary here?

Previously this ioctl never returned -EAGAIN, so direct callers that do
not retry EAGAIN now see spurious failures when an unrelated core times
out.  Meanwhile, retrying userspace such as libdrm drmIoctl() will
busy-spin contending on rdev->reset_lock because rocket_reset() leaves
core->reset.pending set across drm_sched_stop(), synchronize_irq(), and
until after reset_lock is dropped.

Since rocket_reset() already holds rdev->reset_lock across
rocket_core_reset() and iommu_detach_group(), holding reset_lock around
iommu_map_sgtable() alone (as rocket_gem_bo_free() does for
iommu_unmap()) blocks cleanly during reset without changing UAPI
semantics.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index f77b484a4d564..3192356d8ffaf 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -432,13 +434,24 @@ rocket_reset(struct rocket_core *core, struct drm_s=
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
> -	rocket_core_reset(core);
> +	/*
> +	 * Reset first: a wedged AXI master would make the IOMMU detach stall
> +	 * time out.  Hold a runtime PM reference while asserting the reset
> +	 * lines so autosuspend cannot gate the clocks mid-reset.  The reset
> +	 * also wipes the page-table base, so the domain is detached below to
> +	 * force re-attach.
> +	 */
> +	scoped_guard(mutex, &core->rdev->reset_lock) {
> +		pm_active =3D pm_runtime_get_if_active(core->dev) > 0;
> +		rocket_core_reset(core);
> +		if (pm_active)
> +			pm_runtime_put_autosuspend(core->dev);

[Severity: Medium]
Can rocket_core_reset() still run while the core is suspending or
suspended?

If the timed-out job finishes in rocket_job_handle_irq() before
rocket_reset() reads core->in_flight_job, the job drops its PM reference
and drm_sched_stop() makes rocket_job_is_idle() true, letting
autosuspend start while rocket_reset() waits on reset_lock.
pm_runtime_get_if_active() returns 0 without waiting when runtime_status
is RPM_SUSPENDING or RPM_SUSPENDED, yet rocket_core_reset() runs
unconditionally, asserting srst_a and srst_h with clocks gated or
mid-suspend.

Calling pm_runtime_resume_and_get() across the reset (or skipping the
reset when the core is already suspended) would avoid resetting a
power-gated or suspending core.

> +
> +		iommu_detach_group(NULL, core->iommu_group);
> +	}

[Severity: High]
Can rk_iommu_irq() race with rocket_core_reset() now that
iommu_detach_group() happens after the reset?

On RK3588 each NPU core shares its GIC SPI line and AHB/AXI reset domain
with its paired rk_iommu.  Leaving the IOMMU attached keeps
RK_MMU_INT_MASK armed, and rocket_reset() neither clears
OPERATION_ENABLE nor disables core->irq, so a faulting NPU can raise an
IOMMU interrupt after synchronize_irq(core->irq):

CPU0                              CPU1 (<hardirq>)
rocket_reset()
  synchronize_irq(core->irq)
  mutex_lock(&rdev->reset_lock)
  rocket_core_reset(core)
    /* asserts srst_a/srst_h,
       wipes RK_MMU_DTE_ADDR */
                                  rk_iommu_irq()
                                    rk_iommu_read(..., RK_MMU_INT_STATUS)
                                    log_iova()
                                      rk_iommu_read(..., RK_MMU_DTE_ADDR)
                                      dte =3D *dte_addr;  <-- invalid deref

Because rdev->reset_lock is a mutex and cannot be taken from hardirq,
rk_iommu_irq() issues IOMMU MMIO while the shared reset lines are
asserted and log_iova() can dereference a bogus physical address after
reset wipes RK_MMU_DTE_ADDR.

[ ... ]

> @@ -490,7 +503,21 @@ static irqreturn_t rocket_job_irq_handler_thread(int=
 irq, void *data)
>  static irqreturn_t rocket_job_irq_handler(int irq, void *data)
>  {
>  	struct rocket_core *core =3D data;
> -	u32 raw_status =3D rocket_pc_readl(core, INTERRUPT_RAW_STATUS);
> +	u32 raw_status;
> +
> +	/*
> +	 * No MMIO access from hardirq while the core is off or resetting:
> +	 * the PC register window is power-gated with the core, and a pending
> +	 * interrupt can fire from idle while the core is runtime-suspended
> +	 * (reading INTERRUPT_RAW_STATUS then aborts with an external abort).
> +	 */
> +	if (atomic_read(&core->reset.pending))
> +		return IRQ_NONE;

[Severity: High]
Can returning IRQ_NONE while core->reset.pending is set cause an
unhandled level-triggered IRQ storm?

rocket_job_timedout() sets core->reset.pending before rocket_reset()
runs drm_sched_stop() and acquires core->job_lock to mask
INTERRUPT_MASK.  The RK3588 NPU interrupts are level-triggered
(IRQ_TYPE_LEVEL_HIGH) and shared only with rk_iommu, which returns
IRQ_NONE when no IOMMU fault is pending.

If the NPU asserts a completion or DMA error interrupt in that window,
every handler returns IRQ_NONE while the line stays high, starving a
same-CPU reset worker until note_interrupt() disables the shared IRQ
line for both the NPU core and its IOMMU.

> +
> +	if (!pm_runtime_active(core->dev))
> +		return IRQ_NONE;
> +
> +	raw_status =3D rocket_pc_readl(core, INTERRUPT_RAW_STATUS);

[Severity: High]
Does this lockless pm_runtime_active() check still allow
rocket_pc_readl() to hit a clock-gated or power-gated core?

pm_runtime_active() takes no lock or usage reference, so
rocket_device_runtime_suspend() can run concurrently on another CPU:

CPU0 (<hardirq>)                  CPU1
rocket_job_irq_handler()
  pm_runtime_active(core->dev)
    /* true: RPM_ACTIVE */
                                  rocket_device_runtime_suspend()
                                    clk_bulk_disable_unprepare(...)
                                    /* genpd power-gates core */
  rocket_pc_readl(core, ...)  <-- external abort

pm_runtime_active() also returns true whenever dev->power.disable_depth
is non-zero, which is the case while the shared IRQ is registered before
pm_runtime_enable() in rocket_core_init() and after pm_runtime_disable()
in rocket_core_fini().  Pinning runtime PM with
pm_runtime_get_if_active() (or pm_runtime_get_if_in_use()) paired with
pm_runtime_put() avoids both races.

>  	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_READ_ERROR);
>  	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_WRITE_ERROR);
> =20
>  	if (!(raw_status & PC_INTERRUPT_RAW_STATUS_DPU_0 ||
>  	      raw_status & PC_INTERRUPT_RAW_STATUS_DPU_1))
>  		return IRQ_NONE;
> =20
> -	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
> -
>  	return IRQ_WAKE_THREAD;

[Severity: High]
Does removing the INTERRUPT_MASK write from rocket_job_irq_handler()
cause an interrupt storm and abort the next task mid-flight?

rocket_job_init() requests this level-triggered (IRQ_TYPE_LEVEL_HIGH)
shared IRQ without IRQF_ONESHOT, so the GIC EOIs the interrupt as soon
as the primary handler returns IRQ_WAKE_THREAD.  With the NPU interrupt
still unmasked and asserted, the hardirq immediately re-fires in a loop
and starves the IRQ thread if scheduled on the same CPU.

Even when the IRQ thread runs on another CPU, irq_wait_for_interrupt()
clears IRQTF_RUNTHREAD before calling rocket_job_irq_handler_thread():

CPU0 (<hardirq>)                  CPU1 (irq thread)
                                  irq_wait_for_interrupt()
                                    /* clears IRQTF_RUNTHREAD */
rocket_job_irq_handler()
  /* DPU_0/1 still set */
  return IRQ_WAKE_THREAD
    /* re-sets IRQTF_RUNTHREAD */
                                  rocket_job_handle_irq()
                                    /* masks/clears, starts next task */
                                  rocket_job_handle_irq()  <-- 2nd run
                                    OPERATION_ENABLE =3D 0  <-- aborts task

Because rocket_job_handle_irq() unconditionally stops the hardware and
advances or completes core->in_flight_job without re-checking hardware
status or holding a runtime PM reference, the spurious second run aborts
the newly started task/job mid-flight (or writes power-gated MMIO if the
core has gone idle).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123341.8920=
5-1-midgy971@gmail.com?part=3D4
