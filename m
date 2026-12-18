Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B96606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rDI4mujj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DCC110E53C;
	Fri, 18 Dec 2026 11:53:59 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id E492B10E53C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:53:52 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ABE45143D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:53:49 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 066583F632
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797594832; bh=mNfBuGx93BCbEv9PtRn+6KzPExzrmdhe3dsDeyXsrmk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=rDI4mujjJyGXvVL+YOvd1vaW+7g6iG/l4EN1NfVHFXfnochnGrlDHcezMFcSGqK5u
 QVaNxwUEgV6AAPq2oMG/dAf4VCrbwizusDlJgap68p9pM+WDxpfiHgfOwMFKb2PIIn
 v9m1QP14v+7nDc9McoGoovsH4LVThT+CRefbqTX0=
Date: Fri, 18 Dec 2026 11:53:40 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Ketil Johnsen <ketil.johnsen@arm.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Fix and improve CS_TILER_OOM handling
Message-ID: <ayUexMSUeFJ_AHWf@e142607>
References: <20261217153419.1070962-1-ketil.johnsen@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217153419.1070962-1-ketil.johnsen@arm.com>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Thu, Dec 17, 2026 at 04:34:17PM +0100, Ketil Johnsen wrote:
> This fixes a couple of issues with CS_TILER_OOM, all which are tied
> to suspension of groups with an unhandled CS_TILER_OOM event.
> 
> Issue 1: When a group was suspended with a pending CS_TILER_OOM, then
> this event could accidentally be acked on resumed, because the
                                            ^ resume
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
                     ^ therefore
> with this temporary cleared state condition.
> 
> With the fixes for the above race conditions, it was quite trivial
> to also improve on the chunk allocation, by simply storing the
> allocated chunk along side the OOM data, so that the chunk was
> ready as soon as the group was resumed. And with that in place,
> it was even more trivial to ack the event directly on resume if
> a chunk was already allocated.
> 
> Signed-off-by: Ketil Johnsen <ketil.johnsen@arm.com>
> ---
>  drivers/gpu/drm/panthor/panthor_sched.c | 211 +++++++++++++++++-------
>  1 file changed, 152 insertions(+), 59 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
> index f1f171f636a82..8cd169f2c4d0c 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> @@ -501,6 +501,24 @@ struct panthor_queue {
>  		/** @profiling.seqno: Index of the next available profiling information slot. */
>  		u32 seqno;
>  	} profiling;
> +
> +	/** @tiler_oom: Tiler OOM data. */
> +	struct {
> +		/** @tiler_oom.heap_address: heap_address value captured on CS_TILER_OOM. */
> +		u64 heap_address;
> +
> +		/** @tiler_oom.vt_start: heap_vt_start value captured on CS_TILER_OOM. */
> +		u32 vt_start;
> +
> +		/** @tiler_oom.vt_end: heap_vt_end value captured on CS_TILER_OOM. */
> +		u32 vt_end;
> +
> +		/** @tiler_oom.frag_end: heap_frag_end value captured on CS_TILER_OOM. */
> +		u32 frag_end;
> +
> +		/** @tiler_oom.new_chunk_va: New heap chunk, not yet handed off to GPU. */
> +		u64 new_chunk_va;
> +	} tiler_oom;
>  };
>  
>  /**
> @@ -588,7 +606,7 @@ struct panthor_group {
>  	atomic_t fatal_queues;
>  
>  	/** @tiler_oom: Mask of queues that have a tiler OOM event to process. */
> -	atomic_t tiler_oom;
> +	u32 tiler_oom;
>  
>  	/** @queue_count: Number of queues in this group. */
>  	u32 queue_count;
> @@ -1123,14 +1141,38 @@ queue_resume_timeout(struct panthor_queue *queue)
>  static void
>  cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
>  {
> -	struct panthor_queue *queue = ptdev->scheduler->csg_slots[csg_id].group->queues[cs_id];
> +	struct panthor_group *group = ptdev->scheduler->csg_slots[csg_id].group;
> +	struct panthor_queue *queue = group->queues[cs_id];
>  	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> +	u32 req_val = CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_START;
> +	u32 req_mask = CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_MASK |
> +		       CS_TILER_OOM;

Nit: you can probably fit req_mask into one line.

>  
>  	lockdep_assert_held(&ptdev->scheduler->lock);
>  
>  	queue->iface.input->extract = queue->iface.output->extract;
>  	drm_WARN_ON(&ptdev->base, queue->iface.input->insert < queue->iface.input->extract);
>  
> +	/* Make sure we don't accidentally ack any pending tiler OOM events */

I feel like this comment is superflous and (considering we touch the ACK register
on all branches) slightly misleading. Can be removed.

> +	if (group->tiler_oom & BIT(cs_id)) {
> +		if (queue->tiler_oom.new_chunk_va) {
> +			cs_iface->input->heap_start =
> +				queue->tiler_oom.new_chunk_va;
> +			cs_iface->input->heap_end =
> +				queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va = 0;
> +			group->tiler_oom &= ~BIT(cs_id);
> +			/* ACK */
> +			req_val |= cs_iface->output->ack & CS_TILER_OOM;
> +		} else {
> +			/* Leave as pending */
> +			req_val |= ~cs_iface->output->ack & CS_TILER_OOM;
> +		}
> +	} else {
> +		/* Clear potentially lingering event */
> +		req_val |= cs_iface->output->ack & CS_TILER_OOM;
> +	}
> +
>  	cs_iface->input->ringbuf_base = panthor_kernel_bo_gpuva(queue->ringbuf);
>  	cs_iface->input->ringbuf_size = panthor_kernel_bo_size(queue->ringbuf);
>  	cs_iface->input->ringbuf_input = queue->iface.input_fw_va;
> @@ -1138,13 +1180,7 @@ cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
>  	cs_iface->input->config = CS_CONFIG_PRIORITY(queue->priority) |
>  				  CS_CONFIG_DOORBELL(queue->doorbell_id);
>  	cs_iface->input->ack_irq_mask = ~0;
> -	panthor_fw_update_reqs(cs_iface, req,
> -			       CS_IDLE_SYNC_WAIT |
> -			       CS_IDLE_EMPTY |
> -			       CS_STATE_START,
> -			       CS_IDLE_SYNC_WAIT |
> -			       CS_IDLE_EMPTY |
> -			       CS_STATE_MASK);
> +	panthor_fw_update_reqs(cs_iface, req, req_val, req_mask);
>  	if (queue->iface.input->insert != queue->iface.input->extract)
>  		queue_resume_timeout(queue);
>  }
> @@ -1512,43 +1548,42 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
>  {
>  	struct panthor_device *ptdev = group->ptdev;
>  	struct panthor_scheduler *sched = ptdev->scheduler;
> +	struct panthor_queue *queue;
>  	u32 renderpasses_in_flight, pending_frag_count;
>  	struct panthor_heap_pool *heaps = NULL;
> -	u64 heap_address, new_chunk_va = 0;
> -	u32 vt_start, vt_end, frag_end;
> -	int ret, csg_id;
> +	u64 heap_address, new_chunk_va = 0, return_chunk_va = 0;
> +	int ret = 0;

Not sure why you dislike having a csg_id temporary variable. It makes the
diff larger for no benefit.

> +
> +	queue = cs_id < group->queue_count ? group->queues[cs_id] : NULL;
> +	if (drm_WARN_ON(&ptdev->base, !queue)) {
> +		ret = -EINVAL;
> +		return ret;
> +	}
>  
>  	mutex_lock(&sched->lock);
> -	csg_id = group->csg_id;
> -	if (csg_id >= 0) {
> -		struct panthor_fw_cs_iface *cs_iface;
>  
> -		cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> -		heaps = panthor_vm_get_heap_pool(group->vm, false);
> -		heap_address = cs_iface->output->heap_address;
> -		vt_start = cs_iface->output->heap_vt_start;
> -		vt_end = cs_iface->output->heap_vt_end;
> -		frag_end = cs_iface->output->heap_frag_end;
> -		renderpasses_in_flight = vt_start - frag_end;
> -		pending_frag_count = vt_end - frag_end;
> +	/* Take a consistent snapshot of the in-flight status */
> +	spin_lock(&sched->events_lock);
> +	heap_address = queue->tiler_oom.heap_address;
> +	renderpasses_in_flight =
> +		queue->tiler_oom.vt_start - queue->tiler_oom.frag_end;
> +	pending_frag_count =
> +		queue->tiler_oom.vt_end - queue->tiler_oom.frag_end;
> +	spin_unlock(&sched->events_lock);
> +
> +	if (queue->tiler_oom.new_chunk_va) {
> +		/* We already have allocated a new chunk, use that */
> +		new_chunk_va = queue->tiler_oom.new_chunk_va;
> +		queue->tiler_oom.new_chunk_va = 0;
>  	}
> -	mutex_unlock(&sched->lock);
>  
> -	/* The group got scheduled out, we stop here. We will get a new tiler OOM event
> -	 * when it's scheduled again.
> -	 */
> -	if (unlikely(csg_id < 0))
> -		return 0;
> +	mutex_unlock(&sched->lock);
>  
> +	heaps = panthor_vm_get_heap_pool(group->vm, false);
>  	if (IS_ERR(heaps)) {
>  		ret = -EINVAL;
>  		heaps = NULL;
> -	} else if (frag_end > vt_end || vt_end >= vt_start) {
> -		ret = -EINVAL;
> -	} else {
> -		/* We do the allocation without holding the scheduler lock to avoid
> -		 * blocking the scheduling.
> -		 */
> +	} else if (!new_chunk_va) {
>  		ret = panthor_heap_grow(heaps, heap_address,
>  					renderpasses_in_flight,
>  					pending_frag_count, &new_chunk_va);
> @@ -1560,48 +1595,85 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
>  	 * implement incremental rendering.
>  	 */
>  	if (ret && ret != -ENOMEM) {
> -		drm_warn(&ptdev->base, "Failed to extend the tiler heap\n");
> +		drm_warn(&ptdev->base, "Failed to extend the tiler heap");
>  		atomic_or(BIT(cs_id), &group->fatal_queues);
>  		sched_queue_delayed_work(sched, tick, 0);
> -		goto out_put_heap_pool;
> +		goto out;
>  	}
>  
>  	mutex_lock(&sched->lock);
> -	csg_id = group->csg_id;
> -	if (csg_id >= 0) {
> +
> +	drm_WARN_ON(&ptdev->base, queue->tiler_oom.new_chunk_va);
> +	queue->tiler_oom.new_chunk_va = new_chunk_va;
> +
> +	if (group->csg_id >= 0) {
>  		struct panthor_fw_csg_iface *csg_iface;
>  		struct panthor_fw_cs_iface *cs_iface;
>  
> -		csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
> -		cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> +		csg_iface = panthor_fw_get_csg_iface(ptdev, group->csg_id);
> +		cs_iface = panthor_fw_get_cs_iface(ptdev, group->csg_id, cs_id);
> +
> +		/* Sync with IRQ handler. Especially import to make acking of
                                                     ^ important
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
> +			cs_iface->input->heap_start =
> +				queue->tiler_oom.new_chunk_va;
> +			cs_iface->input->heap_end =
> +				queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va = 0;
> +
> +			panthor_fw_update_reqs(cs_iface, req,
> +					       cs_iface->output->ack,
> +					       CS_TILER_OOM);
> +			panthor_fw_toggle_reqs(csg_iface, doorbell_req,
> +					       doorbell_ack, BIT(cs_id));
> +			panthor_fw_ring_csg_doorbells(ptdev,
> +						      BIT(group->csg_id));

A comment that you removed earlier in group_process_timer_oom() states that we
want to run panthor_heap_grow() without holding the scheduler lock. However, here
when we ring the doorbells we could potentially get another OOM interrupt and
end up wanting to allocate again. I know the existing code was already doing that,
but I wonder if we should try to release the locks before we ring the doorbells.

> +		} else {
> +			/* It is possible that the cs_slot_prog_locked()
> +			 * privided a chunk and acked the event already.
> +			 * If that is the case, then we are holding on to a
> +			 * chunk which is potentially not needed. Free it!
> +			 * If that is not the case, then we will receive a
> +			 * new CS_TILER_OOM event and alloc a new anyway.
> +			 */
> +			return_chunk_va = queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va = 0;
> +		}
>  
> -		cs_iface->input->heap_start = new_chunk_va;
> -		cs_iface->input->heap_end = new_chunk_va;
> -		panthor_fw_update_reqs(cs_iface, req, cs_iface->output->ack, CS_TILER_OOM);
> -		panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, BIT(cs_id));
> -		panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
> +		group->tiler_oom &= ~BIT(cs_id);
> +
> +		spin_unlock(&sched->events_lock);
>  	}
> -	mutex_unlock(&sched->lock);
>  
> -	/* We allocated a chunck, but couldn't link it to the heap
> -	 * context because the group was scheduled out while we were
> -	 * allocating memory. We need to return this chunk to the heap.
> -	 */
> -	if (unlikely(csg_id < 0 && new_chunk_va))
> -		panthor_heap_return_chunk(heaps, heap_address, new_chunk_va);
> +	mutex_unlock(&sched->lock);
>  
> -	ret = 0;
> +out:
> +	if (return_chunk_va)
> +		panthor_heap_return_chunk(heaps, heap_address, return_chunk_va);
>  
> -out_put_heap_pool:
>  	panthor_heap_pool_put(heaps);
>  	return ret;
>  }
>  
>  static void group_tiler_oom_work(struct work_struct *work)
>  {
> +	u32 tiler_oom;
>  	struct panthor_group *group =
>  		container_of(work, struct panthor_group, tiler_oom_work);
> -	u32 tiler_oom = atomic_xchg(&group->tiler_oom, 0);
> +
> +	scoped_guard(spinlock, &group->ptdev->scheduler->events_lock)
> +		tiler_oom = group->tiler_oom;
>  
>  	while (tiler_oom) {
>  		u32 cs_id = ffs(tiler_oom) - 1;
> @@ -1620,13 +1692,36 @@ cs_slot_process_tiler_oom_event_locked(struct panthor_device *ptdev,
>  	struct panthor_scheduler *sched = ptdev->scheduler;
>  	struct panthor_csg_slot *csg_slot = &sched->csg_slots[csg_id];
>  	struct panthor_group *group = csg_slot->group;
> +	struct panthor_queue *queue;
> +	struct panthor_fw_cs_iface *cs_iface =
> +		panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
>  
>  	lockdep_assert_held(&sched->events_lock);
>  
>  	if (drm_WARN_ON(&ptdev->base, !group))
>  		return;
>  
> -	atomic_or(BIT(cs_id), &group->tiler_oom);
> +	if (cs_iface->output->heap_frag_end > cs_iface->output->heap_vt_end ||
> +	    cs_iface->output->heap_vt_end >= cs_iface->output->heap_vt_start) {
> +		drm_err(&ptdev->base, "Heap data mismatch");
> +		atomic_or(BIT(cs_id), &group->fatal_queues);
> +		sched_queue_delayed_work(sched, tick, 0);
> +		return;
> +	}
> +
> +	queue = cs_id < group->queue_count ? group->queues[cs_id] : NULL;
> +	if (drm_WARN_ON(&ptdev->base, !queue))
> +		return;
> +
> +	/* Save the OOM data, this allows us to process the OOM even if the
> +	 * group is scheduled out.
> +	 */
> +	queue->tiler_oom.heap_address = cs_iface->output->heap_address;
> +	queue->tiler_oom.vt_start = cs_iface->output->heap_vt_start;
> +	queue->tiler_oom.vt_end = cs_iface->output->heap_vt_end;
> +	queue->tiler_oom.frag_end = cs_iface->output->heap_frag_end;
> +
> +	group->tiler_oom |= BIT(cs_id);
>  
>  	/* We don't use group_queue_work() here because we want to queue the
>  	 * work item to the heap_alloc_wq.
> @@ -1987,8 +2082,6 @@ group_unbind_locked(struct panthor_group *group)
>  
>  	panthor_vm_idle(group->vm);
>  
> -	/* Tiler OOM events will be re-issued next time the group is scheduled. */
> -	atomic_set(&group->tiler_oom, 0);
>  	if (cancel_work(&group->tiler_oom_work))
>  		group_put(group);
>  
> -- 
> 2.43.0
>

Otherwise the changes look good to me.

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu


-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
