Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92440606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5Ovv9il
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 027F510ED00;
	Mon, 28 Dec 2026 06:08:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64F2610ED00
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:08:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 35C5343B7C;
 Mon, 28 Dec 2026 06:08:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43231F000D9;
 Mon, 28 Dec 2026 06:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798438133;
 bh=6MpZjx33VRSMkpVoUtkw3GR+O3+CJF+Uk2qdP116iuA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=f5Ovv9ilw8+7N+JwR86Z/2hlC2VqtNAxWbE6v4T6b5awt/ht8UZxvhZn7RNBGTlqj
 efX9zPGIPPsncNHSioS97FgdEfx8CIxhB/Pxn/2SjbweTiDeWOk5WsIqIpBdU78GFg
 /S/t+IlwO49IaIzBaWSMyI2JV94rxO7JsMe0g0h1x5ZI48FfdejVUW8pLx+dDkibAu
 XgCeVIIw5t1xLkMtJ0HGsmd7EHtSSvOGLuOf4r65G8C4ytxRyWZNHaKEwxk7fGcCUb
 XTa7mY31n9AcStQRFFcNGOwKDo7K31+nETe8S5wGdxzeeFFTPmxJIKKJ4+WpfclNf2
 8X3kqVhT8LZtw==
Message-ID: <sashiko-outbox-290044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 25/26] accel/qda: Add poll mode for invocation
 completion
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-25-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-25-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:08:52 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] accel/qda: UAF of qda_dev when ctx->put_work runs after
  qda_rpmsg_remove()
- [Medium] accel/qda: unsynchronized ctx->retval race and clobbering in
  poll mode
- [Medium] accel/qda: missing release/acquire ordering for
  ctx->is_work_done
- [Medium] accel/qda: 10ms atomic udelay() busy-wait in
  qda_fastrpc_poll_for_rsp()
- [Medium] accel/qda: delayed msg_gem_obj and ctx_xa release defeats
  pool in poll mode
- [Medium] accel/qda: remote_session_id counter wraparound in
  qda_session_alloc()
- [Medium] accel/qda: unaligned payload union in struct
  drm_qda_set_option breaks ABI
--

commit 0aa1ccda9bf6ee7f1dfe12289375b52c22064b9e
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add poll mode for invocation completion

This commit adds a per-session poll mode option via DRM_IOCTL_QDA_SET_OPTION
(and the legacy FASTRPC_IOCTL_SET_OPTION) so invocations of dynamically
loaded modules in a user PD can busy-wait on a shared-memory poll word
before falling back to waiting for the rpmsg response.

[ ... ]

> diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
> index 6b2e394ca85be..bccafb3b64c81 100644
> --- a/drivers/accel/qda/qda_drv.h
> +++ b/drivers/accel/qda/qda_drv.h
> @@ -120,6 +120,12 @@ struct qda_session {
>  	 * ioctls on one file can run concurrently.
>  	 */
>  	struct qda_gem_obj *init_mem_gem_obj;
> +	/**
> +	 * @poll_mode: Poll for completion of invocations on dynamically loaded
> +	 * modules in a user PD. Set through the set-option ioctl, which can run
> +	 * concurrently with invocations on the same file.
> +	 */
> +	bool poll_mode;

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [1], can qdev->session_id_seq wrap
around in qda_session_alloc()?

Each device open increments the 32-bit signed counter with
atomic_inc_return(), without acquiring a context bank or tracking active
IDs.  Repeated open()/close() calls can wrap the counter past INT_MAX into
negative values, 0 (which qda_fastrpc_invoke_pack() reserves for
driver-internal requests), and then positive IDs still belonging to live DSP
sessions.

Allocating session IDs with an IDA starting at 1 and freeing them on session
release would prevent both non-positive IDs and collisions with live
sessions.

[ ... ]

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index 7f4eeda3984d9..2f976e46ff7f1 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> @@ -725,6 +736,54 @@ int qda_fastrpc_invoke_pack(struct qda_fastrpc_invok=
e_ctx *ctx, struct qda_msg *
>  	return 0;
>  }
> =20
> +static u32 qda_fastrpc_read_poll_addr(struct qda_fastrpc_invoke_ctx *ctx)
> +{
> +	dma_rmb();
> +
> +	return READ_ONCE(*ctx->poll_addr);
> +}
> +
> +/*
> + * Busy-wait for the DSP to write QDA_FASTRPC_POLL_RESPONSE into the pol=
l word,
> + * which saves the interrupt and scheduling latency of waiting for the r=
pmsg
> + * response. The response still arrives afterwards and drops the referen=
ce
> + * qda_rpmsg_send_msg() took for it as usual.
> + *
> + * Return: 0 if the invocation completed, negative error code if it has =
not
> + * answered within QDA_FASTRPC_POLL_MAX_TIMEOUT_US
> + */
> +static int qda_fastrpc_poll_for_rsp(struct qda_fastrpc_invoke_ctx *ctx)
> +{
> +	u32 val;
> +	int err;
> +
> +	err =3D read_poll_timeout_atomic(qda_fastrpc_read_poll_addr, val,
> +				       val =3D=3D QDA_FASTRPC_POLL_RESPONSE ||
> +				       READ_ONCE(ctx->is_work_done),
> +				       1, QDA_FASTRPC_POLL_MAX_TIMEOUT_US, false, ctx);
> +	if (err)
> +		return err;

[Severity: Medium]
Can read_poll_timeout_atomic() stall scheduling and block signals for 10 ms+
in sleepable ioctl context?

Any unprivileged user with access to the device can enable poll mode and
submit a slow user-PD invocation with handle > 20.  Because
poll_timeout_us_atomic() loops with udelay(1) without calling cond_resched()
or checking signal_pending(current), it monopolizes the CPU on
CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY kernels and ignores SIGKILL
for the full spin.  It also decrements a loop counter rather than checking
ktime_get(), so bus and barrier overhead can push the spin past 10 ms.

Bounding the loop with ktime and falling back early to
qda_rpmsg_wait_for_rsp() on need_resched() or signal_pending(current) would
avoid both stalls.

> +
> +	/* The rpmsg path records its own status, so only the poll path's is se=
t here */
> +	if (val =3D=3D QDA_FASTRPC_POLL_RESPONSE) {
> +		WRITE_ONCE(ctx->is_work_done, true);
> +		ctx->retval =3D 0;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does ctx->retval have an unsynchronized data race between the poll path and
qda_rpmsg_cb() / qda_fastrpc_flush_pending()?

Neither qda_rpmsg_cb() nor qda_fastrpc_flush_pending() checks
ctx->is_work_done before writing ctx->retval, and qda_fastrpc_poll_for_rsp()
writes ctx->retval =3D 0 without claiming send_ref_held or checking whether
is_work_done was already set:

CPU0 (poller)                     CPU1 (rpmsg / flush)
qda_fastrpc_poll_for_rsp()
  val =3D=3D QDA_FASTRPC_POLL_RESPONSE
                                  qda_fastrpc_flush_pending()
                                    ctx->retval =3D -EPIPE;
                                    WRITE_ONCE(ctx->is_work_done, true);
  WRITE_ONCE(ctx->is_work_done, true);
  ctx->retval =3D 0;                <-- clobbers -EPIPE (data race)

This races on every polled invocation where the trailing rpmsg response
arrives around poll completion.  It can overwrite a DSP error or teardown
-EPIPE with 0, or overwrite a completed poll status with -EPIPE before
qda_fastrpc_invoke_common() reads ctx->retval, causing
qda_fastrpc_cleanup_handlelist() to be skipped.  In addition,
qda_fastrpc_invoke_common() re-reads ctx->retval in drm_dbg_driver() instead
of printing err.

> +
> +static int qda_fastrpc_wait_for_completion(struct qda_fastrpc_invoke_ctx=
 *ctx)
> +{
> +	if (ctx->is_polled && !qda_fastrpc_poll_for_rsp(ctx))
> +		return 0;
> +
> +	/* Polling timed out, so fall back to waiting for the rpmsg response */
> +	ctx->is_polled =3D false;
> +
> +	return qda_rpmsg_wait_for_rsp(ctx);
> +}

[Severity: Medium]
Does leaving the send reference outstanding after poll completion defeat
session->msg_buf_pool and tie up ctx_xa slots?

Because qda_fastrpc_poll_for_rsp() does not claim send_ref_held,
ctx->refcount stays non-zero until the trailing rpmsg IRQ and the deferred
put_work worker run qda_fastrpc_context_free().  In tight back-to-back poll=
ed
invocations, the next call misses the empty pool in
qda_fastrpc_invoke_pack() and falls back to qda_gem_create_object() ->
dma_alloc_coherent() with SMMU mapping, while completed contexts continue
consuming the 255-slot ctx_xa table.

[ ... ]

> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index 326013899f031..d8d502929731a 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c
> @@ -180,6 +180,7 @@ static int qda_rpmsg_cb(struct rpmsg_device *rpdev, v=
oid *data, int len,
>  	}
> =20
>  	ctx->retval =3D resp_msg->retval;
> +	WRITE_ONCE(ctx->is_work_done, true);
>  	complete(&ctx->work);

[Severity: Medium]
Is WRITE_ONCE(ctx->is_work_done, true) missing release ordering against
ctx->retval on ARM64?

Both qda_rpmsg_cb() and qda_fastrpc_flush_pending() write ctx->retval and
then publish ctx->is_work_done with plain WRITE_ONCE(), before complete()
takes any lock.  When qda_fastrpc_poll_for_rsp() exits on
READ_ONCE(ctx->is_work_done) without waiting on ctx->work, the producer CPU
can reorder the two stores so qda_fastrpc_invoke_common() reads the initial
-1 from qda_fastrpc_context_alloc() instead of the actual status.

Pairing smp_store_release() in both writers with smp_load_acquire() in
qda_fastrpc_poll_for_rsp() would order ctx->retval before is_work_done.

[Severity: High]
Can ctx->put_work cause a use-after-free of qda_dev if qda_rpmsg_remove()
runs before system_wq executes it?

Poll mode returns to userspace before qda_rpmsg_cb() arrives, allowing
userspace to close the fd and drop the file's drm_device reference while the
context is still awaiting its rpmsg callback:

CPU0 (remove)                     CPU1 (poll / rpmsg / kworker)
                                  qda_fastrpc_poll_for_rsp() -> 0
                                  close(fd) -> drm_dev_put()
                                  qda_rpmsg_cb()
                                    send_ref_held =3D false
                                    schedule_work(&ctx->put_work)
qda_rpmsg_remove()
  drm_dev_unplug(&qdev->drm_dev)
  qda_fastrpc_flush_pending()     (skips ctx: send_ref_held is false)
  qda_deinit_device(qdev)         -> xa_destroy(&qdev->ctx_xa)
  devm_drm_dev_init_release()     -> frees qdev
                                  qda_fastrpc_context_put_wq()
                                    qda_fastrpc_context_free()
                                      xa_erase(&ctx->qdev->ctx_xa, ...)
                                        <-- use-after-free

qda_fastrpc_context_free() then touches the destroyed ctx_xa and frees GEM
objects whose drm_gem_object_release() accesses the freed
drm_device->vma_offset_manager.  Holding a drm_dev_get() reference across
the session or context lifetime and draining put_work on a dedicated
workqueue before qda_deinit_device() would prevent qdev from being freed
early.

[ ... ]

> diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
> index eca30615635f3..5b8fac6e5b57a 100644
> --- a/include/uapi/drm/qda_accel.h
> +++ b/include/uapi/drm/qda_accel.h

[ ... ]

> +struct drm_qda_set_option {
> +	__u32 request_id;
> +	union {
> +		__u32 value;
> +		__u8 reserved[28];
> +	} payload;
> +};

[Severity: Medium]
Does placing payload at offset 4 with 4-byte alignment break the promised
ABI stability if a future option adds a __u64 member?

Adding a __u64 member to union payload raises its alignment from 4 to 8 on
64-bit architectures and ARM EABI, inserting 4 bytes of padding after
request_id (shifting payload.value from offset 4 to 8) and growing
struct drm_qda_set_option from 32 to 40 bytes, which changes the
DRM_IOCTL_QDA_SET_OPTION ioctl number.  On 32-bit architectures with 4-byte
__u64 alignment such as i386, the struct would remain 32 bytes, creating a
32/64-bit compat mismatch.

Adding an explicit __u32 pad after request_id (validated to be zero in
qda_ioctl_set_option()) and sizing payload.reserved as an 8-byte-aligned
__u64 array would keep the layout fixed.

[1] https://lore.kernel.org/r/hbrtbfpmcodd3nkaytihzki56232bws7ubbcth7ewwckw=
i5y6t@ft4ej4fr7duz

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D25
