Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD303606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 01:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3RJYUZm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 340F810E4CB;
	Sat, 19 Dec 2026 01:28:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92BB010E6FB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 01:28:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 445DC40E01;
 Sat, 19 Dec 2026 01:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155611F000D9;
 Sat, 19 Dec 2026 01:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797643723;
 bh=pHJJqr28qpn1rxsrwa/VKm3YNM5ipAGV8HPL5OHcGAE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=V3RJYUZmamyLFPlwQh5iB7REBh5EeUJ8pZMV0WvTOWfHt0ss56n+jMLCTEEdsIOmn
 QLqct4c6ThsSNi80xzotXfnd218qb/2xDeZDSh/diFZ1k7MhjmjBCzrL6oANfcJ7In
 8pc3IA1nyfh5cH7aLH3j3zUfoZMo51Z2GcES1Mhm74BXR2/qB3IffFPhM5l9nISdJv
 gUoRooxZIx0GMyDIv6XlGjZbXxDfVhZch8OcmDa02Iu4pcCmdf68xpk2bqlPIYOVjk
 PcEH28hitZUvgnGwfRhvnOmV7ot7ZSoRe6xhgzDakEpgN416Vpmgd/2RAAjlxUf2Bx
 A40a3NXoh1Vng==
Message-ID: <sashiko-outbox-278892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/ivpu: Add PCI shutdown callback
To: "Javid Rzayev" <javid.rzyv@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219011055.6522-1-javid.rzyv@gmail.com>
References: <20261219011055.6522-1-javid.rzyv@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 01:28:42 +0000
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
- [High] accel/ivpu: ivpu_pci_shutdown() omits drm_dev_unplug() and
  reset_lock
- [High] accel/ivpu: ivpu_pci_shutdown() aborts jobs before halting NPU
  DMA
- [Medium] accel/ivpu: ivpu_pci_shutdown() leaves runtime PM RPM_ACTIVE
  in PCI_D3hot
- [Medium] accel/ivpu: ivpu_pci_shutdown() accesses D3hot hardware after
  failed resume
- [Medium] accel/ivpu: ivpu_pci_shutdown() skips
  pm_runtime_status_suspended() check
--

commit 3388059cd5dd152b6bc50d8a72484ca1cefd4b4c
Author: Javid Rzayev <javid.rzyv@gmail.com>

accel/ivpu: Add PCI shutdown callback

This commit adds ivpu_pci_shutdown() as the PCI driver's .shutdown
callback to abort jobs, disable PM recovery and runtime PM, prepare for
reset, and power down the NPU on system shutdown or reboot.

> diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
> index 2c761a6aa6cad..571855922ff6e 100644
> --- a/drivers/accel/ivpu/ivpu_drv.c
> +++ b/drivers/accel/ivpu/ivpu_drv.c
> @@ -954,11 +954,23 @@ static const struct pci_error_handlers ivpu_drv_pci=
_err =3D {
>  	.reset_done =3D ivpu_pm_reset_done_cb,
>  };
> =20
> +static void ivpu_pci_shutdown(struct pci_dev *pdev)
> +{
> +	struct ivpu_device *vdev =3D pci_get_drvdata(pdev);

[Severity: High]
Can userspace ioctls race with ivpu_pci_shutdown() because it omits
drm_dev_unplug(&vdev->drm) and vdev->pm->reset_lock?

Unlike ivpu_remove(), which calls drm_dev_unplug() before ivpu_dev_fini(),
ivpu_pci_shutdown() does not block or drain in-flight drm_dev_enter()
sections.  Since device_shutdown() does not freeze userspace, a concurrent
ivpu_submit() on an already-registered command queue still passes
drm_dev_enter(), reset_lock, and ivpu_rpm_get():

CPU0                                CPU1
ivpu_pci_shutdown()
  ivpu_jobs_abort_all()
                                    ivpu_submit()
                                      drm_dev_enter()
                                      down_read(&pm->reset_lock)
                                      ivpu_job_submit()
                                        ivpu_start_job_timeout_detection()
                                        ivpu_cmdq_ring_db()
  ivpu_pm_disable_recovery()
    drm_WARN_ON(delayed_work_pending(...))  <-- warning, work left armed
  ...
  ivpu_shutdown() (PCI_D3hot)
                                    ivpu_submit()
                                      ivpu_cmdq_ring_db()  <-- MMIO in D3hot

This triggers drm_WARN_ON() in ivpu_pm_disable_recovery(), leaves
job_timeout_work armed, and allows doorbell MMIO writes against the
PCI_D3hot device.  Calling drm_dev_unplug(&vdev->drm) before stopping the
device would block new ioctls and wait for active ones to finish.

> +
> +	ivpu_jobs_abort_all(vdev);

[Severity: High]
Should ivpu_jobs_abort_all() run after ivpu_prepare_for_reset() and
ivpu_shutdown() have halted the NPU?

ivpu_jobs_abort_all() signals job->done_fence and calls ivpu_job_destroy(),
which drops GEM BO and file_priv references while NPU engines are still
running.  If that drops the last reference to a BO, ivpu_bo_unbind_locked()
unmaps it from the NPU MMU and DMA/IOMMU layer and frees its backing pages
during active DMA, risking IOMMU faults or memory corruption.

In ivpu_pm_recovery_work(), ivpu_suspend() halts and powers down the NPU
before ivpu_pm_reset_complete() calls ivpu_jobs_abort_all().

> +	ivpu_pm_disable_recovery(vdev);
> +	ivpu_pm_disable(vdev);

[Severity: Medium]
Does ivpu_pm_disable() leave runtime PM enabled in RPM_ACTIVE after
ivpu_shutdown() puts the device into PCI_D3hot?

ivpu_pm_disable() only calls pm_runtime_get_noresume() and
pm_runtime_forbid(), and PCI shutdown leaves sysfs attached.  Reading
current_freq enters current_freq_show() without a drm_dev_enter() guard,
passes pm_runtime_get_if_active(), and reads BAR MMIO in PCI_D3hot.

Likewise, writing debugfs force_recovery passes ivpu_rpm_get() and, with
vdev->pm->reset_pending still 0, runs ivpu_hw_diagnose_failure() and
ivpu_hw_irq_disable() in PCI_D3hot.  Calling pm_runtime_disable() and
pm_runtime_set_suspended() after ivpu_shutdown() would block these paths.

> +	ivpu_prepare_for_reset(vdev);

[Severity: Medium]
Can ivpu_prepare_for_reset() run on an already-suspended PCI_D3hot device
if runtime resume fails before shutdown?

pci_device_shutdown() calls pm_runtime_resume() and ignores its return
value.  If ivpu_resume() fails, its err_power_down path leaves the device
in PCI_D3hot with vdev->irq disabled and runtime_status at RPM_SUSPENDED.

Calling ivpu_prepare_for_reset() without checking
!pm_runtime_status_suspended(vdev->drm.dev) then writes BAR MMIO in D3hot
and double-disables vdev->irq.

> +	ivpu_shutdown(vdev);

[Severity: Medium]
Should ivpu_shutdown() also be skipped when
pm_runtime_status_suspended(vdev->drm.dev) is true?

If ivpu_pm_recovery_work() races with shutdown, ivpu_pm_reset_begin()
disables runtime PM so pci_device_shutdown()'s pm_runtime_resume() fails.
If ivpu_pm_reset_complete() then fails ivpu_resume(), it leaves the device
in PCI_D3hot and RPM_SUSPENDED when disable_work_sync() returns.

Running ivpu_shutdown() in PCI_D3hot saves D3hot config state and stalls
for ~1.8 seconds in ivpu_hw_power_down() polls.  Guarding teardown with
!pm_runtime_status_suspended(vdev->drm.dev), as in commit 41a2d8286c90
("accel/ivpu: Fix error handling in recovery/reset"), avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219011055.6522=
-1-javid.rzyv@gmail.com?part=3D1
