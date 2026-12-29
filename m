Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E55B606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0VL/4Jz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 836B610F4D6;
	Tue, 29 Dec 2026 10:24:46 +0000 (UTC)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 14C9410F298
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:09:58 +0000 (UTC)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so31755075ad.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 00:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798531797; x=1799136597; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
 b=e0VL/4JzAuEkvD9DetAr4/FMscsd5jpQ3xcxvlOYJFRLb7Fy6G8eC74VL4eC05/dpq
 a62lp9q/r/V7jyF3AnNyHQsaq9zT0KDv3jqHZ7PDxrTv86q99Le5dHM3cqeRif62OszF
 Ns3yUQhc9xDL/nZ1qi4P+mNP5QGsS0+zx9hOMRdUpdNSBFxK0Ex5lFz4RZulR6K0I0X7
 +5A6ezz+cB1KwqE0yn4ah6qXaRYtWvq4UxS4sp0leaHfNDp9FXVQpkMz/2qvCvqePqsa
 /pz5LJzLa8/kXCxHs0hbXUF1ycs8Y6tLozJ8xrGhDKRcdKRU1ja7YKjXWDItwFqseqwR
 tLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798531797; x=1799136597;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
 b=KijDf9LMdmMPqtoO6jzk4C9+GxTBYKrJyQbk+wr7QNmdKmtYRmKyL3knU6sN/6anlG
 ls4KOkejN0f2yNIi3IZ8ceYEnCoDKp8B7g8XNGBCRtV7uPimpwsjI8t0UGrj2hbjtlEZ
 TjX9qfLi6H2ICoktUwSpHdEdupQuLC4ILO5mmh2rALBFkJ4WvCd+a0pGFJj+6lyOnQDH
 4MhZkO1O+1+NAGYzqV3ABlA/OdxtEQp8yhRSZCrip+Z0yIO8IhVJKM6D41SZRdAR1Hia
 cLJZUHiVZlNJUjeqJGtQQRGPEG7dd/37crCX2H5zwShTOHWnAi5acfReiK7g2JptaICd
 S1ZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGfuINejZ0tMXAX23wLRDOmHkoTPbkgmtR1MiAiaAHr0ciD535tHXv3GRLJICijHn6vXwB92u7qvFs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFV2GHrrQWTI3VJcdzcYLvMDiFBT8iJEA2pki/LixkULUALpnFT
 EgH12QaKwGJWGCXyJtdhBHXaNGHe2UQmG111oTi/nv1xee6GYx36jUr5WVbZbJ+ad80=
X-Gm-Gg: AZFdTZecM+jbeXEQelS81SeivUOyB+n6CcEk1LZ5/ZKVJMYzl0TB5TSi6PvJXVyqHFJ
 pPn4kmoB/8FXsHABAWc5/lgyIE7dgeMlxwYlErKZ5/mD4sBu/4RadQ2FFCvVfp/vk35627p0s5D
 1tUpLRH4oEVwMLkJwnPxlLyCAmMhfQOX5wZoka9GxKNutUBsxDlh/EXvXva9+AphzPia/H/UkRA
 ELU+o8fBfvIXYkhUFdFYESvm9TrUdZfx3Sjbi0hz0S6taxdLES2nckILTbiw500kwt9iyl/CzE/
 CIL7EBqGZq1XXt6RHeZIcGJHBlwEaZbratjL+jPXdf+DKo+xhaqbSLT4svHkQOC56C4owhTqTw1
 e65v9/xxpL49GqXit+LBFxY36R517+rOs/26GnDyrdwmwBMHZg9NmscNVSm+csre1GhLMrZEq/I
 yO02Dsr0WY4UFh7XaoIVosdVWFQ3+jnNmzJmfgQi4tWXfIGXLXp9wuZYQ1k9lWfWPt01tW9ddnn
 ZPnEKa+OSjDnGRuSyjGqysA3Q50oEx+jUKP8gXUx1uD31pluqAgvR3NuKXSP+aayax1+76yaCiy
 1dTLWH8Q6+/UWG8dkQ1uIi7woiAgSwsY7uZjEusvM/moA6T1nq+LXOfTpMt17DuDARAKm5Bp86q
 x9CdR/QEVZU8O
X-Received: by 2002:a17:903:2f8d:b0:2f7:349f:a766 with SMTP id
 d9443c01a7336-2f772395afemr170343295ad.33.1798531797414; 
 Tue, 29 Dec 2026 00:09:57 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f840ffc8aasm18171225ad.58.2026.12.29.00.09.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:09:56 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH] drm/virtio: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 13:39:49 +0530
Message-ID: <20261229080949.2868013-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:21:16 +0000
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

virtgpu_freeze() deletes the virtqueues but keeps ctrlq.vq and cursorq.vq,
and virtgpu_restore() replaces them only when virtio_gpu_find_vqs()
succeeds. If it fails, or if the virtio core fails the resume before
calling it, the driver stays bound and the render node stays usable, so
the next command is added to a freed virtqueue. An ioctl from an
unprivileged client of the render node does that:

  BUG: KASAN: slab-use-after-free in virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
  Call Trace:
   virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
   virtio_gpu_cmd_create_resource+0x326/0x420
   virtio_gpu_object_create+0x883/0xa10
   virtio_gpu_resource_create_ioctl+0x431/0x9e0
   drm_ioctl_kernel+0x1e8/0x3d0
   drm_ioctl+0x5f7/0xbc0

Unbinding the driver afterwards hits a BUG_ON() in
virtqueue_detach_unused_buf().

Clear the pointers when the virtqueues are deleted. Commands are then
dropped as they are once the device is unplugged, a second suspend returns
early, and deinit leaves the virtqueues alone. A later resume which
succeeds sets the pointers again.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them. Without this,
unbinding after such a later resume warns "Memory manager not clean during
takedown".

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or when a
second suspend and resume brings the device back. Suspend and hibernation
without the fault still work.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c |  7 +++++++
 drivers/gpu/drm/virtio/virtgpu_kms.c |  7 +++++--
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 28 ++++++++++++++++++++--------
 3 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..5b80a2c72e0 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -199,6 +199,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/* A failed resume left nothing to suspend and no virtqueues. */
+	if (!vgdev->ctrlq.vq)
+		return 0;
+
 	error = drm_mode_config_helper_suspend(dev);
 	if (error) {
 		DRM_ERROR("suspend error: %d\n", error);
@@ -227,6 +231,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 
 	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 
 	return 0;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a2..368b45779d0 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -352,8 +352,11 @@ void virtio_gpu_deinit(struct drm_device *dev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 	virtio_reset_device(vgdev->vdev);
-	virtio_gpu_reclaim_vbufs(vgdev);
-	vgdev->vdev->config->del_vqs(vgdev->vdev);
+	/* There are no virtqueues left after a failed resume. */
+	if (vgdev->ctrlq.vq) {
+		virtio_gpu_reclaim_vbufs(vgdev);
+		vgdev->vdev->config->del_vqs(vgdev->vdev);
+	}
 	mutex_destroy(&vgdev->obj_restore_lock);
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e..9975c917909 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -397,6 +397,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
+	if (!vq)
+		return -ENODEV;
+
 	if (vq->num_free < elemcnt)
 		return -ENOMEM;
 
@@ -425,6 +428,19 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/* A command which cannot be queued still has to give up its objects. */
+static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_vbuffer *vbuf,
+				 struct virtio_gpu_fence *fence)
+{
+	if (vbuf->objs) {
+		if (fence)
+			virtio_gpu_array_unlock_resv(vbuf->objs);
+		virtio_gpu_array_put_free_delayed(vgdev, vbuf->objs);
+	}
+	free_vbuf(vgdev, vbuf);
+}
+
 static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     struct virtio_gpu_vbuffer *vbuf,
 				     struct virtio_gpu_fence *fence,
@@ -436,10 +452,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	struct virtqueue *vq = vgdev->ctrlq.vq;
 	int ret, idx;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
-		if (fence && vbuf->objs)
-			virtio_gpu_array_unlock_resv(vbuf->objs);
-		free_vbuf(vgdev, vbuf);
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
 
@@ -459,9 +473,7 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
-			free_vbuf(vgdev, vbuf);
+			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			drm_dev_exit(idx);
 			return -ENODEV;
 		}
@@ -620,7 +632,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
-- 
2.56.1

