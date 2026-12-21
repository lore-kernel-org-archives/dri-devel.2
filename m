Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30305606A684
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy80e2IP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D8F910F633;
	Mon, 21 Dec 2026 13:37:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CCFD10F631;
 Mon, 21 Dec 2026 13:37:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2829A60AB0;
 Mon, 21 Dec 2026 13:37:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797860252;
 b=QTRflkjs7zOWW9Ff3z6WWsdOiiAl9kqDzH5Bll7r5YJfVaP95C3n1UcrMMBFLmK3zty/
 bmSKH7X4mpD2jMX1n0fVdA2hsPTmt/34M5ouho28iOVoGqfjWu/KtWORPfJ2xPck9GJTu
 cHupzq0A9ZdFRxZb6T4a7nLCbXGWUZAKchMo/c0mEYEJ5DwMXFh7LE82MzCYQo8Ol+U7L
 0sYIecCpxsMmtKe4I4K1mAAzxvdyxiITJn7G/Wbdd5e50HTeM32IBgFUXr70Wsin62jJm
 AqZrGSgvx9tWnSLckwCZPbzkxLbrkLi0mGqsXfGJa9gBrTh3s2zGDmxrz7Pn+/4XfpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797860252;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=d96WzEgk3UxCX6YxmYi4ghrxKS8lbb3SG+5TK5VhAxg=;
 b=q5rc1a6AoCGxg1Z6onZcCItzpCCDKbZgnrmiexhNlCdLCVA0w8mhyuA5T23Wgxh3sEjO
 DEYi1mwb7f4zV6Q/a2rTjOAN3ZTb+l8abw80EZJa/J2VcTokZjTF3KYgg1tGTKkCUE2Bb
 nyHB2MUTRSS/brwtfMfbRK2G9xL/k9whYue8ypst11iz816kr8tmUtWhCDeP8GfDJt0Jd
 KrBOMo+AixHi4/IiAFmw0JtBWue9Ga6BSBstihh4nGvtHbYz+HGG8c38lLXx7DjbG7H6u
 WR65iLGdx5Q3GVI+k+iri0y/FuFRHMmRagdA+gnvNnHYgwelWwgBcF2kjjBFelpyI1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2B7271F000DB;
 Mon, 21 Dec 2026 13:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797860252;
 bh=d96WzEgk3UxCX6YxmYi4ghrxKS8lbb3SG+5TK5VhAxg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Jy80e2IPLeMYT/bOh0f5mlv1KL0KkSz0GTtZvO9cZ+T6mIy+M64qxO2+i1gQaO5dr
 09CiCGBjk4qxwJSTW2xPGRtN9H2ZN2HmPRRltqotfS/lIxvMRGpKkLSzAWY5sBKCsZ
 7hofnTeicL8ice3pviADg9s3Fic0pr3fTet8u54ps8imY3Mc7H+uMx4O+7pKhFwZ/e
 TqPIOqxC+uVh9TILgmLXvSxCymtXr6bBpcCTAhb5BNpwHFgROewmTrlsSyfc2WyaRT
 Tkp6rfBSizLhJ3A5ptadiQ48dUqA79UfLYBHE0SnvgMJZtjh5O7ceAszU8l6wksE51
 QIXz/E/aGlB3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AFB74562C7;
 Mon, 21 Dec 2026 13:37:31 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay
 <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 19:07:31 +0530
Subject: [PATCH 2/2] drm/xe: Signal TLB invalidation fences only after the
 GT reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-fix-tlb-inval-reset-order-v1-2-345ba3e9df51@gmail.com>
References: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
In-Reply-To: <20261221-fix-tlb-inval-reset-order-v1-0-345ba3e9df51@gmail.com>
To: intel-xe@lists.freedesktop.org
Cc: Brian Nguyen <brian3.nguyen@intel.com>, linux-kernel@vger.kernel.org, 
 David Airlie <airlied@gmail.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797860249; l=6859;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=31tMsS2dmUrS+O2QdD5i9yb69+3JxtIgTlnn5cjhG5s=;
 b=694KIeTDTynamWIRNUdm1JcGcygLCEzGSvhCj8hHBk+RXYG62qr3I5F88xZ2mdULWpK6D1+gN
 yZMpWm/GqhTDlIFJTu4amjfIrprT5KC08pCuCcEJrwufRVuyixvxRBL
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

A signalled TLB invalidation fence promises that the GPU can no longer
translate the invalidated address range. In gt_reset_worker(), the
driver currently calls xe_uc_stop(), then xe_tlb_inval_reset(), and only
then do_gt_reset(). Nothing before do_gt_reset() halts engine execution
(xe_gt_sanitize() only clears submission_state.enabled,
xe_uc_stop_prepare() stops GSC/SLPC, and xe_uc_stop() stops CT and host
schedulers), so non-hung engines keep running with stale TLB entries
until GDRST completes.

The comment inside xe_tlb_inval_reset() states that it signals pending
fences "under the assumption that we have completed a full GT reset".
Fault-mode and long-running VMs rely solely on that fence: once it
signals, xe_vma_userptr_do_inval() in xe_userptr.c calls
drm_gpusvm_unmap_pages(), the MMU notifier returns, mm can free the
pages, and a still-running GPU engine can write through stale entries
into freed or reused memory.

A second path breaks the same contract: while the CT is STOPPED during
the reset, __guc_ct_send_locked() returns -ECANCELED (and
xe_guc_tlb_inval.c maps -ENODEV from a disabled CT to -ECANCELED), and
xe_tlb_inval_issue() immediately signals the fence and returns 0.

Move xe_tlb_inval_reset() in gt_reset_worker() to right after
do_gt_reset(), and run it unconditionally before checking err so the
error path clears defer_cancel and signals pending fences before
err_out calls xe_uc_start() and wedges the GT. On a failed GDRST or
wedged device (gt_wedge_worker(), mode 2, and -ENOTRECOVERABLE squash),
no TLB invalidation guarantee exists; signalling here avoids blocking
MMU notifiers indefinitely on a wedged device. No split of
xe_tlb_inval_reset() is needed because do_gt_reset() does not restart
the GuC or CT; both seqno_recv advancement and fence signalling still
run before do_gt_restart() restarts uC submission.

Add xe_tlb_inval_defer_cancel(), guarded by ops->initialized() (matching
xe_tlb_inval_reset()) and seqno_lock, and cleared by
xe_tlb_inval_reset(). Call it before xe_uc_stop() in gt_reset_worker().
While set, -ECANCELED leaves the fence armed on pending_fences so the
post-reset xe_tlb_inval_reset() sweep signals it. Scoping deferral to
gt_reset_worker() avoids breaking callers that return -ECANCELED with
no upcoming reset sweep: send_tlb_inval_ggtt() MMIO/VF paths, idle
zero-queue send_tlb_inval_ctx_ppgtt(), -ENODEV remapped during suspend,
and vf_post_migration_shutdown().

This bug was found by reading the code and has not been reproduced on
hardware. The changed objects (xe_gt.o, xe_tlb_inval.o,
xe_guc_tlb_inval.o, xe_gt_sriov_vf.o) were built with W=1,
CONFIG_DRM_XE=m, and CONFIG_DRM_XE_DEBUG=y on x86_64 with no warnings,
and the change has not been run. This patch and message were drafted
with help from an AI coding assistant.

Fixes: fc108a8b759f ("drm/xe: Add TLB invalidation fence")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
 drivers/gpu/drm/xe/xe_gt.c              |  4 ++--
 drivers/gpu/drm/xe/xe_tlb_inval.c       | 23 +++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_tlb_inval.h       |  1 +
 drivers/gpu/drm/xe/xe_tlb_inval_types.h |  6 ++++++
 4 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
index d52a4a330661..a8b7fec5f478 100644
--- a/drivers/gpu/drm/xe/xe_gt.c
+++ b/drivers/gpu/drm/xe/xe_gt.c
@@ -996,11 +996,11 @@ static void gt_reset_worker(struct work_struct *w)
 	xe_uc_stop_prepare(&gt->uc);
 	xe_pagefault_reset(gt_to_xe(gt), gt);
 
+	xe_tlb_inval_defer_cancel(&gt->tlb_inval);
 	xe_uc_stop(&gt->uc);
 
-	xe_tlb_inval_reset(&gt->tlb_inval);
-
 	err = do_gt_reset(gt);
+	xe_tlb_inval_reset(&gt->tlb_inval);
 	if (err)
 		goto err_out;
 
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index 72fc6b4dc92f..96417490d92f 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -209,6 +209,23 @@ int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
 	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
 }
 
+/**
+ * xe_tlb_inval_defer_cancel() - Defer signalling cancelled invalidations
+ * @tlb_inval: TLB invalidation client
+ *
+ * Mark the client so -ECANCELED invalidations stay on @pending_fences until
+ * xe_tlb_inval_reset() runs after the GT reset completes.
+ */
+void xe_tlb_inval_defer_cancel(struct xe_tlb_inval *tlb_inval)
+{
+	if (!tlb_inval->ops->initialized(tlb_inval))
+		return;
+
+	mutex_lock(&tlb_inval->seqno_lock);
+	tlb_inval->defer_cancel = true;
+	mutex_unlock(&tlb_inval->seqno_lock);
+}
+
 /**
  * xe_tlb_inval_reset() - TLB invalidation reset
  * @tlb_inval: TLB invalidation client
@@ -234,6 +251,7 @@ void xe_tlb_inval_reset(struct xe_tlb_inval *tlb_inval)
 	 */
 
 	mutex_lock(&tlb_inval->seqno_lock);
+	tlb_inval->defer_cancel = false;
 	spin_lock_irq(&tlb_inval->pending_lock);
 	cancel_delayed_work(&tlb_inval->fence_tdr);
 	/*
@@ -318,11 +336,12 @@ static void xe_tlb_inval_fence_prep(struct xe_tlb_inval_fence *fence)
 	mutex_lock(&(__tlb_inval)->seqno_lock); 		\
 	xe_tlb_inval_fence_prep((__fence));			\
 	__ret = op((__tlb_inval), (__fence)->seqno, ##args);	\
-	if (__ret < 0)						\
+	if (__ret < 0 && !(__ret == -ECANCELED &&		\
+			   (__tlb_inval)->defer_cancel))	\
 		xe_tlb_inval_fence_signal_unlocked((__fence));	\
 	mutex_unlock(&(__tlb_inval)->seqno_lock);		\
 								\
-	/* Undelivered: fence already signalled, report done */	\
+	/* Undelivered: signalled now or deferred to reset */	\
 	(__ret == -ECANCELED || __ret == -ENOTRECOVERABLE) ? 0 : __ret;	\
 })
 
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
index 665072b4b81d..a4f5cf3f1806 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
@@ -16,6 +16,7 @@ struct xe_vm;
 
 int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
 
+void xe_tlb_inval_defer_cancel(struct xe_tlb_inval *tlb_inval);
 void xe_tlb_inval_reset(struct xe_tlb_inval *tlb_inval);
 int xe_tlb_inval_all(struct xe_tlb_inval *tlb_inval,
 		     struct xe_tlb_inval_fence *fence);
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
index 80d2019fa20b..6e2e1e53ba8c 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
@@ -103,6 +103,12 @@ struct xe_tlb_inval {
 	 * CT lock
 	 */
 	int seqno_recv;
+	/**
+	 * @defer_cancel: defer signalling -ECANCELED fences until
+	 * xe_tlb_inval_reset() runs after the GT reset completes. Protected by
+	 * @seqno_lock.
+	 */
+	bool defer_cancel;
 	/**
 	 * @pending_fences: list of pending fences waiting TLB invaliations,
 	 * protected CT lock

-- 
2.53.0


