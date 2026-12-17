Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89F4606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzWi74V6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 202E910E607;
	Thu, 17 Dec 2026 06:30:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 441AA10E607
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 06:29:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F028C40D6F;
 Thu, 17 Dec 2026 06:29:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31221F00936;
 Thu, 17 Dec 2026 06:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797488993;
 bh=INIvflJrsekzdpILezzA7DuWuC5Rx4KnVUJHKUP2DsY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FzWi74V6PJv8Rk1fwNogeHFxZCzNiHfI5cPBqFwew9+7hTorEATVDSJN6rOtRy4dy
 AADNGv32Wsl+t4nZ/oGVyvb0fCg2k0dURN0uTg9izYf5sfB7kvgOZYO5/55QkCRPGB
 Uo50HZ9LqIVrW5viihewQf2RNdGxXy5dVU3DkEsvivOV+j4ILZNrlbv8KAUqSINGWi
 6NvyMDVIYx5KjRnTAnRP0ivafSQKSo4fkBjB2C3BUnarz6uMChZ6/MkkrFEShAE8j7
 HBgSTM5eXeyfdmPLPrlqBTkc81EMDPRJzUijZIorZ+NhO6yLPbjZvbmqI7H++FQQs2
 DrJ/iPBu3CDCw==
Message-ID: <sashiko-outbox-274606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:29:53 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/PME: async work in pcie_pme_runtime_resume() races with
  suspend
- [Medium] PCI/PME: pcie_pme_runtime_resume() clears port->pme_poll
  without IRQ
--

commit 08278818cbe884695c667d235e43dc0d931af2a3
Author: Ryan Brue <ryanbrue.dev@gmail.com>

PCI/PME: Handle PMEs without an interrupt on runtime resume

This commit adds a runtime_resume callback to the PCIe PME port service
driver to schedule its existing PME work item when PCI_EXP_RTSTA_PME is set
for the root port itself, and downgrades the spurious PME log message to
debug level.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905

> diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
> index 4996cc4789f33..b6a26b692b52e 100644
> --- a/drivers/pci/pcie/pme.c
> +++ b/drivers/pci/pcie/pme.c

[ ... ]

> @@ -439,6 +439,31 @@ static int pcie_pme_resume(struct pcie_device *srv)
>  	return 0;
>  }
> =20
> +/**
> + * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
> + * @srv: PCIe service device to resume.
> + *
> + * Some root ports report a PME from themselves when powered up from D3c=
old,
> + * without raising an interrupt.  Handle it, or it wakes the port again =
on the
> + * next runtime suspend.
> + */
> +static int pcie_pme_runtime_resume(struct pcie_device *srv)
> +{
> +	struct pcie_pme_service_data *data =3D get_service_data(srv);
> +	u32 rtsta;
> +
> +	/* The service is being removed. */
> +	if (!data)
> +		return 0;
> +
> +	pcie_capability_read_dword(srv->port, PCI_EXP_RTSTA, &rtsta);
> +	if (!PCI_POSSIBLE_ERROR(rtsta) && (rtsta & PCI_EXP_RTSTA_PME) &&
> +	    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) =3D=3D pci_dev_id(srv->po=
rt))
> +		schedule_work(&data->work);
> +
> +	return 0;
> +}

[Severity: Medium]
Can scheduling data->work asynchronously here race with system or runtime
suspend?

During system suspend, pci_pm_suspend() calls pm_runtime_resume() right
before pcie_pme_suspend().  When wakeup is enabled and enable_irq_wake()
succeeds, pcie_pme_suspend() returns early without setting data->noirq or
flushing data->work.

CPU0                                kworker
pci_pm_suspend()
  pm_runtime_resume()
    pcie_pme_runtime_resume()
      schedule_work(&data->work)
  pcie_pme_suspend()
    enable_irq_wake() -> return 0
pci_pm_suspend_noirq()
  /* port enters D3cold */
                                    pcie_pme_work_fn()
                                      read PCI_EXP_RTSTA -> 0xffffffff
                                      pcie_pme_interrupt_enable(port, true)
                                        <-- writes 0xffff to PCI_EXP_RTCTL

Because PCI_EXP_RTSTA_PME is still set on suspend, the port can wake
immediately.  Even after PCI_POSSIBLE_ERROR(rtsta) breaks out of the loop,
pcie_pme_interrupt_enable() does an unchecked read-modify-write on
PCI_EXP_RTCTL, writing 0xffff and racing with pci_restore_pcie_state().

The same race applies to runtime suspend since data->work holds no runtime
PM reference on &srv->port->dev: if the port enters D3cold mid-work,
pci_check_pme_status() reads 0xffff, writes 0xfeff, and calls
pm_request_resume(&port->dev).

Handling and clearing the pending PME synchronously in
pcie_pme_runtime_resume() (or holding a runtime PM reference across
data->work and flushing it in pcie_pme_suspend()) would avoid these races.

[Severity: Medium]
Should this path clear port->pme_poll when no PME interrupt occurred?

pcie_pme_work_fn() calls pcie_pme_handle_request(port, pci_dev_id(port)),
which unconditionally sets port->pme_poll =3D false.  That assumes a native
PME interrupt proved interrupts work, whereas pci_acpi_wake_dev() only
clears pme_poll after an ACPI wakeup notification actually fires.

Here data->work is scheduled on a software-initiated runtime resume where
no interrupt was raised.  Clearing port->pme_poll permanently disables the
pci_pme_list_scan() D3hot polling fallback for a root port whose native PME
interrupts may not work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-clear-root=
-pme-d3cold-v1-1-c3f824b84340@gmail.com?part=3D1
