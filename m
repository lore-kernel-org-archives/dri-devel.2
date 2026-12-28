Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F12606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZwJTJ7nO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A5CA10EAB7;
	Mon, 28 Dec 2026 06:01:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22AC410EAB7
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:01:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF57D41F39;
 Mon, 28 Dec 2026 06:01:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929A51F000DA;
 Mon, 28 Dec 2026 06:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437670;
 bh=5dTFoG4UwtgbVTLbfKBCNG1/PwHkfOYR2368GM9eUe8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZwJTJ7nObbT6g7boIPBcVR+Jb4U2EEp+X2J46zj4bT8UTL/yISQHrhJ5mwrV3QvIX
 iajqkLKu9/ufef3SCZZR439WNwMapeR368zfaF5Oo46mz3zJc83CHWF+lOoiHf3rQh
 /W5zsoDdMjUyjEpKDHSJHBsuaQOsGMt0DXOGiSyAu+nApyVgT+VJ9nvDsOJh7X8p6c
 bY586O3CGo5TsYqDT6xhcprUWJmGcfd9EcBMrdC1jk2fuwFfE77L6cFvgYNM1zxukY
 GXL64B5HVBALA3ze1sKTIBAGlNy2bwTfMtfPZF9vNO2DKOBXPl4bPb2Upue/zl8QtX
 WbGNKjFLRnQbg==
Message-ID: <sashiko-outbox-290031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/26] accel/qda: Add buffer allocation for the DSP
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-6-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-6-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:01:10 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Critical] accel/qda: deferred DMA free/mmap uses CB device after
  IOMMU teardown
- [Critical] accel/qda: qda_gem_mmap_obj() lacks drm_dev_enter() unplug
  guard
- [High] accel/qda: qda_gem_get_sg_table() calls undeclared
  qda_dma_get_sgtable()
- [High] accel/qda: qda_ioctl_gem_create() lacks drm_dev_enter() unplug
  guard
- [Medium] accel/qda: qda_gem_dsp_addr() truncates stream ID on 32-bit
  dma_addr_t
- [Medium] accel/qda: qda_gem_create_object() uses shmem
  drm_gem_object_init()
- [Medium] accel/qda: qda_gem_mmap_obj() zeroes vm_pgoff, breaking
  dma-buf offset mmap
- [Medium] accel/qda: unbounded size in qda_gem_create_object() and
  qda_dma_alloc()
- [Medium] accel/qda: dma_set_mask() leaves coherent_dma_mask at 32 bits
  for CDSP
- [Low] accel/qda: commit message contradicts stream ID handling on free
  and mmap
--

commit e749f30ca47bacc866512819b2f41223cf229a18
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add buffer allocation for the DSP

This commit adds GEM buffer allocation and mmap offset support for the
QDA driver using coherent DMA allocations from per-session compute
context banks, along with DRM_IOCTL_QDA_GEM_CREATE and
DRM_IOCTL_QDA_GEM_MMAP_OFFSET.

> The DMA API must never see
> those bits, so they are stripped again before each free and mmap.

[Severity: Low]
Is this sentence accurate?  qda_dma_alloc() stores the plain DMA API
address in gem_obj->dma_addr without folding in the stream ID, and
qda_dma_free() and qda_dma_mmap() pass it straight through without
stripping any bits; qda_gem_dsp_addr() folds the stream ID in on demand.
The unused qda_soc_dma_addr() helper in drivers/accel/qda/qda_soc.h looks
like a leftover from that earlier design (commit "accel/qda: Add DMA-BUF
import" later deletes it unused).

> diff --git a/drivers/accel/qda/qda_cb.c b/drivers/accel/qda/qda_cb.c
> index ec1e891cbda82..524e0bb5b294d 100644
> --- a/drivers/accel/qda/qda_cb.c
> +++ b/drivers/accel/qda/qda_cb.c
> @@ -20,12 +20,21 @@ static int qda_cb_setup_device(struct qda_dev *qdev, =
struct device *cb_dev)
>  	if (!iommu_dev)
>  		return -ENOMEM;
> =20
> -	iommu_dev->dev =3D cb_dev;
> +	/*
> +	 * The context bank platform device is destroyed when the rpmsg channel
> +	 * goes away, but buffers allocated from it can be freed later still,
> +	 * for example when a DMA-BUF fd is closed after the device node. Hold
> +	 * a reference so the device outlives every buffer that names it.
> +	 */
> +	iommu_dev->dev =3D get_device(cb_dev);

[Severity: Critical]
Does get_device(cb_dev) actually keep the context bank device usable for
deferred DMA frees and mmaps after qda_rpmsg_remove()?

get_device() only defers kfree of struct device; it does not stop
qda_cb_unpopulate() -> of_platform_device_destroy() -> device_del() from
running iommu_release_device() -> iommu_deinit_device(), which frees
group->default_domain, clears dev->iommu_group, and calls
dev_clear_dma_iommu(dev).

Once dev_clear_dma_iommu() runs, dma_alloc_direct() becomes true in
dma_free_attrs() and dma_mmap_attrs().  A surviving GEM buffer freed
later via qda_dma_free() then enters dma_direct_free() with an SMMU IOVA
in gem_obj->dma_addr, leaking the vmalloc pages and freeing unrelated
physical pages, while a concurrent qda_dma_free() can dereference the
freed default_domain.  An mmap() on an exported PRIME dma-buf fd after
removal similarly enters dma_direct_mmap(), mapping arbitrary physical
pages read-write into unprivileged userspace.

[ ... ]

> diff --git a/drivers/accel/qda/qda_gem.c b/drivers/accel/qda/qda_gem.c
> new file mode 100644
> index 0000000000000..05c7ed29bfea7
> --- /dev/null
> +++ b/drivers/accel/qda/qda_gem.c

[ ... ]

> +static int qda_gem_mmap_obj(struct drm_gem_object *gem_obj, struct vm_ar=
ea_struct *vma)
> +{
> +	struct qda_gem_obj *qda_gem_obj =3D to_qda_gem_obj(gem_obj);
> +	int ret;
> +
> +	/* The fake offset only identifies the object, it does not index into i=
t */
> +	vma->vm_pgoff =3D 0;

[Severity: Medium]
Should this subtract drm_vma_node_start(&gem_obj->vma_node) instead of
zeroing vma->vm_pgoff?

With DRIVER_GEM enabled, DRM_IOCTL_PRIME_HANDLE_TO_FD exports buffers via
drm_gem_prime_export().  When userspace mmaps an exported dma-buf at a
non-zero page offset, drm_gem_prime_mmap() adds
drm_vma_node_start(&obj->vma_node) onto the requested offset before
calling qda_gem_mmap_obj().  Unconditionally zeroing vma->vm_pgoff
discards that offset, so dma_mmap_coherent() silently maps page 0 instead
of the requested range.

> +
> +	ret =3D qda_dma_mmap(qda_gem_obj, vma);

[Severity: Critical]
Should qda_gem_mmap_obj() guard qda_dma_mmap() with drm_dev_enter() and
drm_dev_exit()?

drm_gem_prime_mmap() calls qda_gem_mmap_obj() with no unplug check at all,
and drm_gem_object_lookup_at_offset() on the accel fd only does an
unlocked drm_dev_is_unplugged() check without entering drm_unplug_srcu:

CPU0                              CPU1
qda_rpmsg_remove()
                                  drm_gem_mmap()
                                    drm_gem_object_lookup_at_offset()
                                      /* !drm_dev_is_unplugged() */
  drm_dev_unplug()
  qda_cb_unpopulate()
    of_platform_device_destroy()
      ...
        dev_clear_dma_iommu()
                                    qda_gem_mmap_obj()
                                      dma_mmap_coherent()
                                        dma_direct_mmap()
                                          <-- maps IOVA as phys PFN

On an exported PRIME dma-buf fd, this happens deterministically after
qda_rpmsg_remove() without any race, mapping arbitrary physical memory
read-write into unprivileged userspace.  Guarding qda_gem_mmap_obj() with
drm_dev_enter()/drm_dev_exit() and returning -ENODEV when unplugged
synchronizes in-flight mmaps with drm_dev_unplug().

[ ... ]

> +/*
> + * Lets another context bank map this buffer when a session imports the
> + * dma-buf this object was exported as: see qda_gem_prime_import().
> + */
> +static struct sg_table *qda_gem_get_sg_table(struct drm_gem_object *gem_=
obj)
> +{
> +	struct qda_gem_obj *qda_gem_obj =3D to_qda_gem_obj(gem_obj);
> +	struct sg_table *sgt;
> +	int ret;
> +
> +	if (drm_gem_is_imported(gem_obj))
> +		return ERR_PTR(-EOPNOTSUPP);
> +
> +	sgt =3D kzalloc_obj(*sgt);
> +	if (!sgt)
> +		return ERR_PTR(-ENOMEM);
> +
> +	ret =3D qda_dma_get_sgtable(qda_gem_obj, sgt);
> +	if (ret) {
> +		kfree(sgt);
> +		return ERR_PTR(ret);
> +	}
> +
> +	return sgt;
> +}
> +
> +const struct drm_gem_object_funcs qda_gem_object_funcs =3D {
> +	.free =3D qda_gem_free_object,
> +	.mmap =3D qda_gem_mmap_obj,
> +	.vm_ops =3D &qda_gem_vm_ops,
> +};

[Severity: High]
Does this compile at this commit?  qda_dma_get_sgtable() is neither
declared nor defined yet, which fails the build with
-Werror=3Dimplicit-function-declaration whenever CONFIG_DRM_ACCEL_QDA is
enabled and breaks bisectability.

qda_gem_get_sg_table() is also an unused static function here because
.get_sg_table is not wired into qda_gem_object_funcs.  Commit
"accel/qda: Add DMA-BUF import" later adds qda_dma_get_sgtable() and
assigns .get_sg_table, so qda_gem_get_sg_table() should move into that
commit.

[ ... ]

> +struct drm_gem_object *qda_gem_create_object(struct drm_device *drm_dev,
> +					     struct qda_memory_manager *iommu_mgr,
> +					     u64 size, struct qda_session *session)
> +{
> +	struct qda_gem_obj *qda_gem_obj;
> +	size_t aligned_size;
> +	int ret;
> +
> +	/*
> +	 * Rounding up must not wrap, and the result has to be representable
> +	 * as the size_t the allocator takes, so that no caller is given a
> +	 * buffer smaller than the one it asked for.
> +	 */
> +	if (size > SIZE_MAX - (PAGE_SIZE - 1))
> +		return ERR_PTR(-EINVAL);

[Severity: Medium]
Can an unprivileged DRM_IOCTL_QDA_GEM_CREATE caller trigger a
WARN_ON_ONCE() splat or OOM with an oversized size here?

On IOMMU-backed context banks, __iommu_dma_alloc_noncontiguous() computes
an unsigned int page count and calls __iommu_dma_alloc_pages() ->
kvzalloc_objs(*pages, count) with default GFP_KERNEL before
iommu_dma_alloc_iova() checks dev->coherent_dma_mask.  Passing 1 TiB on
4 KiB pages overflows INT_MAX in __kvmalloc_node_noprof() and fires
WARN_ON_ONCE(!(flags & __GFP_NOWARN)), while sizes between the 4 GiB or
16 GiB DMA aperture and 1 TiB try to allocate pages up to OOM before IOVA
allocation fails.

Bounding size against the context bank's DMA address window here, and
passing GFP_KERNEL | __GFP_NOWARN in qda_dma_alloc() (which also avoids
order > MAX_PAGE_ORDER warnings on non-IOMMU banks), prevents both.

[ ... ]

> +	ret =3D drm_gem_object_init(drm_dev, &qda_gem_obj->base, aligned_size);
> +	if (ret) {
> +		kfree(qda_gem_obj);
> +		return ERR_PTR(ret);
> +	}

[Severity: Medium]
Should this use drm_gem_private_object_init() instead of
drm_gem_object_init()?

QDA buffers are backed solely by dma_alloc_coherent() and never use
base.filp, so drm_gem_object_init() creates and tears down an unused
shmem/tmpfs file on every buffer allocation and subjects DMA buffers to
shmem limits.  If shmem_file_setup() fails inside drm_gem_object_init(),
this error path also frees qda_gem_obj without calling
drm_gem_private_object_fini() to clean up obj->_resv and obj->gpuva.lock.

[ ... ]

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index 6ba2bbbf5fd53..3f1415177ce22 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
> @@ -35,3 +37,46 @@ int qda_ioctl_query(struct drm_device *dev, void *data=
, struct drm_file *file_pr
>  		return -EINVAL;
>  	}
>  }
> +
> +/**
> + * qda_ioctl_gem_create() - Allocate a buffer the DSP can access
> + * @dev: DRM device structure
> + * @data: User-space data (struct drm_qda_gem_create)
> + * @file_priv: DRM file private data
> + *
> + * Return: 0 on success, negative error code on failure
> + */
> +int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_=
file *file_priv)
> +{
> +	struct qda_dev *qdev =3D qda_dev_from_drm(dev);
> +	struct drm_qda_gem_create *args =3D data;
> +	struct drm_gem_object *gem_obj;
> +
> +	if (args->pad)
> +		return -EINVAL;
> +
> +	gem_obj =3D qda_gem_create_object(dev, qdev->iommu_mgr, args->size,
> +					file_priv->driver_priv);

[Severity: High]
Can qda_ioctl_gem_create() race with qda_rpmsg_remove() and hit a
use-after-free on qdev->iommu_mgr?

drm_ioctl_kernel() only performs an unlocked drm_dev_is_unplugged() check
without entering drm_unplug_srcu, so drm_dev_unplug() does not wait for
in-flight calls here:

CPU0                              CPU1
qda_rpmsg_remove()
                                  drm_ioctl_kernel()
                                    /* !drm_dev_is_unplugged() */
                                    qda_ioctl_gem_create()
  drm_dev_unplug()
  qda_cb_unpopulate()
  qda_deinit_device()
    qda_memory_manager_exit()
      kfree(mem_mgr->devices)
      mutex_destroy(...)
  /* devm frees qdev->iommu_mgr */
                                      qda_memory_manager_alloc()
                                        mutex_lock(&assignment_lock)
                                          <-- use-after-free

Bracketing the device and memory-manager access in drm_dev_enter() and
drm_dev_exit() ensures drm_dev_unplug() drains active allocations before
tearing down the context banks and qdev->iommu_mgr.

[ ... ]

> diff --git a/drivers/accel/qda/qda_memory_dma.c b/drivers/accel/qda/qda_m=
emory_dma.c
> new file mode 100644
> index 0000000000000..cab941e4abf98
> --- /dev/null
> +++ b/drivers/accel/qda/qda_memory_dma.c

[ ... ]

> +dma_addr_t qda_gem_dsp_addr(struct qda_gem_obj *gem_obj)
> +{
> +	struct qda_iommu_device *iommu_dev =3D gem_obj->iommu_dev;
> +
> +	/*
> +	 * A buffer only loses its context bank in qda_dma_free(), by which
> +	 * point nothing can still be packing it into a message.
> +	 */
> +	if (WARN_ON_ONCE(!iommu_dev))
> +		return gem_obj->dma_addr;
> +
> +	return gem_obj->dma_addr + qda_soc_sid_offset(iommu_dev->soc_data, iomm=
u_dev->sid);
> +}

[Severity: Medium]
Should qda_gem_dsp_addr() return u64 instead of dma_addr_t?

drivers/accel/qda/Kconfig permits 32-bit builds without
CONFIG_ARCH_DMA_ADDR_T_64BIT, where dma_addr_t is 32 bits wide.  Because
sid_pos is 32 or 56, narrowing the return value to dma_addr_t silently
drops the stream ID, causing all DSP accesses on those builds to resolve
to context bank 0.

[ ... ]

> +int qda_dma_alloc(struct qda_iommu_device *iommu_dev,
> +		  struct qda_gem_obj *gem_obj, size_t size)
> +{
> +	dma_addr_t dma_addr;
> +	void *virt;
> +
> +	virt =3D dma_alloc_coherent(iommu_dev->dev, size, &dma_addr, GFP_KERNEL=
);

[Severity: Medium]
Are coherent allocations on 34-bit Kaanapali CDSP context banks still
clamped to 32 bits here?

dma_alloc_coherent() uses dev->coherent_dma_mask (passed to
iommu_dma_alloc_iova()), whereas qda_create_cb_device() calls
dma_set_mask() instead of dma_set_mask_and_coherent().  Because
platform_device_alloc() sets dev.dma_mask to &pdev->platform_dma_mask
rather than aliasing &dev.coherent_dma_mask, dma_set_mask() leaves
coherent_dma_mask at DMA_BIT_MASK(32), so sessions on 34-bit CDSP banks
hit -ENOMEM once active allocations exceed 4 GiB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D6
