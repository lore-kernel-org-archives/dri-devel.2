Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328A0606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtpcQizo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80EC7112473;
	Wed,  9 Dec 2026 16:37:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDECE10E875
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:37:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A08DA409DA;
 Wed,  9 Dec 2026 16:37:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6731F1F00A04;
 Wed,  9 Dec 2026 16:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796834250;
 bh=SMo1MzftpOHBFMIfigJOe1AdOVzCWruM4bIj3UIvVbc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZtpcQizo7jV7wNMIUulomzyvHu1gRjJ9kOz4AmVOggZJ0RYSS6akLxFEbgs6XTJQ9
 QYhS4LoopHLdewaiw8fhwqHjEic4fj0QEop7kvNTtpmRv3gQKucw8KlItGUWPklN0Z
 P6nSm3+R571yYa11EEJsgMS5IXkOVtQtt4WtYjpnxlvdaaMiUpIV4Whs1YVv6Myys6
 XlxJdYTAnimwIt/vaXpCZobwBizf/SqpsmHTvvPwoeazkNF6dr2wsKD69GoJPwv/zG
 o9Tnvw5CVdNpU6qduq4mE6qoa/88FyUZT/ZGBAGKfo24G9FMxQJ8hTX3coj18B9v3i
 tFqEHiAevJMOw==
Message-ID: <sashiko-outbox-259175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/17] drm/panthor: Add arbitration scheduler
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261209161518.3540772-7-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-7-karunika.choo@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:37:30 +0000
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

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] drm/panthor: missing linux/hrtimer.h include in
  panthor_arbitration_sched.c
- [High] drm/panthor: infinite reset loop in arb_sched_reset_work()
- [High] drm/panthor: unbounded retry loop without timeout in
  arb_sched_retry_work()
- [High] drm/panthor: dropped GPU request in
  panthor_arbitration_sched_on_request()
- [High] drm/panthor: unratelimited dev_warn() on guest request in
  hardirq
- [Medium] drm/panthor: timers cancelled before flush_workqueue() on
  sched stop
- [Medium] drm/panthor: suspend rollback wedges scheduler without
  close_timer
- [Medium] drm/panthor: probe error path calls runtime suspend after
  *_term()
- [Medium] drm/panthor: panthor_arbitration_stop_timeout() adds
  request_timeout
- [Medium] drm/panthor: arb_sched_close_locked() leaves stale close
  retry bit set
- [Medium] drm/panthor: arb_sched_reset_work() runs twice when re-queued
  under lock
- [Low] drm/panthor: missing READ_ONCE() on writable timeout
  module_params
- [Low] drm/panthor: zero yield_timeout allows 0-ns hrtimer/reset_work
  loop
- [Low] drm/panthor: panthor_arbitration_sched_stop() kernel-doc
  inaccurate
- [Low] drm/panthor: obsolete scheduler hrtimers not cancelled on phase
  change
--

commit 177a6cf09a6f8b042e2f900775d63ff206374e29
Author: Karunika Choo <karunika.choo@arm.com>

drm/panthor: Add arbitration scheduler

This commit adds a per-partition arbitration scheduler that queues access
window GPU requests, enforces timeslices and yield/close deadlines with
hrtimers, and wires scheduler lifecycle and runtime PM hooks into the
arbitration driver.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.=
c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> index 0e8ffd3c1e6da..f26dcdcbc9198 100644
> --- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c

[ ... ]

> @@ -94,6 +123,7 @@ static int panthor_arbitration_probe(struct platform_d=
evice *pdev)
>  	of_platform_depopulate(dev);
> =20
>  err_term:
> +	panthor_arbitration_sched_term(adev);
>  	panthor_resource_group_term(adev);
>  	panthor_partition_control_term(adev);
>  	pm_runtime_put_sync_suspend(dev);

[Severity: Medium]
Does this error path invoke panthor_arbitration_runtime_suspend() on
already-terminated subsystems?

Because runtime PM is still enabled when pm_runtime_put_sync_suspend()
runs, dropping the usage count to zero synchronously calls
panthor_arbitration_runtime_suspend().  That runs
panthor_arbitration_sched_stop() after arbitration_sched_term() disabled
its works and partition IRQs were masked, and drains resource group
messages into a terminated scheduler.  Disabling runtime PM before the
*_term() calls and using pm_runtime_put_noidle() plus
pm_runtime_set_suspended(), as panthor_arbitration_remove() does, would
avoid this.

> diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sche=
d.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
> new file mode 100644
> index 0000000000000..23768739e9ef5
> --- /dev/null
> +++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
> @@ -0,0 +1,838 @@
> +// SPDX-License-Identifier: GPL-2.0 or MIT
> +/* Copyright 2026 ARM Limited. All rights reserved. */
> +
> +#include <linux/bits.h>
> +#include <linux/device.h>
> +#include <linux/kfifo.h>
> +#include <linux/moduleparam.h>
> +#include <linux/pm_runtime.h>
> +#include <linux/time.h>
> +#include <linux/types.h>

[Severity: High]
As reported by kernel test robot on v2 [1], is #include <linux/hrtimer.h>
missing here?

This file calls hrtimer_setup(), hrtimer_start(), hrtimer_cancel(), and
hrtimer_is_queued() and uses HRTIMER_MODE_REL, but none of the included
headers pull in linux/hrtimer.h directly.  On arm64 it is included
transitively via asm/elf.h -> linux/fs.h, whereas 32-bit ARM, x86
COMPILE_TEST, and UML builds fail with undeclared function errors.

[ ... ]

> +module_param(request_timeout, uint, 0644);
> +MODULE_PARM_DESC(request_timeout, "Time the GPU will be granted to the A=
W in milliseconds.");
> +
> +module_param(yield_timeout, uint, 0644);
> +MODULE_PARM_DESC(yield_timeout, "Time, in milliseconds, within which the=
 AW must yield the GPU.");

[Severity: Low]
Should yield_timeout reject a value of 0?

With yield_timeout set to 0 via sysfs or a module parameter,
arb_sched_stop_locked() and arb_sched_close_locked() arm 0-ns hrtimers,
immediately force-closing on every stop request and triggering a
self-sustaining 0-ns close_timer hardirq and reset_work loop while the
partition is closing.  If both timeouts are 0, arb_sched_wait_phase()
also times out immediately without waiting.

[ ... ]

> +static u32 panthor_arbitration_stop_timeout(struct panthor_arbitration_s=
ched *sched)
> +{
> +	u64 timeout =3D (u64)READ_ONCE(request_timeout) + READ_ONCE(yield_timeo=
ut);
> +
> +	if (timeout > (u64)INT_MAX) {
> +		dev_warn_once(sched->dev, "request/yield timeout too large.");
> +		return INT_MAX;
> +	}
> +
> +	return timeout;
> +}

[Severity: Medium]
Why does panthor_arbitration_stop_timeout() add request_timeout instead
of using 2 * yield_timeout?

The comment in panthor_arbitration_sched_stop() documents a wait of up to
2x yield_timeout, matching stop_timer plus close_timer, while
arb_sched_force_close() only waits on close_timer (1x yield_timeout).
When request_timeout is configured smaller than yield_timeout,
panthor_arbitration_sched_stop() times out prematurely during close_timer
and triggers a redundant force-close; when request_timeout is large, both
waits stall suspend and removal unnecessarily.

[ ... ]

> +		sched->stop_timer.epoch =3D sched->epoch;
> +		hrtimer_start(&sched->stop_timer.timer,
> +			      ms_to_ktime(yield_timeout), HRTIMER_MODE_REL);
> +	}
> +}

[Severity: Low]
Should yield_timeout be read with READ_ONCE() here, and similarly for
request_timeout in arb_sched_grant_locked() and yield_timeout in
arb_sched_close_locked()?

Both are 0644 writable module parameters updated concurrently without
sched->lock, and panthor_arbitration_stop_timeout() already uses
READ_ONCE().  Plain reads create an unmarked data race under KCSAN.

[ ... ]

> +	ret =3D panthor_arbitration_on_close(to_adev(sched), sched->id);
> +	if (ret =3D=3D -EAGAIN) {
> +		arb_sched_queue_retry_work(sched, PANTHOR_ARB_WORK_CLOSE);
> +	} else if (ret < 0) {
> +		dev_err(sched->dev, "%s: Failed to close AW%u. %d", sched->name,
> +			sched->active_aw_id, ret);
> +
> +		arb_sched_queue_work(sched, &sched->reset_work);
> +	}

[Severity: High]
Can this enter an infinite reset loop when closing an access window fails
or times out?

arb_sched_reset_work() calls arb_sched_force_close_locked() ->
arb_sched_close_locked() without advancing sched->epoch, clearing
sched->active_aw_id, or capping retries.  If panthor_arbitration_on_close()
returns a persistent negative error other than -EAGAIN,
__arb_sched_close_locked() immediately re-queues reset_work in a tight
zero-delay loop under spin_lock_irqsave(&sched->lock), spinning a CPU and
flooding dmesg with unratelimited dev_warn() and dev_err() logs.

If panthor_arbitration_on_close() returns 0 without generating
PART_RESET_DONE (for example after close_timer expires or when the
partition is already in PART_STATE_RESET), close_timer re-arms and queues
reset_work indefinitely, wedging the scheduler in ARB_SCHED_PHASE_LOST.

[ ... ]

> +static void arb_sched_close_locked(struct panthor_arbitration_sched *sch=
ed)
> +{
> +	int ret;
> +
> +	lockdep_assert_held(&sched->lock);
> +
> +	ret =3D __arb_sched_close_locked(sched);
> +	if (!ret) {
> +		sched->close_timer.epoch =3D sched->epoch;
> +		hrtimer_start(&sched->close_timer.timer,
> +			      ms_to_ktime(yield_timeout), HRTIMER_MODE_REL);
> +	}
> +}

[Severity: Medium]
Does arb_sched_close_locked() leave PANTHOR_ARB_WORK_CLOSE set in
sched->pending_retry_work when submission succeeds?

If panthor_arbitration_sched_on_idle() gets -EAGAIN and queues retry_work,
and arb_sched_force_close_locked() then succeeds before retry_work runs,
retry_work still sees the stale PANTHOR_ARB_WORK_CLOSE bit in
ARB_SCHED_PHASE_LOST and submits a duplicate close while the partition is
already closing.  Clearing PANTHOR_ARB_WORK_CLOSE on success prevents the
stale retry.

[ ... ]

> +static void arb_sched_reset_work(struct work_struct *work)
> +{
> +	struct panthor_arbitration_work *w =3D to_work(work);
> +	struct panthor_arbitration_sched *sched =3D
> +		container_of(w, struct panthor_arbitration_sched, reset_work);
> +
> +	guard(spinlock_irqsave)(&sched->lock);
> +	if (sched->epoch !=3D w->epoch)
> +		return;
> +
> +	if (sched->active_aw_id !=3D w->aw_id)
> +		return;
> +
> +	dev_warn(sched->dev, "%s: scheduler reset. active_aw=3D%u",
> +			sched->name, sched->active_aw_id);
> +
> +	arb_sched_force_close_locked(sched);
> +}

[Severity: Medium]
Can arb_sched_reset_work() run arb_sched_force_close_locked() twice for
the same lease if reset_work is re-queued while an earlier worker is
blocked on sched->lock?

CPU0                                kworker
                                    arb_sched_reset_work() (old lease)
                                      [WORK_STRUCT_PENDING cleared]
                                      blocks on spin_lock(&sched->lock)
spin_lock(&sched->lock)
  retire old lease, start new lease
  (epoch N+2, aw B)
  arb_sched_queue_work(&reset_work)
    reset_work.epoch =3D N+2
    reset_work.aw_id =3D B
    queue_work(&reset_work)
spin_unlock(&sched->lock)
                                      acquires sched->lock
                                      epoch/aw_id match N+2/B
                                      arb_sched_force_close_locked()
                                      spin_unlock(&sched->lock)
                                    arb_sched_reset_work() (2nd run)
                                      epoch/aw_id still match N+2/B
                                      arb_sched_force_close_locked() <-- dup

Because arb_sched_reset_work() does not consume a pending flag and
arb_sched_force_close_locked() leaves epoch and active_aw_id unchanged,
both workers execute a force-close on the same lease, resetting
close_timer or triggering spurious -EAGAIN retries.

> +static void arb_sched_retry_work(struct work_struct *work)
> +{
> +	struct panthor_arbitration_work *w =3D to_work(work);
> +	struct panthor_arbitration_sched *sched =3D
> +		container_of(w, struct panthor_arbitration_sched, retry_work);
> +	DECLARE_BITMAP(work_tmp, PANTHOR_ARB_WORK_COUNT);
> +
> +	guard(spinlock_irqsave)(&sched->lock);
> +	if (bitmap_empty(sched->pending_retry_work, PANTHOR_ARB_WORK_COUNT))
> +		return;
> +
> +	bitmap_copy(work_tmp, sched->pending_retry_work, PANTHOR_ARB_WORK_COUNT=
);
> +	bitmap_zero(sched->pending_retry_work, PANTHOR_ARB_WORK_COUNT);
> +
> +	if (sched->epoch !=3D w->epoch || sched->active_aw_id !=3D w->aw_id)
> +		return;
> +
> +	switch (sched->phase) {
> +	case ARB_SCHED_PHASE_STOPPING:
> +		if (test_bit(PANTHOR_ARB_WORK_STOP, work_tmp))
> +			arb_sched_stop_locked(sched);
> +		break;
> +	case ARB_SCHED_PHASE_CLOSING:
> +	case ARB_SCHED_PHASE_LOST:
> +		if (test_bit(PANTHOR_ARB_WORK_CLOSE, work_tmp))
> +			arb_sched_close_locked(sched);
> +		break;
> +	default:
> +		break;
> +	}
> +}

[Severity: High]
Can arb_sched_retry_work() spin a kworker at 100% CPU with no timeout when
partition commands return -EAGAIN?

Partition control commands return -EAGAIN while hardware is in
transitional states such as PART_STATE_WINDOW_OPENING or
PART_STATE_WINDOW_CLOSED.  Because arb_sched_stop_locked() and
arb_sched_close_locked() only start stop_timer and close_timer when
ret =3D=3D 0, and retry_work is a plain work_struct re-queued immediately v=
ia
queue_work(), repeated -EAGAIN livelocks the workqueue under
spin_lock_irqsave(&sched->lock) without backoff, a retry cap, or deadline
escalation.  Using delayed_work with backoff and arming the deadline timer
or bounding retries would avoid the busy-spin.

[ ... ]

> +	if (test_bit(aw_id, sched->queued_mask) ||
> +	    (sched->active_aw_id =3D=3D aw_id &&
> +	     sched->phase !=3D ARB_SCHED_PHASE_STOPPING)) {
> +		dev_warn(sched->dev, "%s: AW%u already in request queue.",
> +			 sched->name, aw_id);
> +		return -EEXIST;
> +	}

[Severity: High]
Does this check drop legitimate re-requests from active_aw_id during
ARB_SCHED_PHASE_CLOSING and ARB_SCHED_PHASE_LOST?

Both panthor_arbitration_sched_on_idle() and
arb_sched_force_close_locked() transition into CLOSING or LOST while
keeping sched->active_aw_id set until panthor_arbitration_sched_on_stopped()
runs.  If that access window requests the GPU again before the hardware
partition reset finishes, the request is rejected with -EEXIST and never
queued, stalling its GPU workloads once the old lease retires.

[Severity: High]
Should this dev_warn() be ratelimited?

panthor_arbitration_sched_on_request() runs in hardirq context under
spin_lock_irqsave(&sched->lock) on guest VM_ARB_GPU_REQUEST messages.  An
untrusted guest can send repeated duplicate requests while already active
or queued to flood kernel logs and starve the host CPU, unlike sibling
guest-triggered warnings that use dev_warn_ratelimited().

[ ... ]

> +	/* retire old lease */
> +	sched->epoch++;
> +
> +	sched->grant_previously_expired =3D false;
> +	sched->active_aw_id =3D -1;
> +	sched->phase =3D ARB_SCHED_PHASE_IDLE;
> +	bitmap_zero(sched->pending_retry_work, PANTHOR_ARB_WORK_COUNT);
> +
> +	wake_up_all(&sched->waitqueue);
> +
> +	return arb_sched_next_locked(sched);

[Severity: Low]
Should obsolete hrtimers be cancelled with hrtimer_try_to_cancel() when a
lease transitions phases or retires to ARB_SCHED_PHASE_IDLE?

grant_timer, stop_timer, and close_timer are not cancelled in
arb_sched_on_stopped_locked(), panthor_arbitration_sched_on_idle(),
arb_sched_request_stop_locked(), or arb_sched_force_close_locked().  After
a lease completes early, those timers remain armed and fire spurious
hardirq wakeups that acquire sched->lock only to discard the callback.

[ ... ]

> +err_rollback:
> +	for (; i >=3D 0; i--) {
> +		struct panthor_arbitration_sched *sched =3D adev->sched[i];
> +
> +		if (!sched)
> +			continue;
> +
> +		panthor_arbitration_sched_disable_clear(sched, ARB_SCHED_DISABLE_PM);
> +		panthor_arbitration_sched_start(sched);
> +	}

[Severity: Medium]
Does this suspend rollback leave a timed-out scheduler wedged in
ARB_SCHED_PHASE_LOST without a recovery timer?

When panthor_arbitration_sched_stop() times out in ARB_SCHED_PHASE_LOST,
it unconditionally cancels close_timer before returning -ETIMEDOUT.
err_rollback then clears ARB_SCHED_DISABLE_PM and calls
panthor_arbitration_sched_start() -> arb_sched_next_locked(), which
returns 0 immediately because sched->active_aw_id is still set, leaving
the scheduler stuck with no timer armed to recover if on_stopped() never
arrives.

[ ... ]

> +/**
> + * panthor_arbitration_sched_stop - Stop active aw and pause scheduler
> + *
> + * @sched: Pointer to arbitration scheduler
> + *
> + * This method is not IRQ safe as it waits for on_stopped() to be called.
> + */
> +int panthor_arbitration_sched_stop(struct panthor_arbitration_sched *sch=
ed)

[Severity: Low]
This kernel-doc block is missing a Return: description (triggering a W=3D1
kernel-doc warning) and states that panthor_arbitration_sched_stop()
pauses the scheduler, even though it does not set sched->disabled.
Callers must call panthor_arbitration_sched_disable_set() first, or
arb_sched_on_stopped_locked() will immediately schedule the next window.

[ ... ]

> +	/* Should no longer have any further activity. Cancel timer. */
> +	hrtimer_cancel(&sched->grant_timer.timer);
> +	hrtimer_cancel(&sched->stop_timer.timer);
> +	hrtimer_cancel(&sched->close_timer.timer);
> +	flush_workqueue(sched->wq);
> +
> +	scoped_guard(spinlock_irqsave, &sched->lock)
> +		if (sched->phase =3D=3D ARB_SCHED_PHASE_IDLE)
> +			return 0;

[Severity: Medium]
Can reset_work or retry_work re-arm hrtimers or re-queue work during
flush_workqueue(sched->wq) after hrtimer_cancel() has already finished?

CPU0                                kworker
panthor_arbitration_sched_stop()
  hrtimer_cancel(&grant_timer)
  hrtimer_cancel(&stop_timer)
  hrtimer_cancel(&close_timer)
  flush_workqueue(sched->wq)
                                    arb_sched_reset_work()
                                      arb_sched_force_close_locked()
                                        hrtimer_start(&close_timer) <-- live
  return 0

Neither arb_sched_reset_work() nor arb_sched_retry_work() checks
sched->disabled, and both remain enabled during the flush, so they can
re-arm stop_timer or close_timer (or re-queue themselves on error/-EAGAIN)
past the flush barrier.  Note that simply reversing the cancel and flush
order is not enough either without disabling or gating the work items,
since a timer expiring before hrtimer_cancel() could still queue work.

[1] https://lore.kernel.org/r/202611110840.2W7v6LAR-lkp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D6
