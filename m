Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632F2606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pc7iIo6Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF0AD1126B1;
	Wed, 16 Dec 2026 10:09:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D161C1126B1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:09:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B8DD145287;
 Wed, 16 Dec 2026 10:09:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E711F01562;
 Wed, 16 Dec 2026 10:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797415761;
 bh=c1sxib8SZIqrCVP6cp1aX0a/w16HOSqBvla6YfXdO+U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Pc7iIo6YoglE3dfEw7fWx9nLcq7XaG49tQZNl1iUcsxpILwqqkbqUU5W31cU9QUEj
 1h5INhXX7MOmZofElPjtKhwbupMuib+entBJ7zGK32dzg5me0N+D27HzrBCYPimF4t
 KzITlMFUGO0zk9et6xvruGn8XxvqwXaHIJ//YwqoEBda/bmRzHa5t0Kbh0bTwX3sJR
 1suKWZUN6URIIhJF2tBl8BkSsFGWii9yW7Y99C+hwpcLqpzimYxb09CBZZOxIXlfAN
 Y3CNwXwpUhoxA/V/Wr32ptu/yK9M4GQw4yGOcj8S3WiXocLKFQDF6KYdOo9Qag2ei9
 +wJG2tMaExBvQ==
Message-ID: <sashiko-outbox-272709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/13] accel: rocket: Keep the IOMMU domain attached
 across jobs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-10-midgy971@gmail.com>
References: <20261216095343.2504526-10-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:09:21 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Critical] accel/rocket: premature IOMMU detach mid-DMA in
  rocket_postclose()
- [Critical] accel/rocket: unsynchronized core->attached_vm and
  rocket_core_detach_vm()
- [Critical] accel/rocket: rk_iommu_domain UAF racing rocket_postclose()
  and resume
- [High] accel/rocket: unbalanced disable_irq() on shared IRQ in
  rocket_core_fini()
- [Medium] accel/rocket: unchecked pm_runtime_resume_and_get() in
  rocket_core_fini()
- [Medium] accel/rocket: async pm_runtime_put() leaks clocks in
  rocket_core_fini()
- [Medium] accel/rocket: rocket_core_fini() orphans in-flight job and PM
  reference
- [Medium] accel/rocket: rocket_postclose() skips high-index cores via
  num_cores
- [Medium] accel/rocket: redundant rk_iommu handshakes on VM switch in
  rocket_job_run()
- [Medium] accel/rocket: IRQ-off IOTLB zap storms on BO unmap/map and fd
  close
--

commit c73cef95988f20c774294020c91de70a47336c3c
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep the IOMMU domain attached across jobs

This commit keeps each NPU core's IOMMU domain attached across jobs by
caching the attached rocket_vm with a kref reference, detaching it only on
VM switch, reset, fd close, or core teardown.

> diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/ro=
cket_core.c
> index 1d96db868c6e6..e90698a23c54d 100644
> --- a/drivers/accel/rocket/rocket_core.c
> +++ b/drivers/accel/rocket/rocket_core.c

[ ... ]

> @@ -98,13 +100,45 @@ int rocket_core_init(struct rocket_core *core)
>  	return 0;
>  }
> =20
> +void rocket_core_detach_vm(struct rocket_core *core)
> +{
> +	if (!core->attached_vm)
> +		return;
> +
> +	iommu_detach_group(NULL, core->iommu_group);
> +	rocket_vm_put(core->attached_vm);
> +	core->attached_vm =3D NULL;
> +}

[Severity: Critical]
Is core->attached_vm synchronized across rocket_postclose(),
rocket_job_run(), rocket_reset(), and rocket_core_fini()?

Without a lock around core->attached_vm and rocket_core_detach_vm(),
concurrent close and job submission can double-put and free rocket_vm:

CPU0 (rocket_postclose, fd A)     CPU1 (rocket_job_run, fd B)
if (core->attached_vm =3D=3D vm_A)
  rocket_core_detach_vm(core)
    if (!core->attached_vm)
    iommu_detach_group(...)
                                  if (core->attached_vm !=3D vm_B)
                                    rocket_core_detach_vm(core)
                                      if (!core->attached_vm)
                                      iommu_detach_group(...)
    rocket_vm_put(vm_A)
                                      rocket_vm_put(vm_A) <-- frees vm_A
    core->attached_vm =3D NULL
rocket_vm_put(vm_A)               <-- use-after-free

Reloading core->attached_vm after iommu_detach_group() can also pass NULL to
rocket_vm_put() if the racing thread cleared it first.  Between the check in
rocket_postclose() and rocket_core_detach_vm(), rocket_job_run() can switch
the core to another client's VM and start DMA, which rocket_postclose() then
detaches mid-DMA.  Finally, rocket_core_fini() can put and clear
core->iommu_group concurrently with rocket_postclose() calling
iommu_detach_group().

>  void rocket_core_fini(struct rocket_core *core)
>  {
> +	/*
> +	 * Stop the scheduler before tearing down the IOMMU so an in-flight
> +	 * job can no longer touch the (about to be detached) domain.
> +	 */
> +	rocket_job_fini(core);
> +
> +	if (core->attached_vm) {
> +		/*
> +		 * Detach only once no DMA or IRQ can be in flight: take a
> +		 * runtime PM reference (which also resumes the IOMMU through
> +		 * the device link), mask and synchronize the IRQ, and quiesce
> +		 * the AXI master with a core reset.
> +		 */
> +		if (pm_runtime_enabled(core->dev))
> +			pm_runtime_resume_and_get(core->dev);
> +		disable_irq(core->irq);
> +		synchronize_irq(core->irq);

[Severity: High]
Can this unbalanced disable_irq() permanently disable the shared interrupt
line?

rocket_job_init() requests core->irq with IRQF_SHARED, and each NPU core
shares its GIC SPI line with its paired rknn_mmu device.  Because
rockchip-iommu keeps an active handler on that IRQ, freeing rocket's handler
on unbind never shuts down the IRQ or resets desc->depth, silencing IOMMU
fault interrupts and leaving any subsequent driver rebind without completion
interrupts.  (The synchronize_irq() call is also redundant because
disable_irq() already synchronizes.)

Masking INTERRUPT_MASK in hardware and freeing rocket's handler via
devm_free_irq() avoids altering the shared line's disable depth.

> +		rocket_core_reset(core);

[Severity: Medium]
Can rocket_core_fini() orphan an active core->in_flight_job here?

Because rocket_sched_ops does not implement .cancel_job, drm_sched_fini()
stops the scheduler without completing a job already running on hardware.
Disabling the IRQ and resetting the core then prevents
rocket_job_handle_irq() from running, leaving done_fence unsignaled and
leaking the runtime PM reference taken in rocket_job_run().

> +		rocket_core_detach_vm(core);
> +		if (pm_runtime_enabled(core->dev))
> +			pm_runtime_put(core->dev);
> +	}

[Severity: Medium]
Will pm_runtime_put() underflow the runtime PM usage count if
pm_runtime_resume_and_get() fails?

pm_runtime_resume_and_get() drops the reference itself when it returns an
error, so calling pm_runtime_put() unconditionally decrements usage_count
below zero and also lets the reset and detach run on an unresumed core.

> +
>  	pm_runtime_dont_use_autosuspend(core->dev);
>  	pm_runtime_disable(core->dev);

[Severity: Medium]
Does calling asynchronous pm_runtime_put() right before
pm_runtime_disable() leak core->clks?

On an idle core past its 50 ms autosuspend delay, pm_runtime_put() queues an
async RPM_REQ_AUTOSUSPEND work item.  pm_runtime_dont_use_autosuspend() then
returns -EAGAIN because that request is pending, and pm_runtime_disable()
cancels the queued work without running rocket_device_runtime_suspend(),
leaving core->clks prepared and enabled.

Calling pm_runtime_put_sync_suspend() when resume succeeded avoids this.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index ac38dcde7403b..76d7c7d75e57c 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -121,8 +121,20 @@ static void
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
> +	 * core.
> +	 */
> +	for (i =3D 0; i < rdev->num_cores; i++)
> +		if (rdev->cores[i].attached_vm =3D=3D rocket_priv->vm)
> +			rocket_core_detach_vm(&rdev->cores[i]);
> +
>  	rocket_vm_put(rocket_priv->vm);

[Severity: Critical]
Can rocket_postclose() detach the IOMMU domain while the closing client's
job is still executing DMA?

rocket_job_close() calls drm_sched_entity_destroy() ->
drm_sched_entity_flush(), which only waits until jobs are popped from the
entity's software queue (and skips waiting on SIGKILL), not until already
dispatched hardware jobs complete.

If a client submits a job and immediately closes its fd,
rocket_core_detach_vm() calls rk_iommu_disable() while the NPU is actively
doing DMA (and while rocket_job_handle_irq() may launch remaining tasks of a
multi-task job).  This disables paging and unstalls the AXI bus mid-DMA,
creating an untranslated physical DMA window even when the default domain is
IOMMU_DOMAIN_DMA, since rk_iommu_attach_device() calls
rk_iommu_identity_attach() -> rk_iommu_disable() first.

[Severity: Critical]
Can rocket_postclose() free rk_iommu_domain while rk_iommu_resume() is still
programming it?

Because vm_A's domain remains attached across autosuspend, resuming the core
for another client invokes rk_iommu_resume() without holding group->mutex:

CPU0 (rocket_job_run, fd B)       CPU1 (rocket_postclose, fd A)
pm_runtime_resume_and_get()
  rk_iommu_resume()
    rk_iommu_enable()
      rk_domain =3D iommu->domain
      clk_bulk_enable / stall
                                  rocket_core_detach_vm()
                                    rk_iommu_identity_attach()
                                      pm_runtime_get_if_in_use() =3D=3D 0
                                  rocket_vm_put(vm_A)
                                    rk_iommu_domain_free(rk_domain)
      read rk_domain->dt_dma      <-- use-after-free

While iommu->dev is in RPM_RESUMING, pm_runtime_get_if_in_use() returns 0,
so rk_iommu_identity_attach() returns without waiting for rk_iommu_resume().
rocket_vm_put() then frees rk_domain and its page tables before
rk_iommu_enable() reads rk_domain->dt_dma and enables paging on them.

[Severity: Medium]
Should this loop use rdev->max_cores instead of rdev->num_cores?

rocket_remove() decrements rdev->num_cores without compacting rdev->cores[].
If a lower-indexed core is unbound on a multi-core SoC such as RK3588,
iterating up to rdev->num_cores skips active higher-indexed cores and leaves
the closing fd's VM and page tables pinned there.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 288bd6452fd2f..79570bdace998 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -349,9 +350,22 @@ static struct dma_fence *rocket_job_run(struct drm_s=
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
> +	if (core->attached_vm !=3D job->vm) {
> +		rocket_core_detach_vm(core);
> +
> +		ret =3D iommu_attach_group(job->vm->domain, core->iommu_group);
> +		if (ret < 0)
> +			goto err_put_pm;
> +
> +		rocket_vm_hold(job->vm);
> +		core->attached_vm =3D job->vm;
> +	}

[Severity: Medium]
Does calling pm_runtime_resume_and_get() before checking
core->attached_vm !=3D job->vm cause three rk_iommu stall/reset handshakes =
on
a VM switch after autosuspend?

Because the previous VM stays attached while suspended, resuming core->dev
first runs rk_iommu_resume() -> rk_iommu_enable() for the stale VM, then
rocket_core_detach_vm() runs rk_iommu_disable(), and iommu_attach_group()
runs rk_iommu_enable() again for job->vm.  Both rk_iommu_identity_attach()
and rk_iommu_attach_device() skip hardware access while suspended, so
switching the domain before resuming would program job->vm in a single
rk_iommu_enable().

> @@ -388,7 +402,6 @@ static void rocket_job_handle_irq(struct rocket_core =
*core)
>  				return;
>  			}
> =20
> -			iommu_detach_group(NULL, core->iommu_group);
>  			dma_fence_signal(core->in_flight_job->done_fence);
>  			pm_runtime_put_autosuspend(core->dev);
>  			core->in_flight_job =3D NULL;

[Severity: Medium]
Does leaving the domain attached across the 50 ms autosuspend window cause
IRQ-disabled IOTLB shootdown storms on BO map/unmap and fd close?

Previously, detaching on job completion left rk_domain->iommus empty between
jobs and on close, so rk_iommu_zap_iova() did nothing.  With the domain kept
attached to active cores, drm_file_free() runs drm_gem_release() ->
iommu_unmap() on every BO before rocket_postclose() detaches the VM, running
per-4KiB-page MMIO writes in rk_iommu_zap_lines() under
spin_lock_irqsave(&rk_domain->iommus_lock) across all attached active cores
right before destroying the domain.  BO creation and freeing between jobs
within the 50 ms window hit the same IRQ-disabled zap path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D9
