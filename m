Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F388606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=gORKkgsr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD9DF112A58;
	Wed, 16 Dec 2026 15:52:57 +0000 (UTC)
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com
 [165.173.180.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABD48112A5A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:52:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797436349; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=Ew+WEX4u8sgbGcc/ZZdu9FAFGy1VANQ9i69zLI5JKivDkNyXSPEIkqFY0umP8NyVo1pXoCz88Y1OhvC+gYwyBLmGPS1p3N2AWWqxG4N/MPADayRchLzV/VrZ79svVmprMYnlR6nK8r7i0Rs2Se70cUZAnv7+IagsLMwnJhG2NOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797436349;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=RXM3S9mMWpjPRpy7ogc58U5lzFd3tOUSN870OPU9S94=; 
 b=Ws8w2dJcg822q+rVtptlBBzAV3uyBr+mLbJJANUNF41xKAuAghzsfBvYMH2ofAH/LXJ9Gi2NI6Xl9GAQw/sLwy5amG/6oBS2Vp3wV30FnSN0/N9NWnTofLi4JrQN1ctOhh4icMUNx4y+TiwxeIGGd1pzhe8Hn2ngTUHGLouKnmA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=gORKkgsr05ctj6VBsbHdw9YT5wEXC9M9lrRkZeOeUz1YtSh57ZPWChF0bUBTnZ8TBbcmhInh0VXs/LCd7DKiseIHu1Nd/Kg/udbYHfMQ1B5PRrKQks0BogS3K9B46P0n4rnnxqY8vSMJjcUyUPZOLqjOIJycoo68IgKeNOF2GNU=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=RXM3S9mMWpjPRpy7ogc58U5lzFd3tOUSN870OPU9S94=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797436348473745.8537368871908;
 Wed, 16 Dec 2026 07:52:28 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Date: Wed, 16 Dec 2026 16:51:56 +0100
Subject: [PATCH v2 1/2] drm/sched: Prevent wqueue from restarting during
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-drm-sched-fini-race-v2-1-ca8319d70f99@collabora.com>
References: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
In-Reply-To: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 kernel@collabora.com, intel-xe@lists.freedesktop.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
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

drm_sched_wqueue_stop attempts to use WRITE_ONCE/READ_ONCE to
communicate the scheduler's paused state. Even if WRITE_ONCE and
READ_ONCE were safe to use in this way on SMP systems, which they're
not, a single atomic register does not a mutual exclusion primitive
make.

The effect of this is that work_run_job and work_free_job could re-queue
each other. More pressingly, work_tdr could restart the wqueue entirely,
as it might trigger a drm scheduler reset. This means that during
drm_sched_fini, a late running timeout job could re-start the work
queue, queue jobs, and cause a null pointer dereference on sched_rq in
the work function.

To fix this, use SRCU as a handy way to define a critical section during
wqueue_start which teardown can synchronise with. pause_submit is
replaced with a "running" atomic, which can emulate both the old (but
busted on SMP systems) unbalanced starts/stops behaviour, and serve as a
teardown flag during drm_sched_fini.

To initialise the SRCU, the drm_sched_init function is lightly
refactored. Doing a debug print during -ENOMEM is generally agreed to be
not very useful as the print itself will also be unable to allocate, so
it's removed altogether.

As a race-free way to ensure works don't get re-queued during
stopping/starting even outside the teardown case, the work items are
disabled instead of cancelled.

Fixes: a6149f039369 ("drm/sched: Convert drm scheduler to use a work queue rather than kthread")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
---
 drivers/gpu/drm/scheduler/sched_main.c | 58 +++++++++++++++++++++++-----------
 include/drm/gpu_scheduler.h            |  6 ++--
 2 files changed, 44 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 1a40a3549d7a..60bdc687dccf 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -69,6 +69,7 @@
 #include <linux/export.h>
 #include <linux/wait.h>
 #include <linux/sched.h>
+#include <linux/srcu.h>
 #include <linux/completion.h>
 #include <linux/dma-resv.h>
 #include <uapi/linux/sched/types.h>
@@ -138,8 +139,7 @@ bool drm_sched_can_queue(struct drm_gpu_scheduler *sched,
  */
 static void drm_sched_run_job_queue(struct drm_gpu_scheduler *sched)
 {
-	if (!drm_sched_is_stopped(sched))
-		queue_work(sched->submit_wq, &sched->work_run_job);
+	queue_work(sched->submit_wq, &sched->work_run_job);
 }
 
 /**
@@ -148,8 +148,7 @@ static void drm_sched_run_job_queue(struct drm_gpu_scheduler *sched)
  */
 static void drm_sched_run_free_queue(struct drm_gpu_scheduler *sched)
 {
-	if (!drm_sched_is_stopped(sched))
-		queue_work(sched->submit_wq, &sched->work_free_job);
+	queue_work(sched->submit_wq, &sched->work_free_job);
 }
 
 /**
@@ -1110,7 +1109,7 @@ static struct workqueue_struct *drm_sched_alloc_wq(const char *name)
  */
 int drm_sched_init(struct drm_gpu_scheduler *sched, const struct drm_sched_init_args *args)
 {
-	int i;
+	int i, ret;
 
 	sched->ops = args->ops;
 	sched->credit_limit = args->credit_limit;
@@ -1151,26 +1150,34 @@ int drm_sched_init(struct drm_gpu_scheduler *sched, const struct drm_sched_init_
 	sched->num_rqs = drm_sched_policy != DRM_SCHED_POLICY_FAIR ?
 			 args->num_rqs : 1;
 	sched->sched_rq = kzalloc_objs(*sched->sched_rq, args->num_rqs);
-	if (!sched->sched_rq)
+	if (!sched->sched_rq) {
+		ret = -ENOMEM;
 		goto Out_check_own;
+	}
 
 	for (i = DRM_SCHED_PRIORITY_KERNEL; i < sched->num_rqs; i++) {
 		sched->sched_rq[i] = kzalloc_obj(*sched->sched_rq[i]);
-		if (!sched->sched_rq[i])
+		if (!sched->sched_rq[i]) {
+			ret = -ENOMEM;
 			goto Out_unroll;
+		}
 		drm_sched_rq_init(sched, sched->sched_rq[i]);
 	}
 
+	ret = init_srcu_struct(&sched->srcu);
+	if (ret)
+		goto Out_unroll;
+
 	init_waitqueue_head(&sched->job_scheduled);
 	INIT_LIST_HEAD(&sched->pending_list);
 	spin_lock_init(&sched->job_list_lock);
 	atomic_set(&sched->credit_count, 0);
+	atomic_set(&sched->running, 1);
 	INIT_DELAYED_WORK(&sched->work_tdr, drm_sched_job_timedout);
 	INIT_WORK(&sched->work_run_job, drm_sched_run_job_work);
 	INIT_WORK(&sched->work_free_job, drm_sched_free_job_work);
 	atomic_set(&sched->_score, 0);
 	atomic64_set(&sched->job_id_count, 0);
-	sched->pause_submit = false;
 	ewma_drm_sched_avgtime_init(&sched->avg_job_us);
 
 	sched->ready = true;
@@ -1184,8 +1191,8 @@ int drm_sched_init(struct drm_gpu_scheduler *sched, const struct drm_sched_init_
 Out_check_own:
 	if (sched->own_submit_wq)
 		destroy_workqueue(sched->submit_wq);
-	dev_err(sched->dev, "%s: Failed to setup GPU scheduler--out of memory\n", __func__);
-	return -ENOMEM;
+
+	return ret;
 }
 EXPORT_SYMBOL(drm_sched_init);
 
@@ -1223,13 +1230,17 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
 {
 	int i;
 
+	atomic_set(&sched->running, -1);
+	/* Wait for all concurrent starts that haven't seen the teardown flag */
+	synchronize_srcu(&sched->srcu);
+
 	drm_sched_wqueue_stop(sched);
 
 	/* Wakeup everyone stuck in drm_sched_entity_flush for this scheduler */
 	wake_up_all(&sched->job_scheduled);
 
 	/* Confirm no work left behind accessing device structures */
-	cancel_delayed_work_sync(&sched->work_tdr);
+	disable_delayed_work_sync(&sched->work_tdr);
 
 	/* Avoid memory leaks if supported by the driver. */
 	if (sched->ops->cancel_job)
@@ -1244,6 +1255,8 @@ void drm_sched_fini(struct drm_gpu_scheduler *sched)
 	kfree(sched->sched_rq);
 	sched->sched_rq = NULL;
 
+	cleanup_srcu_struct(&sched->srcu);
+
 	if (!list_empty(&sched->pending_list))
 		dev_warn(sched->dev, "Tearing down scheduler while jobs are pending!\n");
 }
@@ -1314,9 +1327,14 @@ EXPORT_SYMBOL(drm_sched_wqueue_ready);
  */
 void drm_sched_wqueue_stop(struct drm_gpu_scheduler *sched)
 {
-	WRITE_ONCE(sched->pause_submit, true);
-	cancel_work_sync(&sched->work_run_job);
-	cancel_work_sync(&sched->work_free_job);
+	int ret;
+
+	ret = atomic_cmpxchg(&sched->running, 1, 0);
+	if (!ret)
+		return;
+
+	disable_work_sync(&sched->work_run_job);
+	disable_work_sync(&sched->work_free_job);
 }
 EXPORT_SYMBOL(drm_sched_wqueue_stop);
 
@@ -1331,9 +1349,13 @@ EXPORT_SYMBOL(drm_sched_wqueue_stop);
  */
 void drm_sched_wqueue_start(struct drm_gpu_scheduler *sched)
 {
-	WRITE_ONCE(sched->pause_submit, false);
-	queue_work(sched->submit_wq, &sched->work_run_job);
-	queue_work(sched->submit_wq, &sched->work_free_job);
+	guard(srcu)(&sched->srcu);
+
+	if (atomic_cmpxchg(&sched->running, 0, 1))
+		return;
+
+	enable_and_queue_work(sched->submit_wq, &sched->work_run_job);
+	enable_and_queue_work(sched->submit_wq, &sched->work_free_job);
 }
 EXPORT_SYMBOL(drm_sched_wqueue_start);
 
@@ -1345,7 +1367,7 @@ EXPORT_SYMBOL(drm_sched_wqueue_start);
  */
 bool drm_sched_is_stopped(struct drm_gpu_scheduler *sched)
 {
-	return READ_ONCE(sched->pause_submit);
+	return !atomic_read(&sched->running);
 }
 EXPORT_SYMBOL(drm_sched_is_stopped);
 
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index 3b0978fa8cf0..4a20fd571551 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -593,10 +593,11 @@ struct drm_sched_backend_ops {
  *              guilty and it will no longer be considered for scheduling.
  * @score: score to help loadbalancer pick a idle sched
  * @_score: score used when the driver doesn't provide one
+ * @running: 1 if scheduler is running, 0 if paused, negative if tearing down
  * @ready: marks if the underlying HW is ready to work
  * @free_guilty: A hit to time out handler to free the guilty job.
- * @pause_submit: pause queuing of @work_run_job on @submit_wq
  * @own_submit_wq: scheduler owns allocation of @submit_wq
+ * @srcu: SRCU for guaranteeing exclusion between teardown and wqueue_start
  * @dev: system &struct device
  *
  * One scheduler is implemented for each hardware ring.
@@ -623,10 +624,11 @@ struct drm_gpu_scheduler {
 	int				hang_limit;
 	atomic_t                        *score;
 	atomic_t                        _score;
+	atomic_t			running;
 	bool				ready;
 	bool				free_guilty;
-	bool				pause_submit;
 	bool				own_submit_wq;
+	struct srcu_struct		srcu;
 	struct device			*dev;
 };
 

-- 
2.56.1

