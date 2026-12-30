Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E82A606A691
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L60x8qGM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672A310E734;
	Wed, 30 Dec 2026 06:44:39 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF91C10E734
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:44:33 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8f23caebb97so4568809b3a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613073; x=1799217873; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q7os1FYyhcJZVbuVIJpbHI1BAWWUrLkzY5yMTiRAcnk=;
 b=L60x8qGMLU9bFEfFmubo0/LfVKf+EU4uAaAvVTSTN9o5l5d3XTtgmuN/JUjex8L7te
 +UkOhFzwbVqAGcOt2X7zBNjYpO5f942dWOp9Xc8F4V/GmBwMKMEDVFP+X+31C1cN1Dho
 PtBx6BfOLMgvHmk7DPyHxmsZa3Tk/C6FB53v0MmVzzttlgTeqyr8p6y5SIYjg0klFPMa
 fTzbmJQKgKosI/ngLjxiT/eHy9HzvSjPvSXG/qDPCXBw6osPK+SkbVDe8dNyDoK8IpcR
 8OhtUH8sAb40WSIxuSHrULVYaGGml/YEKu8gYT14zLAo75MLipUD5hr+86ald+1EdacB
 Q94A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613073; x=1799217873;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q7os1FYyhcJZVbuVIJpbHI1BAWWUrLkzY5yMTiRAcnk=;
 b=WxWq1QfRMhmkYQU4S+pdK764MxzNYVY4HeBqqfPV3oOKjDjd4hCoP194bx/URGrBCb
 hV2KhvF7xtJynLHwYJUxmjwfTij+8EbR30ZbdzVAOr7QgxGGDd76L7Laq2ZJawk1luSA
 onvLASq2ww8IzUQWDmCIqZxErw6AY8C30JlSHhs6L8Nzqs4j91L7dFbf9LiQFr6yF3jl
 Z4DIKrGsnNcJ3Mx7j8BVQNc6ZU/tVCsSfEBVSsE9YAi6/6Er+YZ6m0vRmalty0b/pIf2
 7nT0Vmcnp204RSHSiADBOCEFKdtr5R6RXepgrYJhvG9LR/B1Ca5WW0ItBDM5iowZuyS/
 ayQA==
X-Forwarded-Encrypted: i=1;
 AL+hErFfbVuXe9qVADB7QWANPe/GiiJNoURMmBxdX7OBvfbftkBJ+Fskx3U5DG6QMIVAnhKqQpTOzCMJp4k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4HZg6keNbemBE7JrQVQekBNX7MxXrN6u+GIfI/eDGrfDWc4xt
 aieYbtEjoLOkyCHiOgRlaEwQ39xb5n6iYSrYf0xDx9nSvSm/CSgC0Bce
X-Gm-Gg: AZFdTZfigaK/D3QKx6dofKMXSSZHnmFpAQR1gmR9as6/A4pWtab4+EBSj0AUUcy5ApO
 p9PrA7tR+AnPDMINyZHeC8ifawOS3g9yzbPRrIUgu7YW/qVLIJbflE9R7Q99IjJBxqGkQNzU0bb
 Yc999fQf1wvjx0RgxtohRMCiFSiloG+8OMOmaPB23C+6C8yKBKdXDpoLeUWyHCf4FQOBFtDUukf
 v7AXLyt+GSTB7nSeGe1yqswezEvMeg9xylOQEpY+ldPsgfQ6NBc0nWqeghuLHs31dWtOdRWkNok
 ADbDDmB2aJO+I4nStBB6abkV1hlIWHwkU4RGm0wDtDVfzTXYimRp9fDs81qFO/bakPihiSF6nFA
 l089ELFo4PVeO4f6Mk+ErXzR1n3ybEnOqZv3LFhzAq4/kA0bVfsySJIasp0ur7ZhUg9ESLLVek6
 ObYwqzKyXdmIXJyCN4NldawQhgjj6wbiMjzEuy2cS/KEVp+2EISo59RuAX7VLG9WcORCnMpW4e9
 1qauH9ymg+Xx69E9NU+3O639g75FODxaWL9icccG6SuXn3b2SCNIEz0QawrvOwy7LWyI0AmqWvm
 PE48hkZC44nn3uj2hqWdtgQnv9n1ZdmYIWA=
X-Received: by 2002:a05:6a00:438c:b0:8e3:8df6:2d89 with SMTP id
 d2e1a72fcca58-8f274c0ebf2mr20231323b3a.7.1798613073001; 
 Tue, 29 Dec 2026 22:44:33 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626801bsm23995218b3a.31.2026.12.29.22.44.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:44:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3] drm/etnaviv: quiesce GPU and disable IRQ before destroying
 workqueue
Date: Wed, 30 Dec 2026 14:44:26 +0800
Message-ID: <20261230064426.1395786-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

etnaviv_gpu_platform_probe() registers irq_handler() via
devm_request_irq() with the interrupt enabled by default, while gpu->wq
is only allocated in etnaviv_gpu_bind() and is destroyed as the very
first step of etnaviv_gpu_unbind() before stopping the scheduler,
draining in-flight jobs, suspending the hardware, or disabling the IRQ.

If a sync-point interrupt fires during unbind after gpu->wq has been
destroyed, irq_handler() calls queue_work(gpu->wq, &gpu->sync_point_work)
and triggers a workqueue slab-use-after-free:

  BUG: KASAN: slab-use-after-free in __queue_work
  Call Trace:
   __queue_work
   queue_work_on
   irq_handler
   ...
   etnaviv_gpu_unbind

Request gpu->irq with IRQF_NO_AUTOEN in etnaviv_gpu_platform_probe()
and enable it while the GPU is runtime-active and clocked in
etnaviv_gpu_bind() once gpu->wq is ready. Hold a dma_fence reference in
gpu->event[].fence until the event completes or is aborted.

During etnaviv_gpu_unbind(), reject new job pushes and runs (serialized
with gpu->sched_lock and gpu->lock) and hang resets, quiesce active
events in gpu->event_bitmap (exiting early on MMU fault), mask
VIVS_HI_INTR_ENBL, disable gpu->irq, flush gpu->wq without restarting
the FE, reset or isolate the GPU and abort remaining events on timeout
or fault, and halt the FE before tearing down the scheduler (with
.cancel_job implemented), suspending/disabling clocks, and destroying
gpu->wq. Also ensure clocks are disabled on platform removal if the
device remained runtime-active.

The issue was found with a static analysis tool, confirmed by manual
code review, and reproduced under KASAN in QEMU with mocked hardware
registers.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Quiesce the GPU and disable gpu->irq before calling
  etnaviv_sched_fini(), implement .cancel_job on etnaviv_sched_ops, and
  reject new job pushes/runs (serialized with gpu->sched_lock and
  gpu->lock) and hang-recovery resets once unbinding begins.
- Resume the GPU across enable_irq() in etnaviv_gpu_bind(), mask
  VIVS_HI_INTR_ENBL before disable_irq(), stop sync_point_worker() from
  restarting the FE once IRQ teardown begins, and drain
  VIVS_HI_INTR_ACKNOWLEDGE after halting/resetting the GPU.
- Hold a dma_fence_get() reference in gpu->event[].fence and check
  !dma_fence_is_signaled_locked() under dma_fence_lock_irqsave() in
  etnaviv_gpu_abort_events().
- Isolate the GPU if etnaviv_hw_reset() or etnaviv_gpu_hw_suspend()
  fails to reach idle, allow etnaviv_gpu_rpm_suspend() to complete
  during unbind, quiesce/halt the GPU whenever
  !pm_runtime_status_suspended() even on pm_runtime_resume_and_get()
  error, and disable clocks in etnaviv_gpu_platform_remove() if still
  runtime-active.
- Exit the event wait loop immediately on ETNA_GPU_STATE_FAULT.
- v2: https://lore.kernel.org/r/20261229095335.2923222-1-0xbeac@gmail.com
- v1: https://lore.kernel.org/r/20261229044906.2618216-1-0xbeac@gmail.com

This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/` under both
  CONFIG_PM=y and CONFIG_PM=n (0 warnings). Reproduced the
  slab-use-after-free in an x86_64 KASAN QEMU guest using an out-of-tree
  test module with mocked GPU registers, and verified 10/10 iterations
  pass cleanly across idle unbind, in-flight job completion, hung-job
  timeout recovery, MMU fault + component rebind, and power/control=on
  scenarios. Not tested on physical Vivante GPU hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c   | 217 +++++++++++++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h   |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_sched.c |  28 +++
 3 files changed, 219 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf528..288a513 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1431,6 +1431,15 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 
 	mutex_lock(&gpu->lock);
 
+	if (unlikely(READ_ONCE(gpu->unbinding))) {
+		for (i = 0; i < nr_events; i++) {
+			if (test_bit(event[i], gpu->event_bitmap))
+				event_free(gpu, event[i]);
+		}
+		gpu_fence = ERR_PTR(-ECANCELED);
+		goto out_unlock;
+	}
+
 	gpu_fence = etnaviv_gpu_fence_alloc(gpu);
 	if (!gpu_fence) {
 		for (i = 0; i < nr_events; i++)
@@ -1453,7 +1462,7 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 		etnaviv_sync_point_queue(gpu, event[1]);
 	}
 
-	gpu->event[event[0]].fence = gpu_fence;
+	gpu->event[event[0]].fence = dma_fence_get(gpu_fence);
 	submit->cmdbuf.user_size = submit->cmdbuf.size - 8;
 	etnaviv_buffer_queue(gpu, submit->exec_state, submit->mmu_context,
 			     event[0], &submit->cmdbuf);
@@ -1483,7 +1492,8 @@ static void sync_point_worker(struct work_struct *work)
 	event_free(gpu, gpu->sync_point_event);
 
 	/* restart FE last to avoid GPU and IRQ racing against this worker */
-	etnaviv_gpu_start_fe(gpu, addr + 2, 2);
+	if (!READ_ONCE(gpu->irq_stopped))
+		etnaviv_gpu_start_fe(gpu, addr + 2, 2);
 }
 
 void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
@@ -1517,8 +1527,13 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
 
 	/* complete all events, the GPU won't do it after the reset */
 	spin_lock(&gpu->event_spinlock);
-	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS)
+	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
+		struct dma_fence *fence = gpu->event[i].fence;
+
+		gpu->event[i].fence = NULL;
+		dma_fence_put(fence);
 		event_free(gpu, i);
+	}
 	spin_unlock(&gpu->event_spinlock);
 
 	etnaviv_gpu_hw_init(gpu);
@@ -1597,7 +1612,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 		if (intr & VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION) {
 			dump_mmu_fault(gpu);
 			gpu->state = ETNA_GPU_STATE_FAULT;
-			drm_sched_fault(&gpu->sched);
+			if (!READ_ONCE(gpu->unbinding))
+				drm_sched_fault(&gpu->sched);
 			intr &= ~VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION;
 		}
 
@@ -1633,6 +1649,7 @@ static irqreturn_t irq_handler(int irq, void *data)
 			if (fence_after(fence->seqno, gpu->completed_fence))
 				gpu->completed_fence = fence->seqno;
 			dma_fence_signal_timestamp(fence, now);
+			dma_fence_put(fence);
 
 			event_free(gpu, event);
 		}
@@ -1819,12 +1836,6 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	if (ret)
 		goto out_workqueue;
 
-	if (!IS_ENABLED(CONFIG_PM)) {
-		ret = etnaviv_gpu_clk_enable(gpu);
-		if (ret < 0)
-			goto out_sched;
-	}
-
 	gpu->drm = drm;
 	gpu->fence_context = dma_fence_context_alloc(1);
 	xa_init_flags(&gpu->user_fences, XA_FLAGS_ALLOC);
@@ -1833,11 +1844,34 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
 	init_waitqueue_head(&gpu->fence_event);
 
+	mutex_lock(&gpu->sched_lock);
+	WRITE_ONCE(gpu->unbinding, false);
+	mutex_unlock(&gpu->sched_lock);
+	WRITE_ONCE(gpu->irq_stopped, false);
+
+	if (IS_ENABLED(CONFIG_PM)) {
+		ret = pm_runtime_resume_and_get(gpu->dev);
+		if (ret < 0)
+			goto out_xa;
+	} else {
+		ret = etnaviv_gpu_clk_enable(gpu);
+		if (ret < 0)
+			goto out_xa;
+	}
+
 	priv->gpu[priv->num_gpus++] = gpu;
+	enable_irq(gpu->irq);
+
+	if (IS_ENABLED(CONFIG_PM)) {
+		pm_runtime_mark_last_busy(gpu->dev);
+		pm_runtime_put_autosuspend(gpu->dev);
+	}
 
 	return 0;
 
-out_sched:
+out_xa:
+	xa_destroy(&gpu->user_fences);
+	gpu->drm = NULL;
 	etnaviv_sched_fini(gpu);
 
 out_workqueue:
@@ -1850,25 +1884,145 @@ out_thermal:
 	return ret;
 }
 
+static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&gpu->lock);
+
+	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
+		struct dma_fence *fence = gpu->event[i].fence;
+		struct etnaviv_gem_submit *submit = gpu->event[i].submit;
+
+		gpu->event[i].fence = NULL;
+		gpu->event[i].submit = NULL;
+		gpu->event[i].sync_point = NULL;
+
+		if (fence) {
+			unsigned long flags;
+
+			dma_fence_lock_irqsave(fence, flags);
+			if (!dma_fence_is_signaled_locked(fence)) {
+				dma_fence_set_error(fence, -ECANCELED);
+				dma_fence_signal_locked(fence);
+			}
+			dma_fence_unlock_irqrestore(fence, flags);
+			dma_fence_put(fence);
+		}
+		if (submit)
+			etnaviv_submit_put(submit);
+		event_free(gpu, i);
+	}
+}
+
+static void etnaviv_gpu_isolate(struct etnaviv_gpu *gpu)
+{
+	u32 control = gpu_read(gpu, VIVS_HI_CLOCK_CONTROL);
+
+	control |= VIVS_HI_CLOCK_CONTROL_ISOLATE_GPU |
+		   VIVS_HI_CLOCK_CONTROL_SOFT_RESET;
+	gpu_write(gpu, VIVS_HI_CLOCK_CONTROL, control);
+	gpu->state = ETNA_GPU_STATE_RESET;
+	gpu->exec_state = -1;
+	if (gpu->mmu_context) {
+		etnaviv_iommu_context_put(gpu->mmu_context);
+		gpu->mmu_context = NULL;
+	}
+}
+
+static void etnaviv_gpu_quiesce(struct etnaviv_gpu *gpu)
+{
+	unsigned long timeout;
+
+	/*
+	 * Ensure any etnaviv_gpu_submit() that acquired gpu->lock before
+	 * unbinding started has finished queueing its events.
+	 */
+	mutex_lock(&gpu->lock);
+	mutex_unlock(&gpu->lock);
+
+	timeout = jiffies + msecs_to_jiffies(1000);
+
+	/*
+	 * Wait for already-submitted jobs to complete while gpu->irq is
+	 * still enabled, so completion IRQs can release event_alloc()
+	 * runtime PM references and signal scheduler fences.
+	 */
+	while (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
+	       READ_ONCE(gpu->state) != ETNA_GPU_STATE_FAULT &&
+	       time_is_after_jiffies(timeout))
+		usleep_range(1000, 2000);
+
+	WRITE_ONCE(gpu->irq_stopped, true);
+	gpu_write(gpu, VIVS_HI_INTR_ENBL, 0);
+	disable_irq(gpu->irq);
+	flush_workqueue(gpu->wq);
+
+	if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) ||
+	    gpu->state == ETNA_GPU_STATE_FAULT) {
+		if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
+		    gpu->state != ETNA_GPU_STATE_FAULT)
+			dev_warn(gpu->dev,
+				 "timed out waiting for GPU events during unbind, resetting\n");
+		mutex_lock(&gpu->lock);
+		if (etnaviv_hw_reset(gpu))
+			etnaviv_gpu_isolate(gpu);
+		etnaviv_gpu_abort_events(gpu);
+		mutex_unlock(&gpu->lock);
+	}
+
+	etnaviv_gpu_hw_suspend(gpu);
+	if ((gpu_read(gpu, VIVS_HI_IDLE_STATE) & gpu->idle_mask) !=
+	    gpu->idle_mask) {
+		mutex_lock(&gpu->lock);
+		etnaviv_gpu_isolate(gpu);
+		mutex_unlock(&gpu->lock);
+	}
+	gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE);
+}
+
 static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	void *data)
 {
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
+	int pm_ret = -ENODEV;
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
+	mutex_lock(&gpu->sched_lock);
+	WRITE_ONCE(gpu->unbinding, true);
+	mutex_unlock(&gpu->sched_lock);
+
+	synchronize_irq(gpu->irq);
+	cancel_delayed_work_sync(&gpu->sched.work_tdr);
+
+	if (IS_ENABLED(CONFIG_PM)) {
+		pm_ret = pm_runtime_resume_and_get(gpu->dev);
+		if (!pm_ret || !pm_runtime_status_suspended(gpu->dev)) {
+			etnaviv_gpu_quiesce(gpu);
+		} else {
+			WRITE_ONCE(gpu->irq_stopped, true);
+			disable_irq(gpu->irq);
+			flush_workqueue(gpu->wq);
+			mutex_lock(&gpu->lock);
+			etnaviv_gpu_abort_events(gpu);
+			mutex_unlock(&gpu->lock);
+		}
+	} else {
+		etnaviv_gpu_quiesce(gpu);
+	}
 
 	etnaviv_sched_fini(gpu);
 
 	if (IS_ENABLED(CONFIG_PM)) {
-		pm_runtime_get_sync(gpu->dev);
-		pm_runtime_put_sync_suspend(gpu->dev);
+		if (!pm_ret)
+			pm_runtime_put_sync_suspend(gpu->dev);
 	} else {
-		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	destroy_workqueue(gpu->wq);
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -1931,7 +2085,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);
@@ -1988,6 +2142,10 @@ static void etnaviv_gpu_platform_remove(struct platform_device *pdev)
 
 	component_del(&pdev->dev, &gpu_ops);
 	pm_runtime_disable(&pdev->dev);
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(&pdev->dev)) {
+		etnaviv_gpu_clk_disable(gpu);
+		pm_runtime_set_suspended(&pdev->dev);
+	}
 
 	mutex_destroy(&gpu->lock);
 	mutex_destroy(&gpu->sched_lock);
@@ -1998,18 +2156,21 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
 	u32 idle, mask;
 
-	/* If there are any jobs in the HW queue, we're not idle */
-	if (atomic_read(&gpu->sched.credit_count))
-		return -EBUSY;
-
-	/* Check whether the hardware (except FE and MC) is idle */
-	mask = gpu->idle_mask & ~(VIVS_HI_IDLE_STATE_FE |
-				  VIVS_HI_IDLE_STATE_MC);
-	idle = gpu_read(gpu, VIVS_HI_IDLE_STATE) & mask;
-	if (idle != mask) {
-		dev_warn_ratelimited(dev, "GPU not yet idle, mask: 0x%08x\n",
-				     idle);
-		return -EBUSY;
+	if (!READ_ONCE(gpu->unbinding)) {
+		/* If there are any jobs in the HW queue, we're not idle */
+		if (atomic_read(&gpu->sched.credit_count))
+			return -EBUSY;
+
+		/* Check whether the hardware (except FE and MC) is idle */
+		mask = gpu->idle_mask & ~(VIVS_HI_IDLE_STATE_FE |
+					  VIVS_HI_IDLE_STATE_MC);
+		idle = gpu_read(gpu, VIVS_HI_IDLE_STATE) & mask;
+		if (idle != mask) {
+			dev_warn_ratelimited(dev,
+					     "GPU not yet idle, mask: 0x%08x\n",
+					     idle);
+			return -EBUSY;
+		}
 	}
 
 	etnaviv_gpu_hw_suspend(gpu);
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591..fad97b6 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -150,6 +150,8 @@ struct etnaviv_gpu {
 
 	void __iomem *mmio;
 	int irq;
+	bool unbinding;
+	bool irq_stopped;
 
 	struct etnaviv_iommu_context *mmu_context;
 	unsigned int flush_seq;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_sched.c b/drivers/gpu/drm/etnaviv/etnaviv_sched.c
index 3cc50d6..7eed645 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_sched.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_sched.c
@@ -23,6 +23,9 @@ static struct dma_fence *etnaviv_sched_run_job(struct drm_sched_job *sched_job)
 	struct etnaviv_gem_submit *submit = to_etnaviv_submit(sched_job);
 	struct dma_fence *fence = NULL;
 
+	if (unlikely(READ_ONCE(submit->gpu->unbinding)))
+		return ERR_PTR(-ECANCELED);
+
 	if (likely(!sched_job->s_fence->finished.error))
 		fence = etnaviv_gpu_submit(submit);
 	else
@@ -39,6 +42,9 @@ static enum drm_gpu_sched_stat etnaviv_sched_timedout_job(struct drm_sched_job
 	u32 dma_addr, primid = 0;
 	int change;
 
+	if (READ_ONCE(gpu->unbinding))
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+
 	/*
 	 * If the GPU managed to complete this jobs fence, the timeout has
 	 * fired before free-job worker. The timeout is spurious, so bail out.
@@ -98,10 +104,27 @@ static void etnaviv_sched_free_job(struct drm_sched_job *sched_job)
 	etnaviv_submit_put(submit);
 }
 
+static void etnaviv_sched_cancel_job(struct drm_sched_job *sched_job)
+{
+	struct dma_fence *fence = sched_job->s_fence->parent;
+	unsigned long flags;
+
+	if (!fence)
+		return;
+
+	dma_fence_lock_irqsave(fence, flags);
+	if (!dma_fence_is_signaled_locked(fence)) {
+		dma_fence_set_error(fence, -ECANCELED);
+		dma_fence_signal_locked(fence);
+	}
+	dma_fence_unlock_irqrestore(fence, flags);
+}
+
 static const struct drm_sched_backend_ops etnaviv_sched_ops = {
 	.run_job = etnaviv_sched_run_job,
 	.timedout_job = etnaviv_sched_timedout_job,
 	.free_job = etnaviv_sched_free_job,
+	.cancel_job = etnaviv_sched_cancel_job,
 };
 
 int etnaviv_sched_push_job(struct etnaviv_gem_submit *submit)
@@ -116,6 +139,11 @@ int etnaviv_sched_push_job(struct etnaviv_gem_submit *submit)
 	 */
 	mutex_lock(&gpu->sched_lock);
 
+	if (unlikely(READ_ONCE(gpu->unbinding))) {
+		ret = -ENODEV;
+		goto out_unlock;
+	}
+
 	ret = xa_alloc_cyclic(&gpu->user_fences, &submit->out_fence_id,
 			      NULL, xa_limit_32b, &gpu->next_user_fence,
 			      GFP_KERNEL);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

