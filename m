Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EFA606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/3Y4E8A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4E5F10EF07;
	Thu, 17 Dec 2026 00:59:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F107B10EF07
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:59:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE9BE4463C;
 Thu, 17 Dec 2026 00:59:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F7161F00936;
 Thu, 17 Dec 2026 00:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797469180;
 bh=XHgnKDuFf4iraGpmRKTrgwS5clreIXkhrbhs0L0hr6c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=B/3Y4E8Ab3vB2vtp4Gq97U69TX2jJfxQcVDNetXcl/wLGziEV3svuvr2Lw8m7/wsE
 aJmNRsJG+9olsmj7wkZvJmstU3bPO8OvLGk4KlywiYGeIe1lA6wO7v4VtPobrgvNx8
 gDw/9tX3oDGBdY1zDKYqkNZ837uwg9g6ctupOrreueW8pgtI1WA4cpBBIJif8jR3Cl
 LWo23doyyaSngjI5hGu3Eb5bBymdtGvGx4PD3vvsu9YhHsULU2Rsf11fsIHHdUCm0P
 9FAWGTtJ5pWgfCeqDa0PerbrVYeeSjsdzGbBpsq8Nz6/3LmdkHje5IhJwi/HOPQgFE
 h0pEbPX0o8lUw==
Message-ID: <sashiko-outbox-274295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/13] accel: rocket: Keep GEM buffer pages below 4
 GiB on 32-bit NPU SoCs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001735.3242899-12-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-12-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:59:40 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] accel/rocket: UAF from refcount-bypassing free in
  rocket_ioctl_create_bo()
- [Medium] accel/rocket: unconditional -ENOMEM on <=3D4 GiB systems
  without DMA zones
- [Medium] accel/rocket: devm_mutex_init() destroys
  reset_lock/sched_lock on unbind
- [Medium] accel/rocket: partial core unbind in rocket_remove() breaks
  num_cores loops
- [Medium] accel/rocket: rocket_probe() publishes num_cores before core
  lock init
- [Medium] accel/rocket: rocket_postclose() detaches VM without
  rdev->reset_lock
- [Medium] accel/rocket: missing reset_lock in rocket_ioctl_create_bo()
  err_unmap
--

commit 89c5b18229d5c3a4d02b79c1030c2d94f6bd9f9c
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs

This commit constrains GEM shmem allocations to low memory on 32-bit NPU
SoCs and switches rdev->cores from devm to drmm allocation so it stays
valid while any DRM fd is open.

> Read dma_bits from the soc_data cached in the DRM device rather than
> through the cores array.  The cores array is now drmm-allocated, so it
> stays valid for as long as the DRM device (i.e. while any fd is open),
> which also makes the reset-pending check in create_bo and the
> postclose detach loop safe against unbind.

[Severity: Medium]
Does partial core unbind still break the rdev->num_cores loops in
rocket_ioctl_create_bo() and rocket_postclose()?

rocket_remove() tears down rdev->cores[core] and decrements
rdev->num_cores without holding any lock or compacting rdev->cores[].
On a multi-core SoC such as RK3588, unbinding core 0 leaves
rdev->num_cores at 2 while cores[0] is torn down and cores[2] is still
active.

Both 0..rdev->num_cores loops then race with the unlocked decrement,
inspect torn-down cores[0], and skip live cores[2].  That lets
rocket_ioctl_create_bo() map into the IOMMU during a reset on cores[2]
and leaves rocket_postclose() failing to detach the closing fd's VM from
cores[2].

[Severity: Medium]
Can rocket_postclose() detach a VM while rocket_core_reset() is asserting
the AHB/AXI reset lines?

rocket_reset() clears core->in_flight_job before acquiring
rdev->reset_lock and calling rocket_core_reset(), and only takes
core->vm_lock afterwards to detach the VM (rocket_core_fini() likewise
calls rocket_core_reset() under rdev->reset_lock alone):

CPU0                              CPU1
rocket_reset()
  core->in_flight_job =3D NULL
  lock(&rdev->reset_lock)
  rocket_core_reset(core)
                                  rocket_postclose()
                                    lock(&core->vm_lock)
                                    lock(&core->job_lock)
                                    /* in_flight_job =3D=3D NULL */
                                    rocket_core_detach_vm(core)
                                      iommu_detach_group(...)  <-- races

Issuing iommu_detach_group() MMIO while the reset lines are asserted can
lose IOMMU writes or wedge the core.  Taking rdev->reset_lock outside
core->vm_lock in rocket_postclose() would serialize the detach against
core resets.

> diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/=
rocket_device.c
> index 82e796ea398f2..1c7beef4332b5 100644
> --- a/drivers/accel/rocket/rocket_device.c
> +++ b/drivers/accel/rocket/rocket_device.c

[ ... ]

> @@ -28,7 +29,7 @@ struct rocket_device *rocket_device_init(struct platfor=
m_device *pdev,
>  	rdev->soc_data =3D soc_data;
>  	rdev->max_cores =3D soc_data->num_cores;
> =20
> -	rdev->cores =3D devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_core=
s);
> +	rdev->cores =3D drmm_kzalloc(ddev, array_size(soc_data->num_cores, size=
of(*rdev->cores)), GFP_KERNEL);
>  	if (!rdev->cores)
>  		return ERR_PTR(-ENOMEM);

[Severity: Medium]
Should rdev->sched_lock and rdev->reset_lock also move from
devm_mutex_init() to drmm_mutex_init()?

When the last core is unbound while an accel fd is still open,
rocket_remove() calls devres_release_group(), which runs mutex_destroy()
on both locks even though rdev and rdev->cores stay alive until final
drm_dev_put().  rocket_device_fini() also calls drm_dev_unregister()
rather than drm_dev_unplug(), so ioctls keep entering
rocket_ioctl_create_bo().

Any subsequent rocket_gem_bo_free() on fd close or
rocket_ioctl_create_bo() then locks a destroyed mutex, triggering
DEBUG_LOCKS_WARN_ON splats under CONFIG_DEBUG_MUTEXES.  Using
drmm_mutex_init() and pairing teardown with drm_dev_unplug() and
drm_dev_enter() would keep the locks valid for the DRM device lifetime.

[Severity: Medium]
Can rocket_postclose() lock an uninitialized core->vm_lock while a
secondary core is probing?

On RK3588, core 0 calls drm_dev_register() before cores 1 and 2 probe,
and rocket_probe() increments rdev->num_cores before rocket_core_init()
initializes the new core's locks and scheduler:

CPU0                          CPU1
rocket_probe()
  rdev->num_cores++
                              rocket_postclose()
                                for (i =3D 0; i < rdev->num_cores; i++)
                                  lock(&core->vm_lock)  <-- uninitialized
  rocket_core_init()
    rocket_job_init()
      mutex_init(&core->vm_lock)

Because rdev->cores is zero-allocated by drmm_kzalloc(), CPU1 sees a
zeroed struct mutex (and rocket_job_open() can similarly observe an
uninitialized core->sched), triggering lockdep or wait_list corruption.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 5443e4c167058..edd3c83baec11 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -78,6 +80,36 @@ int rocket_ioctl_create_bo(struct drm_device *dev, voi=
d *data, struct drm_file *
>  	if (IS_ERR(shmem_obj))
>  		return PTR_ERR(shmem_obj);
> =20
> +	/*
> +	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <=3D 32), the
> +	 * physical pages backing a GEM buffer must stay below 4 GiB:
> +	 * the NPU fetches them through the IOMMU and truncates addresses
> +	 * above 4 GiB.  Constrain the shmem allocation before the pages
> +	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
> +	 * soc_data cached in the DRM device (refcounted, alive while any
> +	 * fd is open).  The cores array is drmm-allocated for the same reason,
> +	 * so the reset-pending check below is also safe against unbind.

[Severity: Medium]
Does the err_unmap path in rocket_ioctl_create_bo() need to hold
rdev->reset_lock around iommu_unmap()?

Both the forward iommu_map_sgtable() call and rocket_gem_bo_free() hold
rdev->reset_lock, but if drm_gem_handle_create() fails, err_unmap calls
iommu_unmap() without it.  rk_iommu_unmap() -> rk_iommu_zap_iova() can
then issue IOMMU TLB zap MMIO while rocket_reset() or rocket_core_fini()
asserts the AHB/AXI reset lines.

[ ... ]

> +	if (to_rocket_device(dev)->soc_data->dma_bits <=3D 32) {
> +		struct address_space *mapping =3D shmem_obj->base.filp->f_mapping;
> +		gfp_t mask =3D mapping_gfp_mask(mapping);
> +
> +		if (IS_ENABLED(CONFIG_ZONE_DMA32))
> +			mask =3D (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DM=
A32;
> +		else if (IS_ENABLED(CONFIG_ZONE_DMA))
> +			mask =3D (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DM=
A;
> +		else {
> +			drm_gem_shmem_object_free(&shmem_obj->base);
> +			return -ENOMEM;
> +		}

[Severity: High]
Can this direct drm_gem_shmem_object_free() call cause a use-after-free
against a concurrent mmap()?

drm_gem_shmem_create() -> __drm_gem_shmem_init() already publishes
obj->vma_node in dev->vma_offset_manager before returning.  Because
drm_gem_shmem_object_free() frees shmem_obj without going through
obj->refcount, an unprivileged user racing mmap() against
DRM_IOCTL_ROCKET_CREATE_BO can hold a live kref on freed memory:

CPU0                          CPU1
rocket_ioctl_create_bo()
  drm_gem_shmem_create()
    ...mmap_offset()
                              drm_gem_mmap()
                                drm_gem_object_lookup_at_offset()
                                  kref_get_unless_zero(&obj->refcount)
                                  drm_vma_offset_unlock_lookup(...)
  drm_gem_shmem_object_free()
    kfree(shmem_obj)
                                  drm_vma_node_is_allowed(...)
                                    read_lock(&node->vm_lock)
                                      <-- use-after-free

The existing err label in rocket_ioctl_create_bo() has the same
refcount-bypassing drm_gem_shmem_object_free() call on all default
configurations.  Checking low-memory zone availability before
drm_gem_shmem_create() and releasing via drm_gem_object_put() on error
paths (with rocket_gem_bo_free() tolerating partially initialized
objects) avoids the use-after-free.

> +
> +		mapping_set_gfp_mask(mapping, mask);
> +	}

[Severity: Medium]
Does checking only soc_data->dma_bits <=3D 32 break BO creation on 32-bit
NPU boards with 4 GiB or less of RAM when DMA zones are disabled?

Under CONFIG_EXPERT on arm64, both CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32
can be disabled.  On an RK3568 board whose entire RAM is already below
4 GiB, ZONE_NORMAL satisfies the 32-bit DMA limit, yet this branch
rejects every DRM_IOCTL_ROCKET_CREATE_BO call with -ENOMEM (and
unnecessarily restricts allocations to ZONE_DMA when only
CONFIG_ZONE_DMA is enabled).

Gating this restriction on dma_addressing_limited(dev->dev) (as etnaviv
does) would skip it whenever all system RAM already fits within the
device's DMA mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001735.3242=
899-1-midgy971@gmail.com?part=3D11
