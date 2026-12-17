Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D59606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aj+7dFx2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 970E811316F;
	Thu, 17 Dec 2026 15:53:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE7EA10E5AB
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:53:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96E56459CC;
 Thu, 17 Dec 2026 15:53:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B347E1F000D9;
 Thu, 17 Dec 2026 15:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797522786;
 bh=W3/ra6/xvBuzgPzVo9mYN36XenMa7vOImZKxZRMUulY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aj+7dFx2tUobf5URexW8Q9ADDA6UqaJHfh0g2p+0R/9dWtA5NnExW3uYRU3b92Nvg
 twPZnl1oYqpKqvycFSBgv2AQ77Wo6fIG4e5ijUR8s3zxwhOMA7E/5es44XysndFEm5
 om9wAFqQWWTGLcDdqwBymkwL78F3rg9VOPxgh55P4U7rVTP+fREVBdW4rPuBws5pBj
 Nm5nHYBu8AL2POuEjVFqe59s6s5mqP7QqpgEBQJhbKro051NMPXg17sFYFLq5geL4E
 +RBoywxceH0R5FEFyx9RNLXnyGZ8+t4f8SwIvXxG6ch/8fv+85FC0+WG2RhyJniPlZ
 lkSrlSVVnw6Pg==
Message-ID: <sashiko-outbox-275598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panthor: Fix and improve CS_TILER_OOM handling
To: "Ketil Johnsen" <ketil.johnsen@arm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217153419.1070962-1-ketil.johnsen@arm.com>
References: <20261217153419.1070962-1-ketil.johnsen@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 15:53:03 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/panthor: leaked cached new_chunk_va on unbound group
  teardown
- [High] drm/panthor: TOCTOU race in group_process_tiler_oom() across
  lock drops
- [High] drm/panthor: unlocked RMW on group->tiler_oom in
  cs_slot_prog_locked()
- [Medium] drm/panthor: group_process_tiler_oom() clears tiler_oom in FW
  cleared state
- [Medium] drm/panthor: group_unbind_locked() cancels tiler_oom_work on
  unbind
- [Medium] drm/panthor: cs_slot_prog_locked() clears OOM state before
  resume ack
- [Medium] drm/panthor: double-read of output->ack in
  group_process_tiler_oom()
- [Medium] drm/panthor: dangling raw chunk VA in
  queue->tiler_oom.new_chunk_va
- [Low] drm/panthor: commit message names wrong handler for temporary
  cleared state
- [Low] drm/panthor: missing Fixes trailer for scheduler CS_TILER_OOM
  bug fix
- [Low] drm/panthor: heap check before cs_id bounds check on
  CS_TILER_OOM
- [Low] drm/panthor: double-fetch of FW heap counters on CS_TILER_OOM
- [Low] drm/panthor: events_lock held across doorbells in
  group_process_tiler_oom()
--

commit 24bfd0b67be4629f4b5fc65ce89899d7074b745d
Author: Ketil Johnsen <ketil.johnsen@arm.com>

> drm/panthor: Fix and improve CS_TILER_OOM handling
>
> This fixes a couple of issues with CS_TILER_OOM, all which are tied
> to suspension of groups with an unhandled CS_TILER_OOM event.
>
> Issue 1: When a group was suspended with a pending CS_TILER_OOM, then
> this event could accidentally be acked on resumed, because the
> CS_TILER_OOM is not explicitly set. In this case, the FW would pick
> up whatever random GPU VA values present in heap_start/end and try
> to access those.
>
> Issue 2: Resuming a group with pending CS_TILER_OOM without acking it
> causes FW to first clear the event, then re-raise it.
>
> During the temporary cleared state the req/ack field would indicate
> no pending CS_TILER_OOM, and the OOM fields, like heap_address,
> vt_start, heap_vt_start, heap_vt_end and heap_frag_end would
> also not be correct.
>
> The OOM handler cs_slot_process_tiler_oom_event_locked() is not
> synchronized with group suspend and resume, so it can be running
> at any time. It is therefor important that this handler deals
> with this temporary cleared state condition.

[Severity: Low]
Should this paragraph name group_process_tiler_oom() rather than
cs_slot_process_tiler_oom_event_locked()?

cs_slot_process_tiler_oom_event_locked() runs under sched->events_lock,
which is synchronized with group_bind_locked() and group_unbind_locked().
It is group_process_tiler_oom() that runs unlocked across
panthor_heap_grow() and checks req ^ ack for the temporary cleared state.

> With the fixes for the above race conditions, it was quite trivial
> to also improve on the chunk allocation, by simply storing the
> allocated chunk along side the OOM data, so that the chunk was
> ready as soon as the group was resumed. And with that in place,
> it was even more trivial to ack the event directly on resume if
> a chunk was already allocated.
>
> Signed-off-by: Ketil Johnsen <ketil.johnsen@arm.com>

[Severity: Low]
This fixes two pre-existing CS_TILER_OOM bugs in cs_slot_prog_locked()
and group_process_tiler_oom().  Should this include:

  Fixes: de8548813824 ("drm/panthor: Add the scheduler logical block")

> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/pa=
nthor/panthor_sched.c
> index c46f69ade7a06..a112632bc3842 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c

[ ... ]

> @@ -1107,14 +1125,38 @@ queue_resume_timeout(struct panthor_queue *queue)
>  static void
>  cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
>  {
> -	struct panthor_queue *queue =3D ptdev->scheduler->csg_slots[csg_id].gro=
up->queues[cs_id];
> +	struct panthor_group *group =3D ptdev->scheduler->csg_slots[csg_id].gro=
up;
> +	struct panthor_queue *queue =3D group->queues[cs_id];
>  	struct panthor_fw_cs_iface *cs_iface =3D panthor_fw_get_cs_iface(ptdev,=
 csg_id, cs_id);
> +	u32 req_val =3D CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_START;
> +	u32 req_mask =3D CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_MASK |
> +		       CS_TILER_OOM;
> =20
>  	lockdep_assert_held(&ptdev->scheduler->lock);
> =20
>  	queue->iface.input->extract =3D queue->iface.output->extract;
>  	drm_WARN_ON(&ptdev->base, queue->iface.input->insert < queue->iface.inp=
ut->extract);
> =20
> +	/* Make sure we don't accidentally ack any pending tiler OOM events */
> +	if (group->tiler_oom & BIT(cs_id)) {
> +		if (queue->tiler_oom.new_chunk_va) {
> +			cs_iface->input->heap_start =3D
> +				queue->tiler_oom.new_chunk_va;
> +			cs_iface->input->heap_end =3D
> +				queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va =3D 0;
> +			group->tiler_oom &=3D ~BIT(cs_id);
> +			/* ACK */
> +			req_val |=3D cs_iface->output->ack & CS_TILER_OOM;
> +		} else {
> +			/* Leave as pending */
> +			req_val |=3D ~cs_iface->output->ack & CS_TILER_OOM;
> +		}
> +	} else {
> +		/* Clear potentially lingering event */
> +		req_val |=3D cs_iface->output->ack & CS_TILER_OOM;
> +	}

[Severity: High]
Can this read-modify-write on group->tiler_oom race with
group_tiler_oom_work() or cs_slot_process_tiler_oom_event_locked()?

group->tiler_oom is now a plain u32, but cs_slot_prog_locked() holds only
sched->lock while group_tiler_oom_work() and
cs_slot_process_tiler_oom_event_locked() hold only sched->events_lock.
Because group_bind_locked() publishes csg_slots[csg_id].group and drops
sched->events_lock before cs_slot_prog_locked() runs:

CPU0                              CPU1
tick_ctx_apply()
  lock(&sched->lock)
  group_bind_locked()
    publish csg_slots[csg_id]
  cs_slot_prog_locked()           panthor_sched_report_fw_events()
    group->tiler_oom &=3D ~BIT(0)     lock(&sched->events_lock)
                                    ...
                                    cs_slot_process_tiler_oom_event_locked()
                                      group->tiler_oom |=3D BIT(1)
                                        <-- data race / lost bit update

A lost bit update leaves another queue's pending OOM unprocessed until it
times out.  Acquiring sched->events_lock around the group->tiler_oom
access here would serialize all readers and writers.

[Severity: Medium]
Does clearing queue->tiler_oom.new_chunk_va and group->tiler_oom here
leak the chunk and re-introduce Issue 1 if the resume fails?

In tick_ctx_apply(), cs_slot_prog_locked() runs before
csgs_upd_ctx_apply_locked() submits CSG_STATE_RESUME.  If a later group
fails group_bind_locked() or csgs_upd_ctx_apply_locked() times out, FW
never links the chunk in heap_start/heap_end, leaking it on heap->chunks
until heap destruction.

On the triggered reset, panthor_sched_suspend() sees the slot already in
CSG_STATE_SUSPEND and re-queues the still-runnable group.  When it
resumes after reset with group->tiler_oom already cleared,
cs_slot_prog_locked() takes the else branch and accidentally acks the
still-pending CS_TILER_OOM with stale heap_start/heap_end values.

[ ... ]

> @@ -1496,43 +1532,42 @@ static int group_process_tiler_oom(struct panthor=
_group *group, u32 cs_id)
>  {
>  	struct panthor_device *ptdev =3D group->ptdev;
>  	struct panthor_scheduler *sched =3D ptdev->scheduler;
> +	struct panthor_queue *queue;
>  	u32 renderpasses_in_flight, pending_frag_count;
>  	struct panthor_heap_pool *heaps =3D NULL;
> -	u64 heap_address, new_chunk_va =3D 0;
> -	u32 vt_start, vt_end, frag_end;
> -	int ret, csg_id;
> +	u64 heap_address, new_chunk_va =3D 0, return_chunk_va =3D 0;
> +	int ret =3D 0;
> +
> +	queue =3D cs_id < group->queue_count ? group->queues[cs_id] : NULL;
> +	if (drm_WARN_ON(&ptdev->base, !queue)) {
> +		ret =3D -EINVAL;
> +		return ret;
> +	}
> =20
>  	mutex_lock(&sched->lock);
> -	csg_id =3D group->csg_id;
> -	if (csg_id >=3D 0) {
> -		struct panthor_fw_cs_iface *cs_iface;
> =20
> -		cs_iface =3D panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> -		heaps =3D panthor_vm_get_heap_pool(group->vm, false);
> -		heap_address =3D cs_iface->output->heap_address;
> -		vt_start =3D cs_iface->output->heap_vt_start;
> -		vt_end =3D cs_iface->output->heap_vt_end;
> -		frag_end =3D cs_iface->output->heap_frag_end;
> -		renderpasses_in_flight =3D vt_start - frag_end;
> -		pending_frag_count =3D vt_end - frag_end;
> +	/* Take a consistent snapshot of the in-flight status */
> +	spin_lock(&sched->events_lock);
> +	heap_address =3D queue->tiler_oom.heap_address;
> +	renderpasses_in_flight =3D
> +		queue->tiler_oom.vt_start - queue->tiler_oom.frag_end;
> +	pending_frag_count =3D
> +		queue->tiler_oom.vt_end - queue->tiler_oom.frag_end;
> +	spin_unlock(&sched->events_lock);
> +
> +	if (queue->tiler_oom.new_chunk_va) {
> +		/* We already have allocated a new chunk, use that */
> +		new_chunk_va =3D queue->tiler_oom.new_chunk_va;
> +		queue->tiler_oom.new_chunk_va =3D 0;
>  	}
> -	mutex_unlock(&sched->lock);

[Severity: High]
Can group_process_tiler_oom() hand a chunk from one heap to a different
heap's CS_TILER_OOM?

group_tiler_oom_work() snapshots group->tiler_oom before entering the
loop, and group_process_tiler_oom() never checks whether
group->tiler_oom & BIT(cs_id) is still set before panthor_heap_grow(),
nor whether queue->tiler_oom.heap_address still matches heap_address
after reacquiring the locks:

CPU0 (heap_alloc_wq)              CPU1 (tick / IRQ)
group_tiler_oom_work()
  tiler_oom =3D group->tiler_oom
group_process_tiler_oom()
                                  cs_slot_prog_locked()
                                    hands cached chunk_A, acks OOM
                                    group->tiler_oom &=3D ~BIT(cs_id)
  snapshots stale heap A data
  panthor_heap_grow(heap A)
                                  cs_slot_process_tiler_oom_event_locked()
                                    queue->tiler_oom.heap_address =3D B
                                    group->tiler_oom |=3D BIT(cs_id)
  if ((req ^ ack) & CS_TILER_OOM)
    hands heap A chunk to heap B  <-- cross-heap chunk handoff

Handing a chunk tracked in heap A to heap B causes GPU memory corruption
or GPU use-after-free when heap A is destroyed.  If the group is unbound
instead of hitting a new OOM, the unneeded chunk is left orphaned in
queue->tiler_oom.new_chunk_va, and if the group stays bound with no new
OOM, it still pays for a blocking multi-MB BO allocation and immediate
teardown.

[ ... ]

>  	mutex_lock(&sched->lock);
> -	csg_id =3D group->csg_id;
> -	if (csg_id >=3D 0) {
> +
> +	drm_WARN_ON(&ptdev->base, queue->tiler_oom.new_chunk_va);
> +	queue->tiler_oom.new_chunk_va =3D new_chunk_va;
> +
> +	if (group->csg_id >=3D 0) {

[Severity: High]
Does caching new_chunk_va when group->csg_id < 0 leak the heap chunk BO
if the group is destroyed or terminated while unbound?

group_process_tiler_oom() stores new_chunk_va without checking
group_can_run(group), and neither group_term_post_processing() nor
group_free_queue() returns a cached queue->tiler_oom.new_chunk_va via
panthor_heap_return_chunk() before kfree(queue).  The chunk BO stays
pinned on heap->chunks and counted against heap->max_chunks until the
entire heap or VM is destroyed.

[Severity: Medium]
Can queue->tiler_oom.new_chunk_va become a dangling GPU VA while the
group is unbound?

Storing the raw GPU VA without pinning the heap or chunk BO allows
userspace to call DRM_IOCTL_PANTHOR_TILER_HEAP_DESTROY
(panthor_heap_destroy_locked()) while the group is unbound, freeing the
chunk BO and returning its VA to vm->mm.  Because panthor_vm_alloc_va()
uses DRM_MM_INSERT_BEST, another kernel BO in the same VM can reuse that
VA, and cs_slot_prog_locked() will then hand the unmapped or reused VA to
FW on resume.

If a newly created heap also reuses the freed heap ID and chunk VA, the
else branch below can pass return_chunk_va to panthor_heap_return_chunk()
and destroy a live chunk belonging to the new heap.

>  		struct panthor_fw_csg_iface *csg_iface;
>  		struct panthor_fw_cs_iface *cs_iface;
> =20
> -		csg_iface =3D panthor_fw_get_csg_iface(ptdev, csg_id);
> -		cs_iface =3D panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> +		csg_iface =3D panthor_fw_get_csg_iface(ptdev, group->csg_id);
> +		cs_iface =3D panthor_fw_get_cs_iface(ptdev, group->csg_id, cs_id);
> +
> +		/* Sync with IRQ handler. Especially import to make acking of
> +		 * CS_TILER_OOM and update of group->tiler_oom atomic
> +		 */
> +		spin_lock(&sched->events_lock);
> +
> +		/* The group could have been just resumed with a pending
> +		 * CS_TILER_OOM. In this case, the FW will clear the pending
> +		 * CS_TILER_OOM for a brief moment, before it re-raises the
> +		 * event. That is why we must check req^ack here, since we
> +		 * can't ack the event in that case. In this case, the event
> +		 * will re raised again, so we handle the event then.
> +		 */
> +		if ((cs_iface->input->req ^ cs_iface->output->ack) & CS_TILER_OOM) {
> +			cs_iface->input->heap_start =3D
> +				queue->tiler_oom.new_chunk_va;
> +			cs_iface->input->heap_end =3D
> +				queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va =3D 0;
> +
> +			panthor_fw_update_reqs(cs_iface, req,
> +					       cs_iface->output->ack,
> +					       CS_TILER_OOM);
> +			panthor_fw_toggle_reqs(csg_iface, doorbell_req,
> +					       doorbell_ack, BIT(cs_id));
> +			panthor_fw_ring_csg_doorbells(ptdev,
> +						      BIT(group->csg_id));

[Severity: Medium]
Can reading cs_iface->output->ack twice here leak the allocated chunk?

If FW performs its temporary post-resume clear of CS_TILER_OOM in
cs_iface->output->ack between the if check and panthor_fw_update_reqs(),
the second read already matches req, turning the ack into a no-op after
queue->tiler_oom.new_chunk_va was zeroed.  The chunk is neither consumed
by FW nor returned via panthor_heap_return_chunk().  Snapshotting
cs_iface->output->ack once with READ_ONCE() avoids the mismatch.

[Severity: Low]
Does sched->events_lock need to stay held across panthor_fw_toggle_reqs()
and panthor_fw_ring_csg_doorbells()?

sched->lock already prevents group unbind and keeps group->csg_id stable,
and the doorbell helpers take their own locks.  Dropping
sched->events_lock before ringing the doorbells avoids holding the global
IRQ spinlock across nested spinlocks, uncached FW accesses, and an MMIO
write, reducing contention with panthor_sched_report_fw_events().

> +		} else {
> +			/* It is possible that the cs_slot_prog_locked()
> +			 * privided a chunk and acked the event already.
> +			 * If that is the case, then we are holding on to a
> +			 * chunk which is potentially not needed. Free it!
> +			 * If that is not the case, then we will receive a
> +			 * new CS_TILER_OOM event and alloc a new anyway.
> +			 */
> +			return_chunk_va =3D queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va =3D 0;
> +		}
> =20
> -		cs_iface->input->heap_start =3D new_chunk_va;
> -		cs_iface->input->heap_end =3D new_chunk_va;
> -		panthor_fw_update_reqs(cs_iface, req, cs_iface->output->ack, CS_TILER_=
OOM);
> -		panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, BIT(cs_i=
d));
> -		panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
> +		group->tiler_oom &=3D ~BIT(cs_id);
> +
> +		spin_unlock(&sched->events_lock);

[Severity: Medium]
Should group->tiler_oom &=3D ~BIT(cs_id) only run inside the if branch?

When this enters the else branch during FW's temporary post-resume
cleared state, no ack is issued, yet clearing group->tiler_oom drops
tracking of the pending OOM.  If the group is suspended again before FW
re-raises CS_TILER_OOM, the next cs_slot_prog_locked() takes its else
branch and accidentally acks the event with stale heap_start/heap_end.
When cs_slot_prog_locked() already supplied a chunk, it already cleared
this bit.

[ ... ]

> @@ -1604,13 +1676,36 @@ cs_slot_process_tiler_oom_event_locked(struct pan=
thor_device *ptdev,
>  	struct panthor_scheduler *sched =3D ptdev->scheduler;
>  	struct panthor_csg_slot *csg_slot =3D &sched->csg_slots[csg_id];
>  	struct panthor_group *group =3D csg_slot->group;
> +	struct panthor_queue *queue;
> +	struct panthor_fw_cs_iface *cs_iface =3D
> +		panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> =20
>  	lockdep_assert_held(&sched->events_lock);
> =20
>  	if (drm_WARN_ON(&ptdev->base, !group))
>  		return;
> =20
> -	atomic_or(BIT(cs_id), &group->tiler_oom);
> +	if (cs_iface->output->heap_frag_end > cs_iface->output->heap_vt_end ||
> +	    cs_iface->output->heap_vt_end >=3D cs_iface->output->heap_vt_start)=
 {
> +		drm_err(&ptdev->base, "Heap data mismatch");
> +		atomic_or(BIT(cs_id), &group->fatal_queues);
> +		sched_queue_delayed_work(sched, tick, 0);
> +		return;
> +	}
> +
> +	queue =3D cs_id < group->queue_count ? group->queues[cs_id] : NULL;
> +	if (drm_WARN_ON(&ptdev->base, !queue))
> +		return;
> +
> +	/* Save the OOM data, this allows us to process the OOM even if the
> +	 * group is scheduled out.
> +	 */
> +	queue->tiler_oom.heap_address =3D cs_iface->output->heap_address;
> +	queue->tiler_oom.vt_start =3D cs_iface->output->heap_vt_start;
> +	queue->tiler_oom.vt_end =3D cs_iface->output->heap_vt_end;
> +	queue->tiler_oom.frag_end =3D cs_iface->output->heap_frag_end;

[Severity: Low]
Should the cs_id < group->queue_count and !queue check happen before the
heap counter validation?

For an unused CS slot with zeroed counters (0 >=3D 0), the heap check fires
first, sets an out-of-range bit in group->fatal_queues, and kills the
group instead of hitting drm_WARN_ON(!queue).

[Severity: Low]
Can reading the shared FW heap counters during validation and again when
copying into queue->tiler_oom store inconsistent values?

Before this patch, group_process_tiler_oom() copied the four fields into
locals once before validating them.  Re-fetching them without READ_ONCE()
allows an asynchronous FW update to bypass the check and underflow the
u32 subtractions in group_process_tiler_oom().

[ ... ]

> @@ -1971,8 +2066,6 @@ group_unbind_locked(struct panthor_group *group)
> =20
>  	panthor_vm_idle(group->vm);
> =20
> -	/* Tiler OOM events will be re-issued next time the group is scheduled.=
 */
> -	atomic_set(&group->tiler_oom, 0);
>  	if (cancel_work(&group->tiler_oom_work))
>  		group_put(group);

[Severity: Medium]
Does leaving cancel_work(&group->tiler_oom_work) here defeat the
background chunk pre-allocation on unbind?

Right above this, sched_process_csg_irq_locked() drains pending CSG IRQs
and may have just queued group->tiler_oom_work, only for cancel_work() to
immediately cancel it (along with any earlier pending work not yet
started).  As a result, queue->tiler_oom.new_chunk_va stays 0 across
suspension and cs_slot_prog_locked() cannot ack CS_TILER_OOM on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217153419.1070=
962-1-ketil.johnsen@arm.com?part=3D1
