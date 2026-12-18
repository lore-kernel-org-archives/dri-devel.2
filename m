Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9080C606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRHoNqPt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 014A91134F5;
	Fri, 18 Dec 2026 09:27:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DAB810EB18;
 Fri, 18 Dec 2026 09:27:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AD7B262432;
 Fri, 18 Dec 2026 09:27:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57771F000D9;
 Fri, 18 Dec 2026 09:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586057;
 bh=IEE5oFR1/g4IrBr6ga43Y1fT5l3/6AbmB6XCDrky3cs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dRHoNqPtJsHRMh/H/QUqREVOeFI4Lz4jE6WMW8/NoPvgWEQVXC93sCp6VWaatglJ1
 f0fLFX41ivuSOgBoH23Y/mF2n2dinxzUWP94GyuWSZkDcT9F8JId/migC+kyb0t6oA
 5flC3NKnCGxsR0SUzR/3nuw4ASgoBPlLAGCrti173fnCeLpcK4vYRtJ17CLckZ2QJ5
 6dxOT5I5+KpfQM/w/sSrwJ3wtPp0n20hRLBv6LsDEtgJApnfzNzTQuS6z+/fNYZIZC
 eCztg3lj+sRzEWtBRZ9Wx5vbFCPAYN7ZIpRO8Q7ATC2I/fkcAwj4sN7MTE3tY11Pnh
 Qyn9gh6g9p4Rg==
Message-ID: <sashiko-outbox-277168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
To: "Richard Cheng" <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
 jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org, karol.wachowski@linux.intel.com,
 andrzej.kacprowski@linux.intel.com, ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org,
 jeff.hugo@oss.qualcomm.com
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
 linux-pci@vger.kernel.org, linux-cxl@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-crypto@vger.kernel.org,
 qat-linux@intel.com, dmaengine@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
 newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com,
 vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:35 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: Spurious pci_warn() in pci_restore_state() for disconnected
  devices
--

commit eb6181175f4663e78ed58298aacdb51192284a93
Author: Richard Cheng <icheng@nvidia.com>

PCI: Report inaccessible devices during state restoration

This commit changes pci_restore_state() to check whether config space is
accessible before and after restoring state, returning -EIO if either
check fails.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba81443..ef274cd4e48c5 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -1880,9 +1880,19 @@ static void pci_restore_config_space(struct pci_de=
v *pdev)
>  /**
>   * pci_restore_state - Restore the saved state of a PCI device
>   * @dev: PCI device that we're dealing with
> + *
> + * Return: -EIO if config space appears inaccessible before or after
> + * restoration, or 0 otherwise.
>   */
> -void pci_restore_state(struct pci_dev *dev)
> +int pci_restore_state(struct pci_dev *dev)
>  {
> +	int ret =3D 0;
> +
> +	if (!pci_dev_config_accessible(dev, "restore state")) {
> +		ret =3D -EIO;
> +		goto out;
> +	}

[Severity: Low]
Will this log spurious pci_warn() messages for devices that are already
known to be disconnected?

During surprise removal, pciehp_unconfigure_device() marks downstream
devices disconnected.  Unbinding a runtime-suspended device calls
pci_pm_default_resume_early() via pm_runtime_get_sync(), which invokes
pci_restore_state() even after pci_power_up() returns -EIO.

Since pci_read_config_dword() synthesizes ~0 for disconnected devices,
pci_dev_config_accessible() logs a warning on every expected unplug,
regressing commit 299fad413367 ("PCI/PM: Skip resuming to D0 if device
is disconnected").

Checking pci_dev_is_disconnected(dev) before pci_dev_config_accessible()
would return -EIO silently for already-disconnected devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D1
