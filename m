Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C67606A334
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nlp+ROsa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D5861126F9;
	Wed, 16 Dec 2026 10:22:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57379112702
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:21:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 75BAA601EF;
 Wed, 16 Dec 2026 10:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07F71F00936;
 Wed, 16 Dec 2026 10:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416518;
 bh=6vAdC/vIQrJUidgKOS1OPCQBkmtTAzFtY8ODQEgnKtk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Nlp+ROsal+H0dozAxav2zKBsvDQUdTpt5v10DUEKucX4+ICmh7KmO5/dDTWSCfPpq
 odqcVIqEf9o1KDHbVWl+BktC29J+vfHE91Y0VZHcMUlPodm2X5Uxo4JJkyFWxxBpnt
 5udGo2Q87s/tbd3xOrxlAiyVdcCPWfU95gclmPG+JnBXGjsixUFgRAcFO2LBZU8OOt
 NgXIWQEBSuLmhYuPSLjTLBlu1QoQ3y6YO0w7TfIRTfWhguuJO8SozvpZz4SjX9k+kV
 62q/LxB+EVG7fdOXkMO1MpHVReVIBRvq6S6m34+4Txd+e9/l9xjvwlyGClVnlukt5c
 7Eo3/7OBOjAGg==
Message-ID: <sashiko-outbox-272737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/13] accel: rocket: Keep GEM buffer pages below 4 GiB
 on 32-bit NPU SoCs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-12-midgy971@gmail.com>
References: <20261216095343.2504526-12-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:21:57 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] accel/rocket: drm_gem_shmem_object_free() bypasses kref, racing
  with mmap
- [Medium] accel/rocket: unconditional -ENOMEM without DMA zones on <=3D 4
  GiB boards
- [Medium] accel/rocket: UAF on devm rdev->cores during unbind in
  create_bo/postclose
- [Medium] accel/rocket: TOCTOU race between reset.pending check and
  iommu_map_sgtable()
- [Low] accel/rocket: commit log and comment misattribute GFP_DMA32
  BUG_ON
--

commit f78cc466de883b2b8c83a7343b7556f66702f7fc
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs

This commit restricts shmem backing pages for rocket GEM buffers to low
memory on SoCs whose NPU AXI master has 32-bit DMA addressing, falling back
from GFP_DMA32 to GFP_DMA and returning -ENOMEM if neither zone is enabled.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 7ce991771fc2e..09361f17d9ab9 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -74,6 +76,35 @@ int rocket_ioctl_create_bo(struct drm_device *dev, voi=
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
> +	 * fd is open) rather than the devm-allocated cores array, which is
> +	 * freed on unbind.  GFP_DMA32 requires CONFIG_ZONE_DMA32 (the
> +	 * allocator BUG_ONs otherwise): fall back to GFP_DMA when only
> +	 * ZONE_DMA exists, and fail with -ENOMEM when there is no
> +	 * low-memory zone at all.
> +	 */

[Severity: Low]
Is the explanation of GFP_DMA32 without CONFIG_ZONE_DMA32 in this comment
and the commit message accurate?

When CONFIG_ZONE_DMA32 is disabled, include/linux/gfp.h defines
OPT_ZONE_DMA32 as ZONE_NORMAL, so gfp_zone(GFP_DMA32) returns ZONE_NORMAL
without triggering a page-allocator BUG_ON.  Instead, shmem silently
allocates from ZONE_NORMAL (ignoring ZONE_DMA even if enabled) and
drm_gem_get_pages() hits its own BUG_ON on 4 KiB pages when a folio PFN is
at or above 0x100000.

[Severity: Medium]
Does this series still dereference the devm-allocated rdev->cores array
without synchronizing against unbind?

As this comment notes, rdev->cores is freed by devres_release_group() in
rocket_remove() while open fds can still run ioctls and close handlers.
Both the reset.pending loop later in rocket_ioctl_create_bo() (added in
commit "accel: rocket: Reset the NPU before detaching the IOMMU on
timeout") and the attached_vm loop in rocket_postclose() (added in commit
"accel: rocket: Keep the IOMMU domain attached across jobs") read
rdev->cores without drm_dev_enter()/drm_dev_exit() or locking:

CPU0 (create_bo / postclose)         CPU1 (rocket_remove)
for (i =3D 0; i < rdev->num_cores; i++)
                                     rocket_core_fini(&rdev->cores[core])
                                     rdev->num_cores--
                                     rocket_device_fini(rdev)
                                     devres_release_group(..., rdev_group)
                                       kfree(rdev->cores)
  rdev->cores[i].reset.pending
    <-- use-after-free

In addition, on multi-core SoCs (RK3588), rocket_remove() decrements
rdev->num_cores without compacting removed slots, so removing a non-last
core leaves a torn-down slot in 0..rdev->num_cores - 1 while skipping
active higher-index cores.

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
Can calling drm_gem_shmem_object_free() here cause a use-after-free with a
concurrent mmap()?

drm_gem_shmem_create() already published obj->vma_node via
drm_gem_create_mmap_offset().  Another thread calling mmap() on
/dev/accel/accelN with the fake offset can acquire a kref on the object in
drm_gem_object_lookup_at_offset() before drm_gem_shmem_object_free()
unconditionally frees shmem_obj without checking obj->refcount:

CPU0 (create_bo)                     CPU1 (mmap)
drm_gem_shmem_create()
  drm_gem_create_mmap_offset(obj)
                                     drm_gem_object_lookup_at_offset()
                                       kref_get_unless_zero(&obj->refcount)
                                       drm_vma_offset_unlock_lookup(...)
drm_gem_shmem_object_free(obj)
  kfree(shmem_obj)
                                     drm_vma_node_is_allowed(node, ...)
                                       <-- use-after-free
                                     drm_gem_object_put(obj)
                                       <-- use-after-free / double free

The pre-existing err label at the end of rocket_ioctl_create_bo() has the
same direct drm_gem_shmem_object_free() call, which is reachable on default
kernels whenever a later step fails.  Releasing the object with
drm_gem_object_put() (after teaching rocket_gem_bo_free() to handle a NULL
bo->vm), or checking zone availability before creating the GEM object for
this branch, would avoid bypassing the refcount.

[Severity: Medium]
Should this check whether system RAM actually extends above 4 GiB before
failing with -ENOMEM?

On an RK3568 board with 4 GiB or less of RAM and an ARM64 kernel built
under CONFIG_EXPERT with both CONFIG_ZONE_DMA and CONFIG_ZONE_DMA32
disabled, all physical memory is already below 4 GiB in ZONE_NORMAL, yet
every DRM_IOCTL_ROCKET_CREATE_BO call will fail with -ENOMEM.  Since
rocket_device_init() already sets the 32-bit DMA mask on dev->dev via
dma_set_mask_and_coherent(), gating this block on
dma_addressing_limited(dev->dev) would avoid breaking <=3D 4 GiB boards.

> +
> +		mapping_set_gfp_mask(mapping, mask);
> +	}
> +
>  	gem_obj =3D &shmem_obj->base;
>  	rkt_obj =3D to_rocket_bo(gem_obj);

[Severity: Medium]
Later in rocket_ioctl_create_bo(), does the unlocked reset.pending check
added by commit "accel: rocket: Reset the NPU before detaching the IOMMU on
timeout" have a TOCTOU race with rocket_core_reset()?

Nothing serializes the atomic_read(&rdev->cores[i].reset.pending) check
and iommu_map_sgtable() (or iommu_unmap() in rocket_gem_bo_free()) against
rocket_job_timedout():

CPU0 (create_bo)                     CPU1 (rocket_job_timedout)
atomic_read(&core->reset.pending)
  /* reads 0 */
                                     atomic_set(&core->reset.pending, 1)
                                     rocket_reset(core, sched_job)
iommu_map_sgtable(vm->domain, ...)
  rk_iommu_zap_iova_first_last(...)
                                       rocket_core_reset(core)
                                         <-- AHB/AXI reset during MMIO

Because rocket_core_reset() asserts the AHB/AXI reset lines while the
domain is still attached, concurrent IOMMU MMIO zap writes can be lost or
stall the bus.  Serializing IOMMU map/unmap against rocket_core_reset()
with a shared lock (such as an rw_semaphore) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D11
