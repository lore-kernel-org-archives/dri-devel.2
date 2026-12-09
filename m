Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD7A606A338
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfyIspe9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5175E11246F;
	Wed,  9 Dec 2026 16:37:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E01D110E762
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:37:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C744143781;
 Wed,  9 Dec 2026 16:37:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F75E1F0092B;
 Wed,  9 Dec 2026 16:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834228;
 bh=E/1gRxalxg5edY9A/nsAH4kI4rlLrIUq0y5+j/7FDuk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dfyIspe9Qh++zGzILOkNgQwa7g0fvVPPRViHWwqXNgOzpPju76T7HEoz9R16n/egp
 +IwjHZh2HPOL5tSfgjTx9QieU8xoTGgxxFmRMmSUxRpc25b7pQoYEmsgD8FE2PM2uB
 A8fkrpgAUTeHRIRO8G4PSZpuZ9bTqi6xZ++Suc8cfbyLUrOHDSvwv5DhiN4wUnWJmP
 VyMoW85tdDncN5Dc+V67hQ5dk8ZOnDSRGNSgQPBXlUa3f4Td0EtSn1gt9lVEsDA84m
 oT6fdaQzM8gJYwmg/kgGDS0+xFpg/PS7zHjwrgrN919wXoxKk85F7XlGDPr8YpJNT4
 K3Y3OWf4HfKVQ==
Message-ID: <sashiko-outbox-259172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/17] drm/panthor: Add access-window support
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-12-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-12-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:37:08 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] drm/panthor: lost window IRQs from late INT_CLEAR in
  panthor_aw_irq_raw_hander()
- [Medium] drm/panthor: zero-delay workqueue busy loop in
  panthor_aw_msg_retry_work()
- [Medium] drm/panthor: unhandled INIT and GPU_REQUEST states in
  __panthor_aw_suspend()
- [Medium] drm/panthor: panthor_aw_request() times out if access window
  is already open
- [Medium] drm/panthor: unbounded retry loop in panthor_aw_request()
- [Medium] drm/panthor: ignored -ENOSPC in panthor_aw_send_msg()
- [Medium] drm/panthor: panthor_aw_resume() skips yield completion on
  request timeout
- [Low] drm/panthor: unchecked -EOPNOTSUPP resend in
  panthor_aw_handshake_handle()
- [Low] drm/panthor: race in panthor_aw_handshake_handle() and unlocked
  version read
--

commit a1bbb8ce7e4d5e312f50a69c25f2898850fb8bfb
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Add access-window support

This commit adds the VM-side access-window component for Mali v15 GPUs to
negotiate the AM protocol version, request and yield GPU access from the
arbiter, and defer GPU hardware info initialization until GPU access is
granted.

> diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panth=
or/panthor_aw.c
> new file mode 100644
> index 0000000000000..67d2bf8f8c7a0
> --- /dev/null
> +++ b/drivers/gpu/drm/panthor/panthor_aw.c
> @@ -0,0 +1,500 @@

[ ... ]

> +static void panthor_aw_msg_retry_work(struct work_struct *work)
> +{
> +	struct panthor_aw *aw =3D
> +		container_of(work, struct panthor_aw, msg_retry_work);
> +	struct panthor_am_msg *msg =3D &aw->msg;
> +	int ret;
> +
> +	ret =3D panthor_am_msg_retry(msg);
> +	if (ret =3D=3D -EINVAL)
> +		drm_warn(&aw->ptdev->base, "Send FIFO unexpectedly empty");
> +
> +	if (ret =3D=3D -EBUSY || ret =3D=3D -EAGAIN)
> +		queue_work(aw->wq, &aw->msg_retry_work);
> +}

[Severity: Medium]
Can this spin a kworker at 100% CPU when outgoing messages back up?

When back-to-back sends occur, such as in panthor_aw_handshake_handle(),
panthor_am_msg_retry() returns -EBUSY while AM_OUTGOING_MESSAGE_STATUS is
still set or -EAGAIN when another message remains in send_fifo.  Re-queuing
a plain work_struct with zero delay continuously acquires msg->lock with
IRQs disabled and polls MMIO until the arbiter drains the mailbox.

Switching msg_retry_work to a delayed_work with a backoff, matching
rg_retry_messages() in arbitration/panthor_resource_group.c, would avoid
busy-spinning.

> +
> +static void panthor_aw_send_msg(struct panthor_aw *aw, u64 message)
> +{
> +	struct panthor_device *ptdev =3D aw->ptdev;
> +	int ret;
> +
> +	ret =3D panthor_am_msg_send(&aw->msg, message);
> +	if (ret =3D=3D -ENOSPC)
> +		drm_err(&ptdev->base, "Send FIFO is full");
> +
> +	if (ret =3D=3D -EBUSY) {
> +		drm_dbg(&ptdev->base, "Pending messages, scheduling retry work");
> +		queue_work(aw->wq, &aw->msg_retry_work);
> +	}
> +}

[Severity: Medium]
Should panthor_aw_send_msg() propagate -ENOSPC to its callers instead of
returning void?

If the 4-entry send_fifo fills while the arbiter is slow to drain outgoing
messages, panthor_am_msg_send() drops the message, but callers like
panthor_aw_request() and __panthor_aw_suspend() still advance aw->state
(for example READY -> GPU_REQUEST or GPU_GRANTED -> YIELDING).  That
desynchronizes aw->state from the arbiter, causing 5-second timeouts and
leaving the access window open until the arbiter forces it closed.

> +
> +static void panthor_aw_handshake_handle(struct panthor_aw *aw, u64 messa=
ge)
> +{
> +	struct panthor_device *ptdev =3D aw->ptdev;
> +	bool acked =3D AM_MSG_ACK_GET(message);
> +	u8 version =3D AM_MSG_VERSION_GET(message);
> +	u8 reply_version =3D AM_MSG_CURRENT_VERSION;
> +	int ret;
> +
> +	ret =3D panthor_am_msg_version_validate(&aw->msg, version, acked,
> +					      &reply_version);
> +	if (ret =3D=3D -EOPNOTSUPP)
> +		drm_warn(&ptdev->base,
> +			 "Msg protocol version less than minimum supported (%u < %u)",
> +			 version, AM_MSG_MIN_SUPPORTED_VERSION);
> +
> +	if (!acked) {
> +		u64 reply =3D VM_ARB_INIT_MAKE(1, reply_version);
> +
> +		panthor_aw_send_msg(aw, reply);
> +
> +		guard(spinlock_irqsave)(&aw->lock);
> +
> +		/*
> +		 * If state is GPU_REQUEST, arbiter previously completed
> +		 * handshake, New INIT could mean that the arbiter was restarted
> +		 * and we need to resend GPU_REQUEST.
> +		 */
> +		if (atomic_read(&aw->state) =3D=3D PANTHOR_AW_STATE_GPU_REQUEST) {
> +			panthor_aw_send_msg(aw, VM_ARB_GPU_REQUEST);
> +			return;
> +		}
> +	}
> +
> +	scoped_guard(spinlock_irqsave, &aw->lock)
> +		panthor_aw_state_try_set(aw, PANTHOR_AW_STATE_INIT,
> +					 PANTHOR_AW_STATE_READY);
> +}

[Severity: Low]
If a restarted arbiter sends ARB_VM_INIT(ack=3D0) with an unsupported versi=
on
while aw->state is PANTHOR_AW_STATE_GPU_REQUEST, won't this still resend
VM_ARB_GPU_REQUEST to the incompatible arbiter?

Because ret =3D=3D -EOPNOTSUPP is ignored, the early return leaves aw->stat=
e in
PANTHOR_AW_STATE_GPU_REQUEST so panthor_aw_request() stalls for 5 seconds
and returns -ETIMEDOUT instead of transitioning to PANTHOR_AW_STATE_READY
and failing immediately with -EOPNOTSUPP.

Also, panthor_am_msg_version_validate() returns -EOPNOTSUPP when acked is
true and version > AM_MSG_CURRENT_VERSION, in which case the drm_warn()
message claiming version < AM_MSG_MIN_SUPPORTED_VERSION is misleading.

[Severity: Low]
Can panthor_aw_handshake_handle() race with panthor_aw_request() because
aw->lock is not taken until after panthor_aw_send_msg(aw, reply)?

CPU0 (process)                    CPU1 (<hardirq>)
panthor_aw_request()              panthor_aw_handshake_handle()
                                    panthor_am_msg_version_validate(...)
                                    panthor_aw_send_msg(aw, reply)
  lock(&aw->lock)
  state =3D GPU_REQUEST
  panthor_aw_send_msg(..., REQ)
  unlock(&aw->lock)
                                    lock(&aw->lock)
                                    if (state =3D=3D GPU_REQUEST)
                                      panthor_aw_send_msg(..., REQ)
                                        <-- duplicate GPU_REQUEST
                                    unlock(&aw->lock)

The duplicate VM_ARB_GPU_REQUEST triggers a warning and -EEXIST in
panthor_arbitration_sched_on_request(), and if panthor_aw_request() runs
before reply is sent, VM_ARB_GPU_REQUEST is transmitted ahead of
VM_ARB_INIT(ack=3D1) and dropped as pre-handshake.

Separately, panthor_aw_request() reads aw->msg.version for drm_err() under
aw->lock without aw->msg.lock, which is a data race with
panthor_am_msg_version_validate() updating msg->version under msg->lock.
Acquiring aw->lock at the start of panthor_aw_handshake_handle() and
reading msg->version under msg->lock would close both races.

[ ... ]

> +static irqreturn_t panthor_aw_irq_raw_hander(int irq, void *data)
> +{
> +	struct panthor_irq *pirq =3D data;
> +	struct panthor_device *ptdev =3D pirq->ptdev;
> +	struct panthor_aw *aw =3D ptdev->aw;
> +	u32 status;
> +
> +	scoped_guard(spinlock_irqsave, &pirq->lock) {
> +		if (pirq->state !=3D PANTHOR_IRQ_STATE_ACTIVE)
> +			return IRQ_NONE;
> +	}
> +
> +	status =3D gpu_read(pirq->iomem, INT_STAT);
> +	if (!status)
> +		return IRQ_NONE;
> +
> +	if (status & WINDOW_IRQ_MESSAGE)
> +		panthor_aw_handle_message(aw);
> +
> +	if (status & WINDOW_IRQ_WINDOW_CLOSED)
> +		panthor_aw_handle_window_closed(aw);
> +
> +	if (status & WINDOW_IRQ_WINDOW_OPENED)
> +		panthor_aw_handle_window_opened(aw);
> +
> +	gpu_write(pirq->iomem, INT_CLEAR, status);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can clearing INT_CLEAR after handling WINDOW_IRQ_WINDOW_OPENED and
WINDOW_IRQ_WINDOW_CLOSED lose newly latched window-transition interrupts?

CPU0 (<hardirq>)                  Hardware / Arbiter
panthor_aw_irq_raw_hander()
  status =3D gpu_read(..., INT_STAT)
  panthor_aw_handle_window_opened()
    if (!panthor_aw_is_open(aw))
      return;
                                  opens window, latches WINDOW_OPENED
  gpu_write(..., INT_CLEAR, status)
    <-- clears new WINDOW_OPENED

The same race applies in reverse for WINDOW_IRQ_WINDOW_CLOSED when
panthor_aw_handle_window_closed() returns early on panthor_aw_is_open().
Losing the interrupt leaves aw->state out of sync with the hardware window
state, causing 5-second timeouts in panthor_aw_request() or
__panthor_aw_suspend() or leaving aw->state in GPU_GRANTED after the
window closes.

Clearing the window open/close bits in INT_CLEAR before reading
WINDOW_STATUS would prevent new transitions from being erased.

[ ... ]

> +static int panthor_aw_request(struct panthor_aw *aw)
> +{
> +	enum panthor_aw_state state;
> +	u32 timeout_ms;
> +	int ret;
> +
> +again:
> +	scoped_guard(spinlock_irqsave, &aw->lock) {
> +		state =3D atomic_read(&aw->state);
> +
> +		switch (state) {
> +		case PANTHOR_AW_STATE_GPU_GRANTED:
> +			return 0;
> +		case PANTHOR_AW_STATE_SUSPEND_PENDING:
> +			return -EAGAIN;
> +		case PANTHOR_AW_STATE_INIT:
> +			panthor_aw_handshake_init(aw);
> +			timeout_ms =3D PANTHOR_AW_HANDSHAKE_TIMEOUT_MS;
> +			break;
> +		case PANTHOR_AW_STATE_READY:
> +			if (!panthor_am_msg_supported(&aw->msg)) {
> +				drm_err(&aw->ptdev->base,
> +					"unsupported protocol version 0x%x. MIN: 0x%x CUR: 0x%x",
> +					aw->msg.version,
> +					AM_MSG_MIN_SUPPORTED_VERSION,
> +					AM_MSG_CURRENT_VERSION);
> +				return -EOPNOTSUPP;
> +			}
> +
> +			panthor_aw_state_set(aw, PANTHOR_AW_STATE_GPU_REQUEST);
> +			panthor_aw_send_msg(aw, VM_ARB_GPU_REQUEST);
> +			fallthrough;

[Severity: Medium]
What happens here if the access window is already open when
panthor_aw_init() probes, for instance after a VM reboot or kexec while
the host arbiter stayed running with this AW granted?

panthor_aw_handle_window_opened() ignores WINDOW_IRQ_WINDOW_OPENED while
in PANTHOR_AW_STATE_INIT, and panthor_aw_request() never checks
panthor_aw_is_open(aw) in PANTHOR_AW_STATE_READY.  On the arbiter side,
panthor_arbitration_sched_on_request() rejects VM_ARB_GPU_REQUEST with
-EEXIST because this AW is already active, so no WINDOW_OPENED interrupt
arrives and panthor_aw_request() times out after 5 seconds.

On error unwind, __panthor_aw_suspend() sees PANTHOR_AW_STATE_READY and
returns without sending VM_ARB_GPU_STOPPED, so subsequent probe attempts
keep failing the same way.

> +		case PANTHOR_AW_STATE_GPU_REQUEST:
> +			timeout_ms =3D PANTHOR_AW_GPU_REQUEST_TIMEOUT_MS;
> +			break;
> +		case PANTHOR_AW_STATE_YIELDING:
> +			timeout_ms =3D PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS;
> +			break;
> +		}
> +
> +		state =3D atomic_read(&aw->state);
> +	}
> +
> +	ret =3D panthor_aw_wait_cond(aw, atomic_read(&aw->state) !=3D state, ti=
meout_ms);
> +	if (ret) {
> +		scoped_guard(spinlock_irqsave, &aw->lock) {
> +			switch (atomic_read(&aw->state)) {
> +			case PANTHOR_AW_STATE_GPU_GRANTED:
> +				return 0;
> +			case PANTHOR_AW_STATE_GPU_REQUEST:
> +				panthor_aw_state_set(aw, PANTHOR_AW_STATE_READY);
> +				break;
> +			default:
> +				break;
> +			}
> +		}
> +
> +		return ret;
> +	}
> +
> +	goto again;
> +}

[Severity: Medium]
Can this goto again loop indefinitely in uninterruptible sleep if
WINDOW_CLOSED interrupts repeatedly arrive while in
PANTHOR_AW_STATE_GPU_REQUEST?

panthor_aw_handle_window_closed() transitions GPU_REQUEST back to READY,
waking panthor_aw_wait_cond() with ret =3D=3D 0.  Each jump to again resets
timeout_ms to a fresh 5 seconds and sends another VM_ARB_GPU_REQUEST with
no retry cap or overall deadline, which can hang probe or PM resume.

> +
> +static int __panthor_aw_suspend(struct panthor_aw *aw)
> +{
> +	scoped_guard(spinlock_irqsave, &aw->lock) {
> +		switch (atomic_read(&aw->state)) {
> +		case PANTHOR_AW_STATE_READY:
> +			return 0;
> +		case PANTHOR_AW_STATE_SUSPEND_PENDING:
> +			return 0;
> +		case PANTHOR_AW_STATE_GPU_GRANTED:
> +			panthor_aw_state_set(aw, PANTHOR_AW_STATE_YIELDING);
> +			panthor_aw_send_msg(aw, VM_ARB_GPU_STOPPED);
> +			break;
> +		default:
> +			break;
> +		}
> +	}
> +
> +	return panthor_aw_state_wait(aw, PANTHOR_AW_STATE_READY,
> +				     PANTHOR_AW_STATE_TRANSITION_TIMEOUT_MS);
> +}

[Severity: Medium]
Should __panthor_aw_suspend() handle PANTHOR_AW_STATE_INIT and
PANTHOR_AW_STATE_GPU_REQUEST explicitly instead of falling into
panthor_aw_state_wait()?

When panthor_aw_init() fails after a handshake timeout in
PANTHOR_AW_STATE_INIT, panthor_aw_unplug() calls __panthor_aw_suspend()
and blocks for another 5 seconds waiting for READY even though GPU access
was never acquired.

If __panthor_aw_suspend() runs in PANTHOR_AW_STATE_GPU_REQUEST, a
WINDOW_OPENED interrupt during the wait transitions aw->state to
PANTHOR_AW_STATE_GPU_GRANTED instead of yielding, so suspend times out
and masks IRQs with the access window left open.

[ ... ]

> +int panthor_aw_resume(struct panthor_device *ptdev)
> +{
> +	struct panthor_aw *aw =3D ptdev->aw;
> +	int ret;
> +
> +	if (!aw)
> +		return 0;
> +
> +	panthor_aw_irq_resume(&aw->irq);
> +	enable_and_queue_work(aw->wq, &aw->msg_retry_work);
> +
> +	ret =3D panthor_aw_request(aw);
> +	if (ret) {
> +		drm_warn(&ptdev->base, "Timedout waiting for GPU to be granted");
> +		goto err_out;
> +	}
> +
> +	return 0;
> +
> +err_out:
> +	panthor_aw_irq_suspend(&aw->irq);
> +	disable_work_sync(&aw->msg_retry_work);
> +	return ret;
> +}

[Severity: Medium]
Can err_out leave the access window open if a late WINDOW_OPENED arrives
between panthor_aw_request() timing out and panthor_aw_irq_suspend()?

CPU0 (resume)                     CPU1 (<hardirq>)
panthor_aw_request()
  timeout: lock(&aw->lock)
  state =3D READY
  unlock(&aw->lock)
                                  panthor_aw_handle_window_opened()
                                    state =3D YIELDING
                                    panthor_aw_send_msg(..., GPU_STOPPED)
                                      (queued on msg_retry_work)
panthor_aw_resume() err_out:
  panthor_aw_irq_suspend()
  disable_work_sync(msg_retry_work) <-- drops retry before send completes

Unlike panthor_aw_unplug() and panthor_aw_suspend(), err_out skips
__panthor_aw_suspend(aw), so VM_ARB_GPU_STOPPED may never be sent and the
window stays open across suspend with aw->state left in YIELDING.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D11
