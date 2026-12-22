Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CA1606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYZ6hV8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA18310FAC3;
	Tue, 22 Dec 2026 12:56:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65F6410FAAB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:56:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0AE1C42E4F;
 Tue, 22 Dec 2026 12:56:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80C71F000DA;
 Tue, 22 Dec 2026 12:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797944186;
 bh=zMD0ctwJAXjf/fxcrPnPGpPnrfh1mbZsCvrbBAvpCjg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RYZ6hV8TKgKjDAh/T6MDvIY5p2Mb9DPa+mrJkWIFaqhrLsNg0jrJtQ/tPXfklmq2O
 JJ6WQvuVXxKb/hDkAEwuBRbl+VsfF2tEopesoC56pPN1AaO9FQz9e+64GLXO90BcAH
 ji4MJi+FvpjzhzRAiLDHxiyvV5tbewFKqKgEeSWxb1N0XVT1+Nxc8Ia3OrcPevLiyE
 /ixO86nvRpLUo/m/IPTZqX79BBQc9yqfRhkbOWsfuiuwI38ti+C8U1kgk4LwgST+Yc
 WtUMNZp29OeIUJDU5itbK3KOYqJhMTuCc1fRVon9fHMsQvIkbnkTdJ6TgjGG6LZ7lH
 XsWk4DI3UC2kw==
Message-ID: <sashiko-outbox-284323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/09] accel: rocket: Keep the IOMMU domain attached
 across jobs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222123341.89205-6-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
 <20261222123341.89205-6-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:56:26 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] accel/rocket: rocket_postclose() detaches IOMMU before
  rocket_reset() resets
- [Medium] accel/rocket: unclocked PC MMIO writes in rocket_core_fini()
- [Medium] accel/rocket: rocket_core_fini() leaks in-flight job, PM ref,
  and clocks
- [Medium] accel/rocket: IRQ thread can resubmit DMA task during
  rocket_core_fini()
- [Medium] accel/rocket: shared hardirq reads PC MMIO during reset or
  after PM disable
- [Medium] accel/rocket: rocket_core_detach_vm() races IOMMU PM during
  system sleep
- [Medium] accel/rocket: rocket_postclose() wakes suspended cores under
  reset_lock
- [Medium] accel/rocket: persistent IOMMU attach causes per-page IOTLB
  zaps on BO ops
- [Low] accel/rocket: rocket_device_init() omits drmm_mutex_init() for
  vm_lock
--

commit 988a580c36fb87bbd879d11a0aaf72874da873df
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep the IOMMU domain attached across jobs

This commit keeps each core's IOMMU domain attached across jobs by caching
a reference-counted rocket_vm pointer under a new per-core vm_lock.  It
detaches the VM on domain switch, timeout reset, client fd close, and core
teardown.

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
Can rocket_core_detach_vm() race rk_iommu_resume() during system sleep?

core->reset.wq is allocated without WQ_FREEZABLE, so rocket_reset() can
run concurrently with system suspend and resume.  Once drm_sched_stop()
zeroes core->sched.credit_count, rocket_job_is_idle() returns true and
pm_runtime_force_suspend() disables runtime PM on core->dev.  On resume,
rk_iommu_resume() runs before core->dev re-enables runtime PM, while
rocket_core_detach_vm() sees pm_runtime_enabled() is false and detaches
anyway:

CPU0 (rocket-reset wq)              CPU1 (system resume)
rocket_reset()
  drm_sched_stop()  /* credit=3D0 */
  ... (system suspend disables      pm_runtime_force_resume(iommu->dev)
       core->dev runtime PM)          rk_iommu_resume()
  rocket_core_detach_vm()               /* iommu->domain !=3D identity */
    pm_runtime_enabled() =3D=3D false       rk_iommu_enable()
    iommu_detach_group()
      rk_iommu_identity_attach()
        iommu->domain =3D identity
                                          to_rk_domain(iommu->domain)
                                            <-- out-of-bounds read

In rk_iommu_identity_attach(), pm_runtime_get_if_in_use(iommu->dev) also
hits WARN_ON_ONCE(ret < 0) while runtime PM is disabled.  If
rk_iommu_enable() already loaded vm->domain before the overwrite, dropping
the remaining VM references can also cause a use-after-free of
rk_iommu_domain.  Allocating core->reset.wq with WQ_FREEZABLE would avoid
this race.

> +
>  void rocket_core_fini(struct rocket_core *core)
>  {
> +	bool pm_held;
> +
> +	/*
> +	 * Stop the scheduler before tearing down the IOMMU so an in-flight
> +	 * job can no longer touch the (about to be detached) domain.
> +	 */
> +	rocket_job_fini(core);

[Severity: Medium]
Does calling rocket_job_fini() before quiescing hardware and IRQs leak an
in-flight rocket_job, its runtime PM reference, and the core clocks?

On driver unbind with a job running, drm_sched_fini() stops the scheduler
workqueues and warns on a non-empty pending_list because rocket_sched_ops
has no .cancel_job callback.  If the job completes via IRQ before
interrupts are masked, work_free_job is never queued and the rocket_job
(with its BO and VM references) leaks.

If the job is still running when interrupts are masked and the core is
reset below, rocket_core_fini() never clears core->in_flight_job, signals
done_fence, or drops the job's runtime PM reference from rocket_job_run().
Fence waiters hang, dev->power.usage_count stays non-zero, and
rocket_device_runtime_suspend() returns -EBUSY because
core->sched.credit_count is non-zero, leaving core->clks enabled across
pm_runtime_disable().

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
Are these rocket_pc_writel() calls safe when pm_held is false?

If pm_runtime_resume_and_get() fails in rocket_core_init(), it immediately
calls rocket_core_fini() with the power domain and clocks still off, so
pm_held evaluates to false.  Writing the power-gated PC register window
triggers an external abort or bus hang; guarding the writes with
if (pm_held), as rocket_reset() does, avoids unclocked MMIO.

> +	synchronize_irq(core->irq);
> +	scoped_guard(mutex, &core->rdev->reset_lock) {
> +		rocket_core_reset(core);
> +	}
> +	scoped_guard(mutex, &core->vm_lock) {
> +		rocket_core_detach_vm(core);
> +	}

[Severity: Medium]
Could a racing threaded IRQ resubmit a DMA task during rocket_core_fini()?

Unlike rocket_reset(), rocket_core_fini() never sets core->reset.pending
or clears core->in_flight_job before synchronize_irq(), reset, and detach.
If a multi-task job is in flight and rocket_job_handle_irq() is waiting on
core->job_lock, releasing the lock lets it submit the next task:

CPU0 (rocket_core_fini)             CPU1 (threaded IRQ)
lock(&core->job_lock)
rocket_pc_writel(INTERRUPT_MASK, 0)
unlock(&core->job_lock)
                                    rocket_job_handle_irq()
                                      lock(&core->job_lock)
                                      if (core->in_flight_job)
                                        rocket_job_hw_submit()
                                          /* reset.pending =3D=3D 0 */
                                          write OPERATION_ENABLE =3D 1
                                            <-- restarts DMA task
synchronize_irq(core->irq)
rocket_core_reset(core)
rocket_core_detach_vm(core)

If a shared interrupt wakes the handler after rocket_core_detach_vm()
calls rk_iommu_disable(), the resubmitted task can even issue DMA with
IOMMU paging disabled.

> +	if (pm_held)
> +		pm_runtime_put_sync(core->dev);
> +
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);

[Severity: Medium]
Can a shared hardirq read INTERRUPT_RAW_STATUS while the core is in reset
or powered off?

On RK3588, the NPU core shares its IRQF_SHARED line with its IOMMU, and
the devm IRQ handler stays registered until rocket_remove() returns.
rocket_job_irq_handler() only guards its MMIO read with
atomic_read(&core->reset.pending) and pm_runtime_active(core->dev), which
passes both during rocket_core_reset() (where pm_held is true and
reset.pending is 0) and right after pm_runtime_disable() (where
disable_depth > 0 makes pm_runtime_active() return true):

CPU0 (rocket_core_fini)             CPU1 (<hardirq> shared IOMMU IRQ)
pm_runtime_put_sync(core->dev)
pm_runtime_disable(core->dev)
  /* disable_depth =3D=3D 1 */
                                    rocket_job_irq_handler()
                                      /* reset.pending =3D=3D 0 */
                                      /* pm_runtime_active() =3D=3D true */
                                      rocket_pc_readl(INTERRUPT_RAW_STATUS)
                                        <-- unpowered MMIO read

Freeing this core's handler with devm_free_irq(core->dev, core->irq, core)
(or setting core->reset.pending =3D 1 and synchronizing before reset and
power-off) closes both windows without unbalancing the shared line's
disable count.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/=
rocket_device.c
> index 376a4ebe73da6..b258bc1372789 100644
> --- a/drivers/accel/rocket/rocket_device.c
> +++ b/drivers/accel/rocket/rocket_device.c
> @@ -34,6 +34,9 @@ struct rocket_device *rocket_device_init(struct platfor=
m_device *pdev,
>  	if (!rdev->cores)
>  		return ERR_PTR(-ENOMEM);
> =20
> +	for (unsigned int i =3D 0; i < rdev->max_cores; i++)
> +		mutex_init(&rdev->cores[i].vm_lock);
> +

[Severity: Low]
Should this use drmm_mutex_init() instead of mutex_init()?

rdev->cores is allocated with drmm_kzalloc(), and the sibling mutexes
below (rdev->sched_lock and rdev->reset_lock) use drmm_mutex_init() so
mutex_destroy() runs automatically on DRM device teardown.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 9915e6db8e79e..1c569ed864341 100644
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

[Severity: High]
Can rocket_postclose() detach the IOMMU domain before rocket_reset()
resets a timed-out core?

rocket_reset() clears core->in_flight_job under core->job_lock before
acquiring rdev->reset_lock and calling rocket_core_reset().  Because
rocket_postclose() does not check !atomic_read(&core->reset.pending), an
fd close during timeout recovery can run first:

CPU0 (rocket_reset)                 CPU1 (rocket_postclose)
atomic_set(&core->reset.pending, 1)
...
lock(&core->job_lock)
core->in_flight_job =3D NULL
unlock(&core->job_lock)
                                    lock(&rdev->reset_lock)
                                    lock(&core->vm_lock)
                                    /* in_flight_job =3D=3D NULL */
                                    rocket_core_detach_vm(core)
                                      iommu_detach_group()
                                        rk_iommu_disable()
                                          <-- detach before core reset
lock(&rdev->reset_lock)
rocket_core_reset(core)

On a wedged AXI master, rk_iommu_enable_stall() times out,
rk_iommu_disable() ignores the error and disables paging while unstalling
the MMU, leaving an untranslated DMA window and triggering a WARN_ON in
__iommu_group_set_domain_nofail().  Checking
!atomic_read(&core->reset.pending) alongside !core->in_flight_job avoids
this race.

> +				}
> +			}
> +		}
> +	}

[Severity: Medium]
Does this loop wake already-suspended cores while holding the
device-global rdev->reset_lock?

When a client closes an idle fd after the 50 ms autosuspend delay,
rocket_core_detach_vm() calls pm_runtime_resume_and_get(core->dev) for
each core holding the VM.  That wakes up to max_cores runtime-suspended
cores and their linked IOMMUs (running rk_iommu_enable() immediately
before rk_iommu_disable() and re-arming the 50 ms autosuspend timer),
while holding rdev->reset_lock blocks concurrent rocket_ioctl_create_bo()
and rocket_gem_bo_free() calls from all other clients.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 3192356d8ffaf..8fa7f844cceab 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
[ ... ]
> @@ -398,7 +414,6 @@ static void rocket_job_handle_irq(struct rocket_core =
*core)
>  				return;
>  			}
> =20
> -			iommu_detach_group(NULL, core->iommu_group);
>  			dma_fence_signal(core->in_flight_job->done_fence);
>  			pm_runtime_put_autosuspend(core->dev);
>  			core->in_flight_job =3D NULL;

[Severity: Medium]
Does keeping the IOMMU attached here cause per-page IOTLB zap storms with
IRQs disabled during BO unmap and fd close?

With per-job detach removed, active cores stay on rk_domain->iommus
throughout the 50 ms autosuspend window and across drm_gem_release()
(which drm_file_free() runs before rocket_postclose()).  Because
rk_iommu_ops has no .iotlb_sync callback, every rocket_gem_bo_free() now
runs rk_iommu_zap_iova() -> rk_iommu_zap_lines() under
rk_domain->iommus_lock (IRQs disabled) and rdev->reset_lock, issuing one
RK_MMU_ZAP_ONE_LINE MMIO write per 4 KiB page per MMU bank.

On RK3588 with 3 active cores (4 MMU banks), freeing a 64 MiB BO performs
65,536 synchronous MMIO writes in IRQ-off bursts while blocking other
clients on rdev->reset_lock, and closing an fd within 50 ms of its last
job pays that cost for every BO right before rocket_postclose() detaches
the domain anyway.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123341.8920=
5-1-midgy971@gmail.com?part=3D5
