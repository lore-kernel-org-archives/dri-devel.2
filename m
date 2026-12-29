Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0438D606A692
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKqFc+ri
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6432410EBFC;
	Tue, 29 Dec 2026 17:01:20 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E373410F7F7
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:01:12 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso2226975a12.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798563672; x=1799168472; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
 b=yKqFc+riOpyDnoDXFwv5hUHouyODhrdPdHtTZITbNerNQZ5Quv+Gnzdd7DGrs1PeaX
 vbrSRiJ1bgIu1QQ9Tg8sVwTxdsRWKKrDSctguJe4839h9uZbAnGiRMniOtoeTpTQNu0+
 E8vevMOMZVC3HRJRJK2Mz3dLY7f5M3CLHHX6jO1nV4rIHdNbmw/znnPXbY1mvo1+nUwX
 J4dYH5xpHMTD/5qaYILSNJNTfS9HTAP4nfn0zDS+GgANSE4eyja0LzmnlkUw/H8OUC/M
 FljheFHwGxZdqvJviLNuiiuDEcW0oXHf+VV3miKHHD6edo/seFGXt9/14RsFqC4nN6NK
 uMUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798563672; x=1799168472;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jce8q6V0Ktc4zZAfh5hpqWqFHfp8ouzivOsAzl7hLp0=;
 b=k8OW3IXvuhpJm13DP8GVFGzLr1fP3Ol1C3WntchXsTpDcJsznRhgRvtfPT1e9jg6JO
 5hvI6z1U6M3hyEa9X6Y9I+mft8zRSuGMDSyAt2Bc7/mbRCaZFCTjsqxukJPAqpDjtSaV
 9RUJCdswNJNU+74kBQNu/12ip9jaRkodpHPOjuFGG5xkIZhZzWUsNrtWBcLMqmS0ImJd
 AFHSpBScJD6EiPkNIK+SJ2+jNCqpg35HfrWDb1G1L18X5ChbZgCPzr+v0lD3mNFDPrAD
 4FKbM/ITDdLbL+k4dpgTNUrLC3zr1kjBsS3zEqDY58QjQYv9f/UDnC+7I2V7wQaxhTn5
 L0oQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFfStQRNqTLb6dHj224qcEcC72puHiDbzgaO8loAjQ7daDdYY1qPnyJakwq56Gn25NJp/QGtrJiPcU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG7gThPVVlz/SUkPEHiVeAOG1TqYvfe+MH2Uq5XTh17hXemVpai
 YBKA6sqLuDzwzzfzsX7n03MIHYXm7CqZbnyFTT8a8SrxSlMBeE6hLaVj
X-Gm-Gg: AZFdTZfAX4oHLg3+eMWBA7o1/3Ot2DRJL4qmzi/J+pMK4UJTtBGYvyIGB4I3HTyb2VR
 trIVmv92ahiwmCT+wr7UgpqlzN1bGLLxZvnBcxX5AwOkyMs3AZA9ctwRVj1e0cu6QNqhn3J7V+t
 +3y9KXrGCdGoXobBKo3x3Pj7Sple7SMt4mAPaNZRw34YzhSJsiU/jYO/SpDNBB80gNb5C+tzSg7
 L01NBqPdtj5bUaEhpRAelJixsMOwwXIX7A6zEZ/pmxSi0hapg9fFiZRmFAhW6Jpq2QXmhWaNzQo
 qLvBCrNsNKWbo6iMd0XLiZTX1zhuBuDda353XDRVgShYJ7x001OuLj5Ohgll+6sAafdOujw3fDH
 H8l4W1+W782M/34NjWbUqArh1QtLjxfiK1ja2KyEpeSlq75p4nJTCSM3AfwVl34Yr1hWTEtJ1wo
 jfI5Ccvxg+dnjE9Wzk72vRVyWGLF/tBjVTuXIlYzL1xdK9T67/2Kr95kXnX4IqGWRxPPORi7HR8
 499atBRQLrganmLkjw1VvE3xhkOIN0J7gB5/jjRapk6oEn2vcugrh3FTkYRew/MsN807IpjrQlj
 39U5AoVKrznulMREHZERVpC0LZmQOFiblmS/eZwXP379WyIWA2siqx8P5UUdCLZnruofM9CI5WM
 /elZrfnX1QRtA
X-Received: by 2002:a05:6a20:7fa3:b0:42f:5df7:7088 with SMTP id
 adf61e73a8af0-430de1f1614mr22312315637.51.1798563672150; 
 Tue, 29 Dec 2026 09:01:12 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:01:09 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH 2/4] drm/virtio: stop the queues before deleting them on
 suspend
Date: Tue, 29 Dec 2026 22:30:47 +0530
Message-ID: <20261229170049.3268035-3-wahidzk0091@gmail.com>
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

virtgpu_freeze() waits for the queues to drain and then deletes them, but
nothing keeps the queues empty. A completion which arrives during the wait
schedules the dequeue work, which can schedule obj_free_work, and releasing
an object queues a command. A worker can then use a virtqueue which is
being reset or deleted.

Stop each queue under its lock once it has drained, so that no command is
added afterwards, and after the device reset wait for the workers before
deleting the virtqueues. Reopen the queues on resume once the device is
ready. Stop the cursor queue first: at this point only the control queue is
still fed by workers, so no command is lost if the suspend is abandoned
because a queue does not drain.

Two users touch a virtqueue without the lock. A kick is sent after the lock
is dropped, so send it inside an RCU read-side section and wait for a grace
period before deleting the virtqueues. A caller waiting for free space can
wake after the virtqueue is gone, so check for space under the lock.

Found by code review. Not reproduced.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   | 24 +++++--
 drivers/gpu/drm/virtio/virtgpu_drv.h   |  4 ++
 drivers/gpu/drm/virtio/virtgpu_plane.c |  4 +-
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 91 +++++++++++++++++++++++---
 4 files changed, 107 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index edd287e03e8..1b5ca5e3ce1 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -219,19 +219,32 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 
-	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
+	error = virtio_gpu_stop_queue(&vgdev->cursorq);
 	if (error) {
-		DRM_ERROR("ctrlq wait failed: %d\n", error);
+		DRM_ERROR("cursorq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
-	error = virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num_max);
+	error = virtio_gpu_stop_queue(&vgdev->ctrlq);
 	if (error) {
-		DRM_ERROR("cursorq wait failed: %d\n", error);
+		DRM_ERROR("ctrlq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
 	virtio_reset_device(vdev);
+
+	/* Kicks are sent without the queue lock, wait for any still running. */
+	synchronize_rcu();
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
@@ -240,6 +253,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	return 0;
 
 err_resume:
+	virtio_gpu_start_queue(&vgdev->cursorq);
 	virtgpu_hibernation_restore(vgdev);
 
 	drm_mode_config_helper_resume(dev);
@@ -267,6 +281,8 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	}
 
 	virtio_device_ready(vdev);
+	virtio_gpu_start_queue(&vgdev->ctrlq);
+	virtio_gpu_start_queue(&vgdev->cursorq);
 
 	virtgpu_hibernation_restore(vgdev);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index 7ff4ba6de92..0d8120c7205 100644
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
@@ -465,6 +467,8 @@ void virtio_gpu_dequeue_cursor_func(struct work_struct *work);
 void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
 int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem);
+int virtio_gpu_stop_queue(struct virtio_gpu_queue *vgvq);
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
index 219fa859204..dca1d9826be 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -402,7 +402,7 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
-	if (!vq)
+	if (!vq || vgdev->ctrlq.stopped)
 		return -ENODEV;
 
 	if (vq->num_free < elemcnt)
@@ -433,6 +433,50 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * Wait for the queue to drain and, with nothing left in flight, stop it so that
+ * it can be deleted. Workers can queue commands until then.
+ */
+int virtio_gpu_stop_queue(struct virtio_gpu_queue *vgvq)
+{
+	int ret;
+
+	for (;;) {
+		ret = virtio_gpu_wait_queue(vgvq, vgvq->vq->num_max);
+		if (ret)
+			return ret;
+
+		spin_lock(&vgvq->qlock);
+		if (vgvq->vq->num_free == vgvq->vq->num_max)
+			break;
+		spin_unlock(&vgvq->qlock);
+	}
+	vgvq->stopped = true;
+	spin_unlock(&vgvq->qlock);
+
+	return 0;
+}
+
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq)
+{
+	spin_lock(&vgvq->qlock);
+	vgvq->stopped = false;
+	spin_unlock(&vgvq->qlock);
+}
+
+/* The virtqueue can be deleted and replaced while a caller sleeps. */
+static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
+				      unsigned int num_elem)
+{
+	bool ret;
+
+	spin_lock(&vgvq->qlock);
+	ret = vgvq->stopped || vgvq->vq->num_free >= num_elem;
+	spin_unlock(&vgvq->qlock);
+
+	return ret;
+}
+
 /*
  * A command which cannot be queued still has to give up its objects and
  * signal its fence, which would otherwise never happen.
@@ -466,10 +510,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtqueue *vq;
 	int ret, idx;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vgdev->ctrlq.vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
@@ -480,11 +524,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 again:
 	spin_lock(&vgdev->ctrlq.qlock);
 
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		drm_dev_exit(idx);
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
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
@@ -621,18 +674,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
+	struct virtqueue *vq;
 	bool notify;
 
-	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
+	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
+	vq = vgdev->ctrlq.vq;
+	if (!vq || vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return;
+	}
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
@@ -644,12 +705,12 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vgdev->cursorq.vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -660,11 +721,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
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
@@ -682,10 +751,12 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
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

