Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF65606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTJKRgid
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DD6C10E03E;
	Mon, 21 Dec 2026 05:57:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2172F10E03E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:57:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 45741601C0;
 Mon, 21 Dec 2026 05:57:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFF971F000D9;
 Mon, 21 Dec 2026 05:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797832670;
 bh=DXdLYciqth8LXKl3eYxeKa8RWl+2eZhudFQcA3EDxm8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fTJKRgidkTHyvnUuxYWoLGt81KN1+CzKRUC8j/AGVTV49KsTILhQK1bW8jG2wvDs3
 SzCTBN0VHiWYXoxMxBkSoc/uQ4c1FBGFX5pff0YXAthI9wCzDeZpm4CAU7QPUVuhDH
 kbrWy4DZeUB9gyYd4qpLMWwM+FFV3meeioPczVdx+2XNH4az8qQrwNyPpXL2Y8X8Xb
 kPOx30xmMjIToDhlTsgauqpggm8uIECbWJKxSVrWI0oRNytt+h0dmlz4zpS4xs2ovf
 wDmUVKQkGB1roljb5tqp4zavbp1guwJ2N0K/M4pu0qUZH32CgKTvpRp//S+raacXYJ
 ldhLCiMmbiRsA==
Message-ID: <sashiko-outbox-280994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: Clear stale PME Status on AMD Phoenix Root
 Ports on resume
To: "Ryan Brue" <ryanbrue.dev@gmail.com>
Cc: linux-pci@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
References: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:57:49 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] PCI: pci_fixup_stale_root_pme() drops downstream non-PCIe
  device PMEs
- [Medium] PCI: pci_fixup_stale_root_pme() races with pcie_pme on
  PCI_EXP_RTSTA
- [Medium] PCI: pci_fixup_stale_root_pme() abandons promoted or
  post-limit PMEs
--

commit a4891ec47ae2c072d85863666a438204293a0b7b
Author: Ryan Brue <ryanbrue.dev@gmail.com>

PCI: Clear stale PME Status on AMD Phoenix Root Ports on resume

This commit adds a PCI resume quirk for AMD Phoenix Root Ports
(1022:14ed) to clear stale self-generated PME Status bits left set after
powering up from D3cold.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905

> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 4a02fc80755da..909570597f744 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -6370,6 +6370,46 @@ static void pci_fixup_no_msi_no_pme(struct pci_dev=
 *dev)

[ ... ]

> +static void pci_fixup_stale_root_pme(struct pci_dev *dev)
> +{
> +	u32 rtsta;
> +	int i;
> +
> +	if (pci_pcie_type(dev) !=3D PCI_EXP_TYPE_ROOT_PORT)
> +		return;
> +
> +	for (i =3D 0; ; i++) {
> +		pcie_capability_read_dword(dev, PCI_EXP_RTSTA, &rtsta);
> +		if (PCI_POSSIBLE_ERROR(rtsta) ||
> +		    !(rtsta & (PCI_EXP_RTSTA_PME | PCI_EXP_RTSTA_PENDING)))
> +			return;
> +
> +		if ((rtsta & PCI_EXP_RTSTA_PME) &&
> +		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) !=3D pci_dev_id(dev))
> +			return;
> +
> +		if (i =3D=3D STALE_ROOT_PME_TRIES)
> +			break;

[Severity: Medium]
As reported by Priyank Rathod on v2 [1], does returning here on a non-port
Requester ID or breaking out after STALE_ROOT_PME_TRIES leave
PCI_EXP_RTSTA_PME stuck asserted?

When clearing a stale self-PME promotes a queued downstream PME from
PCI_EXP_RTSTA_PENDING, hardware sets PCI_EXP_RTSTA_PME again without
raising an interrupt.  The same happens if a non-port PME latched before
pci_restore_state() restored MSI/MSI-X, or if the loop hits its retry
limit.

Because pcie_pme_driver has no runtime_resume callback and
pcie_pme_resume() never inspects PCI_EXP_RTSTA or schedules data->work,
nothing services that PME.  The downstream wakeup is dropped, further
edge-triggered MSI PME interrupts on the port are blocked, and the stuck
bit immediately wakes the port on the next runtime suspend.

> +
> +		if (rtsta & PCI_EXP_RTSTA_PME)
> +			pcie_clear_root_pme_status(dev);

[Severity: Medium]
Can clearing PCI_EXP_RTSTA_PME when the Requester ID matches the Root Port
silently drop wakeups from downstream conventional PCI devices?

Under PCIe Base Specification Section 6.1.9, a Root Port can report a PME
for a downstream non-PCIe device using its own Requester ID, which is why
pcie_pme_handle_request() walks port->subordinate via
pcie_pme_walk_bus() when pci_check_pme_status(port) is false.

Because this quirk uses DECLARE_PCI_FIXUP_RESUME, it runs on D3hot runtime
resumes too, where pci_pm_bridge_power_up_actions() does not resume
subordinate devices.  Clearing PCI_EXP_RTSTA_PME without checking
dev->subordinate drops the downstream device's wakeup before pcie_pme runs.

[Severity: Medium]
As reported by Priyank Rathod on v2 [1], can pcie_clear_root_pme_status()
here race with pcie_pme_work_fn() and wipe out a newly promoted downstream
PME?

In drivers/pci/pcie/pme.c, PCI_EXP_RTSTA accesses are serialized by
data->lock.  On runtime resume, pci_pm_default_resume_early() restores
PCI_EXP_RTCTL and MSI/MSI-X before this quirk runs while pcie_pme IRQs
remain active, so pcie_pme_work_fn() can run concurrently:

CPU0                                 CPU1
pci_fixup_stale_root_pme()
  read PCI_EXP_RTSTA (self, PENDING)
                                     pcie_pme_work_fn()
                                       spin_lock_irq(&data->lock)
                                       read PCI_EXP_RTSTA (self)
                                       pcie_clear_root_pme_status()
                                         /* hw promotes dev_X PME */
                                       spin_unlock_irq(&data->lock)
  pcie_clear_root_pme_status()       <-- clears dev_X PME
                                       pcie_pme_handle_request(port)
                                       spin_lock_irq(&data->lock)
                                       read PCI_EXP_RTSTA (PME=3D0)

CPU0 clears dev_X's promoted PME using its stale rtsta snapshot, and CPU1
exits its loop without servicing dev_X, delaying or dropping its wakeup.

[1] https://lore.kernel.org/r/20261218170036.1261217-1-rathodpriyank@google=
.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-clear-root=
-pme-d3cold-v3-1-33c1e56f44af@gmail.com?part=3D1
