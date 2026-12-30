Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72DB606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPgLfv+6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EC3010E8C0;
	Wed, 30 Dec 2026 00:42:28 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5219510E87A
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 00:42:13 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f776e574d7so64884115ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798591333; x=1799196133; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
 b=iPgLfv+6abSX65ckRU043wFW3DykvKm1cSOsaSwDhwvC620I6XDnswqI+AC7gwyiIw
 klBfW8hImyM/VcTl91TGW9nycz6mxqMkLsCqYP4MqHZTWETZ1fZb1Pj7jpVZRAfMsTw/
 ei0hqSH1eWcI4LUQVpkhsTCdkQ/YrrLD7raduPpKYRH3PJtR8N7czvHzVsww2tyoS/0d
 J6agKldIJ0PVu4eo0bE4F1wJkoiw/k24qlEtAeu24MQYbAtkYEMu7wmgoWzzkTSMpWoc
 kAojKuM9cpbp/ORI8OMNRjF1FGQb14lrmtdgJvtLyIt8aoqhMnbmGaIQCnFLK8A/XJO9
 Kwrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798591333; x=1799196133;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
 b=U17KPwGk3X4UjEv4zLHRxM2T1HsgXW3NscOhJpGT4yFuyCXcOiBy6uOFwhAhDD/D8P
 cavQF0XN4y8lLvvlXT8HbksCJ1bMSC/8UI2c0Pd00rOBTNgN87F3/Agctjbb72zjpXgR
 ArKgLEM9D5L+nzSK+k9pZRWTLhEglg6g6MjvPtSbnVDh4bE+/bq5tbqKjvOh4XCdPGRC
 QXRe69wjDkr8GYDzf1pDApFy4ScAz50kKM1cMJbZE2g5VTEoNvSzApAK330QaqF9gdJI
 1kDksRLAZZbM+BAK7zusLBija6NDFmTnGl1mHVGgtxTYWL1LxyV5bikGVDOH38DsWt8o
 rk1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEu8VTh38sxRA+ePTW5QgI4q3jI5xtXKVgCvuA7VCxvWdI4XlfjLxja1ASdYPz+c30bfJ71jA+yjjY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE27k4yCPKiSTNqLNPUxsrOBDrS1ax9bdRo7pZJjNOsUXi0kdx8
 H4DakQgdNte6C/p4IuM8EhX9U7O+WoxdLDaq9Rh105Fz43G0d/SRSYbG
X-Gm-Gg: AZFdTZeZ3SAB4yWjkHxaEluXGDG1acLJmT/9Niv9n3E1hCZVlQeFmAzjDgKZkoAyRZP
 eCbFZnu7SK949xz1C9CZxE6agxcaYo0/bH/79HCXUfNh+c1mooB1jCap2yyVzekUVZH+Y9bsZyz
 8Iu5w7jGuLpk+zQq1ZTVphL5ovCLxqXG6wgwdGqrByWfyikSQoXJk7RC0bel0cWgne0jerjQD6h
 eTHUrIsVb2326FAab3CxDZnMrYrjog7rZss2uf1H+ZWjnlk7yEP45Z1C29ojvdV6y76lq/dPHqd
 pLsneqBLv9hl4fgv1aN/sJPw/mZwaVxknBB0qVo4niYoDKvULlKAmwCkRPgwDuaPne2QhT8HzB8
 hApXeakA6tObnJ15cmGAqoSwEvjNObxMkjn1dgF7w375Df6KtvJ16qk2iyHARtdxGXD4GiBxG9l
 fB4/HK0XUS55IXrp5o0yJibaKSBWyqu/o7OT7jWnSSDMfOBV47VfW+EaqU3rRaA8KzveqAghKzH
 H44A7lwb8lcaKKbCWrs7y/j9+j4PD4MDN6ZPBxa39L1BDhqUPzyR23Jg/Zi7SWlMqgxVFmTM3da
 mmbKR3d3t/SiZUd6oWmgGzNpFhO/EkAd5D8NPm0YJREZrnAr8ZZJRMvnQAG4UiR6KpV2/y0Aq2o
 aUjpfV6beL7Fk
X-Received: by 2002:a17:90b:1c09:b0:3b8:95c9:c467 with SMTP id
 98e67ed59e1d1-3bbbb6b9a25mr21061273a91.42.1798591332613; 
 Tue, 29 Dec 2026 16:42:12 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.42.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 16:42:12 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v10 4/4] drm/virtio: fail ioctls with -ENODEV after a failed
 resume
Date: Wed, 30 Dec 2026 06:11:41 +0530
Message-ID: <20261230004141.3556022-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230004141.3556022-1-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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

A failed resume leaves the queues stopped and commands are dropped, but
the ioctls which queue them still report success. An execbuffer returns a
fence which has already failed, and a new resource exists only in the
guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell that
the device is gone.

Fail plane updates, modesets, dma-buf exports and mmap() of VRAM blobs
too. Disabling a plane or a CRTC still works, so that unbind can shut the
display down.

Userspace is frozen while suspend and resume stop and restart the queues,
so it only finds them stopped after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 10 ++++++++++
 drivers/gpu/drm/virtio/virtgpu_gem.c     |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c   | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c   |  8 ++++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_vram.c    |  3 +++
 7 files changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8..6ae6ac92c14 100644
--- a/drivers/gpu/drm/virtio/virtgpu_display.c
+++ b/drivers/gpu/drm/virtio/virtgpu_display.c
@@ -25,6 +25,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_damage_helper.h>
 #include <drm/drm_edid.h>
@@ -122,6 +123,15 @@ static void virtio_gpu_crtc_atomic_disable(struct drm_crtc *crtc,
 static int virtio_gpu_crtc_atomic_check(struct drm_crtc *crtc,
 					struct drm_atomic_commit *state)
 {
+	struct virtio_gpu_device *vgdev = crtc->dev->dev_private;
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+
+	/* The modeset would be dropped. Turning the CRTC off has to work. */
+	if (READ_ONCE(vgdev->ctrlq.stopped) && crtc_state->enable &&
+	    drm_atomic_crtc_needs_modeset(crtc_state))
+		return -ENODEV;
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..2045c252018 100644
--- a/drivers/gpu/drm/virtio/virtgpu_gem.c
+++ b/drivers/gpu/drm/virtio/virtgpu_gem.c
@@ -68,6 +68,9 @@ int virtio_gpu_mode_dumb_create(struct drm_file *file_priv,
 	int ret;
 	uint32_t pitch;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (args->bpp != 32)
 		return -EINVAL;
 
@@ -106,6 +109,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct virtio_gpu_object_array *objs;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (!vgdev->has_virgl_3d)
 		goto out_notify;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b35..474917c4695 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -143,6 +143,9 @@ static int virtio_gpu_resource_create_ioctl(struct drm_device *dev, void *data,
 	uint32_t handle = 0;
 	struct virtio_gpu_object_params params = { 0 };
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (vgdev->has_virgl_3d) {
 		virtio_gpu_create_context(dev, file);
 		params.virgl = true;
@@ -241,6 +244,9 @@ static int virtio_gpu_transfer_from_host_ioctl(struct drm_device *dev,
 	if (vgdev->has_virgl_3d == false)
 		return -ENOSYS;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	virtio_gpu_create_context(dev, file);
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
@@ -314,6 +320,9 @@ static int virtio_gpu_transfer_to_host_ioctl(struct drm_device *dev, void *data,
 	int ret;
 	u32 offset = args->offset;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
 		return -ENOENT;
@@ -561,6 +570,9 @@ static int virtio_gpu_resource_create_blob_ioctl(struct drm_device *dev,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct drm_virtgpu_resource_create_blob *rc_blob = data;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (verify_blob(vgdev, vfpriv, &params, rc_blob,
 			&guest_blob, &host3d_blob))
 		return -EINVAL;
@@ -643,6 +655,9 @@ static int virtio_gpu_context_init_ioctl(struct drm_device *dev,
 	if (!vgdev->has_context_init || !vgdev->has_virgl_3d)
 		return -EINVAL;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	/* Number of unique parameters supported at this time. */
 	if (num_params > 4)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 60768f06f94..0e6945798c9 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -109,12 +109,17 @@ static int virtio_gpu_plane_atomic_check(struct drm_plane *plane,
 										 plane);
 	struct virtio_gpu_object *bo;
 	bool is_cursor = plane->type == DRM_PLANE_TYPE_CURSOR;
+	struct virtio_gpu_device *vgdev = plane->dev->dev_private;
 	struct drm_crtc_state *crtc_state;
 	int ret;
 
 	if (!new_plane_state->fb || WARN_ON(!new_plane_state->crtc))
 		return 0;
 
+	/* The update would be dropped. Disabling a plane still has to work. */
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	/*
 	 * Ignore damage clips if the framebuffer attached to the plane's state
 	 * has changed since the last plane update (page-flip). In this case, a
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..64a8bbe71d8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -114,6 +114,10 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	bool blob = bo->host3d_blob || bo->guest_blob;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 
+	/* The UUID request would be dropped. */
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return ERR_PTR(-ENODEV);
+
 	if (!blob) {
 		if (vgdev->has_resource_assign_uuid) {
 			ret = virtio_gpu_resource_assign_uuid(vgdev, bo);
@@ -312,6 +316,7 @@ int virtgpu_dma_buf_obj_resubmit(struct virtio_gpu_device *vgdev,
 }
 
 static const struct drm_gem_object_funcs virtgpu_gem_dma_buf_funcs = {
+	.open = virtio_gpu_gem_object_open,
 	.free = virtgpu_dma_buf_free_obj,
 };
 
@@ -349,6 +354,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
 		}
 	}
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return ERR_PTR(-ENODEV);
+
 	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
 		return drm_gem_prime_import(dev, buf);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_submit.c b/drivers/gpu/drm/virtio/virtgpu_submit.c
index 6580ece6587..44e88ecbb9b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_submit.c
+++ b/drivers/gpu/drm/virtio/virtgpu_submit.c
@@ -488,6 +488,9 @@ int virtio_gpu_execbuffer_ioctl(struct drm_device *dev, void *data,
 	if (!vgdev->has_virgl_3d)
 		return -ENOSYS;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (exbuf->flags & ~VIRTGPU_EXECBUF_FLAGS)
 		return ret;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07..9f162a5ca2a 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -45,6 +45,9 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return -EINVAL;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	virtio_gpu_vram_map_deferred(vram);
 
 	if (vram->map_state == STATE_INITIALIZING)
-- 
2.56.1

