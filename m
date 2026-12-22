Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0390F606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbYTJmy0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DCBB10FB00;
	Tue, 22 Dec 2026 14:05:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B968710FB00
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:05:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5D1DD415BF;
 Tue, 22 Dec 2026 14:05:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2492C1F000D9;
 Tue, 22 Dec 2026 14:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797948337;
 bh=Yy9jKs7ioncHbetg9tIDmz/r/k8RKTIYXv+/hEVepWM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KbYTJmy02FjfHAIlFa9D97hPpLVHNzKEuNJz+lBnLjwGHN5H4r/CFnXKGnzCz8Xk7
 hGgTu5EE1oZrmEdQEXRQIh8XwHVCZ4+a1fet3HELZVOTwlIJnyM1lxcwbQB0isfTBr
 0fHx3A/sihANlLzLCmccgIAKpJi7A4KNFOQopAj92nN6E6guyKVK3Fi9bcDOTlnJt0
 +MMt9o8FiFHzPqeY66ekCKIu19iDqzKeZAMsjZAmgfLtu625Y8rqM9fD1aubQ8tZlq
 xVEgFMftiRbTcDEtv2AWb/EmyoHXxB4EwE8h8aBAijRfaS5khgCHr64SVGyG4VtDcK
 x5bJSmdi4GBsw==
Message-ID: <sashiko-outbox-284442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 05/08] accel: rocket: Keep the IOMMU domain attached
 across jobs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222134433.120031-6-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
 <20261222134433.120031-6-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:05:36 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] accel/rocket: unmasked level-triggered IRQ storm in
  rocket_job_irq_handler()
- [Medium] accel/rocket: mis-split VM-caching hunks break bisect and
  commit log
- [Medium] accel/rocket: unpowered PC MMIO writes and reset in
  rocket_core_fini()
- [Medium] accel/rocket: rocket_core_fini() leaks in-flight job PM ref
  and fence
- [Medium] accel/rocket: rocket_core_fini() races shared IRQ during
  reset/teardown
- [Medium] accel/rocket: rocket_core_detach_vm() wakes suspended cores
  under locks
- [Medium] accel/rocket: per-page IRQ-off IOTLB shootdowns under
  reset_lock on map/unmap
- [Medium] accel/rocket: rocket_core_fini() destroys scheduler before
  IRQ sync
- [Medium] accel/rocket: rocket_core_detach_vm() bypasses PM sync when
  pm_held is false
- [Low] accel/rocket: pm_runtime_put_sync() called before disabling
  autosuspend
--

commit b6b5fda59fbcc3ad4edd1550c8eb118ff736f341
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep the IOMMU domain attached across jobs

This commit caches the attached rocket_vm on each core across jobs instead
of detaching the IOMMU domain on every job completion, adding
rocket_core_detach_vm() and reworking rocket_core_fini() to quiesce the
core and detach the cached VM during teardown.

> All accesses to core->attached_vm (job run, reset, core fini,
> postclose) are serialized with a new per-core vm_lock, so concurrent
> fd close and job submission cannot double-put the VM.
> rocket_postclose() detaches the closing fd's VM from any core still
> holding it -- unless a job is in flight on that core, in which case
> the detach is deferred (the next job or reset switches VMs anyway), so
> we never detach mid-DMA.

[Severity: Medium]
Were the struct rocket_core fields (attached_vm, vm_lock), the
rocket_core_detach_vm() declaration, and the rocket_postclose() detach loop
accidentally committed in commit "accel: rocket: Add RK3568 SoC support"
instead of this commit?

As split, commit "accel: rocket: Add RK3568 SoC support" fails to compile
because rdev->reset_lock is not added until commit "accel: rocket: Reset the
NPU before detaching the IOMMU on timeout", and that commit fails to link
because rocket_core_detach_vm() is not defined until this commit, breaking
bisectability across the series.  Moving those hunks into this commit would
also align the diff with the commit message.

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
Does rocket_core_detach_vm() needlessly power on already runtime-suspended
cores while holding rdev->reset_lock and core->vm_lock?

When an idle client closes its fd after the 50 ms autosuspend delay,
rocket_postclose() holds the device-wide rdev->reset_lock across all cores
and calls rocket_core_detach_vm().  pm_runtime_resume_and_get() wakes each
suspended core and IOMMU (running rk_iommu_enable() on the dying domain),
only for rk_iommu_identity_attach() to immediately run rk_iommu_disable()
because the IOMMU is now active, and pm_runtime_put_autosuspend() then keeps
each core awake for another 50 ms while blocking other clients' BO map/unmap
ioctls on rdev->reset_lock.

[Severity: Medium]
Can rocket_core_detach_vm() free vm->domain while rk_iommu_enable() is still
reading it when pm_held is false?

During system sleep, both rocket_pm_ops and rk_iommu_pm_ops use
pm_runtime_force_suspend()/pm_runtime_force_resume().  If needs_force_resume
is set (for example, power/control is "on" or suspend catches a non-zero
usage_count), dpm_resume() runs pm_runtime_force_resume(iommu->dev) while
runtime PM is still disabled on both devices, and non-freezable workqueues
such as core->sched.submit_wq or delayed_fput_work can concurrently call
rocket_core_detach_vm():

CPU0 (dpm_resume)                     CPU1 (sched->submit_wq)
pm_runtime_force_resume(iommu->dev)
  rk_iommu_resume()
    rk_iommu_enable()
      rk_domain =3D to_rk_domain(...)
                                      rocket_job_run()
                                        rocket_core_detach_vm()
                                          pm_runtime_enabled() -> false
                                          iommu_detach_group(...)
                                          rocket_vm_put(vm)
                                            rk_iommu_domain_free()
      read rk_domain->dt_dma  <-- use-after-free

Because pm_runtime_enabled(core->dev) is false (or if core->dev has a prior
runtime_error), rocket_core_detach_vm() skips runtime PM serialization and
proceeds to detach and put the last VM reference, freeing rk_domain while
rk_iommu_enable() dereferences rk_domain->dt_dma.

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
Does calling rocket_job_fini() before masking interrupts and calling
synchronize_irq() race with rocket_job_handle_irq() signaling done_fence?

rocket_job_init() lets drm_sched_init() allocate a private submit_wq, which
drm_sched_fini() destroys immediately after drm_sched_wqueue_stop().  If an
in-flight job finishes on another CPU during device unbind:

CPU0 (IRQ thread)                     CPU1 (rocket_remove)
rocket_job_handle_irq()
  dma_fence_signal(...)
    drm_sched_run_free_queue()
      if (!drm_sched_is_stopped())
                                      rocket_job_fini()
                                        drm_sched_fini()
                                          drm_sched_wqueue_stop()
                                          destroy_workqueue(submit_wq)
      queue_work(submit_wq, ...)  <-- use-after-free / NULL deref

In addition, for a multi-task job where core->in_flight_job is still set,
rocket_job_handle_irq() can call rocket_job_hw_submit() after
rocket_job_fini() and after INTERRUPT_MASK is cleared, re-enabling
interrupts and starting another task mid-teardown.  Stopping submission and
timeout work first, quiescing IRQs and hardware, and calling drm_sched_fini=
()
afterward would avoid both races.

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
> +	synchronize_irq(core->irq);
> +	scoped_guard(mutex, &core->rdev->reset_lock) {
> +		rocket_core_reset(core);
> +	}

[Severity: Medium]
Can these rocket_pc_writel() calls and rocket_core_reset() access an
unpowered core when pm_held is false?

In rocket_core_init(), if pm_runtime_resume_and_get(dev) fails, the error
path immediately calls rocket_core_fini(core) with the power domain off and
clocks gated; pm_held is then false, yet rocket_core_fini() still writes
INTERRUPT_MASK and INTERRUPT_CLEAR in core->pc_iomem.  As noted in
rocket_job_irq_handler(), accessing the power-gated PC register window
triggers an external abort.

[Severity: Medium]
Does rocket_core_fini() leak the in-flight job's runtime PM reference and
leave done_fence unsignaled if a core is unbound while a job is running?

Unlike rocket_reset(), rocket_core_fini() masks interrupts and resets the
core without clearing core->in_flight_job, signaling done_fence, or dropping
the job's runtime PM reference.  Because rocket_sched_ops has no cancel_job
callback, core->sched.credit_count also remains non-zero, causing
rocket_device_runtime_suspend() to return -EBUSY and leaving all four core
clocks enabled across pm_runtime_disable(), while fence waiters stall and
the job's BO and VM references leak.

[Severity: Medium]
Can a shared interrupt on core->irq still read PC registers mid-reset or
wake rocket_job_handle_irq() after synchronize_irq() returns?

On RK3588, core->irq is shared with the companion rknn_mmu_N IOMMU, and
rocket_job_irq_handler() relies on core->reset.pending and
pm_runtime_active() to avoid touching PC registers.  Here runtime PM is
active, core->reset.pending is never set, OPERATION_ENABLE is not cleared,
and synchronize_irq() runs before rocket_core_reset():

CPU0 (rocket_remove)                  CPU1 (<hardirq> / IRQ thread)
rocket_core_fini()
  write INTERRUPT_MASK =3D 0
  write INTERRUPT_CLEAR
  synchronize_irq()
  rocket_core_reset()
    assert srst_a / srst_h
                                      <hardirq> rocket_job_irq_handler()
                                        reset.pending =3D=3D 0, pm active
                                        rocket_pc_readl(...)  <-- mid-reset
                                        return IRQ_WAKE_THREAD
                                      rocket_job_handle_irq()
                                        rocket_job_hw_submit()
  rocket_core_detach_vm()  <-- DMA active

A shared IOMMU interrupt during the reset pulse reads INTERRUPT_RAW_STATUS
while srst_a/srst_h are asserted, and if an in-flight task completed before
reset, it can wake rocket_job_handle_irq() to resubmit the next task while
the IOMMU is being detached.

> +	scoped_guard(mutex, &core->vm_lock) {
> +		rocket_core_detach_vm(core);
> +	}
> +	if (pm_held)
> +		pm_runtime_put_sync(core->dev);
> +
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);

[Severity: Low]
Can pm_runtime_put_sync() fail to suspend the core synchronously before
pm_runtime_disable() because autosuspend is still enabled?

pm_runtime_put_sync() calls rpm_idle() -> rpm_suspend(..., RPM_AUTO), so
while use_autosuspend is true and last_busy is fresh, it drops usage_count
to 0 and arms suspend_timer instead of suspending:

CPU0 (rocket_core_fini)               <hardirq>
pm_runtime_put_sync()
  arms suspend_timer
                                      pm_suspend_timer_fn()
                                        queues RPM_REQ_AUTOSUSPEND
pm_runtime_dont_use_autosuspend()
  rpm_idle() -> -EAGAIN
pm_runtime_disable()
  __pm_runtime_barrier()
    cancels work  <-- clocks stay on

If the timer expires in that window, pm_runtime_dont_use_autosuspend() bails
out with -EAGAIN and pm_runtime_disable() cancels the queued work, leaving
all four clocks prepared and enabled when devres releases them.  Calling
pm_runtime_dont_use_autosuspend() before pm_runtime_put_sync() (or using
pm_runtime_put_sync_suspend()) avoids the race.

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
Does keeping the IOMMU domain attached here cause per-page IRQ-off IOTLB
shootdowns under rdev->reset_lock during BO unmap and fd close?

In drm_file_free(), drm_gem_release() runs before rocket_postclose(), so
every client BO is unmapped while the cores that ran jobs are still in
rk_domain->iommus and runtime-active for the 50 ms autosuspend window.
rocket_gem_bo_free() holds device-wide rdev->reset_lock across
iommu_unmap(), where rk_iommu_zap_iova() disables local IRQs and writes
RK_MMU_ZAP_ONE_LINE per 4 KiB page across every attached active MMU block
(up to four on RK3588), stalling other clients' BO map/unmap operations
right before rocket_postclose() detaches the domain anyway.

[Severity: High]
Can a level-triggered interrupt storm livelock the CPU on every job
completion since commit "accel: rocket: Reset the NPU before detaching the
IOMMU on timeout" moved the INTERRUPT_MASK clear from
rocket_job_irq_handler() into rocket_job_handle_irq()?

On RK3588, the NPU core interrupts are IRQ_TYPE_LEVEL_HIGH, and
rocket_job_init() requests core->irq with IRQF_SHARED without IRQF_ONESHOT.
Because rocket_job_irq_handler() now returns IRQ_WAKE_THREAD without masking
or clearing the hardware interrupt, the GIC immediately re-triggers the
hardirq in a tight loop, starving rocket_job_irq_handler_thread() whenever
the thread runs on the interrupted CPU or waits on core->job_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134433.1200=
31-1-midgy971@gmail.com?part=3D5
