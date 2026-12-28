Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB840606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDtkn0f3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3367610E10E;
	Mon, 28 Dec 2026 05:59:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CA2C10E10E
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:58:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AC4C260F1B;
 Mon, 28 Dec 2026 05:58:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C2B1F000D9;
 Mon, 28 Dec 2026 05:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798437535;
 bh=TLNHP/r8yQ7zHsymFqWc4Zvzo2rhg5VbkHOBnWmLUOs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BDtkn0f3WRkjCMJvMTCKHSR2E5C+epScDWff4+KMWLn4hY8oMYPieCk8RoxmevIvR
 OYDUcDyaxjDU6mikQJdUT6TKIf7pmQYD0Yex75Lj7QR4eDLxVMhwCLB+P/BSGsDIH3
 rir+6a9V8mQMNPcRXe9pHA1PEs1zJswK8a7leodW/AbjtgFqJ9e6mWpPw9OXwwnrCB
 qqBYCSo2v4gz6/ctEn5tTNn4y3c4BW08F34KRBnrbnEv+wbK4m9LoyBMhH1RmkHotE
 DRgJi6gf2ZLNxc15A/EBpTnC1qtGlXV4qAQAQj5lTLn8ZBwgWGkWvBjCz89d8DBwD7
 ncHgM7A3+icsA==
Message-ID: <sashiko-outbox-290029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/26] accel/qda: Add RPMsg send and response dispatch
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-11-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-11-dedb074068b7@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:58:54 +0000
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
- [High] accel/qda: hardirq lock inversion on ctx_xa.xa_lock in
  qda_fastrpc
- [High] accel/qda: negative returns in qda_rpmsg_cb() stall qcom_smd RX
  FIFO
- [High] accel/qda: unawaited put_work in qda_rpmsg_cb() causes UAF on
  remove
- [High] accel/qda: drm_dev_enter() across blocking rpmsg_send()
  deadlocks unplug
- [Medium] accel/qda: missing 0xABCDABCD PD exit filter in
  qda_rpmsg_cb()
- [Medium] accel/qda: signed-to-unsigned len check bypass in
  qda_rpmsg_cb()
- [Medium] accel/qda: unconditional put_work in qda_rpmsg_cb() delays
  ctx_xa reuse
- [Low] accel/qda: data race on ctx->ctxid in
  qda_fastrpc_context_alloc()
- [Low] accel/qda: unordered dev_set_drvdata() races with qda_rpmsg_cb()
- [Low] accel/qda: qda_rpmsg_send_msg() mixes scoped_guard() with goto
  unwinding
- [Low] accel/qda: unused and missing header includes in qda_rpmsg.c
--

commit 282fbdbb4d729963bf8aa008eb3486d31a57b228
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Add RPMsg send and response dispatch

This commit adds the FastRPC wire message definitions, RPMsg send and
wait helpers, and response dispatch in qda_rpmsg_cb(), deferring the
response handler's kref_put() to a workqueue.

> diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fast=
rpc.c
> index 5b1bf6a226fac..cc8f4c374e8cf 100644
> --- a/drivers/accel/qda/qda_fastrpc.c
> +++ b/drivers/accel/qda/qda_fastrpc.c

[ ... ]

> +struct qda_fastrpc_invoke_ctx *qda_fastrpc_claim_response(struct qda_dev=
 *qdev, u64 wire_ctx)
> +{
> +	struct qda_fastrpc_invoke_ctx *ctx;
> +
> +	guard(spinlock_irqsave)(&qdev->ctx_xa.xa_lock);

[Severity: High]
Can this deadlock on ctx_xa.xa_lock when an RPMsg RX interrupt preempts
process-context XArray updates?

On Qualcomm RPMsg transports (both qcom_glink_smem and qcom_smd), the
endpoint callback runs in hardirq context.  Meanwhile,
qda_fastrpc_context_alloc() calls xa_alloc_cyclic() and
qda_fastrpc_context_free() calls xa_erase(), both of which take
ctx_xa.xa_lock via plain xa_lock() with interrupts enabled:

qda_fastrpc_context_alloc()
  xa_alloc_cyclic(&qdev->ctx_xa, ...)
    xa_lock(&qdev->ctx_xa)
    <hardirq>
      qcom_glink_smem_intr() -> ... -> qda_rpmsg_cb()
        qda_fastrpc_claim_response()
          spin_lock_irqsave(&qdev->ctx_xa.xa_lock)  <-- spins forever

In addition, qda_alloc_device() initializes ctx_xa with only
XA_FLAGS_ALLOC1, omitting XA_FLAGS_LOCK_IRQ which __xas_nomem() requires
for IRQ-safe locking with GFP_KERNEL.  Initializing ctx_xa with
XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_IRQ and using IRQ-safe XArray helpers
(such as xa_alloc_cyclic_irq() and xa_erase_irq()) would avoid this.

> +
> +	ctx =3D xa_load(&qdev->ctx_xa, FIELD_GET(QDA_FASTRPC_CTXID_MASK, wire_c=
tx));
> +	if (!ctx)
> +		return NULL;
> +
> +	/*
> +	 * Context IDs are only 8 bits wide and are recycled once an invocation
> +	 * is freed, so a late or duplicate response may name an ID that now
> +	 * belongs to a newer one. The sequence number tells the two apart.
> +	 */
> +	if (FIELD_GET(QDA_FASTRPC_CTXID_SEQ_MASK, wire_ctx) !=3D
> +	    FIELD_GET(QDA_FASTRPC_CTXID_SEQ_MASK, ctx->ctxid))
> +		return NULL;

[Severity: Low]
Does reading ctx->ctxid here race with qda_fastrpc_context_alloc()?

qda_fastrpc_context_alloc() publishes ctx into ctx_xa via
xa_alloc_cyclic() and only assigns ctx->ctxid afterward without holding
ctx_xa.xa_lock.  If a stale response for that recycled ID arrives in that
window, qda_fastrpc_claim_response() reads ctx->ctxid before checking
ctx->send_ref_held, causing a data race.

Setting ctx->ctxid under ctx_xa.xa_lock (using __xa_alloc_cyclic()) or
checking !ctx->send_ref_held before reading ctx->ctxid would close the
race.

[ ... ]

> diff --git a/drivers/accel/qda/qda_rpmsg.c b/drivers/accel/qda/qda_rpmsg.c
> index 7f08da391742c..a99ca8fc28e79 100644
> --- a/drivers/accel/qda/qda_rpmsg.c
> +++ b/drivers/accel/qda/qda_rpmsg.c
> @@ -1,14 +1,18 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>  #include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/completion.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/rpmsg.h>
> -#include <linux/string.h>
> +#include <linux/wait.h>

[Severity: Low]
This removes <linux/string.h> even though qda_rpmsg_resolve_domain()
still calls strncmp(), while adding unused <linux/bitfield.h> and
<linux/wait.h> (and relying on transitive includes for cleanup.h,
spinlock.h, and workqueue.h).  A later patch in the series, commit
"accel/qda: Add Audio protection domain attach and its remote heap",
restores <linux/string.h>.

[ ... ]

> +int qda_rpmsg_send_msg(struct qda_dev *qdev, struct qda_msg *msg)
> +{
> +	struct qda_fastrpc_invoke_ctx *ctx =3D msg->fastrpc_ctx;
> +	int ret, idx;
> +
> +	if (!drm_dev_enter(&qdev->drm_dev, &idx))
> +		return -ENODEV;
> +
> +	if (!qdev->rpdev) {
> +		ret =3D -ENODEV;
> +		goto out_exit;
> +	}
> +
> +	kref_get(&ctx->refcount);
> +	scoped_guard(spinlock_irqsave, &qdev->ctx_xa.xa_lock)
> +		ctx->send_ref_held =3D true;

[Severity: Low]
qda_rpmsg_send_msg() mixes goto-based unwinding (goto out_exit) with
scoped_guard() in a newly added function.  Returning -ENODEV after
drm_dev_exit(idx) inline (or using explicit spin_lock_irqsave/unlock)
would follow the cleanup.h convention.

> +
> +	ret =3D rpmsg_send(qdev->rpdev->ept, &msg->fastrpc, sizeof(msg->fastrpc=
));

[Severity: High]
Can holding drm_dev_enter() across a blocking rpmsg_send() deadlock
device unplug and DSP subsystem restart?

When a DSP hangs or crashes, it stops draining the TX FIFO, leaving
callers blocked in rpmsg_send() while holding the drm_unplug_srcu read
lock.  During teardown, rpmsg_dev_remove() calls qda_rpmsg_remove()
before rpmsg_destroy_ept().

On qcom_smd, __qcom_smd_send() waits without a timeout until
channel->state leaves SMD_CHANNEL_OPENED, which only happens in
qcom_smd_destroy_ept() after qda_rpmsg_remove() returns:

CPU0                                 CPU1
qda_rpmsg_send_msg()
  drm_dev_enter(&qdev->drm_dev, ...)
  rpmsg_send()
    __qcom_smd_send()
      wait_event_interruptible(...)
                                     qcom_smd_unregister_edge()
                                       rpmsg_dev_remove()
                                         qda_rpmsg_remove()
                                           drm_dev_unplug()
                                             synchronize_srcu()  <-- waits
                                         rpmsg_destroy_ept()     <-- blocked

On qcom_glink, a remote close runs qcom_glink_rx_close() ->
qda_rpmsg_remove() -> drm_dev_unplug() on glink->rx_work before
abort_tx is set; if SSR then calls qcom_glink_native_remove(), it waits
in cancel_work_sync(&glink->rx_work) before setting glink->abort_tx,
forming an uninterruptible deadlock against a sender in qcom_glink_tx().

Using rpmsg_trysend() or not holding drm_dev_enter() across the blocking
send would break this circular dependency.

[ ... ]

>  static int qda_rpmsg_cb(struct rpmsg_device *rpdev, void *data, int len,
>  			void *priv, u32 src)
>  {
> -	return 0;
> +	struct qda_dev *qdev =3D dev_get_drvdata(&rpdev->dev);

[Severity: Low]
Can qda_rpmsg_cb() observe a non-NULL qdev before its fields are
initialized on weakly-ordered architectures?

rpmsg_dev_probe() creates and opens the endpoint before qda_rpmsg_probe()
runs, and qda_rpmsg_alloc_and_init_qdev() publishes qdev via a plain
dev_set_drvdata() immediately after devm_drm_dev_alloc() and
xa_init_flags().  On arm64, an early DSP message on another CPU can read
the non-NULL pointer before those initialization stores (including
ctx_xa.xa_lock) are visible.

Pairing smp_store_release() (or smp_wmb() before dev_set_drvdata()) with
smp_load_acquire() in qda_rpmsg_cb() would order publication properly.

> +	struct qda_invoke_rsp *resp_msg =3D data;
> +	struct qda_fastrpc_invoke_ctx *ctx;
> +	int ret =3D 0, idx;
> +
> +	if (!qdev)
> +		return -ENODEV;
> +
> +	if (!drm_dev_enter(&qdev->drm_dev, &idx))
> +		return -ENODEV;
> +
> +	if (len < sizeof(*resp_msg)) {
> +		ret =3D -EINVAL;
> +		goto out_exit;
> +	}

[Severity: Medium]
Can a negative len bypass this length check and cause an out-of-bounds
read?

len is a signed int, so comparing it with sizeof(*resp_msg) (size_t)
converts negative values to large unsigned ones.  On qcom_smd,
qcom_smd_channel_intr() stores the remote 32-bit pktlen into signed int
channel->pkt_size and can pass a negative len with a pointer near the
end of channel->rx_fifo, causing resp_msg->ctx and resp_msg->retval to
read past rx_fifo.

Checking len < 0 || (size_t)len < sizeof(*resp_msg) (or casting
sizeof(*resp_msg) to int) avoids the conversion.

[ ... ]

> +	ctx =3D qda_fastrpc_claim_response(qdev, resp_msg->ctx);

[Severity: Medium]
Does qda_rpmsg_cb() need to filter out the 0xABCDABCD DSP PD exit
notification sentinel before looking up the context?

Newer Qualcomm DSP firmware sends PD exit notifications with
resp_msg->ctx set to 0xABCDABCD (handled by FASTRPC_DSP_PD_NOTIFY_CTX in
drivers/misc/fastrpc.c).  Because qda_fastrpc_claim_response() ignores
bits [7:0], 0xABCDABCD matches ID 0xAB (171) and sequence 0xABCD
(43,981), so a PD exit arriving while that invocation is in flight would
prematurely complete it and release its DMA buffers while the DSP is
still using them.

Dropping resp_msg->ctx =3D=3D 0xABCDABCD with return 0 before
qda_fastrpc_claim_response() avoids both the collision and spurious
-ENOENT returns on PD exits.

> +	if (!ctx) {
> +		drm_dbg_driver(&qdev->drm_dev, "Nothing to complete for response 0x%ll=
x\n",
> +			       resp_msg->ctx);
> +		ret =3D -ENOENT;
> +		goto out_exit;
> +	}

[Severity: High]
Does returning a negative error from qda_rpmsg_cb() permanently wedge
the RX FIFO on qcom_smd?

qda_rpmsg_of_match binds compatible "qcom,fastrpc", which SoCs like
msm8916 and msm8996 instantiate over qcom_smd.  In qcom_smd, any
negative return from the endpoint callback prevents the transport from
advancing past the packet:

drivers/rpmsg/qcom_smd.c:qcom_smd_channel_recv_single() {
    ...
	ret =3D ept->cb(ept->rpdev, ptr, len, ept->priv, RPMSG_ADDR_ANY);
	if (ret < 0)
		return ret;

	/* Only forward the tail if the client consumed the data */
	qcom_smd_channel_advance(channel, len);
    ...
}

When qda_rpmsg_cb() returns -ENOENT for a stale or duplicate response
(or -EINVAL for a short packet, or -ENODEV during teardown), that packet
stays at the head of the RX FIFO and is re-delivered on every subsequent
interrupt, stalling all later DSP responses.  Returning 0 after logging
for intentionally dropped packets would let the transport advance.

> +
> +	ctx->retval =3D resp_msg->retval;
> +	complete(&ctx->work);
> +
> +	/*
> +	 * Release the reference just claimed. This callback runs in atomic
> +	 * context, and if it drops the last reference the context's DMA
> +	 * buffers are freed, which must not happen here.
> +	 */
> +	schedule_work(&ctx->put_work);

[Severity: Medium]
Does scheduling put_work unconditionally on every response add
unnecessary kworker wakeups and delay ctx_xa slot reuse?

On the normal synchronous path, the waiting caller still holds its own
reference on ctx when complete(&ctx->work) runs, so the reference
dropped here is not the final one.  Deferring it to system_percpu_wq
wakes a kworker on every invocation and keeps the slot in the 255-entry
ctx_xa pinned until the worker runs, risking spurious -EBUSY failures
under high-rate workloads.

Using refcount_dec_not_one(&ctx->refcount.refcount) and scheduling
put_work only when it returns false avoids the workqueue hop on the
common path.

> +
> +out_exit:
> +	drm_dev_exit(idx);

[Severity: High]
Can ctx->put_work run after qda_rpmsg_remove() destroys ctx_xa or frees
qdev, causing a use-after-free?

qda_rpmsg_cb() queues ctx->put_work on system_percpu_wq and immediately
calls drm_dev_exit(idx) without pinning qdev or tracking the pending
work.  drm_dev_unplug() in qda_rpmsg_remove() only waits for active
drm_dev_enter() readers, not for queued work items:

CPU0                              kworker
qda_rpmsg_cb()
  drm_dev_enter(&qdev->drm_dev)
  schedule_work(&ctx->put_work)
  drm_dev_exit(idx)

qda_rpmsg_remove()
  drm_dev_unplug(&qdev->drm_dev)
  qda_deinit_device(qdev)
    xa_destroy(&qdev->ctx_xa)
  (qdev freed on last drm_dev put)
                                  qda_fastrpc_context_put_wq()
                                    kref_put(&ctx->refcount, ...)
                                      qda_fastrpc_context_free()
                                        xa_erase(&ctx->qdev->ctx_xa, ...)
                                          <-- use-after-free

On module unload, qda_fastrpc_context_put_wq() can also run after module
text is unmapped.  Queuing put_work on a per-device workqueue that
qda_rpmsg_remove() flushes and destroys after drm_dev_unplug() and
before qda_deinit_device() would ensure all pending puts complete first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D11
