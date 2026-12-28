Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF1E606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOE+Lp1r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEF9510EA78;
	Mon, 28 Dec 2026 05:56:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5361B10EA78
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:56:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2C43640F9A;
 Mon, 28 Dec 2026 05:56:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85FF1F000D9;
 Mon, 28 Dec 2026 05:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437386;
 bh=l77g7cGV673ZZx51/8KkUvqtSHaGP1PXs3OduGgRr7U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TOE+Lp1rbcM2IugXNdHoNsl39PJZsCugSr2nV3haAWQKgkRnt0caKSbEgTciEf4vB
 3R6ac7B7Mn6yY+AEQsUt+Rhq8EIOy8hi+bPehYDNtj0w7dRdN+dJm0X31zwQyErP1G
 J7oDBOXanEGzumTl1U+BjuRqn65D7sJwlggkDHSJ1JEnBzKFTVZEkuciIOh2L0x0b+
 v+F4wQw+YTm1Pi74ZdhZUyRxn8CWLvxPdnFxDgmeyIxfCIbCXh7zWyygQqYMakLb72
 l9y6pEvFVh/HV/vkHMLFR9SCCdQa+U6U8t9pcQl0yARVC+R6bldwA8n6pH6RIxYKpb
 eX3WlWyK1aBQw==
Message-ID: <sashiko-outbox-290021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/26] accel/qda: Add legacy ops base and auxiliary
 device
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-8-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-8-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:56:25 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] accel/qda: qda_cb_unpopulate() clears IOMMU ops while
  DMA-BUFs are live
- [High] accel/qda: missing drm_dev_enter() in legacy alloc/import ops
  causes UAF
- [High] accel/qda: missing drm_dev_enter() in accel create/import
  ioctls
- [Medium] accel/qda: qda_gem_mmap_obj() zeroes vm_pgoff, breaking
  DMA-BUF offsets
- [Medium] accel/qda: unnecessary device-wide import_lock in
  qda_prime_import_dmabuf()
- [Low] accel/qda: unnecessary exports of
  qda_session_alloc()/qda_session_free()
--

commit ae0213f9b415472ae50d9778d3e58d6922038f0a
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add legacy ops base and auxiliary device

This commit creates a per-domain auxiliary device for the separate legacy
FastRPC shim module and exports an operations table for session management
and DMA-BUF allocation and import.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 5e953d1f98bf4..21113deceaadb 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -26,6 +33,7 @@ static struct qda_session *qda_session_alloc(struct qda=
_dev *qdev)
> =20
>  	return session;
>  }
> +EXPORT_SYMBOL_FOR_MODULES(qda_session_alloc, "qda_fastrpc_shim");
> =20
>  static int qda_open(struct drm_device *dev, struct drm_file *file)
>  {
> @@ -42,13 +50,18 @@ static int qda_open(struct drm_device *dev, struct dr=
m_file *file)
>  	return 0;
>  }
> =20
> -static void qda_session_free(struct qda_session *session)
> +/**
> + * qda_session_free() - Release a session and whatever it still holds
> + * @session: Session to release
> + */
> +void qda_session_free(struct qda_session *session)
>  {
>  	if (session->assigned_iommu_dev)
>  		qda_memory_manager_release_device(session->assigned_iommu_dev);
> =20
>  	kfree(session);
>  }
> +EXPORT_SYMBOL_FOR_MODULES(qda_session_free, "qda_fastrpc_shim");

[Severity: Low]
Do qda_session_alloc() and qda_session_free() need to be exported?

qda_drv.o and qda_legacy_ops.o are linked into the same qda.o module, so
legacy_session_create() and legacy_session_destroy() can call them without
exports.  Exporting the unwrapped helpers to qda_fastrpc_shim contradicts
the single-table export in qda_legacy_ops_table and exposes entry points
that skip drm_dev_get() and drm_dev_put(), risking a qda_dev
use-after-free or refcount imbalance if ever called directly.

[ ... ]

> diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_l=
egacy_ops.c
> new file mode 100644
> index 0000000000000..3566a10c64880
> --- /dev/null
> +++ b/drivers/accel/qda/qda_legacy_ops.c

[ ... ]

> +static struct dma_buf *legacy_alloc_dmabuf(struct qda_session *session, =
u64 size)
> +{
> +	struct qda_dev *qdev =3D session->qda_dev;
> +	struct drm_gem_object *gem_obj;
> +	struct dma_buf *dmabuf;
> +
> +	gem_obj =3D qda_gem_create_object(&qdev->drm_dev, qdev->iommu_mgr, size=
, session);
> +	if (IS_ERR(gem_obj))
> +		return ERR_CAST(gem_obj);
> +
> +	/* O_RDWR so the fd can be mapped writable */
> +	dmabuf =3D drm_gem_prime_export(gem_obj, O_RDWR);
> +
> +	/* The DMA-BUF took its own reference if the export succeeded */
> +	drm_gem_object_put(gem_obj);
> +
> +	return dmabuf;
> +}

[Severity: Medium]
Does mmap() with a non-zero page offset on a DMA-BUF exported here
silently map from page 0?

dma_buf_mmap_internal() allows non-zero offsets and drm_gem_prime_mmap()
adds drm_vma_node_start(&obj->vma_node) to vma->vm_pgoff before calling
qda_gem_mmap_obj(), which clobbers it:

drivers/accel/qda/qda_gem.c:qda_gem_mmap_obj() {
	...
	/* The fake offset only identifies the object, it does not index into it */
	vma->vm_pgoff =3D 0;

	ret =3D qda_dma_mmap(qda_gem_obj, vma);
	...
}

Subtracting drm_vma_node_start(&gem_obj->vma_node) from vma->vm_pgoff
instead, as drm_gem_dma_mmap() does, preserves the caller's offset.

> +
> +/*
> + * As the PRIME import path, without the handle: same reason as above. T=
he
> + * caller owns the returned reference.
> + */
> +static struct drm_gem_object *legacy_import_dmabuf(struct qda_session *s=
ession,
> +						   struct dma_buf *dmabuf)
> +{
> +	return qda_prime_import_dmabuf(&session->qda_dev->drm_dev, session, dma=
buf);
> +}

[Severity: High]
Can legacy_alloc_dmabuf() and legacy_import_dmabuf() use freed
qdev->iommu_mgr and destroyed mutexes when racing with qda_rpmsg_remove()?

Because legacy_session_create() takes drm_dev_get(), an open
/dev/fastrpc-* file outlives qda_rpmsg_remove().  Neither legacy op (nor
qda_prime_import_dmabuf()) enters drm_dev_enter()/drm_dev_exit(), so
drm_dev_unplug() does not wait for an in-flight call:

CPU0                              CPU1
qda_rpmsg_remove()                legacy_alloc_dmabuf()
  qda_unregister_device()           qda_gem_create_object()
  drm_dev_unplug()
  qda_cb_unpopulate()
  qda_deinit_device()
    qda_memory_manager_exit()
      kfree(mem_mgr->devices)
      mutex_destroy(
        &mem_mgr->assignment_lock)
    mutex_destroy(&qdev->import_lock)
  devres_release_all()
    kfree(qdev->iommu_mgr)
                                      qda_memory_manager_alloc()
                                        mutex_lock(
                                          &mem_mgr->assignment_lock)
                                          <-- use-after-free

The same race hits legacy_import_dmabuf() on assignment_lock,
import_lock, and torn-down context-bank devices.  Guarding both ops with
drm_dev_enter()/drm_dev_exit() and tying iommu_mgr and lock lifetimes to
drm_device via drmm_* avoids this.

[ ... ]

> diff --git a/drivers/accel/qda/qda_prime.c b/drivers/accel/qda/qda_prime.c
> index 5fc85e2896602..30ea1887ca0b1 100644
> --- a/drivers/accel/qda/qda_prime.c
> +++ b/drivers/accel/qda/qda_prime.c
> @@ -186,4 +186,37 @@ int qda_prime_fd_to_handle(struct drm_device *drm_de=
v, struct drm_file *file_pri
>  	return ret;
>  }

[Severity: High]
Can qda_prime_fd_to_handle() and qda_ioctl_gem_create() hit the same
use-after-free when racing with qda_rpmsg_remove()?

drm_ioctl_kernel() only performs a point-in-time drm_dev_is_unplugged()
check before invoking driver callbacks and does not hold drm_unplug_srcu
across them.  Neither qda_prime_fd_to_handle() nor qda_ioctl_gem_create()
calls drm_dev_enter()/drm_dev_exit():

CPU0                              CPU1
                                  drm_ioctl_kernel()
                                    drm_dev_is_unplugged() =3D=3D false
qda_rpmsg_remove()
  drm_dev_unplug()
  qda_cb_unpopulate()
  qda_deinit_device()
    kfree(mem_mgr->devices)
    mutex_destroy(&assignment_lock)
    mutex_destroy(&qdev->import_lock)
  devres_release_all()
    kfree(qdev->iommu_mgr)
                                    qda_prime_fd_to_handle()
                                      qda_memory_manager_assign_device()
                                        <-- use-after-free

An accel ioctl that passes drm_dev_is_unplugged() just before
qda_rpmsg_remove() runs is not drained by drm_dev_unplug(), leading to
use-after-free on qdev->iommu_mgr and mem_mgr->devices and locking
destroyed mutexes.

> =20
> +/**
> + * qda_prime_import_dmabuf() - Import a DMA-BUF without installing a han=
dle
> + * @drm_dev: DRM device
> + * @session: Session to import into
> + * @dma_buf: Buffer to import
> + *
> + * As qda_prime_fd_to_handle(), but stopping at the GEM object: a sessio=
n the
> + * legacy shim created has no DRM file to install a handle in. The calle=
r owns
> + * the returned reference.
> + *
> + * Return: The new GEM object on success, ERR_PTR on failure
> + */
> +struct drm_gem_object *qda_prime_import_dmabuf(struct drm_device *drm_de=
v,
> +					       struct qda_session *session,
> +					       struct dma_buf *dma_buf)
> +{
> +	struct qda_dev *qdev =3D qda_dev_from_drm(drm_dev);
> +	struct drm_gem_object *gem_obj;
> +	int ret;
> +
> +	ret =3D qda_memory_manager_assign_device(qdev->iommu_mgr, session);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	guard(mutex)(&qdev->import_lock);
> +
> +	qdev->importing_session =3D session;
> +	gem_obj =3D qda_gem_prime_import(drm_dev, dma_buf);
> +	qdev->importing_session =3D NULL;
> +
> +	return gem_obj;
> +}

[Severity: Medium]
Does qda_prime_import_dmabuf() need to hold the device-wide
qdev->import_lock?

qdev->import_lock and qdev->importing_session only exist for
qda_prime_fd_to_handle() because drm_gem_prime_fd_to_handle() does not
pass session into .gem_prime_import().  Here session is already an
argument, and qda_gem_prime_import() only reads qdev->importing_session
once to recover it.

Holding this single per-domain mutex across dma_buf_attach() and
dma_buf_map_sgt_unlocked() serializes all concurrent legacy FastRPC and
accel PRIME imports across independent sessions and context banks, unlike
fastrpc_map_attach() in the replaced driver.  Extracting an internal
helper that takes struct qda_session * directly lets
qda_prime_import_dmabuf() avoid qdev->import_lock.

[ ... ]

> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index cecb3753a9923..7f08da391742c 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c
> @@ -78,6 +78,9 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpdev)
>  {
>  	struct qda_dev *qdev =3D dev_get_drvdata(&rpdev->dev);
> =20
> +	/* Take the legacy nodes away first, so nothing new opens during teardo=
wn */
> +	qda_unregister_device(qdev);
> +
>  	/*
>  	 * Unplug before clearing @rpdev, so that nothing can observe the
>  	 * transport going away: the unplug stops new users from entering the

[Severity: Critical]
Does qda_cb_unpopulate() in qda_rpmsg_remove() detach the IOMMU domain
and clear dev->dma_iommu while exported DMA-BUFs still reference
iommu_dev->dev?

qda_cb_setup_device() holds a reference via get_device(cb_dev), which
only defers device_release().  qda_cb_unpopulate() still calls
of_platform_device_destroy() -> device_del(), firing
BUS_NOTIFY_REMOVED_DEVICE and running iommu_deinit_device(), which frees
group->default_domain and calls dev_clear_dma_iommu(dev).

After that, DMA API calls on iommu_dev->dev fall back to dma_direct_*
while gem_obj->dma_addr still holds an SMMU IOVA.  An unprivileged user
holding an O_RDWR DMA-BUF exported by legacy_alloc_dmabuf() across a DSP
restart or rpmsg remove can call mmap(), entering qda_gem_mmap_obj() ->
dma_direct_mmap() with no unplug check and mapping arbitrary physical RAM
derived from the IOVA read-write into userspace.

Closing a surviving buffer similarly calls qda_dma_free() ->
dma_direct_free() on the IOVA, passing a bogus struct page to
dma_free_contiguous() and corrupting the page allocator or panicking;
cross-device import also passes bogus pages through
qda_gem_get_sg_table() -> dma_direct_get_sgtable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D8
