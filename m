Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F92606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH5On8lN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4846010E1DC;
	Sun, 20 Dec 2026 16:44:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF42010E1DC
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 16:44:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9706B40C0A;
 Sun, 20 Dec 2026 16:44:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B091F000DE;
 Sun, 20 Dec 2026 16:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797785044;
 bh=dJcTR6SF7xDKO/0kmwQbFQYnXWHlLF/5EQh61lY2v7M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LH5On8lNQDfM/MaOU646UpNoiTltDsA2oE8MOGn2awgmzIn+7Dgz0ozvpMRCVxYRh
 sIkUjiCo2GsegFLTUN18z2hm8FQxTppLWFYMZ92qUEMkfr5O2+m6wWoZ4W8DcC8Un+
 nywHJwWHAiYCllGe8CkQm5tvXuc8oLynKjl33GEyTNhSa9fb6MnFVC7A9IyLUm3DmF
 2C4lZkCTuLBn1d+LXBVmqoRgNfjui9QCFVO0ep0q3U3fmvOFa1MQAus5d980u612aI
 hjfDfcJsq4BEgAvi0Om0h0BxV0zsJ7iIVS+OzYcUXeiTb+08aG7LQ8ENYn5p18akij
 f0Ut7oviraK1w==
Message-ID: <sashiko-outbox-280521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] accel/ivpu: Add PCI shutdown callback
To: "Javid Rzayev" <javid.rzyv@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220162644.6857-1-javid.rzyv@gmail.com>
References: <20261220162644.6857-1-javid.rzyv@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 16:44:04 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] accel/ivpu: ivpu_pm_shutdown_cb() leaks reset_lock and omits
  drm_dev_unplug()
- [Medium] accel/ivpu: shutdown races with concurrent ioctl, sysfs, and
  close callers
- [Medium] accel/ivpu: ivpu_jobs_abort_all() issues JSM IPC on shut-down
  NPU
- [Medium] accel/ivpu: job_timeout_work can re-arm during and after NPU
  shutdown
- [Medium] accel/ivpu: ivpu_pm_shutdown_cb() races with
  ivpu_pm_trigger_recovery()
--

commit 217e74f2d7dd59330c3e991d2ff589e7b5f970fe
Author: Javid Rzayev <javid.rzyv@gmail.com>

accel/ivpu: Add PCI shutdown callback

This commit adds a PCI shutdown callback to the ivpu driver that disables
recovery and runtime PM, takes reset_lock, powers down the NPU if it is not
already suspended, and aborts pending jobs.

> diff --git a/drivers/accel/ivpu/ivpu_pm.c b/drivers/accel/ivpu/ivpu_pm.c
> index 9daecee4046ed..51a0db5682c7e 100644
> --- a/drivers/accel/ivpu/ivpu_pm.c
> +++ b/drivers/accel/ivpu/ivpu_pm.c
> @@ -401,6 +401,26 @@ void ivpu_pm_reset_done_cb(struct pci_dev *pdev)
>  	ivpu_dbg(vdev, PM, "Post-reset done.\n");
>  }
> =20
> +void ivpu_pm_shutdown_cb(struct pci_dev *pdev)
> +{
> +	struct ivpu_device *vdev =3D pci_get_drvdata(pdev);
> +
> +	disable_work_sync(&vdev->pm->recovery_work);
> +	atomic_set(&vdev->pm->reset_pending, 1);

[Severity: Medium]
Can ivpu_pm_trigger_recovery() still race here and touch MMIO registers
after the NPU enters PCI_D3hot?

Because disable_work_sync() runs before reset_pending is set to 1, a
concurrent caller (for example an error IRQ or ivpu_ipc_send_receive()) can
win atomic_cmpxchg(&vdev->pm->reset_pending, 0, 1) in the window between
the two lines, or win it earlier and be preempted before queue_work():

CPU0                              CPU1
ivpu_pm_shutdown_cb()
  disable_work_sync(...)
                                  ivpu_pm_trigger_recovery()
                                    atomic_cmpxchg(&reset_pending, 0, 1) =
=3D=3D 0
  atomic_set(&reset_pending, 1)
  ...
  ivpu_shutdown(vdev)
    pci_set_power_state(PCI_D3hot)
                                    ivpu_hw_diagnose_failure(vdev) <-- MMIO
                                    ivpu_hw_irq_disable(vdev)      <-- MMIO

Both ivpu_hw_diagnose_failure() and ivpu_hw_irq_disable() perform direct
BAR reads and writes, which can trigger PCIe errors or hang shutdown once
the device is powered down.

> +	pm_runtime_disable(vdev->drm.dev);

[Severity: Medium]
Does pm_runtime_disable() prevent concurrent sysfs, ioctl, or close callers
from accessing hardware during ivpu_shutdown()?

pci_device_shutdown() resumes the device first, so runtime_status stays
RPM_ACTIVE until pm_runtime_set_suspended() runs after ivpu_shutdown().
rpm_resume() still succeeds while disable_depth > 0 and runtime_status is
RPM_ACTIVE, and pm_runtime_disable() does not drain active references.

As a result, a reader in current_freq_show() that passes
pm_runtime_get_if_active() > 0 can run ivpu_hw_btrs_current_freq_get() and
issue BAR MMIO reads while the NPU transitions to PCI_D3hot.

Non-submit ioctls and file_priv_release() (which ignores
pm_runtime_get_sync() errors) can also race with teardown because
drm_dev_unplug() is not called and reset_lock only guards job submission
and context abort.

> +
> +	down_write(&vdev->pm->reset_lock);

[Severity: High]
Won't leaving vdev->pm->reset_lock write-locked when ivpu_pm_shutdown_cb()
returns deadlock device_shutdown() and trigger lockdep warnings?

Unlike ivpu_pm_reset_prepare_cb(), a PCI shutdown callback has no
completion callback to call up_write().  Without drm_dev_unplug(&vdev->drm),
a concurrent ivpu_submit() can enter drm_dev_enter() (taking the global
drm_unplug_srcu read lock) and block forever on reset_lock:

CPU0                                 CPU1
----                                 ----
ivpu_pm_shutdown_cb()
  down_write(&vdev->pm->reset_lock)
  /* returns with reset_lock held */
                                     ivpu_submit()
                                       drm_dev_enter()  /* drm_unplug_srcu =
*/
                                       down_read(&vdev->pm->reset_lock)
                                         <-- blocks forever
device_shutdown() (next device)
  virtio_gpu_shutdown()
    drm_dev_unplug()
      synchronize_srcu(&drm_unplug_srcu)
        <-- blocks forever

 *** DEADLOCK ***

Holding reset_lock across the rest of device_shutdown() also inverts
device_lock and reset_lock on subsequent devices, triggers lockdep
recursive locking on multi-NPU systems, and hangs any concurrent PCI reset
or remove once device_lock(dev) is released.

Calling drm_dev_unplug(&vdev->drm) before tearing down the hardware (as in
ivpu_remove()) and calling up_write(&vdev->pm->reset_lock) before returning
rejects new ioctls with -ENODEV and keeps locking balanced.

> +	ivpu_stop_job_timeout_detection(vdev);

[Severity: Medium]
Can job_timeout_work be re-queued after ivpu_stop_job_timeout_detection()
and run against the shut-down NPU?

ivpu_stop_job_timeout_detection() only calls cancel_delayed_work_sync(), so
later queue_delayed_work() calls still succeed.  When multiple jobs are
pending, ivpu_job_signal() re-arms job_timeout_work from a completion IRQ
before disable_irq() or during non-final iterations of ivpu_jobs_abort_all(=
).

If ivpu_job_timeout_work() runs during or after shutdown, it attempts JSM
IPCs, registers a devcoredump device mid-shutdown, and re-queues
context_abort_work after ivpu_prepare_for_reset() already flushed it.
Using disable_delayed_work_sync() would prevent it from being re-armed.

> +
> +	if (!pm_runtime_status_suspended(vdev->drm.dev)) {
> +		ivpu_prepare_for_reset(vdev);
> +		ivpu_shutdown(vdev);
> +		pm_runtime_set_suspended(vdev->drm.dev);
> +	}
> +
> +	ivpu_jobs_abort_all(vdev);
> +}

[Severity: Medium]
Should ivpu_cmdq_reset_all_contexts() be called before ivpu_jobs_abort_all()
here, as ivpu_pm_reset_complete() does via ivpu_pm_prepare_cold_boot()?

If an aborted job holds the last reference on job->file_priv, destroying it
runs file_priv_release() -> file_priv_unbind() -> ivpu_cmdq_unregister().

Because cmdq->db_id is still non-zero, ivpu_cmdq_unregister() then attempts
JSM IPC doorbell unregistration and command queue destruction against the
already shut-down, suspended NPU, failing with -EACCES and logging spurious
errors for every registered queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220162644.6857=
-1-javid.rzyv@gmail.com?part=3D1
