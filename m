Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEBB606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYQKBFtb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE5B910EE88;
	Fri, 11 Dec 2026 18:59:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A45C910EE88
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:59:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8AFCE40D52;
 Fri, 11 Dec 2026 18:59:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE651F01562;
 Fri, 11 Dec 2026 18:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797015551;
 bh=2UmJe9OGqs1P3Rkg6D/R5JzbY+GZzVfFWB6Aqo29wzA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mYQKBFtbnpVaf/mSuPyacieX8KBHZiNlPayNhEGL6aB3sSVPSUf4YrKYL+J5Lt01X
 50wtQ82rKNy+w0+jxWYHFr5wiwUQiSiluyo/Yof9kiBtvhzbFk7ovwvAk8DSXX27aD
 EDenqbc8gTysR0dR/dl3TeLR9QNd/mqaUEkmkK51/t5HnTcL+TY2wB7Sng7XKYKBFt
 eM/kKn70v9k9pZonnBKCJMbqazC4mdLfVP2vIG4uRrA0MPjfFd+f5a05d9Ct3Ihpz5
 PuIx9bykdHl/1T1nd0Y8de0kMoENqSYYFxtCB+oJsx+TQAgZeCZO7fiOL46XtvrlqQ
 aRTsAk+zEKN/Q==
Message-ID: <sashiko-outbox-264348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/3] drm/panthor: Implement performance counter
 firmware sampling
To: "Lukas Zapolskas" <lukas.zapolskas@arm.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261211-panthor-performance-counters-v9-2-7d063d245dc3@arm.com>
References: <20261211-panthor-performance-counters-v9-0-7d063d245dc3@arm.com>
 <20261211-panthor-performance-counters-v9-2-7d063d245dc3@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:59:10 +0000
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

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [High] drm/panthor: compress_enable_mask() miscomputes masks on
  64-counter GPUs
- [Medium] drm/panthor: missing GLB_PERFCNT_EN in ack_irq_mask causes
  100ms stalls
- [Medium] drm/panthor: perf session ops ignore fw_events_paused during
  GPU reset
- [Medium] drm/panthor: fw_events_paused stays stuck true after
  perf_enable() failure
- [Medium] drm/panthor: automatic FW samples prematurely complete perf
  session requests
- [Medium] drm/panthor: perf_session_add() unwind corrupts FW ring after
  enable failure
- [Medium] drm/panthor: GLB_PERFCNT_OVERFLOW silently dropped when ring
  indices match
- [Medium] drm/panthor: panthor_perf_handle_fw_events() reads insert_idx
  before ack
- [Medium] drm/panthor: FW perf ringbuffer not zeroed before re-enabling
  sampling
- [Medium] drm/panthor: missing DMA barriers in
  panthor_perf_handle_fw_events()
- [Medium] drm/panthor: missing counters_per_block bounds checks in perf
  FW setup
- [Medium] drm/panthor: perf suspend/resume wakes highpri workqueue with
  no sessions
- [Medium] drm/panthor: perf sample copy does WC RMWs and repeated
  div_u64() calls
- [Medium] drm/panthor: panthor_perf_unplug() leaves per-session runtime
  PM refs held
- [Medium] drm/panthor: pending manual perf samples lost across reset
  and resume
- [Medium] drm/panthor: race between perf_enable() and
  panthor_perf_sample_worker()
- [Low] drm/panthor: mixing goto and guard() helpers in panthor_perf.c
--

commit 5825506702a37b04190c280c5fa53fe42da871ff
Author: Lukas Zapolskas <lukas.zapolskas@arm.com>

drm/panthor: Implement performance counter firmware sampling

This commit wires up firmware performance counter sampling in panthor,
adding the kernel-FW ringbuffer, IRQ-driven sample accumulation worker,
session state transitions, and suspend/resume and reset hooks.

> diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panth=
or/panthor_fw.c
> index c4be719ea05cb..f9d423e8a6f47 100644
> --- a/drivers/gpu/drm/panthor/panthor_fw.c
> +++ b/drivers/gpu/drm/panthor/panthor_fw.c
> @@ -1073,9 +1073,12 @@ static void panthor_fw_init_global_iface(struct pa=
nthor_device *ptdev)
> =20
>  	/* Enable interrupts we care about. */
>  	glb_iface->input->ack_irq_mask =3D GLB_CFG_ALLOC_EN |
> +					 GLB_PERFCNT_SAMPLE |
>  					 GLB_PING |
>  					 GLB_CFG_PROGRESS_TIMER |
>  					 GLB_CFG_POWEROFF_TIMER |
> +					 GLB_PERFCNT_THRESHOLD |
> +					 GLB_PERFCNT_OVERFLOW |
>  					 GLB_IDLE_EN |
>  					 GLB_IDLE;

[Severity: Medium]
Should GLB_PERFCNT_EN also be included in ack_irq_mask?

panthor_perf_fw_start_sampling() and panthor_perf_fw_stop_sampling() call
panthor_fw_glb_wait_acks() with a 100 ms timeout for GLB_PERFCNT_EN.
panthor_fw_wait_acks() only busy-polls for 10 microseconds before sleeping
on req_waitqueue, so without GLB_PERFCNT_EN in ack_irq_mask any enable or
disable that takes longer than 10 microseconds stalls for the full 100 ms
while holding perf->op_lock.

> diff --git a/drivers/gpu/drm/panthor/panthor_perf.c b/drivers/gpu/drm/pan=
thor/panthor_perf.c
> index 4a3306857ff2a..c5b1f1cb4f515 100644
> --- a/drivers/gpu/drm/panthor/panthor_perf.c
> +++ b/drivers/gpu/drm/panthor/panthor_perf.c

[ ... ]

> +static u32 compress_enable_mask(u32 counters, const unsigned long *const=
 src)
> +{
> +	size_t i;
> +	u32 result =3D 0;
> +	const unsigned long ctr_per_bit =3D counters / BITS_PER_TYPE(u32);
> +
> +	for_each_set_bit(i, src, counters) {
> +		const unsigned long pos =3D div_u64(i, ctr_per_bit);
> +
> +		result |=3D BIT(pos);
> +	}
> +
> +	return result;
> +}

[Severity: High]
Does compress_enable_mask() miscompute the hardware enable mask on
64-counter GPUs?

Each bit in the Mali CSF enable mask covers 4 consecutive counters
(PANTHOR_HEADER_COUNTERS), which panthor_perf_fw_write_config() and
panthor_perf_handle_fw_samples() already assume for BIT(0).  When counters
is 64 (such as on Arch < 11 GPUs), ctr_per_bit evaluates to 2 instead of 4,
shifting requested counters onto the wrong enable bits and pushing counters
32..63 into unused bits 16..31.  The same miscomputed mask is also written
to blk->counters[PANTHOR_CTR_PRFCNT_EN] in session_populate_sample().

[ ... ]

> +	for (enum drm_panthor_perf_block_type type =3D 0; type < DRM_PANTHOR_PE=
RF_BLOCK_MAX; type++)
> +		offset +=3D blocks[type].block_count * block_size;
> +
> +	if (offset !=3D reported_sample_size) {
> +		drm_warn(&ptdev->base,
> +			 "Could not align fw and kernel perf buffers, feature disabled.");
> +		return -EINVAL;
> +	}

[Severity: Medium]
Should panthor_perf_setup_fw_buffer() validate info->counters_per_block and
require offset > 0?

If hardware reports counters_per_block =3D=3D 0 and reported_sample_size =
=3D=3D 0,
offset =3D=3D reported_sample_size succeeds and panthor_perf_init() then pa=
sses
a zero size to panthor_kernel_bo_create(), failing GPU probe with -EINVAL
instead of disabling perf.  Conversely, if future hardware reports
counters_per_block > PANTHOR_PERF_EM_BITS (128), compress_enable_mask(),
session_accumulate_sample(), and session_populate_sample() read past the
128-bit enable mask bitmaps (and counters_per_block < 32 divides by zero in
compress_enable_mask()).

[ ... ]

> +	panthor_perf_fw_write_config(ptdev->perf);
> +
> +	/*
> +	 * The spec mandates that the host zero the PRFCNT_EXTRACT register bef=
ore an enable
> +	 * operation, and each (re-)enable will require an enable-disable pair =
to program
> +	 * the new changes onto the FW interface.
> +	 */
> +	WRITE_ONCE(glb_iface->input->perfcnt_extract, 0);

[Severity: Medium]
Does perf->rb->kmap need to be zeroed before re-enabling sampling here?

panthor_perf_handle_fw_samples() relies on block[PANTHOR_CTR_PRFCNT_EN] =3D=
=3D 0
to skip unwritten or powered-down blocks.  After a GPU hang reset or a
timed-out disable, unconsumed or partially written slots can still hold
non-zero PRFCNT_EN and counter values in perf->rb->kmap, which will be
accumulated as valid data once firmware restarts from slot 0.

[ ... ]

> +	while (sample_block_iter_next(&iter)) {
> +		const struct panthor_perf_counter_block *src_blk =3D iter.src_blk;
> +		struct panthor_perf_counter_block *dst_blk =3D iter.dst_blk;
> +		unsigned int i =3D PANTHOR_HEADER_COUNTERS;
> +
> +		dst_blk->counters[PANTHOR_CTR_TIMESTAMP_LO] =3D lower_32_bits(gpu_time=
stamp);
> +		dst_blk->counters[PANTHOR_CTR_TIMESTAMP_HI] =3D upper_32_bits(gpu_time=
stamp);
> +
> +		for_each_set_bit_from(i, iter.requested_mask, iter.counters)
> +			dst_blk->counters[i] +=3D src_blk->counters[i];
> +	}
> +}

[ ... ]

> +	memcpy(session_sample + sample_header_size, perf_sample + sample_header=
_size, data_size);
> +
> +	sample_block_iter_init(perf_info, &session->enabled_counters, perf_samp=
le,
> +			       session_sample, &iter);
> +
> +	while (sample_block_iter_next(&iter)) {
> +		struct panthor_perf_counter_block *blk =3D iter.dst_blk;
> +		unsigned int i =3D PANTHOR_HEADER_COUNTERS;
> +
> +		blk->counters[PANTHOR_CTR_TIMESTAMP_LO] =3D lower_32_bits(gpu_timestam=
p);
> +		blk->counters[PANTHOR_CTR_TIMESTAMP_HI] =3D upper_32_bits(gpu_timestam=
p);
> +
> +		blk->counters[PANTHOR_CTR_PRFCNT_EN] =3D
> +			compress_enable_mask(iter.counters, iter.requested_mask);
> +
> +		for_each_clear_bit_from(i, iter.requested_mask, iter.counters)
> +			blk->counters[i] =3D 0;
> +	}

[Severity: Medium]
Does session_accumulate_sample() do 64-bit read-modify-writes directly on
write-combine memory on non-coherent GPUs?

panthor_perf_session_create() does not require DRM_PANTHOR_BO_WB_MMAP for
ringbuf_handle, so panthor_gem_vmap_get_locked() maps session->samples as
write-combine when !ptdev->coherent.  Accumulating in place causes uncached
DRAM reads on every counter, session_populate_sample() double-writes the WC
slot by copying unrequested counters and then zeroing them, and
compress_enable_mask() runs div_u64() per enabled bit on every block even
though session->enabled_counters is immutable.  Requiring WB mappings for
ringbuf_handle (or accumulating in cached memory) and precomputing the
per-block-type compressed masks would avoid slowing down ringbuffer drain.

[ ... ]

> +static void panthor_perf_handle_fw_events(struct panthor_perf *perf)
> +{
> +	struct panthor_device *const ptdev =3D perf->ptdev;
> +	struct panthor_fw_global_iface *glb_iface =3D panthor_fw_get_glb_iface(=
ptdev);
> +	const u32 extract_idx =3D READ_ONCE(glb_iface->input->perfcnt_extract);
> +	const u32 insert_idx =3D READ_ONCE(glb_iface->output->perfcnt_insert);
> +	const u32 ack =3D READ_ONCE(glb_iface->output->ack);
> +	const u32 req =3D READ_ONCE(glb_iface->input->req);
> +	const u32 events =3D (req ^ ack) & (GLB_PERFCNT_THRESHOLD | GLB_PERFCNT=
_OVERFLOW);
> +	const u32 flags =3D events & GLB_PERFCNT_OVERFLOW ? DRM_PANTHOR_PERF_SA=
MPLE_OVERFLOW : 0;

[Severity: Medium]
Can reading perfcnt_insert before output->ack acknowledge a newly raised
threshold or overflow event without draining the samples that triggered it?

Firmware advances perfcnt_insert before toggling GLB_PERFCNT_THRESHOLD or
GLB_PERFCNT_OVERFLOW in output->ack.  If both happen between those two
READ_ONCE() calls, this function pairs a stale insert_idx with the new
events bitmask and acknowledges the event before consuming the new samples.
Reading output->ack before perfcnt_insert (as panthor_perf_report_irq()
already does) avoids this ordering window.

> +	if ((u32)(insert_idx - extract_idx) > perf->sample_slots) {
> +		drm_warn_once(&ptdev->base, "Perf FW ring distance exceeds capacity\n"=
);
> +		return;
> +	}
> +
> +	if (extract_idx =3D=3D insert_idx)
> +		goto ack_events;

[Severity: Medium]
Can this early jump to ack_events silently drop GLB_PERFCNT_OVERFLOW?

If firmware overflows a full ringbuffer while the worker is still draining
it, the next worker run sees extract_idx =3D=3D insert_idx with
GLB_PERFCNT_OVERFLOW set:

kworker                            MCU
panthor_perf_handle_fw_events()
  read ack (no overflow)
  panthor_perf_handle_fw_samples()
                                   ring full, drops sample
                                   toggles GLB_PERFCNT_OVERFLOW
                                   raises JOB_INT_GLOBAL_IF
  perfcnt_extract =3D insert_idx
  emit samples (flags =3D 0)
panthor_perf_handle_fw_events()
  extract_idx =3D=3D insert_idx
  goto ack_events                  <-- overflow acked, sessions never flagg=
ed

Because session_copy_sample() is skipped, active and stopping sessions
never have session->overflow or DRM_PANTHOR_PERF_SAMPLE_OVERFLOW set, and
userspace receives discontinuous counter data without an overflow flag.

> +	panthor_perf_handle_fw_samples(ptdev, extract_idx, insert_idx);
> +	WRITE_ONCE(glb_iface->input->perfcnt_extract, insert_idx);

[Severity: Medium]
Are DMA memory barriers missing around the FW ringbuffer accesses here?

On ARM64, both glb_iface and perf->rb are DMA-shared weakly ordered
mappings (write-combine when !ptdev->coherent).  Without a dma_rmb() after
reading perfcnt_insert, CPU loads from perf->rb->kmap can speculate ahead
of the index read; without a dma_mb() before updating perfcnt_extract, the
MCU can observe the released slots before counter reads complete or before
the PRFCNT_EN and SAMPLE_REASON clears drain from write-combining buffers.

The same ordering issue affects panthor_perf_fw_start_sampling() (no
dma_wmb() between writing perfcnt config/extract and setting
GLB_PERFCNT_EN) and panthor_perf_report_irq() (no dma_rmb() between
output->ack and output->perfcnt_insert).

> +	scoped_guard(mutex, &perf->session_lock) {
> +		struct panthor_perf_session *session;
> +
> +		list_for_each_entry(session, &perf->session_list, sessions)
> +			session_copy_sample(ptdev, session, flags);
> +
> +		list_for_each_entry(session, &perf->session_list, sessions)
> +			session_emit_sample(perf, session);
> +	}

[Severity: Medium]
Can an automatic firmware sample prematurely complete a concurrent
session_start(), session_stop(), or session_sample() request?

panthor_perf_handle_fw_events() runs without perf->op_lock, does not check
whether GLB_PERFCNT_SAMPLE was acknowledged or inspect SAMPLE_REASON, and
drops session->state_lock between the copy and emit loops:

kworker                            CPU1 (session_start)
panthor_perf_handle_fw_events()
  harvests automatic sample
  session_copy_sample()
                                   session_try_start()
                                     state =3D STARTING
                                   perf_fw_request_sample()
  session_emit_sample()
    state =3D ACTIVE                 <-- completed by automatic sample
    wake_up_all(&state_wq)

The session then wakes up before its clearing sample arrives, so the
clearing sample leaks pre-start counter values into the active session.
The same race causes session_stop() and session_sample() to publish a stale
automatic sample and drop counter increments up to the actual request.

[ ... ]

> +	ret =3D perf_disable(perf);
> +	if (ret)
> +		return ret;
> +
> +	scoped_guard(mutex, &perf->session_lock)
> +		perf_attach_session(perf, session);
> +
> +	ret =3D perf_enable(perf);
> +	if (ret)
> +		goto drop_session_ref;
> +
> +	return ret;
> +drop_session_ref:
> +	scoped_guard(spinlock_irqsave, &session->state_lock)
> +		session_set_state(session, PANTHOR_PERF_SESSION_DESTROY);
> +	perf_sync_work(perf);
> +
> +	return ret;

[Severity: Medium]
Can panthor_perf_sample_worker() race with perf_enable() here and wedge the
FW ringbuffer?

Unlike suspend and reset, panthor_perf_session_add() does not call
perf_pause_fw_events(), and panthor_perf_sample_worker() drops
perf->session_lock immediately after reading fw_events_paused.  If a
previous session left perfcnt_insert =3D=3D N and a global IRQ requeues
sample_work while perf_disable() is flushing:

CPU0 (session_add)                 kworker
perf_disable() -> flush_work()
                                   reads fw_events_paused =3D=3D false
                                   drops session_lock
perf_enable()
  perfcnt_extract =3D 0
  set GLB_PERFCNT_EN
                                   panthor_perf_handle_fw_events()
                                     sees extract=3D0, stale insert=3DN
                                     perfcnt_extract =3D N  <-- stale index
MCU resets perfcnt_insert =3D 0

Once the MCU resets perfcnt_insert to 0, (u32)(insert_idx - extract_idx)
underflows past perf->sample_slots and panthor_perf_handle_fw_events()
permanently bails out with "Perf FW ring distance exceeds capacity".
Wrapping reconfiguration with perf_pause_fw_events() and
perf_resume_fw_events() would prevent this race.

[Severity: Medium]
If perf_enable() times out here, does the drop_session_ref unwind corrupt
the FW ringbuffer state?

panthor_perf_fw_start_sampling() zeroes glb_iface->input->perfcnt_extract
and sets GLB_PERFCNT_EN before waiting.  On timeout, drop_session_ref calls
perf_sync_work() while fw_events_paused is false and GLB_PERFCNT_EN is
still pending, so the worker consumes stale slots up to the previous
session's perfcnt_insert and sets perfcnt_extract =3D N.  When firmware lat=
er
processes GLB_PERFCNT_EN, sampling is left enabled with no sessions and
resetting perfcnt_insert to 0 underflows insert_idx - extract_idx.

[Severity: Low]
This isn't a bug, but panthor_perf_session_add() mixes guard()/scoped_guard=
()
with goto-based error handling (drop_session_ref), and
panthor_perf_handle_fw_events() similarly mixes scoped_guard() with
goto ack_events.  Moving the cleanup into the if (ret) branch (and guarding
the sample path with an if instead of goto) keeps both functions consistent
with the cleanup helper conventions.

[ ... ]

> @@ -595,8 +1611,7 @@ static int session_stop(struct panthor_perf *perf, s=
truct panthor_perf_session *
>  	if (ret <=3D 0)
>  		return ret;
> =20
> -	/* TODO Calls to the FW interface will go here in later patches. */
> -	return 0;
> +	return panthor_perf_request_sync(perf, session, session_is_stopped_lock=
ed);
>  }

[Severity: Medium]
Do session_stop(), session_start(), session_sample(),
panthor_perf_session_add(), and panthor_perf_session_destroy() need to
check perf->fw_events_paused?

Unlike panthor_perf_pool_destroy(), none of these paths check
fw_events_paused under perf->op_lock.  Because panthor_perf_pre_reset()
releases perf->op_lock after pausing FW events, a concurrent session_stop()
or session_start() during GPU reset writes glb_iface->input and sleeps up
to 1000 ms while holding perf->op_lock:

CPU0 (reset_work)                  CPU1 (session_stop)
panthor_perf_pre_reset()
  fw_events_paused =3D true
  unlock(op_lock)
panthor_hw_soft_reset()
                                   lock(op_lock)
                                   state =3D STOPPING
                                   perf_fw_request_sample()
                                   wait_event_timeout(..., 1000 ms)
panthor_perf_post_reset()
  lock(op_lock)                    <-- blocked for 1000 ms

This stalls reset recovery for a full second, returns -ETIMEDOUT, and
leaves the session stuck in STOPPING (or STARTING).  Concurrent
panthor_perf_session_add() and panthor_perf_session_destroy() can also
program perfcnt_as with -1 after panthor_mmu_post_reset() releases the MCU
AS slot.

[ ... ]

> +void panthor_perf_suspend(struct panthor_device *ptdev)
> +{
> +	struct panthor_perf *perf =3D ptdev->perf;
> +	int ret;
> +
> +	if (!perf)
> +		return;
> +
> +	guard(mutex)(&perf->op_lock);
> +
> +	ret =3D perf_disable(perf);
> +	perf_pause_fw_events(perf);
> +
> +	if (ret)
> +		drm_warn(&ptdev->base, "Could not stop sampling before suspend, err =
=3D %d", ret);
> +}

[Severity: Medium]
Does panthor_perf_suspend() (and panthor_perf_resume()) wake the
WQ_HIGHPRI | WQ_UNBOUND sample_workq on every GPU runtime PM cycle even
when no perf sessions exist?

Active perf sessions hold a runtime PM reference, so runtime autosuspend
only runs when perf->session_list is empty and GLB_PERFCNT_EN is already 0.
Even so, panthor_perf_suspend() synchronously queues and flushes
sample_work via perf_disable() and flushes again in perf_pause_fw_events(),
and panthor_perf_resume() unconditionally queues sample_work via
perf_resume_fw_events(), adding latency and idle-CPU wakeups on normal GPU
workloads.

> +void panthor_perf_resume(struct panthor_device *ptdev)
> +{
> +	struct panthor_perf *perf =3D ptdev->perf;
> +	int ret;
> +
> +	if (!perf)
> +		return;
> +
> +	guard(mutex)(&perf->op_lock);
> +
> +	ret =3D perf_enable(perf);
> +
> +	if (ret)
> +		drm_warn(&ptdev->base, "Could not resume sampling, err =3D %d", ret);
> +	else
> +		perf_resume_fw_events(perf);
> +}

[Severity: Medium]
If perf_enable() fails here (or in panthor_perf_post_reset()), does
perf->fw_events_paused stay stuck true indefinitely?

perf_resume_fw_events() is the only place that clears fw_events_paused, and
both callers skip it when perf_enable() fails.  Even after destroying the
failing session and creating a new one via panthor_perf_session_add(),
panthor_perf_sample_worker() keeps seeing paused =3D=3D true and skips all =
FW
sample handling until a later suspend/resume or reset succeeds.

[ ... ]

>  void panthor_perf_unplug(struct panthor_device *ptdev)
>  {
>  	struct panthor_perf *perf =3D ptdev->perf;
> +	struct panthor_perf_session *session, *tmp;
> =20
>  	if (!perf)
>  		return;
> =20
> +	disable_work_sync(&perf->sample_work);
> +
> +	scoped_guard(mutex, &perf->session_lock) {
> +		list_for_each_entry_safe(session, tmp, &perf->session_list, sessions) {
> +			list_del_init(&session->sessions);
> +			session_put(session);
> +		}
> +	}
> +
> +	panthor_kernel_bo_vunmap(perf->rb);
> +	panthor_kernel_bo_destroy(perf->rb);
> +
> +	perf->rb =3D NULL;
>  	ptdev->perf =3D NULL;
>  }

[Severity: Medium]
Does panthor_perf_unplug() leave per-session runtime PM references held
when a device is unplugged with open perf sessions?

panthor_perf_session_create() acquires a runtime PM reference via
panthor_device_resume_and_get() that is only dropped on session or pool
destroy.  Because panthor_perf_unplug() does not release those references
(unlike panthor_sched_unplug()), pm_runtime_put_sync_suspend() in
panthor_device_unplug() sees a non-zero usage count and skips
panthor_device_suspend(), leaving GPU clocks enabled and devfreq active
across driver unbind.

[ ... ]

> +void panthor_perf_post_reset(struct panthor_device *ptdev)
> +{
> +	if (!ptdev->perf)
> +		return;
> +
> +	guard(mutex)(&ptdev->perf->op_lock);
> +
> +	if (!perf_enable(ptdev->perf))
> +		perf_resume_fw_events(ptdev->perf);
> +}

[Severity: Medium]
Can a pending manual sample request be permanently lost across a GPU reset
or slow-reset resume?

If the GPU hangs while a session has pending_sample =3D=3D true (or a sampl=
e is
submitted while fw_events_paused is true), panthor_fw_post_reset() reloads
the FW sections and zeroes glb_iface->input->req, perfcnt_extract, and
perfcnt_insert.  Neither panthor_perf_post_reset() nor
panthor_perf_resume() checks perf->session_list to re-issue
perf_fw_request_sample(), so session->pending_sample stays true and
subsequent STOP and SAMPLE ioctls fail with -EBUSY until the DRM fd is
closed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-panthor-pe=
rformance-counters-v9-0-7d063d245dc3@arm.com?part=3D2
