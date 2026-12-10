Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3226606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgyrKSGw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5812C10EA20;
	Thu, 10 Dec 2026 14:11:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86E7C112B2A;
 Thu, 10 Dec 2026 14:11:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B4F1261414;
 Thu, 10 Dec 2026 14:11:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5110C1F00936;
 Thu, 10 Dec 2026 14:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796911905;
 bh=Glu/5H5L6Xsm7dS/ZoWAVdLijfE1GGcuX/firkS5AQg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KgyrKSGwj55zkdoWfQZLKYcH1Bl/ZS+daK0zShfI/le/pKJhnTpqRRj9fFj3QzLwo
 a6zUR9N8UDzlM2jHKd45lfHCUcL/vRU7f3BPdxllRQPIhB5KoTEGtdpMt90MC1D5zS
 bgs7dRAtKzc4wTW1lL4bmDICzQ6mz6Ux8gmK8WCt7PZaLIluIqxnvx7brjcv72/mta
 HWS2lOz86gykgWTksCnguC08jH0A7+N96S9k+2qyWAJSsBT6HVUg7K+aQGcn00uBI9
 Z51qq9XOaqoaz83yDQqeys3RLz7NVZk0wVCt1EGeRZBNXUf5olVp0kEArLtgpT5xrt
 Pmsd+rABjMnhQ==
Message-ID: <sashiko-outbox-261248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] drm/xe/i2c: Fix teardown race condition in
 xe_i2c_remove
To: "Heikki Krogerus" <heikki.krogerus@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210135058.977642-3-heikki.krogerus@linux.intel.com>
References: <20261210135058.977642-1-heikki.krogerus@linux.intel.com>
 <20261210135058.977642-3-heikki.krogerus@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:11:44 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/i2c: incomplete IRQ teardown sync in xe_i2c_remove()
  leaves UAF
- [Low] drm/xe/i2c: unconditional xe_irq_synchronize_irq() in
  xe_i2c_remove()
--

commit 3fd0d107ec41bced41d35e266ac1dc0838e3f98e
Author: Heikki Krogerus <heikki.krogerus@linux.intel.com>

drm/xe/i2c: Fix teardown race condition in xe_i2c_remove

This patch adds a xe_irq_synchronize_irq() call between xe_i2c_irq_reset()
and xe_amc_exit() in xe_i2c_remove() to wait for in-flight interrupt
handlers before freeing AMC structures.

> diff --git a/drivers/gpu/drm/xe/xe_i2c.c b/drivers/gpu/drm/xe/xe_i2c.c
> index 27784636b7b78..ad84497fb6c29 100644
> --- a/drivers/gpu/drm/xe/xe_i2c.c
> +++ b/drivers/gpu/drm/xe/xe_i2c.c

[ ... ]

> @@ -322,6 +323,7 @@ static void xe_i2c_remove(void *data)
>  	unsigned int i;
> =20
>  	xe_i2c_irq_reset(xe);
> +	xe_irq_synchronize_irq(xe);
>  	xe_amc_exit(i2c);

[Severity: Medium]
Does xe_irq_synchronize_irq() actually prevent a use-after-free on i2c->amc
here?

xe_i2c_remove() runs while xe->irq.enabled is still set and dg1_irq_handler=
()
remains active for other GPU interrupts.  xe_i2c_irq_reset() ends with a
posted MMIO write clearing ACPI_INTR_EN with no posting read, and leaves any
already-latched I2C_IRQ status bit set.

Because no software gate is cleared before xe_irq_synchronize_irq(), a late
or latched I2C_IRQ can still enter xe_i2c_irq_handler() while xe_amc_exit()
runs:

CPU0                                CPU1 (<hardirq>)
xe_i2c_remove()
  xe_i2c_irq_reset()
    /* posted write, not flushed */
  xe_irq_synchronize_irq()
                                    /* latched I2C_IRQ fires */
  xe_amc_exit()                     dg1_irq_handler()
    cancel_work_sync(&amc->work)      xe_i2c_irq_handler()
    kfree(i2c->amc)                     xe_i2c_handle_smbus_alert()
                                          xe_amc_handle_alert()
                                            queue_work(&i2c->amc->work)
                                              <-- use-after-free
    i2c->amc =3D NULL

Clearing xe->i2c at the end of xe_i2c_remove() also has no trailing
xe_irq_synchronize_irq() or READ_ONCE()/WRITE_ONCE() pairing with
xe_i2c_irq_handler() before devres frees struct xe_i2c.

Adding a posting read in xe_i2c_irq_reset(), disabling the IRQ path in
xe_i2c_irq_present() before xe_irq_synchronize_irq(), and clearing i2c->amc
before kfree() would close both windows.

[Severity: Low]
Can xe_irq_synchronize_irq() end up synchronizing an unowned IRQ in boot
survivability mode?

Unlike xe_i2c_irq_reset(), xe_i2c_remove() calls xe_irq_synchronize_irq()
without checking xe_i2c_irq_present().  In boot survivability mode,
enable_boot_survivability_mode() calls xe_i2c_probe(), and __xe_pci_probe()
returns early before xe_irq_install() ever allocates or requests an IRQ.

On non-MSI-X platforms with I2C such as Battlemage, xe_irq_synchronize_irq()
then calls synchronize_irq(pdev->irq) on whatever legacy INTx GSI
pcim_enable_device() assigned (or IRQ 0), potentially waiting on unrelated
devices' handlers.

Guarding xe_irq_synchronize_irq() with xe_i2c_irq_present() avoids this and
skips unnecessary synchronization when XE_I2C_EP_CAP_IRQ is absent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210135058.9776=
42-1-heikki.krogerus@linux.intel.com?part=3D2
