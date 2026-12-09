Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FCA606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZoPwBma
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AD8B1124A3;
	Wed,  9 Dec 2026 16:59:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB0591124A3
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:59:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DDB1661E81;
 Wed,  9 Dec 2026 16:59:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC0F1F0092B;
 Wed,  9 Dec 2026 16:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796835555;
 bh=J+jX2J9BE2Dsz8TTllmP8/HoLM59f6FaIXtrN1b/ep0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=BZoPwBmadlSkfvgdc9fRfdYRjVVPGuUrnWjIK4OFogya67Migpn1DnYLOaWc2rhB3
 JQ/tbba/bL/FlM3FVpgJ7Nj8IMOOsPeqX4osgFn8/Wti2NxIobOTG1fK8LROpdHn8X
 veAQ033bcCIfDwp9jrm3ka1q8oC7vC7+HbXtWpQ/lWb5ArxMK1dsAZyxoV58+CUFRQ
 JLhYc6Qf9GxoDKguToZyA3GszRxq1hsxsVRTeAYrB34mV7NAgWP+U3ReNqfZj1Yqe2
 nJetkeUaLXnOj3L0iHgrvQf0CLBiBi8PEoNsK3Zv0JUUHGzQUPQMk5abBe+RhLVpWz
 Zhr3NK7PntQIw==
Message-ID: <sashiko-outbox-259212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/17] drm/panthor: Route HW component PM through
 access windows
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-15-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-15-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:59:15 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/panthor: missing panthor_sched_suspend() in
  panthor_aw_post_yield_work()
- [High] drm/panthor: unconditional panthor_sched_resume() causes AW
  ping-pong
- [High] drm/panthor: concurrent TOCTOU and ABA races in
  panthor_aw_resume()
- [High] drm/panthor: panthor_aw_ensure_gpu_access() lacks
  drm_dev_enter() guard
- [High] drm/panthor: panthor_device_reset_work() races with AW HW
  component resume
- [Medium] drm/panthor: __panthor_aw_suspend() leaves state as
  SUSPEND_PENDING
- [Medium] drm/panthor: WQ_MEM_RECLAIM sched->wq waits on non-reclaim
  aw->wq
- [Medium] drm/panthor: wrong fast-reset fallback layer around
  panthor_aw_resume()
- [Medium] drm/panthor: undrained post_yield_work and unhandled -EAGAIN
  on system PM/unplug
- [Medium] drm/panthor: queue_run_job() can call panthor_aw_resume()
  during system suspend
- [Medium] drm/panthor: unbounded -EAGAIN retry loop in
  panthor_device_resume_and_get()
- [Medium] drm/panthor: hot-path locks and MMIO write in
  panthor_device_resume_and_get()
- [Medium] drm/panthor: post-yield suspend flushes GPU caches on closed
  access window
- [Medium] drm/panthor: panthor_aw_resume() mishandles WINDOW_CLOSED
  before HW resume
--

commit 952cf1125a1a3a5baf3e5959b802debb71442671
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Route HW component PM through access windows

This commit moves hardware component suspend and resume under the access
window PM hooks when AW support is present, defers post-yield cleanup to
a workqueue, and ensures GPU access is acquired in
panthor_device_resume_and_get().

> diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panth=
or/panthor_aw.c
> index 67d2bf8f8c7a0..cd874e3758e49 100644
> --- a/drivers/gpu/drm/panthor/panthor_aw.c
> +++ b/drivers/gpu/drm/panthor/panthor_aw.c

[ ... ]

> @@ -114,6 +122,66 @@ static int panthor_aw_state_wait(struct panthor_aw *=
aw,
>  	return panthor_aw_wait_cond(aw, atomic_read(&aw->state) =3D=3D target, =
timeout_ms);
>  }
> =20
> +static int panthor_aw_state_wait_transition(struct panthor_aw *aw, u32 t=
imeout_ms)
> +{
> +	return panthor_aw_wait_cond(
> +		aw,
> +		(atomic_read(&aw->state) =3D=3D PANTHOR_AW_STATE_READY ||
> +		 atomic_read(&aw->state) =3D=3D PANTHOR_AW_STATE_GPU_GRANTED),
> +		timeout_ms);
> +}
> +
> +static void panthor_aw_post_yield_work(struct work_struct *work)
> +{
> +	struct panthor_aw *aw =3D
> +		container_of(work, struct panthor_aw, post_yield_work);
> +	struct panthor_device *ptdev =3D aw->ptdev;
> +	struct device *dev =3D ptdev->base.dev;
> +	int ret;
> +
> +	scoped_guard(spinlock_irqsave, &aw->lock) {
> +		/* Something else has progressed the state to READY. */
> +		if (atomic_read(&aw->state) !=3D PANTHOR_AW_STATE_SUSPEND_PENDING)
> +			return;
> +	}

[Severity: Medium]
Does anything actually advance aw->state out of
PANTHOR_AW_STATE_SUSPEND_PENDING before panthor_aw_post_yield_work() runs?

In panthor_aw_suspend(), after panthor_device_suspend_hw_components()
finishes, __panthor_aw_suspend() returns 0 on
PANTHOR_AW_STATE_SUSPEND_PENDING without setting the state to
PANTHOR_AW_STATE_READY.  If WINDOW_IRQ_WINDOW_CLOSED fires just before
panthor_aw_suspend() masks the IRQ, the device finishes runtime suspend
still in PANTHOR_AW_STATE_SUSPEND_PENDING, so panthor_aw_post_yield_work()
then calls panthor_sched_resume() and immediately wakes the GPU back up.

During system sleep, pm_runtime_force_resume() can also see
PANTHOR_AW_STATE_SUSPEND_PENDING before post_yield_work runs and fail
system resume with -EAGAIN.

> +
> +	/*
> +	 * Ensure in-progress resume is completed and prevent future RPM suspend
> +	 * to keep the clocks turned on when accessing HW registers.
> +	 */
> +	pm_runtime_get_noresume(dev);
> +	pm_runtime_barrier(dev);
> +
> +	ret =3D panthor_device_suspend_hw_components(ptdev);
> +	if (ret)
> +		dev_warn(dev, "Failed to suspend hardware components.");

[Severity: High]
Can panthor_device_suspend_hw_components() run here without first calling
panthor_sched_suspend()?

Unlike panthor_device_suspend(), neither panthor_aw_post_yield_work() nor
the PANTHOR_AW_STATE_SUSPEND_PENDING branch of panthor_aw_resume()
suspends and unbinds scheduler CSG slots or synchronizes with sched->lock.
panthor_mmu_suspend() still releases every AS slot and resets
vm->as.active_cnt to 0 and vm->as.id to -1 while groups remain bound in
sched->csg_slots[].

When hardware resumes later, tick_ctx_apply() skips group_bind_locked()
and CSG programming because group->csg_id >=3D 0, leaving groups running
against an unprogrammed MCU with no MMU AS.  Any later eviction in
group_unbind_locked() then calls panthor_vm_idle() on active_cnt =3D=3D 0,
triggering a refcount_t underflow and a vm->as.id =3D=3D -1 warning.

[Severity: Medium]
Does panthor_device_suspend_hw_components() stall on closed-window cache
flushes here?

When post_yield_work (or the PANTHOR_AW_STATE_SUSPEND_PENDING branch of
panthor_aw_resume()) runs, the access window is already closed.
panthor_mmu_suspend() calls panthor_mmu_as_disable() ->
panthor_gpu_flush_caches() for every active AS slot, and each call waits
100 ms in wait_event_timeout() for GPU_IRQ_CLEAN_CACHES_COMPLETED while
holding hw_component_lock, slots_lock, and cache_flush_lock.

Even after follow-up commit "drm/panthor: Tolerate access-window loss
during HW waits", panthor_gpu_flush_caches() only checks
panthor_aw_has_gpu_access() after the 100 ms timeout expires, so every
yield still sleeps 100 ms per active address space (at least AS 0 plus
each active user VM).  At this commit alone, it also leaves
GPU_IRQ_CLEAN_CACHES_COMPLETED stuck in pending_reqs and triggers a
spurious reset.

> +
> +	scoped_guard(spinlock_irqsave, &aw->lock)
> +		panthor_aw_state_set(aw, PANTHOR_AW_STATE_READY);
> +
> +	/*
> +	 * schedule an immediate tick to re-evaluate if there is any additional
> +	 * work. This will request access to the GPU again and if the driver has
> +	 * gone idle, it will yield GPU access via the runtime suspend path.
> +	 */
> +	panthor_sched_resume(ptdev);
> +
> +	pm_runtime_put_autosuspend(dev);
> +}

[Severity: High]
Can this unconditional panthor_sched_resume() create an arbitration
ping-pong loop between idle and busy access windows?

When AW0 finishes work and enters its 50 ms autosuspend window, another
window AW1 requesting the GPU causes the arbiter to send
PART_CMD_YIELD_IDLE to AW0.  AW0 yields and runs
panthor_aw_post_yield_work(), which queues an immediate tick_work().

tick_work() calls panthor_device_resume_and_get() ->
panthor_aw_ensure_gpu_access() before checking whether any group is
runnable, sending VM_ARB_GPU_REQUEST even though AW0 is idle.  The arbiter
then yields AW1, grants AW0, and immediately issues PART_CMD_YIELD_IDLE to
AW0 again, preventing autosuspend and continuously cycling HW suspend and
resume.

> +
> +static bool panthor_aw_schedule_post_yield_work(struct panthor_aw *aw)
> +{
> +	lockdep_assert_held(&aw->lock);
> +
> +	if (panthor_aw_state_try_set(aw, PANTHOR_AW_STATE_GPU_GRANTED,
> +				     PANTHOR_AW_STATE_SUSPEND_PENDING)) {
> +		queue_work(aw->wq, &aw->post_yield_work);
> +		return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Should aw->wq be allocated with WQ_MEM_RECLAIM?

tick_work() and queue_run_job() run on sched->wq (allocated with
WQ_MEM_RECLAIM for the dma-fence signaling path) and now wait in
panthor_device_resume_and_get() for post_yield_work to clear
PANTHOR_AW_STATE_SUSPEND_PENDING (and for msg_retry_work when the send
FIFO is busy).  Because aw->wq is allocated without WQ_MEM_RECLAIM, worker
allocation can stall under memory reclaim waiting on a Panthor dma-fence,
blocking the scheduler until PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS
expires.

[ ... ]

> @@ -463,23 +548,48 @@ int panthor_aw_resume(struct panthor_device *ptdev)
>  	struct panthor_aw *aw =3D ptdev->aw;
>  	int ret;
> =20
> +	/* resume hw components directly if AW is not supported */
>  	if (!aw)
> -		return 0;
> +		return panthor_device_resume_hw_components(ptdev);
> =20
>  	panthor_aw_irq_resume(&aw->irq);
> -	enable_and_queue_work(aw->wq, &aw->msg_retry_work);
> +	if (atomic_read(&ptdev->pm.state) =3D=3D PANTHOR_DEVICE_PM_STATE_RESUMI=
NG)
> +		enable_and_queue_work(aw->wq, &aw->msg_retry_work);

[Severity: Medium]
Can queue_run_job() enter panthor_aw_resume() while system suspend is
tearing down hardware or after clocks are disabled?

panthor_sched_pre_suspend() only disables tick_work, leaving per-queue
drm_gpu_scheduler workers running on non-freezable sched->wq during
pm_runtime_force_suspend():

CPU0                              CPU1 (sched->wq)
panthor_device_system_suspend()
  pm_runtime_force_suspend()
    pm_runtime_disable()
    panthor_device_suspend()
      panthor_aw_suspend()
      clk_disable_unprepare()
                                  queue_run_job()
                                    panthor_device_resume_and_get()
                                      rpm_resume() -> 1 (RPM_ACTIVE)
                                      panthor_aw_ensure_gpu_access()
                                        panthor_aw_resume()
                                          panthor_aw_irq_resume() <-- MMIO

Because pm_runtime_force_suspend() leaves runtime_status and last_status
at RPM_ACTIVE with disable_depth > 0, rpm_resume() returns 1 and
panthor_aw_resume() proceeds without checking ptdev->pm.state, writing AW
registers and resuming hardware against clock-gated MMIO.

> =20
> +again:
>  	ret =3D panthor_aw_request(aw);
> +	if (ret)
> +		goto err_out;
> +
> +	ret =3D panthor_device_resume_hw_components(ptdev);
>  	if (ret) {
> -		drm_warn(&ptdev->base, "Timedout waiting for GPU to be granted");
> +		/* Yield GPU access if HW components failed to resume */
> +		__panthor_aw_suspend(aw);
>  		goto err_out;
>  	}
> =20
> -	return 0;
> +	switch (atomic_read(&aw->state)) {
> +	case PANTHOR_AW_STATE_SUSPEND_PENDING:
> +		/*
> +		 * WINDOW_CLOSED won the race. Suspend components before the
> +		 * caller can disable clocks. post_yield_work will transition
> +		 * state to READY after this PM transition completes.
> +		 */
> +		panthor_device_suspend_hw_components(ptdev);
> +		ret =3D -EAGAIN;
> +		break;
> +	case PANTHOR_AW_STATE_GPU_GRANTED:
> +		return 0;
> +	default:
> +		goto again;
> +	}

[Severity: High]
Can concurrent panthor_aw_resume() callers and panthor_aw_post_yield_work()
race here when the device is already RPM_ACTIVE?

tick_work(), queue_run_job(), and panthor_query_timestamp_info() can call
panthor_aw_ensure_gpu_access() -> panthor_aw_resume() concurrently without
common serialization, and pm_runtime_barrier() in post_yield_work returns
immediately in RPM_ACTIVE:

CPU0 (resume A)           CPU1 (post_yield_work)    CPU2 (resume B)
panthor_aw_resume()
  resume_hw_components()
  sees SUSPEND_PENDING
                          suspend_hw_components()
                          state =3D READY
                                                    panthor_aw_resume()
                                                      state =3D GPU_GRANTED
                                                      resume_hw_components()
                                                      returns 0, uses GPU
  suspend_hw_components() <-- shuts down active HW

A similar race lets CPU0 observe CPU2's new GPU_GRANTED state and return 0
before CPU2 has resumed hardware, or lets a failing caller invoke
__panthor_aw_suspend() while another caller is resuming hardware.  In
addition, panthor_aw_irq_resume() is called unconditionally even when
ptdev->pm.state !=3D PANTHOR_DEVICE_PM_STATE_RESUMING, asymmetric with the
err_out path.

[Severity: Medium]
Can the default: goto again branch leave hw_component_state marked ACTIVE
when WINDOW_CLOSED arrives before panthor_device_resume_hw_components()?

On the RPM_ACTIVE path (panthor_aw_ensure_gpu_access()),
pm_runtime_barrier() in post_yield_work does not block:

CPU0 (panthor_aw_resume)          CPU1 (post_yield_work)
panthor_aw_request() -> GRANTED
  <WINDOW_CLOSED -> SUSPEND_PENDING>
                                  suspend_hw_components() (no-op)
                                  state =3D READY
resume_hw_components()
  writes HW regs on closed AW
  hw_component_state =3D ACTIVE
switch (aw->state) -> READY
  default: goto again;
panthor_aw_request() -> GRANTED
resume_hw_components() -> 0       <-- skips HW init (already ACTIVE)

Once follow-up commit "drm/panthor: Tolerate access-window loss during HW
waits" makes closed-window waits return 0, the first
panthor_device_resume_hw_components() marks hw_component_state ACTIVE
without initializing hardware, and default: goto again does not suspend
components before retrying.  If a second caller re-acquires GPU_GRANTED
before CPU0 enters panthor_fw_start()'s wait, CPU0 instead hits -ETIMEDOUT
and revokes the second caller's grant via __panthor_aw_suspend().

[Severity: High]
Can panthor_device_reset_work() race with
panthor_device_resume_hw_components() during runtime-active GPU
reacquisition?

Because post_yield_work suspends hardware while ptdev->pm.state stays
PANTHOR_DEVICE_PM_STATE_ACTIVE, panthor_aw_request() can transition
aw->state to PANTHOR_AW_STATE_GPU_GRANTED before
panthor_device_resume_hw_components() runs:

CPU0 (timestamp ioctl)            CPU1 (panthor_device_reset_work)
panthor_aw_resume()
  panthor_aw_request() -> GRANTED
  resume_hw_components()
    lock(hw_component_lock)
    panthor_fw_start() (sleeping)
                                  pm.state =3D=3D ACTIVE
                                  panthor_sched_pre_reset()
                                  panthor_fw_pre_reset()
                                    MCU_CONTROL_DISABLE <-- collides
    panthor_fw_start() fails
    mmu/gpu/pwr_suspend()         panthor_fw_post_reset() fails
                                  panthor_device_unplug() <-- fatal

Even after follow-up commit "drm/panthor: Prevent missed post-yield
cleanup due to reset" adds panthor_aw_pre_reset(),
panthor_device_reset_work() still does not acquire hw_component_lock or
check hw_component_state, and panthor_query_timestamp_info() is not
stopped by panthor_sched_pre_reset().  In this commit alone, a reset while
the window is closed also unplugs the device immediately.

[ ... ]

> +int panthor_aw_ensure_gpu_access(struct panthor_device *ptdev)
> +{
> +	int ret;
> +
> +	if (!ptdev->aw)
> +		return 0;
> +
> +again:
> +	ret =3D panthor_aw_resume(ptdev);
> +	if (ret !=3D -EAGAIN)
> +		return ret;
> +
> +	ret =3D panthor_aw_state_wait_transition(
> +		ptdev->aw, PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS);
> +	if (ret)
> +		return ret;
> +
> +	goto again;
> +}

[Severity: High]
Does panthor_aw_ensure_gpu_access() need a drm_dev_enter() guard to
prevent post-unplug MMIO and a NULL pointer dereference?

queue_run_job() (whose per-queue scheduler workers are not stopped by
panthor_sched_unplug()) and panthor_query_timestamp_info() both call
panthor_device_resume_and_get() without holding drm_dev_enter().  After
panthor_device_unplug() runs panthor_fw_unplug() (freeing section BOs and
setting ptdev->fw->vm =3D NULL), pm_runtime_resume_and_get() still returns 0
because panthor_device_resume() skips hardware on !drm_dev_enter().

panthor_aw_ensure_gpu_access() -> panthor_aw_resume() then touches AW MMIO
and calls panthor_device_resume_hw_components() -> panthor_fw_resume() ->
panthor_vm_active(ptdev->fw->vm), immediately dereferencing NULL vm->ptdev
before panthor_vm_active() checks drm_dev_enter().

[ ... ]

> diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/p=
anthor/panthor_device.c
> index ba5252c27410f..f8549a1baef80 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.c
> +++ b/drivers/gpu/drm/panthor/panthor_device.c

[ ... ]

> @@ -577,11 +579,11 @@ int panthor_device_resume(struct device *dev)
>  			atomic_set(&ptdev->reset.pending, 0);
>  		}
> =20
> -		ret =3D panthor_device_resume_hw_components(ptdev);
> +		ret =3D panthor_aw_resume(ptdev);
>  		if (ret && ptdev->reset.fast) {
>  			drm_err(&ptdev->base, "Fast reset failed, trying a slow reset");
>  			ptdev->reset.fast =3D false;
> -			ret =3D panthor_device_resume_hw_components(ptdev);
> +			ret =3D panthor_aw_resume(ptdev);
>  		}

[Severity: Medium]
Should the fast-to-slow reset fallback wrap
panthor_device_resume_hw_components() rather than panthor_aw_resume()?

Wrapping panthor_aw_resume() treats AW-level errors (-EAGAIN from
PANTHOR_AW_STATE_SUSPEND_PENDING, -ETIMEDOUT, -EOPNOTSUPP) as firmware
fast-reset failures, logging a spurious error and clearing
ptdev->reset.fast so the next resume does a full firmware reload.  For
-EAGAIN, post_yield_work is blocked in pm_runtime_barrier() until
panthor_device_resume() returns, so the immediate retry is guaranteed to
fail again; for -ETIMEDOUT, it doubles the 5-second wait.

Conversely, when panthor_aw_ensure_gpu_access() calls panthor_aw_resume()
while RPM_ACTIVE, there is no fast-to-slow reset fallback if fast firmware
resume fails.

> @@ -650,7 +652,7 @@ int panthor_device_suspend(struct device *dev)
>  		 * The end of the reset will happen in the resume path though.
>  		 */
>  		panthor_sched_suspend(ptdev);
> -		panthor_device_suspend_hw_components(ptdev);
> +		panthor_aw_suspend(ptdev);
>  		drm_dev_exit(cookie);
>  	}

[Severity: Medium]
Are post_yield_work and the new -EAGAIN return from
panthor_device_resume() handled on system PM and device unplug?

panthor_device_system_suspend() does not flush or disable
aw->post_yield_work before pm_runtime_force_suspend().  Because
pm_runtime_force_suspend() invokes panthor_device_suspend() without
setting RPM_SUSPENDING, pm_runtime_barrier() in post_yield_work does not
wait for it, allowing panthor_device_suspend_hw_components() to run
concurrently with panthor_sched_suspend().

In addition, only panthor_device_resume_and_get() retries -EAGAIN from
panthor_aw_resume().  panthor_device_system_resume() (via
pm_runtime_force_resume()) propagates -EAGAIN and fails system resume,
while panthor_device_unplug() hits drm_WARN_ON() on pm_runtime_get_sync()
and skips hardware teardown.

> diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/p=
anthor/panthor_device.h
> index fd7787a5ddffe..7587b77d24cd9 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.h
> +++ b/drivers/gpu/drm/panthor/panthor_device.h

[ ... ]

> @@ -473,8 +477,26 @@ static inline int panthor_device_resume_and_get(stru=
ct panthor_device *ptdev)
>  	 * succeeded. Given resume errors are not expected, this is probably
>  	 * something we can live with.
>  	 */
> -	if (ret && atomic_cmpxchg(&ptdev->pm.recovery_needed, 1, 0) =3D=3D 1)
> -		pm_runtime_set_suspended(ptdev->base.dev);
> +	if (ret) {
> +		if (atomic_cmpxchg(&ptdev->pm.recovery_needed, 1, 0) =3D=3D 1)
> +			pm_runtime_set_suspended(ptdev->base.dev);
> +
> +		if (ret =3D=3D -EAGAIN) {
> +			ret =3D panthor_aw_wait_transition_complete(ptdev);
> +			if (ret)
> +				return ret;
> +
> +			goto again;
> +		}

[Severity: Medium]
Can this unbounded -EAGAIN retry loop spin forever on a non-AW runtime PM
error?

rpm_callback() in drivers/base/power/runtime.c converts -EACCES from
supplier or PM domain callbacks into -EAGAIN.  When that happens on an
AW-enabled device while aw->state is already PANTHOR_AW_STATE_READY or
PANTHOR_AW_STATE_GPU_GRANTED, panthor_aw_wait_transition_complete()
returns 0 immediately without sleeping, turning goto again into a tight
infinite busy-loop.

Similarly, the goto again loop in panthor_aw_ensure_gpu_access() has no
retry bound or unplug check and uses an uninterruptible wait, so repeated
window closures can hang callers indefinitely.

> +
> +		return ret;
> +	}
> +
> +	ret =3D panthor_aw_ensure_gpu_access(ptdev);
> +	if (ret) {
> +		pm_runtime_put_autosuspend(ptdev->base.dev);
> +		return ret;
> +	}

[Severity: Medium]
Can panthor_aw_ensure_gpu_access() avoid taking locks and writing MMIO on
the steady-state active fast path?

queue_run_job(), tick_work(), and panthor_query_timestamp_info() call
panthor_device_resume_and_get() on every active job, tick, and timestamp
query.  Even when aw->state is already PANTHOR_AW_STATE_GPU_GRANTED and
hw_component_state is PANTHOR_DEVICE_PM_STATE_ACTIVE, panthor_aw_resume()
unconditionally takes pirq->lock (with an uncached INT_MASK MMIO write),
aw->lock, and the global hw_component_lock mutex.  Gating
panthor_aw_irq_resume() on PANTHOR_DEVICE_PM_STATE_RESUMING and checking
the steady granted-and-active state first would avoid that contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D14
