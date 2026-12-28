Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F172606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooB0hDic
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C418D10EBAA;
	Mon, 28 Dec 2026 06:02:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F34810EBD6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:02:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD98460F1B;
 Mon, 28 Dec 2026 06:02:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E11E1F000DA;
 Mon, 28 Dec 2026 06:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437749;
 bh=3Ph82FTjV1oz5KH7wBwsUavq0KkVUO+hdrQZ4qvJ4uk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ooB0hDicnKmeYAKQ6Nez7htEHGYNlEsBEXPMgDTSM9Nwfw6cJaziekxq0GsRE+DSq
 qd6y1u+/1JpZuPuyPx8Jq2TKCtG8su9gUCI0L2D45WAs47vdbrlVGiYvE6aOnSkJmn
 vysGyjIWC/bMrrrjrKCAphDdZUeQIaD5F55ZIfsyqtODohWo3K5iSmxQqZCE+dEr0R
 6ZDSc53UI/Iu2bQR3axQ2Q49L1w5sHS5YYbrqR3ZShPBv6LoOhv0CJh/pVN8dhYgVn
 1MyuiP5kd5+oWFNf1xAqNfyN5BiE89BlthEmiYnjCl09IlF+OaHiXkiZnOqDcXQtoG
 GlmvekA7wxDgQ==
Message-ID: <sashiko-outbox-290034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/26] accel/qda: Add DMA-BUF import
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-7-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-7-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:02:28 +0000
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Critical] accel/qda: post-remove dma_direct fallback in PRIME export
  and free
- [Critical] accel/qda: post-remove dma-buf mmap maps raw IOVA via
  dma_direct_mmap()
- [High] accel/qda: hot-unplug race in qda_prime_fd_to_handle() missing
  drm_dev_enter()
- [High] accel/qda: hot-unplug race in qda_ioctl_gem_create() missing
  drm_dev_enter()
- [Medium] accel/qda: qda_gem_mmap_obj() zeroes vm_pgoff on non-zero
  dma-buf mmap
- [Medium] accel/qda: missing CPU cache sync on PRIME export of
  dma-coherent buffers
- [Medium] accel/qda: drm_gem_object_init() allocates unused shmem file
  on PRIME import
- [Medium] accel/qda: device-wide locks in qda_prime_fd_to_handle()
  stall cache hits
- [Low] accel/qda: dead gem_prime_import_sg_table callback and stale
  docs
- [Low] accel/qda: undisclosed DMA-BUF export and helper removal in
  commit log
- [Low] accel/qda: qda_gem_create_object() allocates unused shmem file
- [Low] accel/qda: qda_prime_fd_to_handle() pins context bank before fd
  validation
--

commit 24e69f6ed78cb1c788e0c6275ca9e5d8d3ce398b
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

> accel/qda: Add DMA-BUF import
>
> Buffers the DSP works on often originate elsewhere - a camera frame to
> run inference on, a video surface to post-process. Importing those
> directly avoids a copy, so wire up the DRM PRIME import path.
>
> A buffer has to be mapped into the context bank of the session that
> imports it, not into the parent device's address space, or the DSP
> would not be able to reach it under the session's stream ID. The core
> PRIME helper takes the device to attach to, so pass the session's
> context bank. It does not pass the calling file down to the import
> callback, so the session is published on the device for the duration
> of the call.
>
> The DSP is told where a buffer is by a single address, so only buffers
> that map as one contiguous range can be described to it. Whether an
> exporter or an IOMMU produces a single range is not guaranteed, so
> check rather than assume: handing over a multi-range buffer as its
> first range alone would leave the DSP reading and writing past the end
> of it into whatever follows in the context bank. Contiguous imports,
> such as from the CMA DMA-BUF heap, are accepted; the rest are rejected.
>
> Imported buffers own no memory, they only hold a mapping of the
> exporter's, so they are released by handing the mapping back rather
> than freeing anything, and cannot be mmap()ed through this driver.
>
> Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

[Severity: Low]
Should the commit message mention that this patch also enables DMA-BUF
export and removes qda_soc_dma_addr()?

Wiring .get_sg_table in qda_gem_object_funcs and adding
qda_dma_get_sgtable() changes drm_gem_map_attach() from returning -ENOSYS
to allowing foreign DMA-BUF attachment and export.  The diff also deletes
qda_soc_dma_addr() from qda_soc.h without mentioning that cleanup.

[ ... ]

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 37019ff38ecbc..5e953d1f98bf4 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -69,6 +70,9 @@ static const struct drm_driver qda_drm_driver =3D {
>  	.postclose =3D qda_postclose,
>  	.ioctls =3D qda_ioctls,
>  	.num_ioctls =3D ARRAY_SIZE(qda_ioctls),
> +	.gem_prime_import =3D qda_gem_prime_import,
> +	.gem_prime_import_sg_table =3D qda_gem_prime_import_sg_table,
> +	.prime_fd_to_handle =3D qda_prime_fd_to_handle,
>  	.name =3D QDA_DRIVER_NAME,
>  	.desc =3D "Qualcomm DSP Accelerator Driver",
>  };

[Severity: Low]
Can DRM core ever invoke .gem_prime_import_sg_table here?

The only caller of dev->driver->gem_prime_import_sg_table in
drivers/gpu/drm/ is drm_gem_prime_import_dev(), but qda_gem_prime_import()
open-codes dma_buf_attach() and dma_buf_map_sgt_unlocked() and calls
qda_gem_prime_import_sg_table() directly instead.  The commit message and
the kernel-doc on qda_gem_prime_import_sg_table() also state that the DRM
PRIME helper attaches and invokes this callback.

[ ... ]

> @@ -104,6 +109,7 @@ int qda_init_device(struct qda_dev *qdev, int num_cbs)
>  void qda_deinit_device(struct qda_dev *qdev)
>  {
>  	qda_memory_manager_exit(qdev->iommu_mgr);
> +	mutex_destroy(&qdev->import_lock);
>  }

[Severity: High]
Can qda_ioctl_gem_create() race with qda_rpmsg_remove() and dereference
freed mem_mgr->devices or qdev->iommu_mgr?

qda_ioctl_gem_create() (added in commit "accel/qda: Add buffer allocation
for the DSP") accesses qdev->iommu_mgr without drm_dev_enter() /
drm_dev_exit(), and drm_ioctl_kernel() only performs a lockless
drm_dev_is_unplugged() check:

CPU0                              CPU1
qda_rpmsg_remove()
                                  qda_ioctl_gem_create()
                                    qda_memory_manager_assign_device()
  drm_dev_unplug(&qdev->drm_dev)
  qda_cb_unpopulate(qdev)
  qda_deinit_device(qdev)
    qda_memory_manager_exit()
      kfree(mem_mgr->devices)
      mutex_destroy(...)
                                      assign_available_device()
                                        mem_mgr->devices[i]
                                          <-- use-after-free

Once qda_rpmsg_remove() returns, devres also frees the devm_kzalloc()ed
qdev->iommu_mgr while the ioctl may still be using it or unlocking the
destroyed assignment_lock.  Guarding qda_ioctl_gem_create() with
drm_dev_enter() / drm_dev_exit() and managing qdev->iommu_mgr with drmm_*
would close this race.

[ ... ]

> diff --git a/drivers/accel/qda/qda_gem.c b/drivers/accel/qda/qda_gem.c
> index 05c7ed29bfea7..7d891345c5421 100644
> --- a/drivers/accel/qda/qda_gem.c
> +++ b/drivers/accel/qda/qda_gem.c

[ ... ]

> @@ -24,6 +38,10 @@ static int qda_gem_mmap_obj(struct drm_gem_object *gem=
_obj, struct vm_area_struc
>  	struct qda_gem_obj *qda_gem_obj =3D to_qda_gem_obj(gem_obj);
>  	int ret;
> =20
> +	/* Imported buffers have to be mapped through the exporter */
> +	if (drm_gem_is_imported(gem_obj))
> +		return -EINVAL;
> +
>  	/* The fake offset only identifies the object, it does not index into i=
t */
>  	vma->vm_pgoff =3D 0;

[Severity: Medium]
Does zeroing vma->vm_pgoff silently map the wrong page when userspace
calls mmap() on an exported QDA DMA-BUF fd with a non-zero offset?

drm_gem_prime_mmap() adds drm_vma_node_start(&obj->vma_node) on top of
the caller's page offset, expecting obj->funcs->mmap() to subtract it.
Setting vma->vm_pgoff =3D 0 (introduced in commit "accel/qda: Add buffer
allocation for the DSP") discards the caller's offset so iommu_dma_mmap()
always maps from page 0 instead.

[Severity: Critical]
Can mmap() on an exported QDA DMA-BUF fd after qda_rpmsg_remove() map
arbitrary physical memory into unprivileged userspace?

When qda_rpmsg_remove() runs qda_cb_unpopulate() ->
of_platform_device_destroy(), device_del() triggers iommu_deinit_device(),
which frees the default IOMMU domain and calls dev_clear_dma_iommu(cb_dev).
Unlike mmap() on /dev/accel/accel*, mmap() on an already-exported DMA-BUF
fd does not check drm_dev_is_unplugged(), so qda_gem_mmap_obj() ->
qda_dma_mmap() -> dma_mmap_coherent() dispatches to dma_direct_mmap().

dma_direct_mmap() converts the SMMU IOVA stored in dma_addr via
dma_to_phys() and calls remap_pfn_range(), giving the calling process
direct read/write access to arbitrary physical RAM or MMIO.  This stems
from the context-bank lifecycle and mmap path introduced in commits
"accel/qda: Add compute context bank devices" and "accel/qda: Add buffer
allocation for the DSP".

[ ... ]

> @@ -75,6 +93,7 @@ static struct sg_table *qda_gem_get_sg_table(struct drm=
_gem_object *gem_obj)
> =20
>  const struct drm_gem_object_funcs qda_gem_object_funcs =3D {
>  	.free =3D qda_gem_free_object,
> +	.get_sg_table =3D qda_gem_get_sg_table,
>  	.mmap =3D qda_gem_mmap_obj,
>  	.vm_ops =3D &qda_gem_vm_ops,
>  };

[Severity: Critical]
Does holding get_device(cb_dev) prevent DMA API calls from falling back to
dma_direct_* after qda_rpmsg_remove() tears down the context bank?

of_platform_device_destroy() in qda_cb_unpopulate() calls device_del(),
which triggers iommu_deinit_device() and dev_clear_dma_iommu(cb_dev) even
while buffers still hold a device reference.  If an already-exported QDA
DMA-BUF fd is imported into another device afterwards,
qda_gem_get_sg_table() -> dma_get_sgtable() dispatches to
dma_direct_get_sgtable(), which feeds the SMMU IOVA in dma_addr into
dma_direct_to_page() and exposes arbitrary physical memory or invalid
struct page pointers to the importing device.

Similarly, if an imported buffer outlives qda_rpmsg_remove(),
qda_gem_free_object() -> drm_prime_gem_destroy() -> dma_unmap_sgtable()
dispatches to dma_direct_unmap_sg(), passing SMMU IOVAs as physical
addresses and risking kernel memory corruption or a crash.

[Severity: Medium]
Is CPU cache synchronization missing when a QDA buffer on a dma-coherent
context bank is exported to a non-coherent importer?

Qualcomm SoC devicetrees (such as hamoa.dtsi) mark compute-cb nodes
dma-coherent, so dma_mmap_coherent() maps them with cacheable attributes,
while other peripherals on the same SoC (such as mdss) are non-coherent.
Without a custom .export callback, DRM's default drm_gem_prime_dmabuf_ops
passes DMA_ATTR_SKIP_CPU_SYNC in drm_gem_map_dma_buf() and
drm_gem_unmap_dma_buf() and leaves .begin_cpu_access and .end_cpu_access
NULL, so dirty CPU cache lines are never cleaned or invalidated, causing
silent data corruption and stale reads in shared buffers.

[ ... ]

> diff --git a/drivers/accel/qda/qda_prime.c b/drivers/accel/qda/qda_prime.c
> new file mode 100644
> index 0000000000000..5fc85e2896602
> --- /dev/null
> +++ b/drivers/accel/qda/qda_prime.c

[ ... ]

> +	ret =3D drm_gem_object_init(drm_dev, &qda_gem_obj->base, size);
> +	if (ret) {
> +		kfree(qda_gem_obj);
> +		return ERR_PTR(ret);
> +	}

[Severity: Medium]
Should qda_gem_prime_import_sg_table() call drm_gem_private_object_init()
instead of drm_gem_object_init()?

Imported buffers own no shmem backing store, yet drm_gem_object_init()
allocates an unused shmem file on every import under qdev->import_lock,
file_priv->prime.lock, and dev->object_name_lock (and can fail imports
under shmem limits).  If shmem_file_setup() fails, drm_gem_object_init()
also returns without calling drm_gem_private_object_fini(), so
kfree(qda_gem_obj) skips tearing down obj->_resv and obj->gpuva.lock.

[Severity: Low]
qda_gem_create_object() in drivers/accel/qda/qda_gem.c (from commit
"accel/qda: Add buffer allocation for the DSP") has the same issue: it
allocates DMA-coherent memory and never uses obj->filp, yet calls
drm_gem_object_init() and frees qda_gem_obj without
drm_gem_private_object_fini() if shmem_file_setup() fails.  Switching to
drm_gem_private_object_init() avoids both the unused shmem file and the
incomplete error cleanup.

[ ... ]

> +int qda_prime_fd_to_handle(struct drm_device *drm_dev, struct drm_file *=
file_priv,
> +			   int prime_fd, u32 *handle)
> +{
> +	struct qda_dev *qdev =3D qda_dev_from_drm(drm_dev);
> +	struct qda_session *session =3D file_priv->driver_priv;
> +	int ret;
> +
> +	ret =3D qda_memory_manager_assign_device(qdev->iommu_mgr, session);
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&qdev->import_lock);
> +
> +	qdev->importing_session =3D session;
> +	ret =3D drm_gem_prime_fd_to_handle(drm_dev, file_priv, prime_fd, handle=
);
> +	qdev->importing_session =3D NULL;
> +
> +	return ret;
> +}

[Severity: High]
Can qda_prime_fd_to_handle() race with qda_rpmsg_remove() because it does
not call drm_dev_enter() / drm_dev_exit()?

drm_ioctl_kernel() only checks drm_dev_is_unplugged() without taking
drm_unplug_srcu, so drm_dev_unplug() returns immediately while an import
ioctl is sleeping in dma_buf_attach() or dma_buf_map_sgt_unlocked():

CPU0                              CPU1
qda_rpmsg_remove()
                                  qda_prime_fd_to_handle()
                                    guard(mutex)(&qdev->import_lock)
                                    drm_gem_prime_fd_to_handle()
                                      qda_gem_prime_import()
                                        dma_buf_attach() (sleeps)
  drm_dev_unplug(&qdev->drm_dev)
  qda_cb_unpopulate(qdev)
    dev_set_drvdata(cb_dev, NULL)
    of_platform_device_destroy()
  qda_deinit_device(qdev)
    qda_memory_manager_exit()
    mutex_destroy(&import_lock)
                                        qda_gem_prime_import_sg_table()
                                          dev_get_drvdata(attach->dev)
                                    mutex_unlock(&qdev->import_lock)
                                      <-- destroyed mutex / UAF

This can cause use-after-free on qdev->iommu_mgr and mem_mgr->devices,
operations on destroyed import_lock and assignment_lock, and mapping
against a context bank being torn down.  Separately, import_lock is
initialized in qda_alloc_device() but destroyed in qda_deinit_device(),
which is skipped on early qda_rpmsg_probe() error paths and runs before
the final drm_dev_put().  Guarding qda_prime_fd_to_handle() with
drm_dev_enter() / drm_dev_exit() and managing import_lock and iommu_mgr
via drmm_* would address both issues.

[Severity: Medium]
Do the device-wide locks in qda_prime_fd_to_handle() stall fast-path PRIME
cache hits in unrelated sessions?

Every call acquires mem_mgr->assignment_lock even after
session->assigned_iommu_dev is already set, and holds qdev->import_lock
across the entire drm_gem_prime_fd_to_handle() call, including sleeping
dma_buf_attach() and dma_buf_map_sgt_unlocked() callbacks.  Other
independent sessions that would otherwise hit drm_prime_lookup_buf_handle()
under only their per-file file_priv->prime.lock are blocked behind slow
cross-driver imports from unrelated sessions.

[Severity: Low]
Does calling qda_memory_manager_assign_device() before
drm_gem_prime_fd_to_handle() pin a scarce context bank on invalid fds?

Because dma_buf_get(prime_fd) runs only inside
drm_gem_prime_fd_to_handle(), passing an invalid or non-dma-buf fd fails
with -EBADF or -EINVAL after permanently assigning a context bank to the
session until close, which can cause -EBUSY for other sessions.  Assigning
the bank inside qda_gem_prime_import() instead would avoid claiming one on
invalid file descriptors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D7
