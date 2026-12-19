Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8408B606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 22:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1Bv9r1a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D360D10E068;
	Sat, 19 Dec 2026 22:04:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8534910EB4D
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 22:04:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3C81042B7C;
 Sat, 19 Dec 2026 22:04:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A371F000D9;
 Sat, 19 Dec 2026 22:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797717864;
 bh=olo/TD0Ua7AgO8iOVW/XW2MGRm+CV5jvY4VuDZlJKkU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=e1Bv9r1arjjMTffZIQMlfxEq+SJ6LQOtDRdD4h3O1pcgMWsRutMlPiUDvzpcu0hbA
 qgwVOcspbv/wusMTcJxlgNZRzKu+nHnJFwfGnVpNBql/+Shem7f/azoY5gSmee2aaV
 OcBv6uUQfz70QKSNdsFYmXfYGoN0YBHXiRDEY4FJYf12iDYXI1/9kdsHBMiueggM+N
 b23hUL6AU4nMQB9gCLYtlSj5XYmrN8ZcUqK8CkSMQLxA5kXQwIke3Ud+nkx/uvpIPI
 KlHKtVdqvcOuFMntAj7SsdW2Pw+o77JnET7l+NNSgizHL3sSl9T0hVJ711goI5iCR1
 VnVQK8UGVKIww==
Message-ID: <sashiko-outbox-279854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] drm/etnaviv: Add an ioctl to read back the clock
 rate of jobs
To: "Christian Gmeiner" <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-7-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
 <20261219-etnaviv-gpu-freq-trace-v2-7-3cbae1b35172@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 22:04:23 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Critical] drm/etnaviv: event_free() race causes double put and UAF of
  job_history
- [High] drm/etnaviv: unbounded record_size in
  etnaviv_job_history_read() DoS
- [High] drm/etnaviv: unsynchronized event_free() can double-put
  job_history
- [Medium] drm/etnaviv: out-of-order job history recording in
  irq_handler()
- [Medium] drm/etnaviv: leaked job_history refs on pending events in
  etnaviv_gpu_unbind()
- [Medium] drm/etnaviv: unlocked gap in etnaviv_job_history_read() can
  return count 0
- [Medium] drm/etnaviv: spurious or duplicate job history records on
  timeout recovery
- [Medium] drm/etnaviv: per-record IRQ lock churn and false sharing in
  job history
- [Medium] drm/etnaviv: hang recovery resubmission can duplicate job
  history records
- [Low] drm/etnaviv: missing WRITE_ONCE() on gpu->core_rate updates
- [Low] drm/etnaviv: unchecked user pointer overflow in
  etnaviv_job_history_read()
--

commit b93339ed8a9b4203e0c07f170ff49cb93ee1e384
Author: Christian Gmeiner <cgmeiner@igalia.com>

drm/etnaviv: Add an ioctl to read back the clock rate of jobs

This commit adds a per-file, per-pipe ring buffer of the last 256 completed
jobs recording timestamps, fence IDs, and the core clock rate, along with a
DRM_IOCTL_ETNAVIV_JOB_HISTORY ioctl to read them from userspace.

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etna=
viv/etnaviv_gpu.c
> index ef4c463814393..a5abbfcafc9be 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c

[ ... ]

> @@ -1299,6 +1300,7 @@ static void event_free(struct etnaviv_gpu *gpu, uns=
igned int event)
>  		dev_warn(gpu->dev, "event %u is already marked as free",
>  			 event);
>  	} else {
> +		etnaviv_job_history_put(gpu->event[event].job_history);
>  		clear_bit(event, gpu->event_bitmap);
>  		complete(&gpu->event_free);
>  	}

[Severity: Critical]
Can concurrent calls to event_free() double-put gpu->event[event].job_histo=
ry
and cause a use-after-free?

CPU0                                CPU1
etnaviv_gpu_recover_hang()
  etnaviv_hw_reset(gpu)
  spin_lock(&gpu->event_spinlock)
  event_free(gpu, i)
    test_bit(i, event_bitmap) -> 1
                                    irq_handler()
                                      event_free(gpu, i)
                                        test_bit(i, event_bitmap) -> 1
    etnaviv_job_history_put(h)
                                        etnaviv_job_history_put(h)
                                          <-- refcount underflow / free
    clear_bit(i, event_bitmap)

etnaviv_gpu_recover_hang() ignores etnaviv_hw_reset() errors, never calls
synchronize_irq(gpu->irq) or flushes gpu->sync_point_work, and takes
spin_lock(&gpu->event_spinlock) with IRQs enabled, while irq_handler() calls
event_free() without holding gpu->event_spinlock.  Because event_free() uses
non-atomic test_bit() and does not clear job_history to NULL before calling
etnaviv_job_history_put(), both callers can drop the single event reference
and free struct etnaviv_job_history while ctx->job_history[pipe] and active
jobs still point to it.

Once recovery clears the bitmap bit, event_alloc() can also memset() and
reuse gpu->event[event] while irq_handler() is reading it in
etnaviv_event_record().  Similarly, an unflushed sync_point_worker() can
call event_free() on a slot that drm_sched_resubmit_jobs() already reused
for a new job.

Synchronizing gpu->irq and flushing gpu->sync_point_work before draining
events in etnaviv_gpu_recover_hang(), and using test_and_clear_bit() with
xchg(&gpu->event[event].job_history, NULL) in event_free(), would prevent
this.

[Severity: High]
Can an MMU exception interrupt trigger etnaviv_gpu_recover_hang() to race
with irq_handler() inside event_free() and double-put job_history?

CPU0                                CPU1
irq_handler()
  MMU_EXCEPTION:
    gpu->state =3D ETNA_GPU_STATE_FAULT
    drm_sched_fault(&gpu->sched)
                                    etnaviv_sched_timedout_job()
                                      etnaviv_gpu_recover_hang()
                                        event_free(gpu, i)
                                          test_bit(i) -> 1
  while ((event =3D ffs(intr)) !=3D 0)
    event_free(gpu, event)
      test_bit(event) -> 1
      etnaviv_job_history_put(h)
                                          etnaviv_job_history_put(h)
                                            <-- use-after-free

When an interrupt reports both VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION and a
completed event, irq_handler() sets gpu->state =3D ETNA_GPU_STATE_FAULT and
calls drm_sched_fault(&gpu->sched) before processing the event bits.
Because etnaviv_sched_timedout_job() skips the progress check in the fault
state and etnaviv_gpu_recover_hang() does not synchronize the IRQ or share a
lock with irq_handler(), both paths can pass test_bit() and put the same
job_history reference, freeing the object while it is still live.

> @@ -1489,6 +1491,15 @@ struct dma_fence *etnaviv_gpu_submit(struct etnavi=
v_gem_submit *submit)
>  		etnaviv_sync_point_queue(gpu, event[1]);
>  	}
> =20
> +	if (submit->job_history) {
> +		struct etnaviv_event *job_event =3D &gpu->event[event[0]];
> +
> +		job_event->job_history =3D
> +			etnaviv_job_history_get(submit->job_history);
> +		job_event->start_ns =3D ktime_get_ns();
> +		job_event->user_fence =3D submit->out_fence_id;
> +	}
> +
>  	gpu->event[event[0]].fence =3D gpu_fence;
>  	submit->cmdbuf.user_size =3D submit->cmdbuf.size - 8;
>  	etnaviv_buffer_queue(gpu, submit->exec_state, submit->mmu_context,

[Severity: Medium]
Does etnaviv_gpu_unbind() leak the job_history reference stored in
gpu->event[event[0]].job_history when events are still pending?

etnaviv_gpu_unbind() destroys gpu->wq, calls etnaviv_sched_fini(gpu), and
tears down GPU state without synchronizing gpu->irq or draining active bits
in gpu->event_bitmap via event_free().  Any pending or hung event with job
history enabled leaks its struct etnaviv_job_history (~14 KiB), and a later
rebind zeroes gpu->event_bitmap in etnaviv_gpu_init() without releasing
those references.

[Severity: Medium]
Can hang recovery resubmission emit duplicate drm_etnaviv_job_record entries
for the same out_fence_id?

In etnaviv_sched_timedout_job(), drm_sched_stop() detaches the hardware
fence callbacks and leaves pending jobs on sched->pending_list while the GPU
is still running during etnaviv_core_dump().  If an innocent job queued
behind the timed-out job finishes before etnaviv_hw_reset(), irq_handler()
records a history entry for submit->out_fence_id, and
drm_sched_resubmit_jobs() then calls etnaviv_gpu_submit() again for the same
submit, producing a second record with the same fence ID and potentially a
different core_rate.

[ ... ]

> @@ -1617,6 +1645,8 @@ static irqreturn_t irq_handler(int irq, void *data)
>  	u32 intr =3D gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE);
> =20
>  	if (intr !=3D 0) {
> +		/* read before a sync point worker queued below changes it */
> +		unsigned long core_rate =3D READ_ONCE(gpu->core_rate);
>  		ktime_t now =3D ktime_get();
>  		int event;
> =20

[Severity: Low]
Should the stores to gpu->core_rate in etnaviv_gpu_update_clock() and
etnaviv_gpu_unbind() use WRITE_ONCE() to pair with this READ_ONCE()?

Those writers perform plain stores under gpu->lock, which irq_handler() does
not hold.  Because neither etnaviv_hw_reset() nor etnaviv_gpu_unbind() calls
synchronize_irq(gpu->irq), irq_handler() can run concurrently with those
stores, causing a KCSAN data race and potential store tearing of the
recorded core_rate.

> @@ -1667,6 +1697,8 @@ static irqreturn_t irq_handler(int irq, void *data)
>  			 */
>  			if (fence_after(fence->seqno, gpu->completed_fence))
>  				gpu->completed_fence =3D fence->seqno;
> +			/* a reader that waited for the fence finds the record */
> +			etnaviv_event_record(&gpu->event[event], core_rate, now);
>  			dma_fence_signal_timestamp(fence, now);
> =20
>  			event_free(gpu, event);

[Severity: Medium]
Can recording directly inside the ffs(intr) loop emit job history records
out of order?

event_alloc() picks the lowest zero bit via find_first_zero_bit().  When an
older job holds event 1 and a newer job reuses event 0, and both finish in
the same interrupt, the ffs(intr) loop processes event 0 before event 1.
This assigns the newer job a smaller seq than the older job, violating the
oldest-first UAPI contract, and signals the newer job's fence before the
older job's record is written.

[Severity: Medium]
Can a timed-out job that finishes between drm_sched_stop() and
etnaviv_hw_reset() leave a spurious record in job_history?

etnaviv_sched_timedout_job() calls drm_sched_stop() without halting the GPU
or disabling its IRQ before running etnaviv_core_dump().  If the guilty job
completes on the hardware during the core dump, irq_handler() writes a
record for it even though drm_sched_resubmit_jobs() marks it -ECANCELED,
violating the UAPI contract that hung or canceled jobs have no record.

[ ... ]

> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_job_history.c b/drivers/gpu/=
drm/etnaviv/etnaviv_job_history.c
> new file mode 100644
> index 0000000000000..0c5ea1917e503
> --- /dev/null
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_job_history.c

[ ... ]

> +struct etnaviv_job_history {
> +	struct kref refcount;
> +
> +	/* protects seq and records, taken in the IRQ handler */
> +	spinlock_t lock;
> +	u64 seq;
> +	struct drm_etnaviv_job_record records[ETNA_NR_JOB_RECORDS];
> +};

[Severity: Medium]
Does packing refcount on the same cacheline as lock and seq, combined with
per-record spin_lock_irq() in etnaviv_job_history_read(), cause avoidable
IRQ lock contention and false sharing?

Every submitted job updates refcount across submit, scheduler, hardirq, and
cleanup paths on the same 64-byte cacheline as history->lock, history->seq,
and records[0].  In etnaviv_job_history_read(), acquiring and releasing
spin_lock_irq(&history->lock) once per record (up to 257 times per ioctl,
interleaved with copy_struct_to_user()) contends with irq_handler() and
widens the window for overwrite-induced short reads.  Batching snapshots
under one lock acquisition and separating refcount onto its own cacheline
would avoid this.

[ ... ]

> +	/* records can grow, a reader gets the part of each one it knows */
> +	if (args->record_size <
> +	    offsetofend(struct drm_etnaviv_job_record, reserved))
> +		return -EINVAL;
> +	size =3D min_t(u32, args->record_size,
> +		     sizeof(struct drm_etnaviv_job_record));

[Severity: High]
Can an unbounded args->record_size let an unprivileged user trigger a CPU
soft lockup inside copy_struct_to_user()?

etnaviv_job_history_read() validates only the minimum size of
args->record_size.  With args->record_size near U32_MAX and 256 completed
jobs, the loop calls copy_struct_to_user() -> clear_user() to zero up to
~1 TiB of pre-faulted user memory without cond_resched() or
fatal_signal_pending() checks, causing soft lockups and unkillable
CPU-pegging tasks on CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY
kernels.  Capping args->record_size (for example at PAGE_SIZE) would prevent
this.

[ ... ]

> +	spin_lock_irq(&history->lock);
> +	last =3D history->seq;
> +	spin_unlock_irq(&history->lock);
> +
> +	if (args->since_seq < last) {
> +		start =3D max(args->since_seq + 1, etnaviv_job_history_oldest(last));
> +		n =3D min_t(u64, last - start + 1, args->count);
> +	}
> +
> +	for (i =3D 0; i < n; i++) {
> +		void __user *dst =3D u64_to_user_ptr(args->records +
> +						   (u64)i * args->record_size);

[Severity: Low]
Can args->records + (u64)i * args->record_size overflow or truncate on
32-bit architectures?

The per-iteration addition is not checked for overflow, and on 32-bit
targets u64_to_user_ptr() silently discards the upper 32 bits instead of
rejecting an out-of-range pointer.  If the address wraps around the top of
the address space, writes are redirected to low user addresses instead of
returning -EFAULT or -EINVAL.  Validating (uintptr_t)args->records =3D=3D
args->records, checking total array size overflow, and calling access_ok()
before the loop would catch this.

> +		struct drm_etnaviv_job_record record;
> +
> +		spin_lock_irq(&history->lock);
> +		record =3D history->records[(start + i) % ETNA_NR_JOB_RECORDS];
> +		spin_unlock_irq(&history->lock);
> +
> +		/* overwritten since seq was read */
> +		if (record.seq !=3D start + i)
> +			break;

[Severity: Medium]
Can the unlocked gap between reading history->seq and reading the first ring
entry cause etnaviv_job_history_read() to return count =3D=3D 0 when unread
records exist?

CPU0                                CPU1 (<hardirq>)
etnaviv_job_history_read()
  spin_lock_irq(&history->lock)
  last =3D history->seq
  spin_unlock_irq(&history->lock)
  start =3D last - 256 + 1
                                    irq_handler()
                                      etnaviv_job_history_add()
                                        records[(last + 1) % 256] =3D ...
  spin_lock_irq(&history->lock)
  record =3D records[start % 256]
  spin_unlock_irq(&history->lock)
  record.seq !=3D start  <-- breaks at i =3D=3D 0, returns count =3D=3D 0

When a reader has fallen at least 256 jobs behind, start % 256 equals
(last + 1) % 256, which is the exact slot the next completion IRQ
overwrites.  A single IRQ in that window causes the loop to break on i =3D=
=3D 0
and return args->count =3D 0 with args->last_seq > args->since_seq, breaking
callers that loop by advancing since_seq from the last returned record.
Reading last and the first record under one lock acquisition (or advancing
start when i =3D=3D 0 sees an overwrite) would avoid returning zero records
while unread entries remain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-etnaviv-gp=
u-freq-trace-v2-0-3cbae1b35172@igalia.com?part=3D7
