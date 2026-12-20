Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C121606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 22:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJrz4uxU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD08A10ED1B;
	Sun, 20 Dec 2026 22:14:05 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0906410ED4C
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 22:13:42 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bd8494aa62so32517435e9.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797804820; x=1798409620; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lSZ9ZohlLCt/VWb/4o/BwxSJtt7ubqw6ceXEMxMpo5U=;
 b=dJrz4uxUqIYGqZOdeSx4GpWwS/726UqpO9WK+xX8waWidCJkudePQu6IL7dkWK/8kf
 uR3Foi8bOOyKD8+vkkzI4gyFGnaPAQdqaFcVn+Tx+CFYeVloFjLZuM3wpXJCU4z3jMfj
 bvj9e8JfwhEBgi/wUislPv4tPIpqm6rD4OLxLIbNZiEfCX/JyUmXjwO9EYexpcbfvwxl
 J3xg68OVyC9VR8oVwkjfgQzVr2Jop/RAB0HtalBBeycHJDErzBHSL2cRXVwq5FFP8J+V
 NADYfLXzDbKLk+r9zGrluwXPhqZYYopUOdqlAyPL+SmTXv592uTCSze041iYx1bYqRgS
 +W4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797804820; x=1798409620;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lSZ9ZohlLCt/VWb/4o/BwxSJtt7ubqw6ceXEMxMpo5U=;
 b=Ja4/kKOvvpf0Tq6SPrTQeW5q3+DuwqrrKX+jxTLMQgPwIFIhNK/uKAvKaUAfhgvCAs
 AnmDiswTe7EKfsXvRTgD+15gbI/qMcdUAn7F/VICvKzgSPnZUX61/cD/mOIighGIGVgF
 aNiB7r8XWMg0cAF1+k+dMGnuuERwBSa6M89NpV8pWyIxroRY1i3ADQ3aO5mq5Y13JydZ
 ExcdogQ3pWUbVEWn8o02dmyNhdBoaCRuDhgfag9mnFma2zAS3AyAOpqJmn5h4HETE8FD
 GrJp0jWiDeOfYvbTvTzH7Ygk3dDVcH7nH5QX+P1QJAuYJtxE5PfgwNxylDf0ZnC8TD5L
 egqg==
X-Forwarded-Encrypted: i=1;
 AL+hErEBHIHqIjkeV5DBQ1eacEPLZFAo9i8eiQqJbmJRYW9ZiEvbStShI3o4yH1EjkRlZlFJ7Vvry1NYXBo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBM11faiF2tU5eVTun+eiIH5RoYnG6MSWs2w110C5RBrDi78ry
 nXDPGnvbkW9NyZBDnD6nvKfgi342uZpMZIvqai91OOvLPUY8Gwr29UUb
X-Gm-Gg: AZFdTZeI57SjJvuJKgDvCBYqLNxA1YXdfbVN/i3aJMEUKr3ZxmwkpZzFd+ksPcMHCCJ
 PUcf+oYr856Vx1BYN2IdpGCZciZfMewzru0v2s4ZOa3j47CKddLQ995Tt7Du4cmQGb24SD7XLZO
 9GN9ImIYmD9niL10WpJ4Z05YsHLLYjNm8lE4QKbEl5lGv/8HD5eegxwlWPmkOzJ+7N3JynDbsGv
 JB86hDvbGQAAG3ksJXfbGgQrxRO+roKg+5XXZnf8y8gjtMbRUZCom7xgvonM+/ZkQ4c5IEhSa9Z
 KBwJHaiTtWRvV+jP1UlrhQ1cQo1IvHNDxiMLhFf25vF2yL6WlHkT2ZjzL/K4j03NqW8LL0Laxc3
 T/gyoRgqyMIQ1pSr5F+DSQlPLuUO6peegJj88qCfciu1UCnS3ENqToywCQfSdQed1fMVzjsmfZj
 KNsh9M53UdeBoM5WZhz83oG+xEM6TvH+ZDCiwvFAYQ1khSmtdlU/U4KYT8fxh4gJt9ChTYD9Vf8
 3kRmS9UyDPET9NLdHYkoaBrtC+8yd5ws8pJffxH818j5vWruUDZNWhk62VLjZen/0uJ42yaihYR
 GunjNPjEsz48+kTWu+c+dSfotfQ2AhloRWyV+l8wn+9mN8x/snGHL758D4RTcKTKoRIL/cc/tQY
 Sidmpvrv3fm7y4OgKRIxyF9kkVxmECW9qJKiiyWcHFZ4Z233klNk5PHwZZisORqF4O+D89EE3
X-Received: by 2002:a05:600c:a085:b0:4bd:8751:8a59 with SMTP id
 5b1f17b1804b1-4bdb2557a8dmr88126255e9.18.1797804820229; 
 Sun, 20 Dec 2026 14:13:40 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 14:13:39 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:19 +0100
Subject: [PATCH v3 9/9] drm/etnaviv: Add an ioctl to read back the clock
 rate of jobs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-9-87db5bb351af@igalia.com>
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
 Christian Gmeiner <cgmeiner@igalia.com>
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

Userspace that converts GPU cycle counts to time needs the core clock
rate a job ran at. The trace event has this information, but only a
privileged tracer can read it.

Keep the last 256 jobs of a file per pipe in a ring buffer, 14 KiB per
file and pipe. A record has the fence of the job, the time it was queued
to the GPU, the time it was done and the core clock rate it ran at. The
IRQ handler writes the record right before it signals the fence, so a
reader that waited for the fence finds it. As the clock only changes
between jobs, the rate at that point is the rate of the job. The ring is
allocated on the first ioctl call, so files that never call it pay
nothing.

Add an ioctl that returns the records newer than a given sequence
number. It also returns the newest sequence number the kernel has, so
a reader knows when to call again. A reader that has fallen behind
sees a gap in the sequence numbers. The caller passes the size of its
record struct, so the record can grow later without a new ioctl.

Bump the minor version so userspace can check for the ioctl.

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/Makefile              |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_drv.c         |  21 +++-
 drivers/gpu/drm/etnaviv/etnaviv_drv.h         |   2 +
 drivers/gpu/drm/etnaviv/etnaviv_gem.h         |   1 +
 drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c  |   4 +
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c         |  39 ++++++-
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h         |   3 +
 drivers/gpu/drm/etnaviv/etnaviv_job_history.c | 158 ++++++++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_job_history.h |  24 ++++
 include/uapi/drm/etnaviv_drm.h                |  49 +++++++-
 10 files changed, 297 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/Makefile b/drivers/gpu/drm/etnaviv/Makefile
index 4fb9b83f2808..e2051ea33a39 100644
--- a/drivers/gpu/drm/etnaviv/Makefile
+++ b/drivers/gpu/drm/etnaviv/Makefile
@@ -10,6 +10,7 @@ etnaviv-y := \
 	etnaviv_gem.o \
 	etnaviv_gpu.o \
 	etnaviv_hwdb.o \
+	etnaviv_job_history.o \
 	etnaviv_iommu_v2.o \
 	etnaviv_iommu.o \
 	etnaviv_mmu.o \
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
index ec1352c1b09f..15bebd8d1109 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -23,6 +23,7 @@
 #include "etnaviv_drv.h"
 #include "etnaviv_gpu.h"
 #include "etnaviv_gem.h"
+#include "etnaviv_job_history.h"
 #include "etnaviv_mmu.h"
 #include "etnaviv_perfmon.h"
 
@@ -114,6 +115,8 @@ static void etnaviv_postclose(struct drm_device *dev, struct drm_file *file)
 
 		if (gpu)
 			drm_sched_entity_destroy(&ctx->sched_entity[i]);
+
+		etnaviv_job_history_put(ctx->job_history[i]);
 	}
 
 	etnaviv_iommu_context_put(ctx->mmu);
@@ -473,6 +476,21 @@ static int etnaviv_ioctl_pm_query_sig(struct drm_device *dev, void *data,
 	return etnaviv_pm_query_sig(gpu, args);
 }
 
+static int etnaviv_ioctl_job_history(struct drm_device *dev, void *data,
+	struct drm_file *file)
+{
+	struct etnaviv_drm_private *priv = dev->dev_private;
+	struct drm_etnaviv_job_history *args = data;
+
+	if (args->pipe >= ETNA_MAX_PIPES)
+		return -EINVAL;
+
+	if (!priv->gpu[args->pipe])
+		return -ENXIO;
+
+	return etnaviv_job_history_read(file->driver_priv, args);
+}
+
 static const struct drm_ioctl_desc etnaviv_ioctls[] = {
 #define ETNA_IOCTL(n, func, flags) \
 	DRM_IOCTL_DEF_DRV(ETNAVIV_##n, etnaviv_ioctl_##func, flags)
@@ -487,6 +505,7 @@ static const struct drm_ioctl_desc etnaviv_ioctls[] = {
 	ETNA_IOCTL(GEM_WAIT,     gem_wait,     DRM_RENDER_ALLOW),
 	ETNA_IOCTL(PM_QUERY_DOM, pm_query_dom, DRM_RENDER_ALLOW),
 	ETNA_IOCTL(PM_QUERY_SIG, pm_query_sig, DRM_RENDER_ALLOW),
+	ETNA_IOCTL(JOB_HISTORY,  job_history,  DRM_RENDER_ALLOW),
 };
 
 static void etnaviv_show_fdinfo(struct drm_printer *p, struct drm_file *file)
@@ -515,7 +534,7 @@ static const struct drm_driver etnaviv_drm_driver = {
 	.name               = "etnaviv",
 	.desc               = "etnaviv DRM",
 	.major              = 1,
-	.minor              = 4,
+	.minor              = 5,
 };
 
 /*
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.h b/drivers/gpu/drm/etnaviv/etnaviv_drv.h
index 55a9e745604d..fb28d5554596 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.h
@@ -25,6 +25,7 @@ struct etnaviv_mmu;
 struct etnaviv_gem_object;
 struct etnaviv_gem_submit;
 struct etnaviv_iommu_global;
+struct etnaviv_job_history;
 
 #define ETNAVIV_SOFTPIN_START_ADDRESS	SZ_4M /* must be >= SUBALLOC_SIZE */
 
@@ -32,6 +33,7 @@ struct etnaviv_file_private {
 	int id;
 	struct etnaviv_iommu_context	*mmu;
 	struct drm_sched_entity		sched_entity[ETNA_MAX_PIPES];
+	struct etnaviv_job_history	*job_history[ETNA_MAX_PIPES];
 };
 
 struct etnaviv_drm_private {
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gem.h b/drivers/gpu/drm/etnaviv/etnaviv_gem.h
index e5ee82a0674c..973293680df2 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gem.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gem.h
@@ -93,6 +93,7 @@ struct etnaviv_gem_submit {
 	struct drm_sched_job sched_job;
 	struct kref refcount;
 	struct etnaviv_file_private *ctx;
+	struct etnaviv_job_history *job_history;
 	struct etnaviv_gpu *gpu;
 	struct etnaviv_iommu_context *mmu_context, *prev_mmu_context;
 	struct dma_fence *out_fence;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c b/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
index 1a77a09b3377..3f220b3800ce 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gem_submit.c
@@ -16,6 +16,7 @@
 #include "etnaviv_drv.h"
 #include "etnaviv_gpu.h"
 #include "etnaviv_gem.h"
+#include "etnaviv_job_history.h"
 #include "etnaviv_perfmon.h"
 #include "etnaviv_sched.h"
 
@@ -398,6 +399,8 @@ static void submit_cleanup(struct kref *kref)
 
 	put_pid(submit->pid);
 
+	etnaviv_job_history_put(submit->job_history);
+
 	kfree(submit->pmrs);
 	kfree(submit);
 }
@@ -527,6 +530,7 @@ int etnaviv_ioctl_gem_submit(struct drm_device *dev, void *data,
 		goto err_submit_put;
 
 	submit->ctx = file->driver_priv;
+	submit->job_history = etnaviv_job_history_lookup(ctx, args->pipe);
 	submit->mmu_context = etnaviv_iommu_context_get(submit->ctx->mmu);
 	submit->exec_state = args->exec_state;
 	submit->flags = args->flags;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 720057bb1377..0f521cb59ebb 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -22,6 +22,7 @@
 #include "etnaviv_flop_reset.h"
 #include "etnaviv_gpu.h"
 #include "etnaviv_gem.h"
+#include "etnaviv_job_history.h"
 #include "etnaviv_mmu.h"
 #include "etnaviv_perfmon.h"
 #include "etnaviv_sched.h"
@@ -523,7 +524,7 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
 			     gpu->base_rate_shader >> gpu->freq_scale);
 		/* a rate read back may call firmware, do it only on a change */
 		if (!gpu->core_rate || scaled)
-			gpu->core_rate = clk_get_rate(gpu->clk_core);
+			WRITE_ONCE(gpu->core_rate, clk_get_rate(gpu->clk_core));
 	} else {
 		unsigned int fscale = 1 << (6 - gpu->freq_scale);
 		u32 clock = gpu_read(gpu, VIVS_HI_CLOCK_CONTROL);
@@ -532,7 +533,8 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
 		clock |= VIVS_HI_CLOCK_CONTROL_FSCALE_VAL(fscale);
 		etnaviv_gpu_load_clock(gpu, clock);
 		end_ns = ktime_get_ns();
-		gpu->core_rate = gpu->base_rate_core >> gpu->freq_scale;
+		WRITE_ONCE(gpu->core_rate,
+			   gpu->base_rate_core >> gpu->freq_scale);
 	}
 
 	if (rate_before != gpu->core_rate)
@@ -1301,6 +1303,7 @@ static void event_free(struct etnaviv_gpu *gpu, unsigned int event)
 		dev_warn(gpu->dev, "event %u is already marked as free",
 			 event);
 	} else {
+		etnaviv_job_history_put(gpu->event[event].job_history);
 		clear_bit(event, gpu->event_bitmap);
 		complete(&gpu->event_free);
 	}
@@ -1520,6 +1523,15 @@ struct dma_fence *etnaviv_gpu_submit(struct etnaviv_gem_submit *submit)
 		etnaviv_sync_point_queue(gpu, event[1]);
 	}
 
+	if (submit->job_history) {
+		struct etnaviv_event *job_event = &gpu->event[event[0]];
+
+		job_event->job_history =
+			etnaviv_job_history_get(submit->job_history);
+		job_event->start_ns = ktime_get_ns();
+		job_event->user_fence = submit->out_fence_id;
+	}
+
 	gpu->event[event[0]].fence = gpu_fence;
 	submit->cmdbuf.user_size = submit->cmdbuf.size - 8;
 	etnaviv_buffer_queue(gpu, submit->exec_state, submit->mmu_context,
@@ -1645,6 +1657,23 @@ static void dump_mmu_fault(struct etnaviv_gpu *gpu)
 	}
 }
 
+static void etnaviv_event_record(const struct etnaviv_event *event,
+				 unsigned long core_rate, ktime_t now)
+{
+	struct drm_etnaviv_job_record record;
+
+	if (!event->job_history)
+		return;
+
+	record = (struct drm_etnaviv_job_record){
+		.start_ns = event->start_ns,
+		.end_ns = ktime_to_ns(now),
+		.core_rate = core_rate,
+		.fence = event->user_fence,
+	};
+	etnaviv_job_history_add(event->job_history, &record);
+}
+
 static irqreturn_t irq_handler(int irq, void *data)
 {
 	struct etnaviv_gpu *gpu = data;
@@ -1653,6 +1682,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 	u32 intr = gpu_read(gpu, VIVS_HI_INTR_ACKNOWLEDGE);
 
 	if (intr != 0) {
+		/* read before a sync point worker queued below changes it */
+		unsigned long core_rate = READ_ONCE(gpu->core_rate);
 		ktime_t now = ktime_get();
 		int event;
 
@@ -1703,6 +1734,8 @@ static irqreturn_t irq_handler(int irq, void *data)
 			 */
 			if (fence_after(fence->seqno, gpu->completed_fence))
 				gpu->completed_fence = fence->seqno;
+			/* a reader that waited for the fence finds the record */
+			etnaviv_event_record(&gpu->event[event], core_rate, now);
 			dma_fence_signal_timestamp(fence, now);
 
 			event_free(gpu, event);
@@ -1964,7 +1997,7 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
 
-	gpu->core_rate = 0;
+	WRITE_ONCE(gpu->core_rate, 0);
 
 	mutex_unlock(&gpu->lock);
 }
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index b9fbaeaf28f4..1f1c8058a49b 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -86,6 +86,9 @@ enum etnaviv_sec_mode {
 struct etnaviv_event {
 	struct dma_fence *fence;
 	struct etnaviv_gem_submit *submit;
+	struct etnaviv_job_history *job_history;
+	u64 start_ns;
+	u32 user_fence;
 
 	void (*sync_point)(struct etnaviv_gpu *gpu, struct etnaviv_event *event);
 };
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_job_history.c b/drivers/gpu/drm/etnaviv/etnaviv_job_history.c
new file mode 100644
index 000000000000..01484baa1d39
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_job_history.c
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#include <linux/kref.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/uaccess.h>
+
+#include "etnaviv_drv.h"
+#include "etnaviv_job_history.h"
+
+#define ETNA_NR_JOB_RECORDS 256
+
+struct etnaviv_job_history {
+	struct kref refcount;
+
+	/* protects seq and records, taken in the IRQ handler */
+	spinlock_t lock;
+	u64 seq;
+	struct drm_etnaviv_job_record records[ETNA_NR_JOB_RECORDS];
+};
+
+struct etnaviv_job_history *
+etnaviv_job_history_lookup(struct etnaviv_file_private *ctx, unsigned int pipe)
+{
+	/* pairs with the cmpxchg_release(..) in etnaviv_job_history_create(..) */
+	return etnaviv_job_history_get(smp_load_acquire(&ctx->job_history[pipe]));
+}
+
+struct etnaviv_job_history *
+etnaviv_job_history_get(struct etnaviv_job_history *history)
+{
+	if (history)
+		kref_get(&history->refcount);
+
+	return history;
+}
+
+static void etnaviv_job_history_release(struct kref *kref)
+{
+	struct etnaviv_job_history *history =
+		container_of(kref, struct etnaviv_job_history, refcount);
+
+	kfree(history);
+}
+
+void etnaviv_job_history_put(struct etnaviv_job_history *history)
+{
+	if (history)
+		kref_put(&history->refcount, etnaviv_job_history_release);
+}
+
+void etnaviv_job_history_add(struct etnaviv_job_history *history,
+			     struct drm_etnaviv_job_record *record)
+{
+	spin_lock(&history->lock);
+	record->seq = ++history->seq;
+	history->records[record->seq % ETNA_NR_JOB_RECORDS] = *record;
+	spin_unlock(&history->lock);
+}
+
+/* the history of a file and pipe is allocated on the first read */
+static struct etnaviv_job_history *
+etnaviv_job_history_create(struct etnaviv_file_private *ctx, unsigned int pipe)
+{
+	struct etnaviv_job_history *history, *old;
+
+	/* pairs with the cmpxchg_release(..) below */
+	history = smp_load_acquire(&ctx->job_history[pipe]);
+	if (history)
+		return history;
+
+	history = kzalloc_obj(*history);
+	if (!history)
+		return NULL;
+
+	kref_init(&history->refcount);
+	spin_lock_init(&history->lock);
+
+	old = cmpxchg_release(&ctx->job_history[pipe], NULL, history);
+	if (old) {
+		etnaviv_job_history_put(history);
+		return old;
+	}
+
+	return history;
+}
+
+static u64 etnaviv_job_history_oldest(u64 last)
+{
+	if (last > ETNA_NR_JOB_RECORDS)
+		return last - ETNA_NR_JOB_RECORDS + 1;
+
+	return 1;
+}
+
+int etnaviv_job_history_read(struct etnaviv_file_private *ctx,
+			     struct drm_etnaviv_job_history *args)
+{
+	struct etnaviv_job_history *history;
+	struct drm_etnaviv_job_record record;
+	u64 last, start;
+	u32 size, n = 0, i;
+
+	if (args->flags)
+		return -EINVAL;
+
+	/* records can grow, a reader gets the part of each one it knows */
+	if (args->record_size <
+	    offsetofend(struct drm_etnaviv_job_record, reserved) ||
+	    args->record_size > SZ_4K)
+		return -EINVAL;
+	size = min_t(u32, args->record_size,
+		     sizeof(struct drm_etnaviv_job_record));
+
+	history = etnaviv_job_history_create(ctx, args->pipe);
+	if (!history)
+		return -ENOMEM;
+
+	spin_lock_irq(&history->lock);
+	last = history->seq;
+	if (args->since_seq < last) {
+		start = max(args->since_seq + 1, etnaviv_job_history_oldest(last));
+		n = min_t(u64, last - start + 1, args->count);
+		/* the next record overwrites the oldest one, read it with seq */
+		record = history->records[start % ETNA_NR_JOB_RECORDS];
+	}
+	spin_unlock_irq(&history->lock);
+
+	for (i = 0; i < n; i++) {
+		void __user *dst = u64_to_user_ptr(args->records +
+						   (u64)i * args->record_size);
+
+		if (i) {
+			spin_lock_irq(&history->lock);
+			record = history->records[(start + i) %
+						  ETNA_NR_JOB_RECORDS];
+			spin_unlock_irq(&history->lock);
+
+			/* overwritten since seq was read */
+			if (record.seq != start + i)
+				break;
+		}
+
+		if (copy_struct_to_user(dst, args->record_size, &record,
+					sizeof(record), NULL))
+			return -EFAULT;
+	}
+
+	args->count = i;
+	args->record_size = size;
+	args->last_seq = last;
+
+	return 0;
+}
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_job_history.h b/drivers/gpu/drm/etnaviv/etnaviv_job_history.h
new file mode 100644
index 000000000000..7a89ee512515
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_job_history.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#ifndef __ETNAVIV_JOB_HISTORY_H__
+#define __ETNAVIV_JOB_HISTORY_H__
+
+struct drm_etnaviv_job_history;
+struct drm_etnaviv_job_record;
+struct etnaviv_file_private;
+struct etnaviv_job_history;
+
+struct etnaviv_job_history *
+etnaviv_job_history_lookup(struct etnaviv_file_private *ctx, unsigned int pipe);
+struct etnaviv_job_history *
+etnaviv_job_history_get(struct etnaviv_job_history *history);
+void etnaviv_job_history_put(struct etnaviv_job_history *history);
+void etnaviv_job_history_add(struct etnaviv_job_history *history,
+			     struct drm_etnaviv_job_record *record);
+int etnaviv_job_history_read(struct etnaviv_file_private *ctx,
+			     struct drm_etnaviv_job_history *args);
+
+#endif /* __ETNAVIV_JOB_HISTORY_H__ */
diff --git a/include/uapi/drm/etnaviv_drm.h b/include/uapi/drm/etnaviv_drm.h
index af024d90453d..23fdb19bb303 100644
--- a/include/uapi/drm/etnaviv_drm.h
+++ b/include/uapi/drm/etnaviv_drm.h
@@ -265,6 +265,51 @@ struct drm_etnaviv_pm_signal {
 	char  name[64];   /* out, name of domain */
 };
 
+/*
+ * The kernel records the jobs of a file that are done, per pipe. The core
+ * clock only changes between jobs, so a job runs at a single rate. Userspace
+ * that converts GPU cycle counts to time finds its job by the fence.
+ *
+ * A record is written before the out fence of the job signals, so a reader
+ * that waited for the fence finds it. A job that hangs or does not run has
+ * no record.
+ *
+ * Recording starts with the first DRM_IOCTL_ETNAVIV_JOB_HISTORY call of a
+ * file for a pipe, a call with count 0 only starts it. The kernel keeps the
+ * last 256 records.
+ *
+ * DRM_IOCTL_ETNAVIV_JOB_HISTORY returns the records after since_seq, oldest
+ * first. It can return fewer than requested even if more exist, call it again
+ * until the last returned seq reaches last_seq. A reader that fell behind
+ * sees a gap between since_seq and the first seq returned. Jobs that are done
+ * in the same interrupt have the same end_ns and no defined order.
+ *
+ * record_size is the stride of the records array, at least the size of the
+ * record below and at most 4096. So that the record can grow, the kernel
+ * copies the smaller of record_size and its own record size to each element,
+ * sets the rest of a larger element to zero and returns the copied size in
+ * record_size.
+ */
+struct drm_etnaviv_job_record {
+	__u64 seq;         /* increments by one per record, starts at 1 */
+	__u64 start_ns;    /* CLOCK_MONOTONIC when the job was queued to the GPU */
+	__u64 end_ns;      /* CLOCK_MONOTONIC when the job was done */
+	__u64 core_rate;   /* core clock rate during the job in Hz */
+	__u32 fence;       /* fence returned by DRM_IOCTL_ETNAVIV_GEM_SUBMIT */
+	__u32 flags;       /* out, zero */
+	__u64 reserved[2]; /* out, zero */
+};
+
+struct drm_etnaviv_job_history {
+	__u32 pipe;        /* in */
+	__u32 count;       /* in, capacity of records, out, records returned */
+	__u32 record_size; /* in, stride of records, out, bytes written each */
+	__u32 flags;       /* in, must be zero */
+	__u64 since_seq;   /* in, return records with seq > since_seq */
+	__u64 last_seq;    /* out, newest record */
+	__u64 records;     /* in, pointer to struct drm_etnaviv_job_record */
+};
+
 #define DRM_ETNAVIV_GET_PARAM          0x00
 /* placeholder:
 #define DRM_ETNAVIV_SET_PARAM          0x01
@@ -279,7 +324,8 @@ struct drm_etnaviv_pm_signal {
 #define DRM_ETNAVIV_GEM_WAIT           0x09
 #define DRM_ETNAVIV_PM_QUERY_DOM       0x0a
 #define DRM_ETNAVIV_PM_QUERY_SIG       0x0b
-#define DRM_ETNAVIV_NUM_IOCTLS         0x0c
+#define DRM_ETNAVIV_JOB_HISTORY        0x0c
+#define DRM_ETNAVIV_NUM_IOCTLS         0x0d
 
 #define DRM_IOCTL_ETNAVIV_GET_PARAM    DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_GET_PARAM, struct drm_etnaviv_param)
 #define DRM_IOCTL_ETNAVIV_GEM_NEW      DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_GEM_NEW, struct drm_etnaviv_gem_new)
@@ -292,6 +338,7 @@ struct drm_etnaviv_pm_signal {
 #define DRM_IOCTL_ETNAVIV_GEM_WAIT     DRM_IOW(DRM_COMMAND_BASE + DRM_ETNAVIV_GEM_WAIT, struct drm_etnaviv_gem_wait)
 #define DRM_IOCTL_ETNAVIV_PM_QUERY_DOM DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_PM_QUERY_DOM, struct drm_etnaviv_pm_domain)
 #define DRM_IOCTL_ETNAVIV_PM_QUERY_SIG DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_PM_QUERY_SIG, struct drm_etnaviv_pm_signal)
+#define DRM_IOCTL_ETNAVIV_JOB_HISTORY  DRM_IOWR(DRM_COMMAND_BASE + DRM_ETNAVIV_JOB_HISTORY, struct drm_etnaviv_job_history)
 
 #if defined(__cplusplus)
 }

-- 
2.56.1

