Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1664E606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1ZtmPix
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8062610E54E;
	Tue, 22 Dec 2026 13:59:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4081E10E54E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:59:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D731243705;
 Tue, 22 Dec 2026 13:59:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBBA1F000D9;
 Tue, 22 Dec 2026 13:59:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797947941;
 bh=gUq/nmwl6BTgw/7Pud4rAzkEiOnfkW7COM/TnAB3PUg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Q1ZtmPixvifXq/Qlry/jQANpxq0lNu+BvhmeuxaTnWJPhLH15hvrsl5wMTzzGZhEk
 aXmOJVMsZLlHg4MrYMS7nP5f4v7Kv7QT6xpDIvsygOR/EuRF2jy+Y7A45Vh9kwdrF4
 T3hxsgPvpZos/6B74qTnjd5WKhG0ziUshb9GfKAHEJnZxedBvAs8hiyl3azDNz5ufG
 9dvaNPztj08QrnFx+tidEE1S1eAe963CFwkZs0NYYFpmJ3YBP4iQ+24ipAZiRqEU/h
 HtFLUszzZIIEMuuyseLrDlT59YN+8HFYOlzCjV92og0g7jygsKMHawTnljz3olh9EH
 tyhvZH5eM00Uw==
Message-ID: <sashiko-outbox-284435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 04/08] accel: rocket: Reset the NPU before detaching
 the IOMMU on timeout
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222134433.120031-5-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
 <20261222134433.120031-5-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 13:59:01 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] accel/rocket: IRQ storm and re-entry after unmasked
  rocket_job_irq_handler()
- [High] accel/rocket: undefined rocket_core_detach_vm() and
  uninitialized vm_lock
- [High] accel/rocket: IRQ storm when rocket_job_irq_handler() skips on
  reset.pending
- [High] accel/rocket: unsafe pm_runtime_active() MMIO guard in
  rocket_job_irq_handler()
- [Medium] accel/rocket: spurious -EAGAIN in rocket_ioctl_create_bo() on
  core reset
- [Medium] accel/rocket: exclusive reset_lock serializes all clients' BO
  map/unmap
- [Medium] accel/rocket: commit message omits IRQ handler changes and
  misnames func
- [Medium] accel/rocket: rocket_reset() calls rocket_core_reset() when
  PM is inactive
--

commit 43feeddc14ae4403e4f6556e0eed76855d9d9430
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
Should the commit message also describe the interrupt handler changes in
rocket_job.c?

The diff moves the INTERRUPT_MASK clear from rocket_job_irq_handler() into
rocket_job_handle_irq() and adds early IRQ_NONE returns in hardirq, neither
of which is mentioned here.  It also converts rdev->cores to drmm_kzalloc()
without noting it, and refers to rocket_gem_bo_free() as
rocket_gem_bo_free_object().

> diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/=
rocket_device.c
> index 6753faca95f71..376a4ebe73da6 100644
> --- a/drivers/accel/rocket/rocket_device.c
> +++ b/drivers/accel/rocket/rocket_device.c

[ ... ]

> @@ -28,7 +29,8 @@ struct rocket_device *rocket_device_init(struct platfor=
m_device *pdev,
>  	rdev->soc_data =3D soc_data;
>  	rdev->max_cores =3D soc_data->num_cores;
> =20
> -	rdev->cores =3D devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_core=
s);
> +	rdev->cores =3D drmm_kzalloc(ddev, array_size(soc_data->num_cores,
> +					 sizeof(*rdev->cores)), GFP_KERNEL);
>  	if (!rdev->cores)
>  		return ERR_PTR(-ENOMEM);
> =20
> @@ -38,7 +40,16 @@ struct rocket_device *rocket_device_init(struct platfo=
rm_device *pdev,
>  	if (err)
>  		return ERR_PTR(err);
> =20
> -	err =3D devm_mutex_init(dev, &rdev->sched_lock);
> +	/*
> +	 * Tie the mutex lifetimes to the DRM device, not the platform
> +	 * device: the devres group is released when the last core unbinds,
> +	 * while GEM BOs of still-open fds can outlive it.
> +	 */
> +	err =3D drmm_mutex_init(ddev, &rdev->sched_lock);
> +	if (err)
> +		return ERR_PTR(-ENOMEM);
> +
> +	err =3D drmm_mutex_init(ddev, &rdev->reset_lock);
>  	if (err)
>  		return ERR_PTR(-ENOMEM);

[Severity: High]
Does the driver fail to link at this commit and leave core->vm_lock
uninitialized?

Commit "accel: rocket: Add RK3568 SoC support" added rocket_core_detach_vm()
and core->vm_lock to rocket_core.h and called them under rdev->reset_lock in
rocket_postclose(), before rdev->reset_lock existed.  Adding reset_lock here
allows rocket_drv.c to compile, but rocket_core_detach_vm() still has no
definition and core->vm_lock is never initialized in the zeroed rdev->cores
array, breaking git bisect and triggering mutex corruption if linked.

Commit "accel: rocket: Keep the IOMMU domain attached across jobs" later
defines rocket_core_detach_vm() and initializes vm_lock; moving the
rocket_postclose() and rocket_core.h changes out of commit "accel: rocket:
Add RK3568 SoC support" into that commit would keep every patch in the
series buildable.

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
Does making reset_lock an exclusive mutex unnecessarily serialize BO
mapping and unmapping across all clients?

Previously, concurrent fds could map and unmap their own iommu_domains in
parallel.  With an exclusive per-device mutex held across
iommu_map_sgtable(), iommu_unmap(), rocket_postclose(), and the
rocket_ioctl_create_bo() entry check, one client's large unmap (where
rk_iommu_zap_lines() writes RK_MMU_ZAP_ONE_LINE per 4 KiB page) stalls every
other client's BO creation and teardown even when no reset is active.

Using a rw_semaphore with down_read() on BO map/unmap and postclose and
down_write() on reset would preserve concurrency on the normal path.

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
> +
>  	shmem_obj =3D drm_gem_shmem_create(dev, args->size);
>  	if (IS_ERR(shmem_obj))
>  		return PTR_ERR(shmem_obj);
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
Can rocket_ioctl_create_bo() return -EAGAIN spuriously even after waiting
for the reset to finish?

rocket_reset() releases core->rdev->reset_lock before clearing
core->reset.pending.  A create_bo caller blocked on reset_lock wakes up
after the reset and IOMMU detach are already done, still sees
reset.pending set, tears down its shmem pages and drm_mm node, and fails
with -EAGAIN.  Taking reset_lock around the initial pre-check also sleeps
across an active reset instead of failing fast.

More broadly, DRM_IOCTL_ROCKET_CREATE_BO did not previously return -EAGAIN
and drm_ioctl() does not auto-restart it, so raw ioctl callers fail and
drmIoctl() loops spin on reset_lock.  Holding reset_lock around
iommu_map_sgtable() alone (as rocket_gem_bo_free() does for iommu_unmap())
already serializes against reset without returning -EAGAIN.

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
> +
> +		iommu_detach_group(NULL, core->iommu_group);
> +	}

[Severity: Medium]
Can rocket_core_reset() run here while the core is runtime-suspended or
actively suspending?

If a timed-out job finishes in rocket_job_handle_irq() before rocket_reset()
masks interrupts, its PM reference is dropped and put_job_ref is false.
While rocket_reset() waits on core->rdev->reset_lock, autosuspend can put
core->dev into RPM_SUSPENDING or RPM_SUSPENDED, where
pm_runtime_get_if_active() returns 0.  rocket_core_reset() still runs
unconditionally, asserting the synchronous AHB/AXI reset lines while clocks
are gated or being turned off.

Skipping the reset when pm_active is false, or resuming the device with
pm_runtime_resume_and_get(), would keep the clocks active across the reset.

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
Can returning IRQ_NONE on reset.pending cause a level-triggered interrupt
storm?

rocket_job_timedout() sets core->reset.pending before rocket_reset() runs
drm_sched_stop() and acquires core->job_lock to clear INTERRUPT_MASK.  If
the NPU asserts its level-high IRQ during that window, this early return
leaves the interrupt unmasked and rk_iommu_irq() also returns IRQ_NONE.
The GIC continuously re-fires the hardirq, starving rocket_reset() and
tripping note_interrupt() to permanently disable the shared IRQ line for
both the NPU core and its IOMMU.

> +	if (!pm_runtime_active(core->dev))
> +		return IRQ_NONE;
> +
> +	raw_status =3D rocket_pc_readl(core, INTERRUPT_RAW_STATUS);

[Severity: High]
Can rocket_pc_readl() still trigger an external abort when the core is
powered off?

pm_runtime_active() is lockless and returns true whenever disable_depth is
non-zero.  Because rocket_core_init() requests the shared IRQ before
pm_runtime_enable(), and rocket_core_fini() calls pm_runtime_disable()
while the devm IRQ is still registered, a shared rknn_mmu interrupt (or
CONFIG_DEBUG_SHIRQ) passes this check with clocks and power off.

At runtime, it also races with autosuspend since no PM reference is held:

CPU0                              CPU1
rocket_job_irq_handler()
  pm_runtime_active() -> true
                                  rocket_device_runtime_suspend()
                                    clk_bulk_disable_unprepare()
  rocket_pc_readl()  <-- external abort

Pinning the device with pm_runtime_get_if_in_use() paired with
pm_runtime_put(), as rk_iommu_irq() does on the same shared line, avoids
both windows.

>  	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_READ_ERROR);
>  	WARN_ON(raw_status & PC_INTERRUPT_RAW_STATUS_DMA_WRITE_ERROR);
> @@ -499,8 +526,6 @@ static irqreturn_t rocket_job_irq_handler(int irq, vo=
id *data)
>  	      raw_status & PC_INTERRUPT_RAW_STATUS_DPU_1))
>  		return IRQ_NONE;
> =20
> -	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
> -
>  	return IRQ_WAKE_THREAD;
>  }

[Severity: Critical]
Does removing the INTERRUPT_MASK write from hardirq cause a level-triggered
IRQ storm and re-entrant job completion?

rocket_job_init() requests this level-high IRQ with IRQF_SHARED and without
IRQF_ONESHOT (the shared rk_iommu_irq() does not use IRQF_ONESHOT either),
so handle_fasteoi_irq() immediately EOIs the GIC unmasked when
rocket_job_irq_handler() returns IRQ_WAKE_THREAD.  With INTERRUPT_MASK left
enabled until rocket_job_handle_irq() runs under core->job_lock, the GIC
immediately re-triggers hardirq on every job completion, livelocking the
CPU if the IRQ thread is scheduled there.

Even when the IRQ thread runs on another CPU, a re-fired hardirq latches a
second threaded invocation before the first masks the interrupt:

CPU0 (<hardirq>)                  CPU1 (irq thread)
                                  irq_wait_for_interrupt()
                                    clear IRQTF_RUNTHREAD
rocket_job_irq_handler()
  return IRQ_WAKE_THREAD
  -> set IRQTF_RUNTHREAD
                                  rocket_job_handle_irq()
                                    mask & clear IRQ, finish job
                                    (new job starts on core)
                                  rocket_job_handle_irq()  <-- stale 2nd run
                                    halt & signal new job's fence

Because rocket_job_handle_irq() writes OPERATION_ENABLE=3D0 and signals
in_flight_job->done_fence without re-checking INTERRUPT_RAW_STATUS, the
stale second run can halt and falsely complete the next task or another
user's job (and here also detaches its IOMMU group mid-DMA; commit "accel:
rocket: Keep the IOMMU domain attached across jobs" later removes the
detach from rocket_job_handle_irq(), but the IRQ storm and stale re-entry
remain).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134433.1200=
31-1-midgy971@gmail.com?part=3D4
