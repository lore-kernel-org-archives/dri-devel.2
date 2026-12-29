Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55769606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h32jBvKo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B574C10EB75;
	Tue, 29 Dec 2026 10:17:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BAD710EB75
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:17:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 56438440AA;
 Tue, 29 Dec 2026 10:17:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F901F000DA;
 Tue, 29 Dec 2026 10:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798539441;
 bh=7o0qEj1uN0DcQj7VbmCGLrQqtk53B0UbQbePxlAloT0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=h32jBvKo3wGIf9aeepgv7CVRVyBDi1SF6pNbhiDzCc8SgngjjbaGNkZi/ROup+Li4
 FEx5z/eoFlbRNxBxQEifG/eRHZBlM7olWNVlWm5mcqu6u29+ATSOZwzSI0068psgoR
 l7fjDK71JR3u5zTvvPe+2uJ0hwUGFtQgrCma4q4Wb2tgfyhjJZKeqWZR3X3V81Wig0
 ICxcsFtVfZQ87SWWzMjWmRaaGviEIsljrZw1Eqn95kNSpEFcNCbyrp23uLrlwpH+0N
 f1bkxaw91KVO19cRAgBlc/01lChEkUsxcOIiTN+fDn4rLhgm9khkjwH1/mRwvau+VY
 W4EWHS5BE94ww==
Message-ID: <sashiko-outbox-291343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/etnaviv: quiesce GPU and disable IRQ before
 destroying workqueue
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229095335.2923222-1-0xbeac@gmail.com>
References: <20261229095335.2923222-1-0xbeac@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:17:20 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/etnaviv: etnaviv_sched_fini() before quiesce leaks jobs and
  UAFs submit_wq
- [Medium] drm/etnaviv: unchecked reset/PM errors in unbind leave GPU
  active during free
- [Medium] drm/etnaviv: etnaviv_gpu_abort_events() uses uncounted
  event->fence pointer
- [Medium] drm/etnaviv: unclocked MMIO in irq_handler() on rebind via
  enable_irq()
- [Low] drm/etnaviv: etnaviv_gpu_quiesce() stalls 1s on already-faulted
  GPU
--

commit f75a064f5063edb1372e63eefb4492522f60e4aa
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue

This commit requests gpu->irq with IRQF_NO_AUTOEN, enables it in
etnaviv_gpu_bind(), and updates etnaviv_gpu_unbind() to quiesce active
GPU events, disable the IRQ, flush gpu->wq, and suspend the hardware
before destroying gpu->wq.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index 9faf528899225..18c12f68acdc1 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1834,6 +1835,8 @@ static int etnaviv_gpu_bind(struct device *dev, str=
uct device *master,
>  	init_waitqueue_head(&gpu->fence_event);
> =20
>  	priv->gpu[priv->num_gpus++] =3D gpu;
> +	WRITE_ONCE(gpu->unbinding, false);
> +	enable_irq(gpu->irq);

[Severity: Medium]
Can enable_irq(gpu->irq) trigger an unclocked MMIO read in irq_handler()
on component rebind under CONFIG_PM?

etnaviv_gpu_bind() leaves the GPU runtime-suspended with clocks and power
domain off, while VIVS_HI_INTR_ENBL is set to ~0U in etnaviv_gpu_hw_init()
and never cleared during unbind.  In etnaviv_gpu_quiesce(), disable_irq()
runs before flush_workqueue(gpu->wq) (where sync_point_worker() can
restart the FE) and before etnaviv_hw_reset().

If an interrupt fires while gpu->irq is disabled, a lazily disabled IRQ
controller latches IRQS_PENDING and replays it via software resend on
enable_irq(), or a level-triggered IRQ stays asserted when reset is
skipped or fails.  irq_handler() then executes
gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE) with clocks off, causing an
external abort or SoC bus hang.

Masking VIVS_HI_INTR_ENBL and stopping the GPU before draining
VIVS_HI_INTR_ACKNOWLEDGE and disabling the IRQ, and avoiding enable_irq()
while runtime-suspended, would prevent this.

[ ... ]

> @@ -1850,6 +1853,55 @@ static int etnaviv_gpu_bind(struct device *dev, st=
ruct device *master,
>  	return ret;
>  }
> =20
> +static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
> +{
> +	unsigned int i;
> +
> +	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
> +		struct dma_fence *fence =3D gpu->event[i].fence;
> +
> +		gpu->event[i].fence =3D NULL;
> +		if (fence) {
> +			dma_fence_set_error(fence, -ECANCELED);
> +			dma_fence_signal(fence);
> +		}

[Severity: Medium]
Can etnaviv_gpu_abort_events() dereference a freed or already-signaled
gpu->event[i].fence?

etnaviv_gpu_submit() stores gpu_fence in gpu->event[].fence without
calling dma_fence_get(), leaving s_fence->parent as the sole reference.
During hang recovery, drm_sched_stop() drops s_fence->parent and frees
gpu_fence; if etnaviv_gpu_recover_hang() then returns early on
pm_runtime_get_sync() < 0, it skips clearing gpu->event_bitmap, leaving
a dangling gpu->event[i].fence for etnaviv_gpu_abort_events()
(use-after-free).

Out-of-order completion advancing gpu->completed_fence can also allow
etnaviv_fence_signaled() to mark an earlier fence signaled and release
s_fence->parent while its bit in gpu->event_bitmap is still set,
triggering a use-after-free or WARN_ON(DMA_FENCE_FLAG_SIGNALED_BIT) in
dma_fence_set_error().

[ ... ]

> +static void etnaviv_gpu_quiesce(struct etnaviv_gpu *gpu)
> +{
> +	unsigned long timeout =3D jiffies + msecs_to_jiffies(1000);
> +
> +	/*
> +	 * Wait for already-submitted jobs to complete while gpu->irq is
> +	 * still enabled, so completion IRQs can release event_alloc()
> +	 * runtime PM references and scheduler credits.
> +	 */
> +	while (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
> +	       time_is_after_jiffies(timeout))
> +		usleep_range(1000, 2000);

[Severity: Low]
Should this wait loop also stop when gpu->state =3D=3D ETNA_GPU_STATE_FAULT?

When an MMU fault fires before or during unbind, irq_handler() sets
ETNA_GPU_STATE_FAULT and suppresses drm_sched_fault(), so the faulted
event will never complete.  Unbind then sleeps the full 1000 ms and logs
a misleading timeout warning before running the reset that the check right
below already performs for ETNA_GPU_STATE_FAULT.

[ ... ]

> @@ -1857,18 +1909,28 @@ static void etnaviv_gpu_unbind(struct device *dev=
, struct device *master,
> =20
>  	DBG("%s", dev_name(gpu->dev));
> =20
> -	destroy_workqueue(gpu->wq);
> -
> +	WRITE_ONCE(gpu->unbinding, true);
> +	synchronize_irq(gpu->irq);
>  	etnaviv_sched_fini(gpu);

[Severity: High]
Does calling etnaviv_sched_fini() before etnaviv_gpu_quiesce() leak
in-flight etnaviv_gem_submit jobs and allow a use-after-free on
sched->submit_wq?

etnaviv_sched_ops has no .cancel_job callback, so drm_sched_fini() stops
work_free_job and destroys sched->submit_wq while pending jobs remain on
sched->pending_list.  When completion IRQs during etnaviv_gpu_quiesce()
or fence signaling in etnaviv_gpu_abort_events() later call
drm_sched_job_done_cb() -> drm_sched_run_free_queue(),
drm_sched_is_stopped(sched) is true and etnaviv_sched_free_job() never
runs, leaking every pending submit and its held resources (cmdbuf
suballocation, mmu_context, and GEM BOs).

In addition, drm_sched_fini() calls drm_sched_wqueue_stop() before
cancel_delayed_work_sync(&sched->work_tdr), so an already-running
etnaviv_sched_timedout_job() can reset pause_submit to false right before
submit_wq is freed:

CPU0 (etnaviv_gpu_unbind)         CPU1 (work_tdr)
etnaviv_sched_fini()
  drm_sched_wqueue_stop()
    pause_submit =3D true
  cancel_delayed_work_sync(
    &sched->work_tdr)             etnaviv_sched_timedout_job()
                                    drm_sched_resubmit_jobs()
                                    drm_sched_start()
                                      drm_sched_wqueue_start()
                                        pause_submit =3D false
  destroy_workqueue(submit_wq)
etnaviv_gpu_quiesce()
  ... -> dma_fence_signal()
    drm_sched_run_free_queue()
      queue_work(submit_wq, ...)  <-- use-after-free

The same use-after-free can also happen if a completion IRQ races with
drm_sched_wqueue_stop() while gpu->irq is still enabled across
etnaviv_sched_fini(), and drm_sched_start() can re-arm work_tdr after
cancel_delayed_work_sync() has returned.  Quiescing the GPU and disabling
gpu->irq before tearing down the scheduler would avoid both issues.

>  	if (IS_ENABLED(CONFIG_PM)) {
> -		pm_runtime_get_sync(gpu->dev);
> -		pm_runtime_put_sync_suspend(gpu->dev);
> +		if (!pm_runtime_resume_and_get(gpu->dev)) {
> +			etnaviv_gpu_quiesce(gpu);
> +			etnaviv_gpu_hw_suspend(gpu);
> +			pm_runtime_put_sync_suspend(gpu->dev);
> +		} else {
> +			disable_irq(gpu->irq);
> +			cancel_work_sync(&gpu->sync_point_work);
> +			etnaviv_gpu_abort_events(gpu);
> +		}

[Severity: Medium]
Can unchecked reset and runtime PM errors leave the GPU clocked and out of
reset while gpu->mmu_context, gpu->buffer, and priv->mmu_global are freed?

etnaviv_gpu_quiesce() ignores -EBUSY from etnaviv_hw_reset(gpu).  If reset
fails on a wedged GPU, etnaviv_gpu_rpm_suspend() sees the GPU is not idle
and returns -EBUSY before calling etnaviv_gpu_clk_disable(gpu) (which
asserts gpu->rst and disables the clocks), and pm_runtime_put_sync_suspend()
returns that error ignored.

Similarly, pm_runtime_resume_and_get() can fail with -EINVAL when
dev->power.runtime_error is set even while the device is still RPM_ACTIVE,
and the else branch skips hardware suspend, reset assertion, and clock
disable.  Unbind then frees the command buffer and IOMMU page tables while
the GPU is still active (DMA use-after-free) and leaves the four GPU
clocks prepared and enabled on removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229095335.2923=
222-1-0xbeac@gmail.com?part=3D1
