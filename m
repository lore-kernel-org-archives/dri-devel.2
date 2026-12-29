Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC591606A682
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9qM3s5G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FBEB10E983;
	Tue, 29 Dec 2026 18:43:17 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A040410E983
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 18:43:10 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38431138772so7761562eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798569790; x=1799174590; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
 b=f9qM3s5G5m1mmA+Xhp/3GlXmGfzEpC42YYdIxsCQOTqal0+XjCbCANauBJGATeuydH
 tdHxp44VMbBb72J6bilhc5tJO8aVrZXmgzLheDiAaauetucqixsqX1YYOxVx45dVqzH3
 hD00qp6y+9Sp4SdvFHVZu0KgKNJ/LuM9+DFrJtdXC94vLtbjBTN8cXpUG3dCEL12+31m
 oCWgpTXK+/CRplyCQMBpfmVSy1Oj4zPtj4czh6kFokmP/ALqZX+aRahBg+Oswjon+xWt
 qvY/fpxeYkZ7R/m6tjvEC6sChUBMRVjwH/43+dLM3SuLP4rva1mbp2axslNo/hk2HeqJ
 SQ4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798569790; x=1799174590;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
 b=NzBwn4ZFLHUDLanqXanKPeL3hWd1aD0UQ4fSbmnuTn+m5o56yIuGZJ5AlHYPiZx0zH
 tiEGXgc/3SXPsicbCwY5qN+r8EXF1HOlKKqjztxT5njjcQIKX0yLtUc4rCoT5GHjxXGH
 BhQSeZ9UwODpkFFMXNHkxSl86RTjrAqPBeE9JcD4RjZVm3a6gj34Fnyl0+ogDkFmEWyV
 ndOJyNymU7GViQU6yRGGlWtcKynTvkSq6PmyA+se89BHg6chHRI1gg28XXLUAxY54Oyd
 cg4jObyivNupewRKIb5jvMc/oQbJLO2dHa+5leQzITvpocJeslhEAZoCyBDa3aNLX+xC
 PthQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG6O8F79y2NlCXQR25vl10Bg7VuIuAflyB2AwVAP9Lt1P14z9Co2FHrGFsT7zeQjt95NdxzV3C3YrE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFYm4lxulu9oGN+NxOUVaNg21tqCGCHUDIgLWN+vuOsJ0Ae+VNQ
 8de+wSKUvfsXasmy4pbd2msj8bxjf5Wn2Xke4fPgfBGRwyNVWwQ3rQz+
X-Gm-Gg: AZFdTZdkYDLP0WDuTk0oX+mquwF/OoDeCdr1OdzvfIaJaaMif4CeWtqzUivAFKc9GN8
 9tj6epYNJir8RLSzSYCFIydSXz/WnZ8T2vo2mDggp9i6zEhCZ3zkE9PVzI1atIa0tHCYp5AVMC9
 x1YLKa88mIHb5qo1j+q/xje3rjkmzzEEZBo/r584MclzVqD2+1M+jcxiDii0t/owMc6Buf63BX0
 LrD7ZgnUuvp8s0PafiOQhkVGFCx4ua4dqP3iR6mtu29+fmsuGIaQ1BTM5pjNZH3+FJZGX6Ar4D4
 b3phVa1yZkRd1+jGEzDPCmQD6nFd2CohmW7pBTvjYz9z/QOIHNCc98ufH3S1sEfpUA0+l2on0OQ
 PWNVZPWobSqPcfaXgNvCtjv2hJAkCCPIqWAV6HxckUj0ktEeEzDx9PgjaKYIIs8ZE7xETMbHHIf
 GbHjzC+kF2DVuxD6b6yP096bVMaK61re8uEzL4DUMQIr4ZCVaeJ3WjyMSUuYL6Jznj1o9q2gl4Q
 fbmI1p2f/RUpWoRp6Y08k6+5f/4NeiaukjVRiOgRoxB31Hb4AAkp25bAprpwy+dDDhgqWPDCjkL
 dDct1yvsO1cR5vC+f0gn80/avc/cUy3ToAXotdzi0Z6c/uPPo2AiSFpBaAcy0zng1LtKzYokUE1
 SVxtNVCTi0u9kiA==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id
 5a478bee46e88-38b27896f98mr36230376eec.5.1798569789672; 
 Tue, 29 Dec 2026 10:43:09 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.43.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:43:09 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v5 4/4] drm/virtio: fail ioctls with -ENODEV after a failed
 resume
Date: Wed, 30 Dec 2026 00:12:37 +0530
Message-ID: <20261229184237.3310076-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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
that the device is gone. Userspace is frozen while suspend and resume
replace the queues, so it only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 4 files changed, 27 insertions(+)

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
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..2ad06a0e95e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -349,6 +349,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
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

