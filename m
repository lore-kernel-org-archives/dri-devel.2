Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEACF606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odA8w5i/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61D2510ECF9;
	Mon, 28 Dec 2026 06:06:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1401C10ECF9
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:06:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D7F3D43D52;
 Mon, 28 Dec 2026 06:05:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286651F000D9;
 Mon, 28 Dec 2026 06:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437959;
 bh=EEaNXHkjUIOB0Vwm+XC+FfZRk5faJh9dVLOzfj4da0Y=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=odA8w5i/LUQFOLaOqkXRFlD5sdbwfiG1CLpjP+b6kA4xNPnBdppRC5XeYZ88aZKz9
 HQAy7VKFl0pQMyMvJkvrQVkl1difZhaF8taZKoSEAqdMvKrNjiqmMjGtT2TJUnkewj
 7ofGYgJNowc5aJm+3kwEDobJzcaI0HNlJbRSNNKp5zCwT+TkxDnTOOCpdF6X8aFMyu
 BK1kgV7u+9iVhs4DqwKSjJ9sUHd0G/PcadClsvPg83teg0WA8PPfM8DVbDnUqOG1cU
 yS+76g/xDK1UcOAV7JRAM8PUhkiQ80R8ZWkEJ7EstBjqEAguYKoC6VPVY/2Y0B3Urd
 HECzXwV1BfSZw==
Message-ID: <sashiko-outbox-290038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 17/26] accel/qda: Add remote memory mapping to the
 DSP address space
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-17-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-17-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:05:57 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] accel/qda: qda_postclose() skips DSP release for unattached
  mapped sessions
- [High] accel/qda: qda_session_mapping_add() publishes mapping before
  setting obj
- [High] accel/qda: setup_mmap_pages() omits offset and offset+size
  bounds check
- [High] accel/qda: signal during map RPC drops map_obj without
  unmapping on DSP
- [High] accel/qda: hardirq deadlock on ctx_xa in
  qda_fastrpc_context_alloc/free()
- [High] accel/qda: unprivileged qda_ioctl_mmap() targets QDA_ROOT_PD
  before init
- [Medium] accel/qda: qda_session_mapping_take(0) lets xa_alloc() issue
  handle 0
- [Medium] accel/qda: unvalidated flags and vaddrin forwarded to DSP in
  map requests
- [Medium] accel/qda: IN and OUT map args share a cache line in
  kernel_gem
- [Medium] accel/qda: qda_ioctl_mmap() ignores attrs and skips
  flags/vaddrout checks
- [Medium] accel/qda: qda_gem_dsp_addr() truncates stream ID bits on
  32-bit kernels
--

commit 5580c6217b2d9af469154c9851f8b6560ff72866
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add remote memory mapping to the DSP address space

This commit adds the DRM_IOCTL_QDA_REMOTE_MMAP ioctl and per-session
mapping tracking so userspace can map GEM buffers into the DSP address
space via INIT_MMAP and INIT_MEM_MAP requests.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index c747774fdc5c2..f6be74323206f 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -103,6 +106,104 @@ void qda_session_put(struct qda_session *session)

[ ... ]

> +int qda_session_mapping_add(struct qda_session *session, struct drm_gem_=
object *obj,
> +			    u32 request, s32 dsp_handle, u64 vaddr, u64 size, u32 *handle)
> +{

[ ... ]

> +	ret =3D xa_alloc(&session->mappings, &id, mapping, xa_limit_32b, GFP_KE=
RNEL);
> +	if (ret) {
> +		kfree(mapping);
> +		return ret;
> +	}
> +
> +	drm_gem_object_get(obj);
> +	mapping->obj =3D obj;
> +	*handle =3D id;
> +
> +	return 0;
> +}

[Severity: High]
Can a concurrent unmap free mapping before mapping->obj is initialized?

Because DRM ioctls on the same file run concurrently without a per-session
lock, another thread can erase and free the newly inserted mapping as soon
as xa_alloc() drops xa_lock:

CPU0                              CPU1
qda_session_mapping_add()
  xa_alloc(&session->mappings, ...)
  /* mapping->obj is still NULL */
                                  qda_session_mapping_take(..., id)
                                    xa_erase(&session->mappings, id)
                                  qda_session_mapping_free(mapping)
                                    drm_gem_object_put(NULL)
                                    kfree(mapping)
  drm_gem_object_get(obj)         <-- GEM reference leaked
  mapping->obj =3D obj              <-- use-after-free write

Taking the GEM reference and assigning mapping->obj before xa_alloc(), and
dropping the reference on xa_alloc() failure, closes this window.

[ ... ]

> +struct qda_mapping *qda_session_mapping_take(struct qda_session *session=
, u32 handle)
> +{
> +	return xa_erase(&session->mappings, handle);
> +}

[Severity: Medium]
Does passing handle 0 here break the invariant that handle 0 is never
allocated?

Once any mapping has been inserted into session->mappings (initialized with
XA_FLAGS_ALLOC1), slot 0 holds XA_ZERO_ENTRY.  Calling xa_erase() on index
0 replaces XA_ZERO_ENTRY with NULL and sets XA_FREE_MARK on slot 0, after
which xa_alloc() with xa_limit_32b (min =3D 0) will hand out handle 0 on the
next map.

Returning NULL when !handle and passing XA_LIMIT(1, UINT_MAX) to
xa_alloc() would preserve the handle-0 invariant.

[ ... ]

> +void qda_session_mappings_destroy(struct qda_session *session)
> +{
> +	struct qda_mapping *mapping;
> +	unsigned long id;
> +
> +	xa_for_each(&session->mappings, id, mapping) {
> +		xa_erase(&session->mappings, id);
> +		qda_session_mapping_free(mapping);
> +	}
> +
> +	xa_destroy(&session->mappings);
> +}

[Severity: High]
Does qda_postclose() actually ensure the DSP has dropped every mapping
before qda_session_mappings_destroy() frees the backing GEM objects?

qda_ioctl_mmap() allows creating mappings on a session that has never
called DRM_IOCTL_QDA_REMOTE_SESSION_CREATE, so session->init_mem_gem_obj
is still NULL.  On close, qda_postclose() only calls
qda_release_dsp_process() when session->init_mem_gem_obj is non-NULL, so
INIT_RELEASE is skipped and the GEM buffers and IOMMU context bank are
released while the DSP still holds live mappings to them.

Even if a user PD process is created later, session->pd switches from
QDA_ROOT_PD to QDA_USER_PD, so qda_release_dsp_process() only releases
QDA_USER_PD and leaves earlier QDA_ROOT_PD mappings active.

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index 390a40dd33f34..a7fd7acf14c78 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c
> @@ -259,6 +259,9 @@ void qda_fastrpc_context_free(struct kref *ref)
>  	if (ctx->init_mem_gem_obj)
>  		drm_gem_object_put(&ctx->init_mem_gem_obj->base);
> =20
> +	if (ctx->map_obj)
> +		drm_gem_object_put(ctx->map_obj);
> +
>  	if (ctx->session)
>  		qda_session_put(ctx->session);

[Severity: High]
Can xa_erase() in qda_fastrpc_context_free() and xa_alloc_cyclic() in
qda_fastrpc_context_alloc() deadlock with the RPMsg RX interrupt?

On Qualcomm GLINK SMEM, qcom_glink_smem_intr() runs in hardirq context and
calls qda_rpmsg_cb() -> qda_fastrpc_claim_response(), which takes
qdev->ctx_xa.xa_lock with spin_lock_irqsave().  Both xa_erase() and
xa_alloc_cyclic() acquire xa_lock with IRQs enabled:

qda_fastrpc_context_free()
  xa_erase(&ctx->qdev->ctx_xa, ...)
    xa_lock() /* IRQs enabled */
    <hardirq>
      qcom_glink_smem_intr()
        ...
          qda_rpmsg_cb()
            qda_fastrpc_claim_response()
              spin_lock_irqsave(&qdev->ctx_xa.xa_lock)  <-- spins forever

Initializing qdev->ctx_xa with XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_IRQ in
qda_alloc_device() and using xa_alloc_cyclic_irq() and xa_erase_irq()
avoids this hardirq lock inversion.

[ ... ]

> @@ -1078,6 +1121,153 @@ static int qda_fastrpc_prepare_args_init_create(s=
truct qda_fastrpc_invoke_ctx *c

[ ... ]

> +static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct d=
rm_qda_mem_map *margs,
> +			    struct qda_phy_page *pages)
> +{

[ ... ]

> +	qda_gem_obj =3D to_qda_gem_obj(ctx->map_obj);
> +	if (margs->size > qda_gem_obj->size)
> +		return -EINVAL;
> +
> +	/* The DSP needs the stream ID folded in; see qda_gem_dsp_addr() */
> +	pages->addr =3D qda_gem_dsp_addr(qda_gem_obj);

[Severity: Medium]
Does qda_gem_dsp_addr() truncate the stream ID bits on 32-bit non-LPAE
ARCH_QCOM kernels?

qda_gem_dsp_addr() returns dma_addr_t rather than u64, while
qda_soc_sid_offset() shifts the stream ID into bits 63:32 (or 63:56).  When
sizeof(dma_addr_t) =3D=3D 4, those upper bits are dropped before assignment=
 to
u64 pages->addr, causing the DSP to translate against the wrong SMMU
context bank.  Returning u64 from qda_gem_dsp_addr() preserves the stream
ID on all architectures.

> +	pages->size =3D margs->size ? margs->size : qda_gem_obj->size;

[Severity: High]
Does setup_mmap_pages() ever validate margs->offset or margs->offset +
pages->size against qda_gem_obj->size?

qda_fastrpc_prepare_args_mem_map() only checks margs->offset > S32_MAX and
comments that setup_mmap_pages() checks it against the buffer's size, but
setup_mmap_pages() never inspects margs->offset.  An unprivileged caller
can pass an offset past the end of the buffer, or a non-zero offset with
size =3D=3D 0 (or offset + size > qda_gem_obj->size), describing an
out-of-bounds region in the session's IOMMU context bank to the DSP.

[ ... ]

> +static int qda_fastrpc_prepare_args_map(struct qda_fastrpc_invoke_ctx *c=
tx, void *argp)
> +{

[ ... ]

> +	const size_t off_req =3D 0;
> +	const size_t off_pages =3D off_req + sizeof(*req);
> +	const size_t off_rsp =3D off_pages + sizeof(struct qda_phy_page);
> +	const size_t total_size =3D off_rsp + sizeof(struct qda_fastrpc_map_rsp=
_msg);

[Severity: Medium]
Is it safe on non-dma-coherent SoCs to pack the IN buffers (req, pages)
and the OUT buffer (rsp) into the same cache line?

Both qda_fastrpc_prepare_args_map() and qda_fastrpc_prepare_args_mem_map()
place req, pages, and rsp within the first 56 bytes of kernel_gem.  On
non-coherent context banks matched by qcom,fastrpc (such as sdm845 or
sm8250), DSP cache invalidation on an IN buffer sharing a cache line with
rsp could corrupt rsp->vaddrout.

drivers/misc/fastrpc.c aligns each non-overlapping inline argument to
FASTRPC_ALIGN (128 bytes); aligning off_pages and off_rsp to
QDA_FASTRPC_ALIGN keeps IN and OUT arguments on separate cache lines at no
extra memory cost since alloc_kernel_gem() allocates at least a page.

[ ... ]

> +	req =3D (struct qda_fastrpc_map_req_msg *)(gv + off_req);
> +	req->remote_session_id =3D ctx->session->remote_session_id;
> +	req->flags =3D margs->flags;
> +	req->vaddr =3D margs->vaddrin;
> +	req->num =3D sizeof(struct qda_phy_page);

[Severity: Medium]
Should margs->flags and margs->vaddrin be validated against an allowlist
before forwarding them to QDA_FASTRPC_INIT_HANDLE?

Here and in qda_fastrpc_prepare_args_mem_map(), unprivileged callers can
pass arbitrary DSP firmware flags (such as ADSP_MMAP_HEAP_ADDR or
FASTRPC_MAP_RESERVED) and non-zero vaddrin directly to the DSP.  By
comparison, drivers/misc/fastrpc.c restricts INIT_MMAP to
ADSP_MMAP_ADD_PAGES with vaddrin =3D=3D 0, and qda_fastrpc_prepare_args_ini=
t_create()
rejects unknown firmware bits for the same reason.

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index a6dfacb6e588a..701456518e317 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
> @@ -114,6 +114,8 @@ static int qda_fastrpc_invoke(u32 type, void *data, s=
truct qda_session *session)
>  		goto out_put;
> =20
>  	err =3D qda_fastrpc_invoke_common(qdev, ctx);
> +	if (!err)
> +		qda_fastrpc_return_result(ctx, data);

[Severity: High]
What happens if a signal interrupts qda_rpmsg_wait_for_rsp() while an
INIT_MMAP or INIT_MEM_MAP request is in flight?

Because ctx->is_teardown is false for map requests,
qda_rpmsg_wait_for_rsp() sleeps interruptibly and returns -ERESTARTSYS on
a signal.  The ioctl then returns an error without recording the mapping,
and when the DSP finishes mapping the buffer and replies,
qda_fastrpc_context_free() drops ctx->map_obj.

Userspace can then close the GEM handle and free the backing DMA buffer
while the DSP still has a live mapping to it (DSP DMA use-after-free).

[ ... ]

> @@ -191,3 +193,41 @@ int qda_release_dsp_process(struct qda_session *sess=
ion)

[ ... ]

> +int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *=
file_priv)
> +{
> +	struct drm_qda_mem_map *map_req =3D data;
> +
> +	/* Output only; the unmap ioctl takes the handle this returns */
> +	if (map_req->map_handle)
> +		return -EINVAL;

[Severity: High]
Can an unprivileged caller use qda_ioctl_mmap() to send INIT_MMAP or
INIT_MEM_MAP to QDA_ROOT_PD before creating a user PD process?

qda_session_alloc() zero-initializes session->pd to QDA_ROOT_PD, and
qda_ioctl_mmap() does not verify that a process has been created or a
privileged attach has succeeded.  Because DRM_IOCTL_QDA_REMOTE_MMAP
requires no capabilities, an unprivileged user can map buffers into
QDA_ROOT_PD directly, bypassing the CAP_SYS_ADMIN boundary enforced for
non-user-PD access in qda_fastrpc_prepare_args_init_create().

> +	switch (map_req->request) {
> +	case QDA_REQUEST_MMAP:
> +		/*
> +		 * A plain mapping has no region attributes, offset or
> +		 * DSP-side identifier, so a caller that set them asked for
> +		 * something this request does not do.
> +		 */
> +		if (map_req->attrs || map_req->offset || map_req->dsp_handle)
> +			return -EINVAL;
> +
> +		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MMAP, data, file_priv-=
>driver_priv);
> +	case QDA_REQUEST_MEM_MAP:
> +		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MEM_MAP, data,
> +					  file_priv->driver_priv);

[Severity: Medium]
Is map_req->attrs supposed to be used or rejected for QDA_REQUEST_MEM_MAP?

struct drm_qda_mem_map documents attrs as caller-chosen mapping attributes
for QDA_REQUEST_MEM_MAP, but qda_fastrpc_prepare_args_mem_map() never
reads, validates, or forwards margs->attrs, silently dropping whatever
userspace passed.

In addition, output-only map_req->vaddrout is not checked for zero on
input (unlike map_req->map_handle), and include/uapi/drm/qda_accel.h
defines no constants for drm_qda_mem_map.flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D17
