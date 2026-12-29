Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E979606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxYclFtp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7856910EBB3;
	Tue, 29 Dec 2026 09:53:48 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1885010EBB3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:53:42 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so3649443a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798538021; x=1799142821; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MHNqRJYM8Em3kXng9EyZ5fSP4jyMb7R9nzWko4WghQk=;
 b=RxYclFtpurTXIJM7J+mqea9leDkAlHmM6MKAob9EInPgJLaNZmSBkSgxiAsyJRIZBA
 cbdZSTa8d0li4L9oex74UCObdSVNx9z+cBiQi8bcAcDv/+7OgIAzkcLIIR/5OqIWNGd5
 h5hBgvOj2HO+xgtOtFCJd4hWKjLI17taRRMUTTCst3g3WKn931j6AT1F4Vz8yeBjUzCg
 tHgoF+DSVBdKZUqZzD4x2sT67CRiXuI04kCQzb1U9U/ZeuYpJLWfooduHTzBkXov0va9
 QjCdUM1ZMjSWYgfVnVJdJZeIcWKw4E4XK23y/gO/VDLRqdJ//giI+GaAP7t/6v02b26V
 AZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798538021; x=1799142821;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MHNqRJYM8Em3kXng9EyZ5fSP4jyMb7R9nzWko4WghQk=;
 b=kPo401/wOpSkPYC+8qhqZBWgQq3RJ/cFk/hwywlFBtPcpVbw7lH6GtnpVBucSicyXS
 UhPeJ0Qug6sf4lpx19XPWRgfFgSXxSmjPgXoUD+Pkl5+G8HZktju8Rk4/5dGalyrvRLq
 ATGuz7BimQK+Pla96NuZWBRboW9+Df+GYukALrn06deq1XkcUZL9bRm2tKTfWLl3Fk/+
 X5DdbsZSrJtSactWZLwQ/v8Nv7SssPCxMXGf21iBsE6OHTigeBGvRx3/s/C+BWRPtSFg
 mtRND5m6SvBXZpTGgnl9KjQNheMB3OBSsNM9InDJ4L7UlP3Cfuy3WyalmZtxgnSbQcqo
 IBuA==
X-Forwarded-Encrypted: i=1;
 AL+hErF3ICaF+b0LXXhFIE+y05XywcLE84Q4eLnQ+IuYUFnkW1n3cv/L7fJwGkwD0bvx0fGTgihx/3vsLkQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFgc4NKz4bOgohXc4zH6szqrVJvyp4T4pZWdgS8LPR7ixA3z7kf
 Q7ibtFGaKExvKg72ghrHJWjZGjorwwsg3DC0ZnzYLg9ExIxSDKrBtqCq
X-Gm-Gg: AZFdTZfwi4JVF8Nhys4kW61NNKDohBXRWqe+21Vw4L7OYFF2PAdJLxT+RSURjTCs79T
 nePFwDkK8z7I2XfqRAsb0WltaTrMX6QOqTAXWKYniFDvk1IDxNkR9mdS7upjesQs0yAy6Jn9EU/
 foJ09AFlWLePb4kQ4ykbiLN+ReV6/QvfayBKscZ/6yydZm/0CCzIC+h2TlyIQByNc00maeACBWU
 3XjVvcpFoYNMFEjerz/FRo/6c6svQvGmrof0CWWWx6+7gYnoShPtJF3WfYtFbYdYsxQZAojwE6z
 sNoFxriHuJMSwvMUO4U59f096pytkGtHf+0AqWHA5AFllANB2bXJ3aPHmDHKP56ELJbs2Z2ZRSj
 p/ttx6LhDBooIBC6BjuP/PwLwjiFWdq2swxNIj+UHH1jPQtGs0l/R6Xdi+FO+GIBiTK3e2igOZQ
 FrmSLc6Q6QPsTenpKxtiH0lir58jHKCS7brz9+YMmgqrt0xUHCSQ3T0PM/2eI3kRLJL4Y57mgz8
 Q1SLZ5UO9nv2xA9qF7ii3Icr4C9dbBYOLixvgjpAa4X1wfh5zsyO3KuysiWnStHzP3+kWZv9F8X
 k/eKSwDx9/64C7ryLE9WRcu3tUimPxZTPHT7XgyJ+kEVlP5Y9RojX1ahtKt2iTFz
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id
 98e67ed59e1d1-3bbbb44de22mr16770897a91.19.1798538021296; 
 Tue, 29 Dec 2026 01:53:41 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7c841951sm46583345a91.14.2026.12.29.01.53.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 01:53:40 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] drm/etnaviv: quiesce GPU and disable IRQ before destroying
 workqueue
Date: Tue, 29 Dec 2026 17:53:35 +0800
Message-ID: <20261229095335.2923222-1-0xbeac@gmail.com>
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
and enable it at the end of etnaviv_gpu_bind() once gpu->wq is ready.
In etnaviv_gpu_unbind(), stop irq_handler() from re-arming scheduler
timeout work via drm_sched_fault() and call etnaviv_sched_fini(), then
wait (bounded by a timeout) with gpu->irq still enabled for active
events in gpu->event_bitmap to complete so completion interrupts can
release event_alloc() runtime PM references and scheduler credits.
Disable the IRQ and flush gpu->wq before halting the GPU with
etnaviv_gpu_hw_suspend() (also covering power/control=on where runtime
suspend does not run) in both CONFIG_PM and !CONFIG_PM builds,
resetting the GPU and aborting any remaining events if the wait times
out or the GPU faulted so suspend can halt the GPU and disable clocks,
and destroy gpu->wq only afterward.

The issue was found with an experimental static analysis tool we are
developing, confirmed by manual code review, and reproduced under KASAN
in QEMU with mocked hardware registers.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Guard drm_sched_fault() with gpu->unbinding and synchronize_irq()
  before etnaviv_sched_fini() so an MMU fault cannot re-arm scheduler
  timeout work after the scheduler is torn down.
- Wait up to 1s with gpu->irq enabled for active events in
  gpu->event_bitmap to complete so in-flight jobs can release
  event_alloc() runtime PM references and scheduler credits before
  suspend.
- Disable gpu->irq, flush gpu->wq, and call etnaviv_gpu_hw_suspend()
  explicitly (also halting the FE when power/control=on pins runtime PM
  active) before suspend/clock disable in both CONFIG_PM and !CONFIG_PM
  builds, resetting the GPU and aborting remaining events (signaling
  fences with -ECANCELED and dropping submit/PM references) on timeout
  or fault, and destroy gpu->wq only afterward.
- Describe how the issue was found and verified.

v1: https://lore.kernel.org/r/20261229044906.2618216-1-0xbeac@gmail.com

This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/etnaviv_gpu.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN
  QEMU guest using an out-of-tree test module with mocked GPU
  registers, and verified 10/10 iterations pass cleanly across idle
  unbind, in-flight job completion, hung-job timeout recovery, and
  power/control=on (pm_runtime_forbid) scenarios. Not tested on
  physical Vivante GPU hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 74 ++++++++++++++++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h |  1 +
 2 files changed, 69 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf528..18c12f6 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1597,7 +1597,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 		if (intr & VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION) {
 			dump_mmu_fault(gpu);
 			gpu->state = ETNA_GPU_STATE_FAULT;
-			drm_sched_fault(&gpu->sched);
+			if (!READ_ONCE(gpu->unbinding))
+				drm_sched_fault(&gpu->sched);
 			intr &= ~VIVS_HI_INTR_ACKNOWLEDGE_MMU_EXCEPTION;
 		}
 
@@ -1834,6 +1835,8 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	init_waitqueue_head(&gpu->fence_event);
 
 	priv->gpu[priv->num_gpus++] = gpu;
+	WRITE_ONCE(gpu->unbinding, false);
+	enable_irq(gpu->irq);
 
 	return 0;
 
@@ -1850,6 +1853,55 @@ out_thermal:
 	return ret;
 }
 
+static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
+{
+	unsigned int i;
+
+	for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
+		struct dma_fence *fence = gpu->event[i].fence;
+
+		gpu->event[i].fence = NULL;
+		if (fence) {
+			dma_fence_set_error(fence, -ECANCELED);
+			dma_fence_signal(fence);
+		}
+		if (gpu->event[i].submit) {
+			etnaviv_submit_put(gpu->event[i].submit);
+			gpu->event[i].submit = NULL;
+		}
+		gpu->event[i].sync_point = NULL;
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
+	 * runtime PM references and scheduler credits.
+	 */
+	while (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) &&
+	       time_is_after_jiffies(timeout))
+		usleep_range(1000, 2000);
+
+	disable_irq(gpu->irq);
+	flush_workqueue(gpu->wq);
+
+	if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS) ||
+	    gpu->state == ETNA_GPU_STATE_FAULT) {
+		if (!bitmap_empty(gpu->event_bitmap, ETNA_NR_EVENTS))
+			dev_warn(gpu->dev,
+				 "timed out waiting for GPU events during unbind, resetting\n");
+		mutex_lock(&gpu->lock);
+		etnaviv_hw_reset(gpu);
+		mutex_unlock(&gpu->lock);
+		etnaviv_gpu_abort_events(gpu);
+	}
+}
+
 static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	void *data)
 {
@@ -1857,18 +1909,28 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
-
+	WRITE_ONCE(gpu->unbinding, true);
+	synchronize_irq(gpu->irq);
 	etnaviv_sched_fini(gpu);
 
 	if (IS_ENABLED(CONFIG_PM)) {
-		pm_runtime_get_sync(gpu->dev);
-		pm_runtime_put_sync_suspend(gpu->dev);
+		if (!pm_runtime_resume_and_get(gpu->dev)) {
+			etnaviv_gpu_quiesce(gpu);
+			etnaviv_gpu_hw_suspend(gpu);
+			pm_runtime_put_sync_suspend(gpu->dev);
+		} else {
+			disable_irq(gpu->irq);
+			cancel_work_sync(&gpu->sync_point_work);
+			etnaviv_gpu_abort_events(gpu);
+		}
 	} else {
+		etnaviv_gpu_quiesce(gpu);
 		etnaviv_gpu_hw_suspend(gpu);
 		etnaviv_gpu_clk_disable(gpu);
 	}
 
+	destroy_workqueue(gpu->wq);
+
 	if (gpu->mmu_context)
 		etnaviv_iommu_context_put(gpu->mmu_context);
 
@@ -1931,7 +1993,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591..f8242ba 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -150,6 +150,7 @@ struct etnaviv_gpu {
 
 	void __iomem *mmio;
 	int irq;
+	bool unbinding;
 
 	struct etnaviv_iommu_context *mmu_context;
 	unsigned int flush_seq;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

