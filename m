Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EAC606A68C
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guhC/4Jo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D74F210E2E6;
	Sat,  2 Jan 2027 13:23:56 +0000 (UTC)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B029B10E2E6
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:23:50 +0000 (UTC)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso3945031a91.3
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 05:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896230; x=1799501030; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yt70biLpwHVONe9kNfS/0d855YO5cHGF9bHt926+mz0=;
 b=guhC/4JoVe/xUtWG5YEh7oc2FcBZnicpl42ALqMnpnAn12ZKfCSP6lnniUyQPsY78k
 i9itsHRZjMaNKza7bW5eGsuISUjNPiZQ3mI9h2UAi8zSIJaRWFKLTz49N7cCmzRJOEV7
 0k3PlOcxn6j2lqYFWi21DwpEotGl2yc9TwfoSPzhB7PzY4qAcwHr3gFJkGaYwNbWWsp9
 1u/KQUpz89zraX9LXKQrk+pXpnc5rhmrNE8nGo7LNcpf7KmvA1PFRfIgUfX2dj+Xo0Iv
 tCzNVgD+RgMJCVoA+KHbVaekRRsg1BhvtOPGuJg3X4upszUiqrN9jLoyjm66QyZWp/uF
 +cBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896230; x=1799501030;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yt70biLpwHVONe9kNfS/0d855YO5cHGF9bHt926+mz0=;
 b=PicLA5dw6q1CbSsYYZwe0q0HIWLQe78IhzoDKNLGiNynn7GsTvPloJvvPuYL3e3WvD
 VjxkfKnLiw1t4fv1nczve909UvBliLvC/urXU7NjaNIWk4pNhAetUwv9DaEQmToramZq
 ias22w/E4pluS4Dw+retUB97akN8NKvmUuBW4E9KsGnYSMjSQa2aMWeX0xmyVdnDoEcq
 EmqoyuS+xhmdU/dIRqhG5PtqPLp7fNeNmbQpCdcc2ZiX5sQhLYc9qjoqf+rDy6Hlydd7
 ABq4qvYvS72yG8IvAozpa9QCuOq0/B096LoRgk0/WeWs3nP1D4OA3MqU6dSQlgeB0XZB
 HoKA==
X-Forwarded-Encrypted: i=1;
 AL+hErFIIB8Pb0EdGM6sGOskoVyKBOI/qvsQWyjQleJE8qjFft0rr2lrNIWHl/qBYA65iXeN3A5KemvnBSg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFtOdXqviKFnefgCov5mQK8FD641FG2txGGY5NGHF9232P1A9pw
 WdmJ3Z+rQpUPA1aLzODizR9QVHhIHZ88RCci+6RRKM/VsRI2//nUrjcLO/uwsQ==
X-Gm-Gg: AZFdTZfUq+QvMhg8cZFkE52M7Y1/gO3iF3amWDTfq93Mkglb1xcLOCllVipVr1+AKl1
 FSjKSUntsqMW32hK49nw2O9m4HL1bjQEwtGaNLKuPetUaACWqdbtE4F5EST3dGaykRznnFDL3LU
 MJ4NrOqqhKPPJBBr2oPKJeF5p0Ud+XF4sVmD57j3b9Hcp3CmIjSG9VMZ7lLj0to9z9IYGPZTz3j
 2MSpLcq6ge+41OloDidg6J/k8xEKViktc+6tUzy4VTiwPulOf0+dLDcYBJfEEMc1nWslVpUjlet
 7ZnQky5Pv3GOO5eJQtR6I+xacc7LuZcg9YQnY/88I5ZF74HBv2wRJrXnZKEDGhQ/ii5w9E3yzy1
 V8ywBaxZiK5dMptlKYqvmLs66r1nd45ZdoFtWEvRnxA5Z2fxST9O+KRRfpF1c0r/fHtiAvFhaB2
 x/Uux5sB+az20AZsQA7tbeO/Dm7gQ8/MQfo/s0c9R7pd8Fh0+f7sLW+KSQy47B/0am5soBaqTMp
 3Xpy2dT/ykQdYdW4PZ8qdvATlbbKsdPj6hI0iC51zAY6bx+ISn8Pb67GN7QZnjFVVrXv/43Ogmj
 y4R7UEVTCQmbtF6NKsABReS+L1lP1bretF1xgETets5QYuI=
X-Received: by 2002:a17:90b:3d84:b0:3bd:19b1:3057 with SMTP id
 98e67ed59e1d1-3bd19b13111mr4669797a91.39.1798896230135; 
 Sat, 02 Jan 2027 05:23:50 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 05:23:49 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:22:59 +0900
Subject: [PATCH 1/5] drm/sched: Read the scheduler of an armed job from
 job->sched
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-drm-sched-rq-v1-1-b38c5ba4db6c@gmail.com>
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

entity->rq is protected by entity->lock, but many places read it without
the lock, and it has been unclear whether that is safe:

- Commit 087913e0ba2b ("drm/sched: Always increment correct scheduler
  score") changed the read in drm_sched_entity_push_job() on the grounds
  that rq can change during the call. Commit abf201f6ce14 ("drm/sched:
  revert "Always increment correct scheduler score"") reverted it on the
  grounds that rq cannot change while there is an armed job.
- gpu_scheduler.h has a FIXME saying that the locking is unclear.

Some of these places read the scheduler while handling an armed job. They
can read job->sched instead. It is set in drm_sched_job_arm() and does not
change afterwards, so no lock is needed.

entity->rq does not change either while there is an armed job, so the
value read is the same and there is no functional change. But it is now
obvious that the read is safe, and there are fewer places where the need
for the lock has to be considered.

Make drm_sched_entity_push_job() and drm_sched_entity_add_dependency_cb(),
which meet this condition, read job->sched. Also recommend this in the
comments.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 4 ++--
 include/drm/gpu_scheduler.h              | 8 ++++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index 1f06201a7b94..fbd3a6ffbe55 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -502,7 +502,7 @@ EXPORT_SYMBOL(drm_sched_entity_set_priority);
 static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
 					       struct drm_sched_job *sched_job)
 {
-	struct drm_gpu_scheduler *sched = entity->rq->sched;
+	struct drm_gpu_scheduler *sched = sched_job->sched;
 	struct dma_fence *fence = entity->dependency;
 	struct drm_sched_fence *s_fence;
 
@@ -677,7 +677,7 @@ void drm_sched_entity_push_job(struct drm_sched_job *sched_job)
 		xa_for_each(&sched_job->dependencies, index, entry)
 			trace_drm_sched_job_add_dep(sched_job, entry);
 	}
-	atomic_inc(entity->rq->sched->score);
+	atomic_inc(sched_job->sched->score);
 	WRITE_ONCE(entity->last_user, current->group_leader);
 
 	sched_job->submit_ts = ktime_get();
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index 68192bfd3cf9..ef16cf6042c9 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -109,6 +109,10 @@ struct drm_sched_entity {
 	 *
 	 * Runqueue on which this entity is currently scheduled.
 	 *
+	 * When handling an armed job, read the scheduler from
+	 * &drm_sched_job.sched instead of going through @rq. It does not
+	 * change after the job is armed, so no lock is needed.
+	 *
 	 * FIXME: Locking is very unclear for this. Writers are protected by
 	 * @lock, but readers are generally lockless and seem to just race with
 	 * not even a READ_ONCE.
@@ -388,8 +392,8 @@ struct drm_sched_job {
 	 * @sched:
 	 *
 	 * The scheduler this job is or will be scheduled on. Gets set by
-	 * drm_sched_job_arm(). Valid until drm_sched_backend_ops.free_job()
-	 * has finished.
+	 * drm_sched_job_arm() and does not change afterwards. Valid until
+	 * drm_sched_backend_ops.free_job() has finished.
 	 */
 	struct drm_gpu_scheduler	*sched;
 

-- 
2.43.0

