Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A9C606A684
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRz7j81i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CF3A10E5D8;
	Sat,  2 Jan 2027 13:24:00 +0000 (UTC)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B309410E5D8
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:23:54 +0000 (UTC)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso4773020a12.0
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 05:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896234; x=1799501034; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HuCMvIDdNHfvcqyPp851tDj7q7akGsRlkntifLI2yic=;
 b=vRz7j81ibsPzSBnzeK/y/58f9MTtp0i/ZT9fm3qaMkeyuFomgs4i572T6iF8rutu7A
 JeBy+I9pDpVALWOwrZRC/MSnk+Cq0yUB2pE3KVBgbSQeOLXvxVahStrhXKlsXPlamZp4
 CMHgQc8Mvgoc49hmQQh82wTL4tuNQkNtGw2/nWhMkq6yTKtHCzcJN2kkYL197F5E12i5
 ch3n1QfK+9or/5br6aEmK6ufNWHmNO2qAVaqmU/Hc5XE7Boo16a+rYxOZQpyT3yRgzR+
 92JlQIZzJ3l+wd4kOOalFer/QsS6oYhIJcTg3bIerRwJVT3P+yk9UMCmV26F+255GG39
 +BXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896234; x=1799501034;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HuCMvIDdNHfvcqyPp851tDj7q7akGsRlkntifLI2yic=;
 b=ZAKJ2QDnxNr/DS+foYxDz4BoRTtDBRYVi1TN66f4qke9fHFXo7s/tOSDFAIJiKk9kA
 i794LTysjDqDEPCGRvRmJWynspYVlXRtnUcbmwN20m3YBJQquWIgiSgfN2UTexf0iGML
 5fYEPxow954TKEMhe7Be3wHX6UrCvsgF7riPGLLwTeORx0B4NKOw1leeLfJZp3+LiFJH
 41rxr264geyAjf8EY6hFYMLCDQGXGH6KZwOiyGfP/oCQ8Oy0re88iIzu05EzPJRpsvTh
 dybno5JUhRZ8/Tqyjtc6UYhQ3KZuxlPCdfRwSiGSCisOQFRF/O4Rc2AV/QlqTyyZzmjb
 bjDg==
X-Forwarded-Encrypted: i=1;
 AL+hErHaPmp/uGTzX84TVLeuoIaS1kSD7FEcqG5PyLd4Wh65gDSXRukEI+N+DSfE1CmmkbvCJBpgDFVa1+8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGPh7mPj89iu0ukls0UDh9xSP6ghgeUJSX0N1YmiXvyOGvBWi2C
 WK74JU+neqjdSO74RT0Z/zmVogv+J0vv0z7uXuvzi0Tz25l6dm26ceicp+zpEg==
X-Gm-Gg: AZFdTZdYu8S9R4OvkTGVyLAgPUl4fnlR+0h6ehTRNi+4MEI/ox2orY9cSUAkBuEpi5v
 f+6PJrrgacMPtyl4DEq65U0AQoWlem0LAfmdh3MjE7lfLdkumLcgBBuNKxRCBXLlZjSzbFIqeEA
 8DbnwPs4YbePqJIw7zCFNkwgZM5OrPMY+37SLjlHzp5yEkeznL3lv6knEuCvuZsrPhic0fCYFlP
 PTDUZ3ukcFoepQ26ixN3ap5qHpwRCcRfD96KE7PTKGmTYDjO2oF7VHghPBJZAWs/KodyJyJt0WT
 Lw9tVUPFWrkZ+CvpPEg1k3BusEd/n8HLLn+4wZwuN8sR9BBre5RlMKs0YTPM4fICPcMiVrpmqbf
 Z0dpyBFT3XHY0yMp19aRPkKJ226Xult847QOOyT7W1DX7UoMN/jVu9aBASzkB0UkneIYNZfG6he
 ggLp2OhthU/AAd3oAkOYOFj2secOf0OTeTKABHJ4AylzJ+TVrxgrxaSrs80dX60PSI10K+rFM3X
 ed66251FHKQeHAEg/6dxZCl4+uEI5nOzrzgnu/Ck2oVyvABxNdAhghkeTKRQQSP6DEbBBiwT78t
 SL5u1q+arnDaBZ/L+Hp2diDO8MgV+uhllmeRmFgI6049wzeh
X-Received: by 2002:a17:90a:c2cb:b0:3be:dc5e:ff9a with SMTP id
 98e67ed59e1d1-3bedc5f0115mr1652096a91.37.1798896234150; 
 Sat, 02 Jan 2027 05:23:54 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 05:23:53 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:00 +0900
Subject: [PATCH 2/5] drm/sched: Read rq before clearing the dependency in
 the wakeup callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-drm-sched-rq-v1-2-b38c5ba4db6c@gmail.com>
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

The scheduler that drm_sched_entity_wakeup() has to wake up is already
determined when it is called: the one of the job that was waiting for the
dependency. However, it reads entity->rq after clearing
entity->dependency, so if rq changes in between, it wakes up a different
scheduler.

This happens if, between clearing the dependency and reading rq, the
scheduler pops and runs the waiting job, the job completes, and a new job
is armed on the same entity, changing rq.
(This was reproduced by adding a 200ms delay right after clearing the
dependency. Without the delay, the window was too short and it did not
reproduce.)

This is not fatal. The waiting job has already completed by then, so the
only effect is one unnecessary wakeup of a different scheduler.

Fix this by reading rq first and then clearing the dependency. The
scheduler does not pop the job while the dependency is set, so rq does not
change during that time. To guarantee this order, clear the dependency
with smp_store_release() and read it in the scheduler with
smp_load_acquire().

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/scheduler/sched_entity.c | 16 ++++++++++++++--
 drivers/gpu/drm/scheduler/sched_rq.c     |  3 ++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index fbd3a6ffbe55..fc8c4dd654d9 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -470,10 +470,22 @@ static void drm_sched_entity_wakeup(struct dma_fence *f,
 {
 	struct drm_sched_entity *entity =
 		container_of(cb, struct drm_sched_entity, cb);
+	struct drm_gpu_scheduler *sched;
 
-	entity->dependency = NULL;
+	/*
+	 * entity->lock is not needed. While the dependency is set, the job
+	 * does not leave the queue, and while the queue has a job, rq does
+	 * not change.
+	 */
+	sched = entity->rq->sched;
+
+	/*
+	 * Once the scheduler sees NULL, rq has already been read. Pairs with
+	 * the smp_load_acquire() in drm_sched_entity_ready_credits().
+	 */
+	smp_store_release(&entity->dependency, NULL);
 	dma_fence_put(f);
-	drm_sched_wakeup(entity->rq->sched);
+	drm_sched_wakeup(sched);
 }
 
 /**
diff --git a/drivers/gpu/drm/scheduler/sched_rq.c b/drivers/gpu/drm/scheduler/sched_rq.c
index c585b58c0e55..f815d3461262 100644
--- a/drivers/gpu/drm/scheduler/sched_rq.c
+++ b/drivers/gpu/drm/scheduler/sched_rq.c
@@ -388,7 +388,8 @@ drm_sched_rq_pop_entity(struct drm_sched_entity *entity,
 static inline u32
 drm_sched_entity_ready_credits(struct drm_sched_entity *entity)
 {
-	if (READ_ONCE(entity->dependency))
+	/* If NULL, drm_sched_entity_wakeup() has already read rq. */
+	if (smp_load_acquire(&entity->dependency))
 		return 0;
 
 	return READ_ONCE(entity->job_credits);

-- 
2.43.0

