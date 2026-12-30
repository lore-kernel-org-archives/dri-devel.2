Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC59606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 07:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqKyDeqf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10CF210E214;
	Wed, 30 Dec 2026 07:01:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 110D310E214
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 07:01:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8A09961364;
 Wed, 30 Dec 2026 07:01:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B201F000DA;
 Wed, 30 Dec 2026 07:01:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798614073;
 bh=XAc6ON0DrXpQkQXmHaNhQ536OeXpDO9jAgiwJanPKGQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kqKyDeqfJrUr34HzP7zR6n7UTuQDXa8APn+mUu5KNpyWpMwnALahIMOmMzaDUBCwD
 ZW2p3wDwNYSFq5mmicomGjPMdo9lNIYuNK/3thqppks4lyjKqxQPdgdL8Oh31jK0yF
 0WnVZt3I0oA9OXLlUlcf04QrXsp9L5vhmAS/ALgXVovgQ5bsG/M1k2F9wR30anSl3d
 zh8oni94n10WviyfsoMLIk2NdjmFVd2ByL04l17ZqageYNZI2g4C2qDVQ6P9WD0m+o
 exPNF6twi+J+/Us59Bf7h0qW7m0S4o3o8YySjCii2sll04hVq8kJtWaUrGG3PyC0wY
 cI9PzlIMfqM7Q==
Message-ID: <sashiko-outbox-292404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/etnaviv: quiesce GPU and disable IRQ before
 destroying workqueue
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230064426.1395786-1-0xbeac@gmail.com>
References: <20261230064426.1395786-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 07:01:12 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/etnaviv: irq_handler() races etnaviv_gpu_recover_hang() on
  event fence
- [Medium] drm/etnaviv: etnaviv_gpu_bind() runtime PM cycle corrupts
  gpu->state
- [Medium] drm/etnaviv: etnaviv_gpu_unbind() races event_alloc() before
  sched fini
- [Medium] drm/etnaviv: etnaviv_gpu_isolate() breaks SEC_KERNEL reset
  and rebind
- [Low] drm/etnaviv: unmarked gpu->state write in irq_handler() races
  with quiesce
--

commit 2ce73c889a1ff365317cac58d1c2a67b767fb42d
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue

This patch requests gpu->irq with IRQF_NO_AUTOEN, enables it during
etnaviv_gpu_bind() under runtime PM, holds a dma_fence reference in
gpu->event[].fence, and quiesces the GPU and disables gpu->irq during
etnaviv_gpu_unbind() before tearing down the scheduler and destroying
gpu->wq.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 9faf528899225..288a513a96b8d 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1517,8 +1527,13 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_s=
ubmit *submit)
> =20
>  	/* complete all events, the GPU won't do it after the reset */
>  	spin_lock(&gpu->event_spinlock);
> -	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS)
> +	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
> +		struct dma_fence *fence =3D gpu->event[i].fence;
> +
> +		gpu->event[i].fence =3D NULL;
> +		dma_fence_put(fence);
>  		event_free(gpu, i);
> +	}
>  	spin_unlock(&gpu->event_spinlock);
> =20
>  	etnaviv_gpu_hw_init(gpu);

[Severity: High]
Can irq_handler() race with etnaviv_gpu_recover_hang() on
gpu->event[i].fence and double-put the fence?

Before etnaviv_gpu_recover_hang() runs, drm_sched_stop() has already
dropped s_fence->parent, leaving gpu->event[i].fence with the sole
remaining reference.  etnaviv_gpu_recover_hang() does not disable or
synchronize gpu->irq across etnaviv_hw_reset() (whose error return is
also ignored), and spin_lock(&gpu->event_spinlock) neither masks local
IRQs nor is taken by irq_handler().

CPU0 (work_tdr)                    CPU1 (<hardirq>)
etnaviv_gpu_recover_hang()
  etnaviv_hw_reset(gpu)
  spin_lock(&gpu->event_spinlock)
  fence =3D gpu->event[i].fence
                                   irq_handler()
                                     fence =3D gpu->event[i].fence
                                     gpu->event[i].fence =3D NULL
  gpu->event[i].fence =3D NULL
  dma_fence_put(fence)  [ref 1->0]
    dma_fence_release()
      call_rcu(&fence->rcu, ...)
                                     dma_fence_signal_timestamp(fence, now)
                                       <-- corrupts rcu_head / use-after-fr=
ee
                                     dma_fence_put(fence)
                                       <-- refcount underflow

Because fence->rcu shares a union with fence->cb_list and
fence->timestamp, signaling the fence after dma_fence_release() corrupts
the active rcu_head and causes a refcount underflow.  In the same window,
concurrent event_free() calls can both pass test_bit() before clear_bit()
and double-complete gpu->event_free above ETNA_NR_EVENTS, causing a later
event_alloc() to write past gpu->event[].  Disabling gpu->irq across the
reset and event cleanup would close this race.

> @@ -1597,7 +1612,8 @@ static irqreturn_t irq_handler(int irq, void *data)
>  		if (intr & VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION) {
>  			dump_mmu_fault(gpu);
>  			gpu->state =3D ETNA_GPU_STATE_FAULT;
> -			drm_sched_fault(&gpu->sched);
> +			if (!READ_ONCE(gpu->unbinding))
> +				drm_sched_fault(&gpu->sched);
>  			intr &=3D ~VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION;
>  		}

[Severity: Low]
Should this store to gpu->state use WRITE_ONCE()?  etnaviv_gpu_quiesce()
now polls READ_ONCE(gpu->state) !=3D ETNA_GPU_STATE_FAULT locklessly while
gpu->irq is still enabled, so this unmarked write creates a data race
under KCSAN.

[ ... ]

> @@ -1833,11 +1844,34 @@ static int etnaviv_gpu_bind(struct device *dev, s=
truct device *master,
>  	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
>  	init_waitqueue_head(&gpu->fence_event);
> =20
> +	mutex_lock(&gpu->sched_lock);
> +	WRITE_ONCE(gpu->unbinding, false);
> +	mutex_unlock(&gpu->sched_lock);
> +	WRITE_ONCE(gpu->irq_stopped, false);
> +
> +	if (IS_ENABLED(CONFIG_PM)) {
> +		ret =3D pm_runtime_resume_and_get(gpu->dev);
> +		if (ret < 0)
> +			goto out_xa;
> +	} else {
> +		ret =3D etnaviv_gpu_clk_enable(gpu);
> +		if (ret < 0)
> +			goto out_xa;
> +	}
> +
>  	priv->gpu[priv->num_gpus++] =3D gpu;
> +	enable_irq(gpu->irq);
> +
> +	if (IS_ENABLED(CONFIG_PM)) {
> +		pm_runtime_mark_last_busy(gpu->dev);
> +		pm_runtime_put_autosuspend(gpu->dev);
> +	}

[Severity: Medium]
Can this runtime PM resume/autosuspend cycle in etnaviv_gpu_bind()
prematurely advance gpu->state to ETNA_GPU_STATE_IDENTIFIED?

etnaviv_gpu_bind() runs from component_bind_all() before load_gpu() calls
etnaviv_gpu_init(), when gpu->state is still ETNA_GPU_STATE_UNKNOWN and
gpu->identity and gpu->sec_mode are zeroed (which is why commit
448406eaf6c2 ("drm/etnaviv: avoid runtime PM usage in etnaviv_gpu_bind")
removed runtime PM usage here).  Because etnaviv_gpu_rpm_suspend()
unconditionally sets gpu->state =3D ETNA_GPU_STATE_IDENTIFIED, an
autosuspend before etnaviv_gpu_init() completes (or an early -ENXIO
rejection of a VG+FE2.0 core) leaves gpu->state at
ETNA_GPU_STATE_IDENTIFIED.

On the next pm_runtime_resume_and_get(), etnaviv_gpu_rpm_resume() calls
etnaviv_gpu_hw_resume() -> etnaviv_gpu_hw_init() with zeroed
gpu->identity and gpu->sec_mode, writing wrong model-dependent MMIO
offsets (such as missing the +0x100 offset in gpu_fix_power_address() on
GC300 < 2.0) and unmasking VIVS_HI_INTR_ENBL =3D ~0U while gpu->irq is
enabled.  Even on a normal unbind followed by rebind, gpu->state remains
ETNA_GPU_STATE_IDENTIFIED so etnaviv_gpu_bind() runs etnaviv_gpu_hw_init()
and unmasks interrupts before load_gpu() resets the hardware.

[ ... ]

> +static void etnaviv_gpu_isolate(struct etnaviv_gpu *gpu)
> +{
> +	u32 control =3D gpu_read(gpu, VIVS_HI_CLOCK_CONTROL);
> +
> +	control |=3D VIVS_HI_CLOCK_CONTROL_ISOLATE_GPU |
> +		   VIVS_HI_CLOCK_CONTROL_SOFT_RESET;
> +	gpu_write(gpu, VIVS_HI_CLOCK_CONTROL, control);
> +	gpu->state =3D ETNA_GPU_STATE_RESET;
> +	gpu->exec_state =3D -1;
> +	if (gpu->mmu_context) {
> +		etnaviv_iommu_context_put(gpu->mmu_context);
> +		gpu->mmu_context =3D NULL;
> +	}
> +}

[Severity: Medium]
Does etnaviv_gpu_isolate() break reset on ETNA_SEC_KERNEL cores and leave
the GPU unable to rebind on SoCs without an external reset or power
domain?

Unlike etnaviv_hw_reset(), this writes ISOLATE_GPU and SOFT_RESET together
regardless of gpu->sec_mode, skipping VIVS_MMUv2_AHB_CONTROL_RESET on
ETNA_SEC_KERNEL cores.  It also leaves ISOLATE_GPU and SOFT_RESET latched;
on platforms without a reset controller or power domain (such as
fsl-ls1028a.dtsi, or with CONFIG_PM=3Dn), those bits persist across unbind,
so on rebind etnaviv_gpu_init() -> etnaviv_hw_identify() runs before
etnaviv_hw_reset() can clear them and fails with -ENXIO.

[ ... ]

>  static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
>  	void *data)
>  {
>  	struct etnaviv_gpu *gpu =3D dev_get_drvdata(dev);
> +	int pm_ret =3D -ENODEV;
> =20
>  	DBG("%s", dev_name(gpu->dev));
> =20
> -	destroy_workqueue(gpu->wq);
> +	mutex_lock(&gpu->sched_lock);
> +	WRITE_ONCE(gpu->unbinding, true);
> +	mutex_unlock(&gpu->sched_lock);
> +
> +	synchronize_irq(gpu->irq);
> +	cancel_delayed_work_sync(&gpu->sched.work_tdr);
> +
> +	if (IS_ENABLED(CONFIG_PM)) {
> +		pm_ret =3D pm_runtime_resume_and_get(gpu->dev);
> +		if (!pm_ret || !pm_runtime_status_suspended(gpu->dev)) {
> +			etnaviv_gpu_quiesce(gpu);
> +		} else {
> +			WRITE_ONCE(gpu->irq_stopped, true);
> +			disable_irq(gpu->irq);
> +			flush_workqueue(gpu->wq);
> +			mutex_lock(&gpu->lock);
> +			etnaviv_gpu_abort_events(gpu);
> +			mutex_unlock(&gpu->lock);
> +		}
> +	} else {
> +		etnaviv_gpu_quiesce(gpu);
> +	}
> =20
>  	etnaviv_sched_fini(gpu);

[Severity: Medium]
Can etnaviv_gpu_quiesce() and etnaviv_gpu_abort_events() race with an
in-flight event_alloc() because etnaviv_sched_fini() has not stopped
sched.work_run_job yet?

A work_run_job worker that saw gpu->unbinding =3D=3D false in
etnaviv_sched_run_job() can enter etnaviv_gpu_submit() -> event_alloc()
concurrently with unbind.  The gpu->lock barrier in etnaviv_gpu_quiesce()
does not serialize against event_alloc(), which runs before
mutex_lock(&gpu->lock) and sets gpu->event_bitmap bits before acquiring
runtime PM references:

CPU0 (unbind)                       CPU1 (work_run_job)
                                    etnaviv_sched_run_job()
                                      READ_ONCE(gpu->unbinding) =3D=3D false
WRITE_ONCE(gpu->unbinding, true)
pm_runtime_resume_and_get() [ref 1]
                                    etnaviv_gpu_submit()
                                      event_alloc()
                                        set_bit(event[i], event_bitmap)
etnaviv_gpu_quiesce()
  ...
  etnaviv_gpu_abort_events()
    event_free(gpu, event[i])
      clear_bit(event[i], ...)
      pm_runtime_put_autosuspend()
        <-- PM ref underflow / early suspend
                                        pm_runtime_resume_and_get()
                                      mutex_lock(&gpu->lock)
                                      if (READ_ONCE(gpu->unbinding))
                                        test_bit(event[i], ...) =3D=3D 0
                                        <-- skips event_free(), leaks PM ref

This can drop the runtime PM usage count to 0 while etnaviv_gpu_quiesce()
is still performing MMIO (or underflow it for 3-event PMR submits) and
then leak the PM references acquired by event_alloc().
etnaviv_gpu_abort_events() also mutates gpu->event[] and
gpu->event_bitmap without gpu->event_spinlock while event_alloc() uses it,
and on the pm_ret < 0 fallback path a concurrent event_alloc() can still
resume and re-enable the GPU during teardown.  Stopping the scheduler
workqueue (e.g. via drm_sched_wqueue_stop()) before quiescing and
aborting events would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230064426.1395=
786-1-0xbeac@gmail.com?part=3D1
