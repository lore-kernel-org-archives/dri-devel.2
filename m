Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1247606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNbMq6xK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 294E210E5CA;
	Wed, 30 Dec 2026 00:42:13 +0000 (UTC)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C43BB10E1CA
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 00:42:02 +0000 (UTC)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-ce1ded16011so3493560a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798591322; x=1799196122; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AInP4ZDAtRSAlF7ZXTPJFTWqfPFBK0zuY9n2bnTYpE0=;
 b=CNbMq6xKvDzctY/3vp0LVZUl6l9l9MU5qpVzk16S7IUWEbfkVA9FaViSBNkHwfIVTz
 JSaAC80jTEwQZUGNgPhRePZEIbEZv21KRqI/HZbpbhZv43R87nIuWOrLBzNfRBwlPrlY
 HIr76X5BKPNYXdLAYpGKdzNtTqGoa6RHEUZ6N9Zpb8v/Ba3wrTnk4sthpjbdCw54Ev4p
 c1hrccnhCns1t1+hGEl8V3XFlg9YjXtPXCbFlCOYlUePfdKVp9SDDDjZzR319pWc3Zue
 Wc+upd//jjefvTp1AnCFNCW0HE/UXoNwHl6rhVj7VcSFJzYxdYyh+4HDUhj5arbSre67
 D8AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798591322; x=1799196122;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AInP4ZDAtRSAlF7ZXTPJFTWqfPFBK0zuY9n2bnTYpE0=;
 b=CEICwwx/kq8aPUUfWm/uEs29UvhG/6e/GIdVwJOV3Y1yBbSSbeFGbH0ZZVD1QLSqxl
 pRvKQXeLNQHEYuD3SI7wSdwrlARKSI71XcsM5pQvkF6MioDCdvOOfVSxSCUEyZVD3+zy
 Z9o7iSK5dlMAw3mtjQUakZq/IquTZLFcfnxDBW8KSNG+jcpWXQMRVnMkoXFTXysVpDUu
 avsXJHxbje3wI9eSOew28I+LqZnQdiagDr6XQSO59CA1B0DBo1J3+C+wzP4wCymU+dUE
 KEHn1ITSQZ49Lb9SdypVKR1l/vzwtS44+EsMwClthBiwpasHzNUFzvGOMDtdz7FM4mt+
 6IDg==
X-Forwarded-Encrypted: i=1;
 AL+hErFKnoD1fYtaj3mHP8dZl7lSidiHyyWjFUCqb4dGe3zLCb0bZ2xaubOBuG0Ch87XwElRAUiyGuh7b1s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uERHfUv8tsJUOrDVd+m+tAveBepMdVidPeqO3WH1zI3yP+XR7q8
 H0JTq3kcYGiwHSx5T5f/dLMYBEQU5RpDwrj+iofV8INj2FtM+0wMCsaI
X-Gm-Gg: AZFdTZf7FMHupZO/HOsXkXAhllggaac8lokpmQXx6vs+Fcu/ZdI7tOirq4Hwcs6Ot3V
 0OPhhgRISKIAaaxFDzeSRjXREU83FzEunQXjRLwmk/yrEmAuGvBbtL9NXAjTT8sS6BM6LZdBjN5
 eHzkoHFXW4k9HM7MDgi0U20Pv9CZkbdtRftbwp9458k7ao4b2HxTyW6Y70BPd6t5l0xPBLV8J5D
 IisMPou8rDQFfDrIl8yhHW8QLa2UAlXJFUjdkbz/aEqo8mhhfWNXWBixd8YS9DoKY9Fmf9sQ2/0
 6AvXYMqWZLSwaD3Sy3R4W//m81Y7lKunU40HOnrfXvXFurH9eBDZr/aEPbXWhQIRYXe43PO5k5T
 TkXp1oVECYAiiPeZaXmx1SiZldnErmh+UeRuBBDhMi3pGXDcPDRvrEDPGk02VOBEy9xOXWSTb/3
 xR0y699iAdS3tDLCWsoWiVACC4Jh64xjH5KkIo/TzRA2+ck2ezy0kQW/5dSM1Qrce017at6+5A0
 DzgBkrek3iYVR7AdfGEMzP2XSSMZL2KsyhoOs170ro2FxFeth3KTGEPnqu3iYZy6XaGwZqxXP04
 tWPjl1bqT4St1QHqqVMsppeFyAVobYRc6YYYs6b/gTP/2gJCXZEn/jiH4b0v0oHLBP/rpeOcVFK
 krV0UnnJ5843H
X-Received: by 2002:a17:90b:3149:b0:3bb:fd09:9f13 with SMTP id
 98e67ed59e1d1-3bbfd09a348mr15232312a91.11.1798591321965; 
 Tue, 29 Dec 2026 16:42:01 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.41.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 16:42:01 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v10 2/4] drm/virtio: stop the queues before deleting them on
 suspend
Date: Wed, 30 Dec 2026 06:11:39 +0530
Message-ID: <20261230004141.3556022-3-wahidzk0091@gmail.com>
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

virtgpu_freeze() waits for the queues to drain and then deletes them, but
nothing keeps the queues empty. A completion which arrives during the wait
schedules the dequeue work, which can schedule obj_free_work, and releasing
an object queues a command. A worker can then use a virtqueue which is
being reset or deleted.

The queue also looks empty before the completions which emptied it have
released their objects, so wait for the workers as well before stopping it,
or the release of a resource would never reach the host.

Stop each queue under its lock once it has drained, so that no command is
added afterwards, and after the device reset wait for the workers before
deleting the virtqueues. Reopen the queues on resume once the device is
ready. Stop the cursor queue first: at this point only the control queue is
still fed by workers, so no command is lost if the suspend is abandoned
because a queue does not drain.

Two users touch a virtqueue without the lock. A kick is sent after the lock
is dropped, so send it inside an RCU read-side section and wait for a grace
period before deleting the virtqueues. A caller waiting for free space can
wake after the virtqueue is gone, so check for space inside an RCU
read-side section too.

Found by review. The lost release was reproduced in QEMU by holding back
the completion of a transfer until suspend waits for the queue. The other
races were not reproduced.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   |  27 +++++-
 drivers/gpu/drm/virtio/virtgpu_drv.h   |   6 +-
 drivers/gpu/drm/virtio/virtgpu_plane.c |   4 +-
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 116 ++++++++++++++++++++++---
 4 files changed, 135 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index edd287e03e8..196003a57a9 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -219,19 +219,35 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 
-	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->cursorq);
 	if (error) {
-		DRM_ERROR("ctrlq wait failed: %d\n", error);
+		DRM_ERROR("cursorq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
-	error = virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->ctrlq);
 	if (error) {
-		DRM_ERROR("cursorq wait failed: %d\n", error);
+		DRM_ERROR("ctrlq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
+	/*
+	 * Kicks are sent and free space is checked without the queue lock, wait
+	 * for any still running.
+	 */
+	synchronize_rcu();
+
 	virtio_reset_device(vdev);
+
+	/*
+	 * The queues are stopped and the device cannot interrupt any more. Wait
+	 * for workers which may still be using a virtqueue before deleting
+	 * them, obj_free_work last as the ctrl dequeue work can schedule it.
+	 */
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
+	flush_work(&vgdev->obj_free_work);
+
 	/* Commands must fail until virtgpu_restore() finds new ones. */
 	vgdev->ctrlq.vq = NULL;
 	vgdev->cursorq.vq = NULL;
@@ -240,6 +256,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	return 0;
 
 err_resume:
+	virtio_gpu_start_queue(&vgdev->cursorq);
 	virtgpu_hibernation_restore(vgdev);
 
 	drm_mode_config_helper_resume(dev);
@@ -267,6 +284,8 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	}
 
 	virtio_device_ready(vdev);
+	virtio_gpu_start_queue(&vgdev->ctrlq);
+	virtio_gpu_start_queue(&vgdev->cursorq);
 
 	virtgpu_hibernation_restore(vgdev);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index 7ff4ba6de92..2d46daca22b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -235,6 +235,8 @@ struct virtio_gpu_plane_state {
 struct virtio_gpu_queue {
 	struct virtqueue *vq;
 	spinlock_t qlock;
+	/* Set under qlock: the queue takes no more commands. */
+	bool stopped;
 	wait_queue_head_t ack_queue;
 	struct work_struct dequeue_work;
 	uint32_t seqno;
@@ -464,7 +466,9 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work);
 void virtio_gpu_dequeue_cursor_func(struct work_struct *work);
 void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem);
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq);
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq);
 
 int
 virtio_gpu_cmd_resource_assign_uuid(struct virtio_gpu_device *vgdev,
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index ca6f9202fd4..60768f06f94 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -551,8 +551,8 @@ static void virtio_panic_flush(struct drm_plane *plane)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct drm_rect rect;
 
-	/* No virtqueues after a failed resume, queuing would only leak. */
-	if (!vgdev->ctrlq.vq)
+	/* No usable virtqueue, queuing would only leak. */
+	if (!vgdev->ctrlq.vq || vgdev->ctrlq.stopped)
 		return;
 
 	rect.x1 = 0;
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index f6bbfa53e1f..61effeca71c 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -406,7 +406,7 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
-	if (!vq)
+	if (!vq || vgdev->ctrlq.stopped)
 		return -ENODEV;
 
 	if (vq->num_free < elemcnt)
@@ -423,7 +423,8 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	return 0;
 }
 
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
+static int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq,
+				 unsigned int num_elem)
 {
 	int ret;
 
@@ -437,6 +438,72 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * Wait for the queue to drain and, with nothing left in flight, stop it so that
+ * it can be deleted. Workers can queue commands until then.
+ */
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq)
+{
+	bool empty;
+	u32 seqno;
+	int ret;
+
+	for (;;) {
+		ret = virtio_gpu_wait_queue(vgvq, vgvq->vq->num_max);
+		if (ret)
+			return ret;
+
+		spin_lock(&vgvq->qlock);
+		empty = vgvq->vq->num_free == vgvq->vq->num_max;
+		seqno = vgvq->seqno;
+		spin_unlock(&vgvq->qlock);
+		if (!empty)
+			continue;
+
+		/*
+		 * The queue looks empty before the last completions have
+		 * released their objects, which queues more commands.
+		 */
+		flush_work(&vgvq->dequeue_work);
+		flush_work(&vgdev->obj_free_work);
+
+		spin_lock(&vgvq->qlock);
+		if (seqno == vgvq->seqno)
+			break;
+		spin_unlock(&vgvq->qlock);
+	}
+	WRITE_ONCE(vgvq->stopped, true);
+	spin_unlock(&vgvq->qlock);
+
+	return 0;
+}
+
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq)
+{
+	spin_lock(&vgvq->qlock);
+	/* Pairs with virtio_gpu_queue_has_room(), which sees the new vq. */
+	smp_store_release(&vgvq->stopped, false);
+	spin_unlock(&vgvq->qlock);
+}
+
+/*
+ * The virtqueue can be deleted and replaced while a caller sleeps. Freeze waits
+ * for a grace period after stopping the queue, before it does that.
+ */
+static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
+				      unsigned int num_elem)
+{
+	bool ret;
+
+	rcu_read_lock();
+	/* Acquire: pairs with the release in virtio_gpu_start_queue(). */
+	ret = smp_load_acquire(&vgvq->stopped) || vgvq->vq->num_free >= num_elem;
+	rcu_read_unlock();
+
+	return ret;
+}
+
 /*
  * A command which cannot be queued still has to give up its objects and
  * signal its fence, which would otherwise never happen.
@@ -470,10 +537,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtqueue *vq;
 	int ret, idx;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
@@ -484,11 +551,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 again:
 	spin_lock(&vgdev->ctrlq.qlock);
 
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
+		drm_dev_exit(idx);
+		return -ENODEV;
+	}
+
+	vq = vgdev->ctrlq.vq;
 	if (vq->num_free < elemcnt) {
 		spin_unlock(&vgdev->ctrlq.qlock);
 		virtio_gpu_notify(vgdev);
 		wait_event(vgdev->ctrlq.ack_queue,
-			   vq->num_free >= elemcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->ctrlq, elemcnt) ||
+			   vgdev->vqs_released);
 		/*
 		 * Set by virtio_gpu_release_vqs() to unblock
 		 * synchronize_srcu() wait in drm_dev_unplug().
@@ -625,18 +701,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
+	struct virtqueue *vq;
 	bool notify;
 
-	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
+	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return;
+	}
+	vq = vgdev->ctrlq.vq;
 	atomic_set(&vgdev->pending_commands, 0);
-	notify = virtqueue_kick_prepare(vgdev->ctrlq.vq);
+	notify = virtqueue_kick_prepare(vq);
+	rcu_read_lock();
 	spin_unlock(&vgdev->ctrlq.qlock);
 
 	if (notify)
-		virtqueue_notify(vgdev->ctrlq.vq);
+		virtqueue_notify(vq);
+	rcu_read_unlock();
 }
 
 static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
@@ -648,12 +732,12 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -664,11 +748,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
 	spin_lock(&vgdev->cursorq.qlock);
 retry:
+	if (vgdev->cursorq.stopped) {
+		spin_unlock(&vgdev->cursorq.qlock);
+		free_vbuf(vgdev, vbuf);
+		drm_dev_exit(idx);
+		return;
+	}
+	vq = vgdev->cursorq.vq;
 	ret = virtqueue_add_sgs(vq, sgs, outcnt, 0, vbuf, GFP_ATOMIC);
 	if (ret == -ENOSPC) {
 		spin_unlock(&vgdev->cursorq.qlock);
 		wait_event(vgdev->cursorq.ack_queue,
-			   vq->num_free >= outcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->cursorq, outcnt) ||
+			   vgdev->vqs_released);
 		/* See comment in virtio_gpu_queue_ctrl_sgs(). */
 		if (vgdev->vqs_released) {
 			free_vbuf(vgdev, vbuf);
@@ -686,10 +778,12 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 		notify = virtqueue_kick_prepare(vq);
 	}
 
+	rcu_read_lock();
 	spin_unlock(&vgdev->cursorq.qlock);
 
 	if (notify)
 		virtqueue_notify(vq);
+	rcu_read_unlock();
 
 	drm_dev_exit(idx);
 }
-- 
2.56.1

