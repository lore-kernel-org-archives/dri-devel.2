Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB36606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7GQIwtH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F0F410EAB0;
	Mon, 28 Dec 2026 05:58:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EEA510EAB0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:58:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D5F18401A0;
 Mon, 28 Dec 2026 05:58:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D341F000D9;
 Mon, 28 Dec 2026 05:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437513;
 bh=H/4b1LibkrmU6YUjCfCrnOhH+SpLeTJrkzc6Owhzcow=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=X7GQIwtHZKpiKXnuwoFFcK/mj16CuRrKPofI/O0Vb6M76XIf2Dc6TOsgJwIGhI5uc
 1h5pPzDp9yvG2RzugvrtLbr5XcyeFDS8C7NKr38fv5QuUXpTamom5DN0X7WqwOeLxW
 gZTLZhGn/wLDo0yR5hLWvEjqoKZNTIYbOpQxTYpGXY4fw7iQbzHU7ntpKMMqtrtZfV
 PiM2canJ8N9RQFS771ivD/g/HebQUquH2g3zoQhSI+48WNfUmFQEhZr0BjJgTZdWhL
 mw1zRF6wEdNk3FmsK9zTePcPj4/bApSf0zNBjN69wu8frIXg6LkKqmnRakYn/ZJkMA
 kwcaW6IQl7I1g==
Message-ID: <sashiko-outbox-290028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/26] accel/qda: Add the invocation ioctl and
 teardown on unplug
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-13-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-13-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:58:33 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] accel/qda: -ERESTARTSYS from qda_fastrpc_invoke_common()
  duplicates RPCs
- [High] accel/qda: qda_fastrpc_cleanup_handlelist() deletes userspace
  GEM handles
- [High] accel/qda: qda_fastrpc_invoke_common() returns raw DSP retval
  from ioctl
- [High] accel/qda: hardirq deadlock on qdev->ctx_xa.xa_lock
- [High] accel/qda: use-after-free of iommu_mgr and ctx_xa on unplug
  during invoke
- [High] accel/qda: unflushed ctx put_work and missing drm_dev ref cause
  qdev UAF
- [High] accel/qda: qda_cb_unpopulate() tears down IOMMU domains before
  DMA frees
- [Medium] accel/qda: qda_create_cb_device() leaves coherent_dma_mask at
  32 bits
- [Medium] accel/qda: unconditional schedule_work() in qda_rpmsg_cb()
  hurts RPC pooling
- [Medium] accel/qda: qda_gem_dsp_addr() truncates stream ID on 32-bit
  dma_addr_t
- [Medium] accel/qda: DRM_IOCTL_QDA_REMOTE_INVOKE uses DRM_IOWR instead
  of DRM_IOW
- [Medium] accel/qda: unvalidated attr and unused args fields in remote
  invoke ioctl
- [Low] accel/qda: data race on ctx->ctxid between alloc and
  claim_response
- [Low] accel/qda: O(N^2) XArray rescan from 0 in
  qda_fastrpc_flush_pending()
--

commit 399a5d53d5c46e57e5786cc7fbdf66ed94f047d8
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add the invocation ioctl and teardown on unplug

This commit exposes DRM_IOCTL_QDA_REMOTE_INVOKE to run FastRPC methods on
the DSP and adds qda_fastrpc_flush_pending() to fail in-flight invocations
when the RPMsg device is removed.

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index 8badcfe513f5e..b460aa5c79852 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> +	do {
> +		ctx =3D NULL;
> +
> +		scoped_guard(spinlock_irqsave, &qdev->ctx_xa.xa_lock) {
> +			struct qda_fastrpc_invoke_ctx *entry;
> +
> +			xa_for_each(&qdev->ctx_xa, idx, entry) {
> +				if (!entry->send_ref_held)
> +					continue;
> +
> +				/*
> +				 * Claim it here, under the same lock the lookup
> +				 * ran under, so the invocation cannot be freed
> +				 * between being found and being completed.
> +				 */
> +				entry->send_ref_held =3D false;
> +				ctx =3D entry;
> +				break;
> +			}
> +		}
> +
> +		if (!ctx)
> +			break;
> +
> +		ctx->retval =3D -EPIPE;
> +		complete(&ctx->work);
> +		kref_put(&ctx->refcount, qda_fastrpc_context_free);
> +	} while (true);

[Severity: Low]
Can this loop use xa_for_each_start() with an advancing index instead of
restarting from 0 on every iteration?

When a waiter is still sleeping in qda_rpmsg_wait_for_rsp(), kref_put()
only drops ctx->refcount from 2 to 1 and leaves the entry in ctx_xa, so
restarting from 0 rescans all already-handled entries under the
IRQ-disabled xarray lock in O(N^2) time.  Because drm_dev_unplug() has
already prevented new sends, resuming from idx + 1 visits each entry at
most once.

[ ... ]

> +int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_i=
nvoke_ctx *ctx)
> +{
> +	struct qda_msg msg =3D {};
> +	int err;
> +
> +	err =3D qda_fastrpc_invoke_pack(ctx, &msg);
> +	if (err)
> +		return err;

[Severity: Medium]
Does qda_create_cb_device() leave dev->coherent_dma_mask at 32 bits for the
buffers allocated here?

qda_create_cb_device() calls dma_set_mask(&pdev->dev, DMA_BIT_MASK(dma_bits=
))
instead of dma_set_mask_and_coherent().  Because platform_device_alloc()
points dev->dma_mask at pdev->platform_dma_mask separately from
dev->coherent_dma_mask, coherent allocations through qda_dma_alloc() ->
dma_alloc_coherent() stay capped at 32-bit IOVAs instead of the 34-bit
space configured on Kaanapali CDSP.

[Severity: Medium]
Can qda_gem_dsp_addr(), called via qda_fastrpc_invoke_pack() ->
qda_fastrpc_get_args(), truncate the stream ID on 32-bit kernels?

qda_soc_sid_offset() places the stream ID at bit 32 or bit 56, but
qda_gem_dsp_addr() returns dma_addr_t rather than u64.  When
CONFIG_ARCH_DMA_ADDR_T_64BIT is disabled (allowed by DRM_ACCEL_QDA's
dependency on ARCH_QCOM || COMPILE_TEST), the upper 32 bits are dropped
before populating the 64-bit wire fields.

> +	err =3D qda_rpmsg_send_msg(qdev, &msg);
> +	if (err)
> +		return err;
> +
> +	err =3D qda_rpmsg_wait_for_rsp(ctx);
> +	if (err)
> +		return err;

[Severity: High]
Will returning -ERESTARTSYS from qda_rpmsg_wait_for_rsp() cause the kernel
to re-run the ioctl and send a duplicate RPC?

qda_rpmsg_wait_for_rsp() calls wait_for_completion_interruptible(), and
qda_fastrpc_invoke() drops the caller reference and propagates -ERESTARTSYS
out of drm_ioctl() without saving the in-flight context.  On a restartable
signal (or SIGSTOP/SIGCONT, ptrace, or suspend freezer), the syscall exit
path restarts the ioctl from scratch and transmits a second RPC while the
first is still running and DMA-writing the same output buffers.

If the goal is only to keep callers killable, wait_for_completion_killable()
avoids spurious restarts; otherwise -ERESTARTSYS should be translated to
-EINTR or the in-flight context saved and resumed on re-entry.

> +	/* Ensure the results written by the DSP are visible before reading */
> +	dma_rmb();
> +
> +	err =3D ctx->retval;
> +	if (err) {
> +		drm_dbg_driver(&qdev->drm_dev, "DSP returned status %d\n", ctx->retval=
);
> +		return err;
> +	}

[Severity: High]
Should ctx->retval be translated to a standard negative errno instead of
being returned raw from the ioctl?

qda_rpmsg_cb() copies the 32-bit resp_msg->retval straight into
ctx->retval, which contradicts Documentation/accel/qda/qda.rst and the
kernel-doc here.  Positive FastRPC AEE error codes return positive from
ioctl() so userspace treats failures as success, and a value in [-516, -512]
injects kernel-internal error codes such as -ERESTARTSYS or -ENOIOCTLCMD
into vfs_ioctl() and syscall exit.

> +	qda_fastrpc_cleanup_handlelist(ctx);

[Severity: High]
Should qda_fastrpc_cleanup_handlelist() be deleting userspace GEM handles
from ctx->session->file?

GEM handles are owned by userspace and closed via DRM_IOCTL_GEM_CLOSE or fd
close, and neither qda_accel.h nor qda.rst documents that
DRM_IOCTL_QDA_REMOTE_INVOKE deletes them.  Silently removing handles lets a
misbehaving DSP close arbitrary GEM handles on the session and creates a
handle-recycling hazard in multithreaded clients when another thread's new
handle reuses the deleted ID.

In addition, qda_fastrpc_cleanup_handlelist() reads DMA-coherent
handlelist[i] twice without READ_ONCE() while truncating the upper 32 bits,
and the early return on non-zero ctx->retval above skips cleanup entirely.

[ ... ]

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index 3f1415177ce22..e7993c3ae7c5b 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c

[ ... ]

> +static int qda_fastrpc_invoke(void *data, struct qda_session *session)
> +{
> +	struct qda_dev *qdev =3D session->qda_dev;
> +	struct qda_fastrpc_invoke_ctx *ctx;
> +	int err;
> +
> +	ctx =3D qda_fastrpc_context_alloc(qdev);
> +	if (IS_ERR(ctx))
> +		return PTR_ERR(ctx);

[Severity: High]
Can calling qda_fastrpc_context_alloc() and qda_fastrpc_context_free() from
process context deadlock against qda_rpmsg_cb() in hardirq context?

On Qualcomm transports such as qcom_glink_smem, the RPMsg callback runs in
hardirq context and qda_fastrpc_claim_response() acquires
qdev->ctx_xa.xa_lock with spinlock_irqsave.  However, qda_alloc_device()
initializes ctx_xa without XA_FLAGS_LOCK_IRQ, and qda_fastrpc_context_alloc=
()
and qda_fastrpc_context_free() call xa_alloc_cyclic() and xa_erase() with
IRQs enabled:

qda_fastrpc_context_alloc()
  xa_alloc_cyclic(&qdev->ctx_xa, ...)   /* locks xa_lock, IRQs enabled */
  <hardirq>
    qcom_glink_smem_intr()
      ...
        qda_rpmsg_cb()
          qda_fastrpc_claim_response()
            spin_lock_irqsave(&qdev->ctx_xa.xa_lock)  <-- spins forever

Initializing ctx_xa with XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_IRQ and using
xa_alloc_cyclic_irq() and xa_erase_irq() avoids the hardirq lock inversion.

[Severity: Low]
Is there a data race on ctx->ctxid between qda_fastrpc_context_alloc() and
qda_fastrpc_claim_response()?

qda_fastrpc_context_alloc() inserts ctx into qdev->ctx_xa via
xa_alloc_cyclic() and then writes ctx->ctxid after releasing ctx_xa.xa_lock:

CPU0                              CPU1 (<hardirq>)
qda_fastrpc_context_alloc()
  xa_alloc_cyclic(&qdev->ctx_xa)
                                  qda_fastrpc_claim_response()
                                    lock(&qdev->ctx_xa.xa_lock)
                                    xa_load(&qdev->ctx_xa, id)
  ctx->ctxid =3D ...                  read ctx->ctxid  <-- data race

If a stale or spurious response arrives for a recycled context ID in that
window, qda_fastrpc_claim_response() reads ctx->ctxid before checking
ctx->send_ref_held.  Checking ctx->send_ref_held first or assigning
ctx->ctxid under ctx_xa.xa_lock eliminates the race.

> +	err =3D qda_fastrpc_prepare_args(ctx, session, data);
> +	if (err)
> +		goto out_put;

[Severity: Medium]
Should qda_fastrpc_prepare_args_invoke() reject non-zero args[i].attr and
non-zero invoke_args->args when nscalars is 0?

Documentation/accel/qda/qda.rst states that unused UAPI fields must be
zero and rejected with -EINVAL, and no attr flags are currently defined in
struct drm_qda_fastrpc_invoke_args.  Silently ignoring non-zero values
prevents future kernels from assigning meaning to attr bits without
breaking existing userspace.

> +	err =3D qda_fastrpc_invoke_common(qdev, ctx);
> +
> +out_put:
> +	kref_put(&ctx->refcount, qda_fastrpc_context_free);

[Severity: Medium]
Does unconditionally scheduling ctx->put_work in qda_rpmsg_cb() defeat
session->msg_buf_pool reuse on back-to-back invocations?

qda_rpmsg_cb() calls complete(&ctx->work) and then unconditionally queues
ctx->put_work on system_wq even when ctx->refcount is 2.  When the woken
caller runs kref_put() here before the kworker runs, refcount only drops
from 2 to 1, so qda_fastrpc_context_free() does not return ctx->msg_gem_obj
to session->msg_buf_pool before returning to userspace and the next invoke
falls back to qda_gem_create_object() and dma_alloc_coherent().

Calling refcount_dec_not_one(&ctx->refcount.refcount) after complete() in
qda_rpmsg_cb() and scheduling put_work only when it returns false avoids
the per-RPC workqueue wakeup and lets the caller return the buffer inline.

[Severity: High]
Can qda_fastrpc_invoke() race with qda_rpmsg_remove() and use qdev->ctx_xa
and qdev->iommu_mgr after they are destroyed?

drm_ioctl_kernel() only checks drm_dev_is_unplugged() without holding
drm_dev_enter(), and qda_fastrpc_invoke() only enters drm_dev_enter()
inside qda_rpmsg_send_msg().  Because qdev->iommu_mgr is devm-allocated and
qda_rpmsg_remove() calls qda_deinit_device() immediately after
qda_fastrpc_flush_pending(), an ioctl thread outside drm_dev_enter() can
touch destroyed state:

CPU0                              CPU1
qda_ioctl_invoke()
  qda_fastrpc_prepare_args()
    copy_from_user()              qda_rpmsg_remove()
                                    drm_dev_unplug(&qdev->drm_dev)
                                    qda_fastrpc_flush_pending(qdev)
                                    qda_deinit_device(qdev)
                                      qda_memory_manager_exit(iommu_mgr)
                                      xa_destroy(&qdev->ctx_xa)
  qda_fastrpc_invoke_pack()
    qda_gem_create_object()
      mutex_lock(&assignment_lock)  <-- use-after-free

A waiter woken by qda_fastrpc_flush_pending() has the same race when
qda_fastrpc_context_free() calls xa_erase() after xa_destroy(&qdev->ctx_xa).

[ ... ]

> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index a99ca8fc28e79..7cf522b42afb0 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c
> @@ -189,6 +189,7 @@ static void qda_rpmsg_remove(struct rpmsg_device *rpd=
ev)
>  	 */
>  	drm_dev_unplug(&qdev->drm_dev);
>  	qdev->rpdev =3D NULL;
> +	qda_fastrpc_flush_pending(qdev);
>  	qda_cb_unpopulate(qdev);
>  	qda_deinit_device(qdev);
>  }

[Severity: High]
Can a queued ctx->put_work run after qda_rpmsg_remove() returns and free
qdev out from under it?

qda_rpmsg_cb() clears send_ref_held, schedules ctx->put_work on system_wq,
and immediately exits drm_dev_enter().  Neither qda_fastrpc_context_alloc()
nor drm_gem_object_init() holds a drm_dev reference, and qda_rpmsg_remove()
never flushes pending put_work items:

CPU0                              kworker
qda_ioctl_invoke() returns
close(accel_fd) -> drm_dev_put()
qda_rpmsg_remove()
  drm_dev_unplug(&qdev->drm_dev)
  qda_fastrpc_flush_pending(qdev) /* skips entry: send_ref_held =3D=3D fals=
e */
  qda_deinit_device(qdev)
    xa_destroy(&qdev->ctx_xa)
devres_release_all()
  drm_dev_put() -> frees qdev
                                  qda_fastrpc_context_put_wq()
                                    qda_fastrpc_context_free()
                                      xa_erase(&qdev->ctx_xa, ...)
                                        <-- use-after-free

The subsequent drm_gem_object_put() in qda_fastrpc_context_free() also
dereferences the freed drm_device->vma_offset_manager.

[Severity: High]
Does qda_cb_unpopulate() tear down the context bank IOMMU domains while
DMA buffers allocated on those devices are still alive?

qda_rpmsg_remove() calls qda_cb_unpopulate() right after waking pending
waiters, before those callers, queued put_work items, or open sessions have
freed their qda_gem_obj buffers.  Although qda_cb_setup_device() takes a
get_device() reference, of_platform_device_destroy() runs device_del() ->
iommu_deinit_device(), which frees group->default_domain and clears
dev->dma_iommu.

When qda_dma_free() later calls dma_free_coherent() on that device,
dma_free_attrs() sees use_dma_iommu(dev) =3D=3D false and routes the IOMMU =
IOVA
into dma_direct_free(), passing a bogus struct page to
dma_free_contiguous() and corrupting memory.

> diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
> index 8149886cb56b9..13a702a28afe2 100644
> --- a/include/uapi/drm/qda_accel.h
> +++ b/include/uapi/drm/qda_accel.h
> @@ -15,6 +15,7 @@ extern "C" {
>  #define DRM_QDA_QUERY			0x00
>  #define DRM_QDA_GEM_CREATE		0x01
>  #define DRM_QDA_GEM_MMAP_OFFSET		0x02
> +#define DRM_QDA_REMOTE_INVOKE		0x03
> =20
>  #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
>  					 struct drm_qda_query)
> @@ -22,6 +23,8 @@ extern "C" {
>  					 struct drm_qda_gem_create)
>  #define DRM_IOCTL_QDA_GEM_MMAP_OFFSET	DRM_IOWR(DRM_COMMAND_BASE + DRM_QD=
A_GEM_MMAP_OFFSET, \
>  					 struct drm_qda_gem_mmap_offset)
> +#define DRM_IOCTL_QDA_REMOTE_INVOKE	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_=
REMOTE_INVOKE, \
> +					 struct drm_qda_invoke_args)

[Severity: Medium]
Should DRM_IOCTL_QDA_REMOTE_INVOKE use DRM_IOW instead of DRM_IOWR?

struct drm_qda_invoke_args is documented as input-only and qda_ioctl_invoke=
()
never writes to it.  Encoding IOC_OUT in the permanent ioctl number causes
drm_ioctl() to run an unnecessary copy_to_user() on every call and return
-EFAULT after the DSP method has already run if userspace passes a read-only
struct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D13
