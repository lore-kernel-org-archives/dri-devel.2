Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F52606A32D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSAfRGsi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 382DC10FDC5;
	Tue, 15 Dec 2026 11:05:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BADA810FDAD
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:05:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84AED45371;
 Tue, 15 Dec 2026 11:05:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD031F0156C;
 Tue, 15 Dec 2026 11:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332713;
 bh=b40tq4Rd4Hc3owg4EpcIxHVWwKUwiCH/IajP7INv0tI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XSAfRGsiCufDPmIwul1//tbvKpAZDdtiHCHAH0VKn54+c526XGKB/m6k0gDVc7+uM
 lW37eRzqGtdxkiItaYIe+Rs7/2YNh5/6EMiCPnmBVTw0vOPTI16JXefed7K0lpd0Nq
 GqZXiB1woT1T26QI/BZ5RMkcZ+Fvz6hj2n619jnW3FJnMiIVK0l03WZjvPDMJBTHp8
 5qw8D3fyOA6B4697ua9NWfTVKLVrOCitDUKeMSgEvH/1bK73NODZimr8+/l+ob7C3u
 azlA0Vto5kzkLfJsVYx8+BMeEOWoEp9kMLI4/xrkBE8zMy6CZLOqiudOaieOrbm5S0
 Xqy/fKRytHlRg==
Message-ID: <sashiko-outbox-270453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/15] accel: rocket: Keep GEM buffer pages below 4 GiB
 on 32-bit NPU SoCs
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-14-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-14-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:05:12 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] accel/rocket: UAF of devm rdev->cores in
  rocket_ioctl_create_bo() on unbind
- [Medium] accel/rocket: NULL deref of cores[0].soc_data in
  rocket_ioctl_create_bo()
- [Medium] accel/rocket: GFP_DMA32 falls back to ZONE_NORMAL when
  ZONE_DMA32 disabled
--

commit b35436c401606be0d854cc430b440a983654621e
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs

This commit restricts GEM shmem page allocations to GFP_DMA32 in
rocket_ioctl_create_bo() when the SoC's dma_bits is at most 32, keeping
backing pages below 4 GiB for 32-bit NPU AXI masters such as RK3568.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 8f802df3e0f14..3a81ebf09765c 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -72,6 +74,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, voi=
d *data, struct drm_file *
>  	if (IS_ERR(shmem_obj))
>  		return PTR_ERR(shmem_obj);
> =20
> +	/*
> +	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <=3D 32), the
> +	 * physical pages backing a GEM buffer must stay below 4 GiB:
> +	 * the NPU fetches them through the IOMMU and truncates addresses
> +	 * above 4 GiB.  Constrain the shmem allocation before the pages
> +	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.
> +	 */
> +	if (to_rocket_device(dev)->cores[0].soc_data->dma_bits <=3D 32) {

[Severity: Medium]
Can cores[0].soc_data be NULL here during initial probe?

rocket_device_init() allocates a zeroed rdev->cores array and calls
drm_dev_register() before rocket_core_init() assigns cores[0].soc_data.
rocket_probe() also sets cores[0].dev and increments rdev->num_cores
before calling rocket_core_init().

In that window, rocket_open() can succeed (drm_sched_entity_init() only
warns and still returns 0 when the scheduler is uninitialized) and a
subsequent DRM_IOCTL_ROCKET_CREATE_BO dereferences NULL:

CPU0                                 CPU1
rocket_probe()
  rocket_device_init()
    rdev->cores =3D devm_kzalloc_objs(...)
    drm_dev_register()
  rdev->cores[0].dev =3D &pdev->dev
  rdev->num_cores++
                                     rocket_open() -> returns 0
                                     rocket_ioctl_create_bo()
                                       cores[0].soc_data->dma_bits
                                         <-- NULL pointer dereference
  rocket_core_init()
    core->soc_data =3D ...

Storing soc_data or dma_bits directly on struct rocket_device in
rocket_device_init() before drm_dev_register() would avoid this race.

[Severity: High]
Can rdev->cores[0] be a use-after-free if the driver is unbound while an
fd is still open?

rdev stays alive via drm_device refcounting while any drm_file is open,
but rdev->cores is devm-allocated and freed by devres_release_group() in
rocket_remove() when the last core is removed.

Because rocket_device_fini() calls drm_dev_unregister() instead of
drm_dev_unplug(), drm_ioctl() keeps allowing DRM_IOCTL_ROCKET_CREATE_BO
on existing open fds, causing a use-after-free read of rdev->cores[0].

Storing soc_data or dma_bits in struct rocket_device would tie its
lifetime to drm_device refcounting.

> +		struct address_space *mapping =3D shmem_obj->base.filp->f_mapping;
> +
> +		mapping_set_gfp_mask(mapping,
> +			(mapping_gfp_mask(mapping) &
> +			 ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32);
> +	}

[Severity: Medium]
Does GFP_DMA32 still keep pages below 4 GiB when CONFIG_ZONE_DMA32 is
disabled?

DRM_ACCEL_ROCKET does not depend on ZONE_DMA32, and arm64 allows
disabling CONFIG_ZONE_DMA32 under CONFIG_EXPERT.  Without
CONFIG_ZONE_DMA32, OPT_ZONE_DMA32 resolves to ZONE_NORMAL, so
shmem_read_folio_gfp() can return pages above 4 GiB.

drm_gem_get_pages() then hits BUG_ON(mapping_gfp_constraint(mapping,
__GFP_DMA32) && (folio_pfn(folio) >=3D 0x00100000UL)) and panics on 4 KiB
pages, while 16 KiB or 64 KiB pages above 4 GiB bypass the check and get
truncated by the 32-bit NPU AXI master.

Should DRM_ACCEL_ROCKET depend on ZONE_DMA32, or fall back to GFP_DMA
when CONFIG_ZONE_DMA32 is disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D13
