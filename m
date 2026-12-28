Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA11606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlorYQgv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13F4210EC19;
	Mon, 28 Dec 2026 06:05:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDEA610EC19
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:05:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EA8DB60F3D;
 Mon, 28 Dec 2026 06:05:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5D41F000DA;
 Mon, 28 Dec 2026 06:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437942;
 bh=fkOPZGUBhuwu7pfEtjlC5eBwHmPItE7guVjJPair3tw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GlorYQgv8P72z4wzykp36DMmsUC/4vzSS77k7tudw1YBf24Y3ospQ+tkeYaBtMZFi
 wXGj2Pnzf8swn9JplBGt1dOckOJxwuM8PJ5IUuwa7aM9eg6V0CRHq9Fb0ybg8VKX6T
 lmy4gjv3Qq0xsheAVAXJ3qo/GA9kKHlgZdTUeLzZWdmaagDv5YWu6yjyYc+wsm6gHN
 Z+g/KM0npDhTl6EkS5H5lKLw3UUwFPLoCuJm9Vof/81MQASTiAJdXhoncSdsgOzUIA
 sYBERiXFLqlp1MKAlfNIH2HiBNVe7ECpifAdvowy1TLfMGHBXnrVBpWqmrDZ8ii8JS
 QoJ5sGIkM1jmA==
Message-ID: <sashiko-outbox-290037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 18/26] accel/qda: Add remote memory unmapping from
 the DSP address space
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-18-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-18-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:05:42 +0000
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
- [Critical] accel/qda: publish-before-init race in
  qda_session_mapping_add() causes UAF
- [High] accel/qda: qda_postclose() skips or ignores DSP release before
  freeing maps
- [High] accel/qda: missing offset bounds check in setup_mmap_pages()
  for MEM_MAP
- [High] accel/qda: qda_ioctl_mmap() stores size 0 instead of mapped
  buffer length
- [High] accel/qda: qda_ioctl_munmap() rollback overwrites mappings or
  frees active buf
- [High] accel/qda: signal during qda_ioctl_mmap() leaves DSP mapping
  unreferenced
- [Medium] accel/qda: qda_mapping omits DSP PD, misdirecting unmap after
  PD change
- [Medium] accel/qda: uninterruptible teardown wait on munmap stalls and
  desyncs maps
- [Medium] accel/qda: qda_ioctl_mmap() ignores orphan unmap failure
  before dropping GEM
- [Low] accel/qda: commit message contradicts map_handle-only munmap
  UAPI
--

commit bbd26913cebaabec3d5285b35ad7cf5e45ec12c8
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add remote memory unmapping from the DSP address space

This commit records DSP memory mappings in the session's xarray during
DRM_IOCTL_QDA_REMOTE_MMAP and adds DRM_IOCTL_QDA_REMOTE_MUNMAP to remove
a recorded mapping by handle and release its GEM buffer reference.

> Add an ioctl that removes a mapping, naming it by the address that map
> returned. As with map there are two flavours, selected by the request:
> one matching the plain mapping and one matching the attribute-based
> mapping, which also carries the DSP-side buffer identifier.

[Severity: Low]
Does this paragraph still match the UAPI?  struct drm_qda_mem_unmap in
include/uapi/drm/qda_accel.h only takes map_handle and pad, and
qda_ioctl_munmap() looks up the address, length, request type, and
dsp_handle from the kernel-recorded qda_mapping rather than taking them
from user space.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index f6be74323206f..eb8cca523284a 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c
> @@ -209,6 +209,13 @@ static void qda_postclose(struct drm_device *dev, st=
ruct drm_file *file)
>  	struct qda_session *session =3D file->driver_priv;
> =20
>  	/*
> +	 * The mappings are not taken down one by one first: releasing the
> +	 * process makes the DSP drop every mapping it held for it, while an
> +	 * unmap issued against a process that is going away is refused, and
> +	 * freeing the buffer after such a refusal would leave the DSP using
> +	 * memory that has been freed. What the session still holds is released
> +	 * with it, by qda_session_mappings_destroy().
> +	 *
>  	 * Only a session that created a process has one to release. The
>  	 * release is attempted whether or not the device is still plugged:
>  	 * the init memory is the process heap, which the DSP uses for as long

[Severity: High]
Can qda_postclose() drop mapped GEM buffers while the DSP still holds
mappings to them?

qda_ioctl_mmap() does not require a user DSP process to have been created,
so a session can record mappings in session->mappings while
session->init_mem_gem_obj is still NULL.  On close, qda_postclose() checks
READ_ONCE(session->init_mem_gem_obj), skips qda_release_dsp_process(), and
proceeds to qda_session_put() -> qda_session_mappings_destroy(), freeing
the GEM buffers without telling the DSP.

Even when session->init_mem_gem_obj is set, qda_postclose() ignores the
return value of qda_release_dsp_process().  If that call fails with -ENOMEM
or -ETIMEDOUT while the DSP is still running, qda_session_put() still
releases the init memory and mapped buffers, risking DMA use-after-free.

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index a7fd7acf14c78..636448d9cee66 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> @@ -1332,10 +1404,10 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_i=
nvoke_ctx *ctx,
>  	ctx->pd =3D READ_ONCE(session->pd);

[Severity: Medium]
Can an unmap be sent to the wrong protection domain if session->pd changes
after the mapping is created?

struct qda_mapping does not record the ctx->pd that was active when
DRM_IOCTL_QDA_REMOTE_MMAP ran.  If a mapping is made while session->pd is
QDA_ROOT_PD and DRM_IOCTL_QDA_REMOTE_SESSION_CREATE then switches
session->pd to QDA_USER_PD, a later DRM_IOCTL_QDA_REMOTE_MUNMAP (or the
orphan rollback in qda_ioctl_mmap()) re-reads session->pd and sends the
unmap to QDA_USER_PD instead, stranding the QDA_ROOT_PD mapping until
qda_session_mappings_destroy() frees the backing buffer on close.

[ ... ]

> @@ -1353,6 +1425,14 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_in=
voke_ctx *ctx,
>  	case QDA_FASTRPC_RMID_INIT_MEM_MAP:
>  		err =3D qda_fastrpc_prepare_args_mem_map(ctx, argp);
>  		break;
> +	case QDA_FASTRPC_RMID_INIT_MUNMAP:
> +		ctx->is_teardown =3D true;
> +		err =3D qda_fastrpc_prepare_args_munmap(ctx, argp);
> +		break;
> +	case QDA_FASTRPC_RMID_INIT_MEM_UNMAP:
> +		ctx->is_teardown =3D true;
> +		err =3D qda_fastrpc_prepare_args_mem_unmap(ctx, argp);
> +		break;

[Severity: Medium]
Should user-callable unmap requests use ctx->is_teardown?

Setting is_teardown makes qda_rpmsg_wait_for_rsp() sleep uninterruptibly
for QDA_FASTRPC_TEARDOWN_TIMEOUT_MS (10 seconds).  If the DSP stalls, a
process unmapping N buffers becomes unkillable for up to 10 * N seconds,
blocking SIGKILL and suspend freezing.

Also, on -ETIMEDOUT the unmap RPMsg is still in flight on the DSP, yet
qda_ioctl_munmap() puts the mapping back into session->mappings.  If the
DSP processes the delayed unmap and later recycles that virtual address for
a new mapping, retrying the stale handle unmaps the wrong buffer.

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index 701456518e317..db646c2ebad87 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c

[ ... ]

> @@ -131,12 +137,22 @@ static int qda_fastrpc_invoke(u32 type, void *data,=
 struct qda_session *session)
>  			WRITE_ONCE(session->pd, QDA_USER_PD);
>  	}
> =20
> +	if (!err && map_obj && ctx->map_obj) {
> +		drm_gem_object_get(ctx->map_obj);
> +		*map_obj =3D ctx->map_obj;
> +	}

[Severity: High]
What happens if a signal interrupts DRM_IOCTL_QDA_REMOTE_MMAP after the map
request has been sent to the DSP?

Because INIT_MMAP and INIT_MEM_MAP leave ctx->is_teardown false,
qda_rpmsg_wait_for_rsp() returns -ERESTARTSYS when a signal arrives.
qda_fastrpc_invoke_obj() then skips returning ctx->map_obj, and
qda_ioctl_mmap() returns without recording the mapping.  When the DSP
completes the in-flight map and replies, qda_fastrpc_context_free() drops
ctx->map_obj, leaving the DSP holding a live mapping to a buffer that will
be freed once user space closes its GEM handle.

[ ... ]

> @@ -223,11 +243,111 @@ int qda_ioctl_mmap(struct drm_device *dev, void *d=
ata, struct drm_file *file_pri
>  		if (map_req->attrs || map_req->offset || map_req->dsp_handle)
>  			return -EINVAL;
> =20
> -		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MMAP, data, file_priv-=
>driver_priv);
> +		type =3D QDA_FASTRPC_RMID_INIT_MMAP;
> +		break;
>  	case QDA_REQUEST_MEM_MAP:
> -		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MEM_MAP, data,
> -					  file_priv->driver_priv);
> +		type =3D QDA_FASTRPC_RMID_INIT_MEM_MAP;
> +		break;

[Severity: High]
Does QDA_REQUEST_MEM_MAP ever validate map_req->offset against the buffer
size?

qda_fastrpc_prepare_args_mem_map() only checks margs->offset > S32_MAX and
comments that setup_mmap_pages() checks it against the buffer size, but
setup_mmap_pages() only checks margs->size:

drivers/accel/qda/qda_fastrpc.c:setup_mmap_pages() {
    ...
	qda_gem_obj =3D to_qda_gem_obj(ctx->map_obj);
	if (margs->size > qda_gem_obj->size)
		return -EINVAL;

	/* The DSP needs the stream ID folded in; see qda_gem_dsp_addr() */
	pages->addr =3D qda_gem_dsp_addr(qda_gem_obj);
	pages->size =3D margs->size ? margs->size : qda_gem_obj->size;
    ...
}

An unprivileged caller can pass an offset up to S32_MAX past the end of a
small GEM object, forwarding an out-of-bounds DMA region description to the
DSP.

[ ... ]

> +	err =3D qda_session_mapping_add(session, map_obj, map_req->request, map=
_req->dsp_handle,
> +				      map_req->vaddrout, map_req->size, &map_req->map_handle);

[Severity: Critical]
Can a concurrent DRM_IOCTL_QDA_REMOTE_MUNMAP race with
qda_session_mapping_add() and trigger a use-after-free?

qda_session_mapping_add() inserts mapping into session->mappings before
initializing mapping->obj:

drivers/accel/qda/qda_drv.c:qda_session_mapping_add() {
    ...
	ret =3D xa_alloc(&session->mappings, &id, mapping, xa_limit_32b, GFP_KERNE=
L);
	if (ret) {
		kfree(mapping);
		return ret;
	}

	drm_gem_object_get(obj);
	mapping->obj =3D obj;
	*handle =3D id;
    ...
}

Because session->mappings allocates sequential handles starting at 1, a
second thread on the same file can guess the handle and unmap it before
qda_session_mapping_add() finishes:

CPU0                              CPU1
qda_ioctl_mmap()
  qda_session_mapping_add()
    xa_alloc(..., &id, mapping)
                                  qda_ioctl_munmap(id)
                                    xa_erase(..., id)
                                    qda_session_unmap(...)
                                    qda_session_mapping_free(mapping)
                                      drm_gem_object_put(NULL)
                                      kfree(mapping)
    drm_gem_object_get(obj)
    mapping->obj =3D obj;           <-- use-after-free

This writes to freed slab memory and leaks the GEM object reference.
Taking the reference and assigning mapping->obj before xa_alloc() (and
putting it on xa_alloc() failure) avoids the race.

> +	if (err) {
> +		/*
> +		 * The mapping cannot be named, so it would be unreachable:
> +		 * take it down again rather than leave the DSP holding a
> +		 * mapping nothing can remove.
> +		 */
> +		struct qda_mapping orphan =3D {
> +			.request =3D map_req->request,
> +			.dsp_handle =3D map_req->dsp_handle,
> +			.vaddr =3D map_req->vaddrout,
> +			.size =3D map_req->size,
> +		};

[Severity: High]
Does recording map_req->size directly break unmapping whenever user space
passes size =3D=3D 0 for a whole-buffer mapping?

setup_mmap_pages() substitutes qda_gem_obj->size when margs->size is 0,
without writing that length back to map_req->size.  Both
qda_session_mapping_add() and orphan.size then store 0, so later
INIT_MUNMAP and INIT_MEM_UNMAP requests tell the DSP to unmap 0 bytes.
Passing map_req->size ? map_req->size : to_qda_gem_obj(map_obj)->size
keeps the recorded length in sync with what the DSP mapped.

> +		qda_session_unmap(session, &orphan);
> +	}
> +
> +	drm_gem_object_put(map_obj);

[Severity: Medium]
Does ignoring the return value of qda_session_unmap() here drop map_obj
while the DSP still maps it?

If qda_session_mapping_add() failed with -ENOMEM, qda_session_unmap() can
likewise fail under memory pressure (or on a DSP error).  Calling
drm_gem_object_put(map_obj) unconditionally then allows the buffer to be
freed and unmapped from the IOMMU while the DSP still holds the mapping.
Pre-allocating the mapping entry and reserving its xarray slot before
invoking the DSP avoids post-map allocation failures.

[ ... ]

> +	mapping =3D qda_session_mapping_take(session, unmap_req->map_handle);
> +	if (!mapping)
> +		return -ENOENT;
> +
> +	err =3D qda_session_unmap(session, mapping);
> +	if (err) {
> +		/*
> +		 * The DSP still has the mapping, so put it back for the unmap
> +		 * to be retried, rather than dropping the buffer it holds.
> +		 */
> +		if (xa_err(xa_store(&session->mappings, unmap_req->map_handle,
> +				    mapping, GFP_KERNEL)))
> +			qda_session_mapping_free(mapping);
> +
> +		return err;
> +	}

[Severity: High]
Can erasing map_handle before qda_session_unmap() cause the rollback
xa_store() to overwrite a new mapping or free a still-mapped buffer?

qda_session_mapping_take() releases the ID immediately via xa_erase(), so
a concurrent DRM_IOCTL_QDA_REMOTE_MMAP can reuse that handle while
qda_session_unmap() blocks:

CPU0                              CPU1
qda_ioctl_munmap(id)
  xa_erase(..., id) -> mapping_A
  qda_session_unmap(mapping_A)
                                  qda_ioctl_mmap()
                                    xa_alloc(..., &id, mapping_B)
  /* unmap fails */
  xa_store(..., id, mapping_A)    <-- overwrites and leaks mapping_B

xa_store() returns the displaced mapping_B pointer, for which xa_err() is
0, permanently leaking mapping_B and its GEM reference.

In addition, if xa_store() fails with -ENOMEM, calling
qda_session_mapping_free(mapping) drops the GEM reference while the DSP
still holds the mapping, risking DMA use-after-free.  Keeping the xarray
slot reserved until qda_session_unmap() succeeds avoids both handle reuse
and rollback allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D18
