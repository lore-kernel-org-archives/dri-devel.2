Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C71F606A33C
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBhR6G4e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1203E10E3EE;
	Wed, 23 Dec 2026 10:53:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A23A10F171;
 Wed, 23 Dec 2026 10:53:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F8B860D50;
 Wed, 23 Dec 2026 10:52:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798023178;
 b=zRbsicqQ2AGCvIMalg+4R1zep9WlzSVB/eOuEAkQ4bhjX457AadKajTjXOxMHbZVhdyx
 TDmCKGWi8jC2lSNTcYm1mR2dRJhwJOs4b2h2jDPnuZw3LH6BfDZJRM7R4aYX2LaMuO/0b
 +cVLOqV5FO5A+yHohwYd1mjIJEGMg3VrwIu7MNNnnGfzVgUuLsJ86uOJ21E4BNeeH6UmF
 +l66dwfSJycNyl0f90LllLGcpb+6AQdWPZf5Tyc9xPme+mYIa6UM6HFEFb7Tl+OwqeblU
 EP8nINQSBu5+qmKLaWVSZbpftaI81XUBEYs1MKsX1qcQQIQfo8AVh1ZW3C4D3y3WtAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798023178;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=XKFHJPNlRFyt92NJWnIRPHwnA780JZ0IzhNTDS632lY=;
 b=hhRj1Vq1rkjH1rA7HNGDymfLSTAXifa2Fcgq4MYcXDTJuQnIiZ6hKFQtd6falwId92EO
 oSK7uaz0TI4etfz96EJXQDpX+1W8Czfq0jNnvew4cEBBjAxPCIfB4JR0p8irMGbwbe2h7
 TfW6jvIdSwNqUBlgP7LDMpfInMHYDUR+ANlyzfovxakDzK3e63xHr3YxNk8ILpcsvPMya
 BKXbGmB4IKzODHDVppw26Qlf1EmgoNoCXFltH39B0EFQr9qttr2n+iGdIW216IBDkvhcy
 el+ZagapdInrK9N2b3rby4MT216iDOROn/JA3eY1t/n/hodv+Tll97rzS1Q4Dhp4nTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3396D1F000DA;
 Wed, 23 Dec 2026 10:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798023178;
 bh=XKFHJPNlRFyt92NJWnIRPHwnA780JZ0IzhNTDS632lY=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=MBhR6G4egHNgeFvuTZ5aveu+eI2Q+kSRweDSSMKZVxlg1CFTb11aIOhi7uA0lDkXE
 WYM7IyU+VFvbal31obIC/zw0W7PBpZX80yG7PiU3gC26/BJBb3iyDELGrIlgVWbjiE
 9nSG6wn/CDLa/4qBtjID1nIcK/McwosiReJfXzo4MDk2M7/AWLzSLKLENAFZYML+8m
 wVacr1+Er47sPxdKrZlrMhbV5uM9uCEIY7fbtnyoBnIsS/Gl/BrW/Tl2fjQ7cHHBZ3
 m3u0RatOKRc6jzIfYDv8sOFy8eY5ndb42uL2/3y79Gx1iDn9mLzBKkunkRFtqHQiQd
 OkXGTHQDiMUdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8937856F30;
 Wed, 23 Dec 2026 10:52:57 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay
 <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 16:22:56 +0530
Subject: [PATCH] drm/xe/pagefault: Wake a worker which is asleep for a new
 page fault
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOw6DMBBF0a2gqWMJD3IKthKlGMyDDCCCbH4SY
 u84pDzFvQdFBEWkMjsoYNWo3zHBPjLyHxlbGK2TiXN+WubCTNKikWWYzSY9jBfH1rncgStK0RT
 Q6H4PX++/41J18PPvQud5AemA2zFyAAAA
X-Change-ID: 20261223-pagefault-wake-ca5215505e2b
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maciej Patelczyk <maciej.patelczyk@intel.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, matthew.auld@intel.com, 
 Rahul Kumar Rai <learn.rahul.rai@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023176; l=8168;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=1uV3xRJZqw65QyqfMvGsYdPLhKL081jqTUOTGOMkdAo=;
 b=brh5ENDJDZoCjQrBkSLLUmtFmU/bgAZDB7/SsIIoD2Kpz32uVLa65TvTNSa0rVCnvIHQ0J0SQ
 UtSJD+lbgy2BgR05c24FZG2fssyAyHRWlkrTlL87MWdX2fPRD6yDNw/
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: learn.rahul.rai@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

All page fault workers pull from a single queue, so that a fault does
not have to wait for an unrelated one. The wakeup, however, is addressed
to a single worker: xe_pagefault_handler() queues the work item of worker
current_pf_work++ % num_pf_work, whatever that worker is doing.

A work item never runs on two threads at once. If the chosen worker is
servicing a fault, queue_work() only marks its work item as pending, and
it runs again once that fault is done. If the other workers have found
the queue empty and returned, nobody else looks at the queue, and the new
fault waits for the unrelated one although there is a worker which could
service it:

  IRQ                    worker 0           worker 1
  fault A, wake 0
                         service A
  fault B, wake 1
                         .                  service B
                         .                  queue empty, return
  fault C, wake 0
                         .                  (asleep)
                         A done
                         service C

With the default of two workers this happens to every other fault which
arrives while one worker is busy and the other one is asleep. Servicing a
fault can take long, when a large BO is migrated or a userptr is repinned
for example, and the queue is shared by all VMs of the device, so C may
well belong to another process than A.

Faults which were chained but do not match the range which has been
serviced are affected as well. They are put back into the queue without
waking anybody, so the worker which puts them back services all of them,
one after the other.

Keep track of which workers are going to look at the queue again. Wake
one which is not for a new fault, and let a worker which takes a fault
and leaves others behind wake another one. If every worker is awake, no
wakeup is needed, since each of them looks at the queue before it
returns.

The state can be seen in debugfs: for as long as A takes, pagefault_info
shows a queued fault and a worker whose cache is invalid. In the second
case parallel_pagefault_count does not go up, no matter how many workers
there are.

The problem was found by checking a TLA+ model of the wakeup logic with
the TLC model checker. It was reproduced without a GPU by running
xe_pagefault.c on the workqueues of a User Mode Linux kernel, with the
functions which service a fault replaced by a sleep. With fault A held
for three seconds, C is not serviced during that time while worker 1 is
asleep. With this change C is serviced right away. It has not been tested
on hardware.

The model, the test, this change and this message were written with the
help of an AI coding assistant (Claude Code, Anthropic).

Fixes: 6c1004142270 ("drm/xe: Use a single page-fault queue with multiple workers")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
 drivers/gpu/drm/xe/xe_device_types.h    |  2 --
 drivers/gpu/drm/xe/xe_pagefault.c       | 53 +++++++++++++++++++++------------
 drivers/gpu/drm/xe/xe_pagefault_types.h |  7 +++++
 3 files changed, 41 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 8c82dfc893a3..79a03f968a1f 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -336,8 +336,6 @@ struct xe_device {
 		struct xarray asid_to_vm;
 		/** @usm.next_asid: next ASID, used to cyclical alloc asids */
 		u32 next_asid;
-		/** @usm.current_pf_work: current page fault work item */
-		u32 current_pf_work;
 		/** @usm.lock: protects UM state */
 		struct rw_semaphore lock;
 		/** @usm.pagefault_wq: page fault work queue, unbound, high priority */
diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index 162903db99cd..cb82fbc1633d 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -505,6 +505,29 @@ static bool xe_pagefault_queue_empty(struct xe_pagefault_queue *pf_queue)
 	return pf_queue->head == pf_queue->tail;
 }
 
+/*
+ * Workers share the queue, but a wakeup is addressed to a single worker, and
+ * queueing the work of a worker which is servicing a fault does not run it
+ * until that fault is done. So wake a worker which is asleep. If there is none,
+ * every worker is going to look at the queue again and no wakeup is needed.
+ */
+static void xe_pagefault_wake_worker(struct xe_device *xe)
+{
+	struct xe_pagefault_work *pf_work = xe->usm.pf_workers;
+	int i;
+
+	lockdep_assert_held(&xe->usm.pf_queue.lock);
+
+	for (i = 0; i < xe->info.num_pf_work; ++i, ++pf_work) {
+		if (pf_work->awake)
+			continue;
+
+		pf_work->awake = true;
+		queue_work(xe->usm.pagefault_wq, &pf_work->work);
+		break;
+	}
+}
+
 static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
 				   struct xe_pagefault **pf, int id)
 {
@@ -517,9 +540,13 @@ static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
 
 	guard(spinlock_irq)(&pf_queue->lock);
 
+	pf_work = xe->usm.pf_workers + id;
+
 	for (*pf = NULL; !*pf;) {
-		if (xe_pagefault_queue_empty(pf_queue))
+		if (xe_pagefault_queue_empty(pf_queue)) {
+			pf_work->awake = false;
 			return false;
+		}
 
 		lpf = xe_pagefault_queue_tail_fault(pf_queue);
 		xe_pagefault_queue_advance(pf_queue);
@@ -540,7 +567,6 @@ static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
 	 * false, the mismatched fault is requeued after the initial fault is
 	 * acknowledged.
 	 */
-	pf_work = xe->usm.pf_workers + id;
 	if (FIELD_GET(XE_PAGEFAULT_REQUEUE_MASK,
 		      lpf->consumer.fault_type_level))
 		align = SZ_4K;
@@ -578,8 +604,11 @@ static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
 			continue;
 		}
 
-		if (!xe_pagefault_try_chain(pf_queue, lpf))
+		if (!xe_pagefault_try_chain(pf_queue, lpf)) {
+			/* More to do than this worker can service at once */
+			xe_pagefault_wake_worker(xe);
 			break;
+		}
 
 		xe_pagefault_queue_advance(pf_queue);
 	}
@@ -926,23 +955,12 @@ void xe_pagefault_reset(struct xe_device *xe, struct xe_gt *gt)
 	xe_pagefault_queue_reset(xe, gt, &xe->usm.pf_queue);
 }
 
-/*
- * This function can race with multiple page fault producers, but worst case we
- * stick a page fault on the same queue for consumption.
- */
-static int xe_pagefault_work_index(struct xe_device *xe)
-{
-	lockdep_assert_held(&xe->usm.pf_queue.lock);
-
-	return xe->usm.current_pf_work++ % xe->info.num_pf_work;
-}
-
 /**
  * xe_pagefault_handler() - Page fault handler
  * @xe: xe device instance
  * @pf: Page fault
  *
- * Sink the page fault to a queue (i.e., a memory buffer) and queue a worker to
+ * Sink the page fault to a queue (i.e., a memory buffer) and wake a worker to
  * service it. Safe to be called from IRQ or process context. Reclaim safe.
  *
  * Return: 0 on success, errno on failure
@@ -969,10 +987,7 @@ int xe_pagefault_handler(struct xe_device *xe, struct xe_pagefault *pf)
 			xe_pagefault_queue_advance(pf_queue);
 		}
 	} else {
-		int work_index = xe_pagefault_work_index(xe);
-
-		queue_work(xe->usm.pagefault_wq,
-			   &xe->usm.pf_workers[work_index].work);
+		xe_pagefault_wake_worker(xe);
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
index cebc9d8f6c13..c34df7f09c7e 100644
--- a/drivers/gpu/drm/xe/xe_pagefault_types.h
+++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
@@ -289,6 +289,13 @@ struct xe_pagefault_work {
 	struct xe_device *xe;
 	/** @id: Identifier for this work item */
 	int id;
+	/**
+	 * @awake: Worker has been woken and has not found the queue empty since,
+	 * so it is going to look at the queue again.
+	 *
+	 * Protected by the page fault queue lock.
+	 */
+	bool awake;
 	/**
 	 * @cache: Page fault cache for the currently processed fault
 	 *

---
base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
change-id: 20261223-pagefault-wake-ca5215505e2b

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>


