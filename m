Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360E2606A335
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oobTbinu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D2E610F6FE;
	Mon, 21 Dec 2026 15:16:42 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 4586610F705
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 15:16:36 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 001381576;
 Mon, 21 Dec 2026 07:16:32 -0800 (PST)
Received: from e120398-lin.trondheim.arm.com (e120398-lin.trondheim.arm.com
 [10.42.46.160])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 864753F85F;
 Mon, 21 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797866195; bh=dyEOB04rM7QSTQM8CJw5qsnu2h6TOnGjgjKFhfbNTeE=;
 h=From:To:Cc:Subject:Date:From;
 b=oobTbinuBugPCSmTHw6h3oNAXvwWeBoReWuNsaxsbbq+PI/xeA1vaaak0sUXCSinY
 LqEKHXm2ChHv4NO/WmuWqWll22vrFRx18PoISNbasYRNtYZCmK96moHqhlFRzc2Oli
 EPhWKhMe4zYaVNN0vbtVfWp/4rnGUbL2mS25NJ28=
From: Ketil Johnsen <ketil.johnsen@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>
Cc: Ketil Johnsen <ketil.johnsen@arm.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/panthor: Fix CS_TILER_OOM ack handling
Date: Mon, 21 Dec 2026 16:16:17 +0100
Message-ID: <20261221151619.34046-1-ketil.johnsen@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes a couple of issues with CS_TILER_OOM, all which are tied
to suspension of groups with an unhandled CS_TILER_OOM event.

Issue 1: When a group was suspended with a pending CS_TILER_OOM, then
this event could accidentally be acked on resume, because the
CS_TILER_OOM is not explicitly set. In this case, the FW would pick
up whatever random GPU VA values present in heap_start/end and try
to access those.

Issue 2: Resuming a group with pending CS_TILER_OOM without acking it
causes FW to first clear the event, then re-raise it.

During the temporary cleared state the req/ack field would indicate
no pending CS_TILER_OOM, and the OOM fields, like heap_address,
vt_start, heap_vt_start, heap_vt_end and heap_frag_end would
also not be correct.

The OOM handler group_process_tiler_oom() is not synchronized with
group suspend and resume, so it can be running at any time. It is
therefore important that this handler deals with this temporary cleared
state condition.

These issues are mainly fixed by extending the reach of the events_lock,
and additional checking for pending CS_TILER_OOM in the OOM handler.
The group->tiler_oom mask is preserved after suspend, so that group
resume do not ack any pending CS_TILER_OOM by accident.

Fixes: de8548813824 ("drm/panthor: Add the scheduler logical block")
Signed-off-by: Ketil Johnsen <ketil.johnsen@arm.com>

---

v2:
- This patch now addresses only the functional issues.
- The optimization attempt in v1 is removed.

v1:
- Initial title: "drm/panthor: Fix and improve CS_TILER_OOM handling"
---
 drivers/gpu/drm/panthor/panthor_sched.c | 100 +++++++++++++++++-------
 1 file changed, 72 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
index f1f171f636a82..1505e2337497e 100644
--- a/drivers/gpu/drm/panthor/panthor_sched.c
+++ b/drivers/gpu/drm/panthor/panthor_sched.c
@@ -588,7 +588,7 @@ struct panthor_group {
 	atomic_t fatal_queues;
 
 	/** @tiler_oom: Mask of queues that have a tiler OOM event to process. */
-	atomic_t tiler_oom;
+	u32 tiler_oom;
 
 	/** @queue_count: Number of queues in this group. */
 	u32 queue_count;
@@ -1123,8 +1123,11 @@ queue_resume_timeout(struct panthor_queue *queue)
 static void
 cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
 {
-	struct panthor_queue *queue = ptdev->scheduler->csg_slots[csg_id].group->queues[cs_id];
+	struct panthor_group *group = ptdev->scheduler->csg_slots[csg_id].group;
+	struct panthor_queue *queue = group->queues[cs_id];
 	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
+	u32 req_val = CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_START;
+	u32 req_mask = CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_MASK | CS_TILER_OOM;
 
 	lockdep_assert_held(&ptdev->scheduler->lock);
 
@@ -1138,13 +1141,19 @@ cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
 	cs_iface->input->config = CS_CONFIG_PRIORITY(queue->priority) |
 				  CS_CONFIG_DOORBELL(queue->doorbell_id);
 	cs_iface->input->ack_irq_mask = ~0;
-	panthor_fw_update_reqs(cs_iface, req,
-			       CS_IDLE_SYNC_WAIT |
-			       CS_IDLE_EMPTY |
-			       CS_STATE_START,
-			       CS_IDLE_SYNC_WAIT |
-			       CS_IDLE_EMPTY |
-			       CS_STATE_MASK);
+
+	spin_lock(&ptdev->scheduler->events_lock);
+
+	/* Make sure we don't accidentally ack any pending tiler OOM events */
+	if (group->tiler_oom & BIT(cs_id))
+		req_val |= ~cs_iface->output->ack & CS_TILER_OOM;
+	else
+		req_val |= cs_iface->output->ack & CS_TILER_OOM;
+
+	panthor_fw_update_reqs(cs_iface, req, req_val, req_mask);
+
+	spin_unlock(&ptdev->scheduler->events_lock);
+
 	if (queue->iface.input->insert != queue->iface.input->extract)
 		queue_resume_timeout(queue);
 }
@@ -1524,22 +1533,40 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
 		struct panthor_fw_cs_iface *cs_iface;
 
 		cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
-		heaps = panthor_vm_get_heap_pool(group->vm, false);
-		heap_address = cs_iface->output->heap_address;
-		vt_start = cs_iface->output->heap_vt_start;
-		vt_end = cs_iface->output->heap_vt_end;
-		frag_end = cs_iface->output->heap_frag_end;
-		renderpasses_in_flight = vt_start - frag_end;
-		pending_frag_count = vt_end - frag_end;
+
+		spin_lock(&sched->events_lock);
+
+		if ((cs_iface->input->req ^ cs_iface->output->ack) & CS_TILER_OOM) {
+			heap_address = cs_iface->output->heap_address;
+			vt_start = cs_iface->output->heap_vt_start;
+			vt_end = cs_iface->output->heap_vt_end;
+			frag_end = cs_iface->output->heap_frag_end;
+			renderpasses_in_flight = vt_start - frag_end;
+			pending_frag_count = vt_end - frag_end;
+		} else {
+			/* No pending CS_TILER_OOM can indicate that the group
+			 * has just been resumed, as FW will briefly clear this
+			 * when resuming a CS with a pending CS_TILER_OOM.
+			 * If there is still a neeed for more tiler heap memory,
+			 * then this will be raised again.
+			 */
+			csg_id = -1;
+			group->tiler_oom &= ~BIT(cs_id);
+		}
+
+		spin_unlock(&sched->events_lock);
 	}
 	mutex_unlock(&sched->lock);
 
-	/* The group got scheduled out, we stop here. We will get a new tiler OOM event
-	 * when it's scheduled again.
+	/* The group got scheduled out, or CS_TILER_OOM was not re-raised quite
+	 * yet, so we stop here. We will get a new tiler OOM event when it's
+	 * scheduled again.
 	 */
 	if (unlikely(csg_id < 0))
 		return 0;
 
+	heaps = panthor_vm_get_heap_pool(group->vm, false);
+
 	if (IS_ERR(heaps)) {
 		ret = -EINVAL;
 		heaps = NULL;
@@ -1575,11 +1602,27 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
 		csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
 		cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
 
-		cs_iface->input->heap_start = new_chunk_va;
-		cs_iface->input->heap_end = new_chunk_va;
-		panthor_fw_update_reqs(cs_iface, req, cs_iface->output->ack, CS_TILER_OOM);
-		panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, BIT(cs_id));
-		panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
+		spin_lock(&sched->events_lock);
+
+		if ((cs_iface->input->req ^ cs_iface->output->ack) & CS_TILER_OOM) {
+			cs_iface->input->heap_start = new_chunk_va;
+			cs_iface->input->heap_end = new_chunk_va;
+			panthor_fw_update_reqs(cs_iface, req,
+					       cs_iface->output->ack,
+					       CS_TILER_OOM);
+
+			group->tiler_oom &= ~BIT(cs_id);
+
+			spin_unlock(&sched->events_lock);
+
+			panthor_fw_toggle_reqs(csg_iface, doorbell_req,
+					       doorbell_ack, BIT(cs_id));
+			panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
+
+			new_chunk_va = 0;
+		} else {
+			spin_unlock(&sched->events_lock);
+		}
 	}
 	mutex_unlock(&sched->lock);
 
@@ -1587,7 +1630,7 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
 	 * context because the group was scheduled out while we were
 	 * allocating memory. We need to return this chunk to the heap.
 	 */
-	if (unlikely(csg_id < 0 && new_chunk_va))
+	if (unlikely(new_chunk_va))
 		panthor_heap_return_chunk(heaps, heap_address, new_chunk_va);
 
 	ret = 0;
@@ -1599,9 +1642,12 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
 
 static void group_tiler_oom_work(struct work_struct *work)
 {
+	u32 tiler_oom;
 	struct panthor_group *group =
 		container_of(work, struct panthor_group, tiler_oom_work);
-	u32 tiler_oom = atomic_xchg(&group->tiler_oom, 0);
+
+	scoped_guard(spinlock, &group->ptdev->scheduler->events_lock)
+		tiler_oom = group->tiler_oom;
 
 	while (tiler_oom) {
 		u32 cs_id = ffs(tiler_oom) - 1;
@@ -1626,7 +1672,7 @@ cs_slot_process_tiler_oom_event_locked(struct panthor_device *ptdev,
 	if (drm_WARN_ON(&ptdev->base, !group))
 		return;
 
-	atomic_or(BIT(cs_id), &group->tiler_oom);
+	group->tiler_oom |= BIT(cs_id);
 
 	/* We don't use group_queue_work() here because we want to queue the
 	 * work item to the heap_alloc_wq.
@@ -1987,8 +2033,6 @@ group_unbind_locked(struct panthor_group *group)
 
 	panthor_vm_idle(group->vm);
 
-	/* Tiler OOM events will be re-issued next time the group is scheduled. */
-	atomic_set(&group->tiler_oom, 0);
 	if (cancel_work(&group->tiler_oom_work))
 		group_put(group);
 
-- 
2.43.0

