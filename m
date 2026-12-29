Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07217606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbBnQKOR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D59210F7F7;
	Tue, 29 Dec 2026 17:01:37 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E98A510E117
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:01:23 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce1a838a5b6so3556447a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798563683; x=1799168483; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
 b=fbBnQKORE0pD+bJkVP05jlXzn98velAVrX+SNFz7u+gIPc+hYibkBJy/y4/H/Vnnxe
 5iDy3xvwL+yUcleeuDWaBLb2yUYCN9OsBlanq/UTg4u9j9SXaIp0esulLP13mzayfSI+
 P1s+DtdcjT54fWR9eM5zmE82sz36XphsN0PCB6fYI+N5Zq+RK2y0vCmnWleZeIYf2Wl+
 8pCXvOBHDNI7N7DQZXBmL5HBJrCjqGpT5RNfvGbu72EsY7QOGubSS6Fnb71SALx9aYdR
 Ay7SLuByGgu1Ejgxa4+9ZGULiBEnNXzr4LRDvv4QFPD6cFjr4054XEYC4eUnTlZru6l8
 Rbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798563683; x=1799168483;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
 b=PNMUt+B63hWBVDSYGrZ1kx2zzBXl6uS5ulXAAEhZXLjJAWUJtccJXD/qe2brKXGQtZ
 7fqRXeGMi/kzxZaroRwcHqGHN8LT9KdAzuU6CVNvhWqSKMMQVipxmxMWaFgzmsOeXQ+W
 CSvDWW7xlxhH24KHDg1i2EB00lacE1PPXNbNfqlTPTh9S2FalyiFbx91zf05ZcCpvkGD
 HHYNTdzEvZal3FE0uud5C/yGH1h6ghZRy50daXWrmshrCvg4zKxcH6+9j0ALY7MlEQmt
 bDwphLt8eD8yTPMxuwXH7d/18giuG+8JONQAYQMIr11n+kv/1zaVhl8FhIYUW3d9FsLX
 ZK2w==
X-Forwarded-Encrypted: i=1;
 AL+hErHfzsPULfdGNA1YjbuUX+2gcfSCNfRtVx1UrVnOE6uRLFMTPhki49cwA2ilIFsDdPt9kkHp0iKv0Sk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGDJnI6T+uajhq6Due0WJnsWmSy707uQUVo8Grimk3HZGZzA2pd
 o2dBgm6ssmVOXlSZ9Q7YdRW8NxSdqydBosiQ04b9iZe0EEPt112fex3H
X-Gm-Gg: AZFdTZeePM/xyXSckTy7i8a4lg0iR0EQjT3eFC9p4OLVSgX4xQvi1flZbXYfmnn53Pv
 aOolzufsSsVmDzuUpVjSKSRhNbUGcki3ToTknckRXi2lBr8UC48UDHxWX5IuLxrJyeWmxvuePC/
 KJG9LHun/On7eB3tqqxip2PZxWD+TGk+TBXpnoj8DgB5X2IFObSfU5/G8/Qp5Gp8ONsucTaKwB/
 NR1e8+jhKNFyQQqh0kLvjxmZp/3ulb6beRzHZV+nRT5OjGkAp957WqUYOMohdcV5FyJ0ocEiOw3
 QvK/W5F0vTu2/iOPU1DSYRNGOpq1gRaPES4ygBIccuDmVG5AwPZjl5uuZ+4QlZ0/GlLJ5R814WP
 QOS+qfTSMYwnObGd68hLL0g7d9Y+VNw/LUGMlb0CjFmw9a29kHVhGoF5gnKUDjzB1P/aWPjtrqz
 ej0+t2YRwGFf6lJAeZFg61pWM7ndZFxGgUR3f/TXqt3hQqBclC4ypM8/s56K9VNnOnIW8PZYjcz
 ToQf7gehxweKnfehJfoBCm5azb24nKF3WL9kMVs10vKDsGHSmF5Zt8EjbdC6l8zsNmAWdLl0VlK
 Cznr6PqOerrSgY8aLIN04N0wxETsXS5GZ9ZaSsMOWZh64TgFZUcVkYt1WU6f7DYY5wsuN9pwb8e
 uXhT9bfuP6nuI
X-Received: by 2002:a05:6a21:8a8a:b0:424:ca6:f932 with SMTP id
 adf61e73a8af0-430dce3a30bmr21771862637.23.1798563683241; 
 Tue, 29 Dec 2026 09:01:23 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:01:22 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Tue, 29 Dec 2026 22:30:49 +0530
Message-ID: <20261229170049.3268035-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

Return -ENODEV from the ioctls which create resources or contexts, submit
commands or transfer data, so that userspace can tell that the device is
gone. Userspace is frozen while suspend and resume replace the queues, so
it only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  3 +++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 4 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..45cf0df9389 100644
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

