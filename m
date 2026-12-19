Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD04F606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acJbWkA2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D3C410E5C9;
	Sat, 19 Dec 2026 05:45:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8275910E72A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:45:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4DE68417DD;
 Sat, 19 Dec 2026 05:45:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CEEB1F000D9;
 Sat, 19 Dec 2026 05:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797659150;
 bh=8KfAm7Hh9+FZ51i936iPQLqDc1Yr287NtFQBUcFsxgU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=acJbWkA2ISgNOqHSQ0e0xeSb35e2FUWOvqwoxuJWwdrLYIHIvP0/ZbX0R0+dqWwEO
 qaF4sh6tn/6urrYNk2RFsDuPZ7WWbl8t3+LFgRX/J8dm8Cx7NCcwv0IkJewVl7fvSJ
 gGVdH413OpUYTa0MDOK6qD0lDxbybuqle5tP0dMwbZQqCzV2hBC9Qpu/dPmPhrK61F
 wxMi5aYt2x1y07H/U46B+WgoYcs7qEukaEAWC9sJNHEg8bOSWeRS03R7eQSqfH5eh9
 hdx340U0HY9JyrnikFtl2jwSU0jkjZ9FdzDhzmAqaSf1UUpp/F2dnRH9mvZEpCVes+
 9ZzGw4qOpu0TA==
Message-ID: <sashiko-outbox-279062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] drm/imagination: Do the FW-requested soft reset
 outside the IRQ thread
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-4-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
 <20261218-rbrue-suez-pvr-pre-reset-lock-v2-4-eb74ddfaa7a7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 05:45:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/imagination: async fw_restart_work breaks
  pvr_free_list_release() flush
- [Medium] drm/imagination: unbalanced disable_irq() in
  pvr_device_irq_fini()
- [Medium] drm/imagination: fw_restart_work can resume GPU after
  pm_runtime_suspend()
- [Medium] drm/imagination: pvr_free_list_release() can requeue
  fw_restart_work on remove
- [Medium] drm/imagination: fw_restart_work runs stale reset after
  concurrent hard reset
--

commit 497a9c41629bb42972c41c6e14e44eae008774af
Author: Ryan Brue <ryanbrue.dev@gmail.com>

drm/imagination: Do the FW-requested soft reset outside the IRQ thread

This commit moves firmware-requested GPU soft resets out of the threaded
IRQ handler into a work item on sched_wq, and switches soft resets in
pvr_power_reset() back from disable_irq_nosync() to disable_irq().

> diff --git a/drivers/gpu/drm/imagination/pvr_ccb.c b/drivers/gpu/drm/imag=
ination/pvr_ccb.c
> index e408df74853d4..67b6e39645cc1 100644
> --- a/drivers/gpu/drm/imagination/pvr_ccb.c
> +++ b/drivers/gpu/drm/imagination/pvr_ccb.c
> @@ -143,7 +143,8 @@ process_fwccb_command(struct pvr_device *pvr_dev, str=
uct rogue_fwif_fwccb_cmd *c
> =20
>  	switch (cmd->cmd_type) {
>  	case ROGUE_FWIF_FWCCB_CMD_REQUEST_GPU_RESTART:
> -		pvr_power_reset(pvr_dev, false);
> +		/* A hard reset waits for this handler with reset_sem held. */
> +		queue_work(pvr_dev->sched_wq, &pvr_dev->fw_restart_work);
>  		break;
> =20
>  	case ROGUE_FWIF_FWCCB_CMD_FREELISTS_RECONSTRUCTION:

[Severity: High]
Does queuing fw_restart_work asynchronously break pvr_free_list_release()?

When pvr_fw_structure_cleanup() returns -EBUSY, pvr_free_list_release()
calls pvr_fwccb_process() to drain any pending HWR or freelist
reconstruction request and then immediately retries
pvr_fw_structure_cleanup().  Because process_fwccb_command() now returns
before pvr_power_reset(pvr_dev, false) runs, the retry can acquire
reset_sem ahead of pvr_fw_restart_worker(), fail again, hit WARN_ON(err),
and unconditionally free the freelist's backing GEM pages and fw_obj while
the firmware still references them, causing a firmware/DMA use-after-free.

Flushing fw_restart_work before the retry in pvr_free_list_release() would
restore the synchronous expectation.

> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index 35eaa54f75edf..d54189e357bb1 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c
> @@ -272,6 +272,14 @@ static void pvr_device_safety_irq_init(struct pvr_de=
vice *pvr_dev)
>  		num_ecc_rams > 0 || PVR_HAS_FEATURE(pvr_dev, watchdog_timer);
>  }
> =20
> +static void
> +pvr_fw_restart_worker(struct work_struct *work)
> +{
> +	struct pvr_device *pvr_dev =3D container_of(work, struct pvr_device, fw=
_restart_work);
> +
> +	pvr_power_reset(pvr_dev, false);
> +}
> +
>  /**
>   * pvr_device_irq_init() - Initialise IRQ required by a PowerVR device
>   * @pvr_dev: Target PowerVR device.

[Severity: Medium]
Can pvr_fw_restart_worker() run an obsolete soft reset after a concurrent
hard reset has already completed?

CPU0 (hard reset)                  CPU1 (IRQ thread / kworker)
pvr_power_reset(pvr_dev, true)
  down_write(&pvr_dev->reset_sem)
  disable_irq(pvr_dev->irq)
                                   pvr_device_irq_thread_handler()
                                     queue_work(..., &fw_restart_work)
  pvr_fw_hard_reset()
  up_write(&pvr_dev->reset_sem)
                                   pvr_fw_restart_worker()
                                     pvr_power_reset(pvr_dev, false)
                                       <-- stale soft reset

In the race this patch addresses, the hard reset reinitializes firmware
and clears hwr_state_flags without cancelling fw_restart_work.  When
pvr_fw_restart_worker() then runs pvr_power_reset(pvr_dev, false) on the
freshly reset GPU, new jobs may be active and cause pvr_power_request_idle()
to time out, escalating to a second hard reset that marks healthy contexts
faulty in pvr_queue_start().

Additionally, unlike pvr_watchdog_worker(), pvr_fw_restart_worker() does
not check pvr_dev->lost before calling pvr_power_reset().  If the device
was marked lost and unplugged while runtime-suspended,
pvr_power_get_clear() fails with -EIO (hitting WARN_ON()) and the
err_up_write path still calls pvr_power_put(), decrementing the runtime PM
usage count without a matching increment.

[ ... ]

> @@ -317,6 +326,9 @@ pvr_device_irq_init(struct pvr_device *pvr_dev)
>  static void
>  pvr_device_irq_fini(struct pvr_device *pvr_dev)
>  {
> +	/* The IRQ handler queues fw_restart_work, so stop it first. */
> +	disable_irq(pvr_dev->irq);
> +	cancel_work_sync(&pvr_dev->fw_restart_work);
>  	free_irq(pvr_dev->irq, pvr_dev);
>  }
> =20

[Severity: Medium]
Does this disable_irq() leave the IRQ depth permanently unbalanced on a
shared interrupt line?

pvr_device_irq_init() registers pvr_dev->irq with IRQF_SHARED |
IRQF_ONESHOT, and __free_irq() does not decrement desc->depth when another
shared handler remains registered.  Calling disable_irq() without a
matching enable_irq() permanently disables interrupts for all other
devices sharing the line on pvr_remove() or a pvr_probe() error rollback.

Calling free_irq() before cancel_work_sync() already stops and
synchronizes both the hardirq and threaded IRQ handlers without an
unbalanced disable_irq().

[Severity: Medium]
Can fw_restart_work resume the GPU after pm_runtime_suspend() during
pvr_remove() and leave firmware running across pvr_fw_fini()?

CPU0 (pvr_remove)                CPU1 (IRQ thread / kworker)
flush_workqueue(sched_wq)
                                 pvr_device_irq_thread_handler()
                                   queue_work(..., &fw_restart_work)
pm_runtime_suspend(...)
pvr_device_irq_fini()
  disable_irq(pvr_dev->irq)
                                 pvr_fw_restart_worker()
                                   pvr_power_reset(pvr_dev, false)
                                     pvr_power_get_clear()  <-- resumes GPU
                                     pvr_power_fw_enable()
                                     pvr_power_put()  <-- async autosuspend
  cancel_work_sync(...)
pvr_fw_fini()  <-- frees FW BOs while FW is still running

Because pvr_remove() ignores the return value of pm_runtime_suspend() and
does not call drm_dev_unplug() or pvr_watchdog_fini() until after
pvr_device_fini(), a restart queued between flush_workqueue() and
disable_irq() can power the GPU back on, boot firmware, and re-arm
watchdog.work.  pvr_fw_fini() then unmaps and frees all firmware
structures, CCBs, and BOs without stopping the firmware processor, causing
live firmware DMA use-after-free and potential host use-after-free in
pvr_watchdog_worker() or runtime-PM idle checks.

[Severity: Medium]
Can pvr_free_list_release() re-queue fw_restart_work after
pvr_device_irq_fini() has cancelled it and freed the IRQ?

CPU0 (pvr_remove)                CPU1 (pvr_free_list_release)
pvr_device_irq_fini()
  disable_irq(pvr_dev->irq)
  cancel_work_sync(...)
  free_irq(pvr_dev->irq, ...)
                                 pvr_fwccb_process()
                                   queue_work(..., &fw_restart_work)
pvr_fw_fini()
  ... frees FW structures/BOs
drm_dev_unplug(drm_dev)
pvr_queue_device_fini()
  drain_workqueue(sched_wq)
    pvr_fw_restart_worker()
      pvr_power_reset(..., false)  <-- use-after-free

The IRQ handler is not the only caller of pvr_fwccb_process():
pvr_free_list_release() also calls it on its -EBUSY retry path.  Since
pvr_remove() runs pvr_device_fini() before drm_dev_unplug() and
pvr_queue_device_fini(), never sets pvr_dev->lost, and pvr_power_reset()
does not check drm_dev_enter(), the re-queued worker can call
disable_irq() on the freed IRQ and write to unmapped/freed firmware memory
(power_sync, kccb, and fwif_sysdata).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rbrue-suez=
-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com?part=3D4
