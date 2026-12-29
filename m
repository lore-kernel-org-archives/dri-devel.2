Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC67A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVdGd6NJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39A9010F762;
	Tue, 29 Dec 2026 19:43:47 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1379E10E88F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 19:43:30 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38431138772so7803493eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798573409; x=1799178209; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
 b=BVdGd6NJW800TdHDYgHxv4PUPOUEpsIfGkAwV/FgE82nfXygi0SH89cZXqcH2/kXGc
 Fd5cQoRC7NFldCyXbJdMwW6069oCBXHkP9RdN9q62Ari+IjiZx/i2Y+Kmop09iXTdPr8
 TJhRrxk/8Xs/eiAkbQnKHqlhUg+vkr7Iz0TzbC31NlEti6oNtXWBthaO9ncnNDodTBAX
 +beY82LWHAnY+ebSjtDKJU0iWcVOijh8TUe3jkCp7+VSS8CUpawKJIpnajmhfxyiAsap
 6+pjDFQn2i9TMZDfsBBjIFYlZ/jiMndrhyrwlk3lPrVU8EBC3yhbLFFAErXfzJJPQZb2
 M5nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573409; x=1799178209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
 b=tTIGdjLlnDgsTC9TQJEBmcGtmzJR/C0sIiJO1SPaVhcKe+e7Te0nYd8CNtVgaRMvxp
 M/npCZ7WT4EJ8rvlvvY9Kw0u8ZWmoOXL1561kEYFbN24Alo2vuRdvjED5PJllqQcF2v4
 /2aZVUFT4c/aj+3sbL/PnrkSBD5Ju9TDbaB55H6AL/txRIrB5YLPUqM43B4dX8SDy+D+
 P4rJ4iaZ7/fJM9w0uXENZusloo7JxHhUfNefE2Fw5aKbCnjiD8TtyUQPyDWuZti+kxsN
 hzCMmW2YfExQMKlYR3ye/RIDGLi7kX4pWHdJt1GZU0LRbdFvLc51ZOBYIK3Dc2/mu3TZ
 K+Zw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPn+1yHhUZcTTltId+cDgOae8prCk7mLXMysjEGm0LDkCHSz83NcsD1N91WURiTueOscwJ9yOK5a0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFdekgLbln4LA16kR9gMP3D6NTtxM9FxmcWZu4n8Q1343AHV4OU
 xKjCe3LKgD1I7mHCpaQkbZTOOX28qv2oWs+EKFGsMnTLXEiCr1VRZd07
X-Gm-Gg: AZFdTZcXvs2UYfkRnUCnKOipD6m0aVvNZwpBFzHsX4CBPu8ic6EpReCpwwR5nU/+cLj
 YuG8k/kHO9AszwwweCxbJ51MT50vP/TV/G6Ttx0tDqEOmzu9FAz3Vqu04B5bIhHDr/DS6jn6p+e
 2W2v4g5lRM/LmqAVmGZnFQSwfYMaAWtaFpTQVrGWjhCkfCJpTIqEjrH6yTXAEJx2tURhBnmxGEK
 VRbCO3so++Vws5aoG6PgndS6z0gssDCdFo9d8Hn2UDrdnJQU9iaJqA03ZSjWOMla8o/KdHw+MzC
 ucB7pvjtPB2lLxqBQq9rTJ8vGpc9+GLKWGbR99k7O56p9uO3m9LVTZq03JDms6SkM0h1SOZjSnS
 cxDOMeAynVJ2GLvIkFNnw6O7BW0bCx87H60kwuXFImDdvvqxFknOOblOoEmT424ODZW6pqjvG68
 sPYYFJNgOv6dk6K2Qc2rWDBaUk91egq5NioqJxs7fab+VhDD9ohcV6LrPTJKLdMGIsbyNl0jrXr
 fMxmUuN+zGwcVEE3yB8Nof95T3oVVDfUd91h/Q4LTPaKsYnxa23iym/xQoQN0JX/AzYOZ6UYBd1
 2lTHAqWIw4xCFBb9rsngnss2G2EN2w5UXJfAJW2ybRnY+Y173YalsBrGmi1sDElPkofw26zVKPv
 IxvELb6mFMx6f
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id
 5a478bee46e88-38d0d545f4bmr29258125eec.21.1798573408942; 
 Tue, 29 Dec 2026 11:43:28 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:43:28 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v6 4/4] drm/virtio: fail ioctls with -ENODEV after a failed
 resume
Date: Wed, 30 Dec 2026 01:12:59 +0530
Message-ID: <20261229194259.3341229-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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

Commands are dropped once a failed resume has left no virtqueues, but the
ioctls which queue them still report success. An execbuffer returns a fence
which has already failed, and a new resource exists only in the guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell
that the device is gone.

Fail display updates and dma-buf exports too. Disabling a plane still
works, so that unbind can shut the display down.

Userspace is frozen while suspend and resume replace the queues, so it
only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c  |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  7 +++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 5 files changed, 36 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..fd59389ae96 100644
--- a/drivers/gpu/drm/virtio/virtgpu_gem.c
+++ b/drivers/gpu/drm/virtio/virtgpu_gem.c
@@ -68,6 +68,9 @@ int virtio_gpu_mode_dumb_create(struct drm_file *file_priv,
 	int ret;
 	uint32_t pitch;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (args->bpp != 32)
 		return -EINVAL;
 
@@ -106,6 +109,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct virtio_gpu_object_array *objs;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (!vgdev->has_virgl_3d)
 		goto out_notify;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b35..11887c766b1 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -143,6 +143,9 @@ static int virtio_gpu_resource_create_ioctl(struct drm_device *dev, void *data,
 	uint32_t handle = 0;
 	struct virtio_gpu_object_params params = { 0 };
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (vgdev->has_virgl_3d) {
 		virtio_gpu_create_context(dev, file);
 		params.virgl = true;
@@ -241,6 +244,9 @@ static int virtio_gpu_transfer_from_host_ioctl(struct drm_device *dev,
 	if (vgdev->has_virgl_3d == false)
 		return -ENOSYS;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	virtio_gpu_create_context(dev, file);
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
@@ -314,6 +320,9 @@ static int virtio_gpu_transfer_to_host_ioctl(struct drm_device *dev, void *data,
 	int ret;
 	u32 offset = args->offset;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
 		return -ENOENT;
@@ -561,6 +570,9 @@ static int virtio_gpu_resource_create_blob_ioctl(struct drm_device *dev,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct drm_virtgpu_resource_create_blob *rc_blob = data;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (verify_blob(vgdev, vfpriv, &params, rc_blob,
 			&guest_blob, &host3d_blob))
 		return -EINVAL;
@@ -643,6 +655,9 @@ static int virtio_gpu_context_init_ioctl(struct drm_device *dev,
 	if (!vgdev->has_context_init || !vgdev->has_virgl_3d)
 		return -EINVAL;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	/* Number of unique parameters supported at this time. */
 	if (num_params > 4)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 60768f06f94..7893f42dd37 100644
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
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	/*
 	 * Ignore damage clips if the framebuffer attached to the plane's state
 	 * has changed since the last plane update (page-flip). In this case, a
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..6e628096146 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -114,6 +114,10 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	bool blob = bo->host3d_blob || bo->guest_blob;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 
+	/* The UUID request would be dropped. */
+	if (!vgdev->ctrlq.vq)
+		return ERR_PTR(-ENODEV);
+
 	if (!blob) {
 		if (vgdev->has_resource_assign_uuid) {
 			ret = virtio_gpu_resource_assign_uuid(vgdev, bo);
@@ -349,6 +353,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
 		}
 	}
 
+	if (!vgdev->ctrlq.vq)
+		return ERR_PTR(-ENODEV);
+
 	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
 		return drm_gem_prime_import(dev, buf);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_submit.c b/drivers/gpu/drm/virtio/virtgpu_submit.c
index 6580ece6587..65f2b3d87a4 100644
--- a/drivers/gpu/drm/virtio/virtgpu_submit.c
+++ b/drivers/gpu/drm/virtio/virtgpu_submit.c
@@ -488,6 +488,9 @@ int virtio_gpu_execbuffer_ioctl(struct drm_device *dev, void *data,
 	if (!vgdev->has_virgl_3d)
 		return -ENOSYS;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (exbuf->flags & ~VIRTGPU_EXECBUF_FLAGS)
 		return ret;
 
-- 
2.56.1

