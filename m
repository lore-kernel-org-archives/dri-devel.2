Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817AC606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 06:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8Z4LT6j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D87010E35F;
	Mon,  7 Dec 2026 06:53:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E5B310E212
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 06:53:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E8DFC431E2;
 Mon,  7 Dec 2026 06:53:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796626402;
 b=HX0SC4/3bFyuNC9AgFgttLlyE3b7AJ0pmn6pxgVs2DoKkCugKTLia/Y5X0SY9WLDnbDu
 3ipEWShNbLnqjS5IwzFZY9A4jhKEMt4HIW6gq8MLputrmGGG6kKfd4qJrvrX6dwT5ilpj
 r1W9hRBHo80YUjwQ21ey/UFzg4UjcwQ12raMGtpc1yiyjXzOUzgRm3IjLtKJ6/CHrgyA3
 evZC4Bilnt5lgPAEs1d+dgmNu7SN5woKBnh3uKlvMcaOy6klxIyH+kQnW68UATNEQ8l8Z
 cFO/lxd1uEDKAQvNXA9+sqGdM5qzWV/u64yu0Y31JiCsrlpgZWaLiRv7/Pt1CE+jCSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796626402;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
 X-Endpoint-Received:X-Original-From:Reply-To;
 bh=VQlmOrJN0GgOK4OO3SbOIfjipCayyDMmwlCCxOvyV0g=;
 b=eeFu/jjNHU6uI6dpdb2tb7iTSEMJZdRu/OLgnz2ClrSz83GrbDtnngX6QFDv6IIcrlB/
 1euzBrhqVxGAZdIbHbQ/paZiL8R5dMAuJSgOQZUbC3l8oJf3ynfxz4dVdjW9cbGInM3HV
 Ka6WOdEc5VYQuEpeJc6pMbp0Z7fwaFc1Ygl/65JY88gZ05loWHY9uxLQlNWSkzdjA6J4z
 LcLUdEbqlWcYvKxJF5pJq746EIdxCffLqD2D8+0tkiH/DZCFeBYx6DCt+zpEFQSOae3Kp
 PaEai3KV+uTY6Rs+i1U8Guy6e7MY055KGHivt/kQlH46eJ7lmL53vf4MPob0pzex73w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2645B1F00A11;
 Mon,  7 Dec 2026 06:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796626402;
 bh=VQlmOrJN0GgOK4OO3SbOIfjipCayyDMmwlCCxOvyV0g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
 b=Y8Z4LT6jlAaaM5DPpHQJwVizCYKzLP2PYKKNarbsLXddEWjPBrPolkbavyb0Z1/gv
 2gVEQJj2B/VKQauorXjGI5UQD7b930xvEhOdsOcLDKtIKBgzGhyCRfOL2E8tycNgFf
 mb28B4Bu0Pmq9GK7a0pEWQyhmz7+n4Q59oWL4/q3UEs7Pk1N6KynNSJJr6Uvfo4+g1
 F4sHv//3VFy03G6HktacKvQgAXnnucNXZ8riujq7wz2gLETHlZIpmjrn+8TT7tfbtT
 qNnqwRhros0EFZLQJi7LjZRA9EdrettbFjwATPhj7jMWifeE99YawEOOt23Ibmu7M7
 eoeEgLWjwunlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AC6DC50B44;
 Mon,  7 Dec 2026 06:53:21 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>, 
 Chia-I Wu <olvaffe@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
 virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 1/2] drm/virtio: fix teardown ordering of workqueues and
 device reset
Date: Mon, 07 Dec 2026 14:53:19 +0800
Message-ID: <20261207065318.514-2-luob87709@gmail.com>
In-Reply-To: <20261207065318.514-1-luob87709@gmail.com>
References: <20261207065318.514-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626398; l=7315;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=32zu5KTQ8rXI/eY+5TAS17pVis/shDj6gIB0uET9nyo=;
 b=Uthxqm0NihoisPHrHkSu3xymdJY0IKDW0VB6i5bO+MXNxT64nK36s7FvKZzGGfnEmLp+6Slzx
 G+jHs9aT628CrkG6008xtEefQT2h80BHh/P3XXbr5cQu6rLoyuO09XV
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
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
Reply-To: luob87709@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Luo <luob87709@gmail.com>

In virtio_gpu_deinit(), obj_free_work, ctrlq.dequeue_work,
cursorq.dequeue_work, and config_changed_work are flushed before
virtio_reset_device() disables device interrupts.  While the device is
still active, completion or config-change interrupts can re-queue these
work items after flush_work() returns, allowing
virtio_gpu_dequeue_ctrl_func() to access vgdev->ctrlq.vq after
del_vqs() has freed it:

  BUG: KASAN: slab-use-after-free in virtqueue_disable_cb+0x218/0x260
  Read of size 4 at addr ffff888006f4c648 by task kworker/3:1/54
  Workqueue: events virtio_gpu_dequeue_ctrl_func
  Call Trace:
   virtqueue_disable_cb+0x218/0x260
   virtio_gpu_dequeue_ctrl_func+0xc6/0xa80
   process_one_work+0x8cf/0x19c0

  Freed by task 66:
   kfree+0x308/0x530
   vp_del_vq.isra.0+0x4d/0x170
   vp_del_vqs+0x1a8/0x980
   virtio_gpu_deinit+0x108/0x150
   virtio_gpu_remove+0x145/0x190

In addition, virtio_gpu_deinit() flushes obj_free_work before
ctrlq.dequeue_work, even though virtio_gpu_dequeue_ctrl_func()
schedules obj_free_work via virtio_gpu_array_put_free_delayed().  As a
result, obj_free_work can still run after virtio_gpu_deinit() calls
mutex_destroy(&vgdev->obj_restore_lock) or after drm_dev_put() frees
vgdev:

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xce4/0x24d0
  Workqueue: events virtio_gpu_array_put_free_work
  Call Trace:
   virtio_gpu_free_object+0xbd/0x1d0
   virtio_gpu_array_put_free.part.0+0xd6/0x130
   virtio_gpu_array_put_free_work+0x106/0x1e0

Similarly, calling mutex_destroy(&vgdev->obj_restore_lock) in
virtio_gpu_deinit() destroys the mutex while open DRM file descriptors
can still hold GEM objects; closing the file descriptor later invokes
virtio_gpu_free_object(), which locks vgdev->obj_restore_lock and calls
virtio_gpu_notify().

Fix these teardown hazards by:
- Calling virtio_reset_device() before permanently stopping
  config_changed_work, ctrlq.dequeue_work, and cursorq.dequeue_work via
  disable_work_sync(), and flushing obj_free_work only after
  ctrlq.dequeue_work is stopped and before virtio_gpu_reclaim_vbufs()
  and del_vqs().  Apply the same cleanup sequence in virtio_gpu_init()'s
  err_reset_device error path.
- Ordering the flushes in virtgpu_freeze() so obj_free_work is flushed
  after ctrlq.dequeue_work, and cancelling/flushing the work items after
  virtio_reset_device() before del_vqs().
- Managing vgdev->obj_restore_lock with drmm_mutex_init() so it lives
  until final DRM device release, and guarding virtio_gpu_notify() with
  drm_dev_enter()/drm_dev_exit() while clearing pending_commands before
  del_vqs().

Found during a static audit of workqueue teardown paths and reproduced
on v7.4-rc4 in QEMU KVM with virtio-gpu-pci under concurrent
TRANSFER_TO_HOST_2D traffic and PCI driver unbind/bind with KASAN,
Lockdep, and DEBUG_OBJECTS enabled, and verified clean across headless,
KMS/fbdev, and late-fd-close-after-unbind regression runs.

Fixes: edde9fc58e26 ("drm/virtio: Add missing virtqueue reset")
Fixes: f0c6cef7e717 ("drm/virtio: add worker for object release")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c |    6 +++++-
 drivers/gpu/drm/virtio/virtgpu_kms.c |   20 ++++++++++++++------
 drivers/gpu/drm/virtio/virtgpu_vq.c  |    6 ++++++
 3 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f..2fc1e44 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -208,10 +208,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	if (vgdev->hibernated)
 		virtio_gpu_object_unref_all(vgdev);
 
-	flush_work(&vgdev->obj_free_work);
 	flush_work(&vgdev->ctrlq.dequeue_work);
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
+	flush_work(&vgdev->obj_free_work);
 
 	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
 	if (error) {
@@ -226,6 +226,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	}
 
 	virtio_reset_device(vdev);
+	cancel_work_sync(&vgdev->config_changed_work);
+	cancel_work_sync(&vgdev->ctrlq.dequeue_work);
+	cancel_work_sync(&vgdev->cursorq.dequeue_work);
+	flush_work(&vgdev->obj_free_work);
 	vdev->config->del_vqs(vdev);
 
 	return 0;
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf..9ea4ac5 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -201,7 +201,9 @@ int virtio_gpu_init(struct virtio_device *vdev, struct drm_device *dev)
 	INIT_LIST_HEAD(&vgdev->obj_free_list);
 	spin_lock_init(&vgdev->obj_free_lock);
 	INIT_LIST_HEAD(&vgdev->obj_restore_list);
-	mutex_init(&vgdev->obj_restore_lock);
+	ret = drmm_mutex_init(dev, &vgdev->obj_restore_lock);
+	if (ret)
+		goto err_vqs;
 
 #ifdef __LITTLE_ENDIAN
 	if (virtio_has_feature(vgdev->vdev, VIRTIO_GPU_F_VIRGL))
@@ -322,6 +324,12 @@ int virtio_gpu_init(struct virtio_device *vdev, struct drm_device *dev)
 
 err_reset_device:
 	virtio_reset_device(vgdev->vdev);
+	disable_work_sync(&vgdev->config_changed_work);
+	disable_work_sync(&vgdev->ctrlq.dequeue_work);
+	disable_work_sync(&vgdev->cursorq.dequeue_work);
+	flush_work(&vgdev->obj_free_work);
+	virtio_gpu_reclaim_vbufs(vgdev);
+	atomic_set(&vgdev->pending_commands, 0);
 	virtio_gpu_modeset_fini(vgdev);
 err_scanouts:
 	virtio_gpu_free_vbufs(vgdev);
@@ -347,14 +355,14 @@ void virtio_gpu_deinit(struct drm_device *dev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 
 	unregister_pm_notifier(&vgdev->pm_nb);
-	flush_work(&vgdev->obj_free_work);
-	flush_work(&vgdev->ctrlq.dequeue_work);
-	flush_work(&vgdev->cursorq.dequeue_work);
-	flush_work(&vgdev->config_changed_work);
 	virtio_reset_device(vgdev->vdev);
+	disable_work_sync(&vgdev->config_changed_work);
+	disable_work_sync(&vgdev->ctrlq.dequeue_work);
+	disable_work_sync(&vgdev->cursorq.dequeue_work);
+	flush_work(&vgdev->obj_free_work);
 	virtio_gpu_reclaim_vbufs(vgdev);
+	atomic_set(&vgdev->pending_commands, 0);
 	vgdev->vdev->config->del_vqs(vgdev->vdev);
-	mutex_destroy(&vgdev->obj_restore_lock);
 }
 
 void virtio_gpu_release(struct drm_device *dev)
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e..0a4b0d8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -593,10 +593,14 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
 	bool notify;
+	int idx;
 
 	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
+	if (!drm_dev_enter(vgdev->ddev, &idx))
+		return;
+
 	spin_lock(&vgdev->ctrlq.qlock);
 	atomic_set(&vgdev->pending_commands, 0);
 	notify = virtqueue_kick_prepare(vgdev->ctrlq.vq);
@@ -604,6 +608,8 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 
 	if (notify)
 		virtqueue_notify(vgdev->ctrlq.vq);
+
+	drm_dev_exit(idx);
 }
 
 static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
-- 
2.43.0


