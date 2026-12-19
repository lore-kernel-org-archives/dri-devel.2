Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42520606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhMaOo/Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A6E410F47A;
	Sat, 19 Dec 2026 21:55:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0483210F47A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:55:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 167AC60924;
 Sat, 19 Dec 2026 21:55:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABB3C1F000D9;
 Sat, 19 Dec 2026 21:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797717343;
 bh=FHeR0iGfpE4mGsIC41zQWzNJt8VcILyqNHSyVKhwa7c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nhMaOo/Zz2AXlG73h/PzDCYF0EWjK9bmMIs6U3vsfGa+Bep5z52hSKb2r2W+dqtnx
 k7/2FvX9ewlv5KsufbjrFuiNcLlsFFFgPwWTHXeVfVpzTd+kfkmJ28JpKEMYztmoue
 tujEfB9emh0ec4nLSNeEBTUEZgEoRO/MYM+OSL41qv8FwcKP6y8FfD/4i/vwV9bVz5
 m/7J/rXAjZZJxwcmpoJSMXfHKrIrlSVjCbeuTgmgW4C2aIUQOWVscamEtkPCGV1teQ
 3zANcK35rv79grJR7qV1/FDtxq3D7MdkLqAqxg3SGspklbo8l8xGFY0nuZs6z5pig7
 Rlwbjc9AmZq5Q==
Message-ID: <sashiko-outbox-279848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] drm/etnaviv: Change the GPU clock between jobs
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-5-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
 <20261219-etnaviv-gpu-freq-trace-v2-5-3cbae1b35172@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 21:55:43 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/etnaviv: event_alloc() in cooling callback races with hang
  recovery
- [Medium] drm/etnaviv: etnaviv_gpu_unbind() destroys gpu->wq with
  pending sync point
- [Medium] drm/etnaviv: cooling skips clock update when stuck in
  ETNA_GPU_STATE_FAULT
- [Medium] drm/etnaviv: cooling leaves gpu->freq_scale mutated on
  event_alloc() error
- [Medium] drm/etnaviv: cooling callback queues sync points outside
  drm_sched
- [Medium] drm/etnaviv: uncoalesced clock sync points and blocking wait
  under thermal lock
- [Low] drm/etnaviv: cooling callback resets autosuspend and wakes idle
  GPUs
--

commit 2df91a71b732b6fba174164e6574eaf583d01fbe
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Change the GPU clock between jobs

This commit moves thermal clock updates on a running GPU into a sync point
so the core clock is not changed while a job is executing.  It also moves
etnaviv_submit_put() into the perfmon sync point callbacks so
sync_point_worker() can handle events without a submit.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index eacc497e6b363..505caa3749eae 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1787,9 +1800,34 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_c=
ooling_device *cdev,
>  	}
> =20
>  	gpu->freq_scale =3D state;
> -	/* a suspended or not yet reset GPU picks up freq_scale later */
> -	if (gpu->state >=3D ETNA_GPU_STATE_RESET)
> +
> +	/*
> +	 * A suspended, not yet reset or faulted GPU picks up freq_scale with
> +	 * the next resume or reset. A running GPU changes the clock in a sync
> +	 * point between jobs, as a job that runs across a clock change can
> +	 * hang the GPU.
> +	 */
> +	if (gpu->state =3D=3D ETNA_GPU_STATE_INITIALIZED)
>  		etnaviv_gpu_update_clock(gpu);
> +	if (gpu->state !=3D ETNA_GPU_STATE_RUNNING) {
> +		mutex_unlock(&gpu->lock);
> +		return 0;
> +	}

[Severity: Medium]
Can returning early here silently disable thermal throttling if gpu->state
stays stuck in ETNA_GPU_STATE_FAULT?

In irq_handler(), VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION sets gpu->state to
ETNA_GPU_STATE_FAULT and calls drm_sched_fault(&gpu->sched).  If the
faulting job still completes and signals its fence before
drm_sched_job_timedout() runs, etnaviv_sched_timedout_job() returns
DRM_GPU_SCHED_STAT_NO_HANG and etnaviv_gpu_recover_hang() is never called.

Subsequent etnaviv_gpu_submit() calls keep queuing jobs without clearing
ETNA_GPU_STATE_FAULT, so later cooling updates record gpu->freq_scale and
return 0 without ever changing the hardware clock until a runtime suspend
or genuine hang reset happens.

> +	mutex_unlock(&gpu->lock);
> +
> +	/* can wait for a sync point or a runtime suspend, both take the lock */
> +	ret =3D event_alloc(gpu, 1, &event);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does returning here leave gpu->freq_scale set to the failed target state?

If event_alloc() fails (for example with -EBUSY on timeout or -EINTR from
pm_runtime_resume_and_get()), gpu->freq_scale already equals state.
etnaviv_gpu_cooling_get_cur_state() then reports the unapplied state, and
later retries requesting the same state hit the early
(state =3D=3D gpu->freq_scale) check and return 0 without updating the cloc=
k.

[Severity: Medium]
Is calling event_alloc() directly from the thermal cooling callback safe
given that thermal_zone_device_update() and thermal_cdev_update() hold
tz->lock and cdev->lock across set_cur_state()?

Because this path runs outside drm_gpu_scheduler, it lacks the scheduler's
serialization against hang recovery and teardown, and event_alloc() can
sleep in wait_for_completion_timeout() for up to 100 seconds while holding
thermal zone locks if event slots are exhausted, stalling all cooling
devices in the same thermal zone.

Keeping etnaviv_gpu_cooling_set_cur_state() non-blocking under gpu->lock
and deferring the sync point to etnaviv_gpu_submit() before the next job
would avoid both the long thermal-lock stall and the races below.

[Severity: Low]
Will calling event_alloc() whenever gpu->state =3D=3D ETNA_GPU_STATE_RUNNING
keep an idle GPU awake or wake a just-suspended GPU?

After jobs finish, gpu->state stays ETNA_GPU_STATE_RUNNING during the
200 ms runtime autosuspend window, so a cooling update queues a sync point,
triggers pm_runtime_mark_last_busy() in irq_handler(), and restarts the
200 ms timer in event_free().  If etnaviv_gpu_rpm_suspend() runs while
gpu->lock is dropped, event_alloc() calls pm_runtime_resume_and_get() and
synchronously resumes the GPU only to discard the event once gpu->lock is
reacquired.

> +	mutex_lock(&gpu->lock);
> +	if (gpu->state =3D=3D ETNA_GPU_STATE_RUNNING) {
> +		gpu->event[event].sync_point =3D &sync_point_clock_change;
> +		etnaviv_sync_point_queue(gpu, event);

[Severity: Medium]
Should repeated cooling-state changes coalesce into a single pending clock
sync point instead of queuing a new one every time?

Because sync_point_clock_change() reads the latest gpu->freq_scale when it
runs, queuing another sync point while one is already pending adds
redundant FE stops, IRQs, and clock updates.  During a slow or hung job,
repeated cooling updates also drain the 30-slot ETNA_NR_EVENTS pool until
event_alloc() blocks under tz->lock and cdev->lock for up to 100 seconds.

[Severity: Medium]
Can etnaviv_gpu_unbind() destroy gpu->wq while a queued
sync_point_clock_change event is still in flight?

CPU0 (unbind)                     CPU1 (<hardirq>)
etnaviv_gpu_unbind()
  thermal_cooling_device_unregister()
  destroy_workqueue(gpu->wq)
                                  irq_handler()
                                    queue_work(gpu->wq, ...)
                                      <-- use-after-free

thermal_cooling_device_unregister() stops new callbacks but does not drain
already-queued clock sync points, and the IRQ is not freed until devm
cleanup runs later.  The in-flight event also retains its runtime PM
reference from event_alloc(), so pm_runtime_put_sync_suspend() does not
suspend the GPU before etnaviv_gpu_unbind() frees gpu->mmu_context,
gpu->buffer, and the IOMMU tables.

> +	} else {
> +		/* a resume or reset since the unlock has applied freq_scale */
> +		event_free(gpu, event);
> +	}
>  	mutex_unlock(&gpu->lock);

[Severity: High]
Can event_alloc() here race with etnaviv_gpu_recover_hang() and cause a
double event_free() or corrupt a live job's event slot?

Previously, etnaviv_gpu_submit() was the only caller of event_alloc() and
etnaviv_sched_timedout_job() serialized it against hang recovery with
drm_sched_stop().  Because the cooling callback is not serialized by
drm_sched and drops gpu->lock across event_alloc(), hang recovery can free
the newly allocated bit from gpu->event_bitmap before gpu->lock is
reacquired:

CPU0 (thermal)                    CPU1 (hang recovery)
etnaviv_gpu_cooling_set_cur_state()
  mutex_unlock(&gpu->lock)
  event_alloc(gpu, 1, &event)
                                  etnaviv_gpu_recover_hang()
                                    mutex_lock(&gpu->lock)
                                    ...
                                    event_free(gpu, event)
                                    mutex_unlock(&gpu->lock)
  mutex_lock(&gpu->lock)
  event_free(gpu, event)  <-- double free / PM refcount underflow

Because event_free() unconditionally calls pm_runtime_put_autosuspend(), a
double free underflows the runtime PM usage count and can cut clocks while
the GPU is active.  If drm_sched_resubmit_jobs() reallocated that event bit
before CPU0 acquires gpu->lock, CPU0 either frees the resubmitted job's
active event or overwrites its gpu->event[event].sync_point callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-etnaviv-gp=
u-freq-trace-v2-0-3cbae1b35172@igalia.com?part=3D5
