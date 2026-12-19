Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522FD606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDLhAhgC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93CAE10EC65;
	Sat, 19 Dec 2026 21:40:02 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B67710EC5A
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:39:38 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so28377765e9.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797716377; x=1798321177; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TmCFXKlWfseYF/rqFJ4oEovKIh8A32rgGaGZeWyK7w4=;
 b=KDLhAhgCvAObmtGOFfSSjC6bqfUcP0501to2IqyC2gZeyvX1njlms8r89u0/BslvCv
 DCoJVi+FX4i1QpbOX0AWhk0elqjPDzwsFO/qtVovPsnK0tvvkDYnQSeRJltRNuodPJB1
 opUfC63sMql23lbl0tH0vLCdtBV9lUOSRyUCZw+kMUzyDlkexYiySPrJq/0XaYh0A35y
 avkZIECEU97RuTzwruy6BKjnUKr4SpiBRPbPCVrCiluBzgHr++EnLugrg5ykzEeqUs9k
 xmTZ34Dz8eGQyvbzrW5v3Uu37lBm/choz9zXDerq/VWMNOqoT4xWrg1HEcjw6tBf+zMx
 mMLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797716377; x=1798321177;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TmCFXKlWfseYF/rqFJ4oEovKIh8A32rgGaGZeWyK7w4=;
 b=g7YDwNDfUmFow9UwW/FYOVWLWQ0U4s9/3thcnZ0vCHhPYy5OM3lgHU84iPaM/8bX1U
 l15udT3Wb/DG+KKoEY+0hiSMxZ3oGjliI1h1sWDledJfyMKrZ3Z3/fx/Yg19uMD0J/BM
 oJVrAEd6qRIsZGZ6y/ia7zCrfIwFAsAy9AajjadIsgsm+2004+pDjGjHVaOYAfZ2wdwZ
 vMde9JqxjdRrYf7UIkc7PpOnKhj741Jc0NimgwiVk7h6HbEIDgAMMEYMQAbT0qyzTQtn
 JyznEFPfgyKj5udPVJimvRuNuYWIfuVc8jSZk+Zp9t7LiyrMOY658Rfg1CZCrRVRtEpw
 9nDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErExGghCL1uJHtNZXlCszE8PfRnrhnYkrtSzYsVMz2XNXevpwloEPGJNBWj/dELxVQW1FRssatOqnk0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF9pw2MrzHxH5k4OiI/6LesW48FR3ER/ZBqOup1WWLHqU4sxdLL
 iTLPRVVcg6nWRR9t/A31ZwBTMiQCsexFuZ0O/S58ob/TiCkgyREDSVMD
X-Gm-Gg: AZFdTZfN9InJs2ljEYvmBhB6GcFho3LqVXEbOqbrTBO21diyCBRTPW4vc7jAmB45y/I
 3CjmgolJZnoPCLEiTal5n61Xuy5Oe/NdRBkeTUHw/+nGR+gsGJ7ARltZOrvc2z0M+zKqqKn7bQV
 Edup2BBfA9w+6w4sknTItztfpzWFk92A1WLqg4HNvr3dJvPhzzanqs+2NDruB+11XHXab5RNZav
 2zwxrRmhg1e7Py0W5TygW7TGDwYHskCn9ZqG1MWsi5AjRgkWxzuRO8MmmGtmWM3cfMSB8am7IA1
 x7KEjMQpaei6e0Q0q8MN1Oj75gd827IFG+KFge1jOeAE/DzZCa1aBM4A/hVSUXwRgGk/djNtRCT
 wGcfcZ6SLCNpVec99tOqMI1n6/8Aq6hk+mFK/RgE8Eee/xQyuFRzZZbtYf+KRf4Kur0ljkY1HIU
 NKByeW5frvK2PN7eyN9BdskoCLfJLsjT0Fqc3+BiugJ/PYRuoab6spQoNuqPeS06RrxfA5bqhts
 ZkF1d3lo6qAY2lsXnVv/zZEGrb1ZpR9kvK8eyRpXq827W55ycSlm1yPBXxRIhr89p496HsZ4xW6
 C5mRCxMqjh/qKDPmupynqv160+1nhnUGBGSp53ygBdZD0GJQH/cEPOJqRlWAPgT6VdcJOkY1UgD
 ywdm6a7RYEy9LAQkfrNuV2or8bgaxQAodt6nZyxIDayOM0B5SyVdk5TZwgG1clVdQ/qOYw3vN
X-Received: by 2002:a05:600c:4e54:b0:4bb:7757:fe6d with SMTP id
 5b1f17b1804b1-4bdb254090cmr45924315e9.11.1797716376574; 
 Sat, 19 Dec 2026 13:39:36 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at.
 [80.108.121.211]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4ed232sm85790225e9.10.2026.12.19.13.39.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:39:34 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sat, 19 Dec 2026 22:39:17 +0100
Subject: [PATCH v2 6/7] drm/etnaviv: Add a GPU clock change trace event
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-etnaviv-gpu-freq-trace-v2-6-3cbae1b35172@igalia.com>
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

The GPU core clock changes via the thermal cooling device, on runtime
resume and after a GPU reset. Userspace that converts GPU cycle counts
to time (like the Mesa GPU tracepoints) does not see these changes.

Add a trace event to etnaviv_gpu_update_clock(..), which all three
paths use. It fires when the rate changes and has the old and the new
rate, the time right before and after the switch, and flags. The
clk_set_rate trace events do not cover this: they do not fire on the
FSCALE path and they do not tell the reason for a change.

The flags tell where the change was applied: on resume, on reset, or
without a flag on a running GPU.

Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
---
 drivers/gpu/drm/etnaviv/Makefile               |  5 +-
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c          | 38 ++++++++++++---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.h          |  2 +
 drivers/gpu/drm/etnaviv/etnaviv_trace.h        | 67 ++++++++++++++++++++++++++
 drivers/gpu/drm/etnaviv/etnaviv_trace_points.c |  9 ++++
 5 files changed, 113 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/Makefile b/drivers/gpu/drm/etnaviv/Makefile
index 903101e8751a..4fb9b83f2808 100644
--- a/drivers/gpu/drm/etnaviv/Makefile
+++ b/drivers/gpu/drm/etnaviv/Makefile
@@ -15,6 +15,9 @@ etnaviv-y := \
 	etnaviv_mmu.o \
 	etnaviv_perfmon.o \
 	etnaviv_flop_reset.o \
-	etnaviv_sched.o
+	etnaviv_sched.o \
+	etnaviv_trace_points.o
 
 obj-$(CONFIG_DRM_ETNAVIV)	+= etnaviv.o
+
+CFLAGS_etnaviv_trace_points.o := -I$(src)
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 505caa3749ea..ef4c46381439 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -25,6 +25,7 @@
 #include "etnaviv_mmu.h"
 #include "etnaviv_perfmon.h"
 #include "etnaviv_sched.h"
+#include "etnaviv_trace.h"
 #include "common.xml.h"
 #include "state.xml.h"
 #include "state_hi.xml.h"
@@ -505,14 +506,24 @@ static void etnaviv_gpu_load_clock(struct etnaviv_gpu *gpu, u32 clock)
 	gpu_write(gpu, VIVS_HI_CLOCK_CONTROL, clock);
 }
 
-static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
+/* begin_ns is when the switch, or the restart that includes it, began */
+static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu, u32 flags,
+				     u64 begin_ns)
 {
+	unsigned long rate_before = gpu->core_rate;
+	bool scaled = gpu->freq_scale != gpu->applied_scale;
+	u64 end_ns;
+
 	if (gpu->identity.minor_features2 &
 	    chipMinorFeatures2_DYNAMIC_FREQUENCY_SCALING) {
 		clk_set_rate(gpu->clk_core,
 			     gpu->base_rate_core >> gpu->freq_scale);
+		end_ns = ktime_get_ns();
 		clk_set_rate(gpu->clk_shader,
 			     gpu->base_rate_shader >> gpu->freq_scale);
+		/* a rate read back may call firmware, do it only on a change */
+		if (!gpu->core_rate || scaled)
+			gpu->core_rate = clk_get_rate(gpu->clk_core);
 	} else {
 		unsigned int fscale = 1 << (6 - gpu->freq_scale);
 		u32 clock = gpu_read(gpu, VIVS_HI_CLOCK_CONTROL);
@@ -520,7 +531,15 @@ static void etnaviv_gpu_update_clock(struct etnaviv_gpu *gpu)
 		clock &= ~VIVS_HI_CLOCK_CONTROL_FSCALE_VAL__MASK;
 		clock |= VIVS_HI_CLOCK_CONTROL_FSCALE_VAL(fscale);
 		etnaviv_gpu_load_clock(gpu, clock);
+		end_ns = ktime_get_ns();
+		gpu->core_rate = gpu->base_rate_core / 64 * fscale;
 	}
+	gpu->applied_scale = gpu->freq_scale;
+
+	if (rate_before != gpu->core_rate)
+		trace_etnaviv_gpu_clock_change(gpu->dev, flags, begin_ns,
+					       end_ns, rate_before,
+					       gpu->core_rate);
 
 	/*
 	 * Choose number of wait cycles to target a ~30us (1/32768) max latency
@@ -536,9 +555,11 @@ static int etnaviv_hw_reset(struct etnaviv_gpu *gpu)
 	u32 control, idle;
 	unsigned long timeout;
 	bool failed = true;
+	u64 reset_ns;
 
 	/* We hope that the GPU resets in under one second */
 	timeout = jiffies + msecs_to_jiffies(1000);
+	reset_ns = ktime_get_ns();
 
 	while (time_is_after_jiffies(timeout)) {
 		unsigned int fscale = 1 << (6 - gpu->freq_scale);
@@ -638,7 +659,7 @@ static int etnaviv_hw_reset(struct etnaviv_gpu *gpu)
 	}
 
 	/* We rely on the GPU running, so program the clock */
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, ETNA_CLOCK_RESET, reset_ns);
 
 	gpu->state = ETNA_GPU_STATE_RESET;
 	gpu->exec_state = -1;
@@ -1741,7 +1762,7 @@ static void etnaviv_gpu_hw_suspend(struct etnaviv_gpu *gpu)
 	gpu->exec_state = -1;
 }
 
-static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
+static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu, u64 resume_ns)
 {
 	int ret;
 
@@ -1749,7 +1770,7 @@ static int etnaviv_gpu_hw_resume(struct etnaviv_gpu *gpu)
 	if (ret)
 		return ret;
 
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, ETNA_CLOCK_RESUME, resume_ns);
 	etnaviv_gpu_hw_init(gpu);
 
 	mutex_unlock(&gpu->lock);
@@ -1761,7 +1782,7 @@ static void sync_point_clock_change(struct etnaviv_gpu *gpu,
 				    struct etnaviv_event *event)
 {
 	mutex_lock(&gpu->lock);
-	etnaviv_gpu_update_clock(gpu);
+	etnaviv_gpu_update_clock(gpu, 0, ktime_get_ns());
 	mutex_unlock(&gpu->lock);
 }
 
@@ -1808,7 +1829,7 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
 	 * hang the GPU.
 	 */
 	if (gpu->state == ETNA_GPU_STATE_INITIALIZED)
-		etnaviv_gpu_update_clock(gpu);
+		etnaviv_gpu_update_clock(gpu, 0, ktime_get_ns());
 	if (gpu->state != ETNA_GPU_STATE_RUNNING) {
 		mutex_unlock(&gpu->lock);
 		return 0;
@@ -1936,6 +1957,8 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 	gpu->drm = NULL;
 	xa_destroy(&gpu->user_fences);
 
+	gpu->core_rate = 0;
+
 	mutex_unlock(&gpu->lock);
 }
 
@@ -2080,6 +2103,7 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
 static int etnaviv_gpu_rpm_resume(struct device *dev)
 {
 	struct etnaviv_gpu *gpu = dev_get_drvdata(dev);
+	u64 resume_ns = ktime_get_ns();
 	int ret;
 
 	ret = etnaviv_gpu_clk_enable(gpu);
@@ -2088,7 +2112,7 @@ static int etnaviv_gpu_rpm_resume(struct device *dev)
 
 	/* Re-initialise the basic hardware state */
 	if (gpu->state == ETNA_GPU_STATE_IDENTIFIED) {
-		ret = etnaviv_gpu_hw_resume(gpu);
+		ret = etnaviv_gpu_hw_resume(gpu, resume_ns);
 		if (ret) {
 			etnaviv_gpu_clk_disable(gpu);
 			return ret;
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
index e89d591d7404..eb2c4a5427be 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.h
@@ -162,8 +162,10 @@ struct etnaviv_gpu {
 	struct reset_control *rst;
 
 	unsigned int freq_scale;
+	unsigned int applied_scale;
 	unsigned int fe_waitcycles;
 	unsigned long base_rate_core;
+	unsigned long core_rate;
 	unsigned long base_rate_shader;
 };
 
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_trace.h b/drivers/gpu/drm/etnaviv/etnaviv_trace.h
new file mode 100644
index 000000000000..1232e2378bbb
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_trace.h
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#if !defined(_ETNAVIV_TRACE_H_) || defined(TRACE_HEADER_MULTI_READ)
+#define _ETNAVIV_TRACE_H_
+
+#include <linux/device.h>
+#include <linux/tracepoint.h>
+#include <linux/types.h>
+
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM etnaviv
+#define TRACE_INCLUDE_FILE etnaviv_trace
+
+/*
+ * The event fires on every core clock rate change: a new cooling state, or
+ * the first clock setup after the GPU is bound. RESUME and RESET are set if
+ * the change was applied while the GPU was resumed or reset, without them it
+ * was applied to a running GPU between two jobs. A resume or reset that keeps
+ * the rate does not fire.
+ *
+ * begin_ns and end_ns are CLOCK_MONOTONIC. The record itself carries the
+ * trace clock, which can differ from it by the time spent in suspend.
+ */
+#define ETNA_CLOCK_RESUME	0x0001
+#define ETNA_CLOCK_RESET	0x0002
+
+TRACE_EVENT(etnaviv_gpu_clock_change,
+	    TP_PROTO(struct device *dev, u32 flags, u64 begin_ns, u64 end_ns,
+		     unsigned long rate_before, unsigned long rate_after),
+	    TP_ARGS(dev, flags, begin_ns, end_ns, rate_before, rate_after),
+
+	    TP_STRUCT__entry(
+			     __string(dev, dev_name(dev))
+			     __field(u32, flags)
+			     __field(u64, begin_ns)
+			     __field(u64, end_ns)
+			     __field(unsigned long, rate_before)
+			     __field(unsigned long, rate_after)
+			     ),
+
+	    TP_fast_assign(
+			   __assign_str(dev);
+			   __entry->flags = flags;
+			   __entry->begin_ns = begin_ns;
+			   __entry->end_ns = end_ns;
+			   __entry->rate_before = rate_before;
+			   __entry->rate_after = rate_after;
+			   ),
+
+	    TP_printk("dev=%s flags=%s begin_ns=%llu end_ns=%llu rate_before=%lu rate_after=%lu",
+		      __get_str(dev),
+		      __print_flags(__entry->flags, "|",
+				    { ETNA_CLOCK_RESUME, "RESUME" },
+				    { ETNA_CLOCK_RESET, "RESET" }),
+		      __entry->begin_ns, __entry->end_ns,
+		      __entry->rate_before, __entry->rate_after)
+);
+
+#endif /* _ETNAVIV_TRACE_H_ */
+
+/* This part must be outside protection */
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH .
+#include <trace/define_trace.h>
diff --git a/drivers/gpu/drm/etnaviv/etnaviv_trace_points.c b/drivers/gpu/drm/etnaviv/etnaviv_trace_points.c
new file mode 100644
index 000000000000..bd039899252c
--- /dev/null
+++ b/drivers/gpu/drm/etnaviv/etnaviv_trace_points.c
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Mecha Systems Pvt Ltd
+ */
+
+#ifndef __CHECKER__
+#define CREATE_TRACE_POINTS
+#include "etnaviv_trace.h"
+#endif

-- 
2.56.1

