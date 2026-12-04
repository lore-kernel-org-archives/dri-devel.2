Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A9B606A335
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2O5Hf2O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED23710EBBC;
	Fri,  4 Dec 2026 04:21:09 +0000 (UTC)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D08F10EBBC
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:21:04 +0000 (UTC)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so376479a91.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 20:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796358064; x=1796962864; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bvAFuXGc+xqKJVjUFAOYpmHIKoNK1APcPQGbmRleuFw=;
 b=k2O5Hf2OtupDq0NOy5qGdNl/12IRXQ26DaymL1bVn7e41qi3PkS5ACVktm8v90JaHx
 HRm66Hg2r38Z3FKxwhe2QEVsUAZfOkHrp517Y678blkVtfOWlmk+qr8l5VJCXU2BXTya
 ECd51kf/ksEeC1fPzx9yq3ovFnQarntfBsZ5mlPdY87R3SDULzxygnXbfC9HJZ2bFyCs
 pz6j2WCHvWgK0WsdNqCE/0l+8Bo9cHTNW+lPu0Lj/FJPV6mHU9lBSH+kZMy8TrGIWCpg
 N+M7VRdeftoJMkfYTT1nozPUcxuwjENX8avDWaNpF4g65o40+Dli0n6n7n+6tqRebCt5
 kB6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796358064; x=1796962864;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bvAFuXGc+xqKJVjUFAOYpmHIKoNK1APcPQGbmRleuFw=;
 b=TsPcFJay+nVmutiu/RESVkXIozvWROkBZfrZvXa4XHS4//m7xPd1W9QFCS80lxPnvH
 OrkAMI0VUD5K30e9zEav83um9Qe5TNlUdeO31GwS/3rf1FZoYsxWnun+QIJW+LJKzOpD
 ZX6dAMDQJM/jICixxgVjdM62OgcjMK+cs3u2YAwx9xtAabkYdOOao4ZE+k5HtACr+QyI
 JIyDULKzToY6a+LE+o1CuP+ihPn0l7lmqi+NvPn1SBK3BABMTh2NqRrFkdsTTsIYkRun
 /yE1mH0J8QBlK82Udg57eB18IOsLHIY1XdUt6bqTiSJkeCD0v7QkKAWc5wWMkfNIQaG9
 gajQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE+VnbSz+esTrU3kGBnKsUYAgzGkeXzK0+oAmZs5kwOlYW23j+O8f6BFQy3IrcLiiUvPlBah8HXNmI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9fpM3X862uRTNoae0HwFW4NIC9BX6eju68+PsuFKy+sxhBWKtt
 uZcn8J4R+aqQjDeeCXaIXbolGaDw/Up3HFemAumVNJ/bvq6MWdFMOiBS
X-Gm-Gg: AZFdTZe17tBeSAQo8VPRcH+Fw3zsMbC1H5y3/kwsK7JKbb7efBCaW77KNcRKd/A9RuZ
 SJ58tKtocqjJW4IYhyuS+XvhazND9fh3hUY/fS1V7CbdYJ6gGTz1Zol07JFUuK3goFvNX6d9T/S
 CSmAa+tiXFxpNYyYhn1ji2wvPPFoAl0vB5cA9vPT7vGkwkTYOC8zRFsuXaXaahqn5Uf9dGtahjC
 x6i8l/SYn9Nj7nWln7FzG95d4/q9+BbMSzErH/GU6pHuY5bvnbnfh21Xi6Lv3/Eq2nMRv8dfdjZ
 ao7fEH6HVQUs38Bbm2GYeHINQuHlOKD0YQn3Tgb3rPckALt998kWw1AawmNLEOffXxsG0F1pUYH
 X/7FYPayB1C4aaQppIAn57eGhErytuvpLpt5L/Rv0kJYumkrU1P1hTEXMf0ns//aZGnVOuZzMiN
 JY/wlGGaehp0qCVXFE0H93KXFiDZQEcQGFfzrwa2KKbnWNFDvfuUUccRS5g9/cPbevnxCVyN8kK
 GfDerMWO3I6YIenjNTUkyOm5AixWJ6f7wXBZGKmnreizzK41P5g0ylxU989L7hOgeYzun3THrxR
 M3U2I3QEPiqtAUBXbTU9npFxjICaIHuFP0s8nAFryojpRFQbazoThBrrflaJWm1q4QQJdU3gIk3
 sg+kAsRlCTU63PeTwjc6SRLjjVM7wm6q3S5Vl1Ql8hmqM+g==
X-Received: by 2002:a17:90b:52d0:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b5e0694b5bmr670529a91.43.1796358063361; 
 Thu, 03 Dec 2026 20:21:03 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d7a6b5sm7053500a91.14.2026.12.03.20.20.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 20:21:02 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Philip Yang <Philip.Yang@amd.com>, Oded Gabbay <oded.gabbay@gmail.com>,
 Kent Russell <kent.russell@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] drm/amdkfd: invalidate destroyed events and track all
 active waiters
Date: Fri,  4 Dec 2026 12:20:56 +0800
Message-Id: <20261204042056.411925-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2236a62b-6888-46d4-9610-4d27064dc4bf@amd.com>
References: <2236a62b-6888-46d4-9610-4d27064dc4bf@amd.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

destroy_event() wakes waiters on ev->wq, drops ev->lock, removes ev from
p->event_idr, and frees ev with kfree_rcu().  Two lifetime gaps leave
dangling pointers across event destruction:

First, commit 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event
handling") moved signaling to RCU lookup plus ev->lock, and commit
34d292d57973 ("drm/amdkfd: Asynchronously free events") switched
destroy_event() from synchronize_rcu() to kfree_rcu().  As a result, an
RCU reader that looked up ev before idr_remove() can still enter
set_event() after a woken waiter was left on ev->wq and later freed by
free_waiters().  Several RCU signaling paths also read ev->type or call
acknowledge_signal() outside ev->lock.

Second, destroy_event() only clears waiter->event for entries currently
on ev->wq.  A wait_for_all waiter whose event was already signaled in
init_event_waiter() (never queued on ev->wq) or detached earlier by
autoremove_wake_function() still keeps waiter->event pointing at ev
after destroy_event() returns and kfree_rcu() frees ev.  When that
waiter later exits into copy_signaled_event_data() or free_waiters(),
it dereferences freed event memory or calls set_event() on a destroyed
event.

Add an internal KFD_EVENT_TYPE_INVALID state (rejected by both
kfd_event_create() and kfd_criu_restore_event()) and track every waiter
referencing ev on a new ev->waiters list initialized on both create and
CRIU restore paths.  In destroy_event(), remove ev from p->event_idr
first so new RCU lookups skip it, then under ev->lock mark ev->type
invalid, unlink and clear waiter->event for every entry on ev->waiters
(waking any waiter not on ev->wq), wake ev->wq, and detach any
remaining entries from ev->wq.

Factor the repeated READ_ONCE(ev->type) check, spin_lock(&ev->lock),
and lock-held type re-check across RCU signaling paths into a
spin_lock_event_type() helper.  Have set_event_from_interrupt() return
whether it signaled an event so kfd_signal_event_interrupt() falls back
to the exhaustive scan instead of dropping an aliased partial-ID
interrupt when a lookup hits a dying event.

Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
Suggested-by: Felix Kuehling <felix.kuehling@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v3:
- Factor the repeated READ_ONCE(ev->type) check, spin_lock(&ev->lock),
  and re-check into spin_lock_event_type() across
  lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
  kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
  kfd_signal_process_terminate_event() (Felix Kuehling).  Keep
  set_event_from_interrupt() checking the GPU-signalable event types
  directly under ev->lock.
- Track every active waiter holding waiter->event on a separate
  ev->waiters list (initialized in both kfd_event_create() and
  kfd_criu_restore_event(), with KFD_EVENT_TYPE_INVALID rejected on
  both paths).  destroy_event() unlinks and clears waiter->event across
  ev->waiters, wakes waiters that are not on ev->wq, wakes ev->wq, and
  detaches any runnable entries left on ev->wq.
- Remove ev from p->event_idr before invalidating ev->type in
  destroy_event(), skip KFD_EVENT_TYPE_INVALID in
  lookup_signaled_event_by_partial_id(), and have
  set_event_from_interrupt() return bool so kfd_signal_event_interrupt()
  falls back to the exhaustive scan instead of dropping an aliased CIK
  partial-ID interrupt when a lookup races with destroy_event().
- v2: https://lore.kernel.org/r/20261203085236.2391950-1-shunsheng1218@gmail.com/
- v1: https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/

I don't have AMD GPU hardware available, so I tested this in QEMU
(x86_64, KASAN + PROVE_LOCKING) using a test module that links the real
kfd_events.c with stubbed KFD process/GPUVM helpers and simulated
interrupt calls.  On v2, wait_for_all with an already-signaled or
autoremove-detached event hits KASAN slab-use-after-free in
set_event()/copy_signaled_event_data()/free_waiters(), and an 8-bit
partial-ID lookup racing with destroy_event() drops wakeups for an
aliased live event.  With v3 applied, those cases pass with 0 KASAN or
lockdep warnings, along with all spin_lock_event_type() signaling paths,
reused-ID checks, SIGTERM/signal_event_count accounting, a 300-round
stress run, duplicate-ID waits, partial-init rollback, timeout cleanup,
and CRIU restore (both valid events and rejecting
KFD_EVENT_TYPE_INVALID).  Also build-tested on x86_64 and arm64 with
W=1 (0 warnings).

AI assistance: Claude and Gemini helped trace the unqueued waiter and
partial-ID races, extend the QEMU test harness, and draft the v3
changelog.  I reviewed the spin_lock_event_type() refactor, waiter
invariants, test logs, and final diff myself.
 drivers/gpu/drm/amd/amdkfd/kfd_events.c | 132 +++++++++++++++---------
 drivers/gpu/drm/amd/amdkfd/kfd_events.h |   6 +-
 2 files changed, 91 insertions(+), 47 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
index 6e32a892d56f0..5ac673ff2e460 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
@@ -41,6 +41,7 @@
  */
 struct kfd_event_waiter {
 	wait_queue_entry_t wait;
+	struct list_head event_list; /* Link on ev->waiters */
 	struct kfd_event *event; /* Event to wait for */
 	bool activated;		 /* Becomes true when event is signaled */
 	bool event_age_enabled;  /* set to true when last_event_age is non-zero */
@@ -126,20 +127,25 @@ static struct kfd_event *lookup_signaled_event_by_partial_id(
 	 */
 	if (bits > 31 || (1U << bits) >= KFD_SIGNAL_EVENT_LIMIT) {
 		if (signal_mailbox_updated &&
-		    p->signal_page[id] == UNSIGNALED_EVENT_SLOT)
+		    READ_ONCE(p->signal_page[id]) == UNSIGNALED_EVENT_SLOT)
 			return NULL;
 
-		return idr_find(&p->event_idr, id);
+		ev = idr_find(&p->event_idr, id);
+		if (ev && READ_ONCE(ev->type) == KFD_EVENT_TYPE_INVALID)
+			return NULL;
+		return ev;
 	}
 
 	/* General case for partial IDs: Iterate over all matching IDs
 	 * and find the first one that has signaled.
 	 */
 	for (ev = NULL; id < KFD_SIGNAL_EVENT_LIMIT && !ev; id += 1U << bits) {
-		if (p->signal_page[id] == UNSIGNALED_EVENT_SLOT)
+		if (READ_ONCE(p->signal_page[id]) == UNSIGNALED_EVENT_SLOT)
 			continue;
 
 		ev = idr_find(&p->event_idr, id);
+		if (ev && READ_ONCE(ev->type) == KFD_EVENT_TYPE_INVALID)
+			ev = NULL;
 	}
 
 	return ev;
@@ -219,20 +225,30 @@ int kfd_event_init_process(struct kfd_process *p)
 
 static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
 {
-	struct kfd_event_waiter *waiter;
+	struct kfd_event_waiter *waiter, *tmp;
+	int type = ev->type;
+
+	/* Remove from IDR first so new RCU lookups skip the dying event. */
+	idr_remove(&p->event_idr, ev->event_id);
 
 	/* Wake up pending waiters. They will return failure */
 	spin_lock(&ev->lock);
-	list_for_each_entry(waiter, &ev->wq.head, wait.entry)
+	WRITE_ONCE(ev->type, KFD_EVENT_TYPE_INVALID);
+	list_for_each_entry_safe(waiter, tmp, &ev->waiters, event_list) {
+		list_del_init(&waiter->event_list);
 		WRITE_ONCE(waiter->event, NULL);
+		if (list_empty(&waiter->wait.entry))
+			wake_up_process(waiter->wait.private);
+	}
 	wake_up_all(&ev->wq);
+	list_for_each_entry_safe(waiter, tmp, &ev->wq.head, wait.entry)
+		remove_wait_queue(&ev->wq, &waiter->wait);
 	spin_unlock(&ev->lock);
 
-	if (ev->type == KFD_EVENT_TYPE_SIGNAL ||
-	    ev->type == KFD_EVENT_TYPE_DEBUG)
+	if (type == KFD_EVENT_TYPE_SIGNAL ||
+	    type == KFD_EVENT_TYPE_DEBUG)
 		p->signal_event_count--;
 
-	idr_remove(&p->event_idr, ev->event_id);
 	kfree_rcu(ev, rcu);
 }
 
@@ -264,6 +280,18 @@ static bool event_can_be_cpu_signaled(const struct kfd_event *ev)
 	return ev->type == KFD_EVENT_TYPE_SIGNAL;
 }
 
+static int spin_lock_event_type(struct kfd_event *ev, int type)
+{
+	if (READ_ONCE(ev->type) != type)
+		return -EINVAL;
+	spin_lock(&ev->lock);
+	if (ev->type != type) {
+		spin_unlock(&ev->lock);
+		return -EINVAL;
+	}
+	return 0;
+}
+
 static int kfd_event_page_set(struct kfd_process *p, void *kernel_address,
 		       uint64_t size, uint64_t user_handle)
 {
@@ -339,8 +367,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 		     uint64_t *event_page_offset, uint32_t *event_slot_index)
 {
 	int ret = 0;
-	struct kfd_event *ev = kzalloc_obj(*ev);
+	struct kfd_event *ev;
 
+	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
+		return -EINVAL;
+
+	ev = kzalloc_obj(*ev);
 	if (!ev)
 		return -ENOMEM;
 
@@ -350,6 +382,7 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 
 	spin_lock_init(&ev->lock);
 	init_waitqueue_head(&ev->wq);
+	INIT_LIST_HEAD(&ev->waiters);
 
 	*event_page_offset = 0;
 
@@ -414,7 +447,8 @@ int kfd_criu_restore_event(struct file *devkfd,
 	}
 	*priv_data_offset += sizeof(*ev_priv);
 
-	if (ev_priv->event_id > INT_MAX) {
+	if (ev_priv->event_id > INT_MAX ||
+	    (int)ev_priv->type == KFD_EVENT_TYPE_INVALID) {
 		ret = -EINVAL;
 		goto exit;
 	}
@@ -431,6 +465,7 @@ int kfd_criu_restore_event(struct file *devkfd,
 
 	spin_lock_init(&ev->lock);
 	init_waitqueue_head(&ev->wq);
+	INIT_LIST_HEAD(&ev->waiters);
 
 	mutex_lock(&p->event_mutex);
 	switch (ev->type) {
@@ -668,15 +703,23 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
 	WRITE_ONCE(p->signal_page[ev->event_id], UNSIGNALED_EVENT_SLOT);
 }
 
-static void set_event_from_interrupt(struct kfd_process *p,
-					struct kfd_event *ev)
+static bool set_event_from_interrupt(struct kfd_process *p,
+				     struct kfd_event *ev)
 {
-	if (ev && event_can_be_gpu_signaled(ev)) {
+	bool signaled = false;
+
+	if (!ev)
+		return false;
+
+	spin_lock(&ev->lock);
+	if (event_can_be_gpu_signaled(ev)) {
 		acknowledge_signal(p, ev);
-		spin_lock(&ev->lock);
 		set_event(ev);
-		spin_unlock(&ev->lock);
+		signaled = true;
 	}
+	spin_unlock(&ev->lock);
+
+	return signaled;
 }
 
 void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
@@ -700,9 +743,7 @@ void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
 		ev = lookup_signaled_event_by_partial_id(p, partial_id,
 							 valid_id_bits,
 							 signal_mailbox_updated);
-	if (ev) {
-		set_event_from_interrupt(p, ev);
-	} else if (p->signal_page) {
+	if (!(ev && set_event_from_interrupt(p, ev)) && p->signal_page) {
 		/*
 		 * Partial ID lookup failed. Assume that the event ID
 		 * in the interrupt payload was invalid and do an
@@ -754,8 +795,10 @@ static struct kfd_event_waiter *alloc_event_waiters(uint32_t num_events)
 	if (!event_waiters)
 		return NULL;
 
-	for (i = 0; i < num_events; i++)
+	for (i = 0; i < num_events; i++) {
 		init_wait(&event_waiters[i].wait);
+		INIT_LIST_HEAD(&event_waiters[i].event_list);
+	}
 
 	return event_waiters;
 }
@@ -771,6 +814,7 @@ static int init_event_waiter(struct kfd_process *p,
 
 	spin_lock(&ev->lock);
 	waiter->event = ev;
+	list_add_tail(&waiter->event_list, &ev->waiters);
 	waiter->activated = ev->signaled;
 	ev->signaled = ev->signaled && !ev->auto_reset;
 
@@ -886,16 +930,20 @@ static void free_waiters(uint32_t num_events, struct kfd_event_waiter *waiters,
 {
 	uint32_t i;
 
-	for (i = 0; i < num_events; i++)
-		if (waiters[i].event) {
-			spin_lock(&waiters[i].event->lock);
-			remove_wait_queue(&waiters[i].event->wq,
-					  &waiters[i].wait);
+	for (i = 0; i < num_events; i++) {
+		struct kfd_event *ev = waiters[i].event;
+
+		if (ev) {
+			spin_lock(&ev->lock);
+			list_del_init(&waiters[i].event_list);
+			remove_wait_queue(&ev->wq, &waiters[i].wait);
 			if (undo_auto_reset && waiters[i].activated &&
-			    waiters[i].event && waiters[i].event->auto_reset)
-				set_event(waiters[i].event);
-			spin_unlock(&waiters[i].event->lock);
+			    ev->type != KFD_EVENT_TYPE_INVALID &&
+			    ev->auto_reset)
+				set_event(ev);
+			spin_unlock(&ev->lock);
 		}
+	}
 
 	kfree(waiters);
 }
@@ -1033,12 +1081,10 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == type) {
+		if (!spin_lock_event_type(ev, type)) {
 			send_signal = false;
-			dev_dbg(kfd_device,
-					"Event found: id %X type %d",
-					ev->event_id, ev->type);
-			spin_lock(&ev->lock);
+			dev_dbg(kfd_device, "Event found: id %X type %d",
+				ev->event_id, ev->type);
 			set_event(ev);
 			if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
 				ev->memory_exception_data = *ev_data;
@@ -1145,10 +1191,9 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 			ev->memory_exception_data = data ? *data :
-							memory_exception_data;
+						memory_exception_data;
 			set_event(ev);
 			spin_unlock(&ev->lock);
 		}
@@ -1218,16 +1263,14 @@ void kfd_signal_reset_event(struct kfd_node *dev)
 
 		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 		idr_for_each_entry_continue(&p->event_idr, ev, id) {
-			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
-				spin_lock(&ev->lock);
+			if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
 				ev->hw_exception_data = hw_exception_data;
 				ev->hw_exception_data.gpu_id = user_gpu_id;
 				set_event(ev);
 				spin_unlock(&ev->lock);
 			}
-			if (ev->type == KFD_EVENT_TYPE_MEMORY &&
-			    reset_cause == KFD_HW_EXCEPTION_ECC) {
-				spin_lock(&ev->lock);
+			if (reset_cause == KFD_HW_EXCEPTION_ECC &&
+			    !spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 				ev->memory_exception_data = memory_exception_data;
 				ev->memory_exception_data.gpu_id = user_gpu_id;
 				set_event(ev);
@@ -1339,15 +1382,13 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
 	rcu_read_lock();
 
 	idr_for_each_entry_continue(&p->event_idr, ev, id) {
-		if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_HW_EXCEPTION)) {
 			ev->hw_exception_data = hw_exception_data;
 			set_event(ev);
 			spin_unlock(&ev->lock);
 		}
 
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_MEMORY)) {
 			ev->memory_exception_data = memory_exception_data;
 			set_event(ev);
 			spin_unlock(&ev->lock);
@@ -1377,8 +1418,7 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
 	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
 	id = 1;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_SIGNAL) {
-			spin_lock(&ev->lock);
+		if (!spin_lock_event_type(ev, KFD_EVENT_TYPE_SIGNAL)) {
 			set_event(ev);
 			spin_unlock(&ev->lock);
 		}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
index 827a2c7d7721b..3ef593d24a71e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
@@ -60,7 +60,8 @@ struct kfd_event {
 	int type;
 
 	spinlock_t lock;
-	wait_queue_head_t wq; /* List of event waiters. */
+	wait_queue_head_t wq; /* List of sleeping event waiters. */
+	struct list_head waiters; /* All active waiters referencing ev. */
 
 	/* type specific data */
 	union {
@@ -80,6 +81,9 @@ struct kfd_event {
 #define KFD_EVENT_TYPE_DEBUG 5
 #define KFD_EVENT_TYPE_MEMORY 8
 
+/* Internal state for events being torn down */
+#define KFD_EVENT_TYPE_INVALID (-1)
+
 extern void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
 				       uint32_t valid_id_bits,
 				       bool signal_mailbox_updated);
-- 
2.34.1

