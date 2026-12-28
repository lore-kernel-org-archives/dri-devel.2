Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A975F606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6tMeaZ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1274510EA64;
	Mon, 28 Dec 2026 05:55:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5F9110EA64
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:54:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AD0A0436EB;
 Mon, 28 Dec 2026 05:54:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0F21F000DA;
 Mon, 28 Dec 2026 05:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437299;
 bh=+41XMaZYx0TeJO6P0YXlLXIUdzU8auUe1WZr4Nsufww=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q6tMeaZ39p+Z2jefu+MUeND7u7G+dIMSEDPS4LYoESZ159Y388N3jsD5OgP+/ykYs
 XzsCx8ale+ofsbqOVL/cHamLLEepfgQqp3sFr4J6kOm7XRkR26vbqaZn+isFDlSlwI
 OIkzi0jGrskAc40Ilb+Zgq/KnQKAxeR7ttS+qkk97u31cYsvIZAUnCuqjP2XuzJLvi
 rtKlC9KD2c6y8ARtZNsAINFzofvfjloXCH17Vk/EucmSDa4dsMf7AncLVD9ifywSJ1
 WEn2OJMaGopYxlmPsS3NtqzhjtO9MLrRu0Pw65P9HQKph0J2leWH3TEoUENInVTRaW
 zsKX3VNme/S2w==
Message-ID: <sashiko-outbox-290019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/26] accel/qda: Add invocation argument validation
 and packing
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-12-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-12-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:54:58 +0000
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
- [High] accel/qda: qda_fastrpc_cleanup_handlelist() deletes userspace
  GEM handles
- [High] accel/qda: IRQ-unsafe ctx_xa locking deadlocks against hardirq
  qda_rpmsg_cb()
- [High] accel/qda: missing drm_device ref on qda_session causes UAF on
  teardown
- [High] accel/qda: qda_rpmsg_remove() destroys ctx_xa without flushing
  put_work
- [Medium] accel/qda: 32-bit session_id_seq wraps to negative, zero, and
  active IDs
- [Medium] accel/qda: msg_buf_pool permanently misses for larger
  invocations once full
- [Medium] accel/qda: qda_gem_dsp_addr() truncates stream ID via
  dma_addr_t return
- [Medium] accel/qda: unvalidated drm_qda_fastrpc_invoke_args.attr
  breaks UAPI
- [Low] accel/qda: qda_postclose() leaves dangling session->file after
  drm_file_free()
- [Low] accel/qda: blocking GFP_KERNEL alloc under msg_buf_pool_lock per
  invoke
--

commit 918c5e3af1773886f623ea78b1b4b4d94c639c97
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add invocation argument validation and packing

This commit adds FastRPC invocation argument validation, payload packing,
handle-list cleanup, per-session invoke header buffer pooling, and
reference counting for struct qda_session so sessions outlive closed files
while invocations remain in flight.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 6955b98e18b0e..2bc9fc5ab0cb9 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -30,6 +33,14 @@ struct qda_session *qda_session_alloc(struct qda_dev *=
qdev)
>  		return ERR_PTR(-ENOMEM);
> =20
>  	session->qda_dev =3D qdev;
> +	/*
> +	 * Wraps after 2^31 sessions on one device, which no real workload
> +	 * reaches: a session lasts as long as the file it was opened on.
> +	 */
> +	session->remote_session_id =3D atomic_inc_return(&qdev->session_id_seq);

[Severity: Medium]
Can an unprivileged user wrap session_id_seq into negative values, zero,
or another active session's ID?

Opening and closing an idle accel or fastrpc fd only allocates and frees
struct qda_session locally with no DSP RPC or context-bank assignment, so
a tight open()/close() loop can advance the 32-bit atomic counter past
2^31 into negative IDs, wrap through 0 (reserved for kernel-internal
FastRPC requests), and collide with long-lived sessions of other users.

Using an IDA such as ida_alloc_range(&qdev->session_ida, 1, INT_MAX,
GFP_KERNEL) and freeing the ID in qda_session_release() would keep
remote_session_id positive and unique among active sessions.

[ ... ]

> -void qda_session_free(struct qda_session *session)
> +static void qda_session_release(struct kref *ref)
>  {
> +	struct qda_session *session =3D container_of(ref, struct qda_session, r=
ef);
> +
> +	qda_session_msg_buf_pool_destroy(session);
> +
>  	if (session->assigned_iommu_dev)
>  		qda_memory_manager_release_device(session->assigned_iommu_dev);
> =20
> +	mutex_destroy(&session->msg_buf_pool_lock);
>  	kfree(session);
>  }

[Severity: High]
Does qda_session_alloc() need to take a drm_dev_get() reference so qdev
outlives every session and its pooled GEM buffers?

Neither qda_session_alloc() nor qda_fastrpc_context_alloc() holds a
reference on qdev->drm_dev.  On file close, drm_release_noglobal() and
legacy_session_destroy() drop the file's drm_device reference immediately
even when an in-flight invocation still holds session->ref.

CPU0                              kworker
qda_rpmsg_cb()
  ctx->send_ref_held =3D false
  complete(&ctx->work)
  schedule_work(&ctx->put_work)
  drm_dev_exit()
close() -> qda_postclose()
  qda_session_put(session)
drm_release_noglobal()
  drm_dev_put(dev)
qda_rpmsg_remove()
  drm_dev_unplug()
  devm_drm_dev_init_release()
    kfree(qdev)
                                  qda_fastrpc_context_put_wq()
                                    qda_fastrpc_context_free()
                                      xa_erase(&ctx->qdev->ctx_xa, ...)
                                      <-- use-after-free
                                      qda_session_put(ctx->session)
                                        qda_session_release()
                                          drm_gem_object_put(...)
                                            drm_gem_free_mmap_offset()
                                            <-- use-after-free

In drm_gem_free_mmap_offset(), drm_vma_offset_remove() dereferences the
freed obj->dev->vma_offset_manager.  Taking drm_dev_get(&qdev->drm_dev)
in qda_session_alloc() and dropping it at the end of
qda_session_release() (after destroying the pooled buffers) would keep
qdev alive for the lifetime of the session.

[ ... ]

>  static void qda_postclose(struct drm_device *dev, struct drm_file *file)
>  {
> -	qda_session_free(file->driver_priv);
> +	qda_session_put(file->driver_priv);
>  }

[Severity: Low]
Should qda_postclose() clear session->file before dropping the session
reference, and is the commit message accurate about keeping the handle
table alive?

In drm_file_free(), the DRM core calls drm_gem_release() (destroying
file->object_idr) before invoking postclose(), and frees struct drm_file
immediately afterward regardless of qda_session's refcount.  Leaving
session->file set leaves a dangling pointer whenever an invocation
outlives file close, and contradicts the commit message claim that
holding the session keeps the handle table around for
qda_fastrpc_cleanup_handlelist().

[ ... ]

> @@ -103,6 +139,7 @@ struct qda_dev *qda_alloc_device(struct device *dev)
>  	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
>  	qdev->ctx_next =3D 1;
>  	atomic64_set(&qdev->ctx_seq, 0);
> +	atomic_set(&qdev->session_id_seq, 0);
> =20
>  	return qdev;
>  }

[Severity: High]
Can ctx_xa deadlock against hardirq delivery of qda_rpmsg_cb()?

On Qualcomm platforms, GLINK SMEM and SMD invoke rpmsg endpoint callbacks
from hardirq context, where qda_rpmsg_cb() -> qda_fastrpc_claim_response()
takes ctx_xa.xa_lock with spin_lock_irqsave().  However, ctx_xa is
initialized without XA_FLAGS_LOCK_IRQ, and qda_fastrpc_context_alloc()
and qda_fastrpc_context_free() call xa_alloc_cyclic() and xa_erase(),
which acquire xa_lock with IRQs enabled:

qda_fastrpc_context_alloc()
  xa_alloc_cyclic(&qdev->ctx_xa, ...)
    xa_lock(&qdev->ctx_xa)  (IRQs enabled)
    <hardirq>
      qcom_glink_smem_intr()
        ...
          qda_rpmsg_cb()
            qda_fastrpc_claim_response()
              spin_lock_irqsave(&qdev->ctx_xa.xa_lock)
              <-- spins forever

Initializing ctx_xa with XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_IRQ and using
xa_alloc_cyclic_irq() and xa_erase_irq() avoids this deadlock.

[ ... ]

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index cc8f4c374e8cf..8badcfe513f5e 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> +static void setup_pages_from_gem_obj(struct qda_gem_obj *qda_gem_obj,
> +				     struct qda_phy_page *pages)
> +{
> +	/* The DSP needs the stream ID folded in; see qda_gem_dsp_addr() */
> +	pages->addr =3D qda_gem_dsp_addr(qda_gem_obj);
> +	pages->size =3D qda_gem_obj->size;
> +}

[Severity: Medium]
Does qda_gem_dsp_addr() truncate the stream ID when dma_addr_t is 32 bits?

DRM_ACCEL_QDA depends on ARCH_QCOM || COMPILE_TEST without requiring
64BIT or ARCH_DMA_ADDR_T_64BIT, so dma_addr_t can be 32 bits on 32-bit
ARM Qualcomm builds.  Because qda_soc_sid_offset() shifts the stream ID
to bit 32 or bit 56, returning dma_addr_t from qda_gem_dsp_addr() strips
the stream ID from pages->addr, rpra[i].buf.addr, and msg->phys, causing
the DSP to access stream ID 0 instead of the session's context bank.

Changing qda_gem_dsp_addr() to return u64 avoids the truncation.

[ ... ]

> +void qda_fastrpc_cleanup_handlelist(struct qda_fastrpc_invoke_ctx *ctx)
> +{
> +	u64 *handlelist;
> +	int i;
> +
> +	handlelist =3D (u64 *)(ctx->pages + ctx->nscalars);
> +	for (i =3D 0; i < QDA_FASTRPC_MAX_HANDLELIST; i++) {
> +		if (!handlelist[i])
> +			break;
> +		if (ctx->session->file)
> +			drm_gem_handle_delete(ctx->session->file, (u32)handlelist[i]);
> +	}
> +}

[Severity: High]
Should qda_fastrpc_cleanup_handlelist() be deleting userspace-owned GEM
handles from file->object_idr?

In DRM UAPI, GEM handles are owned by userspace, are not refcounted per
handle, and must only be removed by DRM_IOCTL_GEM_CLOSE or file close.
Calling drm_gem_handle_delete() during an invoke ioctl frees the handle
ID for immediate reuse by concurrent GEM allocations or PRIME imports on
the same drm_file, so userspace's later use or DRM_IOCTL_GEM_CLOSE can
operate on an unrelated buffer.

Unlike drivers/misc/fastrpc.c, which drops a kernel-side mapping
reference without closing the userspace fd, this deletes the userspace
handle itself, and struct drm_qda_invoke_args does not document that
invoking a method closes GEM handles.

[ ... ]

> +static void qda_session_msg_buf_put(struct qda_session *session, struct =
drm_gem_object *gem_obj)
> +{
> +	struct qda_msg_buf_pool_entry *entry =3D NULL;
> +
> +	scoped_guard(mutex, &session->msg_buf_pool_lock) {
> +		if (session->msg_buf_pool_count < QDA_MSG_BUF_POOL_MAX)
> +			entry =3D kzalloc_obj(*entry);

[Severity: Low]
Can this avoid doing a blocking GFP_KERNEL allocation under
session->msg_buf_pool_lock on every invocation teardown?

Under memory pressure, direct reclaim in kzalloc_obj() will stall other
invocations on the session and system_wq workers running
qda_fastrpc_context_put_wq().  Since QDA_MSG_BUF_POOL_MAX is fixed at 8,
storing a small struct drm_gem_object * array directly in struct
qda_session would remove both the per-invoke slab churn and the blocking
allocation under the lock.

> +		if (entry) {
> +			entry->gem_obj =3D gem_obj;
> +			list_add(&entry->node, &session->msg_buf_pool);
> +			session->msg_buf_pool_count++;
> +		}
> +	}
> +
> +	if (!entry)
> +		drm_gem_object_put(gem_obj);
> +}

[Severity: Medium]
Once msg_buf_pool fills with 8 single-page buffers, won't larger
invocations permanently miss the pool?

qda_session_msg_buf_get() requires entry_size >=3D size, and
qda_session_msg_buf_put() discards the returning buffer without evicting
an existing entry when msg_buf_pool_count reaches QDA_MSG_BUF_POOL_MAX.
After 8 concurrent smaller invocations fill the pool with 4 KB buffers,
every subsequent invocation needing a multi-page header falls back to
full DMA/IOMMU allocation in qda_gem_create_object() and frees the larger
buffer again on completion.

Evicting a smaller or least-recently-used entry when the pool is full
would let larger buffers enter the pool and satisfy both large and small
requests.

[ ... ]

>  void qda_fastrpc_context_free(struct kref *ref)
>  {
>  	struct qda_fastrpc_invoke_ctx *ctx =3D
>  		container_of(ref, struct qda_fastrpc_invoke_ctx, refcount);
> +	int i;
> =20
>  	xa_erase(&ctx->qdev->ctx_xa, FIELD_GET(QDA_FASTRPC_CTXID_MASK, ctx->ctx=
id));

[Severity: High]
Can qda_rpmsg_remove() destroy qdev->ctx_xa while ctx->put_work is still
queued to run qda_fastrpc_context_free()?

qda_rpmsg_cb() schedules ctx->put_work on system_wq and immediately calls
drm_dev_exit(), so drm_dev_unplug() in qda_rpmsg_remove() does not wait
for queued put_work items before calling qda_deinit_device().

CPU0                              kworker
qda_rpmsg_cb()
  ctx->send_ref_held =3D false
  schedule_work(&ctx->put_work)
  drm_dev_exit()
qda_rpmsg_remove()
  drm_dev_unplug(&qdev->drm_dev)
  qda_deinit_device(qdev)
    xa_destroy(&qdev->ctx_xa)
                                  qda_fastrpc_context_put_wq()
                                    qda_fastrpc_context_free()
                                      xa_erase(&ctx->qdev->ctx_xa, ...)
                                      <-- use-after-free

On module unload this can also execute freed module text.  Using a
per-device workqueue drained during qda_rpmsg_remove() before
qda_deinit_device() would prevent put_work from outliving ctx_xa and the
module.

[ ... ]

> +	if (copy_from_user(args, u64_to_user_ptr(invoke_args->args),
> +			   nscalars * sizeof(*args))) {
> +		kfree(args);
> +		return -EFAULT;
> +	}
> +
> +	ctx->args =3D args;
> +
> +	return 0;
> +}

[Severity: Medium]
Should qda_fastrpc_prepare_args_invoke() reject non-zero values in
args[i].attr?

struct drm_qda_fastrpc_invoke_args defines __u32 attr, but no attribute
flags are defined or checked anywhere.  Allowing arbitrary or
uninitialized non-zero values here breaks forward compatibility if future
kernels assign meaning to attr bits, unlike the other QDA UAPI structs
that reject non-zero unused fields with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D12
