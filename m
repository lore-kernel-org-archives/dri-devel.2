Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AEC606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKShH8HX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45CC910E928;
	Mon, 21 Dec 2026 12:30:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE1A310E928
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:30:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9624742EFC;
 Mon, 21 Dec 2026 12:30:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 676291F000E7;
 Mon, 21 Dec 2026 12:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856240;
 bh=l9Nc/SZhqJzZUsN4/tRF/b8srG0aeai830wdRVd86YE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dKShH8HXxKZXm0nqrikojQu1I/k3+/e2bSWV5qpIo2QR+QBgZJxOSlEtyyH4HBxkR
 5NisLY6gQOuEihZnl09RIAiq4EnEgHencnABrF9fyNMHY8K+zJiy5zGZZimm6/Ynl3
 ET5HuA860WxKKTaBNakfehJTYIN3yw/6F94+tJj3jgh0nuwUmSXnLvb3ststPqWopR
 8mXYjqIJULE4pgJwJsB7t0EQFjrGC6iC0DI6MTPvwpjgilN9+tJE25LlgBCmmJ900H
 dzgfio/UaQq7eSmgqxpKoU1UzckZG4y8Cv8hLMWR+OLYB0I45qwXHG4S8mTlVbXfNS
 B1yVZAkkqeMbA==
Message-ID: <sashiko-outbox-281622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 04/09] accel: rocket: Reset the NPU before detaching
 the IOMMU on timeout
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221115702.99742-5-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
 <20261221115702.99742-5-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:30:40 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] accel/rocket: missing drm/drm_managed.h include breaks
  rocket_device.c build
- [High] accel/rocket: shared IRQ handlers race with rocket_core_reset()
- [Medium] accel/rocket: UAF of devm-allocated rdev->cores in
  rocket_ioctl_create_bo()
- [Medium] accel/rocket: exclusive rdev->reset_lock mutex serializes BO
  IOMMU map/unmap
- [Medium] accel/rocket: unnecessary -EAGAIN in rocket_ioctl_create_bo()
  busy-spins
- [Medium] accel/rocket: unconditional rocket_core_reset() when core is
  suspended
- [Low] accel/rocket: commit message misnames rocket_gem_bo_free() and
  pending check
- [Low] accel/rocket: early reset.pending check needlessly takes
  reset_lock
--

commit a16a14e1fe7df7691eb3b7b504a01c261576758b
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Reset the NPU before detaching the IOMMU on timeout

This commit moves iommu_detach_group() after rocket_core_reset() during
timeout recovery and holds a runtime PM reference across the reset.  It
also adds a drmm-managed reset_lock mutex to serialize core resets against
BO IOMMU map/unmap operations and returns -EAGAIN from BO creation while a
reset is pending.

> held by rocket_reset() around the reset+detach and by
> rocket_ioctl_create_bo() / rocket_gem_bo_free_object() around the
> pending check plus iommu_map_sgtable()/iommu_unmap(), so no IOMMU MMIO

[Severity: Low]
The GEM free callback in drivers/accel/rocket/rocket_gem.c is named
rocket_gem_bo_free(), not rocket_gem_bo_free_object().  Also, neither
rocket_gem_bo_free() nor the err_unmap path in rocket_ioctl_create_bo()
checks core->reset.pending; only the map path in rocket_ioctl_create_bo()
does.

> diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/=
rocket_device.c
> index 6753faca95f71..a678f77dad4ba 100644
> --- a/drivers/accel/rocket/rocket_device.c
> +++ b/drivers/accel/rocket/rocket_device.c
> @@ -38,7 +38,16 @@ struct rocket_device *rocket_device_init(struct platfo=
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

[Severity: High]
Does rocket_device.c compile without #include <drm/drm_managed.h>?
drmm_mutex_init() is defined only in include/drm/drm_managed.h and is not
pulled in transitively by any header included here, breaking the build
when CONFIG_DRM_ACCEL_ROCKET is enabled.

This is fixed later in the series by commit "accel: rocket: Keep GEM
buffer pages below 4 GiB", so moving the include into this patch would
keep the series bisectable.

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
Should reset_lock be a reader-writer lock (such as rw_semaphore) instead
of an exclusive mutex?

Because each DRM client has its own iommu_domain, concurrent BO
iommu_map_sgtable() and iommu_unmap() calls do not need mutual exclusion
with each other, only with rare timeout resets in rocket_reset().  Holding
an exclusive device-wide mutex across rk_iommu_map() and rk_iommu_unmap()
(which issue per-4 KiB page MMIO zaps in rk_iommu_zap_lines()) globally
serializes BO creation, teardown, and drm_sched free_job workers across
all clients.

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

[Severity: Medium]
Can reading rdev->cores[i].reset.pending here (and in the second loop
below) hit a use-after-free after the last core unbinds?

rdev->cores is still allocated with devm_kzalloc_objs() in
rocket_device_init(), whereas drm_dev_unregister() does not unplug
already-open fds:

CPU0 (unbind last core)          CPU1 (open fd)
rocket_remove()
  rocket_device_fini()
    drm_dev_unregister()
  devres_release_group()
    kfree(rdev->cores)
                                 rocket_ioctl_create_bo()
                                   rdev->cores[i].reset.pending
                                     <-- use-after-free

This is fixed later in the series by commit "accel: rocket: Keep GEM
buffer pages below 4 GiB", so moving the drmm_kzalloc() conversion into
this patch would avoid a bisect-visible regression.

[Severity: Low]
Does this early pre-check need to acquire rdev->reset_lock?

Because rocket_reset() keeps core->reset.pending set while holding
reset_lock across rocket_core_reset() and iommu_detach_group(), taking
reset_lock here makes rocket_ioctl_create_bo() sleep behind an active
reset only to return -EAGAIN afterward, defeating the fail-fast goal.  On
the normal path it also adds an extra global mutex acquisition before
shmem allocation; an unlocked atomic_read() loop would suffice for an
advisory hint.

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
Is returning -EAGAIN on core->reset.pending necessary here?

rocket_reset() already holds rdev->reset_lock across both
rocket_core_reset() and iommu_detach_group(), so holding reset_lock around
iommu_map_sgtable() alone (as rocket_gem_bo_free() does for iommu_unmap())
prevents IOMMU MMIO during reset assertion.  Because core->reset.pending
stays set from rocket_job_timedout() through drm_sched_stop(),
synchronize_irq(), and until after reset_lock is released, returning
-EAGAIN causes libdrm drmIoctl() callers to busy-spin in an unthrottled
syscall loop contending on reset_lock, and breaks direct ioctl() callers
that do not retry -EAGAIN.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 454d465a39e37..21d0094d6d92f 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c

[ ... ]

> @@ -424,13 +424,24 @@ rocket_reset(struct rocket_core *core, struct drm_s=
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

[Severity: High]
Can shared IRQ handlers run concurrently with rocket_core_reset() now that
iommu_detach_group() is moved after the reset?

On RK3588 each NPU core shares its IRQ line (IRQF_SHARED) and AHB/AXI
resets with its paired rk_iommu.  Leaving the IOMMU attached keeps
RK_MMU_INT_MASK armed, and synchronize_irq() leaves core->irq enabled
while the NPU is still running.  If a faulting job raises an IOMMU page
fault during rocket_core_reset(), hardirq handlers cannot take the
reset_lock mutex:

CPU0 (rocket_reset)               CPU1 (<hardirq>)
synchronize_irq(core->irq)
rocket_core_reset(core)
  assert srst_a / srst_h
    (wipes RK_MMU_DTE_ADDR)
                                  rk_iommu_irq()
                                    log_iova()
                                      rk_iommu_read(RK_MMU_DTE_ADDR)
                                      *phys_to_virt(dte_addr_phys)
                                        <-- data abort / bus fault
                                  rocket_job_irq_handler()
                                    rocket_pc_readl(INTERRUPT_RAW_STATUS)
                                      <-- MMIO during reset

In log_iova(), reading RK_MMU_DTE_ADDR after rocket_core_reset() wipes it
to 0 (or returns invalid bus data) leads to an unconditional dereference
of phys_to_virt(pt_address(mmu_dte_addr) + 4 * dte_index) in hardirq
context.  Because the IRQ is shared, rocket_job_irq_handler() also reads
INTERRUPT_RAW_STATUS during reset assertion and can trigger spurious
WARN_ONs or wake rocket_job_handle_irq().

[Severity: Medium]
Should rocket_core_reset() be skipped or preceded by
pm_runtime_resume_and_get() when pm_runtime_get_if_active() returns <=3D 0?

If the timed-out job completes in rocket_job_handle_irq() before
rocket_reset() checks core->in_flight_job, put_job_ref is false and
rocket_job_is_idle() becomes true after drm_sched_stop().  The 50 ms
autosuspend timer can then start rocket_device_runtime_suspend() (for
example while waiting on reset_lock).  Because pm_runtime_get_if_active()
returns 0 immediately in RPM_SUSPENDING or RPM_SUSPENDED without waiting,
rocket_core_reset() still asserts the AHB/AXI reset lines while clocks are
gated or concurrently with clk_bulk_disable_unprepare() and
rockchip_pd_power()'s PMU NIU idle handshake.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115702.9974=
2-1-midgy971@gmail.com?part=3D4
