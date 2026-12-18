Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD05606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pp7k40C8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DC89113511;
	Fri, 18 Dec 2026 09:27:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D013E10EB58;
 Fri, 18 Dec 2026 09:27:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F300456BD;
 Fri, 18 Dec 2026 09:27:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8B4E1F000D9;
 Fri, 18 Dec 2026 09:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586059;
 bh=ySvoMby2CP4l9hklFTHPMyrFkKjxlMy0gsROkH8o7Wk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Pp7k40C8N91lxp0SoCF+vAQtJSCOJkVnZbmDPQsDncgU3Pf1C77i/4FpEw7Ueea+r
 9J6qeZTlCE53QSqh2ZAOKEjOQo8ZiaP2XxOXsGlap4UJ1/ly87QEnM8P9VrMZjTmRh
 nY9AUcXZpVvL5RJ7frQg61ixvQkCc4nPhm+4vrghaoABq/FMQmDby+7CCVrYVQMZ+L
 9hPxtSWCLC86lRRf6bgA0z3h0EW2tv+LUsmBVFXz9DfUl5YwoHBzTJniPsfHAUw2iw
 rwDzwrPXtjj09jUP2calyZh7UKSlzKSyWDVE0KN5/xLtqefGkGG5MWaAfkgjwG7OHJ
 LsjTfh4eihUzg==
Message-ID: <sashiko-outbox-277171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] cxl/pci: Skip HDM decoder checks on PCI state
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
In-Reply-To: <20261217091617.24097-5-icheng@nvidia.com>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-5-icheng@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:27:37 +0000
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
- [Medium] cxl/pci: cxl_reset_done() skips decoder cleanup and warnings
  on restore error
--

commit 031fd131848e18dfd074c654bc336bb6917761da
Author: Richard Cheng <icheng@nvidia.com>

cxl/pci: Skip HDM decoder checks on PCI state restoration failure

This commit returns early from cxl_reset_done() when PCI state
restoration fails, avoiding MMIO reads of HDM decoder registers on an
inaccessible device.

> diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
> index 8911bfde207ad..376bd8f96745b 100644
> --- a/drivers/cxl/pci.c
> +++ b/drivers/cxl/pci.c
> @@ -1107,6 +1107,9 @@ static void cxl_reset_done(struct pci_dev *pdev, in=
t restore_status)
>  	struct cxl_memdev *cxlmd =3D cxlds->cxlmd;
>  	struct device *dev =3D &pdev->dev;
> =20
> +	if (restore_status)
> +		return;
> +
>  	/*
>  	 * FLR does not expect to touch the HDM decoders and related
>  	 * registers.  SBR, however, will wipe all device configurations.

[Severity: Medium]
Does returning early here leave CXL_DECODER_F_ENABLE and
CXL_DECODER_F_LOCK stale on active endpoint decoders?

When restore_status is non-zero, cxl_endpoint_decoder_clear_reset_flags()
is skipped.  Later region teardown via cxl_region_decode_reset() ->
cxl_decoder_reset() then still issues readl() and writel() MMIO accesses
to the inaccessible HDM registers for any unlocked enabled decoder.

The early return also skips the dev_crit() warnings and
add_taint(TAINT_USER, LOCKDEP_STILL_OK) when active memory regions are
lost, as well as the software-only DVSEC warning in
__cxl_endpoint_decoder_reset_detected() which performs no MMIO.

Could cxl_reset_done() still inspect software decoder state under
guard(device)(&cxlmd->dev) and clear the reset flags, warn, and taint
when restore_status is non-zero, skipping only the HDM register reads?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217091617.2409=
7-1-icheng@nvidia.com?part=3D4
