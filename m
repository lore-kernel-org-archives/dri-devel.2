Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC42606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=WC9w2DCY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 576AF10F39C;
	Tue, 29 Dec 2026 22:02:00 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E38B610F39C
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=9hGgRN0ZPM08ZXibfl6w62zRQ6yKiBkxpvG47kyFDyY=; t=1798581713; x=2113941713; 
 b=WC9w2DCYayYGPF8fxwisyUSL4b3SEERzh+hh/UNh4EM65Uz8NBJ/uuYO9ZdeQ4h8qidv4KLojtk
 T99qY9esKjR32hj2rGlGaLTCaciD4ga0JqmI5R0M3o0Sypp0VYNsUH+bDyww/qqmJv7+4KgegBagy
 yMoohzbbBiT6kgHMn7ZMnTQJuOWZWMqWyIJRjQMtyqykib71u+iq9O/Yb0NVPZxvMA6yWGG9SgPD3
 C0ePVe/ZAUC2v2wfy6guTQBxgxjQks1QwHJHMx6EQH6Zp56vlqnxmiw2D6ovBZUdTBn9axyqIY4ll
 Z2A4OcUP0Mpx2HwEuMR19cRb1P34A5zUm6rw==;
Received: from [179.105.94.163] (helo=prince)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xifGS-0000000BAKT-0AQ0;
 Tue, 29 Dec 2026 23:01:52 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Iago Toral <itoral@igalia.com>,
	Melissa Wen <mwen@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH v2] drm/v3d: Throttle clients with too many pending jobs per
 queue
Date: Tue, 29 Dec 2026 18:59:34 -0300
Message-ID: <20261229220142.953011-1-mcanal@igalia.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
256 pending jobs on a queue, the queue is marked throttled and its
submissions wait until the pending jobs drain to 128. Resuming at half the
limit, rather than as soon as one job finishes, makes a throttled client
sleep once per 128 jobs instead of before every submission, and keeps work
queued on the GPU when it resumes.

The limit of 256 is mostly arbitrary, but it was chosen from the pending
job counts seen in several applications. Most applications never reach it
and aren't affected by this change.

Fixes: 226666556a9b ("drm/v3d: Use drm_timeout_rel_to_jiffies()")
Signed-off-by: Maíra Canal <mcanal@igalia.com>

---

v1 -> v2: https://lore.kernel.org/dri-devel/20261217004553.3028638-1-mcanal@igalia.com/T/

- Addressed waiter starvation in v3d_submit_add_job() by introducing the
  flag `throttled`. Waiters resume on the flag, not on the count, as the
  first one to resume pushes the count above 128 again, so rechecking it
  would leave the others asleep (Sashiko).
- Dropped Iago's R-b due to the addition of the `throttled` variable.
---
 drivers/gpu/drm/v3d/v3d_drv.h    | 20 ++++++++++++++++++++
 drivers/gpu/drm/v3d/v3d_sched.c  |  1 +
 drivers/gpu/drm/v3d/v3d_submit.c | 29 ++++++++++++++++++++++++++++-
 3 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/v3d/v3d_drv.h b/drivers/gpu/drm/v3d/v3d_drv.h
index 522b43caef72..f7ff4a9fd1d4 100644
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
 
@@ -59,6 +68,17 @@ struct v3d_stats {
 	seqcount_t lock;
 
 	atomic_t reset_counter;
+
+	/*
+	 * Jobs created on this queue that haven't been freed yet. For a per-fd
+	 * instance, once this reaches V3D_MAX_PENDING_JOBS, @throttled is set
+	 * and submissions wait on @pending_wq until the number of pending jobs
+	 * drops to V3D_RESUME_PENDING_JOBS. @throttled is protected by
+	 * @pending_wq.lock.
+	 */
+	bool throttled;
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
index 101bd2880fcb..26c2ba74309f 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -130,6 +130,7 @@ static void
 v3d_job_free(struct kref *ref)
 {
 	struct v3d_job *job = container_of(ref, struct v3d_job, refcount);
+	struct v3d_stats *stats = job->client_stats;
 	int i;
 
 	if (job->bo) {
@@ -144,6 +145,16 @@ v3d_job_free(struct kref *ref)
 	if (job->perfmon)
 		v3d_perfmon_put(job->perfmon);
 
+	/*
+	 * Release throttled submissions once the pending jobs have drained to
+	 * V3D_RESUME_PENDING_JOBS.
+	 */
+	if (atomic_dec_return(&stats->pending_jobs) == V3D_RESUME_PENDING_JOBS) {
+		guard(spinlock)(&stats->pending_wq.lock);
+		stats->throttled = false;
+		wake_up_all_locked(&stats->pending_wq);
+	}
+
 	v3d_stats_put(job->client_stats);
 	v3d_stats_put(job->global_stats);
 
@@ -260,12 +271,27 @@ v3d_submit_add_job(struct v3d_submit *submit, enum v3d_queue queue)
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
+	 * queue, wait until it is drained to V3D_RESUME_PENDING_JOBS.
+	 */
+	stats = v3d_priv->stats[queue];
+	scoped_guard(spinlock, &stats->pending_wq.lock) {
+		if (atomic_read(&stats->pending_jobs) >= V3D_MAX_PENDING_JOBS)
+			stats->throttled = true;
+		ret = wait_event_interruptible_locked(stats->pending_wq,
+						      !stats->throttled);
+		if (ret)
+			return ERR_PTR(ret);
+	}
+
 	job = kzalloc(v3d_job_types[queue].size, GFP_KERNEL);
 	if (!job)
 		return ERR_PTR(-ENOMEM);
@@ -291,8 +317,9 @@ v3d_submit_add_job(struct v3d_submit *submit, enum v3d_queue queue)
 
 	kref_init(&job->refcount);
 
-	job->client_stats = v3d_stats_get(v3d_priv->stats[queue]);
+	job->client_stats = v3d_stats_get(stats);
 	job->global_stats = v3d_stats_get(v3d->queue[queue].stats);
+	atomic_inc(&job->client_stats->pending_jobs);
 
 	submit->jobs[submit->job_count++] = job;
 
-- 
2.56.1

