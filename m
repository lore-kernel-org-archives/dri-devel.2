Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219B7606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPLD+0cS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7975210EC6C;
	Tue, 29 Dec 2026 22:52:17 +0000 (UTC)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1E6910E068
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:52:10 +0000 (UTC)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-ce490455db2so991853a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798584730; x=1799189530; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
 b=oPLD+0cSNFRmFZ9vzGbDcZn+WnY4JLask+tMgvr5P0CkUL4m2Nhk5G3IVNnYgDhvuq
 PSbNiGJda25PtC8++m2vXOA3enqVabw0avvMv/uIS78Dop9+Of548C5m6+rXsGOkNJYl
 RCY3g4gZ/MWLo/VT/sePglVqyITms/tel9+1+lbN3V8AC3ITTly6sqmDguUS0kEtLfEF
 c8UnEo2bQnlPbgw8ZFVDyYlv+gX9hMkiWpqmUsUervq1mv317HDr/43uTXhXpXcUsjWV
 olxnO0w71Rtm/5/nWOUEfbnamsFwcM6OkugX9mmYKdX9sL+6KbJpMj409pXoQgX8G1HM
 pEtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798584730; x=1799189530;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
 b=cU7uvpWJEpmh/C5eDpH1d7pC3DPVDfEf0GcdSH150HzjH80ymmCPx+R3NqHSjRHmod
 IdPJuVG3fQZbcdhwAU+2XrkTVNezN8BurWyXZFHTbhDkNP2kQkUsF2h/3BrnxIKlOF/a
 bZZ/zD4QVV28TTWx+3QyNPgEtNyV5z8fvBFcISHR1vnO8tOnr0J11Jf7Fu2C9hue6kez
 dV4vjPTBgtTHRM4uf2BzZhlfbaQN9VhaSFhLRPVqBA698SIq7xk11R/lyRKe5DGgTshx
 ntuXCbZhJJXLu3NSu3USRAd1uTvS13Mgux7FBf+j4xdc5lIZQ1NxCJkIni2cGa0Tg0oO
 gpFg==
X-Forwarded-Encrypted: i=1;
 AL+hErHBOxJ595DT6OzMQK9TGfy1zFJndfwetUHWM4y0887Lr0Y58Ee0kNks6YXhARSjOIFwrhqGkDTN1Ic=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhaDh2BgpNw1jy/MTfb3bEo/y9GpZexUrDqvigsPkdZ+/VYfUL
 U/osgyH9wDZC294bsdMVX3tS3ftMztVnZjXttv5VedfUEq+zOuiDZbsd
X-Gm-Gg: AZFdTZemY7Zqh9av4BIFH8DYcUPSdhdAdM01J7l8od4+je3Vz0OYNYkoV8eQyNGCvy2
 P+MI2A5nu9WxUhzkLBxtRE+Q9zWirEnkHKbanUTl8MWFPdcfu0IJlnNOzG2eBaK4uMesXTdnVbj
 MJI1Ckpwpje38HEiX+WVKJKV97PMHmA/p0gel5jIXc8ZNMheoCRFJXY+kUW4tooVbbKj4BlSLss
 CZCZm019vMUq+7EW/kHEg/6G+ljFKgv/LaoeUO9o0uNdujSRD8gWZ9mV61pJFA1ZgGJi5DOtZAn
 WpmEoHrEP/NKP00yA5n8Xq+ItQjJm2OehksVztV8sXeBWMCnLbg5fAVnKk/J/ZExjbAhQxb+pUS
 IlHYCFFVh731ht2TNsVtPW35G+drNGbi99sDJSmXowuYnZYR5BCfprLNKYJ7Fm8ryDmzs4v9PVs
 LeLtZs3JfCVG3NGM+NHup5AhXePf4iR+4PwzVz+RNI1cGEO1QF0KcIpPWBOYtUJ7ZyUB3310rRo
 YCw0cXncyadWpeWGxSmVHvEvXRSftBrv7zwr8zfKkQi3pQMnh7aayzwcAuzHf+73tu53LO2Okbn
 aw3ZVo0mZVJhX3ODYaDr64ZIu+jAmpaJUQXOg3ZEl2reMytG7EFu8U5/LpId6bZNUGlTt9r86g5
 g+FWZl/Z42oHG
X-Received: by 2002:a17:90b:2e8d:b0:3bb:9c32:1b1a with SMTP id
 98e67ed59e1d1-3bbbb443932mr12523989a91.12.1798584730280; 
 Tue, 29 Dec 2026 14:52:10 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.52.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:52:09 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v9 4/4] drm/virtio: fail ioctls with -ENODEV after a failed
 resume
Date: Wed, 30 Dec 2026 04:21:39 +0530
Message-ID: <20261229225139.3461470-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229225139.3461470-1-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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

