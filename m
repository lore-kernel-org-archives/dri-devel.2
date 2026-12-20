Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14E2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7mYfENT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09FBF10ED29;
	Sun, 20 Dec 2026 22:14:04 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BD4410ED29
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:37 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so22993385e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804815; x=1798409615; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CL74bNgokyxkCeLMFPTvuEngeubi1/CavFzBUN33GM8=;
 b=b7mYfENTxhulInIITbEnwbkSrIs9baTdaStmAgz1xj6HTBrlYTHcKE27fEGWjEiRoR
 vFwNB9HuAHbgqQyR6p4uKcj0AZql7f+iKRTEcJwrYzAglO4S2N4fXWnpZ5vuj0dKlp6e
 0XEor8IfIJyBOkOJ2zASim2JQDma0v/vFRSLEHdmZ3FYC6v73Y8UaNlkHT3lJq8ldXJl
 hiquwu5IAgM8Y72GVoghbFuep9l5iEn71xz9zhJrCPmSjOAIrKj0rEshkffXVaaVimSX
 TdiNXzmyBB3JATDkN6Hu2he1ss8vH5sF7urRmgWebYEKFAYj1+PqwWPEFt5MPa67k6Ak
 YqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804815; x=1798409615;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CL74bNgokyxkCeLMFPTvuEngeubi1/CavFzBUN33GM8=;
 b=l4L/OOQdJhxqKQUIs++M7UJNxI494qzRgXnhgC5tkFTA9CRNGHSVRth9QVkzgEYt+c
 n4jmZO+25X6qsBjOYEfmSYVjhClSfZhtjEVJXw028RjTLujtIyWKGMCabfleoa6Ck5Fa
 p5k4k7aWQ81XrNfloXuY21+HDxg09OIsZCYO65KvYwsS9iT/MncwviZPN8QY531lby/P
 84Wiu+lliFKnVRSTnXmHEtXAgxS/Ot5L7CJG4zFL+WqQAdRrWzxWnJSsRXthatQU01Mt
 wekKntRpBPtkBPkTGbvpw4uXW10WKkgtc+Kw0y7TFqYO+soVJZfE1Z4IZjqspHVdznUm
 Y/Nw==
X-Forwarded-Encrypted: i=1;
 AL+hErFbLITOT7YaW6KAYB/MqdeJxZe/JI+WgYFHEPOmfSxGdm41Z2jZ3b2BWddxCYXHmmRAhPkMDyyC8Rs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHyxHBzDMMqUgQq8lY3qGS/7AUJbRW6KHUvQgQYzPlbTv4JWKZc
 kh0WWZZBdG44AVHJEkFlpsNd0JO/M5aYm9AbvoY9uCKVv4DcucfXZY6V
X-Gm-Gg: AZFdTZcunSHWSH7XS0QD7eUG/jedq8W860jY/9NtPAvrsHAu8GiND0Ug7xibogt8/Fg
 S53QZZuIxzm6Ng+apax0TKYbmv/U/CYoXISZpnrTU6PrTLtK7qjj/2HsfLFd8Nh5lz/mYZsO6jI
 pDfckx23odp5vnc/yCGN9Gio2lUDxy6JBBrfSeUw9I2Lo5SE6dIMePol7Tpxdn+O3qRTj9rSrXf
 P+YQVBT4+5K0ZC6kuzp9XPp5kOWOf/9bl/xzUkbjciL5jwy20AcxDFkf+v4kIjw8rf8S/VDqc3/
 E5n9yrUZ4sxOTUSaZkrB987FZPMdgd84bkqMYbnyXeZe2j/N7gK8I1ByALAVwdCWhwJZfTohlq9
 429wjE8CbteB72cRN/TvbREkjmrFisOsBbyxKe/OQxYvaLLA9J0l/Qmh5Zf8ZsfpgN+dkbytEjC
 Cwr1fapS9l3htUIoyZ5emfvwEvu1riipn//CL/8mKCTvV+X6yfeGpB2FiQoLI62t8Vd0IoF0POy
 05Gd5cx92N7EC0CqG7TdEc9epBiks6YuJ32a+XuoDrOkXHP5WLPKSdo3fRab+OMr/Dj/yDz7g7L
 oMZWaB2yJTUqYBVd68B9XGd7+EttOD2tmW3QMuUMIHTw9/ITrVE0vGdDlVLVOt4FZQ16djJ/8sR
 e9A2t+r+qBSe6aKw/RIffj0uVRg/sPvROJD4xsbkXrxduRZwviu1eSaf9eTQ+sU0WgD41B1k3
X-Received: by 2002:a05:600c:4e56:b0:4bd:86e1:712c with SMTP id
 5b1f17b1804b1-4bdb25548ccmr81776625e9.27.1797804815396; 
 Sun, 20 Dec 2026 14:13:35 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:33 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:17 +0100
Subject: [PATCH v3 7/9] drm/etnaviv: Change the GPU clock between jobs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-7-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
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

From: Christian Gmeiner <cgmeiner@igalia.com>

Thermal throttling changes the core clock while a job is running. This
can hang the GPU. On a GC7000 rev 6009 I toggled the cooling state
every 200 ms during glmark2 runs and got 25 hang recoveries in 24 runs.

Change the clock of a running GPU in a sync point instead. The cooling
device only stores the new scale, and the next submit queues the sync
point in front of its job. Like the perfmon sync points, it stops the
FE once the queued jobs have passed the PE, and restarts it after the
change. A GPU that is initialized but not started changes the clock
right away.

As the submit allocates the event, the scheduler keeps it apart from
the hang recovery, and the thermal core never waits for a free event.
The perfmon sync points now drop their own submit reference, so
sync_point_worker(..) works for events without a submit.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 50 ++++++++++++++++++++++++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h |  2 ++
 2 files changed, 48 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index fb7013609ea0..f2089d7c77a0 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -522,6 +522,9 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
 		etnaviv_gpu_load_clock(gpu, clock);
 	}
 
+	gpu->applied_scale = gpu->freq_scale;
+	WRITE_ONCE(gpu->clock_change_pending, false);
+
 	/*
 	 * Choose number of wait cycles to target a ~30us (1/32768) max latency
 	 * until new work is picked up by the FE when it polls in the idle loop.
@@ -1387,6 +1390,8 @@ static void sync_point_perfmon_sample_pre(struct etnaviv_gpu *gpu,
 	sync_point_perfmon_sample(gpu, event, ETNA_PM_PROCESS_PRE);
 
 	mutex_unlock(&gpu->lock);
+
+	etnaviv_submit_put(event->submit);
 }
 
 static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
@@ -1412,6 +1417,16 @@ static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
 
 		*pmr->bo_vma = pmr->sequence;
 	}
+
+	etnaviv_submit_put(event->submit);
+}
+
+static void sync_point_clock_change(struct etnaviv_gpu *gpu,
+				    struct etnaviv_event *event)
+{
+	mutex_lock(&gpu->lock);
+	etnaviv_gpu_update_clock(gpu);
+	mutex_unlock(&gpu->lock);
 }
 
 
@@ -1420,7 +1435,8 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 {
 	struct etnaviv_gpu *gpu = submit->gpu;
 	struct dma_fence *gpu_fence;
-	unsigned int i, nr_events = 1, event[3];
+	unsigned int i, nr_events = 1, event[4];
+	bool clock_change;
 	int ret;
 
 	/*
@@ -1433,6 +1449,15 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 	if (submit->nr_pmrs)
 		nr_events = 3;
 
+	/*
+	 * A clock change needs a sync point in front of the job. The flag is
+	 * checked again under the lock, a change that comes later waits for the
+	 * next submit.
+	 */
+	clock_change = READ_ONCE(gpu->clock_change_pending);
+	if (clock_change)
+		nr_events++;
+
 	ret = event_alloc(gpu, nr_events, event);
 	if (ret) {
 		DRM_ERROR("no free events\n");
@@ -1456,6 +1481,18 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 		etnaviv_iommu_context_put(submit->prev_mmu_context);
 	submit->prev_mmu_context = etnaviv_iommu_context_get(gpu->mmu_context);
 
+	if (clock_change) {
+		unsigned int clock_event = event[nr_events - 1];
+
+		if (gpu->clock_change_pending) {
+			gpu->event[clock_event].sync_point = &sync_point_clock_change;
+			etnaviv_sync_point_queue(gpu, clock_event);
+			WRITE_ONCE(gpu->clock_change_pending, false);
+		} else {
+			event_free(gpu, clock_event);
+		}
+	}
+
 	if (submit->nr_pmrs) {
 		gpu->event[event[1]].sync_point = &sync_point_perfmon_sample_pre;
 		kref_get(&submit->refcount);
@@ -1489,7 +1526,6 @@ static void sync_point_worker(struct work_struct *work)
 	u32 addr = gpu_read(gpu, VIVS_FE_DMA_ADDRESS);
 
 	event->sync_point(gpu, event);
-	etnaviv_submit_put(event->submit);
 	event_free(gpu, gpu->sync_point_event);
 
 	/* restart FE last to avoid GPU and IRQ racing against this worker */
@@ -1791,8 +1827,14 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	/* a suspended or not yet reset GPU picks up freq_scale later */
-	if (gpu->state >= ETNA_GPU_STATE_RESET)
+
+	/*
+	 * A job that runs across a clock change can hang the GPU. Unless the
+	 * FE is not started yet, the next resume, reset or submit applies
+	 * freq_scale.
+	 */
+	WRITE_ONCE(gpu->clock_change_pending, state != gpu->applied_scale);
+	if (gpu->state == ETNA_GPU_STATE_INITIALIZED)
 		etnaviv_gpu_update_clock(gpu);
 	mutex_unlock(&gpu->lock);
 
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591d7404..44c7e9788bc0 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -162,6 +162,8 @@ struct etnaviv_gpu {
 	struct reset_control *rst;
 
 	unsigned int freq_scale;
+	unsigned int applied_scale;
+	bool clock_change_pending;
 	unsigned int fe_waitcycles;
 	unsigned long base_rate_core;
 	unsigned long base_rate_shader;

-- 
2.56.1

