Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651A3606A685
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXb2Obne
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C98C010E603;
	Tue, 29 Dec 2026 21:53:44 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 815E410E387
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:53:35 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso11920659eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798581215; x=1799186015; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cyu3sV4XPX5SLHnEi5t5KJOGgcYhhByMAGgZfSFtSgk=;
 b=RXb2ObnepL11Ki7IJ2Le2cnBcZOxDqkGZ0Wu21jbjVYoZluba8/QDl0GOManYnp3cd
 QkNMaWbtiydtfYBZdgGIJoiACSGU+M8gFGhJF9cMoINSmUTrf5WuMrzDYV+dQ/pA9WDu
 oWc0D3u1ekt9Y7TMXi7nx7qeUlFutDN34nfAlBhjs3/8tAntO0A5nyRwYx9WB5F+X0Tb
 7queyID0z3V1qpSBV5oeNw/KAjOlCA64yQ2yKZQQ003wXOypyAl09ahk0qpsySIDmU10
 5VHrxsx7NXyAa4F/eUyODRmZ+YaFpzpd8P1gmgOyPpZQdA7zKBh8oVPpnnQwa2TrGr28
 +4Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798581215; x=1799186015;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Cyu3sV4XPX5SLHnEi5t5KJOGgcYhhByMAGgZfSFtSgk=;
 b=WjVSklo19tPG3kPjQtsQAQd0OH56c6ZwgXG1AyHk7kJXwOkP5sNyAq5h8bHz4y1Z3M
 6YZhpfVEObKgJikBUM9pwgvVBiH7lDIGtTGtqdBVucQN9vJ7bt/VN/MAXwFtOZUA1/Yn
 6u2o6+UoER95yINpZOG2Y+Y3CphtpfzA1BHtEoH7nY1vqcj2d61LUxFcJj/Et1gqtZbb
 SDGx0cq6Duc3bHn4nhbfWTGjUXJ+XZDsT1G2TdeoEtcGXBg88HhwyYcSXcjSL13hYPUM
 17plJQgRwROAb1ijDww4PWbE0sSsIVll5bgsWWrTCZad+xmv181q123gBopLUvtE7bD9
 mZEg==
X-Forwarded-Encrypted: i=1;
 AL+hErHFR6J6wQ7Sb/z62XJdFefHOsYPzQX+XFQ6g0dCEi2CgH2A5PcaMRVRxFdF8UWmCR7OoJVX9c00zxQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHp4Pj3Vyc1pH1SvyTj7sM8ub2rE28fjdrxqMtOJmjeIvm1elu
 i48RUU9ZSJoPRQZJzUeq4AVC4X/XDxe12ZU/4POiNMo27Ts9YKAgVPd5
X-Gm-Gg: AZFdTZfXl2s/0bXxDnHvqUmM7WkZaJypw54wG851X6r7eochjPPwW5wH/AAF85MIH7d
 jt/D9udkjleAFm51YglpzW0ciLGggARrMT3L1IuE4Rrb4SulbTtVr2BWfBHzEM6E+pVhBB9dow0
 i6pmmTtY21FPHtKbXZ76f94/rTmdBRjV/Y2IC++mHTe9mNkdn+2fF+ZMdLhsBizrnB/nGDM6Odv
 IloJwar8rOeYda9/jO18is7DqvDknFmfVD76kfovGrWBCUO/IE6h07LETJCs5MrjZ+2O4hsGUgf
 jfxm75w5Uzt+kiO5yhWCM03M7/hWBc5TwM2l61CCXfTSNkQ6Wc37kVrjELhBU62DMUsTm8hBWOj
 A9Ly/deHsXDZCEa8q2XXerRQe1M+/e47+2TLQr7QTJWp3HcjCoMScYcIAgaIY3/BRfP01qxbVw9
 LqYjmgXpLcZ6nR1ptSZWoZht1mRY41felA359HzhMlQZW5AGA/VNHRs8IeB2PrmW9OARb4PAq2U
 SKnXGXXHDY2rLrSHcnGlXw+h45TrQGZbDNlOeMwOWZBWO+Kdr3W9M4+VbpI04DfMSBaaU7vU891
 DFUPAie8gsYIJ0HErPFcIPPhNhHTgubUj+Pe9tDx/RhYog26HuIg4mAK2qpBqyT0xPcKKjSA7GK
 fye0reWhxNiKY3OtRHvTVZmGqEkDBxa1C4w==
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id
 5a478bee46e88-38b278cb80amr36206568eec.19.1798581214510; 
 Tue, 29 Dec 2026 13:53:34 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:53:34 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org, olvaffe@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
 Wahid Khan <wahidzk0091@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v8 1/4] drm/virtio: don't use freed virtqueues after a failed
 resume
Date: Wed, 30 Dec 2026 03:23:16 +0530
Message-ID: <20261229215320.3412961-2-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229215320.3412961-1-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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
dropped as they are once the device is unplugged, a second suspend
returns early, and deinit leaves the virtqueues alone. The guest and the
host no longer agree about what exists once commands have been dropped,
so do not let a later resume bring the device back.
virtio_gpu_resource_create_ioctl() queues without notifying, so the
notify functions check the pointer too.

No reply will arrive for a dropped command, so end what would wait for
one: signal its fence with -ENODEV, fail a pending blob mapping or UUID
request, do not cache a capset which can never become valid, and give the
pages of a transfer back to the CPU. Do not let the panic handler queue
into the missing virtqueues either.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them.

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or on a
further suspend and resume, and mmap() of a blob created afterwards fails
instead of sleeping forever. Suspend without the fault still works, on
virtio-gpu and virtio-gpu-gl.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   |  16 ++++
 drivers/gpu/drm/virtio/virtgpu_drv.h   |   2 +
 drivers/gpu/drm/virtio/virtgpu_kms.c   |   7 +-
 drivers/gpu/drm/virtio/virtgpu_plane.c |   4 +
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 128 ++++++++++++++++++-------
 5 files changed, 122 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..edd287e03e8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -199,6 +199,12 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/* A failed resume left nothing to suspend and no virtqueues. */
+	if (!vgdev->ctrlq.vq) {
+		vgdev->vqs_lost = true;
+		return 0;
+	}
+
 	error = drm_mode_config_helper_suspend(dev);
 	if (error) {
 		DRM_ERROR("suspend error: %d\n", error);
@@ -226,6 +232,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 	vdev->config->del_vqs(vdev);
 
 	return 0;
@@ -244,6 +253,13 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/*
+	 * Commands dropped since the failed resume leave the guest and the
+	 * host disagreeing about what exists, so do not bring the device back.
+	 */
+	if (vgdev->vqs_lost)
+		return -ENODEV;
+
 	error = virtio_gpu_find_vqs(vgdev);
 	if (error) {
 		DRM_ERROR("failed to find virt queues\n");
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index f3bbbe4468b..7ff4ba6de92 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -266,6 +266,8 @@ struct virtio_gpu_device {
 	struct virtio_gpu_queue ctrlq;
 	struct virtio_gpu_queue cursorq;
 	bool vqs_released;
+	/* A resume failed and left no virtqueues, for good. */
+	bool vqs_lost;
 	struct kmem_cache *vbufs;
 
 	atomic_t pending_commands;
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
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 20aa3d108ec..ca6f9202fd4 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -551,6 +551,10 @@ static void virtio_panic_flush(struct drm_plane *plane)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct drm_rect rect;
 
+	/* No virtqueues after a failed resume, queuing would only leak. */
+	if (!vgdev->ctrlq.vq)
+		return;
+
 	rect.x1 = 0;
 	rect.y1 = 0;
 	rect.x2 = plane->state->fb->width;
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e..f6bbfa53e1f 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -237,6 +237,32 @@ static void reclaim_vbufs(struct virtqueue *vq, struct list_head *reclaim_list)
 		DRM_DEBUG("Huh? zero vbufs reclaimed");
 }
 
+static void virtio_gpu_vbuf_sync_for_cpu(struct virtio_gpu_device *vgdev,
+					 struct virtio_gpu_vbuffer *vbuf)
+{
+	struct virtio_gpu_object *bo;
+
+	if (!vbuf->sync_for_cpu)
+		return;
+
+	bo = gem_to_virtio_gpu_obj(vbuf->objs->objs[0]);
+	/*
+	 * A dropped command can get here after unbind has freed vgdev->vdev.
+	 * The drm_device keeps a reference on the same parent device.
+	 */
+	dma_sync_sgtable_for_cpu(vgdev->ddev->dev, bo->base.sgt,
+				 DMA_FROM_DEVICE);
+	/*
+	 * Release, so a transfer the other way that skips its wait on the
+	 * strength of this cannot go on to read the backing pages before the
+	 * sync above is visible. Nothing orders the two otherwise: where the
+	 * mapping bounces on a coherent device the sync is a plain copy, and
+	 * dma_direct_sync_sg_for_cpu() emits its barrier only for the
+	 * non-coherent case.
+	 */
+	smp_store_release(&bo->from_host_pending, false);
+}
+
 void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 {
 	struct virtio_gpu_device *vgdev =
@@ -263,25 +289,8 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work)
 	 * virtio_gpu_fence_event_process() also signals every earlier fence in
 	 * the same context, so any entry there may signal this entry's fence.
 	 */
-	list_for_each_entry(entry, &reclaim_list, list) {
-		if (entry->sync_for_cpu) {
-			struct virtio_gpu_object *bo =
-				gem_to_virtio_gpu_obj(entry->objs->objs[0]);
-
-			dma_sync_sgtable_for_cpu(vgdev->vdev->dev.parent,
-						 bo->base.sgt, DMA_FROM_DEVICE);
-			/*
-			 * Release, so a transfer the other way that skips its
-			 * wait on the strength of this cannot go on to read
-			 * the backing pages before the sync above is visible.
-			 * Nothing orders the two otherwise: where the mapping
-			 * bounces on a coherent device the sync is a plain
-			 * copy, and dma_direct_sync_sg_for_cpu() emits its
-			 * barrier only for the non-coherent case.
-			 */
-			smp_store_release(&bo->from_host_pending, false);
-		}
-	}
+	list_for_each_entry(entry, &reclaim_list, list)
+		virtio_gpu_vbuf_sync_for_cpu(vgdev, entry);
 
 	list_for_each_entry(entry, &reclaim_list, list) {
 		resp = (struct virtio_gpu_ctrl_hdr *)entry->resp_buf;
@@ -397,6 +406,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
+	if (!vq)
+		return -ENODEV;
+
 	if (vq->num_free < elemcnt)
 		return -ENOMEM;
 
@@ -425,6 +437,31 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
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
+	virtio_gpu_vbuf_sync_for_cpu(vgdev, vbuf);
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
@@ -436,10 +473,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
 
@@ -459,9 +494,7 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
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
@@ -580,7 +613,7 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	atomic_set(&vgdev->pending_commands, 0);
@@ -594,7 +627,7 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
 
-	if (!atomic_read(&vgdev->pending_commands))
+	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
@@ -620,7 +653,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -1064,6 +1097,7 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_device *vgdev,
 	struct virtio_gpu_drv_cap_cache *cache_ent;
 	struct virtio_gpu_drv_cap_cache *search_ent;
 	void *resp_buf;
+	int ret;
 
 	*cache_p = NULL;
 
@@ -1073,6 +1107,10 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_device *vgdev,
 	if (version > vgdev->capsets[idx].max_version)
 		return -EINVAL;
 
+	/* The entry for a dropped command would never become valid. */
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	cache_ent = kzalloc_obj(*cache_ent);
 	if (!cache_ent)
 		return -ENOMEM;
@@ -1125,9 +1163,19 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_device *vgdev,
 	cmd_p->capset_id = cpu_to_le32(vgdev->capsets[idx].id);
 	cmd_p->capset_version = cpu_to_le32(version);
 	*cache_p = cache_ent;
-	virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	ret = virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	if (ret) {
+		/*
+		 * No reply will make the entry valid. It may already have been
+		 * looked up, so keep it, but under an id which no capset has.
+		 */
+		spin_lock(&vgdev->display_info_lock);
+		cache_ent->id = 0;
+		spin_unlock(&vgdev->display_info_lock);
+		*cache_p = NULL;
+	}
 
-	return 0;
+	return ret;
 }
 
 int virtio_gpu_cmd_get_edids(struct virtio_gpu_device *vgdev)
@@ -1455,7 +1503,13 @@ virtio_gpu_cmd_resource_assign_uuid(struct virtio_gpu_device *vgdev,
 	cmd_p->resource_id = cpu_to_le32(bo->hw_res_handle);
 
 	vbuf->objs = objs;
-	virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	if (virtio_gpu_queue_ctrl_buffer(vgdev, vbuf)) {
+		/* Dropped: no reply will end the wait on uuid_state. */
+		spin_lock(&vgdev->resource_export_lock);
+		bo->uuid_state = STATE_ERR;
+		spin_unlock(&vgdev->resource_export_lock);
+		wake_up_all(&vgdev->resp_wq);
+	}
 	return 0;
 }
 
@@ -1504,7 +1558,15 @@ int virtio_gpu_cmd_map(struct virtio_gpu_device *vgdev,
 	cmd_p->offset = cpu_to_le64(offset);
 	vbuf->objs = objs;
 
-	virtio_gpu_queue_ctrl_buffer(vgdev, vbuf);
+	if (virtio_gpu_queue_ctrl_buffer(vgdev, vbuf)) {
+		/* Dropped: no reply will end the wait on map_state. */
+		struct virtio_gpu_object_vram *vram = to_virtio_gpu_vram(bo);
+
+		spin_lock(&vgdev->host_visible_lock);
+		vram->map_state = STATE_ERR;
+		spin_unlock(&vgdev->host_visible_lock);
+		wake_up_all(&vgdev->resp_wq);
+	}
 	return 0;
 }
 
-- 
2.56.1

