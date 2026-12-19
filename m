Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7794606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKN+ASwx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9598B10EC31;
	Sat, 19 Dec 2026 21:39:41 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5C9D10EC31
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:39:34 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso3705655e9.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797716373; x=1798321173; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5ZB10U4I/3m4JDglVtd6R022uWYfDrcTFW6qNqAx0k0=;
 b=cKN+ASwxSLGr6/Nads7Naao2I+yX5F7ZzYR3FEm6iqUArI4KZ5NWxJLuxR3HnJ6k5d
 bgHB1Aio+wb4TYbvI9RQPCP3JSXPFZnLM7pLbdDvwrdHXPROw7/bIGledsm7YSP0JS9z
 vnIBEc6dGijVzEVnUqNiR6OM/uEzlSUNpaN2phdBhWDQ8Gy24scTBDg84I1DTD3n272N
 oAA0JYJDr/OPyjkcqx4zhIUsb1R4vSswqlIV9JyPOaFoRuJwLiovywM377I0BHHifTJW
 ZYlUFjCVCSQ1ESBHjEjrNYAugatsv6YB1enZqe/E7Jw/fV+kCdh0DfBbMG0kFpp4fTGe
 J6kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716373; x=1798321173;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5ZB10U4I/3m4JDglVtd6R022uWYfDrcTFW6qNqAx0k0=;
 b=r7/gycfbw0p1ds7m1w5qIZyAalsIBvuWE3LQFQlDZ1p4JNhm39pSGCchk8MmENZk+T
 Ekwh/juWub0uPq6krHkO9ncKP3560Pk2QOtclnuVrhl2l1hIfrS8qXPsYVIOMrPqouz7
 AfB3d8czNq2KX8GqeOIOHN9C6HJ7Rc6vJEvmnNnBDW6SNT+u3BACADWFHE37Xjjw8bKa
 4vmd4VjdB4Ct8H2vS8NOilpwMBehSFhi5X3Ca6f1h1RYfS5xWpXFnrBhNCU0ymm+Iuq5
 Q6NM0QTjVSGUYhoVBb7XufTO+iErHUMfYqBWXHTXlCSBPPkyWQq9mvV9BwyC2kS5z9SF
 lRTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGLXPOFL119CAXTit0RGO2tE23RkfXBZYcqcYgO1LpA8OJpmM3TJ6nQt3U30ArQV7d+gUdgtkJKXsA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEkJTljOpNdtYmL7J7S4gjuRiafYlWfmKUTVxD1f+912gMb4nsl
 R0bxd7bn6lEkfXwf4dvkKUyOIoIV9uxDv+5rxFWRCEYSYAnsBIjA5r9H
X-Gm-Gg: AZFdTZeTNE36qf8eMjTlvG5Jea6/0eDuQ9g+yg8e250GQmaBR1zkjllfsu+iID19YgO
 kRpTCyUsMoOIWEJJAcVaJ/EQKIxDrdObdn5+Glkw9O7s8dzE1tagJ/zenNMTX27g5xMaXnlqrwr
 uYYaK5TecRp+LCTXXnfNTh89b8I/IKxBrZJVb5RDai2nyg7a53fNE3DXmRNPou7E691RClEHRJ6
 uDsZxCQTnurYf7XR4PRVQ8oNjO0msf9hErRu3wDD0sxMcPTpR316ik9fpv3C2MjkRp4dfKvuzR4
 QSaUu2nUrggx1V1Zv3LI/NJpoJ8xa7JH/n+5HQzBqg95cEmtDFPSwkNii5dy9unMSIgS6zVdLWS
 vt4dx+geEU4NPtW7ib6YM7nMWpnsRRuj4OOnZyLcV7zopcK5nUetQ4NK6si1k0Mv5h4dxno45pe
 mJVTrFU4qnE3Zk7Mw5dj2j4Za+FY9L6ISRbMHw2qMw8LfuhgLNPiETVcGeMV+lOtK0RmJh/BQB8
 zIQBamJtpw9F+Kj1xBS5cSsQUyvHICfJv1/IeYuA4f5wLM+l8coI35672L4oIVxABCmcJTOwE4Q
 eZOEQ0QnUrwR3F7S75l21ZZ7wH9HWs/Gx8+wSyUTPCHdvpJkg5qfj3ZK4iTa19C6tIj6RzJbFM4
 1+OWaXd555elXDD4a8/iebVz4/A7UrRRY2lIH8W4TCTvpUjotsoN1tevR0XDpu0XxrEAox28ZHl
 H8+FTVTvJfZA67URSBbg==
X-Received: by 2002:a05:600c:a47:b0:4a7:7f3f:6f8e with SMTP id
 5b1f17b1804b1-4bdb248611amr49463305e9.0.1797716373063; 
 Sat, 19 Dec 2026 13:39:33 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:39:32 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:16 +0100
Subject: [PATCH v2 5/7] drm/etnaviv: Change the GPU clock between jobs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-5-3cbae1b35172@igalia.com>
References: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
In-Reply-To: <20261219-etnaviv-gpu-freq-trace-v2-0-3cbae1b35172@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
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

Change the clock of a running GPU in a sync point instead. Like the
perfmon sync points, it stops the FE once the queued jobs have passed
the PE, and restarts it after the change. A GPU that is initialized but
not started changes the clock right away. A faulted GPU gets the new
clock with the reset of the hang recovery.

The event is allocated without gpu->lock, as event_alloc(..) can wait
for a sync point or a runtime suspend, which both take the lock.
The perfmon sync points now drop their own submit reference, so
sync_point_worker(..) works for events without a submit.

Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
Cc: stable@vger.kernel.org # 6.6+
Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 44 ++++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index eacc497e6b36..505caa3749ea 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1387,6 +1387,8 @@ static void sync_point_perfmon_sample_pre(struct etnaviv_gpu *gpu,
 	sync_point_perfmon_sample(gpu, event, ETNA_PM_PROCESS_PRE);
 
 	mutex_unlock(&gpu->lock);
+
+	etnaviv_submit_put(event->submit);
 }
 
 static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
@@ -1412,6 +1414,8 @@ static void sync_point_perfmon_sample_post(struct etnaviv_gpu *gpu,
 
 		*pmr->bo_vma = pmr->sequence;
 	}
+
+	etnaviv_submit_put(event->submit);
 }
 
 
@@ -1490,7 +1494,6 @@ static void sync_point_worker(struct work_struct *work)
 	u32 addr = gpu_read(gpu, VIVS_FE_DMA_ADDRESS);
 
 	event->sync_point(gpu, event);
-	etnaviv_submit_put(event->submit);
 	event_free(gpu, gpu->sync_point_event);
 
 	/* restart FE last to avoid GPU and IRQ racing against this worker */
@@ -1754,6 +1757,14 @@ static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
 	return 0;
 }
 
+static void sync_point_clock_change(struct etnaviv_gpu *gpu,
+				    struct etnaviv_event *event)
+{
+	mutex_lock(&gpu->lock);
+	etnaviv_gpu_update_clock(gpu);
+	mutex_unlock(&gpu->lock);
+}
+
 static int
 etnaviv_gpu_cooling_get_max_state(struct thermal_cooling_device *cdev,
 				  unsigned long *state)
@@ -1779,6 +1790,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 				  unsigned long state)
 {
 	struct etnaviv_gpu *gpu = cdev->devdata;
+	unsigned int event;
+	int ret;
 
 	mutex_lock(&gpu->lock);
 	if (state == gpu->freq_scale) {
@@ -1787,9 +1800,34 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	}
 
 	gpu->freq_scale = state;
-	/* a suspended or not yet reset GPU picks up freq_scale later */
-	if (gpu->state >= ETNA_GPU_STATE_RESET)
+
+	/*
+	 * A suspended, not yet reset or faulted GPU picks up freq_scale with
+	 * the next resume or reset. A running GPU changes the clock in a sync
+	 * point between jobs, as a job that runs across a clock change can
+	 * hang the GPU.
+	 */
+	if (gpu->state == ETNA_GPU_STATE_INITIALIZED)
 		etnaviv_gpu_update_clock(gpu);
+	if (gpu->state != ETNA_GPU_STATE_RUNNING) {
+		mutex_unlock(&gpu->lock);
+		return 0;
+	}
+	mutex_unlock(&gpu->lock);
+
+	/* can wait for a sync point or a runtime suspend, both take the lock */
+	ret = event_alloc(gpu, 1, &event);
+	if (ret)
+		return ret;
+
+	mutex_lock(&gpu->lock);
+	if (gpu->state == ETNA_GPU_STATE_RUNNING) {
+		gpu->event[event].sync_point = &sync_point_clock_change;
+		etnaviv_sync_point_queue(gpu, event);
+	} else {
+		/* a resume or reset since the unlock has applied freq_scale */
+		event_free(gpu, event);
+	}
 	mutex_unlock(&gpu->lock);
 
 	return 0;

-- 
2.56.1

