Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5E7606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vox8C0bL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D381510EAA6;
	Mon, 28 Dec 2026 05:57:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C95610EAA6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:57:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E0898434D3;
 Mon, 28 Dec 2026 05:57:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9F01F000DA;
 Mon, 28 Dec 2026 05:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437454;
 bh=9x2l/Ele4bZGJXBN965UFEcEzXMOI6XD+tJqSDYUyw8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Vox8C0bLYtkLGraY882v9SoXIy131ZW0ixlky7A2QCzvH7/rIr6tHll8PPaeAhMfW
 Jj/eMs2ZpF0zrWYnx3epeMwOlNCdd7V8mxUBOJ/Xv+tkeSxFZE6ulP/YBli2jr2xxX
 0gk1x3l0h+hk8DqXyz2aTjCKNO2PFUfEKzAQQ3lt1lc/+23osCdkmUHdMq5STv9DRi
 Z5dZv8ih6vkf30Uoc/OjLdQmETo9nh1SUrRPAH51uEYMqXHkib6f7ot7yJby+QY9El
 Xs94QCiGPlsAgWZjOrLUxC/ipgoyCDLcyQXBIesF8JreMw1Uxfb/yzzKQZRd25Xq19
 PrN8tMuwsStew==
Message-ID: <sashiko-outbox-290024@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 15/26] accel/qda: Add DSP process creation and release
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-15-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-15-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:57:34 +0000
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
- [Critical] accel/qda: qda_postclose() frees live DSP heap on
  non-unplug release errors
- [High] accel/qda: use-after-free of iommu_mgr in qda_postclose() after
  rpmsg unplug
- [High] accel/qda: default QDA_ROOT_PD exposes root PD and breaks
  teardown/shim
- [High] accel/qda: failed INIT_CREATE leaves session->pd at QDA_ROOT_PD
  on release
- [High] accel/qda: qda_fastrpc_invoke() frees active heap on failed
  INIT_CREATE
- [High] accel/qda: concurrent INIT_CREATE ioctls race on xchg() and
  free active heap
- [High] accel/qda: qda_rpmsg_remove() misses put_work flush causing UAF
  on qdev
- [Medium] accel/qda: init->attrs skips unknown-bit check for admin and
  returns -EPERM
- [Medium] accel/qda: fixed 4 MiB init_mem_gem_obj undersizes DSP heap
  for larger ELFs
- [Medium] accel/qda: remote_session_id counter wraps to 0, negative, or
  live sessions
--

commit 14f8400bed358d4ef071686c2ec0068400c904bc
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add DSP process creation and release

This commit adds the DRM_IOCTL_QDA_REMOTE_SESSION_CREATE ioctl to create
a user-PD process on the DSP and sends an INIT_RELEASE request from
qda_postclose() to tear it down when the file closes.  It also tracks
the process heap GEM object and protection domain per session.

> diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
> index a5a87f4074cd1..a86c8d08deb4b 100644
> --- a/drivers/accel/qda/qda_drv.c
> +++ b/drivers/accel/qda/qda_drv.c

[ ... ]

> @@ -101,7 +105,21 @@ EXPORT_SYMBOL_FOR_MODULES(qda_session_put, "qda_fast=
rpc_shim");
> =20
>  static void qda_postclose(struct drm_device *dev, struct drm_file *file)
>  {
> -	qda_session_put(file->driver_priv);
> +	struct qda_session *session =3D file->driver_priv;
> +
> +	/*
> +	 * Only a session that created a process has one to release. The
> +	 * release is attempted whether or not the device is still plugged:
> +	 * the init memory is the process heap, which the DSP uses for as long
> +	 * as the process exists, so it must not be dropped while the DSP may
> +	 * still be writing into it. If the transport is gone the request
> +	 * fails, which is the one case where the DSP is known not to be using
> +	 * it any more.
> +	 */
> +	if (READ_ONCE(session->init_mem_gem_obj))
> +		qda_release_dsp_process(session->qda_dev, session);
> +
> +	qda_session_put(session);
>  }

[Severity: High]
Can qda_release_dsp_process() trigger a use-after-free on qdev->iommu_mgr
and qdev->ctx_xa after rpmsg unbind?

qda_init_device() allocates qdev->iommu_mgr with devm_kzalloc(qdev->dev,
...), so when qda_rpmsg_remove() runs, qda_deinit_device() destroys
mem_mgr->assignment_lock and qdev->ctx_xa, and devres frees
qdev->iommu_mgr while open DRM files still exist.  Because qda_postclose()
calls qda_release_dsp_process() without drm_dev_enter() or an unplug
check, qda_fastrpc_context_alloc() touches the destroyed ctx_xa and
qda_fastrpc_prepare_args_release_process() -> alloc_kernel_gem() ->
qda_memory_manager_assign_device() locks mem_mgr->assignment_lock on the
freed iommu_mgr before qda_rpmsg_send_msg() ever checks drm_dev_enter().
Without drm_dev_enter() in qda_postclose() and the ioctls,
drm_dev_unplug() also does not wait for concurrent close or
qda_ioctl_init_create() calls.

[Severity: Critical]
Does ignoring the error from qda_release_dsp_process() free a live DSP
process heap and reassign its SMMU context bank on non-unplug failures?

qda_release_dsp_process() can fail while the DSP is still alive without
leaving a pending context holding a session reference.  For example, an
unprivileged user holding 255 in-flight invocations on another fd
exhausts QDA_FASTRPC_CTXID_MAX in qdev->ctx_xa, making
qda_fastrpc_context_alloc() return -EBUSY before INIT_RELEASE is ever
sent.  qda_postclose() then calls qda_session_put(), which runs
dma_free_coherent() on session->init_mem_gem_obj and returns
session->assigned_iommu_dev to the shared pool so another user's session
can be assigned that same context bank while the orphaned DSP process is
still running.

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index cc7c02f6b5f3b..1eb26e30ace17 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> @@ -645,9 +696,18 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invok=
e_ctx *ctx, struct qda_msg *
>  	/* Ensure the payload is visible to the DSP before the doorbell */
>  	dma_wmb();
> =20
> -	msg->fastrpc.remote_session_id =3D ctx->session->remote_session_id;
> +	/*
> +	 * A request the driver builds for itself carries no session ID: it
> +	 * names the session in its own payload where it needs to, and a
> +	 * process being created has none yet to name.
> +	 */
> +	if (ctx->type =3D=3D QDA_FASTRPC_RMID_INVOKE_DYNAMIC)
> +		msg->fastrpc.remote_session_id =3D ctx->session->remote_session_id;
> +	else
> +		msg->fastrpc.remote_session_id =3D 0;
> +
>  	msg->fastrpc.tid =3D current->pid;
> -	msg->fastrpc.ctx =3D ctx->ctxid | QDA_USER_PD;
> +	msg->fastrpc.ctx =3D ctx->ctxid | ctx->pd;
>  	msg->fastrpc.handle =3D ctx->handle;
>  	msg->fastrpc.sc =3D ctx->sc;
>  	msg->fastrpc.addr =3D msg->phys;

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [1], can qdev->session_id_seq wrap
around and collide with 0 or an active session's remote_session_id?

qda_session_alloc() monotonically increments session_id_seq on every open
without reclaiming IDs on close.  An unprivileged process looping
open()/close() can wrap the 32-bit counter to negative values, to 0
(matching the control-message sentinel here), and back to low IDs still
owned by long-lived sessions, allowing the new session to invoke methods
on or release another session's DSP process.  Allocating IDs with an IDA
(starting at 1) and freeing them on session release would prevent
collisions.

[Severity: High]
Does leaving session->pd zero-initialized expose QDA_ROOT_PD to
unprivileged callers and switch legacy shim invocations to the root PD?

qda_session_alloc() zero-initializes session->pd, which matches
QDA_ROOT_PD (0), and neither qda_fastrpc_prepare_args_invoke() nor
qda_fastrpc_invoke_legacy() checks that the session has created a process
or attached to a PD.  An unprivileged caller invoking
DRM_IOCTL_QDA_REMOTE_INVOKE before creating a process therefore sends
requests directly to QDA_ROOT_PD without CAP_SYS_ADMIN.  In addition,
because the legacy shim does not update session->pd in this commit, every
legacy FASTRPC_IOCTL_INVOKE silently switches from QDA_USER_PD to
QDA_ROOT_PD.

[ ... ]

> +static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invok=
e_ctx *ctx, void *argp)
> +{

[ ... ]

> +	/*
> +	 * @attrs reaches the DSP unchanged in @inbuf, and the DSP acts on bits
> +	 * the kernel does not interpret, some of which ask for a more
> +	 * privileged protection domain. Reject anything outside the set a
> +	 * caller is allowed to ask for rather than forwarding it, so that a
> +	 * bit a later kernel gives a meaning to cannot be set by a caller that
> +	 * predates it either.
> +	 */
> +	if (capable(CAP_SYS_ADMIN)) {
> +		/* A signed process runs with the DSP's trust in the signature */
> +	} else if (!(init->attrs & QDA_INIT_ATTR_UNSIGNED_MODULE)) {
> +		return -EPERM;
> +	} else if (init->attrs & ~QDA_INIT_ATTR_UNPRIVILEGED) {
> +		drm_dbg_driver(&qdev->drm_dev,
> +			       "Process attributes 0x%x need CAP_SYS_ADMIN\n",
> +			       init->attrs & ~QDA_INIT_ATTR_UNPRIVILEGED);
> +		return -EPERM;
> +	}

[Severity: Medium]
Does this validation skip unknown-bit checks for CAP_SYS_ADMIN and return
-EPERM instead of -EINVAL for unprivileged callers?

Both include/uapi/drm/qda_accel.h and the comment above promise that
unknown bits in init->attrs are rejected with -EINVAL rather than
forwarded to the DSP.  Here the CAP_SYS_ADMIN branch is empty and forwards
arbitrary undefined bits into inbuf->attrs, while unprivileged callers
setting unknown bits alongside QDA_INIT_ATTR_UNSIGNED_MODULE get -EPERM.
Validating init->attrs against a defined-attributes mask with -EINVAL
before the CAP_SYS_ADMIN check would match the UAPI contract.

> +	/* The DSP loads the image into this memory and keeps using it while th=
e process runs */
> +	gem_obj =3D qda_gem_create_object(&qdev->drm_dev, qdev->iommu_mgr,
> +					QDA_FASTRPC_INIT_FILELEN_MAX, ctx->session);

[Severity: Medium]
Is a fixed 4 MiB init_mem_gem_obj allocation too small when init->filelen
approaches QDA_FASTRPC_INIT_FILELEN_MAX?

The DSP loads and relocates the ELF image into this buffer and uses the
rest as the process heap, so images larger than 1 MiB get less than 4x
headroom and images near 4 MiB leave almost no room for .bss, relocations,
or heap.  In drivers/misc/fastrpc.c:fastrpc_init_create_process(), the
allocation scales with ALIGN(max(INIT_FILELEN_MAX, (int)init.filelen * 4),
1024 * 1024).

> diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
> index e7993c3ae7c5b..0f97067d44990 100644
> --- a/drivers/accel/qda/qda_ioctl.c
> +++ b/drivers/accel/qda/qda_ioctl.c
> @@ -82,7 +82,22 @@ int qda_ioctl_gem_mmap_offset(struct drm_device *dev, =
void *data, struct drm_fil
>  	return drm_gem_dumb_map_offset(file_priv, dev, args->handle, &args->off=
set);
>  }
> =20
> -static int qda_fastrpc_invoke(void *data, struct qda_session *session)
> +/*
> + * A process created again replaces the first, so the memory held for the
> + * previous one is dropped. Swapped atomically, as ioctls on one file ca=
n run
> + * concurrently.
> + */
> +static void qda_session_set_init_mem(struct qda_session *session, struct=
 qda_gem_obj *mem)
> +{
> +	struct qda_gem_obj *old;
> +
> +	drm_gem_object_get(&mem->base);
> +	old =3D xchg(&session->init_mem_gem_obj, mem);
> +	if (old)
> +		drm_gem_object_put(&old->base);
> +}

[Severity: High]
Can two concurrent DRM_IOCTL_QDA_REMOTE_SESSION_CREATE ioctls on the same
file race on xchg() and free the active DSP process heap?

xchg() does not order the CPU-side swap against the order in which the DSP
executes the two INIT_CREATE requests:

CPU0 (Thread 1)                  CPU1 (Thread 2)
send INIT_CREATE(mem1)           send INIT_CREATE(mem2)
  [DSP runs mem1, then replaces it with mem2]
                                 qda_session_set_init_mem(mem2)
                                 qda_fastrpc_context_free(ctx2)
qda_session_set_init_mem(mem1)
  xchg() returns mem2
  drm_gem_object_put(mem2)  <-- frees active DSP heap

Serializing process creation with a per-session mutex would prevent the
CPU and DSP from disagreeing on which heap is live.

[ ... ]

> +	/*
> +	 * The init memory is the process heap: the DSP keeps using it for as
> +	 * long as the process exists. A create that failed after the DSP had
> +	 * already mapped the heap must therefore not drop it, so the session
> +	 * takes it over whichever way the request went, and a later close
> +	 * still issues the release. Only a successful create switches the
> +	 * session into the user PD.
> +	 */
> +	if (type =3D=3D QDA_FASTRPC_RMID_INIT_CREATE) {
> +		qda_session_set_init_mem(session, ctx->init_mem_gem_obj);
> +		if (!err)
> +			WRITE_ONCE(session->pd, QDA_USER_PD);
> +	}

[Severity: High]
If INIT_CREATE fails or is interrupted by a signal, does leaving
session->pd at QDA_ROOT_PD send the subsequent INIT_RELEASE to the wrong
protection domain?

INIT_CREATE is sent with ctx->pd =3D QDA_USER_PD and waits interruptibly in
qda_rpmsg_wait_for_rsp().  If a signal interrupts the wait (-ERESTARTSYS)
while the DSP creates the user-PD process, session->init_mem_gem_obj is
installed while session->pd remains QDA_ROOT_PD (0).  On close,
qda_postclose() sends INIT_RELEASE to QDA_ROOT_PD instead of QDA_USER_PD,
failing to tear down the user-PD process before qda_session_release()
frees init_mem_gem_obj and releases the SMMU context bank.

[Severity: High]
Can a failed second INIT_CREATE free the live heap of an already running
DSP process?

qda_fastrpc_prepare_args_init_create() defers validating init->filehandle
until qda_fastrpc_invoke_pack() inside qda_fastrpc_invoke_common().  If a
session already has a running DSP process and an unprivileged caller
issues a second DRM_IOCTL_QDA_REMOTE_SESSION_CREATE with an invalid
filehandle, qda_fastrpc_invoke_common() returns -ENOENT before sending
anything to the DSP, yet qda_session_set_init_mem() still swaps out and
drops the final reference on the live process's 4 MiB heap.

> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index 7cf522b42afb0..17ff981bc229a 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c

[ ... ]

>  int qda_rpmsg_wait_for_rsp(struct qda_fastrpc_invoke_ctx *ctx)
>  {
> -	return wait_for_completion_interruptible(&ctx->work);
> +	if (!ctx->is_teardown)
> +		return wait_for_completion_interruptible(&ctx->work);
> +
> +	if (!wait_for_completion_timeout(&ctx->work,
> +					 msecs_to_jiffies(QDA_FASTRPC_TEARDOWN_TIMEOUT_MS))) {
> +		drm_err_ratelimited(&ctx->qdev->drm_dev,
> +				    "Timed out waiting for the DSP to drop session %d state\n",
> +				    ctx->session->remote_session_id);
> +		return -ETIMEDOUT;
> +	}
> +
> +	return 0;
>  }

[Severity: High]
Can qda_rpmsg_remove() free qdev before ctx->put_work finishes running
qda_fastrpc_context_free()?

qdev is allocated with devm_drm_dev_alloc(), and neither sessions nor
invocation contexts hold a drm_dev_get() reference.  When the last open
file closes, qda_postclose() runs qda_release_dsp_process() right before
drm_release() drops the last drm_file reference on qdev->drm_dev, and
qda_rpmsg_remove() skips contexts whose send_ref_held was already cleared
by qda_rpmsg_cb() without flushing ctx->put_work:

CPU0 (rpmsg_cb)          CPU1 (close / remove)   kworker
drm_dev_enter()
claim_response()
complete(&ctx->work)
schedule_work(&put_work)
drm_dev_exit()
                         qda_postclose() returns
                         drm_release()
                         qda_rpmsg_remove()
                           drm_dev_unplug()
                           ...
                         devres frees qdev
                                                 context_free()
                                                   xa_erase(&ctx_xa)
                                                     <-- use-after-free

The same race occurs when the teardown wait hits -ETIMEDOUT and a late
response arrives before unbind.  Pinning qdev->drm_dev for the lifetime of
ctx or flushing the workqueue before freeing qdev would close this window.

[1] https://lore.kernel.org/r/hbrtbfpmcodd3nkaytihzki56232bws7ubbcth7ewwckw=
i5y6t@ft4ej4fr7duz

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D15
