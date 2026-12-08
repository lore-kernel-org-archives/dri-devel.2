Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25842606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWRKy2tm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 584D710E06A;
	Tue,  8 Dec 2026 05:30:48 +0000 (UTC)
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com
 [209.85.210.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD19810E06A
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:30:42 +0000 (UTC)
Received: by mail-ot1-f43.google.com with SMTP id
 46e09a7af769-86430b4ab3aso73634a34.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796707842; x=1797312642; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v8tv/PC5Mk5+nvOJ/ynYrIyBA6MgDic6mI44cS0HS7Y=;
 b=iWRKy2tmzCwz9r9yN0Czuz4q8BXGPpvAkuYi2jbfCl+ajMwIf3G6mw18BZJQcxx0zx
 +QtzNiHY4El90vhqaf0qatnTwDDc7GuTBYJvspyHhq6zmaUG668/mWrqp6lLXP/RSZNF
 sy6z1se7Q3QO5Fz2BWEeansmGIAp2/hh8pig35Cj3AN5csDOjBTJoEdursVf7Wvnqryz
 ytEPxi7t/+kdnN4HuizLzFF2OvuA/xNwswYmcSc2tJ3IfrKefMD9RqgJ2LbMHednklZV
 aMMu3oRPL1YPYM4qO0HXQkDa1hMW0M+w4WaCvO6wikREIfVsINsstv7jGWMqiZo0rZVI
 TCpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796707842; x=1797312642;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=v8tv/PC5Mk5+nvOJ/ynYrIyBA6MgDic6mI44cS0HS7Y=;
 b=pd2W7CexAE+pTsVZU9Pv+EMLa5g+4nRS6aJ4+xaOumCvlVLlboILYVQ5ztMxDJqEoZ
 TEU3hn66Vvjtz8TMjAclfJChdnLX5X5MD5f62ix9KORXusbBNrKTnHCHDVDPOTYIQ9v6
 CXOomaZv2RjSprDdh8Jj7uFyBy4/DV6ZLveIrM4yboG86D6YIUD111oEWhAkyunfUeBM
 PxoeZFdIO2ICOQz4oo9OsX7gad584ltFmn1/IzlmObNLdgUj9vBYqf/DcOPZMny4sHiF
 JQJmTADjfHghoyL0nOx1uKlrsEM+dOVGQKIEClgqI0+YN5Fm2Fdmj3FtVEx26lyI8e2R
 h29g==
X-Gm-Message-State: APuU4Z/vEPkV8dyDfEnSaY7NP0f351QJo/j3fja79o2bhzTUR0bC7x/C
 Qe0EHmAC187smeNGz3HR3QK0VaVOgFkHUKJPto2vJt+tH8QHMl8D1RcR2SIk3iRS
X-Gm-Gg: AZFdTZdH9i98Vy0a5PftQJLpSJTnsqACMEVWvFUEe7IpwdMRHmRHNIr3f0jA0BvM8L/
 uusC3MlO2M0qsJJ8RMIlgCruLFNWFyasIGx/sTO1xL6/tUo8mCmE0enNIlZ1fsw+3m6M47QJsrg
 6DeGaO5sNXcnjUV0QJgxkNc0pGe3oEDkGnwNzv/tv0NCEsvZ3IUyo+oP42Epz4giyO1mwPllUee
 LAVV/lIp0yB39n+4RInvM8hkg5kObRX8d9lyNUKHap0urL2rxvbG+WiPGU6PxHVz4/nipkrC8bC
 k94F92pVW1oB6QYF8P3NiECH95r3YAH0AQGg5Hu5sHdRFwlmKTfIgWFdVy++pXuh0tzPpbIXdNf
 gOYK2aOFvsOOn1wRB2Q1bGx526MXACF+0vlP66Ho6LUH7LxY35NZTjQBBx6YsMS21hRTdwHs0UC
 K7CeIlzU1afjiIa7tUiovr1+0Cd/hoJE4YJc5QCI5WmQv6BDcnUWlYgIhvNLM8F1NUOKV/K8Bvu
 +eXykyRe0uSj5jDV1+/tugbw5P1Bi/dvCoDCcwkbDxzQfwj18W9pAkVIBFBVzy+/Q8WlGYMLzBa
 Z9JUT5np6BDWVFpMNA3X/8EpzOSHCcJxOSJrWEagEPN3fjfo7lqR9BTdMJS5zI5ZeWysHCtd43J
 HoJHQlm+eNw==
X-Received: by 2002:a05:6820:1344:b0:716:b9a3:e7ae with SMTP id
 006d021491bc7-71bf2071dd9mr10182635eaf.15.1796707841175; 
 Mon, 07 Dec 2026 21:30:41 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71beef0644asm11429916eaf.1.2026.12.07.21.30.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:30:40 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: virtualization@lists.linux.dev, airlied@redhat.com, kraxel@redhat.com,
 dmitry.osipenko@collabora.com, gurchetansingh@chromium.org,
 olvaffe@gmail.com, tipreaditya@gmail.com
Subject: [RFC PATCH v2 1/2] drm/virtio: accumulate confirmed dumb-buffer damage
Date: Tue,  8 Dec 2026 00:30:28 -0500
Message-ID: <20261208053029.14359-2-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208053029.14359-1-tipreaditya@gmail.com>
References: <20261208053029.14359-1-tipreaditya@gmail.com>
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

A damage clip describes changes since the previous plane update. When
userspace rotates dumb framebuffers, the selected host resource can be
several frames behind. The driver currently uploads the entire buffer
on each switch.

Keep the last eight plane updates and record which frame each host
resource is known to contain. Union the intervening damage rectangles
when the resource has a confirmed upload and the history covers its
age. Fall back to a full upload when the driver cannot establish that
relationship.

Give each checked upload a private command ID and validate its control
reply before recording the frame. Retiring a framebuffer invalidates
any outstanding claim on its contents before userspace can reuse it.
An explicit writer invalidates the old contents. Sharing an already
tracked buffer requires a full repair before ordinary updates resume.

For ordinary fenced submissions, publish the reservation fence only
after the command enters the queue. A rejected submission leaves any
earlier fence on the buffer visible to waiters.

Enable the optimization with virtio_gpu.buffer_age=1. Limit it to
linear native XRGB8888 dumb buffers on single-scanout software 2D
devices. The default remains the existing upload policy.

OpenAI Codex assisted with design and implementation.

Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>

---
 drivers/gpu/drm/virtio/Makefile           |   3 +-
 drivers/gpu/drm/virtio/virtgpu_damage.c   | 358 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_damage.h   |  72 ++++++
 drivers/gpu/drm/virtio/virtgpu_display.c  |   3 +
 drivers/gpu/drm/virtio/virtgpu_drv.c      |  38 +++-
 drivers/gpu/drm/virtio/virtgpu_drv.h      |  36 +++
 drivers/gpu/drm/virtio/virtgpu_gem.c      |   3 +
 drivers/gpu/drm/virtio/virtgpu_kms.c      |  26 ++-
 drivers/gpu/drm/virtio/virtgpu_object.c   |   1 +
 drivers/gpu/drm/virtio/virtgpu_plane.c    | 122 ++++++++--
 drivers/gpu/drm/virtio/virtgpu_prime.c    |  12 +-
 drivers/gpu/drm/virtio/virtgpu_trace.h    |  46 ++++
 drivers/gpu/drm/virtio/virtgpu_transfer.c | 195 ++++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_transfer.h |  64 ++++++
 drivers/gpu/drm/virtio/virtgpu_vq.c       | 235 ++++++++++++++++----
 15 files changed, 1143 insertions(+), 71 deletions(-)

diff --git a/drivers/gpu/drm/virtio/Makefile b/drivers/gpu/drm/virtio/Makefile
index d2e1788a82270a9b70cac3a0db0f74864ae5e3c4..cede1184fa4ea19c1028e693bdad996ffa8b79b9 100644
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
index 0000000000000000000000000000000000000000..7fb815298536a751b66bd0b64dbed3f4725f8b93
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_damage.c
@@ -0,0 +1,358 @@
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
+	vgdev->damage_enabled = virtio_gpu_buffer_age && vgdev->num_scanouts == 1 &&
+		!vgdev->has_virgl_3d;
+}
+
+bool virtio_gpu_damage_eligible(struct virtio_gpu_device *vgdev,
+				const struct drm_plane_state *state)
+{
+	struct drm_framebuffer *fb = state->fb;
+	struct virtio_gpu_object *bo;
+	bool untracked;
+
+	if (!vgdev->damage_enabled || !fb || !state->crtc || !state->visible)
+		return false;
+	bo = gem_to_virtio_gpu_obj(fb->obj[0]);
+	spin_lock(&vgdev->ctrlq.qlock);
+	untracked = bo->damage_tainted && !bo->damage_repair;
+	spin_unlock(&vgdev->ctrlq.qlock);
+	if (untracked)
+		return false;
+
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
+void virtio_gpu_damage_retire(struct virtio_gpu_device *vgdev,
+			      struct virtio_gpu_object *bo)
+{
+	if (!vgdev->damage_enabled)
+		return;
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	/* Userspace can repaint after the flip event. Drop outstanding proof. */
+	if (bo->damage_pending)
+		virtio_gpu_damage_advance(vgdev, &bo->damage_version);
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+/* Freeze rollback also replays resources, with the old queue still live. */
+void virtio_gpu_damage_recreate(struct virtio_gpu_device *vgdev,
+				struct virtio_gpu_object *bo)
+{
+	if (!vgdev->damage_enabled)
+		return;
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	bo->damage_backing_seen = false;
+	bo->damage_repair = bo->damage_used && bo->damage_tainted;
+	virtio_gpu_damage_write_locked(vgdev, bo);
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
+void virtio_gpu_damage_write_locked(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object *bo)
+{
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	if (!vgdev->damage_enabled || !bo->damage_used)
+		return;
+
+	bo->damage_stamp.valid = false;
+	virtio_gpu_damage_advance(vgdev, &bo->damage_version);
+	virtio_gpu_damage_reset_locked(vgdev);
+}
+
+static void virtio_gpu_damage_taint_locked(struct virtio_gpu_device *vgdev,
+					    struct virtio_gpu_object *bo)
+{
+	lockdep_assert_held(&vgdev->ctrlq.qlock);
+	if (!vgdev->damage_enabled)
+		return;
+
+	if (!bo->damage_tainted)
+		bo->damage_repair = bo->damage_used;
+	bo->damage_tainted = true;
+	virtio_gpu_damage_write_locked(vgdev, bo);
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
+void virtio_gpu_damage_export_begin(struct virtio_gpu_device *vgdev,
+				    struct virtio_gpu_object *bo)
+{
+	if (!vgdev->damage_enabled)
+		return;
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	bo->damage_writers++;
+	spin_unlock(&vgdev->ctrlq.qlock);
+}
+
+void virtio_gpu_damage_export_end(struct virtio_gpu_device *vgdev,
+				  struct virtio_gpu_object *bo, bool exported)
+{
+	if (!vgdev->damage_enabled)
+		return;
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	if (exported)
+		virtio_gpu_damage_taint_locked(vgdev, bo);
+	bo->damage_writers--;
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
+	transfer->repair = bo->damage_repair && !bo->damage_pending &&
+		!bo->damage_writers;
+	transfer->stamp.valid = vgdev->damage_enabled && !vgdev->damage_broken &&
+		!vgdev->transfers_stopping && !bo->damage_tainted &&
+		!bo->damage_writers && history->valid &&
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
+	bo->damage_used = true;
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
+	if (transfer->repair && !bo->damage_writers && !bo->damage_pending &&
+	    !vgdev->damage_broken && stamp->version == bo->damage_version)
+		bo->damage_repair = false;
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
index 0000000000000000000000000000000000000000..6b9930a74256d7c5383dca359761111b9c312f95
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_damage.h
@@ -0,0 +1,72 @@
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
+void virtio_gpu_damage_retire(struct virtio_gpu_device *vgdev,
+			      struct virtio_gpu_object *bo);
+void virtio_gpu_damage_recreate(struct virtio_gpu_device *vgdev,
+				struct virtio_gpu_object *bo);
+void virtio_gpu_damage_write_locked(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_object *bo);
+void virtio_gpu_damage_taint(struct virtio_gpu_device *vgdev,
+			     struct virtio_gpu_object *bo);
+void virtio_gpu_damage_export_begin(struct virtio_gpu_device *vgdev,
+				    struct virtio_gpu_object *bo);
+void virtio_gpu_damage_export_end(struct virtio_gpu_device *vgdev,
+				  struct virtio_gpu_object *bo, bool exported);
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
index dfc3aed03b8e016e6a5e75f5fdcc4b62a86d0cff..717bbcc62b35b0b753abad63dd6b875fb7d6cbb3 100644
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
@@ -113,6 +115,7 @@ static void virtio_gpu_crtc_atomic_disable(struct drm_crtc *crtc,
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct virtio_gpu_output *output = drm_crtc_to_virtio_gpu_output(crtc);
 
+	virtio_gpu_damage_invalidate(vgdev, output->index);
 	drm_crtc_vblank_off(crtc);
 
 	virtio_gpu_cmd_set_scanout(vgdev, output->index, 0, 0, 0, 0, 0);
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff7f24cddd595eb95cb4ecb68d33d5f..8037c6d7b645a7377e1276673146725934f5afa6 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -42,6 +42,7 @@
 #include <drm/drm_print.h>
 
 #include "virtgpu_drv.h"
+#include "virtgpu_transfer.h"
 
 #define PCI_DEVICE_ID_VIRTIO_GPU 0x1050
 
@@ -127,7 +128,8 @@ static void virtio_gpu_release_vqs(struct drm_device *dev)
 {
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 
-	vgdev->vqs_released = true;
+	virtio_gpu_transfer_stop(vgdev);
+	WRITE_ONCE(vgdev->vqs_released, true);
 	wake_up_all(&vgdev->ctrlq.ack_queue);
 	wake_up_all(&vgdev->cursorq.ack_queue);
 }
@@ -185,12 +187,19 @@ static unsigned int features[] = {
 };
 
 #ifdef CONFIG_PM_SLEEP
-static void virtgpu_hibernation_restore(struct virtio_gpu_device *vgdev)
+static int virtgpu_resume_modeset(struct virtio_gpu_device *vgdev)
 {
+	int ret, resources = 0;
+
 	if (vgdev->hibernated) {
 		vgdev->hibernated = false;
-		virtio_gpu_object_restore_all(vgdev);
+		resources = virtio_gpu_object_restore_all(vgdev);
 	}
+
+	ret = drm_mode_config_helper_resume(vgdev->ddev);
+	if (!ret && !resources)
+		virtio_gpu_transfer_start(vgdev);
+	return ret;
 }
 
 static int virtgpu_freeze(struct virtio_device *vdev)
@@ -199,8 +208,18 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	if (!vgdev->ctrlq.vq || drm_dev_is_unplugged(dev))
+		return -ENODEV;
+
+	if (vgdev->damage_enabled) {
+		error = virtio_gpu_transfer_suspend(vgdev, 5 * HZ);
+		if (error)
+			return error;
+	}
+
 	error = drm_mode_config_helper_suspend(dev);
 	if (error) {
+		virtio_gpu_transfer_start(vgdev);
 		DRM_ERROR("suspend error: %d\n", error);
 		return error;
 	}
@@ -226,15 +245,14 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
-	vdev->config->del_vqs(vdev);
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
+	virtio_gpu_del_vqs(vgdev);
 
 	return 0;
 
 err_resume:
-	virtgpu_hibernation_restore(vgdev);
-
-	drm_mode_config_helper_resume(dev);
-
+	virtgpu_resume_modeset(vgdev);
 	return error;
 }
 
@@ -252,9 +270,7 @@ static int virtgpu_restore(struct virtio_device *vdev)
 
 	virtio_device_ready(vdev);
 
-	virtgpu_hibernation_restore(vgdev);
-
-	error = drm_mode_config_helper_resume(dev);
+	error = virtgpu_resume_modeset(vgdev);
 	if (error) {
 		DRM_ERROR("resume error: %d\n", error);
 		return error;
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index f3bbbe4468bf1f633954efc2d3fba9cb428c00d1..668da594d1dd1ef86b87e4a670258704062b3db8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -45,6 +45,8 @@
 
 #include <xen/xen.h>
 
+#include "virtgpu_damage.h"
+
 #define DRIVER_NAME "virtio_gpu"
 #define DRIVER_DESC "virtio GPU"
 
@@ -125,6 +127,17 @@ struct virtio_gpu_object {
 	/* for restoration of objects after hibernation */
 	struct virtio_gpu_object_params params;
 	struct list_head restore_node;
+
+	/* Host-content metadata, protected by ctrlq.qlock. */
+	struct virtio_gpu_damage_stamp damage_stamp;
+	u64 damage_version;
+	u32 damage_pending;
+	u32 damage_writers;
+	bool damage_used;
+	bool damage_tainted;
+	bool damage_repair;
+	bool damage_backing_seen;
+	bool damage_handle_seen;
 };
 #define gem_to_virtio_gpu_obj(gobj) \
 	container_of((gobj), struct virtio_gpu_object, base.base)
@@ -155,6 +168,7 @@ struct virtio_gpu_object_array {
 
 struct virtio_gpu_vbuffer;
 struct virtio_gpu_device;
+struct virtio_gpu_transfer;
 
 typedef void (*virtio_gpu_resp_cb)(struct virtio_gpu_device *vgdev,
 				   struct virtio_gpu_vbuffer *vbuf);
@@ -193,6 +207,12 @@ struct virtio_gpu_vbuffer {
 	int resp_size;
 	virtio_gpu_resp_cb resp_cb;
 	void *resp_cb_data;
+	unsigned int used_len;
+	struct virtio_gpu_transfer *transfer;
+	struct virtio_gpu_object *damage_writer;
+	u64 damage_writer_id;
+	bool private_fence;
+	struct drm_rect *damage_rect;
 
 	struct virtio_gpu_object_array *objs;
 	struct list_head list;
@@ -214,6 +234,7 @@ struct virtio_gpu_output {
 	int cur_x;
 	int cur_y;
 	bool needs_modeset;
+	struct virtio_gpu_damage_history damage;
 };
 #define drm_crtc_to_virtio_gpu_output(x) \
 	container_of(x, struct virtio_gpu_output, crtc)
@@ -228,6 +249,10 @@ struct virtio_gpu_framebuffer {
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
@@ -266,6 +291,13 @@ struct virtio_gpu_device {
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
@@ -339,6 +371,7 @@ void virtio_gpu_release(struct drm_device *dev);
 int virtio_gpu_driver_open(struct drm_device *dev, struct drm_file *file);
 void virtio_gpu_driver_postclose(struct drm_device *dev, struct drm_file *file);
 int virtio_gpu_find_vqs(struct virtio_gpu_device *vgdev);
+void virtio_gpu_del_vqs(struct virtio_gpu_device *vgdev);
 
 /* virtgpu_gem.c */
 int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
@@ -388,6 +421,9 @@ void virtio_gpu_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
 					uint32_t x, uint32_t y,
 					struct virtio_gpu_object_array *objs,
 					struct virtio_gpu_fence *fence);
+int virtio_gpu_cmd_transfer_damage(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_transfer *transfer,
+				   struct drm_rect *rect);
 void virtio_gpu_panic_cmd_resource_flush(struct virtio_gpu_device *vgdev,
 					 uint32_t resource_id,
 					 uint32_t x, uint32_t y,
diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f172bed4faa5ca24c504c2e7a9d7343d..4fb919e4af8efb9211944f8aeb80f568c8961ad6 100644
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
index 0ec755c35050d353425c34086f0b6b9dcee0ec96..458caa4ee597ff2533bec14c8f3878aba22ff44e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -33,6 +33,7 @@
 #include <drm/drm_print.h>
 
 #include "virtgpu_drv.h"
+#include "virtgpu_transfer.h"
 
 static void virtio_gpu_config_changed_work_func(struct work_struct *work)
 {
@@ -132,12 +133,30 @@ int virtio_gpu_find_vqs(struct virtio_gpu_device *vgdev)
 	if (ret)
 		return ret;
 
+	spin_lock(&vgdev->ctrlq.qlock);
 	vgdev->ctrlq.vq = vqs[0];
+	spin_unlock(&vgdev->ctrlq.qlock);
+	spin_lock(&vgdev->cursorq.qlock);
 	vgdev->cursorq.vq = vqs[1];
+	spin_unlock(&vgdev->cursorq.qlock);
 
 	return 0;
 }
 
+void virtio_gpu_del_vqs(struct virtio_gpu_device *vgdev)
+{
+	if (!vgdev->ctrlq.vq)
+		return;
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	vgdev->ctrlq.vq = NULL;
+	spin_unlock(&vgdev->ctrlq.qlock);
+	spin_lock(&vgdev->cursorq.qlock);
+	vgdev->cursorq.vq = NULL;
+	spin_unlock(&vgdev->cursorq.qlock);
+	vgdev->vdev->config->del_vqs(vgdev->vdev);
+}
+
 static int virtio_gpu_pm_notifier(struct notifier_block *nb, unsigned long mode,
 				  void *data)
 {
@@ -284,6 +303,7 @@ int virtio_gpu_init(struct virtio_device *vdev, struct drm_device *dev)
 	} else {
 		DRM_INFO("number of scanouts: %d\n", num_scanouts);
 	}
+	virtio_gpu_transfer_init(vgdev);
 
 	virtio_cread_le(vgdev->vdev, struct virtio_gpu_config,
 			num_capsets, &num_capsets);
@@ -352,8 +372,12 @@ void virtio_gpu_deinit(struct drm_device *dev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 	virtio_reset_device(vgdev->vdev);
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
 	virtio_gpu_reclaim_vbufs(vgdev);
-	vgdev->vdev->config->del_vqs(vgdev->vdev);
+	virtio_gpu_transfer_cancel_all(vgdev);
+	flush_work(&vgdev->obj_free_work);
+	virtio_gpu_del_vqs(vgdev);
 }
 
 void virtio_gpu_release(struct drm_device *dev)
diff --git a/drivers/gpu/drm/virtio/virtgpu_object.c b/drivers/gpu/drm/virtio/virtgpu_object.c
index 49899485be6f365467720b6cada6abcfe3897d94..4b86a001099cd306a2a2166dce6911ba26b5e4e7 100644
--- a/drivers/gpu/drm/virtio/virtgpu_object.c
+++ b/drivers/gpu/drm/virtio/virtgpu_object.c
@@ -308,6 +308,7 @@ int virtio_gpu_object_restore_all(struct virtio_gpu_device *vgdev)
 	mutex_lock(&vgdev->obj_restore_lock);
 	list_for_each_entry_safe(bo, tmp, &vgdev->obj_restore_list,
 				 restore_node) {
+		virtio_gpu_damage_recreate(vgdev, bo);
 		if (drm_gem_is_imported(&bo->base.base)) {
 			ret = virtgpu_dma_buf_obj_resubmit(vgdev, bo);
 			if (ret)
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 20aa3d108ecfadd02c604ca081167b23240267b3..d983f44018a1e616b5502be5e392d1a2f6ebbe09 100644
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
 
@@ -135,6 +157,24 @@ static int virtio_gpu_plane_atomic_check(struct drm_plane *plane,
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
+		if (!vgstate->damage_eligible)
+			return 0;
+
+		/* Save frame damage before the per-resource FB-switch fallback. */
+		new_plane_state->ignore_damage_clips = false;
+		if (!drm_atomic_helper_damage_merged(old_plane_state, new_plane_state,
+						    &vgstate->frame_damage))
+			vgstate->frame_damage = (struct drm_rect) {};
+		new_plane_state->ignore_damage_clips = ignore;
+	}
 	return ret;
 }
 
@@ -185,6 +225,28 @@ static void virtio_gpu_update_dumb_bo(struct virtio_gpu_device *vgdev,
 					   objs, NULL);
 }
 
+static bool virtio_gpu_update_damage(struct virtio_gpu_device *vgdev,
+				     struct virtio_gpu_plane_state *state,
+				     struct drm_rect *rect)
+{
+	struct virtio_gpu_transfer *transfer = state->transfer;
+	int ret;
+
+	state->transfer = NULL;
+	if (!transfer)
+		goto fallback;
+	transfer->damage = true;
+	transfer->stamp.cookie = state->damage_cookie;
+	transfer->full = DRM_RECT_INIT(0, 0, state->base.fb->width, state->base.fb->height);
+	transfer->pitch = state->base.fb->pitches[0];
+	ret = virtio_gpu_cmd_transfer_damage(vgdev, transfer, rect);
+	if (!ret)
+		return true;
+fallback:
+	*rect = DRM_RECT_INIT(0, 0, state->base.fb->width, state->base.fb->height);
+	return false;
+}
+
 /* For drm_panic */
 static void virtio_gpu_panic_resource_flush(struct drm_plane *plane,
 					    uint32_t x, uint32_t y,
@@ -250,6 +312,10 @@ static void virtio_gpu_primary_plane_update(struct drm_plane *plane,
 	struct virtio_gpu_output *output = NULL;
 	struct virtio_gpu_object *bo;
 	struct drm_rect rect;
+	struct virtio_gpu_plane_state *vgstate = to_virtio_gpu_plane_state(plane->state);
+	struct drm_crtc_state *crtc_state;
+	bool needs_scanout;
+	bool tracked;
 
 	if (plane->state->crtc)
 		output = drm_crtc_to_virtio_gpu_output(plane->state->crtc);
@@ -258,7 +324,11 @@ static void virtio_gpu_primary_plane_update(struct drm_plane *plane,
 	if (WARN_ON(!output))
 		return;
 
+	if (old_state->fb && old_state->fb != plane->state->fb)
+		virtio_gpu_damage_retire(vgdev, gem_to_virtio_gpu_obj(old_state->fb->obj[0]));
+
 	if (!plane->state->fb || !output->crtc.state->active) {
+		virtio_gpu_damage_invalidate(vgdev, output->index);
 		DRM_DEBUG("nofb\n");
 		virtio_gpu_cmd_set_scanout(vgdev, output->index, 0,
 					   plane->state->src_w >> 16,
@@ -268,19 +338,38 @@ static void virtio_gpu_primary_plane_update(struct drm_plane *plane,
 		return;
 	}
 
-	if (!drm_atomic_helper_damage_merged(old_state, plane->state, &rect))
-		return;
-
 	bo = gem_to_virtio_gpu_obj(plane->state->fb->obj[0]);
-	if (bo->dumb)
-		virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
-
-	if (plane->state->fb != old_state->fb ||
-	    plane->state->src_w != old_state->src_w ||
-	    plane->state->src_h != old_state->src_h ||
-	    plane->state->src_x != old_state->src_x ||
-	    plane->state->src_y != old_state->src_y ||
-	    output->needs_modeset) {
+	crtc_state = drm_atomic_get_new_crtc_state(state, plane->state->crtc);
+	needs_scanout = plane->state->fb != old_state->fb ||
+			plane->state->src_w != old_state->src_w ||
+			plane->state->src_h != old_state->src_h ||
+			plane->state->src_x != old_state->src_x ||
+			plane->state->src_y != old_state->src_y ||
+			output->needs_modeset;
+	tracked = virtio_gpu_damage_begin(vgdev, output->index, vgstate,
+		to_virtio_gpu_plane_state(old_state),
+		crtc_state && drm_atomic_crtc_needs_modeset(crtc_state));
+	if (tracked) {
+		if (!virtio_gpu_update_damage(vgdev, vgstate, &rect)) {
+			virtio_gpu_damage_invalidate(vgdev, output->index);
+			virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
+		}
+		/* A binding change still needs SET_SCANOUT and a valid flush. */
+		if (!drm_rect_visible(&rect)) {
+			if (!needs_scanout)
+				return;
+			rect = DRM_RECT_INIT(0, 0, plane->state->fb->width,
+					     plane->state->fb->height);
+		}
+	} else {
+		virtio_gpu_damage_invalidate(vgdev, output->index);
+		if (!drm_atomic_helper_damage_merged(old_state, plane->state, &rect))
+			return;
+		if (bo->dumb)
+			virtio_gpu_update_dumb_bo(vgdev, plane->state, &rect);
+	}
+
+	if (needs_scanout) {
 		output->needs_modeset = false;
 		DRM_DEBUG("handle 0x%x, crtc %dx%d+%d+%d, src %dx%d+%d+%d\n",
 			  bo->hw_res_handle,
@@ -373,6 +462,9 @@ static int virtio_gpu_plane_prepare_fb(struct drm_plane *plane,
 	bo = gem_to_virtio_gpu_obj(vgfb->base.obj[0]);
 
 	drm_gem_plane_helper_prepare_fb(plane, new_state);
+	if (vgplane_st->damage_eligible)
+		vgplane_st->transfer = virtio_gpu_transfer_alloc(bo,
+			drm_crtc_to_virtio_gpu_output(new_state->crtc)->index);
 
 	if (!bo || (plane->type == DRM_PLANE_TYPE_PRIMARY && !bo->guest_blob))
 		return 0;
@@ -423,6 +515,8 @@ static void virtio_gpu_plane_cleanup_fb(struct drm_plane *plane,
 		return;
 
 	vgplane_st = to_virtio_gpu_plane_state(state);
+	virtio_gpu_transfer_put(vgplane_st->transfer);
+	vgplane_st->transfer = NULL;
 	if (vgplane_st->fence) {
 		dma_fence_put(&vgplane_st->fence->f);
 		vgplane_st->fence = NULL;
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dcc83e1639de9eb14bc85369c70dba4..0ec1569d7051a1fd57c63047ed98419778b57c8b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -134,7 +134,10 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	exp_info.priv = obj;
 	exp_info.resv = obj->resv;
 
+	/* The dma-buf may become visible before the export helper returns. */
+	virtio_gpu_damage_export_begin(vgdev, bo);
 	buf = virtio_dma_buf_export(&exp_info);
+	virtio_gpu_damage_export_end(vgdev, bo, !IS_ERR(buf));
 	if (IS_ERR(buf))
 		return buf;
 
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
index 227bf0ae7ed53170febae9514f6163e3ea356c9b..e07d4a81cf1b8afd85fe5b77f141b4e44cb04269 100644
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
index 0000000000000000000000000000000000000000..6581ed6c44831920f7efc9a3d0bf0bbf690656e9
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_transfer.c
@@ -0,0 +1,195 @@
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
+virtio_gpu_transfer_alloc(struct virtio_gpu_object *bo, u32 output)
+{
+	struct virtio_gpu_transfer *transfer;
+
+	if (output >= VIRTIO_GPU_MAX_SCANOUTS)
+		return NULL;
+	transfer = kzalloc_obj(*transfer);
+	if (!transfer)
+		return NULL;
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
+	transfer->state = VIRTIO_GPU_TRANSFER_QUEUED;
+	virtio_gpu_damage_submitted(vgdev, transfer);
+	kref_get(&transfer->ref);
+	list_add_tail(&transfer->pending, &vgdev->pending_transfers);
+	vgdev->transfer_count[transfer->output]++;
+	trace_virtio_gpu_transfer(transfer->bo->hw_res_handle, transfer->output,
+				  transfer->fence_id, transfer->state, 0);
+}
+
+/* This ID is private to the command and has no DMA reservation fence. */
+u64 virtio_gpu_transfer_request(struct virtio_gpu_device *vgdev,
+				struct virtio_gpu_vbuffer *vbuf,
+				struct virtio_gpu_ctrl_hdr *request)
+{
+	struct virtio_gpu_fence_driver *drv = &vgdev->fence_drv;
+	unsigned long flags;
+	u64 id;
+
+	spin_lock_irqsave(&drv->lock, flags);
+	id = ++drv->current_fence_id;
+	spin_unlock_irqrestore(&drv->lock, flags);
+
+	vbuf->private_fence = true;
+	request->flags |= cpu_to_le32(VIRTIO_GPU_FLAG_FENCE);
+	request->fence_id = cpu_to_le64(id);
+	return id;
+}
+
+bool virtio_gpu_transfer_matches(const struct virtio_gpu_ctrl_hdr *response,
+				 unsigned int length, u64 fence_id)
+{
+	u32 type;
+
+	if (length != sizeof(*response) ||
+	    response->flags != cpu_to_le32(VIRTIO_GPU_FLAG_FENCE) ||
+	    le64_to_cpu(response->fence_id) != fence_id)
+		return false;
+
+	type = le32_to_cpu(response->type);
+	return type == VIRTIO_GPU_RESP_OK_NODATA ||
+		(type >= VIRTIO_GPU_RESP_ERR_UNSPEC &&
+		 type <= VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER);
+}
+
+bool virtio_gpu_transfer_reply(struct virtio_gpu_device *vgdev,
+			       struct virtio_gpu_transfer *transfer,
+			       const struct virtio_gpu_ctrl_hdr *response,
+			       unsigned int length)
+{
+	bool matched = virtio_gpu_transfer_matches(response, length, transfer->fence_id);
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
+	spin_unlock(&vgdev->ctrlq.qlock);
+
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
+static bool virtio_gpu_transfers_idle(struct virtio_gpu_device *vgdev)
+{
+	bool idle;
+
+	spin_lock(&vgdev->ctrlq.qlock);
+	idle = list_empty(&vgdev->pending_transfers);
+	spin_unlock(&vgdev->ctrlq.qlock);
+	return idle;
+}
+
+/* Keep uncertain backing on the live device until the transport is reset. */
+int virtio_gpu_transfer_suspend(struct virtio_gpu_device *vgdev, unsigned long timeout)
+{
+	virtio_gpu_transfer_stop(vgdev);
+	if (wait_event_timeout(vgdev->ctrlq.ack_queue,
+			       virtio_gpu_transfers_idle(vgdev), timeout))
+		return 0;
+
+	virtio_gpu_transfer_start(vgdev);
+	return -EBUSY;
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
+		trace_virtio_gpu_transfer(transfer->bo->hw_res_handle, transfer->output,
+					  transfer->fence_id, transfer->state, 0);
+		virtio_gpu_transfer_put(transfer);
+	}
+}
diff --git a/drivers/gpu/drm/virtio/virtgpu_transfer.h b/drivers/gpu/drm/virtio/virtgpu_transfer.h
new file mode 100644
index 0000000000000000000000000000000000000000..e471f71a58c29c0badb8b453685bf7e344eda02c
--- /dev/null
+++ b/drivers/gpu/drm/virtio/virtgpu_transfer.h
@@ -0,0 +1,64 @@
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
+	u64 fence_id;
+	u32 output;
+	enum virtio_gpu_transfer_state state;
+	bool damage;
+	bool repair;
+	struct virtio_gpu_damage_stamp stamp;
+	struct drm_rect full;
+	struct drm_rect upload;
+	u32 pitch;
+};
+
+void virtio_gpu_transfer_init(struct virtio_gpu_device *vgdev);
+struct virtio_gpu_transfer *
+virtio_gpu_transfer_alloc(struct virtio_gpu_object *bo, u32 output);
+void virtio_gpu_transfer_put(struct virtio_gpu_transfer *transfer);
+int virtio_gpu_transfer_admit(struct virtio_gpu_device *vgdev,
+			      struct virtio_gpu_transfer *transfer);
+u64 virtio_gpu_transfer_request(struct virtio_gpu_device *vgdev,
+				struct virtio_gpu_vbuffer *vbuf,
+				struct virtio_gpu_ctrl_hdr *request);
+static inline bool
+virtio_gpu_vbuf_has_legacy_reply(const struct virtio_gpu_vbuffer *vbuf,
+				 const struct virtio_gpu_ctrl_hdr *response)
+{
+	return !vbuf->private_fence &&
+		(response->flags & cpu_to_le32(VIRTIO_GPU_FLAG_FENCE));
+}
+
+bool virtio_gpu_transfer_matches(const struct virtio_gpu_ctrl_hdr *response,
+				 unsigned int length, u64 fence_id);
+void virtio_gpu_transfer_publish(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_transfer *transfer);
+bool virtio_gpu_transfer_reply(struct virtio_gpu_device *vgdev,
+			       struct virtio_gpu_transfer *transfer,
+			       const struct virtio_gpu_ctrl_hdr *response,
+			       unsigned int length);
+void virtio_gpu_transfer_stop(struct virtio_gpu_device *vgdev);
+int virtio_gpu_transfer_suspend(struct virtio_gpu_device *vgdev, unsigned long timeout);
+void virtio_gpu_transfer_start(struct virtio_gpu_device *vgdev);
+void virtio_gpu_transfer_cancel_all(struct virtio_gpu_device *vgdev);
+
+#endif
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index 21271966b05cd20f6c4b702cfef5d45aa2ae9dc9..032555c3d2d6685c25e998634c607e91daba95de 100644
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
@@ -231,7 +233,15 @@ void virtio_gpu_reclaim_vbufs(struct virtio_gpu_device *vgdev)
 {
 	struct virtio_gpu_vbuffer *vbuf;
 
+	if (!vgdev->ctrlq.vq)
+		return;
+
 	while ((vbuf = virtqueue_detach_unused_buf(vgdev->ctrlq.vq))) {
+		if (vbuf->damage_writer_id) {
+			spin_lock(&vgdev->ctrlq.qlock);
+			vbuf->damage_writer->damage_writers--;
+			spin_unlock(&vgdev->ctrlq.qlock);
+		}
 		if (vbuf->objs)
 			virtio_gpu_array_put_free(vbuf->objs);
 		if (vbuf->resp_cb_data)
@@ -249,6 +259,7 @@ static void reclaim_vbufs(struct virtqueue *vq, struct list_head *reclaim_list)
 	int freed = 0;
 
 	while ((vbuf = virtqueue_get_buf(vq, &len))) {
+		vbuf->used_len = len;
 		list_add_tail(&vbuf->list, reclaim_list);
 		freed++;
 	}
@@ -304,6 +315,27 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 
 	list_for_each_entry(entry, &reclaim_list, list) {
 		resp = (struct virtio_gpu_ctrl_hdr *)entry->resp_buf;
+		if (entry->damage_writer_id &&
+		    virtio_gpu_transfer_matches(resp, entry->used_len, entry->damage_writer_id)) {
+			spin_lock(&vgdev->ctrlq.qlock);
+			entry->damage_writer->damage_writers--;
+			spin_unlock(&vgdev->ctrlq.qlock);
+		}
+		if (entry->transfer) {
+			if (!virtio_gpu_transfer_reply(vgdev, entry->transfer, resp,
+						       entry->used_len)) {
+				DRM_ERROR_RATELIMITED("invalid transfer response, resource %u\n",
+						      entry->transfer->bo->hw_res_handle);
+				continue;
+			}
+		}
+		if (vgdev->damage_enabled && !entry->transfer &&
+		    (entry->used_len < sizeof(*resp) || entry->used_len > entry->resp_size ||
+		     le32_to_cpu(resp->type) >= VIRTIO_GPU_RESP_ERR_UNSPEC)) {
+			spin_lock(&vgdev->ctrlq.qlock);
+			virtio_gpu_damage_reset_locked(vgdev);
+			spin_unlock(&vgdev->ctrlq.qlock);
+		}
 
 		trace_virtio_gpu_cmd_response(vgdev->ctrlq.vq, resp, entry->seqno);
 
@@ -318,7 +350,7 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 			} else
 				DRM_DEBUG("response 0x%x\n", le32_to_cpu(resp->type));
 		}
-		if (resp->flags & cpu_to_le32(VIRTIO_GPU_FLAG_FENCE)) {
+		if (virtio_gpu_vbuf_has_legacy_reply(entry, resp)) {
 			fence_id = le64_to_cpu(resp->fence_id);
 			virtio_gpu_fence_event_process(vgdev, fence_id);
 		}
@@ -328,10 +360,17 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 	wake_up(&vgdev->ctrlq.ack_queue);
 
 	list_for_each_entry_safe(entry, tmp, &reclaim_list, list) {
-		if (entry->objs)
-			virtio_gpu_array_put_free_delayed(vgdev, entry->objs);
+		struct virtio_gpu_object_array *objs = entry->objs;
+
+		/*
+		 * Keep the array's GEM reference until the transfer reference
+		 * has been dropped. The final put can queue a resource unref
+		 * and must run outside the dequeue worker.
+		 */
 		list_del(&entry->list);
 		free_vbuf(vgdev, entry);
+		if (objs)
+			virtio_gpu_array_put_free_delayed(vgdev, objs);
 	}
 }
 
@@ -452,7 +491,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtio_gpu_transfer *transfer = vbuf->transfer;
+	struct virtqueue *vq;
+	bool track_writer;
+	bool synced = false;
 	int ret, idx;
 
 	if (!drm_dev_enter(vgdev->ddev, &idx)) {
@@ -466,37 +508,106 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 again:
 	spin_lock(&vgdev->ctrlq.qlock);
 
+	vq = vgdev->ctrlq.vq;
+	if (!vq) {
+		ret = -ENODEV;
+		goto discard;
+	}
+
+	/* A confirmed no-copy update needs no control queue descriptor. */
+	if (transfer && transfer->damage && !virtio_gpu_damage_plan(vgdev, transfer)) {
+		*vbuf->damage_rect = transfer->upload;
+		trace_virtio_gpu_upload(transfer->bo->hw_res_handle,
+					transfer->stamp.cookie.sequence, &transfer->upload);
+		ret = 0;
+		goto discard;
+	}
+
 	if (vq->num_free < elemcnt) {
 		spin_unlock(&vgdev->ctrlq.qlock);
 		virtio_gpu_notify(vgdev);
 		wait_event(vgdev->ctrlq.ack_queue,
-			   vq->num_free >= elemcnt || vgdev->vqs_released);
+			   vq->num_free >= elemcnt || READ_ONCE(vgdev->vqs_released));
 		/*
 		 * Set by virtio_gpu_release_vqs() to unblock
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
-		if (vgdev->vqs_released) {
+		if (READ_ONCE(vgdev->vqs_released)) {
 			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			drm_dev_exit(idx);
 			return -ENODEV;
 		}
 		goto again;
 	}
+	if (transfer) {
+		ret = virtio_gpu_transfer_admit(vgdev, transfer);
+		if (ret)
+			goto discard;
+		if (transfer->damage) {
+			struct virtio_gpu_transfer_to_host_2d *cmd = (void *)vbuf->buf;
+			struct drm_rect *rect = &transfer->upload;
+
+			if (!synced && virtio_gpu_use_dma_api(vgdev->vdev)) {
+				spin_unlock(&vgdev->ctrlq.qlock);
+				dma_sync_sgtable_for_device(vgdev->vdev->dev.parent,
+							    transfer->bo->base.sgt,
+							    DMA_TO_DEVICE);
+				synced = true;
+				/* Recheck the plan after dropping the queue lock. */
+				goto again;
+			}
+			*vbuf->damage_rect = *rect;
+			vbuf->damage_rect = NULL;
+			cmd->r.x = cpu_to_le32(rect->x1);
+			cmd->r.y = cpu_to_le32(rect->y1);
+			cmd->r.width = cpu_to_le32(drm_rect_width(rect));
+			cmd->r.height = cpu_to_le32(drm_rect_height(rect));
+			cmd->offset = cpu_to_le64((u64)rect->y1 * transfer->pitch + rect->x1 * 4);
+		}
+	}
+	if (vbuf->damage_writer)
+		virtio_gpu_damage_write_locked(vgdev, vbuf->damage_writer);
+	track_writer = vgdev->damage_enabled && vbuf->damage_writer &&
+		vbuf->damage_writer->dumb &&
+		(!vbuf->damage_writer->damage_tainted || vbuf->damage_writer->damage_repair) &&
+		virtio_gpu_vbuf_ctrl_hdr(vbuf)->type ==
+			cpu_to_le32(VIRTIO_GPU_CMD_TRANSFER_TO_HOST_2D);
+
+	if (transfer)
+		transfer->fence_id =
+			virtio_gpu_transfer_request(vgdev, vbuf, virtio_gpu_vbuf_ctrl_hdr(vbuf));
 
 	/* now that the position of the vbuf in the virtqueue is known, we can
 	 * finally set the fence id
 	 */
-	if (fence) {
+	if (fence)
 		virtio_gpu_fence_emit(vgdev, virtio_gpu_vbuf_ctrl_hdr(vbuf),
 				      fence);
-		if (vbuf->objs) {
-			virtio_gpu_array_add_fence(vbuf->objs, &fence->f);
-			virtio_gpu_array_unlock_resv(vbuf->objs);
-		}
-	}
+	if (track_writer)
+		vbuf->damage_writer_id = fence ? fence->fence_id :
+			virtio_gpu_transfer_request(vgdev, vbuf, virtio_gpu_vbuf_ctrl_hdr(vbuf));
 
 	ret = virtqueue_add_sgs(vq, sgs, outcnt, incnt, vbuf, GFP_ATOMIC);
+	if (ret && (transfer || (track_writer && !fence))) {
+		virtio_gpu_damage_reset_locked(vgdev);
+		goto discard;
+	}
+	/* Keep the existing failure policy for ordinary virtio-gpu commands. */
 	WARN_ON(ret);
+	if (fence && vbuf->objs) {
+		/* Only a queued command may supersede an earlier fence. */
+		if (!ret)
+			virtio_gpu_array_add_fence(vbuf->objs, &fence->f);
+		virtio_gpu_array_unlock_resv(vbuf->objs);
+	}
+	if (!ret && track_writer)
+		vbuf->damage_writer->damage_writers++;
+	if (transfer) {
+		virtio_gpu_transfer_publish(vgdev, transfer);
+		if (transfer->damage)
+			trace_virtio_gpu_upload(transfer->bo->hw_res_handle,
+				transfer->stamp.cookie.sequence, &transfer->upload);
+	}
 
 	vbuf->seqno = ++vgdev->ctrlq.seqno;
 	trace_virtio_gpu_cmd_queue(vq, virtio_gpu_vbuf_ctrl_hdr(vbuf), vbuf->seqno);
@@ -507,6 +618,12 @@ again:
 
 	drm_dev_exit(idx);
 	return 0;
+
+discard:
+	spin_unlock(&vgdev->ctrlq.qlock);
+	virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
+	drm_dev_exit(idx);
+	return ret;
 }
 
 /* For drm_panic */
@@ -606,18 +723,14 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
-	bool notify;
-
 	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
-	atomic_set(&vgdev->pending_commands, 0);
-	notify = virtqueue_kick_prepare(vgdev->ctrlq.vq);
+	/* Already queued work still needs its kick while removal drains it. */
+	if (vgdev->ctrlq.vq && atomic_xchg(&vgdev->pending_commands, 0))
+		virtqueue_kick(vgdev->ctrlq.vq);
 	spin_unlock(&vgdev->ctrlq.qlock);
-
-	if (notify)
-		virtqueue_notify(vgdev->ctrlq.vq);
 }
 
 static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
@@ -629,10 +742,9 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
-	bool notify;
 
 	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
@@ -645,17 +757,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
 	spin_lock(&vgdev->cursorq.qlock);
 retry:
+	vq = vgdev->cursorq.vq;
+	if (READ_ONCE(vgdev->vqs_released) || !vq) {
+		spin_unlock(&vgdev->cursorq.qlock);
+		free_vbuf(vgdev, vbuf);
+		drm_dev_exit(idx);
+		return;
+	}
+
 	ret = virtqueue_add_sgs(vq, sgs, outcnt, 0, vbuf, GFP_ATOMIC);
 	if (ret == -ENOSPC) {
 		spin_unlock(&vgdev->cursorq.qlock);
 		wait_event(vgdev->cursorq.ack_queue,
-			   vq->num_free >= outcnt || vgdev->vqs_released);
-		/* See comment in virtio_gpu_queue_ctrl_sgs(). */
-		if (vgdev->vqs_released) {
-			free_vbuf(vgdev, vbuf);
-			drm_dev_exit(idx);
-			return;
-		}
+			   vq->num_free >= outcnt || READ_ONCE(vgdev->vqs_released));
 		spin_lock(&vgdev->cursorq.qlock);
 		goto retry;
 	} else {
@@ -664,14 +778,11 @@ retry:
 			virtio_gpu_vbuf_ctrl_hdr(vbuf),
 			vbuf->seqno);
 
-		notify = virtqueue_kick_prepare(vq);
+		virtqueue_kick(vq);
 	}
 
 	spin_unlock(&vgdev->cursorq.qlock);
 
-	if (notify)
-		virtqueue_notify(vq);
-
 	drm_dev_exit(idx);
 }
 
@@ -735,9 +846,10 @@ void virtio_gpu_cmd_unref_resource(struct virtio_gpu_device *vgdev,
 	cmd_p->hdr.type = cpu_to_le32(VIRTIO_GPU_CMD_RESOURCE_UNREF);
 	cmd_p->resource_id = cpu_to_le32(bo->hw_res_handle);
 
-	vbuf->resp_cb_data = bo;
+	if (!no_cb)
+		vbuf->resp_cb_data = bo;
 	ret = virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
-	if (ret < 0)
+	if (ret < 0 && !no_cb)
 		virtio_gpu_cleanup_object(bo);
 }
 
@@ -841,25 +953,31 @@ int virtio_gpu_panic_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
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
 	struct virtio_gpu_vbuffer *vbuf;
 	bool use_dma_api = virtio_gpu_use_dma_api(vgdev->vdev);
 
-	if (virtio_gpu_is_shmem(bo) && use_dma_api)
+	if (!transfer && virtio_gpu_is_shmem(bo) && use_dma_api)
 		dma_sync_sgtable_for_device(vgdev->vdev->dev.parent,
 					    bo->base.sgt, DMA_TO_DEVICE);
 
 	cmd_p = virtio_gpu_alloc_cmd(vgdev, &vbuf, sizeof(*cmd_p));
 	memset(cmd_p, 0, sizeof(*cmd_p));
 	vbuf->objs = objs;
+	vbuf->transfer = transfer;
+	vbuf->damage_rect = rect;
+	if (!transfer || !transfer->damage)
+		vbuf->damage_writer = bo;
 
 	cmd_p->hdr.type = cpu_to_le32(VIRTIO_GPU_CMD_TRANSFER_TO_HOST_2D);
 	cmd_p->resource_id = cpu_to_le32(bo->hw_res_handle);
@@ -869,7 +987,36 @@ void virtio_gpu_cmd_transfer_to_host_2d(struct virtio_gpu_device *vgdev,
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
+/* Consumes the prepared ticket, including on a no-copy decision. */
+int virtio_gpu_cmd_transfer_damage(struct virtio_gpu_device *vgdev,
+				   struct virtio_gpu_transfer *transfer,
+				   struct drm_rect *rect)
+{
+	struct virtio_gpu_object_array *objs;
+
+	objs = virtio_gpu_array_alloc(1);
+	if (!objs) {
+		virtio_gpu_transfer_put(transfer);
+		return -ENOMEM;
+	}
+
+	virtio_gpu_array_add_obj(objs, &transfer->bo->base.base);
+	return virtio_gpu_transfer_to_host_2d(vgdev, 0,
+		drm_rect_width(&transfer->full), drm_rect_height(&transfer->full),
+		0, 0, objs, NULL, transfer, rect);
 }
 
 static void
@@ -1294,6 +1441,7 @@ void virtio_gpu_cmd_transfer_to_host_3d(struct virtio_gpu_device *vgdev,
 	memset(cmd_p, 0, sizeof(*cmd_p));
 
 	vbuf->objs = objs;
+	vbuf->damage_writer = bo;
 
 	cmd_p->hdr.type = cpu_to_le32(VIRTIO_GPU_CMD_TRANSFER_TO_HOST_3D);
 	cmd_p->hdr.ctx_id = cpu_to_le32(ctx_id);
@@ -1325,6 +1473,7 @@ void virtio_gpu_cmd_transfer_from_host_3d(struct virtio_gpu_device *vgdev,
 	memset(cmd_p, 0, sizeof(*cmd_p));
 
 	vbuf->objs = objs;
+	vbuf->damage_writer = bo;
 
 	if (virtio_gpu_is_shmem(bo) && use_dma_api) {
 		/*
@@ -1386,6 +1535,7 @@ void virtio_gpu_object_attach(struct virtio_gpu_device *vgdev,
 {
 	if (obj->attached)
 		return;
+	virtio_gpu_damage_backing(vgdev, obj);
 
 	virtio_gpu_cmd_resource_attach_backing(vgdev, obj->hw_res_handle,
 					       ents, nents, NULL);
@@ -1399,6 +1549,7 @@ void virtio_gpu_object_detach(struct virtio_gpu_device *vgdev,
 {
 	if (!obj->attached)
 		return;
+	virtio_gpu_damage_taint(vgdev, obj);
 
 	virtio_gpu_cmd_resource_detach_backing(vgdev, obj->hw_res_handle,
 					       fence);
