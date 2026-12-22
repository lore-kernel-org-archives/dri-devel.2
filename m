Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C8D606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7jOUuzo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57D7710FA93;
	Tue, 22 Dec 2026 12:54:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D24010FA93
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:54:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 36F176121A;
 Tue, 22 Dec 2026 12:54:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0EA1F000D9;
 Tue, 22 Dec 2026 12:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797944073;
 bh=vHtV72K5AIduUEtAOu0gZXkdaXzRLPMCzq+PnAd4mrc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=f7jOUuzoB6Z3zuSI+0MxZB8myVhbAJ9YXD/pIkswYdJ+T+JT8uBKUu1UcdzWELjid
 VJZyoo8BWxQCKLlG9PophkmZew9KsSmVjBwYK/yubADGvKDludg2Dkv0GsjUlYoP/f
 oewYMzQnOkK1z6oLSCcC3f3Z370M8vtL2+6wFgKRp7qzAthEskylmtioXRahl3AWUq
 Ct1P0n4L3HOr/j8galoB6DVaMNTCm+PQfYWluSl/Gq59Jlr8YvvfxDxmuwMhHNnUJP
 +iM8S2ZOj0U8RS4KETg74sVxiTaF7vl5QNsLJF2WdfOvtp9k2hkyzFdCr8z9S1v6Tx
 AbiLnCl7dYj3A==
Message-ID: <sashiko-outbox-284318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/09] accel: rocket: Keep GEM buffer pages below 4
 GiB on 32-bit NPU SoCs
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222123341.89205-8-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
 <20261222123341.89205-8-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:54:33 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] accel/rocket: totalram_pages() check misses RAM above 4 GiB
  in create_bo
- [High] accel/rocket: delayed num_cores++ in rocket_probe() races
  rocket_job_open()
- [Low] accel/rocket: commit log contradicts parent diff and omits
  rocket_drv.c
- [Low] accel/rocket: inspect private bo->mm.mm instead of
  drm_mm_node_allocated()
--

commit 24b9f3e5e362fb2c74e27ff5a892a5e1f4e5f6aa
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
>
> On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
> are truncated when the NPU fetches a buffer through the IOMMU, which
> surfaces as DMA read errors and a wedged CNA on boards with more than
> 4 GiB of RAM. Constrain the shmem page allocation to low memory when
> the SoC's dma_bits is 32.
>
> Read dma_bits from the soc_data cached in the DRM device rather than
> through the cores array.  The cores array is now drmm-allocated, so it
> stays valid for as long as the DRM device (i.e. while any fd is open),
> which also makes the reset-pending check in create_bo and the
> postclose detach loop safe against unbind.
>
> Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages can
> land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when faulting
> them in; fall back to GFP_DMA when only ZONE_DMA exists, and fail with
> -ENOMEM when the kernel has no low-memory zone at all.
>
> Fixes (v11, Sidong Yang review): the create_bo error path put the VM and
> NULLed bo->vm before drm_gem_object_put(), whose release path
> (rocket_gem_bo_free) then dereferenced the NULL vm (oops, and the task di=
ed
> with reset_lock held).  All error labels now funnel to a single err path
> that
> only calls drm_gem_object_put(); rocket_gem_bo_free() skips the unmap when
> the
> map never happened (bo->size is set only after a successful map) and the
> drm_mm removal when the node was never inserted.  Also fixes the hunk
> header
> off-by-one (wrapped drmm_kzalloc line) that made the patch corrupt for git
> am.
>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
Does this commit message match the actual diff?

The change to rocket_probe() in drivers/accel/rocket/rocket_drv.c is not
mentioned anywhere in the commit message.  Also, the "Fixes (v11, ...)"
paragraph contradicts the parent commit: the parent err path called
drm_gem_shmem_object_free(), which calls drm_gem_shmem_free() directly and
never invoked rocket_gem_bo_free().

Patch-revision notes and git-am fixes (including the wrapped drmm_kzalloc
line from an earlier patch in the series) belong below the --- separator
rather than in the permanent commit log.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 02aafe3c4846c..acfb3eec795a6 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -247,20 +247,24 @@ static int rocket_probe(struct platform_device *pde=
v)
>  	rdev->cores[core].index =3D index;
>  	rdev->cores[core].soc_data =3D soc_data;
> =20
> -	rdev->num_cores++;
> -
> +	/*
> +	 * Publish num_cores only once the core (and its locks) is fully
> +	 * initialized, so the create_bo/postclose loops never see a
> +	 * half-initialized core.
> +	 */
>  	ret =3D rocket_core_init(&rdev->cores[core]);
>  	if (ret) {
> -		rdev->num_cores--;
> -
>  		if (rdev->num_cores =3D=3D 0) {
>  			rocket_device_fini(rdev);
>  			rdev =3D NULL;
>  			devres_release_group(&drm_dev->dev, rdev_group);
>  		}
> +		return ret;
>  	}
> =20
> -	return ret;
> +	rdev->num_cores++;
> +
> +	return 0;
>  }

[Severity: High]
Can deferring rdev->num_cores++ until after rocket_core_init() race with
concurrent opens in rocket_job_open()?

On first core probe, rocket_device_init() calls drm_dev_register() before
rocket_core_init() runs, so userspace or udev can open the device while
rdev->num_cores is still 0.  rocket_job_open() reads rdev->num_cores three
times without locking:

CPU0                              CPU1
rocket_probe()
  rocket_device_init()
    drm_dev_register()
  rocket_core_init()
                                  rocket_open() -> rocket_job_open()
                                    kmalloc_objs(..., rdev->num_cores)
                                      /* reads 0 -> ZERO_SIZE_PTR */
  rdev->num_cores++
                                    scheds[0] =3D &rdev->cores[0].sched
                                      <-- fault on ZERO_SIZE_PTR

If rdev->num_cores stays 0, drm_sched_entity_init() fails the open with
-EINVAL.  On multi-core SoCs (N -> N+1), the unsynchronized re-reads can
cause a slab out-of-bounds write to scheds[N] or pass an uninitialized
entry, and without acquire/release ordering on arm64, rocket_job_open()
can observe the incremented count before drm_sched_init() stores are
visible.

Also, the new comment is inaccurate: both rocket_ioctl_create_bo() and
rocket_postclose() iterate up to rdev->max_cores, not rdev->num_cores.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 995807250a54e..33142687cb18a 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> -	mutex_lock(&vm->lock);
> -	drm_mm_remove_node(&bo->mm);
> -	mutex_unlock(&vm->lock);
> +		if (bo->mm.mm) {
> +			mutex_lock(&vm->lock);
> +			drm_mm_remove_node(&bo->mm);
> +			mutex_unlock(&vm->lock);
> +		}

[Severity: Low]
Should this check drm_mm_node_allocated(&bo->mm) instead of bo->mm.mm?

struct drm_mm_node::mm is a private field, and drm_mm_remove_node() clears
DRM_MM_NODE_ALLOCATED_BIT without clearing node->mm.  Using
drm_mm_node_allocated() follows the drm_mm API contract and matches the
DRM_MM_BUG_ON() check inside drm_mm_remove_node().

[ ... ]

> @@ -91,12 +109,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, v=
oid *data, struct drm_file *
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
> +	 * Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages
> +	 * can land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when
> +	 * faulting them in; fall back to GFP_DMA when only ZONE_DMA exists,
> +	 * and fail with -ENOMEM when there is no low-memory zone at all.
> +	 */
> +	if (rdev->soc_data->dma_bits <=3D 32 &&
> +	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {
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
> +			/* No low-memory zone, but RAM can exceed 4 GiB. */
> +			drm_gem_object_put(&shmem_obj->base);
> +			return -ENOMEM;
> +		}
> +
> +		mapping_set_gfp_mask(mapping, mask);
> +	}

[Severity: Critical]
Can this totalram_pages() check miss physical RAM above 4 GiB on 4 GiB
RK3568 boards?

totalram_pages() counts usable managed RAM pages, not the highest physical
address.  On RK3568, PCIe and SoC MMIO windows below 4 GiB (starting at
0xf0000000 in rk3568.dtsi) push part of a 4 GiB DRAM configuration above
0x100000000 while totalram_pages() stays below 1ULL << (32 - PAGE_SHIFT).

The condition then evaluates to false, leaving the shmem mapping in
ZONE_NORMAL.  iommu_map_sgtable() maps the resulting >4 GiB sg_phys()
addresses directly into the 40-bit rk3568-iommu v2 PTEs, and the 32-bit
NPU AXI master truncates them to their lower 32 bits.

Any unprivileged user with access to /dev/accel/accel* can then trigger
aliased NPU DMA reads and writes into low physical memory (kernel memory
or other users' pages), causing memory corruption or data disclosure.
Additionally, drm_gem_shmem_get_pages_sgt() bounces those pages through
SWIOTLB on the 32-bit device, so subsequent DMA syncs operate on the
bounce buffers rather than the pages mapped into the IOMMU.

Checking max_pfn or dma_addressing_limited(dev->dev) instead of
totalram_pages() would catch DRAM extending above 4 GiB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123341.8920=
5-1-midgy971@gmail.com?part=3D7
