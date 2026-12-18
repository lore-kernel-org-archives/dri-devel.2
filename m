Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA94606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGfkDgLc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7E5C11351E;
	Fri, 18 Dec 2026 09:27:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CD5911351C;
 Fri, 18 Dec 2026 09:27:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E57886241F;
 Fri, 18 Dec 2026 09:27:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7251F000D9;
 Fri, 18 Dec 2026 09:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586063;
 bh=4AdODIvjPrQzlSLZIkbA6c/nWTSjDbclt1dNPmS5IbY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QGfkDgLcxGgGQ0xcl4gI5yNA6Y5xtDLJ8BD/ZcoGfiqa1jLEtpxQDvmh2b7u8oAzp
 N3Zs3EE+3+pDxQz/EF3DJjB1dJS2hxd+roHUf0Px/JFLFQIk8bjV0wFmWG9SluNHxN
 IdQYqtdCoc5RKcS/LIVDae3lgRu0ERqwcL2H6Y/aQgmmTgZLSWZBay1DAJyFO+AYd1
 Mrh37ELmlXo5PD8iZpJ+n200YIk8JzLsAtFbroiW3t/AABbon8DUr17O5ULEY9JmCG
 z5FOWj/coaDGmidneF1/lKepHh1TubgJBztcnvD/z5lRgc4k9PA22nxPH+EoyVvwDj
 ZwLJLLqQZ/7Cg==
Message-ID: <sashiko-outbox-277174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] accel/qaic: Skip MHI restart on PCI state
 restoration failure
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
In-Reply-To: <20261217091617.24097-8-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-8-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:41 +0000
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
- [Medium] accel/qaic: early return in qaic_pm_resume() unbalances
  pcim_enable_device()
--

commit a91b31748a238c50b63a8b76b0701c6c8ba9693d
Author: Richard Cheng <icheng@nvidia.com>

accel/qaic: Skip MHI restart on PCI state restoration failure

This commit skips restarting MHI in qaic_pci_reset_done() when PCI state
restoration fails, and returns early from qaic_pm_resume() if
pci_restore_state() fails.

> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 52ac1b906171c..383f2b1d2eb31 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c

[ ... ]

> @@ -754,18 +755,20 @@ static int qaic_pm_suspend(struct device *dev)
>  static int qaic_pm_resume(struct device *dev)
>  {
>  	struct qaic_device *qdev =3D pci_get_drvdata(to_pci_dev(dev));
> -	int ret, restore_status;
> +	int ret;
> =20
>  	dev_dbg(dev, "Resuming..\n");
>  	pci_set_power_state(qdev->pdev, PCI_D0);
> -	restore_status =3D pci_restore_state(qdev->pdev);
> +	ret =3D pci_restore_state(qdev->pdev);
> +	if (ret)
> +		return ret;
>  	ret =3D pci_enable_device(qdev->pdev);

[Severity: Medium]
Does this early return leave pdev->enable_cnt unbalanced?

init_pci() enables the device with pcim_enable_device() without pinning it,
and qaic_pm_suspend() calls pci_disable_device(), dropping pdev->enable_cnt
to 0.  Returning early here skips pci_enable_device() while the driver stays
bound.

When the device is later unbound or removed, devres runs
pcim_disable_device(), which calls pci_disable_device() unconditionally,
triggering the "disabling already-disabled device" warning and underflowing
enable_cnt to -1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D7
