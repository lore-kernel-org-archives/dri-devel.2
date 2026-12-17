Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E741606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=d7BKukjZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7733D10E2F5;
	Thu, 17 Dec 2026 00:46:14 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31EA210E889
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=lh9ft2VdLftHab9p16VSxzmMEVW4MA8z5xyYZ1BpUrQ=; t=1797468368; x=2112828368; 
 b=d7BKukjZGmFJDp7m/z6/4nN6+5qE7H38JyPHTNIGe5W614Mwbg1z9tXaQmSzGlg40wkdvvTTEB6
 kjKWgbcigINU49H7ACVpVclmZA/4BWmm/uWvMLZynC1hyu5ALATqospzgLUG4F2GWIkfrj26j+0E3
 Ba8ufj7Iq3AJNfgNfldvzM2nZ0OvNqivvOUEfJWL2IP65iGSQNlgN4PldqMqA0qGVe3lfkyBHsSmL
 5Z8d/lvg3UCAJpEO5X/73k9sKTegTvMnm20NrghGhTxUmnJE7J0dEHw9+qECQv248BFiRGbpCCyl+
 UalY0AoAAkukBExPIvu1NInP+gwIdebNIJpg==;
Received: from [179.105.94.163] (helo=prince)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xdzdF-000000075iv-4BLj;
 Thu, 17 Dec 2026 01:46:06 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Iago Toral <itoral@igalia.com>,
	Melissa Wen <mwen@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH] drm/v3d: Throttle clients with too many pending jobs per queue
Date: Wed, 16 Dec 2026 21:43:54 -0300
Message-ID: <20261217004553.3028638-1-mcanal@igalia.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v3d doesn't limit how many jobs a client can have pending. A client that
never waits for the GPU, such as one rendering offscreen, can queue jobs
much faster than the GPU runs them. Each pending job keeps its BOs busy,
so the client keeps allocating new ones until the GPU address space,
which every client shares, runs out. On Raspberry Pi 5, GFXBench GL Aztec
Ruins High Offscreen queues more than 6,000 jobs, and its BO allocations
fail with -ENOSPC, which crashes the application and the compositor.

Until commit 226666556a9b ("drm/v3d: Use drm_timeout_rel_to_jiffies()"),
this was hidden: a zero-timeout DRM_IOCTL_V3D_WAIT_BO slept for a jiffy,
and Mesa's BO cache polls busy BOs that way, so such a client slept 4 ms
(at HZ=250) per poll. A zero timeout no longer sleeps, which exposes the
issue.

This commit throttles submissions per fd and per queue. Once a client has
256 pending jobs on a queue, further submissions wait until its pending
jobs drain to 128. Resuming at half the limit, rather than as soon as one
job finishes, makes a throttled client sleep once per 128 jobs instead of
before every submission, and keeps work queued on the GPU when it
resumes.

The limit of 256 is mostly arbitrary, but it was chosen from the pending
job counts seen in several applications. Most applications never reach it
and aren't affected by this change.

Fixes: 226666556a9b ("drm/v3d: Use drm_timeout_rel_to_jiffies()")
Signed-off-by: Maíra Canal <mcanal@igalia.com>
---
 drivers/gpu/drm/v3d/v3d_drv.h    | 18 ++++++++++++++++++
 drivers/gpu/drm/v3d/v3d_sched.c  |  1 +
 drivers/gpu/drm/v3d/v3d_submit.c | 24 +++++++++++++++++++++++-
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/v3d/v3d_drv.h b/drivers/gpu/drm/v3d/v3d_drv.h
index 522b43caef72..5f11268d0c35 100644
--- a/drivers/gpu/drm/v3d/v3d_drv.h
+++ b/drivers/gpu/drm/v3d/v3d_drv.h
@@ -5,6 +5,7 @@
 #include <linux/mutex.h>
 #include <linux/pm_runtime.h>
 #include <linux/spinlock_types.h>
+#include <linux/wait.h>
 #include <linux/workqueue.h>
 
 #include <drm/drm_device.h>
@@ -39,6 +40,14 @@ static inline char *v3d_queue_to_string(enum v3d_queue queue)
 	return "UNKNOWN";
 }
 
+/*
+ * Limits on the unfinished jobs a DRM fd can have on one queue. A client
+ * that reaches V3D_MAX_PENDING_JOBS waits until its jobs drain to
+ * V3D_RESUME_PENDING_JOBS.
+ */
+#define V3D_MAX_PENDING_JOBS    256
+#define V3D_RESUME_PENDING_JOBS (V3D_MAX_PENDING_JOBS / 2)
+
 struct v3d_stats {
 	struct kref refcount;
 
@@ -59,6 +68,15 @@ struct v3d_stats {
 	seqcount_t lock;
 
 	atomic_t reset_counter;
+
+	/*
+	 * Jobs created on this queue that haven't been freed yet. For a per-fd
+	 * instance, once this reaches V3D_MAX_PENDING_JOBS, submissions wait
+	 * on @pending_wq until the number of pending jobs drops to
+	 * V3D_RESUME_PENDING_JOBS.
+	 */
+	atomic_t pending_jobs;
+	wait_queue_head_t pending_wq;
 };
 
 struct v3d_queue_state {
diff --git a/drivers/gpu/drm/v3d/v3d_sched.c b/drivers/gpu/drm/v3d/v3d_sched.c
index f915052c63d8..6498583aaae3 100644
--- a/drivers/gpu/drm/v3d/v3d_sched.c
+++ b/drivers/gpu/drm/v3d/v3d_sched.c
@@ -82,6 +82,7 @@ struct v3d_stats *v3d_stats_alloc(void)
 
 	kref_init(&stats->refcount);
 	seqcount_init(&stats->lock);
+	init_waitqueue_head(&stats->pending_wq);
 
 	return stats;
 }
diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
index 101bd2880fcb..43d769f07420 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -144,6 +144,13 @@ v3d_job_free(struct kref *ref)
 	if (job->perfmon)
 		v3d_perfmon_put(job->perfmon);
 
+	/*
+	 * Wake up throttled submissions only if the number of pending jobs
+	 * has drained to V3D_RESUME_PENDING_JOBS.
+	 */
+	if (atomic_dec_return(&job->client_stats->pending_jobs) == V3D_RESUME_PENDING_JOBS)
+		wake_up(&job->client_stats->pending_wq);
+
 	v3d_stats_put(job->client_stats);
 	v3d_stats_put(job->global_stats);
 
@@ -260,12 +267,26 @@ v3d_submit_add_job(struct v3d_submit *submit, enum v3d_queue queue)
 {
 	struct v3d_file_priv *v3d_priv = submit->file_priv->driver_priv;
 	struct v3d_dev *v3d = submit->v3d;
+	struct v3d_stats *stats;
 	struct v3d_job *job;
 	int ret;
 
 	if (queue >= V3D_MAX_QUEUES)
 		return ERR_PTR(-EINVAL);
 
+	/*
+	 * Once the client has V3D_MAX_PENDING_JOBS unfinished jobs on this
+	 * queue, wait until they drain to V3D_RESUME_PENDING_JOBS.
+	 */
+	stats = v3d_priv->stats[queue];
+	if (atomic_read(&stats->pending_jobs) >= V3D_MAX_PENDING_JOBS) {
+		ret = wait_event_interruptible(stats->pending_wq,
+					       atomic_read(&stats->pending_jobs) <=
+					       V3D_RESUME_PENDING_JOBS);
+		if (ret)
+			return ERR_PTR(ret);
+	}
+
 	job = kzalloc(v3d_job_types[queue].size, GFP_KERNEL);
 	if (!job)
 		return ERR_PTR(-ENOMEM);
@@ -291,8 +312,9 @@ v3d_submit_add_job(struct v3d_submit *submit, enum v3d_queue queue)
 
 	kref_init(&job->refcount);
 
-	job->client_stats = v3d_stats_get(v3d_priv->stats[queue]);
+	job->client_stats = v3d_stats_get(stats);
 	job->global_stats = v3d_stats_get(v3d->queue[queue].stats);
+	atomic_inc(&job->client_stats->pending_jobs);
 
 	submit->jobs[submit->job_count++] = job;
 
-- 
2.56.1

