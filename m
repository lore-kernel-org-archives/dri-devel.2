Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AD2606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL3Od7Gp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A12BA10F5E0;
	Mon, 21 Dec 2026 12:33:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF54510F5C2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:33:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D77B260DC3;
 Mon, 21 Dec 2026 12:33:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382D41F000D9;
 Mon, 21 Dec 2026 12:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856420;
 bh=+sQDjSnp2uAL8mGpSRyj1VZmN0ehkdpNFHC2ApN3DUE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QL3Od7GphADhQtPIJEMpKapJgNRAuJ6twNF3++M6WV5Y/ihjXOCC6/3NTRL1f2PwM
 r5ow/3LNSzpEH843wFQSxW11zGR82c6/CHHlT1lkSiIhYQHcMJntIzx/vIuxIccwXJ
 fXXoHYwuQKPPQNvD+4G5tIgwOpYqARtfOBTAS3sw1NDO+8NjEJRhTAKuvTJwBBpyYB
 889SiPqpvNPfIl4vSH1AOova2xvM6bkMxmsGMvN8EJuaFHE92j9ZQGpQrjFMFxNX8r
 s77ix9HqCB9/nXxS/hoR3K6r7m5lGps6FlwBTXGfqAPY7tx8Nfcn1gK5dBzJ/1+jSt
 Gh2geYyUWaOKg==
Message-ID: <sashiko-outbox-281626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221115702.99742-8-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
 <20261221115702.99742-8-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:33:37 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] accel/rocket: totalram_pages() check misses >4 GiB RAM on
  32-bit DMA SoCs
- [High] accel/rocket: struct rocket_core.vm_lock is never initialized
- [High] accel/rocket: delayed num_cores++ misses max_cores loops and
  early open
- [High] accel/rocket: lockless num_cores race in rocket_job_open()
  causes OOB/crash
- [Medium] accel/rocket: unclocked MMIO writes in rocket_core_fini() on
  PM failure
- [Low] accel/rocket: commit message contradicts diff and omits
  rocket_probe()
- [Low] accel/rocket: direct access to private drm_mm_node.mm in
  rocket_gem_bo_free()
--

commit 120cd4e90b08789bc1f46ffb0deb548bdc8d12c0
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Keep GEM buffer pages below 4 GiB

This commit constrains GEM shmem page allocations below 4 GiB on SoCs with
32-bit NPU DMA, moves the cores array to drmm_kzalloc(), defers the
rdev->num_cores increment in rocket_probe(), and routes
rocket_ioctl_create_bo() error cleanup through rocket_gem_bo_free().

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

[Severity: Low]
Does this paragraph belong below the "---" separator rather than in the
commit message?

It describes a v10-to-v11 changelog and a git-am formatting fix, and it
contradicts the parent diff: the removed err path in
rocket_ioctl_create_bo() called drm_gem_shmem_object_free() directly rather
than drm_gem_object_put(), and reset_lock was already released on leaving
scoped_guard().  The commit message also omits the rocket_probe() change
that defers incrementing rdev->num_cores until after rocket_core_init().

> diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/=
rocket_device.c
> index a678f77dad4ba..eaf971c10890b 100644
> --- a/drivers/accel/rocket/rocket_device.c
> +++ b/drivers/accel/rocket/rocket_device.c

[ ... ]

> @@ -28,7 +29,8 @@ struct rocket_device *rocket_device_init(struct platfor=
m_device *pdev,
>  	rdev->soc_data =3D soc_data;
>  	rdev->max_cores =3D soc_data->num_cores;
> =20
> -	rdev->cores =3D devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_core=
s);
> +	rdev->cores =3D drmm_kzalloc(ddev, array_size(soc_data->num_cores,
> +					sizeof(*rdev->cores)), GFP_KERNEL);
>  	if (!rdev->cores)
>  		return ERR_PTR(-ENOMEM);

[Severity: High]
Is core->vm_lock ever initialized?

rocket_device_init() zero-allocates rdev->cores and calls
drm_dev_register(), while rocket_job_init() only initializes
core->fence_lock and core->job_lock.  Nothing in drivers/accel/rocket/
calls mutex_init() or drmm_mutex_init() on core->vm_lock.

rocket_postclose() locks core->vm_lock across all 0..rdev->max_cores - 1
slots on every fd close, which triggers a lockdep/DEBUG_MUTEXES splat on
first acquisition and a NULL pointer dereference in __mutex_lock_common()
under contention.  Initializing core->vm_lock (and core->job_lock) for all
max_cores slots with drmm_mutex_init() right after drmm_kzalloc() and
before drm_dev_register() would cover every slot.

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

[Severity: High]
Does delaying rdev->num_cores++ actually protect the create_bo and
postclose loops?

Both rocket_ioctl_create_bo() and rocket_postclose() iterate up to
rdev->max_cores rather than rdev->num_cores, so they still visit unprobed
or half-initialized core slots once drm_dev_register() runs during core 0
probe.

Deferring the increment also leaves rdev->num_cores at 0 across all of
rocket_core_init() while the device is already registered, causing a
concurrent rocket_open() -> rocket_job_open() to fail with -EINVAL in
drm_sched_entity_init() (and before rdev->cores[0].dev is assigned,
rocket_vm_create() passes NULL to iommu_paging_domain_alloc()).

>  	ret =3D rocket_core_init(&rdev->cores[core]);

[Severity: Medium]
Can rocket_core_init() trigger unclocked MMIO writes if
pm_runtime_resume_and_get() fails?

When pm_runtime_resume_and_get() fails in rocket_core_init(), it calls
rocket_core_fini(), which writes hardware registers even when pm_held is
false:

drivers/accel/rocket/rocket_core.c:rocket_core_fini() {
    ...
	pm_held =3D pm_runtime_enabled(core->dev) &&
		  pm_runtime_resume_and_get(core->dev) =3D=3D 0;

	/* Mask and clear the NPU interrupts so no IRQ fires mid-teardown. */
	scoped_guard(mutex, &core->job_lock) {
		rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
		rocket_pc_writel(core, INTERRUPT_CLEAR, 0x1ffff);
	}
    ...
}

Writing these registers with clocks or power domains off can trigger an
external abort or hang the AXI/AHB bus.  Guarding the writes on pm_held
would avoid unclocked MMIO on this error path.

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

[Severity: High]
Can this unlocked rdev->num_cores++ race with rocket_job_open() and cause a
ZERO_SIZE_PTR dereference or heap out-of-bounds write?

rocket_device_init() registers the DRM device before rocket_core_init()
runs, and rocket_job_open() reads rdev->num_cores three separate times
without locking or ordering (for kmalloc_objs(), the loop bound, and
drm_sched_entity_init()):

CPU0                                CPU1
rocket_probe()
  rocket_device_init()
    drm_dev_register()
  rocket_core_init()                rocket_open()
    ...                               rocket_job_open()
                                        kmalloc_objs(*scheds, 0)
                                          -> ZERO_SIZE_PTR (0x10)
  rdev->num_cores++  (0 -> 1)
                                        for (core =3D 0; core < 1; core++)
                                          scheds[0] =3D ...  <-- oops at 0x=
10

On multi-core RK3588, an N -> N + 1 increment between kmalloc_objs() and
the loop causes a slab out-of-bounds write, and an increment between the
loop and drm_sched_entity_init() passes an uninitialized pointer.  Even
with a single load, plain rdev->num_cores++ lacks release/acquire ordering
against rocket_core_init()'s scheduler setup on arm64.

> diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/roc=
ket_gem.c
> index 995807250a54e..33142687cb18a 100644
> --- a/drivers/accel/rocket/rocket_gem.c
> +++ b/drivers/accel/rocket/rocket_gem.c

[ ... ]

> @@ -20,18 +23,33 @@ static void rocket_gem_bo_free(struct drm_gem_object =
*obj)

[ ... ]

> +		if (bo->mm.mm) {
> +			mutex_lock(&vm->lock);
> +			drm_mm_remove_node(&bo->mm);
> +			mutex_unlock(&vm->lock);
> +		}

[Severity: Low]
Should this use drm_mm_node_allocated(&bo->mm) instead of checking
bo->mm.mm directly?

struct drm_mm_node marks its mm field as private, and drm_mm_remove_node()
clears DRM_MM_NODE_ALLOCATED_BIT in node->flags rather than clearing
node->mm.

[ ... ]

> @@ -91,12 +109,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, v=
oid *data, struct drm_file *

[ ... ]

> +	if (rdev->soc_data->dma_bits <=3D 32 &&
> +	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {

[Severity: Critical]
Can this totalram_pages() check still allow backing pages above 4 GiB on
4 GiB RK3568 boards?

totalram_pages() counts usable buddy pages, not the highest physical RAM
address.  On RK3568, peripheral and PCIe MMIO occupy 0xf0000000..0xffffffff
below 4 GiB, so a 4 GiB board maps its upper DRAM above 0x100000000 while
totalram_pages() stays below 4 GiB.

When the check evaluates to false, mapping_set_gfp_mask() and the -ENOMEM
fallback are skipped, so drm_gem_shmem_get_pages_sgt() can allocate pages
above 4 GiB.  iommu_map_sgtable() maps the raw physical address via
sg_phys() into RK3568's 40-bit IOMMU PTEs, bypassing any SWIOTLB bounce
buffer.

The 32-bit NPU AXI master then truncates those addresses on DMA reads and
writes, aliasing an unprivileged user's NPU buffer onto arbitrary low
physical memory.  Checking dma_addressing_limited(dev->dev) (since
rocket_device_init() already sets the DMA mask from dma_bits) or
unconditionally constraining shmem pages when dma_bits <=3D 32 would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115702.9974=
2-1-midgy971@gmail.com?part=3D7
