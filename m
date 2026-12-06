Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC2F606A33F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+bKo+3x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B70210E050;
	Sun,  6 Dec 2026 13:04:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37A0210E050
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 13:04:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1652160238;
 Sun,  6 Dec 2026 13:04:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75BB71F0092B;
 Sun,  6 Dec 2026 13:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796562260;
 bh=nQeIySjTJeiJp3Q9V9yk0XpQGOPBsI8OVHzyYY0qrBg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=G+bKo+3xO3abIpUYA/3/Q4eCE5hm/75xGFqETUvwb2KXoK/Mg+eVGkBBBeqOsqPNN
 VhVTV2A/KdQr/ww+V+hL4FPad36+prncgbam4L59cXhZUJwD3lPeQjQehroXu5TG+w
 PZHeIrIdZDYIFYM2MU8c0RpMclX1f/qvFLep3txs1FV+T3QwXGn3LvUWPUgyvuZ5fP
 /n0Dl7GLglaLmkIMFD+Adepi4ho/jckwIfKXh5P7XDynTAWLw76sbNbeBOYxJ1hFSk
 03ngCm53htNAjdIQtaC9kHq3VX2sNEPrjQ9606Mju7hxg8xUAm+XFLaYIfXVWun4Cj
 gJBsqS7+ROO0A==
Message-ID: <sashiko-outbox-252437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] vfio/pci: Add per-BAR excluded ranges and put
 the MSI-X table on them
To: mhonap@nvidia.com
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-cxl@vger.kernel.org,
 media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261206123843.1727988-9-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-9-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 13:04:20 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio/pci: vfio_pci_core_add_excluded_range() accesses private
  refcount
--

commit b87b2e852f0275eb6075e14599432a2e4d3e5ec1
Author: Manish Honap <mhonap@nvidia.com>

vfio/pci: Add per-BAR excluded ranges and put the MSI-X table on them

This commit adds per-BAR sorted lists of excluded ranges to
struct vfio_pci_core_device and populates them with the MSI-X table
location during vfio_pci_core_init_dev() instead of on each open.

> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci=
_core.c
> index 92887de0c83cb..84d178d72bcf0 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c

[ ... ]

> @@ -2165,6 +2149,117 @@ static void vfio_pci_vga_uninit(struct vfio_pci_c=
ore_device *vdev)
>  					      VGA_RSRC_LEGACY_MEM);
>  }
> =20
> +/**
> + * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from rea=
d and write
> + * @vdev: vfio PCI device
> + * @bar: BAR index, below PCI_STD_NUM_BARS
> + * @start: offset of the range in @bar
> + * @size: length of the range in bytes
> + * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
> + *
> + * Ranges on one BAR do not overlap and lie inside the BAR.
> + *
> + * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY once t=
he
> + * device is registered with vfio, or -ENOMEM.
> + */
> +static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device =
*vdev,
> +					    int bar, u64 start, u64 size,
> +					    u32 flags)
> +{
> +	const u32 valid =3D VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE;
> +	struct vfio_pci_excluded_range *x, *pos;
> +	struct range r, bar_range;
> +	u64 bar_len, end;
> +
> +	if (WARN_ON_ONCE(refcount_read(&vdev->vdev.refcount)))
> +		return -EBUSY;

[Severity: Low]
Should vfio_pci_core_add_excluded_range() avoid reading vdev->vdev.refcount
directly?  In include/linux/vfio.h, refcount is declared under the "Members
below here are private, not for driver use" boundary in struct vfio_device,
and is otherwise only touched by VFIO core in drivers/vfio/vfio_main.c.

Reading device->refcount also does not strictly match the documented
"-EBUSY once the device is registered with vfio" contract: in
vfio_main.c, __vfio_register_dev() adds the device before setting
refcount to 1, and vfio_unregister_group_dev() drops it back to 0.

Tracking registration state on struct vfio_pci_core_device (for example in
vfio_pci_core_register_device()) or exposing a VFIO core helper would avoid
reaching into private struct vfio_device fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206123843.1727=
988-1-mhonap@nvidia.com?part=3D8
