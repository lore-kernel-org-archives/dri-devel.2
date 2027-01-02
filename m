Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F74606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T22qcdE7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F370E10ED37;
	Sat,  2 Jan 2027 13:24:08 +0000 (UTC)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B34DA10ED45
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:24:02 +0000 (UTC)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f5a03b2257so55917025ad.2
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 05:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896242; x=1799501042; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dF2Ab2Obw8i/bxELkrw1AMziTq6q7S99XCw22Lzggzc=;
 b=T22qcdE7VG+hJ6iCTFZZMnmJHHSqGr8lLS7uqPKmR+PXsHFTuNOCR/nxX5B2NCrCNJ
 kPGoYLnamMSWsdUXl85wfvheAJ+pWj80CLjO49ezPdbnbSmSGE4Tok7LI4wg+61TRZ/y
 qwccG5WqoP63FIEUUTIFIhkRB0WzQz2NLiMIXv1hqmaYfeJslZ64NkgilabYJTj81lm/
 T/IveKZFCLzfjumyulIPFuexXH3plMQsXqUKrqN9oS4kgZrgbJA2uEfA3iKFInR9J6Uz
 13Y0/w5FSBH2hRNnaEngzCffD/4KKKKRpMW6xcVQ5qgDOVozUPkXAqfiC/r//oMMHMFh
 0Yiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896242; x=1799501042;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dF2Ab2Obw8i/bxELkrw1AMziTq6q7S99XCw22Lzggzc=;
 b=vxs6dk7bVkIaZk8WLkv66nt2lbKe3pYHw+Uza+hV3tHxSHKITJ7eHv7pWVzRituZ92
 ig5cXFUtOH0rvDSmhv/mZK2clOvF/pQGBzLM0RtKk87Igqo4Lb+JLF5/ChzLZbVmgeOU
 DiWNhM04PMTM67pqov31XgyZeMtW2xg7K8jax/poVBdhMdXV1mQXXs4pwcAkRKjdO0eq
 w91qZ/wT6FDYiaALGLSpq3BibkUMB0Z+3WVhVSFkf2xi/0jSHwE0Pa21q5aRUqUgqkrH
 3ewWCcdpIvek4Sv478VKvNAhW0kEQwRAE8av0tvG4PhabuBRsNT1znP6XrMJu6I8llB7
 uDIw==
X-Forwarded-Encrypted: i=1;
 AL+hErFUixHH553sTJHaKCYeEaVRmpasYBmdqXd9PFjgMSuUIKD2jLTMFT+vxZodYVOB/0EJvGpZ2Gi+olI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEeR5zqa2PVtcu0kPbFFGV5bNBQKsCZWaWlDKIBTzBAdnOt/qoE
 1klYxBwixWMaHC5NVPWMwQH2zUHHjA7ZvHbM9AD9KgYQfw+sb0UMr7/9KFvvmQ==
X-Gm-Gg: AZFdTZdItDuUxO3DPXEntxsQNmWxft8eUzFj+7S1v6GqcYLMMlL3HmIQ4uU/6RypGzJ
 6WxMeWiTgs39GzA3zbND3WehcC4mRN5EzlEQPEPFEqFKgYJhCMUUFKCTm8TmN/Dkim5JXLMs4fx
 PQQW0Jlp7ZiFs9Ffhb8qUSAPCK2PsDey8UTYNQzS6++0VSyjDTztJe079olT2HcUKaz4cT8cFQx
 pReFtJ2wiEf5tbTLfhs6Zr6SXmO6zCQeQUrXuNEYBIJZdAbkM3lkPQG3wa+pP3Zm+irVVmHfeB/
 oZC+ZMBAXAUpZuO1hVI4s/18Yu7TlVu67o10eNNItdxFNe8fRafisErUKOnQ2azXIq2dpQ/O42F
 MAA8TPLT2dAYJ2B7y33cYpTnIx3dySCFXJgyzn2nUFlf1OlTJlmpJn4v5BNIbGSMV3XZCtZPiNZ
 efVDcf4lF6CezfYgzQv1EFkq7QoF6oc9Kgfs4782lh2PstSnv1LtMIwuDG3AYxeUxnV7nEVSxNP
 99S8cqEQD4vWYEJ2NmQeT/1OZy4MN5PplKtNkXRDUh2sMwS5YjnpH+qzRQLYzmxMhudx7xbjfsI
 IqrF+TjGAzZ9h48jaTQeXQfXUjD4G4ODF4IzTvW+7YY9wOE=
X-Received: by 2002:a17:90b:58e3:b0:3bc:283f:f619 with SMTP id
 98e67ed59e1d1-3bc283ff795mr19905682a91.19.1798896242151; 
 Sat, 02 Jan 2027 05:24:02 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 05:24:01 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:02 +0900
Subject: [PATCH 4/5] drm/sched: Fix missed flush wakeup when the entity
 changes scheduler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-drm-sched-rq-v1-4-b38c5ba4db6c@gmail.com>
References: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
In-Reply-To: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the entity moves to a different scheduler while
drm_sched_entity_flush() is waiting, flush keeps waiting on a wait queue
that no longer has anything to do with the entity.

The wait queue currently belongs to the scheduler.

- Waiter: reads the scheduler from entity->rq once and sleeps on the wait
  queue of that scheduler. Each time it is woken up, it checks whether the
  entity's queue is empty.
- Waker: wakes up its own wait queue every time it runs a job, no matter
  which entity the job belongs to or whether the queue is empty.

The problem is that the scheduler of an entity can change at runtime. When
a new job is armed after all remaining jobs have finished, entity->rq can
change. From then on the waker is the new scheduler, but the waiter still
sleeps on the wait queue of the old one.
(This was confirmed with a separate KUnit test written to reproduce it.
While one thread waits in flush, another thread submits a new job as soon
as the last job finishes. When this is repeated, flush misses the wakeup
within a few dozen iterations.)

However, all flush needs to know is whether the entity's queue is empty,
which does not depend on the scheduler the entity belongs to. So let the
entity own the wait queue instead of the scheduler.

- Waiter: sleeps on the wait queue of the entity. It does not read
  entity->rq, so it does not have to consider rq changing.
- Waker: wakes up the waiter where the queue is drained, and only when it
  is empty. This is drm_sched_entity_update_head() in drm-sched and
  drm_sched_entity_queue_pop() in amdgpu.

Fixes: df0ca30838ee ("drm/scheduler: move idle entities to scheduler with less load v2")
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c    |  2 ++
 drivers/gpu/drm/scheduler/sched_entity.c   |  7 +++----
 drivers/gpu/drm/scheduler/sched_internal.h |  4 ++++
 drivers/gpu/drm/scheduler/sched_main.c     |  2 --
 include/drm/gpu_scheduler.h                | 13 +++++++++----
 5 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 4c755c0b36ce..e9d291622787 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -478,6 +478,8 @@ drm_sched_entity_queue_pop(struct drm_sched_entity *entity)
 	next_job = list_first_entry_or_null(&entity->job_queue,
 					    typeof(*next_job), queue_link);
 	WRITE_ONCE(entity->job_credits, next_job ? next_job->credits : 0);
+	if (!next_job)
+		wake_up(&entity->flush_wait);
 
 	return sched_job;
 }
diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index fc8c4dd654d9..9468577a3437 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -180,6 +180,7 @@ int drm_sched_entity_init(struct drm_sched_entity *entity,
 			      DRM_SCHED_PRIORITY_KERNEL : priority;
 	entity->rq = sched_list[0]->sched_rq[entity->rq_priority];
 
+	init_waitqueue_head(&entity->flush_wait);
 	init_completion(&entity->entity_idle);
 
 	/* We start in an idle state. */
@@ -386,11 +387,9 @@ EXPORT_SYMBOL(drm_sched_entity_kill);
  */
 long drm_sched_entity_flush(struct drm_sched_entity *entity, long timeout)
 {
-	struct drm_gpu_scheduler *sched;
 	struct task_struct *last_user;
 	long ret = timeout;
 
-	sched = entity->rq->sched;
 	/*
 	 * The client will not queue more jobs during this fini - consume
 	 * existing queued ones, or discard them on SIGKILL.
@@ -398,11 +397,11 @@ long drm_sched_entity_flush(struct drm_sched_entity *entity, long timeout)
 	if (current->flags & PF_EXITING) {
 		if (timeout)
 			ret = wait_event_timeout(
-					sched->job_scheduled,
+					entity->flush_wait,
 					drm_sched_entity_is_idle(entity),
 					timeout);
 	} else {
-		wait_event_killable(sched->job_scheduled,
+		wait_event_killable(entity->flush_wait,
 				    drm_sched_entity_is_idle(entity));
 	}
 
diff --git a/drivers/gpu/drm/scheduler/sched_internal.h b/drivers/gpu/drm/scheduler/sched_internal.h
index 7bd98225cf3b..12c471d60843 100644
--- a/drivers/gpu/drm/scheduler/sched_internal.h
+++ b/drivers/gpu/drm/scheduler/sched_internal.h
@@ -76,6 +76,10 @@ drm_sched_entity_update_head(struct drm_sched_entity *entity,
 
 	/* Pairs with lockless READ_ONCE() in entity selection. */
 	WRITE_ONCE(entity->job_credits, job ? job->credits : 0);
+
+	/* No head means the queue is empty, so wake up the waiting flush. */
+	if (!job)
+		wake_up(&entity->flush_wait);
 }
 
 static inline void
diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 93e90566ab03..4c823a25866d 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1049,7 +1049,6 @@ static void drm_sched_run_job_work(struct work_struct *w)
 				   PTR_ERR(fence) : 0);
 	}
 
-	wake_up(&sched->job_scheduled);
 	drm_sched_run_job_queue(sched);
 }
 
@@ -1124,7 +1123,6 @@ int drm_sched_init(struct drm_gpu_scheduler *sched, const struct drm_sched_init_
 		drm_sched_rq_init(sched, sched->sched_rq[i]);
 	}
 
-	init_waitqueue_head(&sched->job_scheduled);
 	INIT_LIST_HEAD(&sched->pending_list);
 	spin_lock_init(&sched->job_list_lock);
 	atomic_set(&sched->credit_count, 0);
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index ef16cf6042c9..ce9cc5de91fd 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -260,6 +260,15 @@ struct drm_sched_entity {
 	 */
 	struct completion		entity_idle;
 
+	/**
+	 * @flush_wait:
+	 *
+	 * Wait queue on which drm_sched_entity_flush() waits for @job_queue
+	 * to become empty. Woken up with @lock held by whoever empties the
+	 * queue.
+	 */
+	wait_queue_head_t		flush_wait;
+
 	/**
 	 * @oldest_job_waiting:
 	 *
@@ -596,9 +605,6 @@ struct drm_sched_backend_ops {
  *                priority, but could be less.
  * @num_rqs: Equal to @num_user_rqs for FIFO and RR and 1 for the FAIR policy.
  * @sched_rq: An allocated array of run-queues of size @num_rqs;
- * @job_scheduled: once drm_sched_entity_flush() is called the scheduler
- *                 waits on this wait queue until all the scheduled jobs are
- *                 finished.
  * @job_id_count: used to assign unique id to the each job.
  * @submit_wq: workqueue used to queue @work_run_job and @work_free_job
  * @timeout_wq: workqueue used to queue @work_tdr
@@ -630,7 +636,6 @@ struct drm_gpu_scheduler {
 	u32                             num_rqs;
 	u32                             num_user_rqs;
 	struct drm_sched_rq             **sched_rq;
-	wait_queue_head_t		job_scheduled;
 	atomic64_t			job_id_count;
 	struct workqueue_struct		*submit_wq;
 	struct workqueue_struct		*timeout_wq;

-- 
2.43.0

