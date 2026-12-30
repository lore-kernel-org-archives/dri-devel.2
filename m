Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBA2606A682
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5t8ARqc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94AE410E4AF;
	Wed, 30 Dec 2026 09:29:41 +0000 (UTC)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6369F10E735
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:29:35 +0000 (UTC)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f71bcc2762so38645435ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 01:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798622975; x=1799227775; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=amGJammFvEF09a/wBIugRLyikOAV4m+SC1Ycb65hfLA=;
 b=S5t8ARqclOdIQs7/7kW7AOi6p4ZzyCM2NGj/7PJwLoXS+Q/0eqSYyp4p3b7Jisd09b
 v7lnPdA7qUXqCX5XiIw/UzTRqt7nBQRQOaGC13EQtiqqTP1BqIKSrBmHBZBOc0cGl+wi
 xgqGP9HvCAEqRykp7Xfm9tbEiqVFkWyKHlA0f4RE69NBFUOEhNwC/pxABVkb0D+CAJC9
 jJNR/DEkWrwicp1kvOMt0IMNOZSnjUuTkvDmOVdBEWNlHYjM8z6VDaQidOhqZsC/zjJj
 1oH3Xi9tv6yz936C8p2sW3EL6gDqUVUUH008YCAyw28AEEC38FeQz/cSgmT2nInLQF8T
 X6Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798622975; x=1799227775;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=amGJammFvEF09a/wBIugRLyikOAV4m+SC1Ycb65hfLA=;
 b=1P1c9oduKdZqChIorCz/YssY4o+vM8qg2s5mhZg8g6T8tc4xFPdvGUah4zEAAAyf2F
 AXRFDjtzof5zaJjX/PnJEzuOeQyvrWhXGPKCDABo5osDCnzjqMH5+KZju+LGqCsHZ37k
 QzPIjmjG5AgcaXPNnDVXOlEdHQ3JTWXZsE8W6ValFnvzj3NpqHAYp2guald35RGg3I5l
 lvIgIb0JbkXGMeLiXk6clH5uSumOj7QIFuixc3oBmXRnUfQou6a0Q2GBU1X+aQ8dA8qB
 d5BmWwezid+0YUDHXM/oPNRn3bLLIZ2osjfs1VLlB7TJWLytp1yhtrQc5d35Vup3oJtg
 QYqg==
X-Forwarded-Encrypted: i=1;
 AL+hErFy8NYd0S8Srbp8zzBddqceVUXrZIjG0E9d5nd7N6+HNfi7pfOdUPtA3tBDa6aSifu4BVPB+mrRKgQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHfpi/hxXe+pKbA5WIp7p/5Ifd96f+qIxPND5kEHeV8Cjb9NEYD
 MWV65mmC1uanlclZwSbqTPag6d77WjeSp9eR3ueWmqjeaxonaE3fVjjh
X-Gm-Gg: AZFdTZdTjr2pT+VtQlXODkO6zTeVVSsxAfqX5dqIp5sr5JgZd/eXA70FtBEsC90WVPP
 c0PdaUcBLK3PnqyEqbpb+IuK+VvmqbtdodaCUqqGqq9z6iLwPL6ISZ2TpyABM951SeZJvjvDpEU
 4pLSfN8331ZlC1m3jPdeEMeGFnYTDtmQFXOAj+wCQ0t6sKbzVzTFVZTiTwecDCbPXbnumwATyu8
 i2glQpLsGT51JxDgycmMkhD4ycMVW5b9n5wXAHY/D8KEal/wZ+M0nwSs45sH1uSWpy3MXUAWgPn
 2DxntKh3Hi1fMf/R3cDB7sOKhNQK9rHxJXEEL/iw/f5ZIOrs8ANijqkBCZWb4wR9p6FhrzWVhIP
 u0TfpYE1p4V9ImqmwAxDNvn2wi6q+O6tn+cFyr1Ws8z7LJ/IoDets5NK3wkLTuOEIxrFK6yxGND
 zcWx234ef755AVcayfcPB1RvBMQX98RWeJGodf2BwxEqeNZGEUSGxw1+wzoZ+QiGrSxBHE5GoHH
 At6bjpXpMFtW7NbJjRHNRkaH0zIf6YHDnL8D/EghcHAhxJYWEUkK+64r0UVOGrIPzhXcL2YRVTf
 YmoxJwQ+X/t0zq+lRl4Oy6n1KpnUowzT8l8=
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id
 d9443c01a7336-2f7abdb1511mr160737985ad.36.1798622974663; 
 Wed, 30 Dec 2026 01:29:34 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7323c9782sm201616455ad.57.2026.12.30.01.29.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:29:34 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4] drm/etnaviv: quiesce GPU and disable IRQ before destroying
 workqueue
Date: Wed, 30 Dec 2026 17:29:28 +0800
Message-ID: <20261230092928.1506460-1-0xbeac@gmail.com>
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
and enable it at the end of etnaviv_gpu_init() once gpu->wq is ready
and the hardware has been initialized while clocked, avoiding any
runtime PM usage in etnaviv_gpu_bind().

During etnaviv_gpu_unbind(), reject new job pushes/runs/hang resets and
stop the scheduler workqueues (drm_sched_wqueue_stop() and
cancel_delayed_work_sync(&gpu->sched.work_tdr)) before quiescing the
GPU so no concurrent submission or event_alloc() can race with teardown.
Then wait briefly for in-flight events to finish (exiting early on MMU
fault), mask VIVS_HI_INTR_ENBL, disable gpu->irq, flush gpu->wq without
restarting the FE, reset the GPU and abort any remaining events on
timeout or fault, and halt the FE before tearing down the scheduler
(with .cancel_job implemented to signal and free pending jobs),
suspending/disabling clocks, resetting gpu->state to
ETNA_GPU_STATE_UNKNOWN for clean rebind, and destroying gpu->wq. Also
ensure clocks are disabled on platform removal if the device remained
runtime-active.

The issue was found with a static analysis tool, confirmed by manual
code review, and reproduced under KASAN in QEMU with mocked hardware
registers.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v4:
- Stop the scheduler workqueues with drm_sched_wqueue_stop() and cancel
  work_tdr before quiescing/aborting events in etnaviv_gpu_unbind(),
  eliminating the race with concurrent work_run_job -> event_alloc()
  and removing the redundant unbinding check from etnaviv_gpu_submit()
  (Sashiko).
- Drop the extra dma_fence_get()/dma_fence_put() refcounting on
  gpu->event[].fence (which raced between irq_handler() and
  etnaviv_gpu_recover_hang()) and let etnaviv_sched_cancel_job() inside
  drm_sched_fini() signal and free remaining job fences once the
  scheduler and IRQ are stopped (Sashiko).
- Move enable_irq(gpu->irq) to the end of etnaviv_gpu_init() (guarded by
  gpu->irq_enabled) and remove the runtime PM resume/autosuspend cycle
  from etnaviv_gpu_bind() so commit 448406eaf6c2 ("drm/etnaviv: avoid
  runtime PM usage in etnaviv_gpu_bind") is preserved and gpu->state is
  not prematurely advanced to ETNA_GPU_STATE_IDENTIFIED; reset
  gpu->state to ETNA_GPU_STATE_UNKNOWN on unbind for clean rebind
  (Sashiko).
- Keep etnaviv_gpu_rpm_suspend()'s idle and credit checks active until
  gpu->irq_enabled is cleared in etnaviv_gpu_quiesce(), and cancel
  sync_point_work with cancel_work_sync() in the suspended fallback
  branch instead of flushing it with clocks off.
- Drop etnaviv_gpu_isolate(), which skipped VIVS_MMUv2_AHB_CONTROL_RESET
  on ETNA_SEC_KERNEL cores and left ISOLATE_GPU | SOFT_RESET latched
  across rebind on platforms without an external reset (Sashiko).
- Use WRITE_ONCE() for gpu->state = ETNA_GPU_STATE_FAULT in
  irq_handler() to pair with READ_ONCE(gpu->state) in
  etnaviv_gpu_quiesce() (Sashiko).
- v3: https://lore.kernel.org/r/20261230064426.1395786-1-0xbeac@gmail.com
- v2: https://lore.kernel.org/r/20261229095335.2923222-1-0xbeac@gmail.com
- v1: https://lore.kernel.org/r/20261229044906.2618216-1-0xbeac@gmail.com

This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/` (x86_64 with
  CONFIG_COMPILE_TEST=y) under both CONFIG_PM=y and CONFIG_PM=n
  (0 warnings), and re-verified under KASAN in QEMU with mocked
  registers (10/10 iterations across idle, in-flight completing, hung
  timeout + cancel_job, power/control=on, and MMU fault + component
  rebind modes, 0 KASAN errors). Not tested on physical Vivante
  hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c   | 148 ++++++++++++++++++++----
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h   |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_sched.c |  28 +++++
 3 files changed, 158 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf528..8ad3de3 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -939,6 +939,9 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
 	etnaviv_gpu_hw_init(gpu);
 	mutex_unlock(&gpu->lock);
 
+	WRITE_ONCE(gpu->irq_enabled, true);
+	enable_irq(gpu->irq);
+
 	pm_runtime_mark_last_busy(gpu->dev);
 	pm_runtime_put_autosuspend(gpu->dev);
 
@@ -1483,7 +1486,8 @@ static void sync_point_worker(struct work_struct *work)
 	event_free(gpu, gpu->sync_point_event);
 
 	/* restart FE last to avoid GPU and IRQ racing against this worker */
-	etnaviv_gpu_start_fe(gpu, addr + 2, 2);
+	if (READ_ONCE(gpu->irq_enabled))
+		etnaviv_gpu_start_fe(gpu, addr + 2, 2);
 }
 
 void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
@@ -1596,8 +1600,9 @@ static irqreturn_t irq_handler(int irq, void *data)
 
 		if (intr & VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION) {
 			dump_mmu_fault(gpu);
-			gpu->state = ETNA_GPU_STATE_FAULT;
-			drm_sched_fault(&gpu->sched);
+			WRITE_ONCE(gpu->state, ETNA_GPU_STATE_FAULT);
+			if (!READ_ONCE(gpu->unbinding))
+				drm_sched_fault(&gpu->sched);
 			intr &= ~VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION;
 		}
 
@@ -1833,6 +1838,10 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	INIT_WORK(&gpu->sync_point_work, sync_point_worker);
 	init_waitqueue_head(&gpu->fence_event);
 
+	mutex_lock(&gpu->sched_lock);
+	WRITE_ONCE(gpu->unbinding, false);
+	mutex_unlock(&gpu->sched_lock);
+
 	priv->gpu[priv->num_gpus++] = gpu;
 
 	return 0;
@@ -1850,27 +1859,119 @@ out_thermal:
 	return ret;
 }
 
+static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
+{
+	unsigned int i;
+
+	lockdep_assert_held(&gpu->lock);
+
+	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
+		struct etnaviv_gem_submit *submit = gpu->event[i].submit;
+
+		gpu->event[i].fence = NULL;
+		gpu->event[i].submit = NULL;
+		gpu->event[i].sync_point = NULL;
+
+		if (submit)
+			etnaviv_submit_put(submit);
+		event_free(gpu, i);
+	}
+}
+
+static void etnaviv_gpu_quiesce(struct etnaviv_gpu *gpu)
+{
+	unsigned long timeout = jiffies + msecs_to_jiffies(1000);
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
+	WRITE_ONCE(gpu->irq_enabled, false);
+	gpu_write(gpu, VIVS_HI_INTR_ENBL, 0);
+	disable_irq(gpu->irq);
+	flush_workqueue(gpu->wq);
+
+	if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) ||
+	    READ_ONCE(gpu->state) == ETNA_GPU_STATE_FAULT) {
+		if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
+		    READ_ONCE(gpu->state) != ETNA_GPU_STATE_FAULT)
+			dev_warn(gpu->dev,
+				 "timed out waiting for GPU events during unbind, resetting\n");
+		mutex_lock(&gpu->lock);
+		etnaviv_hw_reset(gpu);
+		etnaviv_gpu_abort_events(gpu);
+		mutex_unlock(&gpu->lock);
+	}
+
+	etnaviv_gpu_hw_suspend(gpu);
+	gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE);
+}
+
 static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	void *data)
 {
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
+	bool pm_tried = false, pm_held = false;
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
+	mutex_lock(&gpu->sched_lock);
+	WRITE_ONCE(gpu->unbinding, true);
+	mutex_unlock(&gpu->sched_lock);
+
+	drm_sched_wqueue_stop(&gpu->sched);
+	if (READ_ONCE(gpu->irq_enabled))
+		synchronize_irq(gpu->irq);
+	cancel_delayed_work_sync(&gpu->sched.work_tdr);
+	drm_sched_wqueue_stop(&gpu->sched);
+
+	if (READ_ONCE(gpu->irq_enabled)) {
+		if (IS_ENABLED(CONFIG_PM)) {
+			pm_tried = true;
+			pm_held = !pm_runtime_resume_and_get(gpu->dev);
+			if (pm_held || !pm_runtime_status_suspended(gpu->dev)) {
+				etnaviv_gpu_quiesce(gpu);
+			} else {
+				WRITE_ONCE(gpu->irq_enabled, false);
+				disable_irq(gpu->irq);
+				cancel_work_sync(&gpu->sync_point_work);
+				mutex_lock(&gpu->lock);
+				etnaviv_gpu_abort_events(gpu);
+				mutex_unlock(&gpu->lock);
+			}
+		} else {
+			etnaviv_gpu_quiesce(gpu);
+		}
+	}
 
 	etnaviv_sched_fini(gpu);
 
 	if (IS_ENABLED(CONFIG_PM)) {
-		pm_runtime_get_sync(gpu->dev);
-		pm_runtime_put_sync_suspend(gpu->dev);
+		if (pm_held) {
+			pm_runtime_put_sync_suspend(gpu->dev);
+		} else if (!pm_tried &&
+			   !pm_runtime_status_suspended(gpu->dev)) {
+			if (!pm_runtime_resume_and_get(gpu->dev))
+				pm_runtime_put_sync_suspend(gpu->dev);
+		}
 	} else {
 		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
-	if (gpu->mmu_context)
+	gpu->state = ETNA_GPU_STATE_UNKNOWN;
+	destroy_workqueue(gpu->wq);
+
+	if (gpu->mmu_context) {
 		etnaviv_iommu_context_put(gpu->mmu_context);
+		gpu->mmu_context = NULL;
+	}
 
 	etnaviv_cmdbuf_free(&gpu->buffer);
 	etnaviv_iommu_global_fini(gpu);
@@ -1931,7 +2032,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);
@@ -1988,6 +2089,10 @@ static void etnaviv_gpu_platform_remove(struct platform_device *pdev)
 
 	component_del(&pdev->dev, &gpu_ops);
 	pm_runtime_disable(&pdev->dev);
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(&pdev->dev)) {
+		etnaviv_gpu_clk_disable(gpu);
+		pm_runtime_set_suspended(&pdev->dev);
+	}
 
 	mutex_destroy(&gpu->lock);
 	mutex_destroy(&gpu->sched_lock);
@@ -1998,18 +2103,21 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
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
+	if (!READ_ONCE(gpu->unbinding) || READ_ONCE(gpu->irq_enabled)) {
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
index e89d591..f14ddd6 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -150,6 +150,8 @@ struct etnaviv_gpu {
 
 	void __iomem *mmio;
 	int irq;
+	bool unbinding;
+	bool irq_enabled;
 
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

