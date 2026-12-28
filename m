Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7801D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1X63zwq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEBC210EAF7;
	Mon, 28 Dec 2026 06:02:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3215A10EAF7
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:02:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F020960DA1;
 Mon, 28 Dec 2026 06:02:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1EC1F000DA;
 Mon, 28 Dec 2026 06:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437733;
 bh=e6rArVLl0s2+vyS9RJ5oLRsjzoSnOUmv5jKJLNPHnNA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=P1X63zwqFOROSfMtuYi2X7C+hCpCTuLF/c1JZIlQwxar55Vru5q0j3L/BF6ctbns9
 9YhFdxjGkzfl3IL8pWS4gcanheCOd3CkAdobkm6BYIisGrKrvworXEIgfdssTcugLd
 cMzyjeJzQJB7wNDdwgzDcuOF4G6MFjgTgSbG6Pc1XxtdoyRp18lSkc/FfCa5m/qN9L
 0hgETulo4NEkxFTmG9RZMHJ28XSmVjZnOYpcblO1u0h+VCYM4HhEwP1Cd10a0IuGP+
 64JtR9aB1tMxG6CWX8ndTaKYevYbSdpJjOa7e160jxCX3pVVvY8bxJDSCBcheCan6d
 Iez7r4t4qlsmg==
Message-ID: <sashiko-outbox-290033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 16/26] accel/qda: Add DSP process creation and
 release to the legacy shim
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-16-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-16-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:02:13 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] accel/qda: qda_cb_unpopulate() breaks DMA/IOMMU state for live
  buffers
- [High] accel/qda: qda_shim_release() UAFs freed qdev->iommu_mgr after
  remove
- [High] accel/qda: repeated INIT_CREATE frees active DSP heap
  init_mem_gem_obj
- [High] accel/qda: qda_shim_ioctl() unplug TOCTOU UAFs qdev->iommu_mgr
  on remove
- [Medium] accel/qda: INIT_RELEASE targets QDA_ROOT_PD after failed
  INIT_CREATE
- [Medium] accel/qda: INIT_CREATE attrs checks break legacy ABI and
  UAPI/doc contracts
- [Medium] accel/qda: qda_shim_init_create() ignores args.file offset
  with filefd
- [Medium] accel/qda: UAF on qdev in put_work after
  legacy_session_destroy()
--

commit 201d323d0713d1a49ec95e9003c0b1ed2938a02c
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add DSP process creation and release to the legacy shim

This commit adds FASTRPC_IOCTL_INIT_CREATE and process release on file close
to the legacy FastRPC shim, routing them through the shared QDA process
creation and release helpers.

> diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda=
_fastrpc_shim.c
> index fde9dcf7940ba..18f2c63437ae1 100644
> --- a/drivers/accel/qda/qda_fastrpc_shim.c
> +++ b/drivers/accel/qda/qda_fastrpc_shim.c

[ ... ]

> @@ -102,6 +114,7 @@ static int qda_shim_release(struct inode *inode, stru=
ct file *file)
>  {
>  	struct qda_shim_file *sf =3D file->private_data;
> =20
> +	qda_legacy_ops_table.release(sf->session);
>  	qda_legacy_ops_table.session_destroy(sf->session);
>  	kfree(sf);

[Severity: High]
Can closing a /dev/fastrpc-* file after qda_rpmsg_remove() corrupt the page
allocator when freeing session->init_mem_gem_obj?

During rpmsg teardown, qda_rpmsg_remove() calls qda_cb_unpopulate(), which
synchronously invokes of_platform_device_destroy() on each context-bank
device even while open sessions still hold buffers allocated from it.
Despite the driver's get_device() reference, device_del() triggers
iommu_deinit_device() -> dev_clear_dma_iommu(dev) and frees the default
IOMMU domain.

When legacy_session_destroy() later frees session->init_mem_gem_obj via
qda_dma_free() -> dma_free_coherent(), dev->dma_iommu is already cleared, so
dma_free_attrs() routes to dma_direct_free() instead of iommu_dma_free().
dma_direct_free() then passes the IOMMU IOVA to dma_direct_to_page() and
dma_free_contiguous(), feeding bogus struct page pointers to the page
allocator while leaking the real backing pages.

[ ... ]

> +static long qda_shim_init_create(struct qda_shim_file *sf, void __user *=
argp)
> +{
> +	struct drm_gem_object *elf_obj =3D NULL;
> +	struct fastrpc_init_create args;
> +	int err;
> +
> +	if (copy_from_user(&args, argp, sizeof(args)))
> +		return -EFAULT;
> +
> +	if (qda_shim_session_rejected(sf, args.attrs & FASTRPC_MODE_UNSIGNED_MO=
DULE))
> +		return -ECONNREFUSED;

[Severity: Medium]
Does forwarding args.attrs into qda_fastrpc_prepare_args_init_create() break
unprivileged legacy unsigned-PD callers that set additional process flags?

Unlike drivers/misc/fastrpc.c, qda_fastrpc_prepare_args_init_create()
requires CAP_SYS_ADMIN for any bit outside QDA_INIT_ATTR_UNPRIVILEGED, so
unprivileged unsigned-PD clients using FASTRPC_MODE_DEBUG,
FASTRPC_MODE_PTRACE, FASTRPC_MODE_CRC, or FASTRPC_MODE_ADAPTIVE_QOS now fail
with -EPERM.

In addition, qda_fastrpc_prepare_args_init_create() has an empty
CAP_SYS_ADMIN branch that forwards arbitrary unknown attrs bits to the DSP
and returns -EPERM instead of -EINVAL for unprivileged callers, contradicti=
ng
include/uapi/drm/qda_accel.h.  Documentation/accel/qda/qda.rst also
contradicts both this commit message and the code by stating that signed
process creation depends on device node permissions rather than a capabilit=
y.

[ ... ]

> +	if (args.filelen && args.filefd) {
> +		elf_obj =3D shim_import_fd(sf->session, args.filefd);
> +		if (IS_ERR(elf_obj))
> +			return PTR_ERR(elf_obj);
> +	}
> +
> +	err =3D qda_legacy_ops_table.init_create(sf->session, elf_obj, args.fil=
elen, args.attrs,
> +					       args.siglen);

[Severity: Medium]
Should qda_shim_init_create() honor or reject a non-zero args.file offset
when args.filefd is provided?

In drivers/misc/fastrpc.c, fastrpc_init_create_process() passes init.file
alongside init.filefd so fastrpc_get_args() computes the VMA offset inside
the mapped DMA-BUF, matching what qda_fastrpc_invoke_legacy() does for
legacy invokes.  Here args.file is never passed down, leaving
ctx->args[2].offset at 0, so a legacy caller placing the ELF image at a
non-zero offset in a DMA-BUF will silently hand the DSP bytes starting at
offset 0.

[ ... ]

> @@ -210,6 +267,8 @@ static long qda_shim_dispatch(struct qda_shim_file *s=
f, unsigned int cmd, void _
>  	switch (cmd) {
>  	case FASTRPC_IOCTL_ALLOC_DMA_BUFF:
>  		return qda_shim_alloc_dma_buf(sf, argp);
> +	case FASTRPC_IOCTL_INIT_CREATE:
> +		return qda_shim_init_create(sf, argp);
>  	case FASTRPC_IOCTL_INVOKE:
>  		return qda_shim_invoke(sf, argp);

[Severity: High]
Can qda_shim_init_create() race with qda_rpmsg_remove() and use-after-free
qdev->iommu_mgr?

qda_shim_ioctl() only performs a point-in-time drm_dev_is_unplugged() check
instead of holding drm_dev_enter()/drm_dev_exit(), so drm_dev_unplug() in
qda_rpmsg_remove() does not wait for in-flight shim ioctls:

CPU0                              CPU1
qda_shim_ioctl()
  drm_dev_is_unplugged() -> false
  qda_shim_init_create()
    copy_from_user()
                                  qda_rpmsg_remove()
                                    drm_dev_unplug()
                                    qda_deinit_device()
                                      qda_memory_manager_exit()
                                      xa_destroy(&qdev->ctx_xa)
                                    devres_release_all()
                                      kfree(qdev->iommu_mgr)
    shim_import_fd()
      qda_prime_import_dmabuf()
        qda_memory_manager_assign_device()
          mutex_lock(&mem_mgr->assignment_lock)  <-- use-after-free

Wrapping device access in drm_dev_enter()/drm_dev_exit() would prevent
qda_rpmsg_remove() from tearing down iommu_mgr, import_lock, and ctx_xa
while an ioctl is active.

[ ... ]

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index 0f97067d44990..a6dfacb6e588a 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
> @@ -158,17 +158,36 @@ int qda_ioctl_invoke(struct drm_device *dev, void *=
data, struct drm_file *file_p

[ ... ]

> +int qda_session_init_create(struct qda_session *session, struct qda_init=
_create_args *create)
> +{
> +	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session=
);
>  }

[Severity: High]
Can a second INIT_CREATE on the same file free the live DSP process heap
session->init_mem_gem_obj while the DSP is still running on it?

Nothing serializes QDA_FASTRPC_RMID_INIT_CREATE per session or rejects a
repeat call when session->init_mem_gem_obj is already set, and
qda_fastrpc_invoke() unconditionally calls qda_session_set_init_mem() after
qda_fastrpc_invoke_common() even when err is non-zero.  Because
qda_session_set_init_mem() swaps the pointer with xchg() and immediately
drops the previous reference via drm_gem_object_put(), a failing or
concurrent second INIT_CREATE unmaps and calls dma_free_coherent() on the
active process heap, triggering SMMU faults or a DSP crash.

[ ... ]

> -int qda_release_dsp_process(struct qda_dev *qdev, struct qda_session *se=
ssion)
> +int qda_release_dsp_process(struct qda_session *session)
>  {
>  	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
>  }

[Severity: Medium]
Does qda_release_dsp_process() send INIT_RELEASE to QDA_ROOT_PD instead of
QDA_USER_PD after a failed INIT_CREATE?

When QDA_FASTRPC_RMID_INIT_CREATE fails (for example, interrupted with
-ERESTARTSYS after the DSP has already mapped the heap), qda_fastrpc_invoke=
()
still records init_mem_gem_obj on the session so close will issue
INIT_RELEASE, but only updates session->pd to QDA_USER_PD when !err.
qda_fastrpc_prepare_args() then initializes ctx->pd from session->pd (still
QDA_ROOT_PD) and does not override it for QDA_FASTRPC_RMID_INIT_RELEASE, so
the user-PD process is never torn down before qda_session_release() unmaps
and frees init_mem_gem_obj.

[ ... ]

> diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_l=
egacy_ops.c
> index 74ee4995350e2..0fb52c48e72be 100644
> --- a/drivers/accel/qda/qda_legacy_ops.c
> +++ b/drivers/accel/qda/qda_legacy_ops.c
> @@ -38,6 +39,46 @@ static void legacy_session_destroy(struct qda_session =
*session)
>  	drm_dev_put(drm_dev);
>  }

[Severity: Medium]
Can ctx->put_work use-after-free qdev after legacy_session_destroy() drops
the drm_dev reference?

legacy_session_destroy() calls drm_dev_put(drm_dev) immediately after
qda_session_put(session) even when an in-flight qda_fastrpc_invoke_ctx
(such as an INIT_RELEASE that timed out in qda_shim_release()) still holds a
session reference and a raw ctx->qdev pointer:

CPU0                              CPU1 / kworker
qda_shim_release()
  legacy_release() -> -ETIMEDOUT
  legacy_session_destroy()
    qda_session_put(session)
    drm_dev_put(drm_dev)
                                  qda_rpmsg_cb()
                                    qda_fastrpc_claim_response()
                                    schedule_work(&ctx->put_work)
                                    drm_dev_exit()
qda_rpmsg_remove()
  drm_dev_unplug()
  qda_fastrpc_flush_pending()
  qda_deinit_device()
  devres_release_all()
    drm_dev_put() -> frees qdev
                                  qda_fastrpc_context_put_wq()
                                    qda_fastrpc_context_free()
                                      xa_erase(&ctx->qdev->ctx_xa, ...)
                                        <-- use-after-free

Tying the drm_dev reference to qda_session_release() (or the invocation
context lifetime) would keep qdev alive until put_work finishes.

[ ... ]

> +static int legacy_release(struct qda_session *session)
> +{
> +	/* Only a session that created a process has one to release */
> +	if (!READ_ONCE(session->init_mem_gem_obj))
> +		return 0;
> +
> +	return qda_release_dsp_process(session);
> +}

[Severity: High]
Can legacy_release() use-after-free qdev->iommu_mgr when a /dev/fastrpc-*
file is closed after qda_rpmsg_remove()?

qdev->iommu_mgr is allocated with devm_kzalloc(qdev->dev, ...) in
qda_init_device(), so once qda_rpmsg_remove() runs qda_deinit_device() and
returns, devres_release_all() frees qdev->iommu_mgr and qdev->ctx_xa is
already destroyed.  Because legacy_release() skips any unplug check,
qda_release_dsp_process() runs qda_fastrpc_context_alloc() on the destroyed
ctx_xa and qda_fastrpc_prepare_args_release_process() -> alloc_kernel_gem()
-> qda_memory_manager_assign_device() locks mem_mgr->assignment_lock inside
the freed qdev->iommu_mgr before qda_rpmsg_send_msg() ever checks
drm_dev_enter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D16
