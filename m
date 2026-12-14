Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA175606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hRg+nOja
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C1A510E0F2;
	Mon, 14 Dec 2026 03:27:49 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49F4010E0A1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 03:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fB
 K8JsGsJEotO3gtdtnJurc+zVeyxrei/qrDGtAAPSQ=; b=hRg+nOjaUNGYyHXyoh
 S/bzY3PPLckfljrs4xbbbWi0coNZzXf54Nsl6DBXih7+PO38kwW7FRGUq2gog4uG
 Xdb1CXZCRdSJzmLm1Evb03JevdcYR1dNJBGqvtFI5I9oc++No+2VSMZP6EIAXTx1
 q8TKoNO0OkajHq7kSDYmy+0y4=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnF2IRYh9rNea6Pg--.63261S2; 
 Mon, 14 Dec 2026 11:27:15 +0800 (CST)
From: oushixiong1025@163.com
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Dave Airlie <airlied@redhat.com>, Sean Paul <sean@poorly.run>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Shixiong Ou <oushixiong@kylinos.cn>
Subject: [PATCH 1/2] [RFC] drm/plane-damage-worker: Add helper for deferred
 plane damage
Date: Mon, 14 Dec 2026 11:27:11 +0800
Message-Id: <20261214032712.270540-1-oushixiong1025@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnF2IRYh9rNea6Pg--.63261S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfGFWxAF47KF18Aw4xtF13Arb_yoW8WF45Ao
 WfXa1avw10kwn5XFZ8uF48G3WrZFWkCF45Aw43Wr4v93WkXw1YyFWYgr1YkFWxAr1Fkr1D
 Ja4aqF4Sy3WYya93n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
 AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2ku4UUUUU
X-CM-SenderInfo: xrxvxxx0lr0wirqskqqrwthudrp/xtbC4RM-TmsfYhPYaQAA33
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shixiong Ou <oushixiong@kylinos.cn>

Drivers for displays on slow serial buses cannot upload framebuffer
damage synchronously from their plane's atomic_update(): the transfer
may block for milliseconds and stall the atomic commit of the whole
display pipeline.

Add a plane damage worker that accumulates damage rectangles of a
plane, merges them into a single bounding box and uploads the result
from a workqueue at most once per display refresh cycle. The worker
holds a reference on the framebuffer, enters the DRM device, acquires
CPU access and maps the framebuffer for the flush callback, so drivers
do not have to track the lifetime of the framebuffer or of plane-state
mappings.

Signed-off-by: Shixiong Ou <oushixiong@kylinos.cn>
---
 Documentation/gpu/drm-kms.rst             |   9 +
 drivers/gpu/drm/Makefile                  |   1 +
 drivers/gpu/drm/drm_plane_damage_worker.c | 267 ++++++++++++++++++++++
 include/drm/drm_plane_damage_worker.h     | 114 +++++++++
 4 files changed, 391 insertions(+)
 create mode 100644 drivers/gpu/drm/drm_plane_damage_worker.c
 create mode 100644 include/drm/drm_plane_damage_worker.h

diff --git a/Documentation/gpu/drm-kms.rst b/Documentation/gpu/drm-kms.rst
index 8988fd64369b..f4dade4a9212 100644
--- a/Documentation/gpu/drm-kms.rst
+++ b/Documentation/gpu/drm-kms.rst
@@ -409,6 +409,15 @@ Plane Damage Tracking Functions Reference
 .. kernel-doc:: include/drm/drm_damage_helper.h
    :internal:
 
+Plane Damage Worker
+-------------------
+
+.. kernel-doc:: drivers/gpu/drm/drm_plane_damage_worker.c
+   :export:
+
+.. kernel-doc:: include/drm/drm_plane_damage_worker.h
+   :internal:
+
 Plane Panic Feature
 -------------------
 
diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
index 2c6bc093a923..6e227493abc5 100644
--- a/drivers/gpu/drm/Makefile
+++ b/drivers/gpu/drm/Makefile
@@ -151,6 +151,7 @@ drm_kms_helper-y := \
 	drm_gem_framebuffer_helper.o \
 	drm_kms_helper_common.o \
 	drm_modeset_helper.o \
+	drm_plane_damage_worker.o \
 	drm_plane_helper.o \
 	drm_probe_helper.o \
 	drm_self_refresh_helper.o \
diff --git a/drivers/gpu/drm/drm_plane_damage_worker.c b/drivers/gpu/drm/drm_plane_damage_worker.c
new file mode 100644
index 000000000000..3079c64695fb
--- /dev/null
+++ b/drivers/gpu/drm/drm_plane_damage_worker.c
@@ -0,0 +1,267 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2026 KylinSoft Co., Ltd.
+ */
+
+#include <linux/container_of.h>
+#include <linux/dma-direction.h>
+#include <linux/iosys-map.h>
+#include <linux/jiffies.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/spinlock.h>
+#include <linux/workqueue.h>
+
+#include <drm/drm_crtc.h>
+#include <drm/drm_damage_helper.h>
+#include <drm/drm_device.h>
+#include <drm/drm_drv.h>
+#include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
+#include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_plane.h>
+#include <drm/drm_plane_damage_worker.h>
+
+/* Fallback pacing interval for display modes without a pixel clock */
+#define DRM_PLANE_DAMAGE_WORKER_DEFAULT_PERIOD	msecs_to_jiffies(16)
+
+static void drm_plane_damage_worker_accumulate(struct drm_plane_damage_worker *worker,
+					       const struct drm_rect *clip)
+{
+	worker->clip.x1 = min(worker->clip.x1, clip->x1);
+	worker->clip.y1 = min(worker->clip.y1, clip->y1);
+	worker->clip.x2 = max(worker->clip.x2, clip->x2);
+	worker->clip.y2 = max(worker->clip.y2, clip->y2);
+}
+
+/*
+ * The worker never flushes more often than about once per display refresh
+ * cycle. Track the refresh period from the CRTC's adjusted mode and use it
+ * as the delay for the delayed work.
+ */
+static void drm_plane_damage_worker_update_period(struct drm_plane_damage_worker *worker,
+						  const struct drm_plane_state *plane_state)
+{
+	const struct drm_display_mode *mode;
+	u64 period_us;
+
+	if (!plane_state->crtc || !plane_state->crtc->state)
+		return;
+
+	mode = &plane_state->crtc->state->adjusted_mode;
+	if (!mode->clock || !mode->htotal || !mode->vtotal)
+		return;
+
+	/* period = htotal * vtotal / pixel-clock, in microseconds */
+	period_us = (u64)mode->htotal * mode->vtotal * 1000;
+	do_div(period_us, mode->clock);
+
+	WRITE_ONCE(worker->period,
+		   max_t(unsigned long, usecs_to_jiffies(period_us), 1));
+}
+
+/*
+ * Determine the visible area of the plane in framebuffer coordinates. This
+ * mirrors the geometry that drm_atomic_helper_damage_iter_init() reports
+ * for full-plane updates, so the two never disagree on what a full update
+ * covers.
+ */
+static void drm_plane_damage_worker_full_clip(const struct drm_plane_state *plane_state,
+					      struct drm_rect *clip)
+{
+	struct drm_rect src = drm_plane_state_src(plane_state);
+
+	clip->x1 = src.x1 >> 16;
+	clip->y1 = src.y1 >> 16;
+	clip->x2 = (src.x2 >> 16) + !!(src.x2 & 0xFFFF);
+	clip->y2 = (src.y2 >> 16) + !!(src.y2 & 0xFFFF);
+}
+
+static void drm_plane_damage_worker_flush_work(struct work_struct *work)
+{
+	struct drm_plane_damage_worker *worker =
+		container_of(work, struct drm_plane_damage_worker, work.work);
+	struct iosys_map map[DRM_FORMAT_MAX_PLANES];
+	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
+	struct drm_framebuffer *fb;
+	struct drm_rect clip;
+	unsigned long flags;
+	int idx, ret;
+
+	spin_lock_irqsave(&worker->lock, flags);
+	worker->scheduled = false;
+	if (!worker->pending) {
+		spin_unlock_irqrestore(&worker->lock, flags);
+		return;
+	}
+	fb = worker->fb;
+	clip = worker->clip;
+	worker->pending = false;
+	worker->fb = NULL;
+	spin_unlock_irqrestore(&worker->lock, flags);
+
+	if (!drm_dev_enter(worker->dev, &idx))
+		goto out_put_fb;
+
+	ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
+	if (ret)
+		goto out_dev_exit;
+
+	ret = drm_gem_fb_vmap(fb, map, data);
+	if (ret)
+		goto out_end_cpu_access;
+
+	worker->flush(worker, fb, data, &clip);
+
+	drm_gem_fb_vunmap(fb, map);
+out_end_cpu_access:
+	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
+out_dev_exit:
+	drm_dev_exit(idx);
+out_put_fb:
+	drm_framebuffer_put(fb);
+}
+
+/**
+ * drm_plane_damage_worker_init - Initialize a plane damage worker
+ * @worker: The worker to initialize
+ * @dev: The DRM device that the worker flushes to
+ * @flush: Callback that uploads the given damage area of a framebuffer
+ *
+ * Initializes @worker for use with the plane's atomic_update()
+ * implementation. The pacing interval is set to a default that is updated
+ * from the current display mode by drm_plane_damage_worker_update().
+ */
+void drm_plane_damage_worker_init(struct drm_plane_damage_worker *worker,
+				  struct drm_device *dev,
+				  drm_plane_damage_worker_flush_t flush)
+{
+	spin_lock_init(&worker->lock);
+	INIT_DELAYED_WORK(&worker->work, drm_plane_damage_worker_flush_work);
+	worker->dev = dev;
+	worker->flush = flush;
+	worker->period = DRM_PLANE_DAMAGE_WORKER_DEFAULT_PERIOD;
+	worker->fb = NULL;
+	worker->pending = false;
+	worker->scheduled = false;
+}
+EXPORT_SYMBOL(drm_plane_damage_worker_init);
+
+/**
+ * drm_plane_damage_worker_cleanup - Stop a plane damage worker
+ * @worker: The worker to clean up
+ *
+ * Cancels a pending flush and waits for an ongoing flush to finish. Any
+ * damage that has not been flushed yet is dropped and the worker's
+ * reference on the framebuffer is released.
+ *
+ * Call this function from the driver's suspend and teardown paths. After
+ * cleanup, the worker can be used again; drm_plane_damage_worker_update()
+ * re-activates it on the next plane update.
+ */
+void drm_plane_damage_worker_cleanup(struct drm_plane_damage_worker *worker)
+{
+	struct drm_framebuffer *fb = NULL;
+	unsigned long flags;
+
+	cancel_delayed_work_sync(&worker->work);
+
+	spin_lock_irqsave(&worker->lock, flags);
+	if (worker->pending) {
+		fb = worker->fb;
+		worker->pending = false;
+		worker->fb = NULL;
+	}
+	worker->scheduled = false;
+	spin_unlock_irqrestore(&worker->lock, flags);
+
+	if (fb)
+		drm_framebuffer_put(fb);
+}
+EXPORT_SYMBOL(drm_plane_damage_worker_cleanup);
+
+/**
+ * drm_plane_damage_worker_update - Record plane damage for asynchronous flushing
+ * @worker: The plane damage worker
+ * @old_plane_state: Old plane state of the atomic update
+ * @plane_state: New plane state of the atomic update
+ *
+ * Call this function from the plane's atomic_update() implementation
+ * instead of uploading the damaged area synchronously. The worker
+ * accumulates the damage of the plane's current framebuffer and uploads it
+ * asynchronously, at most once per display refresh cycle.
+ *
+ * If the atomic update switches to a new framebuffer, the whole visible
+ * area is marked as damaged and any damage pending for the old framebuffer
+ * is dropped.
+ *
+ * This function must be called in a context that can schedule a worker.
+ * The refresh period for pacing the flushes is taken from the adjusted mode
+ * of the new CRTC state (plane_state->crtc->state), so callers must pass
+ * plane state whose CRTC state has already been updated. With
+ * drm_atomic_helper_commit(), this is the case inside atomic_update().
+ */
+void drm_plane_damage_worker_update(struct drm_plane_damage_worker *worker,
+				    const struct drm_plane_state *old_plane_state,
+				    const struct drm_plane_state *plane_state)
+{
+	struct drm_framebuffer *fb = plane_state->fb;
+	struct drm_framebuffer *old_fb = NULL;
+	struct drm_rect clip;
+	bool full_update = false;
+	bool schedule = false;
+	unsigned long period = 0;
+	unsigned long flags;
+
+	if (!fb || !plane_state->visible) {
+		spin_lock_irqsave(&worker->lock, flags);
+		if (worker->pending) {
+			old_fb = worker->fb;
+			worker->pending = false;
+			worker->fb = NULL;
+		}
+		worker->scheduled = false;
+		spin_unlock_irqrestore(&worker->lock, flags);
+		cancel_delayed_work(&worker->work);
+		if (old_fb)
+			drm_framebuffer_put(old_fb);
+		return;
+	}
+
+	drm_plane_damage_worker_update_period(worker, plane_state);
+
+	if (!old_plane_state || old_plane_state->fb != fb) {
+		full_update = true;
+		drm_plane_damage_worker_full_clip(plane_state, &clip);
+	} else if (!drm_atomic_helper_damage_merged(old_plane_state,
+						    plane_state, &clip)) {
+		return;
+	}
+
+	spin_lock_irqsave(&worker->lock, flags);
+	if (worker->pending && worker->fb == fb && !full_update) {
+		drm_plane_damage_worker_accumulate(worker, &clip);
+	} else {
+		if (worker->pending) {
+			old_fb = worker->fb;
+			worker->pending = false;
+			worker->fb = NULL;
+		}
+		drm_framebuffer_get(fb);
+		worker->fb = fb;
+		worker->clip = clip;
+		worker->pending = true;
+	}
+	if (!worker->scheduled) {
+		worker->scheduled = true;
+		schedule = true;
+		period = READ_ONCE(worker->period);
+	}
+	spin_unlock_irqrestore(&worker->lock, flags);
+
+	if (schedule)
+		queue_delayed_work(system_long_wq, &worker->work, period);
+	if (old_fb)
+		drm_framebuffer_put(old_fb);
+}
+EXPORT_SYMBOL(drm_plane_damage_worker_update);
diff --git a/include/drm/drm_plane_damage_worker.h b/include/drm/drm_plane_damage_worker.h
new file mode 100644
index 000000000000..ba37b559ba02
--- /dev/null
+++ b/include/drm/drm_plane_damage_worker.h
@@ -0,0 +1,114 @@
+/* SPDX-License-Identifier: GPL-2.0 OR MIT */
+/*
+ * Copyright (c) 2026 KylinSoft Co., Ltd.
+ */
+
+#ifndef DRM_PLANE_DAMAGE_WORKER_H_
+#define DRM_PLANE_DAMAGE_WORKER_H_
+
+#include <linux/spinlock_types.h>
+#include <linux/types.h>
+#include <linux/workqueue.h>
+
+#include <drm/drm_rect.h>
+
+struct drm_device;
+struct drm_framebuffer;
+struct drm_plane_state;
+struct iosys_map;
+
+struct drm_plane_damage_worker;
+
+/**
+ * typedef drm_plane_damage_worker_flush_t - flushes a damage rectangle to
+ * the device
+ * @worker: the plane damage worker
+ * @fb: the framebuffer that contains the damage
+ * @data: the framebuffer's kernel mapping, one entry per plane; each entry
+ *        points at the plane's pixel data with the plane's offset within its
+ *        buffer object already applied
+ * @clip: the damage rectangle in framebuffer coordinates
+ *
+ * The callback uploads the given rectangle of @fb to the display device. It
+ * runs in the context of %system_long_wq and may block, for example on USB or
+ * SPI transfers. The callback must not retain @fb or @data after returning;
+ * the worker releases the mapping and the reference on @fb.
+ */
+typedef void (*drm_plane_damage_worker_flush_t)(struct drm_plane_damage_worker *worker,
+						struct drm_framebuffer *fb,
+						struct iosys_map *data,
+						const struct drm_rect *clip);
+
+/**
+ * struct drm_plane_damage_worker - deferred flushing of plane damage
+ *
+ * A plane damage worker collects the damage of a display plane from atomic
+ * plane updates and uploads the damaged area to the display device
+ * asynchronously. It is meant for drivers that update the device over
+ * slow, serial interfaces (such as USB or SPI), where uploading the damage
+ * synchronously from the plane's atomic_update() would stall the commit
+ * for a long time.
+ *
+ * The worker keeps at most one pending flush per display refresh cycle:
+ * damage that is recorded while a flush is pending or in progress is
+ * accumulated into the pending flush instead of scheduling more work. The
+ * pending rectangle is merged with the newly recorded damage, so the device
+ * always receives the area that changed, but never more often than about
+ * once per refresh cycle. Uploading is bounded in this way even if the
+ * user space submits damage at a higher rate than the driver can keep up
+ * with; the flush always picks up the most recent damage.
+ *
+ * The worker holds a reference on the framebuffer while damage is pending.
+ * During a flush it enters the DRM device, acquires CPU access to the
+ * framebuffer and maps it into kernel address space. Drivers therefore
+ * neither have to keep a mapping of the plane state around nor track the
+ * lifetime of the framebuffer themselves.
+ *
+ * The worker operates on GEM framebuffers only; during a flush it maps the
+ * framebuffer with drm_gem_fb_vmap(). It is intended for single-plane
+ * framebuffers, because the flush callback receives one mapping per plane
+ * but not the number of planes. Drivers obtain their private state from
+ * the flush callback via container_of() on the embedded worker.
+ *
+ * Drivers embed an instance of this structure into their device structure
+ * and initialize it by calling drm_plane_damage_worker_init(). From the
+ * plane's atomic_update() implementation, call
+ * drm_plane_damage_worker_update() with the old and new plane state instead
+ * of flushing synchronously.
+ *
+ * Call drm_plane_damage_worker_cleanup() before suspending or when tearing
+ * down the device. It synchronizes with a running flush and releases the
+ * worker's reference on the framebuffer. After cleanup, the worker can be
+ * used again; new calls to drm_plane_damage_worker_update() will re-activate
+ * it.
+ */
+struct drm_plane_damage_worker {
+	/**
+	 * @dev: the DRM device that the worker flushes to
+	 */
+	struct drm_device *dev;
+
+	/**
+	 * @flush: driver callback that uploads a damage rectangle
+	 */
+	drm_plane_damage_worker_flush_t flush;
+
+	/* private: */
+	spinlock_t lock;
+	struct delayed_work work;
+	unsigned long period; /* minimum interval between flushes, in jiffies */
+	struct drm_framebuffer *fb; /* current framebuffer; referenced while damage is pending */
+	struct drm_rect clip; /* accumulated damage */
+	bool pending;
+	bool scheduled;
+};
+
+void drm_plane_damage_worker_init(struct drm_plane_damage_worker *worker,
+				  struct drm_device *dev,
+				  drm_plane_damage_worker_flush_t flush);
+void drm_plane_damage_worker_cleanup(struct drm_plane_damage_worker *worker);
+void drm_plane_damage_worker_update(struct drm_plane_damage_worker *worker,
+				    const struct drm_plane_state *old_plane_state,
+				    const struct drm_plane_state *plane_state);
+
+#endif
-- 
2.25.1


No virus found
		Checked by Hillstone Network AntiVirus

