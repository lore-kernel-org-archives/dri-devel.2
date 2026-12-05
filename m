Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A33606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLzDpHPB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2445810E1E2;
	Sat,  5 Dec 2026 06:34:27 +0000 (UTC)
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com
 [209.85.161.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84D6A10E1E2
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 06:34:20 +0000 (UTC)
Received: by mail-oo1-f43.google.com with SMTP id
 006d021491bc7-6d290b10a35so710307eaf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 22:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796452459; x=1797057259; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WAqSetlIVxzgtAjxREYXGaoL4wvneDaloIn64J4mwvM=;
 b=FLzDpHPBcXdVoeJ5yKz4CHMOIb0m3ZvK5SfVQBb4k0mcruHOeOs7B6BSxyRxWmPdA1
 4U9+hA5ErIQy18u2NQnn64bY/exs2V+1i3SUW3ZE80fStWD+PwE61ZW2cYEjQaE4jPzA
 Pc6iX3Ne2HwUPZRaw2sDRCRK6Wk5h2ldvWhcHAistg6mMOpUoh973vYX+jmT+K0/EqtZ
 TlYqPTfBJdax8h68xocVkQBz9i4L4hLRcN4OLYqBz9Vazu3bNv6iV9j9dofmB+qEaSke
 9dCIGTuyN+bH1KGR0bQGAtRoXMaAsoxCSlBU1Dp0gTZx2WkVxKQlJ6FKTH4Yi6eYoQVr
 rk+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796452459; x=1797057259;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WAqSetlIVxzgtAjxREYXGaoL4wvneDaloIn64J4mwvM=;
 b=cgmfiLOdFUfrZB9Yt1RSQyEipPLLoFs/i+j+wpKfKKvLwEDuh2so5xC0lf4Q6XxYQ7
 EsoXSUQmG4UItvSry1I3/aeOnjcjXLS+B56kQMFcbOhoZzuLzJbNrlcwA7YXSbWd6L/S
 CFkHB9RI2DO9cjIlURbX4gqkApxtYlHVGpqA92O9Q1oeMcWzbzLpcpRLCIDgRkaRGiM7
 4WkNBahiqxeIC0EgKGT+Z8GB7JZSXEIlVDhzTZ/fzLaU9Mq/WheLxnwlztOTy8rJ8J/g
 iHilE2WIzkXghdDi2d4GGC7vUyRwJ/unHWvmKH62SzI/NgXjAdN+sm+CDB3dU4SE366J
 VZNA==
X-Gm-Message-State: APuU4Z8S+Syyei0xDGAFm3OGDUqYeMeLsPH06WwZeips/bZI9CBocDUk
 2K3zjnW2ZnZQQrrtDiNKD2vzIfdrXUopH4kqsP03cZnBcfz5gKF333lZOaLqr5ah
X-Gm-Gg: AZFdTZfLr3BzLUXIwWDNSqzyGOoZTucJGqUZpX4utLbQjjoymqifcCAZ6Gwu2h6JEqK
 Lu3uyvlpioQE4tsfDp1r2YOybVmrgNY9jiV5WKlRrl3D91pxrIHW8eHKtINcRtp0y+WHV+V1/2W
 96eoD9iwqlodbYJOcwn8fVyYz85zVn/wkhr4fjVmtDoXb8SYW3q1vT9y0db24IeDkfvteHV0Vhw
 CkG/qJABuXIXPQQhHPUwawjAuBqoFpETQSxf+FTk94AmqDgqvQHOa4DDcMh29k5koHQI0VU7y74
 JXUPMkq+JVYmw8N6+3vmjSOCDsHVprkNU0PH6wKb6xX9S5SCXGdn45e1978T4gzo2ku/v4yAXXP
 vrjsjy5+2eQh4KunepOzpjbl8FHwozXK3UFMvmR1BGxb5mBR/2VaKhCYxxyHRjeqUs5kOGI3xZl
 I0XQEPUYJHzx+dTfQQxhamATalCrqW2yoBhRh4n2cm7iJ6Xyb+O3WF9CiLtBsv9A14fY79qLA3v
 iMGqP2PHYuTQ9G1ELVamtCMrZ/HrcrOm/NGnA0nZDO0hAWxaUYkDov9xM/MThYEfQuks/yC8MRv
 B8eLJFoxlgrECM3QP3myFQ7c+cH8kCm3fvIrsrmgwd7Y7icMqSfvo+qyy0by+qyGML11h5zBJEH
 7815Gt70TSw==
X-Received: by 2002:a05:6820:1c8f:b0:71b:797d:614 with SMTP id
 006d021491bc7-71bf20a21d9mr4101765eaf.77.1796452459142; 
 Fri, 04 Dec 2026 22:34:19 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815e97asm4511615a34.1.2026.12.04.22.34.18
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 22:34:18 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org,
 olvaffe@gmail.com, tipreaditya@gmail.com
Subject: [RFC PATCH 1/2] drm/virtio: accumulate confirmed dumb-buffer damage
Date: Sat,  5 Dec 2026 01:33:20 -0500
Message-ID: <20261205063321.56168-2-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261205063321.56168-1-tipreaditya@gmail.com>
References: <20261205063321.56168-1-tipreaditya@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Track successful guest-to-host transfers and retain bounded frame
damage so rotating dumb buffers need not be uploaded in full on every
scanout change.

Keep per-allocation host-content stamps separate from per-output frame
history. Confirm an upload only after a matching successful response.
When the accumulated damage is empty, advance the existing stamp without
sending a transfer. Invalidate the stamp on untracked write paths. If a
response cannot be matched, signal the transfer fence with an error and
hold the GEM reference until the device is quiescent.

Limit the opt-in optimization to native linear XRGB8888 shmem dumb
buffers covering a single unscaled scanout with virgl disabled. Other
configurations use the existing damage path.

In the QEMU/IGT workload, enabling buffer age reduced the total flush
rectangle area by 79.47% with two rotating buffers and 69.30% with
three. Each subtest presented ten 640x480 frames, and all 40 host
scanout captures matched the reference pixel-for-pixel across both
settings. The metric is flush rectangle area in pixels.

OpenAI Codex assisted with driver design and implementation.

Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>

---
diff --git a/drivers/gpu/drm/virtio/Makefile b/drivers/gpu/drm/virtio/Makefile
index d2e1788..cede118 100644
--- a/drivers/gpu/drm/virtio/Makefile
+++ b/drivers/gpu/drm/virtio/Makefile
@@ -6,6 +6,7 @@
 virtio-gpu-y := virtgpu_drv.o virtgpu_kms.o virtgpu_gem.o virtgpu_vram.o \
 	virtgpu_display.o virtgpu_vq.o \
 	virtgpu_fence.o virtgpu_object.o virtgpu_debugfs.o virtgpu_plane.o \
-	virtgpu_ioctl.o virtgpu_prime.o virtgpu_trace_points.o virtgpu_submit.o
+	virtgpu_ioctl.o virtgpu_prime.o virtgpu_trace_points.o virtgpu_submit.o \
+	virtgpu_transfer.o virtgpu_damage.o
 
 obj-$(CONFIG_DRM_VIRTIO_GPU) += virtio-gpu.o
diff --git a/drivers/gpu/drm/virtio/virtgpu_damage.c b/drivers/gpu/drm/virtio/virtgpu_damage.c
new file mode 100644
index 0000000..1bbc4bd
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_damage.c
@@ -0,0 +1,280 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include "virtgpu_transfer.h"
+#include "virtgpu_trace.h"
+
+static bool virtio_gpu_buffer_age;
+module_param_named(buffer_age, virtio_gpu_buffer_age, bool, 0400);
+MODULE_PARM_DESC(buffer_age, "Enable experimental single-scanout dumb-buffer damage history");
+
+static bool virtio_gpu_damage_advance(struct virtio_gpu_device *vgdev, u64 *counter)
+{
+	if (*counter == U64_MAX) {
+		vgdev->damage_broken = true;
+		return false;
+	}
+	++*counter;
+	return true;
+}
+
+void virtio_gpu_damage_init(struct virtio_gpu_device *vgdev)
+{
+	vgdev->damage_epoch = 1;
+	vgdev->damage_enabled = virtio_gpu_buffer_age;
+}
+
+bool virtio_gpu_damage_eligible(struct virtio_gpu_device *vgdev,
+				const struct drm_plane_state *state)
+{
+	struct drm_framebuffer *fb = state->fb;
+	struct virtio_gpu_object *bo;
+
+	if (!vgdev->damage_enabled || vgdev->num_scanouts != 1 ||
+	    vgdev->has_virgl_3d || !fb || !state->crtc || !state->visible)
+		return false;
+	bo = gem_to_virtio_gpu_obj(fb->obj[0]);
+	return bo->dumb && virtio_gpu_is_shmem(bo) &&
+		!bo->guest_blob && !bo->host3d_blob &&
+		!drm_gem_is_imported(&bo->base.base) &&
+		fb->format->format == DRM_FORMAT_HOST_XRGB8888 &&
+		fb->modifier == DRM_FORMAT_MOD_LINEAR &&
+		fb->width <= U32_MAX / 4 && fb->pitches[0] == fb->width * 4 &&
+		fb->offsets[0] == 0 && fb->width == bo->params.width &&
+		fb->height == bo->params.height &&
+		bo->params.format == virtio_gpu_translate_format(fb->format->format) &&
+		state->src_x == 0 && state->src_y == 0 &&
+		state->src_w == (u64)fb->width << 16 &&
+		state->src_h == (u64)fb->height << 16 &&
+		state->crtc_x == 0 && state->crtc_y == 0 &&
+		state->crtc_w == fb->width && state->crtc_h == fb->height &&
+		state->rotation == DRM_MODE_ROTATE_0;
+}
+
+void virtio_gpu_damage_invalidate_locked(struct virtio_gpu_device *vgdev, u32 output)
+{
+	struct virtio_gpu_damage_history *history = &vgdev->outputs[output].damage;
+
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	virtio_gpu_damage_advance(vgdev, &history->epoch);
+	history->sequence = 0;
+	history->valid = false;
+}
+
+void virtio_gpu_damage_invalidate(struct virtio_gpu_device *vgdev, u32 output)
+{
+	if (!vgdev->damage_enabled)
+		return;
+	spin_lock(&vgdev->ctrlq.qlock);
+	virtio_gpu_damage_invalidate_locked(vgdev, output);
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+void virtio_gpu_damage_reset_locked(struct virtio_gpu_device *vgdev)
+{
+	u32 i;
+
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	virtio_gpu_damage_advance(vgdev, &vgdev->damage_epoch);
+	for (i = 0; i < VIRTIO_GPU_MAX_SCANOUTS; i++)
+		virtio_gpu_damage_invalidate_locked(vgdev, i);
+}
+
+void virtio_gpu_damage_taint_locked(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object *bo)
+{
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	if (!vgdev->damage_enabled)
+		return;
+	bo->damage_tainted = true;
+	bo->damage_stamp.valid = false;
+	virtio_gpu_damage_advance(vgdev, &bo->damage_version);
+	virtio_gpu_damage_reset_locked(vgdev);
+}
+
+void virtio_gpu_damage_taint(struct virtio_gpu_device *vgdev,
+			     struct virtio_gpu_object *bo)
+{
+	if (!vgdev->damage_enabled)
+		return;
+	spin_lock(&vgdev->ctrlq.qlock);
+	virtio_gpu_damage_taint_locked(vgdev, bo);
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+void virtio_gpu_damage_backing(struct virtio_gpu_device *vgdev,
+			       struct virtio_gpu_object *bo)
+{
+	if (!vgdev->damage_enabled)
+		return;
+	spin_lock(&vgdev->ctrlq.qlock);
+	if (bo->damage_backing_seen)
+		virtio_gpu_damage_taint_locked(vgdev, bo);
+	bo->damage_backing_seen = true;
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+void virtio_gpu_damage_handle_open(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object *bo)
+{
+	if (!vgdev->damage_enabled)
+		return;
+	spin_lock(&vgdev->ctrlq.qlock);
+	if (bo->damage_handle_seen)
+		virtio_gpu_damage_taint_locked(vgdev, bo);
+	bo->damage_handle_seen = true;
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+static bool virtio_gpu_damage_cookie_matches(struct virtio_gpu_device *vgdev,
+					   struct virtio_gpu_damage_history *history,
+					   const struct virtio_gpu_damage_cookie *cookie)
+{
+	return cookie->device_epoch == vgdev->damage_epoch &&
+		cookie->epoch == history->epoch && cookie->sequence == history->sequence;
+}
+
+bool virtio_gpu_damage_begin(struct virtio_gpu_device *vgdev, u32 output,
+			     struct virtio_gpu_plane_state *state,
+			     const struct virtio_gpu_plane_state *old, bool modeset)
+{
+	struct virtio_gpu_damage_history *history = &vgdev->outputs[output].damage;
+	struct drm_framebuffer *fb = state->base.fb;
+	bool accepted = false;
+
+	if (!vgdev->damage_enabled || !state->damage_eligible)
+		return false;
+	spin_lock(&vgdev->ctrlq.qlock);
+	if (vgdev->damage_broken || vgdev->transfers_stopping)
+		goto out;
+	if (!history->valid || modeset || history->width != fb->width ||
+	    history->height != fb->height ||
+	    !virtio_gpu_damage_cookie_matches(vgdev, history, &old->damage_cookie)) {
+		virtio_gpu_damage_invalidate_locked(vgdev, output);
+		history->width = fb->width;
+		history->height = fb->height;
+		history->valid = true;
+	}
+	if (vgdev->damage_broken || !virtio_gpu_damage_advance(vgdev, &history->sequence))
+		goto out;
+	history->entries[history->sequence % VIRTIO_GPU_DAMAGE_HISTORY] = state->frame_damage;
+	state->damage_cookie = (struct virtio_gpu_damage_cookie) {
+		.device_epoch = vgdev->damage_epoch,
+		.epoch = history->epoch,
+		.sequence = history->sequence,
+	};
+	accepted = true;
+out:
+	spin_unlock(&vgdev->ctrlq.qlock);
+	return accepted;
+}
+
+static void virtio_gpu_damage_union(struct drm_rect *dst, const struct drm_rect *src)
+{
+	if (!drm_rect_visible(src))
+		return;
+	if (!drm_rect_visible(dst)) {
+		*dst = *src;
+		return;
+	}
+	dst->x1 = min(dst->x1, src->x1);
+	dst->y1 = min(dst->y1, src->y1);
+	dst->x2 = max(dst->x2, src->x2);
+	dst->y2 = max(dst->y2, src->y2);
+}
+
+/* Final gate, after every queue-space wait and before descriptor insertion. */
+bool virtio_gpu_damage_plan(struct virtio_gpu_device *vgdev,
+			    struct virtio_gpu_transfer *transfer)
+{
+	struct virtio_gpu_object *bo = transfer->bo;
+	struct virtio_gpu_damage_stamp *stamp = &bo->damage_stamp;
+	struct virtio_gpu_damage_history *history = &vgdev->outputs[transfer->output].damage;
+	u64 sequence, age;
+	u32 i;
+
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	transfer->upload = transfer->full;
+	transfer->stamp.valid = vgdev->damage_enabled && !vgdev->damage_broken &&
+		!vgdev->transfers_stopping && !bo->damage_tainted && history->valid &&
+		virtio_gpu_damage_cookie_matches(vgdev, history, &transfer->stamp.cookie);
+	if (bo->damage_version == U64_MAX) {
+		vgdev->damage_broken = true;
+		transfer->stamp.valid = false;
+	}
+	/* Overlapping full writes cannot establish an execution order either. */
+	if (bo->damage_pending)
+		transfer->stamp.valid = false;
+	if (!transfer->stamp.valid || vgdev->transfer_count[transfer->output] ||
+	    bo->damage_pending || !stamp->valid || stamp->output != transfer->output ||
+	    stamp->cookie.device_epoch != vgdev->damage_epoch ||
+	    stamp->cookie.epoch != history->epoch || stamp->version != bo->damage_version ||
+	    stamp->cookie.sequence > history->sequence)
+		return true;
+	age = history->sequence - stamp->cookie.sequence;
+	if (age > VIRTIO_GPU_DAMAGE_HISTORY)
+		return true;
+	transfer->upload = (struct drm_rect) {};
+	for (i = 0; i < age; i++) {
+		sequence = stamp->cookie.sequence + i + 1;
+		virtio_gpu_damage_union(&transfer->upload,
+					&history->entries[sequence % VIRTIO_GPU_DAMAGE_HISTORY]);
+	}
+	if (drm_rect_visible(&transfer->upload))
+		return true;
+	/* Known-equivalent contents: still let KMS change scanout and flush. */
+	stamp->cookie = transfer->stamp.cookie;
+	return false;
+}
+
+void virtio_gpu_damage_submitted(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_transfer *transfer)
+{
+	struct virtio_gpu_object *bo = transfer->bo;
+
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	if (!transfer->damage)
+		return;
+	if (!virtio_gpu_damage_advance(vgdev, &bo->damage_version))
+		transfer->stamp.valid = false;
+	bo->damage_stamp.valid = false;
+	bo->damage_pending++;
+	transfer->stamp.version = bo->damage_version;
+	transfer->stamp.output = transfer->output;
+}
+
+void virtio_gpu_damage_completed(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_transfer *transfer,
+				 bool matched, bool success)
+{
+	struct virtio_gpu_object *bo = transfer->bo;
+	struct virtio_gpu_damage_stamp *stamp = &transfer->stamp;
+	struct virtio_gpu_damage_history *history = &vgdev->outputs[transfer->output].damage;
+
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	if (!transfer->damage)
+		return;
+	if (!matched) {
+		virtio_gpu_damage_taint_locked(vgdev, bo);
+		return;
+	}
+	bo->damage_pending--;
+	if (!success) {
+		bo->damage_stamp.valid = false;
+		virtio_gpu_damage_invalidate_locked(vgdev, transfer->output);
+		return;
+	}
+	if (stamp->valid && !vgdev->transfers_stopping && !vgdev->damage_broken &&
+	    !bo->damage_tainted && !bo->damage_pending && history->valid &&
+	    stamp->version == bo->damage_version &&
+	    stamp->cookie.device_epoch == vgdev->damage_epoch &&
+	    stamp->cookie.epoch == history->epoch && stamp->cookie.sequence <= history->sequence)
+		bo->damage_stamp = *stamp;
+}
+
+void virtio_gpu_damage_cancelled(struct virtio_gpu_transfer *transfer)
+{
+	if (transfer->damage) {
+		transfer->bo->damage_pending--;
+		transfer->bo->damage_stamp.valid = false;
+	}
+}
diff --git a/drivers/gpu/drm/virtio/virtgpu_damage.h b/drivers/gpu/drm/virtio/virtgpu_damage.h
new file mode 100644
index 0000000..7d108cd
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_damage.h
@@ -0,0 +1,64 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef VIRTGPU_DAMAGE_H
+#define VIRTGPU_DAMAGE_H
+
+#include <drm/drm_rect.h>
+
+#define VIRTIO_GPU_DAMAGE_HISTORY 8
+
+struct virtio_gpu_device;
+struct virtio_gpu_object;
+struct virtio_gpu_plane_state;
+struct virtio_gpu_transfer;
+struct drm_plane_state;
+
+struct virtio_gpu_damage_cookie {
+	u64 device_epoch;
+	u64 epoch;
+	u64 sequence;
+};
+
+struct virtio_gpu_damage_stamp {
+	struct virtio_gpu_damage_cookie cookie;
+	u64 version;
+	u32 output;
+	bool valid;
+};
+
+struct virtio_gpu_damage_history {
+	struct drm_rect entries[VIRTIO_GPU_DAMAGE_HISTORY];
+	u64 epoch;
+	u64 sequence;
+	u32 width;
+	u32 height;
+	bool valid;
+};
+
+void virtio_gpu_damage_init(struct virtio_gpu_device *vgdev);
+bool virtio_gpu_damage_eligible(struct virtio_gpu_device *vgdev,
+				const struct drm_plane_state *state);
+void virtio_gpu_damage_invalidate_locked(struct virtio_gpu_device *vgdev,
+					u32 output);
+void virtio_gpu_damage_invalidate(struct virtio_gpu_device *vgdev, u32 output);
+void virtio_gpu_damage_taint_locked(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object *bo);
+void virtio_gpu_damage_taint(struct virtio_gpu_device *vgdev,
+			     struct virtio_gpu_object *bo);
+void virtio_gpu_damage_backing(struct virtio_gpu_device *vgdev,
+			       struct virtio_gpu_object *bo);
+void virtio_gpu_damage_handle_open(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object *bo);
+void virtio_gpu_damage_reset_locked(struct virtio_gpu_device *vgdev);
+bool virtio_gpu_damage_begin(struct virtio_gpu_device *vgdev, u32 output,
+			     struct virtio_gpu_plane_state *state,
+			     const struct virtio_gpu_plane_state *old, bool modeset);
+bool virtio_gpu_damage_plan(struct virtio_gpu_device *vgdev,
+			    struct virtio_gpu_transfer *transfer);
+void virtio_gpu_damage_submitted(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_transfer *transfer);
+void virtio_gpu_damage_completed(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_transfer *transfer,
+				 bool matched, bool success);
+void virtio_gpu_damage_cancelled(struct virtio_gpu_transfer *transfer);
+
+#endif
diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed..232bcce 100644
--- a/drivers/gpu/drm/virtio/virtgpu_display.c
+++ b/drivers/gpu/drm/virtio/virtgpu_display.c
@@ -94,6 +94,8 @@ static void virtio_gpu_crtc_mode_set_nofb(struct drm_crtc *crtc)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct virtio_gpu_output *output = drm_crtc_to_virtio_gpu_output(crtc);
 
+	virtio_gpu_damage_invalidate(vgdev, output->index);
+
 	virtio_gpu_cmd_set_scanout(vgdev, output->index, 0,
 				   crtc->mode.hdisplay,
 				   crtc->mode.vdisplay, 0, 0);
@@ -114,6 +116,7 @@ static void virtio_gpu_crtc_atomic_disable(struct drm_crtc *crtc,
 	struct virtio_gpu_output *output = drm_crtc_to_virtio_gpu_output(crtc);
 
 	drm_crtc_vblank_off(crtc);
+	virtio_gpu_damage_invalidate(vgdev, output->index);
 
 	virtio_gpu_cmd_set_scanout(vgdev, output->index, 0, 0, 0, 0, 0);
 	virtio_gpu_notify(vgdev);
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f..7b28853 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -42,6 +42,7 @@
 #include <drm/drm_print.h>
 
 #include "virtgpu_drv.h"
+#include "virtgpu_transfer.h"
 
 #define PCI_DEVICE_ID_VIRTIO_GPU 0x1050
 
@@ -205,6 +206,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 		return error;
 	}
 
+	virtio_gpu_transfer_stop(vgdev);
 	if (vgdev->hibernated)
 		virtio_gpu_object_unref_all(vgdev);
 
@@ -226,11 +228,14 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
 	vdev->config->del_vqs(vdev);
 
 	return 0;
 
 err_resume:
+	virtio_gpu_transfer_start(vgdev);
 	virtgpu_hibernation_restore(vgdev);
 
 	drm_mode_config_helper_resume(dev);
@@ -251,6 +256,9 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	}
 
 	virtio_device_ready(vdev);
+	/* Quarantine refs may release a BO and queue its resource unref. */
+	virtio_gpu_transfer_cancel_all(vgdev);
+	virtio_gpu_transfer_start(vgdev);
 
 	virtgpu_hibernation_restore(vgdev);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index f3bbbe4..5135eeb 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -45,6 +45,8 @@
 
 #include <xen/xen.h>
 
+#include "virtgpu_damage.h"
+
 #define DRIVER_NAME "virtio_gpu"
 #define DRIVER_DESC "virtio GPU"
 
@@ -125,6 +127,14 @@ struct virtio_gpu_object {
 	/* for restoration of objects after hibernation */
 	struct virtio_gpu_object_params params;
 	struct list_head restore_node;
+
+	/* Host-content metadata, protected by ctrlq.qlock. */
+	struct virtio_gpu_damage_stamp damage_stamp;
+	u64 damage_version;
+	u32 damage_pending;
+	bool damage_tainted;
+	bool damage_backing_seen;
+	bool damage_handle_seen;
 };
 #define gem_to_virtio_gpu_obj(gobj) \
 	container_of((gobj), struct virtio_gpu_object, base.base)
@@ -155,6 +165,7 @@ struct virtio_gpu_object_array {
 
 struct virtio_gpu_vbuffer;
 struct virtio_gpu_device;
+struct virtio_gpu_transfer;
 
 typedef void (*virtio_gpu_resp_cb)(struct virtio_gpu_device *vgdev,
 				   struct virtio_gpu_vbuffer *vbuf);
@@ -193,6 +204,11 @@ struct virtio_gpu_vbuffer {
 	int resp_size;
 	virtio_gpu_resp_cb resp_cb;
 	void *resp_cb_data;
+	unsigned int used_len;
+	struct virtio_gpu_transfer *transfer;
+	/* Used only during submission, never by the response worker. */
+	struct virtio_gpu_object *damage_writer;
+	struct drm_rect *damage_rect;
 
 	struct virtio_gpu_object_array *objs;
 	struct list_head list;
@@ -214,6 +230,7 @@ struct virtio_gpu_output {
 	int cur_x;
 	int cur_y;
 	bool needs_modeset;
+	struct virtio_gpu_damage_history damage;
 };
 #define drm_crtc_to_virtio_gpu_output(x) \
 	container_of(x, struct virtio_gpu_output, crtc)
@@ -228,6 +245,10 @@ struct virtio_gpu_framebuffer {
 struct virtio_gpu_plane_state {
 	struct drm_plane_state base;
 	struct virtio_gpu_fence *fence;
+	struct virtio_gpu_transfer *transfer;
+	struct drm_rect frame_damage;
+	struct virtio_gpu_damage_cookie damage_cookie;
+	bool damage_eligible;
 };
 #define to_virtio_gpu_plane_state(x) \
 	container_of(x, struct virtio_gpu_plane_state, base)
@@ -266,6 +287,13 @@ struct virtio_gpu_device {
 	struct virtio_gpu_queue ctrlq;
 	struct virtio_gpu_queue cursorq;
 	bool vqs_released;
+	/* Transfer registry and admission are protected by ctrlq.qlock. */
+	struct list_head pending_transfers;
+	u8 transfer_count[VIRTIO_GPU_MAX_SCANOUTS];
+	bool transfers_stopping;
+	u64 damage_epoch;
+	bool damage_enabled;
+	bool damage_broken;
 	struct kmem_cache *vbufs;
 
 	atomic_t pending_commands;
@@ -388,6 +416,10 @@ void virtio_gpu_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
 					uint32_t x, uint32_t y,
 					struct virtio_gpu_object_array *objs,
 					struct virtio_gpu_fence *fence);
+int virtio_gpu_cmd_transfer_damage(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object_array *objs,
+				   struct virtio_gpu_transfer *transfer,
+				   struct drm_rect *rect);
 void virtio_gpu_panic_cmd_resource_flush(struct virtio_gpu_device *vgdev,
 					 uint32_t resource_id,
 					 uint32_t x, uint32_t y,
@@ -502,6 +534,8 @@ struct drm_plane *virtio_gpu_plane_init(struct virtio_gpu_device *vgdev,
 struct virtio_gpu_fence *virtio_gpu_fence_alloc(struct virtio_gpu_device *vgdev,
 						uint64_t base_fence_ctx,
 						uint32_t ring_idx);
+void virtio_gpu_fence_cancel(struct virtio_gpu_device *vgdev,
+			     struct virtio_gpu_fence *fence, int error);
 void virtio_gpu_fence_emit(struct virtio_gpu_device *vgdev,
 			  struct virtio_gpu_ctrl_hdr *cmd_hdr,
 			  struct virtio_gpu_fence *fence);
diff --git a/drivers/gpu/drm/virtio/virtgpu_fence.c b/drivers/gpu/drm/virtio/virtgpu_fence.c
index 8e46939..2dd1218 100644
--- a/drivers/gpu/drm/virtio/virtgpu_fence.c
+++ b/drivers/gpu/drm/virtio/virtgpu_fence.c
@@ -107,6 +107,30 @@ void virtio_gpu_fence_emit(struct virtio_gpu_device *vgdev,
 	}
 }
 
+/* Remove only this fence; cancellation is not completion of earlier work. */
+void virtio_gpu_fence_cancel(struct virtio_gpu_device *vgdev,
+			     struct virtio_gpu_fence *fence, int error)
+{
+	struct virtio_gpu_fence_driver *drv = &vgdev->fence_drv;
+	struct virtio_gpu_fence *entry;
+	unsigned long flags;
+	bool found = false;
+
+	spin_lock_irqsave(&drv->lock, flags);
+	list_for_each_entry(entry, &drv->fences, node) {
+		if (entry != fence)
+			continue;
+		list_del_init(&entry->node);
+		dma_fence_set_error(&entry->f, error);
+		dma_fence_signal_locked(&entry->f);
+		found = true;
+		break;
+	}
+	spin_unlock_irqrestore(&drv->lock, flags);
+	if (found)
+		dma_fence_put(&fence->f);
+}
+
 void virtio_gpu_fence_event_process(struct virtio_gpu_device *vgdev,
 				    u64 fence_id)
 {
diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a..4fb919e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_gem.c
+++ b/drivers/gpu/drm/virtio/virtgpu_gem.c
@@ -106,6 +106,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct virtio_gpu_object_array *objs;
 
+	/* Includes GEM_OPEN by name, which does not pass through PRIME export. */
+	virtio_gpu_damage_handle_open(vgdev, gem_to_virtio_gpu_obj(obj));
+
 	if (!vgdev->has_virgl_3d)
 		goto out_notify;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf..011ca4c 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -33,6 +33,7 @@
 #include <drm/drm_print.h>
 
 #include "virtgpu_drv.h"
+#include "virtgpu_transfer.h"
 
 static void virtio_gpu_config_changed_work_func(struct work_struct *work)
 {
@@ -188,6 +189,7 @@ int virtio_gpu_init(struct virtio_device *vdev, struct drm_device *dev)
 	init_waitqueue_head(&vgdev->resp_wq);
 	virtio_gpu_init_vq(&vgdev->ctrlq, virtio_gpu_dequeue_ctrl_func);
 	virtio_gpu_init_vq(&vgdev->cursorq, virtio_gpu_dequeue_cursor_func);
+	virtio_gpu_transfer_init(vgdev);
 
 	vgdev->fence_drv.context = dma_fence_context_alloc(1);
 	spin_lock_init(&vgdev->fence_drv.lock);
@@ -347,12 +349,17 @@ void virtio_gpu_deinit(struct drm_device *dev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 
 	unregister_pm_notifier(&vgdev->pm_nb);
+	virtio_gpu_transfer_stop(vgdev);
 	flush_work(&vgdev->obj_free_work);
 	flush_work(&vgdev->ctrlq.dequeue_work);
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 	virtio_reset_device(vgdev->vdev);
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
 	virtio_gpu_reclaim_vbufs(vgdev);
+	virtio_gpu_transfer_cancel_all(vgdev);
+	flush_work(&vgdev->obj_free_work);
 	vgdev->vdev->config->del_vqs(vgdev->vdev);
 	mutex_destroy(&vgdev->obj_restore_lock);
 }
diff --git a/drivers/gpu/drm/virtio/virtgpu_object.c b/drivers/gpu/drm/virtio/virtgpu_object.c
index 4989948..d34c62c 100644
--- a/drivers/gpu/drm/virtio/virtgpu_object.c
+++ b/drivers/gpu/drm/virtio/virtgpu_object.c
@@ -308,6 +308,7 @@ int virtio_gpu_object_restore_all(struct virtio_gpu_device *vgdev)
 	mutex_lock(&vgdev->obj_restore_lock);
 	list_for_each_entry_safe(bo, tmp, &vgdev->obj_restore_list,
 				 restore_node) {
+		virtio_gpu_damage_taint(vgdev, bo);
 		if (drm_gem_is_imported(&bo->base.base)) {
 			ret = virtgpu_dma_buf_obj_resubmit(vgdev, bo);
 			if (ret)
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 20aa3d1..ad77686 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -35,6 +35,7 @@
 #include <drm/drm_print.h>
 
 #include "virtgpu_drv.h"
+#include "virtgpu_transfer.h"
 
 static const uint32_t virtio_gpu_formats[] = {
 	DRM_FORMAT_HOST_XRGB8888,
@@ -91,12 +92,33 @@ drm_plane_state *virtio_gpu_plane_duplicate_state(struct drm_plane *plane)
 	return &new->base;
 }
 
+static struct drm_plane_state *virtio_gpu_plane_create_state(struct drm_plane *plane)
+{
+	struct virtio_gpu_plane_state *state;
+
+	state = kzalloc_obj(*state);
+	if (!state)
+		return ERR_PTR(-ENOMEM);
+	__drm_atomic_helper_plane_state_init(&state->base, plane);
+	return &state->base;
+}
+
+static void virtio_gpu_plane_destroy_state(struct drm_plane *plane,
+					   struct drm_plane_state *state)
+{
+	struct virtio_gpu_plane_state *vgstate = to_virtio_gpu_plane_state(state);
+
+	virtio_gpu_transfer_put(vgstate->transfer);
+	__drm_atomic_helper_plane_destroy_state(state);
+	kfree(vgstate);
+}
+
 static const struct drm_plane_funcs virtio_gpu_plane_funcs = {
 	.update_plane		= drm_atomic_helper_update_plane,
 	.disable_plane		= drm_atomic_helper_disable_plane,
-	.atomic_create_state = drm_atomic_helper_plane_create_state,
+	.atomic_create_state = virtio_gpu_plane_create_state,
 	.atomic_duplicate_state = virtio_gpu_plane_duplicate_state,
-	.atomic_destroy_state	= drm_atomic_helper_plane_destroy_state,
+	.atomic_destroy_state	= virtio_gpu_plane_destroy_state,
 	DRM_PANIC_PLANE_FUNCS,
 };
 
@@ -135,6 +157,21 @@ static int virtio_gpu_plane_atomic_check(struct drm_plane *plane,
 						  DRM_PLANE_NO_SCALING,
 						  DRM_PLANE_NO_SCALING,
 						  is_cursor, true);
+	if (!ret && !is_cursor) {
+		struct virtio_gpu_plane_state *vgstate = to_virtio_gpu_plane_state(new_plane_state);
+		struct virtio_gpu_device *vgdev = plane->dev->dev_private;
+		bool ignore = new_plane_state->ignore_damage_clips;
+
+		vgstate->damage_eligible = virtio_gpu_damage_eligible(vgdev, new_plane_state) &&
+			new_plane_state->crtc_w == crtc_state->mode.hdisplay &&
+			new_plane_state->crtc_h == crtc_state->mode.vdisplay;
+		/* Save frame damage before the per-resource FB-switch fallback. */
+		new_plane_state->ignore_damage_clips = false;
+		if (!drm_atomic_helper_damage_merged(old_plane_state, new_plane_state,
+						    &vgstate->frame_damage))
+			vgstate->frame_damage = (struct drm_rect) {};
+		new_plane_state->ignore_damage_clips = ignore;
+	}
 	return ret;
 }
 
@@ -185,6 +222,37 @@ static void virtio_gpu_update_dumb_bo(struct virtio_gpu_device *vgdev,
 					   objs, NULL);
 }
 
+static bool virtio_gpu_update_damage(struct virtio_gpu_device *vgdev,
+				     struct virtio_gpu_plane_state *state,
+				     struct drm_rect *rect)
+{
+	struct virtio_gpu_transfer *transfer = state->transfer;
+	struct virtio_gpu_object *bo = gem_to_virtio_gpu_obj(state->base.fb->obj[0]);
+	struct virtio_gpu_object_array *objs = NULL;
+	int ret;
+
+	state->transfer = NULL;
+	if (transfer)
+		objs = virtio_gpu_array_alloc(1);
+	if (!objs) {
+		virtio_gpu_transfer_put(transfer);
+		goto fallback;
+	}
+	transfer->damage = true;
+	transfer->stamp.cookie = state->damage_cookie;
+	transfer->full = DRM_RECT_INIT(0, 0, state->base.fb->width, state->base.fb->height);
+	transfer->pitch = state->base.fb->pitches[0];
+	virtio_gpu_array_add_obj(objs, &bo->base.base);
+	ret = virtio_gpu_cmd_transfer_damage(vgdev, objs, transfer, rect);
+	if (!ret)
+		return true;
+fallback:
+	/* An unobserved fallback write must never leave a reusable stamp. */
+	virtio_gpu_damage_taint(vgdev, bo);
+	*rect = DRM_RECT_INIT(0, 0, state->base.fb->width, state->base.fb->height);
+	return false;
+}
+
 /* For drm_panic */
 static void virtio_gpu_panic_resource_flush(struct drm_plane *plane,
 					    uint32_t x, uint32_t y,
@@ -250,6 +318,9 @@ static void virtio_gpu_primary_plane_update(struct drm_plane *plane,
 	struct virtio_gpu_output *output = NULL;
 	struct virtio_gpu_object *bo;
 	struct drm_rect rect;
+	struct virtio_gpu_plane_state *vgstate = to_virtio_gpu_plane_state(plane->state);
+	struct drm_crtc_state *crtc_state;
+	bool tracked;
 
 	if (plane->state->crtc)
 		output = drm_crtc_to_virtio_gpu_output(plane->state->crtc);
@@ -259,6 +330,7 @@ static void virtio_gpu_primary_plane_update(struct drm_plane *plane,
 		return;
 
 	if (!plane->state->fb || !output->crtc.state->active) {
+		virtio_gpu_damage_invalidate(vgdev, output->index);
 		DRM_DEBUG("nofb\n");
 		virtio_gpu_cmd_set_scanout(vgdev, output->index, 0,
 					   plane->state->src_w >> 16,
@@ -268,12 +340,25 @@ static void virtio_gpu_primary_plane_update(struct drm_plane *plane,
 		return;
 	}
 
-	if (!drm_atomic_helper_damage_merged(old_state, plane->state, &rect))
-		return;
-
 	bo = gem_to_virtio_gpu_obj(plane->state->fb->obj[0]);
-	if (bo->dumb)
-		virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
+	crtc_state = drm_atomic_get_new_crtc_state(state, plane->state->crtc);
+	tracked = virtio_gpu_damage_begin(vgdev, output->index, vgstate,
+		to_virtio_gpu_plane_state(old_state),
+		crtc_state && drm_atomic_crtc_needs_modeset(crtc_state));
+	if (tracked) {
+		if (!virtio_gpu_update_damage(vgdev, vgstate, &rect))
+			virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
+		/* A binding change still needs SET_SCANOUT and a valid flush. */
+		if (!drm_rect_visible(&rect))
+			rect = DRM_RECT_INIT(0, 0, plane->state->fb->width,
+					     plane->state->fb->height);
+	} else {
+		virtio_gpu_damage_invalidate(vgdev, output->index);
+		if (!drm_atomic_helper_damage_merged(old_state, plane->state, &rect))
+			return;
+		if (bo->dumb)
+			virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
+	}
 
 	if (plane->state->fb != old_state->fb ||
 	    plane->state->src_w != old_state->src_w ||
@@ -373,6 +458,9 @@ static int virtio_gpu_plane_prepare_fb(struct drm_plane *plane,
 	bo = gem_to_virtio_gpu_obj(vgfb->base.obj[0]);
 
 	drm_gem_plane_helper_prepare_fb(plane, new_state);
+	if (vgplane_st->damage_eligible)
+		vgplane_st->transfer = virtio_gpu_transfer_alloc(vgdev, bo,
+			drm_crtc_to_virtio_gpu_output(new_state->crtc)->index);
 
 	if (!bo || (plane->type == DRM_PLANE_TYPE_PRIMARY && !bo->guest_blob))
 		return 0;
@@ -423,6 +511,8 @@ static void virtio_gpu_plane_cleanup_fb(struct drm_plane *plane,
 		return;
 
 	vgplane_st = to_virtio_gpu_plane_state(state);
+	virtio_gpu_transfer_put(vgplane_st->transfer);
+	vgplane_st->transfer = NULL;
 	if (vgplane_st->fence) {
 		dma_fence_put(&vgplane_st->fence->f);
 		vgplane_st->fence = NULL;
@@ -457,6 +547,7 @@ static void virtio_gpu_cursor_plane_update(struct drm_plane *plane,
 		vgfb = to_virtio_gpu_framebuffer(plane->state->fb);
 		vgplane_st = to_virtio_gpu_plane_state(plane->state);
 		bo = gem_to_virtio_gpu_obj(vgfb->base.obj[0]);
+		virtio_gpu_damage_taint(vgdev, bo);
 		handle = bo->hw_res_handle;
 	} else {
 		handle = 0;
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b..6b00703 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -114,6 +114,9 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	bool blob = bo->host3d_blob || bo->guest_blob;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 
+	/* Taint before making a shared allocation visible, even on failure. */
+	virtio_gpu_damage_taint(vgdev, bo);
+
 	if (!blob) {
 		if (vgdev->has_resource_assign_uuid) {
 			ret = virtio_gpu_resource_assign_uuid(vgdev, bo);
@@ -349,14 +352,19 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
 		}
 	}
 
-	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
-		return drm_gem_prime_import(dev, buf);
+	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d) {
+		obj = drm_gem_prime_import(dev, buf);
+		if (!IS_ERR(obj))
+			virtio_gpu_damage_taint(vgdev, gem_to_virtio_gpu_obj(obj));
+		return obj;
+	}
 
 	bo = kzalloc_obj(*bo);
 	if (!bo)
 		return ERR_PTR(-ENOMEM);
 
 	INIT_LIST_HEAD(&bo->restore_node);
+	virtio_gpu_damage_taint(vgdev, bo);
 
 	obj = &bo->base.base;
 	obj->resv = buf->resv;
diff --git a/drivers/gpu/drm/virtio/virtgpu_trace.h b/drivers/gpu/drm/virtio/virtgpu_trace.h
index 227bf0a..e07d4a8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_trace.h
+++ b/drivers/gpu/drm/virtio/virtgpu_trace.h
@@ -49,6 +49,52 @@ DEFINE_EVENT(virtio_gpu_cmd, virtio_gpu_cmd_response,
 	TP_ARGS(vq, hdr, seqno)
 );
 
+TRACE_EVENT(virtio_gpu_upload,
+	TP_PROTO(u32 resource, u64 sequence, const struct drm_rect *rect),
+	TP_ARGS(resource, sequence, rect),
+	TP_STRUCT__entry(
+		__field(u32, resource)
+		__field(u64, sequence)
+		__field(int, x)
+		__field(int, y)
+		__field(int, width)
+		__field(int, height)
+	),
+	TP_fast_assign(
+		__entry->resource = resource;
+		__entry->sequence = sequence;
+		__entry->x = rect->x1;
+		__entry->y = rect->y1;
+		__entry->width = drm_rect_width(rect);
+		__entry->height = drm_rect_height(rect);
+	),
+	TP_printk("resource=%u sequence=%llu x=%d y=%d width=%d height=%d",
+		  __entry->resource, __entry->sequence, __entry->x, __entry->y,
+		  __entry->width, __entry->height)
+);
+
+TRACE_EVENT(virtio_gpu_transfer,
+	TP_PROTO(u32 resource, u32 output, u64 fence_id, u32 state, u32 used_len),
+	TP_ARGS(resource, output, fence_id, state, used_len),
+	TP_STRUCT__entry(
+		__field(u32, resource)
+		__field(u32, output)
+		__field(u64, fence_id)
+		__field(u32, state)
+		__field(u32, used_len)
+	),
+	TP_fast_assign(
+		__entry->resource = resource;
+		__entry->output = output;
+		__entry->fence_id = fence_id;
+		__entry->state = state;
+		__entry->used_len = used_len;
+	),
+	TP_printk("resource=%u output=%u fence_id=%llu state=%u used_len=%u",
+		  __entry->resource, __entry->output, __entry->fence_id,
+		  __entry->state, __entry->used_len)
+);
+
 #endif
 
 #undef TRACE_INCLUDE_PATH
diff --git a/drivers/gpu/drm/virtio/virtgpu_transfer.c b/drivers/gpu/drm/virtio/virtgpu_transfer.c
new file mode 100644
index 0000000..1e71e3e
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_transfer.c
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include "virtgpu_transfer.h"
+#include "virtgpu_trace.h"
+
+static void virtio_gpu_transfer_release(struct kref *ref)
+{
+	struct virtio_gpu_transfer *transfer =
+		container_of(ref, struct virtio_gpu_transfer, ref);
+
+	dma_fence_put(&transfer->fence->f);
+	drm_gem_object_put(&transfer->bo->base.base);
+	kfree(transfer);
+}
+
+void virtio_gpu_transfer_put(struct virtio_gpu_transfer *transfer)
+{
+	if (transfer)
+		kref_put(&transfer->ref, virtio_gpu_transfer_release);
+}
+
+void virtio_gpu_transfer_init(struct virtio_gpu_device *vgdev)
+{
+	INIT_LIST_HEAD(&vgdev->pending_transfers);
+	virtio_gpu_damage_init(vgdev);
+}
+
+struct virtio_gpu_transfer *
+virtio_gpu_transfer_alloc(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_object *bo, u32 output)
+{
+	struct virtio_gpu_transfer *transfer;
+
+	if (output >= VIRTIO_GPU_MAX_SCANOUTS)
+		return NULL;
+	transfer = kzalloc_obj(*transfer);
+	if (!transfer)
+		return NULL;
+	transfer->fence = virtio_gpu_fence_alloc(vgdev, vgdev->fence_drv.context, 0);
+	if (!transfer->fence) {
+		kfree(transfer);
+		return NULL;
+	}
+	kref_init(&transfer->ref);
+	INIT_LIST_HEAD(&transfer->pending);
+	drm_gem_object_get(&bo->base.base);
+	transfer->bo = bo;
+	transfer->output = output;
+	return transfer;
+}
+
+/* Admission and publication share the descriptor-insertion critical section. */
+int virtio_gpu_transfer_admit(struct virtio_gpu_device *vgdev,
+			      struct virtio_gpu_transfer *transfer)
+{
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	if (vgdev->transfers_stopping)
+		return -ENODEV;
+	if (vgdev->transfer_count[transfer->output] >= VIRTIO_GPU_TRANSFER_LIMIT)
+		return -EBUSY;
+	return 0;
+}
+
+void virtio_gpu_transfer_publish(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_transfer *transfer)
+{
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	transfer->fence_id = transfer->fence->fence_id;
+	transfer->state = VIRTIO_GPU_TRANSFER_QUEUED;
+	virtio_gpu_damage_submitted(vgdev, transfer);
+	kref_get(&transfer->ref);
+	list_add_tail(&transfer->pending, &vgdev->pending_transfers);
+	vgdev->transfer_count[transfer->output]++;
+	trace_virtio_gpu_transfer(transfer->bo->hw_res_handle, transfer->output,
+				  transfer->fence_id, transfer->state, 0);
+}
+
+bool virtio_gpu_transfer_reply(struct virtio_gpu_device *vgdev,
+			       struct virtio_gpu_transfer *transfer,
+			       const struct virtio_gpu_ctrl_hdr *response,
+			       unsigned int length)
+{
+	bool cancel_fence;
+	bool matched = false;
+	u32 type;
+
+	/* Never infer this command's completion from a later generic fence. */
+	if (length == sizeof(*response) &&
+	    (response->flags & cpu_to_le32(VIRTIO_GPU_FLAG_FENCE)) &&
+	    le64_to_cpu(response->fence_id) == transfer->fence_id) {
+		type = le32_to_cpu(response->type);
+		matched = type == VIRTIO_GPU_RESP_OK_NODATA ||
+			  (type >= VIRTIO_GPU_RESP_ERR_UNSPEC &&
+			   type <= VIRTIO_GPU_RESP_ERR_INVALID_CONTEXT_ID);
+	}
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	if (transfer->state != VIRTIO_GPU_TRANSFER_QUEUED) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return false;
+	}
+	virtio_gpu_damage_completed(vgdev, transfer, matched,
+		matched && response->type == cpu_to_le32(VIRTIO_GPU_RESP_OK_NODATA));
+	if (matched) {
+		transfer->state = response->type == cpu_to_le32(VIRTIO_GPU_RESP_OK_NODATA) ?
+			VIRTIO_GPU_TRANSFER_COMPLETE : VIRTIO_GPU_TRANSFER_FAILED;
+		list_del_init(&transfer->pending);
+		vgdev->transfer_count[transfer->output]--;
+	} else {
+		/* Keep the registry's GEM reference until the host is quiescent. */
+		transfer->state = VIRTIO_GPU_TRANSFER_UNCERTAIN;
+	}
+	trace_virtio_gpu_transfer(transfer->bo->hw_res_handle, transfer->output,
+				  transfer->fence_id, transfer->state, length);
+	cancel_fence = !matched ||
+		response->type != cpu_to_le32(VIRTIO_GPU_RESP_OK_NODATA);
+	spin_unlock(&vgdev->ctrlq.qlock);
+
+	if (cancel_fence)
+		virtio_gpu_fence_cancel(vgdev, transfer->fence, -EIO);
+	if (matched)
+		virtio_gpu_transfer_put(transfer);
+	return matched;
+}
+
+void virtio_gpu_transfer_stop(struct virtio_gpu_device *vgdev)
+{
+	spin_lock(&vgdev->ctrlq.qlock);
+	vgdev->transfers_stopping = true;
+	virtio_gpu_damage_reset_locked(vgdev);
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+void virtio_gpu_transfer_start(struct virtio_gpu_device *vgdev)
+{
+	spin_lock(&vgdev->ctrlq.qlock);
+	vgdev->transfers_stopping = false;
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+/* The device has been reset and dequeue work drained before calling this. */
+void virtio_gpu_transfer_cancel_all(struct virtio_gpu_device *vgdev)
+{
+	struct virtio_gpu_transfer *transfer, *next;
+	LIST_HEAD(cancelled);
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	list_splice_init(&vgdev->pending_transfers, &cancelled);
+	list_for_each_entry(transfer, &cancelled, pending) {
+		virtio_gpu_damage_cancelled(transfer);
+		transfer->state = VIRTIO_GPU_TRANSFER_CANCELLED;
+		vgdev->transfer_count[transfer->output]--;
+	}
+	spin_unlock(&vgdev->ctrlq.qlock);
+
+	list_for_each_entry_safe(transfer, next, &cancelled, pending) {
+		list_del_init(&transfer->pending);
+		virtio_gpu_fence_cancel(vgdev, transfer->fence, -ENODEV);
+		trace_virtio_gpu_transfer(transfer->bo->hw_res_handle, transfer->output,
+					  transfer->fence_id, transfer->state, 0);
+		virtio_gpu_transfer_put(transfer);
+	}
+}
diff --git a/drivers/gpu/drm/virtio/virtgpu_transfer.h b/drivers/gpu/drm/virtio/virtgpu_transfer.h
new file mode 100644
index 0000000..3d922f5
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_transfer.h
@@ -0,0 +1,51 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef VIRTGPU_TRANSFER_H
+#define VIRTGPU_TRANSFER_H
+
+#include "virtgpu_drv.h"
+
+#define VIRTIO_GPU_TRANSFER_LIMIT 8
+
+enum virtio_gpu_transfer_state {
+	VIRTIO_GPU_TRANSFER_PREPARED,
+	VIRTIO_GPU_TRANSFER_QUEUED,
+	VIRTIO_GPU_TRANSFER_COMPLETE,
+	VIRTIO_GPU_TRANSFER_FAILED,
+	VIRTIO_GPU_TRANSFER_UNCERTAIN,
+	VIRTIO_GPU_TRANSFER_CANCELLED,
+};
+
+/* No plane-state pointers: the queue and registry own independent references. */
+struct virtio_gpu_transfer {
+	struct kref ref;
+	struct list_head pending;
+	struct virtio_gpu_object *bo;
+	struct virtio_gpu_fence *fence;
+	u64 fence_id;
+	u32 output;
+	enum virtio_gpu_transfer_state state;
+	bool damage;
+	struct virtio_gpu_damage_stamp stamp;
+	struct drm_rect full;
+	struct drm_rect upload;
+	u32 pitch;
+};
+
+void virtio_gpu_transfer_init(struct virtio_gpu_device *vgdev);
+struct virtio_gpu_transfer *
+virtio_gpu_transfer_alloc(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_object *bo, u32 output);
+void virtio_gpu_transfer_put(struct virtio_gpu_transfer *transfer);
+int virtio_gpu_transfer_admit(struct virtio_gpu_device *vgdev,
+			      struct virtio_gpu_transfer *transfer);
+void virtio_gpu_transfer_publish(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_transfer *transfer);
+bool virtio_gpu_transfer_reply(struct virtio_gpu_device *vgdev,
+			       struct virtio_gpu_transfer *transfer,
+			       const struct virtio_gpu_ctrl_hdr *response,
+			       unsigned int length);
+void virtio_gpu_transfer_stop(struct virtio_gpu_device *vgdev);
+void virtio_gpu_transfer_start(struct virtio_gpu_device *vgdev);
+void virtio_gpu_transfer_cancel_all(struct virtio_gpu_device *vgdev);
+
+#endif
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index 2127196..2f8d018 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -36,6 +36,7 @@
 
 #include "virtgpu_drv.h"
 #include "virtgpu_trace.h"
+#include "virtgpu_transfer.h"
 
 #define MAX_INLINE_CMD_SIZE   96
 #define MAX_INLINE_RESP_SIZE  24
@@ -202,6 +203,7 @@ static void *virtio_gpu_alloc_cmd_cb(struct virtio_gpu_device *vgdev,
 static void free_vbuf(struct virtio_gpu_device *vgdev,
 		      struct virtio_gpu_vbuffer *vbuf)
 {
+	virtio_gpu_transfer_put(vbuf->transfer);
 	if (vbuf->resp_size > MAX_INLINE_RESP_SIZE)
 		kfree(vbuf->resp_buf);
 	kvfree(vbuf->data_buf);
@@ -249,6 +251,7 @@ static void reclaim_vbufs(struct virtqueue *vq, struct list_head *reclaim_list)
 	int freed = 0;
 
 	while ((vbuf = virtqueue_get_buf(vq, &len))) {
+		vbuf->used_len = len;
 		list_add_tail(&vbuf->list, reclaim_list);
 		freed++;
 	}
@@ -304,6 +307,25 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 
 	list_for_each_entry(entry, &reclaim_list, list) {
 		resp = (struct virtio_gpu_ctrl_hdr *)entry->resp_buf;
+		if (entry->transfer) {
+			if (!virtio_gpu_transfer_reply(vgdev, entry->transfer, resp,
+						       entry->used_len)) {
+				DRM_ERROR_RATELIMITED("invalid transfer response, resource %u\n",
+						      entry->transfer->bo->hw_res_handle);
+				continue;
+			}
+		}
+		if (entry->used_len < sizeof(*resp) || entry->used_len > entry->resp_size) {
+			spin_lock(&vgdev->ctrlq.qlock);
+			virtio_gpu_damage_reset_locked(vgdev);
+			spin_unlock(&vgdev->ctrlq.qlock);
+			continue;
+		}
+		if (le32_to_cpu(resp->type) >= VIRTIO_GPU_RESP_ERR_UNSPEC) {
+			spin_lock(&vgdev->ctrlq.qlock);
+			virtio_gpu_damage_reset_locked(vgdev);
+			spin_unlock(&vgdev->ctrlq.qlock);
+		}
 
 		trace_virtio_gpu_cmd_response(vgdev->ctrlq.vq, resp, entry->seqno);
 
@@ -453,6 +475,7 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int incnt)
 {
 	struct virtqueue *vq = vgdev->ctrlq.vq;
+	bool checked = vbuf->transfer;
 	int ret, idx;
 
 	if (!drm_dev_enter(vgdev->ddev, &idx)) {
@@ -482,6 +505,37 @@ again:
 		}
 		goto again;
 	}
+	if (checked) {
+		ret = virtio_gpu_transfer_admit(vgdev, vbuf->transfer);
+		if (ret)
+			goto err_unlock;
+		if (vbuf->transfer->damage) {
+			struct virtio_gpu_transfer *transfer = vbuf->transfer;
+			struct virtio_gpu_transfer_to_host_2d *cmd = (void *)vbuf->buf;
+			bool copy = virtio_gpu_damage_plan(vgdev, transfer);
+			struct drm_rect *rect = &transfer->upload;
+
+			*vbuf->damage_rect = *rect;
+			vbuf->damage_rect = NULL;
+			if (!copy) {
+				trace_virtio_gpu_upload(transfer->bo->hw_res_handle,
+					transfer->stamp.cookie.sequence, rect);
+				spin_unlock(&vgdev->ctrlq.qlock);
+				virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
+				drm_dev_exit(idx);
+				return 0;
+			}
+			cmd->r.x = cpu_to_le32(rect->x1);
+			cmd->r.y = cpu_to_le32(rect->y1);
+			cmd->r.width = cpu_to_le32(drm_rect_width(rect));
+			cmd->r.height = cpu_to_le32(drm_rect_height(rect));
+			cmd->offset = cpu_to_le64((u64)rect->y1 * transfer->pitch + rect->x1 * 4);
+		}
+	}
+	if (vbuf->damage_writer) {
+		virtio_gpu_damage_taint_locked(vgdev, vbuf->damage_writer);
+		vbuf->damage_writer = NULL;
+	}
 
 	/* now that the position of the vbuf in the virtqueue is known, we can
 	 * finally set the fence id
@@ -489,14 +543,26 @@ again:
 	if (fence) {
 		virtio_gpu_fence_emit(vgdev, virtio_gpu_vbuf_ctrl_hdr(vbuf),
 				      fence);
-		if (vbuf->objs) {
+		if (vbuf->objs && !checked) {
 			virtio_gpu_array_add_fence(vbuf->objs, &fence->f);
 			virtio_gpu_array_unlock_resv(vbuf->objs);
 		}
 	}
 
 	ret = virtqueue_add_sgs(vq, sgs, outcnt, incnt, vbuf, GFP_ATOMIC);
+	if (ret)
+		virtio_gpu_damage_reset_locked(vgdev);
+	if (checked && ret)
+		goto err_unlock;
 	WARN_ON(ret);
+	if (checked) {
+		virtio_gpu_transfer_publish(vgdev, vbuf->transfer);
+		if (vbuf->transfer->damage)
+			trace_virtio_gpu_upload(vbuf->transfer->bo->hw_res_handle,
+				vbuf->transfer->stamp.cookie.sequence, &vbuf->transfer->upload);
+		virtio_gpu_array_add_fence(vbuf->objs, &fence->f);
+		virtio_gpu_array_unlock_resv(vbuf->objs);
+	}
 
 	vbuf->seqno = ++vgdev->ctrlq.seqno;
 	trace_virtio_gpu_cmd_queue(vq, virtio_gpu_vbuf_ctrl_hdr(vbuf), vbuf->seqno);
@@ -507,6 +573,13 @@ again:
 
 	drm_dev_exit(idx);
 	return 0;
+
+err_unlock:
+	spin_unlock(&vgdev->ctrlq.qlock);
+	virtio_gpu_fence_cancel(vgdev, fence, ret);
+	virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
+	drm_dev_exit(idx);
+	return ret;
 }
 
 /* For drm_panic */
@@ -689,6 +762,9 @@ void virtio_gpu_cmd_create_resource(struct virtio_gpu_device *vgdev,
 	struct virtio_gpu_resource_create_2d *cmd_p;
 	struct virtio_gpu_vbuffer *vbuf;
 
+	if (bo->created)
+		virtio_gpu_damage_taint(vgdev, bo);
+
 	cmd_p = virtio_gpu_alloc_cmd(vgdev, &vbuf, sizeof(*cmd_p));
 	memset(cmd_p, 0, sizeof(*cmd_p));
 	vbuf->objs = objs;
@@ -722,6 +798,9 @@ void virtio_gpu_cmd_unref_resource(struct virtio_gpu_device *vgdev,
 	struct virtio_gpu_vbuffer *vbuf;
 	int ret;
 
+	if (no_cb)
+		virtio_gpu_damage_taint(vgdev, bo);
+
 	if (no_cb) {
 		cmd_p = virtio_gpu_alloc_cmd_cb(vgdev, &vbuf, sizeof(*cmd_p),
 						NULL);
@@ -841,12 +920,14 @@ int virtio_gpu_panic_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
 	return virtio_gpu_panic_queue_ctrl_buffer(vgdev, vbuf);
 }
 
-void virtio_gpu_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
-					uint64_t offset,
-					uint32_t width, uint32_t height,
-					uint32_t x, uint32_t y,
-					struct virtio_gpu_object_array *objs,
-					struct virtio_gpu_fence *fence)
+static int virtio_gpu_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
+					  uint64_t offset,
+					  uint32_t width, uint32_t height,
+					  uint32_t x, uint32_t y,
+					  struct virtio_gpu_object_array *objs,
+					  struct virtio_gpu_fence *fence,
+					  struct virtio_gpu_transfer *transfer,
+					  struct drm_rect *rect)
 {
 	struct virtio_gpu_object *bo = gem_to_virtio_gpu_obj(objs->objs[0]);
 	struct virtio_gpu_transfer_to_host_2d *cmd_p;
@@ -860,6 +941,10 @@ void virtio_gpu_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
 	cmd_p = virtio_gpu_alloc_cmd(vgdev, &vbuf, sizeof(*cmd_p));
 	memset(cmd_p, 0, sizeof(*cmd_p));
 	vbuf->objs = objs;
+	vbuf->transfer = transfer;
+	vbuf->damage_rect = rect;
+	if (!transfer || !transfer->damage)
+		vbuf->damage_writer = bo;
 
 	cmd_p->hdr.type = cpu_to_le32(VIRTIO_GPU_CMD_TRANSFER_TO_HOST_2D);
 	cmd_p->resource_id = cpu_to_le32(bo->hw_res_handle);
@@ -869,7 +954,36 @@ void virtio_gpu_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
 	cmd_p->r.x = cpu_to_le32(x);
 	cmd_p->r.y = cpu_to_le32(y);
 
-	virtio_gpu_queue_fenced_ctrl_buffer(vgdev, vbuf, fence);
+	return virtio_gpu_queue_fenced_ctrl_buffer(vgdev, vbuf, fence);
+}
+
+void virtio_gpu_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
+					u64 offset, u32 width, u32 height,
+					u32 x, u32 y,
+					struct virtio_gpu_object_array *objs,
+					struct virtio_gpu_fence *fence)
+{
+	virtio_gpu_transfer_to_host_2d(vgdev, offset, width, height, x, y,
+				       objs, fence, NULL, NULL);
+}
+
+/* Consumes the prepared ticket and array, including on a no-copy decision. */
+int virtio_gpu_cmd_transfer_damage(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object_array *objs,
+				   struct virtio_gpu_transfer *transfer,
+				   struct drm_rect *rect)
+{
+	int ret;
+
+	ret = virtio_gpu_lock_one_resv_uninterruptible(objs);
+	if (ret) {
+		virtio_gpu_array_put_free(objs);
+		virtio_gpu_transfer_put(transfer);
+		return ret;
+	}
+	return virtio_gpu_transfer_to_host_2d(vgdev, 0,
+		drm_rect_width(&transfer->full), drm_rect_height(&transfer->full),
+		0, 0, objs, transfer->fence, transfer, rect);
 }
 
 static void
@@ -1294,6 +1408,7 @@ void virtio_gpu_cmd_transfer_to_host_3d(struct virtio_gpu_device *vgdev,
 	memset(cmd_p, 0, sizeof(*cmd_p));
 
 	vbuf->objs = objs;
+	vbuf->damage_writer = bo;
 
 	cmd_p->hdr.type = cpu_to_le32(VIRTIO_GPU_CMD_TRANSFER_TO_HOST_3D);
 	cmd_p->hdr.ctx_id = cpu_to_le32(ctx_id);
@@ -1325,6 +1440,7 @@ void virtio_gpu_cmd_transfer_from_host_3d(struct virtio_gpu_device *vgdev,
 	memset(cmd_p, 0, sizeof(*cmd_p));
 
 	vbuf->objs = objs;
+	vbuf->damage_writer = bo;
 
 	if (virtio_gpu_is_shmem(bo) && use_dma_api) {
 		/*
@@ -1386,6 +1502,7 @@ void virtio_gpu_object_attach(struct virtio_gpu_device *vgdev,
 {
 	if (obj->attached)
 		return;
+	virtio_gpu_damage_backing(vgdev, obj);
 
 	virtio_gpu_cmd_resource_attach_backing(vgdev, obj->hw_res_handle,
 					       ents, nents, NULL);
@@ -1399,6 +1516,7 @@ void virtio_gpu_object_detach(struct virtio_gpu_device *vgdev,
 {
 	if (!obj->attached)
 		return;
+	virtio_gpu_damage_taint(vgdev, obj);
 
 	virtio_gpu_cmd_resource_detach_backing(vgdev, obj->hw_res_handle,
 					       fence);
