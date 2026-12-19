Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5041F606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paNndhWL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2FD910E2C2;
	Sat, 19 Dec 2026 05:32:53 +0000 (UTC)
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com
 [74.125.231.74])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65A8F10E2C2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:32:47 +0000 (UTC)
Received: by mail-oa2-f10.google.com with SMTP id
 586e51a60fabf-4e177dcdbceso885760fac.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797658366; x=1798263166; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
 b=paNndhWLxjqKY85dYmtuEn6B1jI8uYZSdl7GMQqcCpAIMIaIZtSTuuwIpmo0fIMExk
 g8JNQHmLoIU3Qo1mQ9sPKzsI+1eHFqCbj0JInOUbdwKyTNGAelK6PmDv1zElLDZMY+c3
 6eGyIKfRqqHJ3Gp2iT7w3EQoxDY+Be+aczKswaD8Pqo5+yOeyrs3R/gz2CkCrYdVIU0y
 xjeXVpxoXh6CjivU6jcnjXU0wnP4SyvSEdP62+sj9erV6I0vXATGWUoYbFl3CLq0SR8G
 azvNwCCCm6dwS0C7BO+dxiCi2KMAZOs2XeditYhp8HajnRMMogQMSmJDTFEQ4DtkP5wi
 UWjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797658366; x=1798263166;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wtNggigqPscmBjLAueVC8IbTijUcorYP77blO+vp1jY=;
 b=q1VCPjcHLG7zmp9ZhVIkHz83710yvquYENEmVS0hz9lIK5OLaoKQMAOFUIXMTRTwEd
 sEUSUVW459M4NXGKUNBcRTYjpcuyXJxElhj1qDf6l29ZyLBond+/cwXA3Gj+bj3El9pH
 2yzHRIwWif9rwUFipxCfq4ExAls4gFm1yoTFh4YmaOI6cTCMEkcup2AwbMuzr4U+Dnt7
 VROupKMqbqCwzJO5hsk2iO5c9d+FFPFYDjK1VZBjiazAog/Ehg7E3MOMb/lCi1jRxPuS
 jjOgVwEWF6XAj7/z7lXCAm/3Yn77c2t9oIE+KEsSTVcM1YOpt1nRMQ/KtDvW1v3D/P9e
 Ppxg==
X-Forwarded-Encrypted: i=1;
 AL+hErE+Z0Xs9227BdRYgartyTJsTrl0qiFtsdlt0uT6vcx0sGvQkV6InHSXY+OvfKLohkdWj7g6gDq/XYg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEIVh0BZY11zqUQyb/2BIJ1HvvuH0iqMftLX7bS8fY9FHF7s7Kr
 hbotKFQlee84GuMcL+pg0cKxInRlLJGtMy7yM1IdC6ZkmLNckuXaBxJk
X-Gm-Gg: AZFdTZex3XospwhY1RvcXhEOU274r+N20DKt1IdOv/v9Jvbv/VrlQwKsBEJdoDgf3lq
 UCiFC45Puv09yArK0M0IOujsJwH4naMvaGmSeKErd7m4AYiwaR5qj7BcQLj570lGfZcm7olNtnu
 Cg6PaS2UVbH6T9E+5jzBYLtt4Prih7jYqxVXLC9Muz4TJCLpUq68URjVbTxtIxAJTRXwISg2pZH
 qEHHcpOk31soQ+/1DvCAh3AR+GmsGvE4Ab+K4fgCMvN9X/G9YzaZNg1jn1SDIIosbiGr37dFuZ3
 mmONv2eAnlXZbA6cUM+mz3421jJeZaqydkGd+h+v2e+zLOhxEna+X6/iqT399ASpNbxN2yXWnnX
 jFYoAiBfwlLeLvnVIViKnh+BVlOC07tKCCM06d0BS8FgAU2tOiy4USnbrUgXI26vBg7XCVGf50H
 qeSo81OZKqhhvRkl4Ik8PCptqtYCMOsy+QEJwZHhpvBftjTZRWa1u5MIcjbQDp6G0qqPcUxatJD
 RZ7kXlEkvhlQa2qXPswsCvXKw4j03pLuwz/xDNg2e6O4af9UNgRUdfxAkrV9ixk2SHx0PQo/hJM
 5CkV17BAh7mZoMscuJOJVzzP0BFn/XVZpWgF9GRffAo1k53eknBSK+NCPkC/yJJ2ymw=
X-Received: by 2002:a05:6871:4410:b0:475:e066:7714 with SMTP id
 586e51a60fabf-5121f6e6615mr566762fac.27.1797658366512; 
 Fri, 18 Dec 2026 21:32:46 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 21:32:45 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:32:38 -0600
Subject: [PATCH v2 2/4] drm/imagination: Serialise the job timeout handler
 with hard resets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-2-eb74ddfaa7a7@gmail.com>
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=4038;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=GB2Yg9gRBVUG9vgTijQjn8fo7rUMAGrSeYm1pTZs1vo=;
 b=W6df+Zg3duYJapfx0+pDvPGXNKQmJixTbedR7H8dG/ql+bOLtnNmQD5yPRV4D7xtVmnzhpiej
 prtuMoHhtV4CllIbcMZKhfvgB5uMNS8uPdB2q9jb7i4wb40eOO2uOzR
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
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

The job timeout handler and a hard reset can stop and restart the same
queue at once, and both walk the scheduler's pending_list without a lock.
Take reset_sem for reading in the handler. If a reset ran before it got
the semaphore, the job is lost, so just fail it.

Fixes: eaf01ee5ba28 ("drm/imagination: Implement job submission and scheduling")
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_device.h |  3 +++
 drivers/gpu/drm/imagination/pvr_job.h    |  3 +++
 drivers/gpu/drm/imagination/pvr_queue.c  | 22 ++++++++++++++++++++++
 3 files changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
index d51c57cf9332..86de00658cda 100644
--- a/drivers/gpu/drm/imagination/pvr_device.h
+++ b/drivers/gpu/drm/imagination/pvr_device.h
@@ -325,6 +325,9 @@ struct pvr_device {
 	 */
 	struct rw_semaphore reset_sem;
 
+	/** @reset_count: Number of hard resets. Only changes with all queues stopped. */
+	unsigned int reset_count;
+
 	/** @sched_wq: Workqueue for schedulers. */
 	struct workqueue_struct *sched_wq;
 
diff --git a/drivers/gpu/drm/imagination/pvr_job.h b/drivers/gpu/drm/imagination/pvr_job.h
index 3f237d4f47d9..9d7e00eddf84 100644
--- a/drivers/gpu/drm/imagination/pvr_job.h
+++ b/drivers/gpu/drm/imagination/pvr_job.h
@@ -35,6 +35,9 @@ struct pvr_job {
 	/** @ref_count: Refcount for job. */
 	struct kref ref_count;
 
+	/** @reset_count: Value of &pvr_device.reset_count when the FW got the job. */
+	unsigned int reset_count;
+
 	/** @release_work: Work item releasing the job. */
 	struct work_struct release_work;
 
diff --git a/drivers/gpu/drm/imagination/pvr_queue.c b/drivers/gpu/drm/imagination/pvr_queue.c
index 15eb42326fd5..6cf8081e2a1b 100644
--- a/drivers/gpu/drm/imagination/pvr_queue.c
+++ b/drivers/gpu/drm/imagination/pvr_queue.c
@@ -674,6 +674,7 @@ static void pvr_queue_submit_job_to_cccb(struct pvr_job *job)
 	 */
 	atomic_inc(&queue->in_flight_job_count);
 	pvr_queue_update_active_state(queue);
+	job->reset_count = job->pvr_dev->reset_count;
 
 	xa_for_each(&job->base.dependencies, index, fence) {
 		jfence = to_pvr_queue_job_fence(fence);
@@ -866,6 +867,7 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 {
 	struct drm_gpu_scheduler *sched = s_job->sched;
 	struct pvr_queue *queue = container_of(sched, struct pvr_queue, scheduler);
+	struct pvr_job *bad_job = container_of(s_job, struct pvr_job, base);
 	struct pvr_device *pvr_dev = queue->ctx->pvr_dev;
 	struct pvr_job *job;
 	u32 job_count = 0;
@@ -875,6 +877,22 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 
 	dev_err(sched->dev, "Job timeout\n");
 
+	/* Keep a hard reset from stopping or starting the queue meanwhile. */
+	down_read(&pvr_dev->reset_sem);
+
+	if (bad_job->reset_count != pvr_dev->reset_count) {
+		/*
+		 * The job is lost, but the reset didn't see it: the scheduler
+		 * had already taken it off pending_list.
+		 */
+		atomic_set(&queue->ctx->faulty, 1);
+		dma_fence_set_error(bad_job->done_fence, -ECANCELED);
+		dma_fence_signal(bad_job->done_fence);
+		up_read(&pvr_dev->reset_sem);
+
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	/* Before we stop the scheduler, make sure the queue is out of any list, so
 	 * any call to pvr_queue_update_active_state_locked() that might happen
 	 * until the scheduler is really stopped doesn't end up re-inserting the
@@ -913,6 +931,8 @@ pvr_queue_timedout_job(struct drm_sched_job *s_job)
 
 	drm_sched_start(sched, 0);
 
+	up_read(&pvr_dev->reset_sem);
+
 	return DRM_GPU_SCHED_STAT_RESET;
 }
 
@@ -1410,6 +1430,8 @@ void pvr_queue_device_pre_reset(struct pvr_device *pvr_dev)
 	list_for_each_entry(queue, &pvr_dev->queues.active, node)
 		pvr_queue_stop(queue, NULL);
 	mutex_unlock(&pvr_dev->queues.lock);
+
+	pvr_dev->reset_count++;
 }
 
 void pvr_queue_device_post_reset(struct pvr_device *pvr_dev)

-- 
2.56.1

