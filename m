Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE68606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqit+fkt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E16E10E468;
	Thu, 17 Dec 2026 00:54:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DEAB10E468
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:54:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 195E641429;
 Thu, 17 Dec 2026 00:54:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21C11F00936;
 Thu, 17 Dec 2026 00:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797468862;
 bh=9L19fWeHA96c7aNI/lm+b2G0rs+B5sGsupdEqXT+aZY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bqit+fktFCmf9sKi/yf3tiZGDno1O4x7c0q70+YjlNuRAK1ENMiaKpVmS3J17/3Yf
 1Vsw7hLaJK5m24L6OcVALaTmzKfZkXivlURipKxfNaJrPicoXMGwvp2OQQAFt7oF89
 w+U2nxGM9rHlMwJ8D4EtsX+xxpuHUzpzYTQx1T6mjLVFMWJ+diu5Rs04B8Ucdp2K2O
 WBfEQFdchRHQt58mBtNy/hKRvpE3NnmEMZ7raSWRvADCBEKKNl58AxnehEqAXQvnf0
 qlxU6rNHP4xVwHaz2Vbwz4swHWea6gvYeN+Jv/SaIq7wH/qNT9sQXi5hakVJwtzaDC
 WB/6iUmzfSKjQ==
Message-ID: <sashiko-outbox-274289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached
 across jobs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001735.3242899-10-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-10-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:54:21 +0000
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Critical] accel/rocket: continue in scoped_guard detaches IOMMU
  domain mid-DMA
- [High] accel/rocket: UAF/OOB in rk_iommu_resume() racing with
  rocket_postclose()
- [Medium] accel/rocket: rocket_core_fini() fails to quiesce IRQs and
  in-flight jobs
- [Medium] accel/rocket: unchecked pm_runtime_resume_and_get()
  underflows PM refcount
- [Medium] accel/rocket: rocket_postclose() IOMMU detach races
  rocket_core_reset()
- [Medium] accel/rocket: rocket_postclose() num_cores loop races probe
  and remove
- [Medium] accel/rocket: IRQ-disabled IOMMU zap storms on BO unmap and
  fd close
- [Medium] accel/rocket: triple rk_iommu handshake on cold VM switch in
  rocket_job_run()
- [Medium] accel/rocket: pm_runtime_put_sync() races autosuspend in
  rocket_core_fini()
--

commit fb84c32ab77947e496faf58bf015c56018aa0fbb
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep the IOMMU domain attached across jobs

This commit keeps a client's IOMMU domain attached to an NPU core across
jobs by caching the rocket_vm with a kref under a per-core vm_lock,
detaching it on domain switch, reset, fd close, and core teardown.

> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/ro=
cket_core.c
> index 1d96db868c6e6..85e532c1ed1b4 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c

[ ... ]

> @@ -98,13 +100,50 @@ int rocket_core_init(struct rocket_core *core)
>  	return 0;
>  }
> =20
> +/* Caller must hold core->vm_lock. */
> +void rocket_core_detach_vm(struct rocket_core *core)
> +{
> +	if (!core->attached_vm)
> +		return;
> +
> +	iommu_detach_group(NULL, core->iommu_group);
> +	rocket_vm_put(core->attached_vm);
> +	core->attached_vm =3D NULL;
> +}
> +
>  void rocket_core_fini(struct rocket_core *core)
>  {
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
> +	if (pm_runtime_enabled(core->dev))
> +		pm_runtime_resume_and_get(core->dev);

[Severity: Medium]
Can this unchecked pm_runtime_resume_and_get() underflow
core->dev->power.usage_count?

When pm_runtime_resume_and_get() fails, it drops its own reference via
pm_runtime_put_noidle(), leaving usage_count unchanged.  If
rocket_core_init() fails pm_runtime_resume_and_get() and unwinds through
rocket_core_fini(), pm_runtime_enabled(core->dev) is still true, so the
unconditional pm_runtime_put_sync() below decrements usage_count below
zero and rocket_core_reset() runs with clocks off.

> +	synchronize_irq(core->irq);
> +	scoped_guard(mutex, &core->rdev->reset_lock) {
> +		rocket_core_reset(core);
> +	}
> +	scoped_guard(mutex, &core->vm_lock) {
> +		rocket_core_detach_vm(core);
> +	}

[Severity: Medium]
Does rocket_core_fini() fully quiesce an in-flight job and its completion
IRQ before resetting the core and detaching the IOMMU?

rocket_job_fini() stops new submissions but does not wait for a running
hardware job.  Unlike rocket_reset(), this path never masks INTERRUPT_MASK
under core->job_lock and calls synchronize_irq() before rocket_core_reset():

CPU0                              IRQ thread
rocket_core_fini()
  synchronize_irq(core->irq)
  /* hardware task completes */
                                  rocket_job_handle_irq()
  rocket_core_reset(core)
  rocket_core_detach_vm(core)
                                    rocket_job_hw_submit()  <-- after detach

A late IRQ waking after synchronize_irq() can write MMIO with clocks
disabled or submit the next task of a multi-task job after the IOMMU
domain is detached.

In addition, if rocket_core_reset() aborts the job before its IRQ fires,
core->in_flight_job is never cleared and its runtime PM reference is
leaked; core->sched.credit_count also stays non-zero, so
rocket_device_runtime_suspend() returns -EBUSY and leaves clocks enabled
across pm_runtime_disable().

> +	if (pm_runtime_enabled(core->dev))
> +		pm_runtime_put_sync(core->dev);
> +
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);

[Severity: Medium]
Does pm_runtime_put_sync() actually suspend the core before
pm_runtime_disable() while autosuspend is still enabled?

pm_runtime_resume_and_get() refreshes dev->power.last_busy, and with
use_autosuspend still active, pm_runtime_put_sync() falls into
rpm_suspend(..., RPM_AUTO) and only arms the 50 ms autosuspend timer.

If that timer fires before pm_runtime_dont_use_autosuspend(),
pm_suspend_timer_fn() queues RPM_REQ_AUTOSUSPEND; update_autosuspend()
then sees request_pending with RPM_REQ_AUTOSUSPEND and returns -EAGAIN,
and pm_runtime_disable() cancels the queued work via __pm_runtime_barrier().
That leaves the core RPM_ACTIVE with all four clocks prepared and enabled,
leaking their prepare/enable counts on unbind.

Calling pm_runtime_dont_use_autosuspend() before pm_runtime_put_sync(), or
using pm_runtime_put_sync_suspend(), avoids the autosuspend timer.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index ac38dcde7403b..a90342fec3ad6 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -121,8 +121,31 @@ static void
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
> +	 */
> +	for (i =3D 0; i < rdev->num_cores; i++) {
> +		struct rocket_core *core =3D &rdev->cores[i];
> +
> +		scoped_guard(mutex, &core->vm_lock) {

[Severity: Medium]
Can iterating 0..rdev->num_cores lock an uninitialized core->vm_lock during
probe or skip active cores after out-of-order removal?

rocket_device_init() registers /dev/accel/accel* on the first core, and
rocket_probe() increments rdev->num_cores before rocket_core_init() ->
rocket_job_init() initializes core->vm_lock.  A client closing its fd
during multi-core probe can lock a zero-initialized mutex and crash.

Separately, rocket_remove() decrements rdev->num_cores without compacting
rdev->cores[].  Unbinding a lower-indexed core first leaves higher-indexed
active cores past rdev->num_cores, so rocket_postclose() skips them and
leaves the closing fd's VM and page tables pinned.

> +			if (core->attached_vm !=3D rocket_priv->vm)
> +				continue;
> +			scoped_guard(mutex, &core->job_lock) {
> +				if (core->in_flight_job)
> +					continue;
> +			}
> +			rocket_core_detach_vm(core);
> +		}
> +	}

[Severity: Critical]
Does this continue exit only the inner scoped_guard(mutex, &core->job_lock)
and fall through to rocket_core_detach_vm(core) while a job is in flight?

scoped_guard() expands to a for loop, so continue binds to that inner loop
rather than the outer for (i =3D 0; i < rdev->num_cores; i++).  When a user
submits a job and immediately closes the fd, drm_sched_entity_destroy()
does not wait for hardware completion, so rocket_postclose() sees a
non-NULL core->in_flight_job, breaks out of job_lock, and still calls
rocket_core_detach_vm(core).

While the core is runtime-active, iommu_detach_group() ->
rk_iommu_disable() disables IOMMU paging into 1:1 physical identity bypass
and un-stalls the MMU mid-DMA.  Both the running task and subsequent tasks
of a multi-task job then DMA directly against physical RAM without IOMMU
translation.

[ ... ]

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 288bd6452fd2f..6a4cc1f5885e4 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -349,9 +350,24 @@ static struct dma_fence *rocket_job_run(struct drm_s=
ched_job *sched_job)
>  	if (ret < 0)
>  		goto err_put_fences;
> =20
> -	ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
> -	if (ret < 0)
> -		goto err_put_pm;
> +	/*
> +	 * Keep the domain attached across jobs; re-attach only on change,
> +	 * to avoid the rk_iommu stall handshake on every job.  Hold a VM
> +	 * reference while attached so fd close cannot free the domain
> +	 * underneath us.
> +	 */
> +	scoped_guard(mutex, &core->vm_lock) {
> +		if (core->attached_vm !=3D job->vm) {
> +			rocket_core_detach_vm(core);
> +
> +			ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
> +			if (ret < 0)
> +				goto err_put_pm;
> +
> +			rocket_vm_hold(job->vm);
> +			core->attached_vm =3D job->vm;
> +		}
> +	}

[Severity: High]
Can pm_runtime_resume_and_get(core->dev) before taking core->vm_lock race
with rocket_postclose() and cause a use-after-free in rk_iommu_resume()?

Because core->attached_vm now stays attached across autosuspend, resuming
core->dev wakes the linked rk_iommu supplier into RPM_RESUMING and runs
rk_iommu_resume() -> rk_iommu_enable() without holding core->vm_lock or a
VM reference (the same ordering exists in rocket_core_fini()):

CPU0 (client B job)               CPU1 (client A close)
rocket_job_run()
  pm_runtime_resume_and_get()
    rk_iommu_resume()
      rk_iommu_enable()
        domain =3D iommu->domain
        rk_iommu_enable_stall()
                                  rocket_postclose()
                                    lock(&core->vm_lock)
                                    rocket_core_detach_vm()
                                      rk_iommu_identity_attach()
                                        iommu->domain =3D &rk_identity_doma=
in
                                        pm_runtime_get_if_in_use() =3D=3D 0
                                      rocket_vm_put(vmA)
                                    rocket_vm_put(vmA)
                                      rk_iommu_domain_free()
        rk_domain->dt_dma  <-- use-after-free

Because iommu->dev is in RPM_RESUMING, pm_runtime_get_if_in_use() returns
0 without waiting for rk_iommu_resume(), so CPU1 frees rk_domain while
CPU0 is still in rk_iommu_enable().  CPU0 then reads freed slab memory
(or reads out-of-bounds before static rk_identity_domain if it saw the
updated pointer) and enables paging with a stale or garbage DTE address.

[Severity: Medium]
Does calling pm_runtime_resume_and_get(core->dev) before checking
core->attached_vm !=3D job->vm trigger three rk_iommu handshakes on a cold
VM switch?

When an autosuspended core wakes for a different client, resuming
core->dev first runs rk_iommu_resume() -> rk_iommu_enable() for the old
VM, then rocket_core_detach_vm() runs rk_iommu_disable() for that old VM,
and finally iommu_attach_group() runs rk_iommu_enable() for the new VM
(compared to one handshake before this patch).  Detaching a mismatched VM
while the IOMMU is still suspended avoids the extra enable/disable pair.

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
Does keeping the IOMMU domain attached across the 50 ms autosuspend window
cause IRQ-disabled TLB zap storms on BO unmap and fd close?

With per-job detach removed, rk_domain->iommus stays populated with active
IOMMUs (up to four MMU banks on RK3588) between jobs and during fd close.
rocket_gem_bo_free() holds the device-wide rdev->reset_lock across
iommu_unmap(), which calls rk_iommu_zap_iova() under spin_lock_irqsave()
and performs one RK_MMU_ZAP_ONE_LINE MMIO write per 4 KiB page per bank
(up to 4,096 writes per 4 MiB chunk with local IRQs disabled).

Because drm_file_free() runs drm_gem_release() before rocket_postclose(),
every closing client pays this per-page shootdown storm across all active
cores right before rocket_postclose() detaches the VM anyway.

[ ... ]

> @@ -434,12 +449,21 @@ rocket_reset(struct rocket_core *core, struct drm_s=
ched_job *bad)
>  	 * also wipes the page-table base, so the domain is detached below to
>  	 * force re-attach.
>  	 */
> -	pm_active =3D pm_runtime_get_if_active(core->dev) > 0;
> -	rocket_core_reset(core);
> -	if (pm_active)
> -		pm_runtime_put_autosuspend(core->dev);
> +	scoped_guard(mutex, &core->rdev->reset_lock) {
> +		pm_active =3D pm_runtime_get_if_active(core->dev) > 0;
> +		rocket_core_reset(core);
> +		if (pm_active)
> +			pm_runtime_put_autosuspend(core->dev);
> =20
> -	iommu_detach_group(NULL, core->iommu_group);
> +		/*
> +		 * The reset wipes the IOMMU page-table base, so drop the
> +		 * attached domain to force the next job to re-attach and
> +		 * reprogram it.
> +		 */
> +		scoped_guard(mutex, &core->vm_lock) {
> +			rocket_core_detach_vm(core);
> +		}
> +	}

[Severity: Medium]
Can rocket_postclose() run rk_iommu_disable() concurrently with
rocket_core_reset() asserting the AHB/AXI reset lines?

rocket_reset() clears core->in_flight_job and then runs
rocket_core_reset() under rdev->reset_lock without holding core->vm_lock
(and rocket_core_fini() does the same), while rocket_postclose() calls
rocket_core_detach_vm() under core->vm_lock without rdev->reset_lock:

CPU0                          CPU1
rocket_reset()
  core->in_flight_job =3D NULL
  lock(&rdev->reset_lock)
  rocket_core_reset(core)
    reset_control_bulk_assert()
                              rocket_postclose()
                                lock(&core->vm_lock)
                                rocket_core_detach_vm(core)
                                  rk_iommu_disable()  <-- MMIO during reset

Holding core->vm_lock inside rdev->reset_lock across both
rocket_core_reset() and rocket_core_detach_vm() in rocket_reset() and
rocket_core_fini() closes this race while keeping the reset_lock ->
vm_lock order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001735.3242=
899-1-midgy971@gmail.com?part=3D9
