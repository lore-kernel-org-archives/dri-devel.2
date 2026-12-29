Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3700A606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjtpLKYl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3564C10F4B8;
	Tue, 29 Dec 2026 10:22:13 +0000 (UTC)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 354F310EB75
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:26:25 +0000 (UTC)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8f242854902so4234685b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798536385; x=1799141185; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
 b=TjtpLKYlJHuHDU8KxZ5xVwkn5l7pD8sav+sa96+YuViIGjIXy+lmXbEqmBG0U5LSpQ
 amf9mHSXhM3dEqxJtukUVJPu5tyoLdQonenEEaWPGUMn6npQuH5PUuD3yVu94MBYJSe8
 NlMvI4C/HeFGcF8B8rmFPcgLA6h5uFs2+7iJlQ+gfIendNMdjA48a4069oc3qwwtWOR+
 XYulI/hCS1K6K8+VDeUBKa2VjUR8Qc9wOjlrpe/hWBCGNrK1eTm2HTE8n/HANzSLGRPN
 XzneBiv32YCL6Pha8ORxI1qbUteHysqwD5ZW15INGPsUx2DrXgwBce/qwyI9TBKhR9ic
 Ghng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798536385; x=1799141185;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dWSvpfNKXGWuw5ey4oQd/3IbXBoxTnfxQkPnwv2jDU0=;
 b=b1jvseq/RUATWdeDpWmDdXHLCHz4OJzDrADHyivnBW+uhb0oqIu+wtITmPsM75d5Cp
 SWxTx2Mf9VjBohMfpjfEJU9dQbiJqZZQ4IsJZV6UlaZv5qotlzu6MVPj4OGyvVHNf1IT
 FOba0s596YXb+/gBdp1R3hi6ltxCdK8pQLQLEleW32Vm91GFgUEkBph1EsozCDI5rrY1
 rbByRyuCL9iPybMh0Y2ewu6TUy2j42/316L7BWUJ8uqCy5cMZQ+6h0vxKVAPBSNmDkeD
 DRbWyoPNtDzCc8C4gNkTgkCrW6/9cEHvGnQKA2ov+7IBV7xParB237eUN/fRDu6i5BQC
 3NIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFJUL34z1xMDVpY8yZDvqmYu6HjdYmDOqTsd5CkyPUKft/wBDDEeVPLCBRdsjTTiG63ECTZrZxIeIA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFG9pnKr1ZZy2dp2YzEeRnm6k0lW9IK9vDn4kf7bjuOoCNb9MUp
 j7d20l3YKq/1l8hcJ1t/XCRUVZm62DfKM50CpVx6tIhueLpqpBwncJv9
X-Gm-Gg: AZFdTZeZsgK/XeKuXDJi353pbpby1q2okJL4oOJ92/3rWkwotMD/OQjLD5+3rqANePE
 UmOqGIuan/VYpnrs8WZFMDsvy6CEbSyQdFUIM6RDT1jhJCV194WUCvg8xskK/jbIXlgMszHnJSm
 MeXbWodu8oN4blgfgyuR0oHnIUZoKnYj99+B7rp8FUmevW3S393vJt5/sUxzI0YEiXqsn/prGNd
 dm+/+Qqak6xwwUCBi3+ozLHS/NSxNVu9JVrn7AwmsxPwIqBUrmK5AMEMJesETd4TIkWAKQVbbPc
 /K8XjOE8FDEKrllRSt59WTyk/jCtKqbFRuQgRuIEjHlRsfoJvuaHJnqHoKMHEcfeR0Q35+6gxZv
 tnJBEb1bhWSF5qzEDOTd+lL+nV+ErbsyqPzccF2Kz59gjw1xP+9u32GdOoKVJC6Oap6u4rb7DqG
 lxDSYaIFub3nvBobCslx5Jrf8mZKSUaY1e829VXswLcvlcF4YxexpSNFPW1chY6gNw//81qSqc5
 llxdJiEIeQBEMNTyhX8vCvardlAr1ouemmw7DIaX9KmKGwMJx1x5j9NZohtU+AShbMye3gjZyJV
 2Jo7fVWK8kOxC9PD+qUOKwb/GY2obOuqfz4fQYtHwy6pwVVPFt+AY383EoxwmmRcFNXQ4c97cwF
 DYNKtLB63fUJIY2g/rlIC/W4ZfFkf2SxAzg==
X-Received: by 2002:a17:90a:6c97:b0:3bb:bc7d:417 with SMTP id
 98e67ed59e1d1-3bbbc7d06ffmr11716472a91.32.1798536384518; 
 Tue, 29 Dec 2026 01:26:24 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbd1ef9af6sm20208371a91.1.2026.12.29.01.26.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 01:26:24 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v3] drm/virtio: don't use freed virtqueues after a failed
 resume
Date: Tue, 29 Dec 2026 14:56:16 +0530
Message-ID: <20261229092616.2927058-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229084509.2891465-1-wahidzk0091@gmail.com>
References: <20261229084509.2891465-1-wahidzk0091@gmail.com>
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
succeeds sets the pointers again. virtio_gpu_resource_create_ioctl() queues
without notifying, so the notify functions check the pointer too.

A dropped command may carry a fence which would never be signaled, and
userspace or the driver may be waiting for it. Signal it with -ENODEV.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them. Without this,
unbinding after such a later resume warns "Memory manager not clean during
takedown".

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or when a
second suspend and resume brings the device back. Suspend without the
fault still works, on virtio-gpu and virtio-gpu-gl.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v3, from the Sashiko review of v2:
- Signal the fence of a dropped command. After a failed resume an
  unprivileged execbuffer waited on its fence forever with v2.
- Call drm_dev_exit() before releasing the objects, as releasing an
  imported buffer can queue a command and wait for it.

v2, from the Sashiko review of v1:
- Release the objects of a dropped command directly. v1 scheduled
  obj_free_work, which on unplug could be after virtio_gpu_deinit() had
  flushed it, and then run on a freed vgdev.
- Check the pointer in virtio_gpu_notify() and virtio_gpu_panic_notify().
- Clear the pointers before del_vqs(). This narrows, but does not close,
  the window against a reader which does not hold the queue lock. That
  window was there before this patch.

Not covered: after a failed resume the ioctls still run and their commands
are dropped. A blob mmap or a resource UUID query whose command was dropped
still waits forever, and a dropped capset query leaves an invalid cache
entry. Should restore() also stop userspace, for example with
drm_dev_unplug()? That would not help when the virtio core fails the resume
before calling restore().

Also tested with a client which keeps its fd and a buffer open across the
failed resume, closing before or after unbind. Closing after unbind warns
on the destroyed obj_restore_lock, with or without this patch.

 drivers/gpu/drm/virtio/virtgpu_drv.c |  7 +++++
 drivers/gpu/drm/virtio/virtgpu_kms.c |  7 +++--
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 43 +++++++++++++++++++++-------
 3 files changed, 45 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..5a1d7dcde76 100644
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
@@ -226,6 +230,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 	vdev->config->del_vqs(vdev);
 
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
index d99fb9e326e..3dd657c703a 100644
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
 
@@ -425,6 +428,30 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * A command which cannot be queued still has to give up its objects and
+ * signal its fence, which would otherwise never happen.
+ */
+static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_vbuffer *vbuf,
+				 struct virtio_gpu_fence *fence)
+{
+	if (fence) {
+		dma_fence_set_error(&fence->f, -ENODEV);
+		dma_fence_signal(&fence->f);
+		if (fence->e) {
+			drm_send_event(vgdev->ddev, &fence->e->base);
+			fence->e = NULL;
+		}
+	}
+	if (vbuf->objs) {
+		if (fence)
+			virtio_gpu_array_unlock_resv(vbuf->objs);
+		virtio_gpu_array_put_free(vbuf->objs);
+	}
+	free_vbuf(vgdev, vbuf);
+}
+
 static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     struct virtio_gpu_vbuffer *vbuf,
 				     struct virtio_gpu_fence *fence,
@@ -436,10 +463,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
 
@@ -459,10 +484,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
-			free_vbuf(vgdev, vbuf);
 			drm_dev_exit(idx);
+			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			return -ENODEV;
 		}
 		goto again;
@@ -580,7 +603,7 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	atomic_set(&vgdev->pending_commands, 0);
@@ -594,7 +617,7 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
@@ -620,7 +643,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
-- 
2.56.1

