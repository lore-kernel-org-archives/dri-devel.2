Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5595606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gftge+kn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3786410F6D6;
	Mon, 21 Dec 2026 14:37:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BBCD10F6D6
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:37:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 54B304239B;
 Mon, 21 Dec 2026 14:37:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259AB1F000D9;
 Mon, 21 Dec 2026 14:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797863859;
 bh=1gia5RTeINzAxeibw501PmfpcQiGzQxFqaH0BTY7dyQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Gftge+kndlubZpnmPj5UvrGUDCZLbQaPUL9+gnNDHF+OXof8YxW59U7EjnfaPrDvj
 Jwt13kEg1natulgPDTYSX9pS0ROhBOarAwj5IxTQkSBtuVlsEd0Nd0qhX2YiuYFk8w
 0Geuhok9htJfjAMMUDxGdXS1cEZmnmaB8ed4V+tOq6EDyh3CfR1ni12ji09peB5QCv
 Vtfkp6fcA7oEPOMn3QQGTOxiWp4JRyAPxoJz6x3rMNFINGds8b5OMA5CUfn2o1hfof
 qkxWm7Puq+1GxS+LoGc/u8Q0H91nyeV0uykZWQThxD9BdytDj3QrMeln5plUBluhrV
 KDBN14c0j/r6A==
Message-ID: <sashiko-outbox-281813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] accel/ivpu: Add PCI shutdown callback
To: "Javid Rzayev" <javid.rzyv@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221141326.47255-1-javid.rzyv@gmail.com>
References: <20261221141326.47255-1-javid.rzyv@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:37:38 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] accel/ivpu: reusing ivpu_remove() as .shutdown breaks
  PCI/devres lifecycle
- [Medium] accel/ivpu: post-shutdown PCI reset and runtime PM callbacks
  UAF torn-down vdev
- [Medium] accel/ivpu: persistent sysfs reads MMIO in PCI D3hot after
  .shutdown
--

commit 0a7241b2895b84fe703afe8602fb78e1a7852d88
Author: Javid Rzayev <javid.rzyv@gmail.com>

accel/ivpu: Add PCI shutdown callback

This commit sets ivpu_pci_driver.shutdown to ivpu_remove() so the NPU is
shut down during system poweroff or reboot.

> diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
> index 2c761a6aa6cad..e52617ab3f628 100644
> --- a/drivers/accel/ivpu/ivpu_drv.c
> +++ b/drivers/accel/ivpu/ivpu_drv.c
> @@ -959,6 +959,7 @@ static struct pci_driver ivpu_pci_driver =3D {
>  	.id_table =3D ivpu_pci_ids,
>  	.probe =3D ivpu_probe,
>  	.remove =3D ivpu_remove,
> +	.shutdown =3D ivpu_remove,
>  	.driver =3D {
>  		.pm =3D &ivpu_drv_pci_pm,
>  	},

[Severity: High]
Can reusing ivpu_remove() as .shutdown cause a double teardown crash and
leave PCI/devres resources active?

Unlike habanalabs's hl_pci_remove(), which checks and clears drvdata,
ivpu_remove() is not idempotent.  Because device_shutdown() releases
device_lock() without unbinding dev->driver, a PCI hot-unplug or sysfs
unbind during shutdown can run ivpu_remove() a second time, hitting double
frees in ivpu_ipc_fini() and ivpu_fw_release() and a NULL pointer
dereference on pgtable->pgd_dma_ptr in ivpu_mmu_pgtables_free().

In addition, device_shutdown() does not run devres_release_all() and
pci_device_shutdown() skips pci_clear_master() on non-kexec shutdown,
leaving pcim_enable_device(), bus mastering, and devm_request_threaded_irq()
active after software teardown.

Finally, pci_device_shutdown() ignores pm_runtime_resume() errors, so
ivpu_dev_fini() can still call ivpu_prepare_for_reset() and ivpu_shutdown()
while the device is in PCI_D3hot.

A dedicated hardware-quiesce .shutdown callback, or an idempotent teardown
that explicitly handles PCI, runtime PM, and devres state, would avoid
these issues.

[Severity: Medium]
Can PCI reset or runtime PM callbacks use a torn-down ivpu_device after
.shutdown returns?

Because device_shutdown() unlocks device_lock() without clearing
pci_dev->driver, a subsequent PCI reset (for example via sysfs reset or
AER recovery) still invokes ivpu_pm_reset_prepare_cb() and
ivpu_pm_reset_done_cb():

CPU0                                CPU1
device_shutdown()
  device_lock(dev)
  ivpu_remove()
    ivpu_ipc_mem_fini()
    ivpu_fw_mem_fini()
  device_unlock(dev)
                                    pci_dev_restore()
                                      ivpu_pm_reset_done_cb()
                                        ivpu_ipc_reset()  <-- use-after-free

ivpu_ipc_reset() memsets freed ipc->mem_tx and ipc->mem_rx, and
ivpu_resume() -> ivpu_boot() then dereferences NULL vdev->fw->mem_bp.

Similarly, ivpu_pm_disable() does not call pm_runtime_disable(), so if the
device stays RPM_SUSPENDED after a failed resume during shutdown, a later
ivpu_postclose() or frequency sysfs write can trigger
ivpu_pm_runtime_resume_cb() -> ivpu_boot() and hit the same NULL pointer
dereference and use-after-free.

[Severity: Medium]
Can reads of the current_freq sysfs attributes issue MMIO to the device
while it is in PCI_D3hot after .shutdown?

ivpu_sysfs_init() registers ivpu_dev_attr_group and ivpu_freq_attr_group
via devm_device_add_group(), so the files stay present after .shutdown.
ivpu_pm_disable() also leaves runtime_status at RPM_ACTIVE even after
ivpu_shutdown() puts the device into PCI_D3hot.

Because current_freq_show() has no drm_dev_enter() guard, an unprivileged
read passes pm_runtime_get_if_active() and calls
ivpu_hw_btrs_current_freq_get() -> REGB_RD32() on the D3hot device, which
can trigger PCIe Unsupported Request / AER errors or platform hangs.

In addition, ivpu_cmdq_create_ioctl(), ivpu_cmdq_destroy_ioctl(),
ivpu_ms_*_ioctl(), and ivpu_postclose() lack drm_dev_enter(), so
drm_dev_unplug() does not drain them before ivpu_prepare_for_reset() and
ivpu_shutdown() run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221141326.4725=
5-1-javid.rzyv@gmail.com?part=3D1
