Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8324F606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qeg6RQ6j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9EDC10ED01;
	Mon, 28 Dec 2026 06:09:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A286410ED01
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:09:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 948B3600EE;
 Mon, 28 Dec 2026 06:09:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 287B21F000D9;
 Mon, 28 Dec 2026 06:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798438154;
 bh=oFL8YIBXyCVGOgrmDhOr0TydZ0pabH2pbMMl15tTP+Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Qeg6RQ6jEpnaYbrq4sv1cn+VPPtEQjmZldk37K+CaxI3QfmyxYnBJaldb8JlTApIB
 lD/wJRH0oVtvuZwQRvIGe/5+er3dIVhacSbg9bMHIIR6aIgX3yFP6nW+oQ/7PnpX8j
 u9B1lzuxHNrJBAklLxN7bpIJ0dOl7QInyrBfNwoa554a5HaJK6Csq+Qe8wCv+AGzBZ
 BS1ud4TFNuw23jw8cbgvOg62pe28+fEb2uXxWK9xKMDeU/FEvmMO+X+LgGF7p1fOLz
 pTh0hlucPcQ/44dYmcddPa57/N8EOdPATArXcL9WWWYHqndUNVNODp40s1G8RzFJMl
 ZieLaArSNJ+og==
Message-ID: <sashiko-outbox-290045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 23/26] accel/qda: Add DSP capability query
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-23-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-23-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:09:13 +0000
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
- [High] accel/qda: qda_rpmsg_remove() tears down attr_lock and
  iommu_mgr while in use
- [High] accel/qda: UAF on qdev from unflushed ctx->put_work in
  qda_rpmsg_remove()
- [Medium] accel/qda: qda_get_dsp_capability() returns raw non-errno DSP
  status codes
- [Medium] accel/qda: cold-cache capability query pins exclusive IOMMU
  context bank
- [Medium] accel/qda: qda_get_dsp_capability() holds uninterruptible
  attr_lock over RPC
- [Low] accel/qda: drm_qda_query UAPI doc contradicts
  QDA_QUERY_DSP_CAPABILITIES
--

commit 8d6352976188aa0838050a67860436c3dba82f15
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add DSP capability query

This commit adds the QDA_QUERY_DSP_CAPABILITIES query type to
DRM_IOCTL_QDA_QUERY, fetching DSP capability attributes once over the
utilities handle and caching them on qda_dev for subsequent queries.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index 7d787db631b40..d06c4b615345b 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -295,6 +296,7 @@ void qda_deinit_device(struct qda_dev *qdev)
>  {
>  	qda_memory_manager_exit(qdev->iommu_mgr);
>  	xa_destroy(&qdev->ctx_xa);
> +	mutex_destroy(&qdev->attr_lock);
>  	mutex_destroy(&qdev->remote_heap_lock);
>  	mutex_destroy(&qdev->import_lock);
>  }

[Severity: High]
Can qda_rpmsg_remove() destroy qdev->attr_lock and free qdev->iommu_mgr
while concurrent capability queries are still using them?

qda_get_dsp_capability() holds qdev->attr_lock across qda_fastrpc_invoke(),
which sleeps in wait_for_completion_interruptible() outside
drm_dev_enter().  During a DSP restart or driver unbind, drm_dev_unplug()
returns immediately and qda_fastrpc_flush_pending() wakes waiters
asynchronously without waiting for them to unwind:

CPU0 (query A)          CPU1 (query B)          CPU2 (remove)
qda_get_dsp_capability()
  lock(attr_lock)
  qda_fastrpc_invoke()
    wait_for_completion()
                        qda_get_dsp_capability()
                          lock(attr_lock)
                                                qda_rpmsg_remove()
                                                  drm_dev_unplug()
                                                  qda_fastrpc_flush_pending=
()
                                                  qda_deinit_device()
                                                    mutex_destroy(attr_lock)
                                                  devres frees iommu_mgr
  unlock(attr_lock)
                          qda_fastrpc_invoke()
                            ...
                            lock(mem_mgr->...)  <-- use-after-free

Thread A unlocks a destroyed attr_lock after leaving valid_attributes
false, and Thread B then proceeds into qda_fastrpc_invoke() without
rechecking drm_dev_is_unplugged(), locking assignment_lock inside the
devm-freed qdev->iommu_mgr.

Separately, qdev->attr_lock is initialized in qda_alloc_device(), so probe
failures before qda_init_device() succeeds bypass
mutex_destroy(&qdev->attr_lock).  Moving attr_lock, ctx_xa, and iommu_mgr
teardown to drmm release and rechecking drm_dev_is_unplugged() under
attr_lock would close both issues.

[ ... ]

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index 9067456f8fd54..7f4eeda3984d9 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> @@ -1171,6 +1178,48 @@ static int qda_fastrpc_prepare_args_create_static(=
struct qda_fastrpc_invoke_ctx
>  	return 0;
>  }
> =20
> +/*
> + * DSP capability query packed layout:
> + *   [0] count	sizeof(u32), the capacity of the array below	IN
> + *   [1] attrs	(QDA_MAX_DSP_ATTRIBUTES - 1) * sizeof(u32)	OUT
> + *
> + * Index 0 of the cached array is reserved, so only the rest is exchange=
d.
> + */
> +static int qda_fastrpc_prepare_args_get_dsp_info(struct qda_fastrpc_invo=
ke_ctx *ctx)
> +{
> +	const u32 attr_count =3D QDA_MAX_DSP_ATTRIBUTES - 1;
> +	struct qda_gem_obj *kernel_gem;
> +	int err;
> +
> +	const size_t off_attrs =3D sizeof(u32);
> +	const size_t total_size =3D off_attrs + attr_count * sizeof(u32);
> +
> +	ctx->sc =3D QDA_FASTRPC_SCALARS(0, 1, 1);
> +	ctx->handle =3D QDA_FASTRPC_DSP_UTILITIES_HANDLE;
> +
> +	err =3D alloc_kernel_args(ctx, 2);
> +	if (err)
> +		return err;
> +
> +	kernel_gem =3D alloc_kernel_gem(ctx, total_size);
> +	if (IS_ERR(kernel_gem))
> +		return PTR_ERR(kernel_gem);

[Severity: Medium]
Should a stateless capability query permanently pin an exclusive IOMMU
context bank on the calling session?

On a cold cache, alloc_kernel_gem() calls qda_memory_manager_assign_device()
on ctx->session, binding a hardware context bank to
session->assigned_iommu_dev and retaining a DMA-coherent message buffer in
session->msg_buf_pool until the file is closed.  A read-only client that
queries capabilities and keeps its fd open therefore pins a scarce context
bank for its entire lifetime, and if all banks are already held by compute
sessions, a cold-cache query fails with -EBUSY.  On DSPs that return
QDA_FASTRPC_DSP_UNSUPPORTED_API, valid_attributes stays false, so every
querying session claims a bank.

[ ... ]

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index 9775f2d724a6c..14d5c05ea0ea6 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c

[ ... ]

> @@ -220,6 +232,45 @@ int qda_session_init_create(struct qda_session *sess=
ion, struct qda_init_create_
>  	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session=
);
>  }
> =20
> +/**
> + * qda_get_dsp_capability() - Read one DSP capability attribute
> + * @qdev: Device whose DSP to query
> + * @session: Session the query is issued on if the cache is still empty
> + * @attribute_id: Attribute to read
> + * @capability: Receives the value of the attribute
> + *
> + * The attributes are fetched from the DSP once per device and served fr=
om the
> + * cache afterwards, to every session. The cache is only written by a qu=
ery
> + * that succeeded.
> + *
> + * Return: 0 on success, negative error code on failure
> + */
> +int qda_get_dsp_capability(struct qda_dev *qdev, struct qda_session *ses=
sion,
> +			   u32 attribute_id, u32 *capability)
> +{
> +	int err;
> +
> +	if (attribute_id >=3D QDA_MAX_DSP_ATTRIBUTES)
> +		return -EOVERFLOW;
> +
> +	guard(mutex)(&qdev->attr_lock);

[Severity: Medium]
Why is qdev->attr_lock acquired uninterruptibly here while held across an
unbounded DSP wait?

qda_rpmsg_wait_for_rsp() uses wait_for_completion_interruptible() with no
timeout so a stalled DSP cannot leave callers unkillable.  If the DSP
stalls during the initial query, any concurrent caller of
QDA_QUERY_DSP_CAPABILITIES blocks in uninterruptible sleep on attr_lock and
cannot be killed by a fatal signal.  Using scoped_cond_guard(mutex_intr,
...) or mutex_lock_interruptible() would preserve interruptibility.

> +
> +	if (!qdev->valid_attributes) {
> +		err =3D qda_fastrpc_invoke(QDA_FASTRPC_TYPE_GET_DSP_INFO, qdev->dsp_at=
tributes,
> +					 session);

[Severity: High]
Can an interrupted invocation here trigger a use-after-free on qdev when
qda_rpmsg_remove() runs before ctx->put_work executes?

Neither qda_fastrpc_context_alloc() nor drm_gem_object_init() takes a
reference on &qdev->drm_dev.  If a caller is interrupted by a fatal signal
in wait_for_completion_interruptible() and closes the fd, only devres holds
qdev while ctx->send_ref_held keeps ctx alive:

CPU0 (rpmsg cb / kworker)         CPU1 (remove)
qda_rpmsg_cb()
  drm_dev_enter()
  ctx->send_ref_held =3D false
  schedule_work(&ctx->put_work)
  drm_dev_exit()
                                  qda_rpmsg_remove()
                                    drm_dev_unplug()
                                    qda_fastrpc_flush_pending()
                                    qda_deinit_device()
                                    devres -> drm_dev_put()  (frees qdev)
qda_fastrpc_context_put_wq()
  qda_fastrpc_context_free()
    xa_erase(&ctx->qdev->ctx_xa)  <-- use-after-free

Because qda_rpmsg_cb() drops drm_dev_enter() and clears send_ref_held
before ctx->put_work runs, qda_rpmsg_remove() neither waits for nor flushes
put_work.  When put_work later runs, qda_fastrpc_context_free() accesses
ctx->qdev->ctx_xa and releases ctx->gem_objs on freed qdev memory.  Holding
a drm_dev reference per invocation context (or flushing put_work before
teardown) would prevent this.

> +		if (err =3D=3D (int)QDA_FASTRPC_DSP_UNSUPPORTED_API)
> +			return -EOPNOTSUPP;
> +		if (err)
> +			return err;

[Severity: Medium]
What happens if the DSP returns a non-zero status other than
QDA_FASTRPC_DSP_UNSUPPORTED_API?

qda_fastrpc_invoke() returns the raw 32-bit ctx->retval from the DSP, and
drm_ioctl() returns that value verbatim to userspace after copy_to_user().
A positive DSP status (such as AEE_EFAILED =3D 1) is treated as success by
standard ioctl() < 0 checks while payload.cap.capability is left
unpopulated, and negative remote statuses outside [-MAX_ERRNO, -1] violate
the Linux syscall errno ABI.  Non-errno DSP statuses should be mapped to a
negative errno such as -EIO or -EREMOTEIO.

[ ... ]

> diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
> index 31a6426898520..eca30615635f3 100644
> --- a/include/uapi/drm/qda_accel.h
> +++ b/include/uapi/drm/qda_accel.h

[ ... ]

> @@ -63,6 +68,9 @@ extern "C" {
>   *
>   * - QDA_QUERY_DSP_NAME: no input beyond @query_type, returns
>   *   @payload.dsp_name.
> + * - QDA_QUERY_DSP_CAPABILITIES: takes @payload.cap.attribute_id, returns
> + *   @payload.cap.capability. Fails with -EOVERFLOW if the attribute is =
out of range,
> + *   and with -EOPNOTSUPP if the DSP does not support capability queries.
>   *
>   * The whole of @payload must be zero on input for every query type defi=
ned so
>   * far; a query type added later may take input in its own member, but n=
ever in

[Severity: Low]
This paragraph still says the whole of @payload must be zero on input for
every query type defined so far, which now contradicts
QDA_QUERY_DSP_CAPABILITIES right above it and the per-type check in
qda_ioctl_query().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D23
