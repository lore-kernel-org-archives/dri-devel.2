Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC9B606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 07:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXNfS4i9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0268D10E325;
	Mon,  7 Dec 2026 07:16:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DD6310F009
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 07:16:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E21F543CE5;
 Mon,  7 Dec 2026 07:16:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ED271F0093B;
 Mon,  7 Dec 2026 07:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796627780;
 bh=dcTPKXSSUD/3N0EMwg32IdhhFQ0peYNDT2aYdhPf/Cc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AXNfS4i93GFoFRmIttGCuxBN3Wy7xnqeFopETt0kFCjzzI5wHsWHMC7NSerj0XPNy
 FKK/wFwDfB2C8zoEeelCLAqyeonRPQcTqLj/amtHAu3tNHdH+OnXff9XHzSfup/Tku
 z9UyD2lWfz1G2xhLbyErviW4qoHVNeIqdbp0ja3uu1rjkFnvDflZdRkbT+hnsK0guJ
 15FpeAYafA2xchJE5OaxMGUrelSmdMQmxUpY/s6mbCrioP65Gmt62rTxlaFyJuDMQ7
 aUmWafJ//+FrNa46ebkBL6CyVu0fcPNhKE8ygDqRAyxrBOsGpqa/ozfyBOwe/gVwH0
 iee54OgaottuQ==
Message-ID: <sashiko-outbox-253466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/virtio: fix teardown ordering of workqueues and
 device reset
To: "Bin Luo" <luob87709@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261207065318.514-2-luob87709@gmail.com>
References: <20261207065318.514-1-luob87709@gmail.com>
 <20261207065318.514-2-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:16:20 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/virtio: flush of obj_free_work after device reset in
  virtgpu_freeze()
- [Medium] drm/virtio: reset before stopping config_changed_work in
  virtio_gpu_deinit()
- [Low] drm/virtio: missing Fixes trailers for three additional fixed
  regressions
--

commit 7f5af5f1a585491324345f0bed27a6392a940432
Author: Bin Luo <luob87709@gmail.com>

> drm/virtio: fix teardown ordering of workqueues and device reset
>
> In virtio_gpu_deinit(), obj_free_work, ctrlq.dequeue_work,
> cursorq.dequeue_work, and config_changed_work are flushed before
> virtio_reset_device() disables device interrupts.  While the device is
> still active, completion or config-change interrupts can re-queue these
> work items after flush_work() returns, allowing
> virtio_gpu_dequeue_ctrl_func() to access vgdev->ctrlq.vq after
> del_vqs() has freed it:
>
>   BUG: KASAN: slab-use-after-free in virtqueue_disable_cb+0x218/0x260
>   Read of size 4 at addr ffff888006f4c648 by task kworker/3:1/54
>   Workqueue: events virtio_gpu_dequeue_ctrl_func
>   Call Trace:
>    virtqueue_disable_cb+0x218/0x260
>    virtio_gpu_dequeue_ctrl_func+0xc6/0xa80
>    process_one_work+0x8cf/0x19c0
>
>   Freed by task 66:
>    kfree+0x308/0x530
>    vp_del_vq.isra.0+0x4d/0x170
>    vp_del_vqs+0x1a8/0x980
>    virtio_gpu_deinit+0x108/0x150
>    virtio_gpu_remove+0x145/0x190
>
> In addition, virtio_gpu_deinit() flushes obj_free_work before
> ctrlq.dequeue_work, even though virtio_gpu_dequeue_ctrl_func()
> schedules obj_free_work via virtio_gpu_array_put_free_delayed().  As a
> result, obj_free_work can still run after virtio_gpu_deinit() calls
> mutex_destroy(&vgdev->obj_restore_lock) or after drm_dev_put() frees
> vgdev:
>
>   DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xce4/0x24d0
>   Workqueue: events virtio_gpu_array_put_free_work
>   Call Trace:
>    virtio_gpu_free_object+0xbd/0x1d0
>    virtio_gpu_array_put_free.part.0+0xd6/0x130
>    virtio_gpu_array_put_free_work+0x106/0x1e0
>
> Similarly, calling mutex_destroy(&vgdev->obj_restore_lock) in
> virtio_gpu_deinit() destroys the mutex while open DRM file descriptors
> can still hold GEM objects; closing the file descriptor later invokes
> virtio_gpu_free_object(), which locks vgdev->obj_restore_lock and calls
> virtio_gpu_notify().
>
> Fix these teardown hazards by:
> - Calling virtio_reset_device() before permanently stopping
>   config_changed_work, ctrlq.dequeue_work, and cursorq.dequeue_work via
>   disable_work_sync(), and flushing obj_free_work only after
>   ctrlq.dequeue_work is stopped and before virtio_gpu_reclaim_vbufs()
>   and del_vqs().  Apply the same cleanup sequence in virtio_gpu_init()'s
>   err_reset_device error path.
> - Ordering the flushes in virtgpu_freeze() so obj_free_work is flushed
>   after ctrlq.dequeue_work, and cancelling/flushing the work items after
>   virtio_reset_device() before del_vqs().
> - Managing vgdev->obj_restore_lock with drmm_mutex_init() so it lives
>   until final DRM device release, and guarding virtio_gpu_notify() with
>   drm_dev_enter()/drm_dev_exit() while clearing pending_commands before
>   del_vqs().
>
> Found during a static audit of workqueue teardown paths and reproduced
> on v7.4-rc4 in QEMU KVM with virtio-gpu-pci under concurrent
> TRANSFER_TO_HOST_2D traffic and PCI driver unbind/bind with KASAN,
> Lockdep, and DEBUG_OBJECTS enabled, and verified clean across headless,
> KMS/fbdev, and late-fd-close-after-unbind regression runs.
>
> Fixes: edde9fc58e26 ("drm/virtio: Add missing virtqueue reset")
> Fixes: f0c6cef7e717 ("drm/virtio: add worker for object release")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
This patch also fixes three later regressions beyond the two commits
cited.  Should it include:

  Fixes: 54a970048296 ("drm/virtio: Add support for saving and restoring vi=
rtio_gpu_objects")
  Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support sus=
pend and resume")
  Fixes: 377939b713ca ("drm/virtio: fail init on display-info timeout")

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 52c174f9bff7f..2fc1e44256ea4 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
> @@ -208,10 +208,10 @@ static int virtgpu_freeze(struct virtio_device *vde=
v)
>  	if (vgdev->hibernated)
>  		virtio_gpu_object_unref_all(vgdev);
> =20
> -	flush_work(&vgdev->obj_free_work);
>  	flush_work(&vgdev->ctrlq.dequeue_work);
>  	flush_work(&vgdev->cursorq.dequeue_work);
>  	flush_work(&vgdev->config_changed_work);
> +	flush_work(&vgdev->obj_free_work);
> =20
>  	error =3D virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max=
);
>  	if (error) {
> @@ -226,6 +226,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>  	}
> =20
>  	virtio_reset_device(vdev);
> +	cancel_work_sync(&vgdev->config_changed_work);
> +	cancel_work_sync(&vgdev->ctrlq.dequeue_work);
> +	cancel_work_sync(&vgdev->cursorq.dequeue_work);
> +	flush_work(&vgdev->obj_free_work);
>  	vdev->config->del_vqs(vdev);
> =20
>  	return 0;

[Severity: High]
Can flushing obj_free_work after virtio_reset_device() deadlock suspend
or leak vbufs and GEM objects?

In-flight ctrlq commands carrying vbuf->objs can complete while
virtgpu_freeze() waits in virtio_gpu_wait_queue().  Because
virtio_gpu_dequeue_ctrl_func() wakes ctrlq.ack_queue before scheduling
obj_free_work via virtio_gpu_array_put_free_delayed(), obj_free_work can
run here after the device is already reset:

CPU0 (suspend)                     CPU1 (kworker)
virtgpu_freeze()
  virtio_gpu_wait_queue(ctrlq)
                                   virtio_gpu_dequeue_ctrl_func()
                                     wake_up(&ctrlq.ack_queue)
  virtio_reset_device(vdev)
                                     virtio_gpu_array_put_free_delayed()
                                       schedule_work(&obj_free_work)
  cancel_work_sync(ctrlq)
  flush_work(&obj_free_work)
    virtgpu_dma_buf_free_obj()
      virtio_gpu_detach_object_fenced()
        dma_fence_wait(...)        <-- hangs forever

Unlike virtio_gpu_remove(), virtgpu_freeze() does not unplug the DRM
device or set vgdev->vqs_released, so drm_dev_enter() succeeds and
obj_free_work submits commands to the reset ctrlq.vq.  When freeing an
imported dma-buf, virtio_gpu_detach_object_fenced() waits uninterruptibly
without a timeout for a fence that can never signal; exhausting ctrlq.vq
slots similarly hangs in virtio_gpu_queue_ctrl_sgs().

Even for a single shmem or VRAM object, kicking ctrlq.vq after
virtio_reset_device() violates the virtio reset contract, and del_vqs()
then runs without virtio_gpu_reclaim_vbufs(), leaking the newly queued
vbuf and its GEM object (or hitting WARN_ON(ret) with
CONFIG_VIRTIO_HARDEN_NOTIFICATION enabled).  Flushing ctrlq.dequeue_work
and obj_free_work after virtio_gpu_wait_queue() and draining ctrlq again
before virtio_reset_device() would avoid running object teardown against
a reset device.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virti=
o/virtgpu_kms.c
> index 1d4d3bf46a202..9ea4ac52fe66a 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c

[ ... ]

> @@ -347,14 +355,14 @@ void virtio_gpu_deinit(struct drm_device *dev)
>  	struct virtio_gpu_device *vgdev =3D dev->dev_private;
> =20
>  	unregister_pm_notifier(&vgdev->pm_nb);
> -	flush_work(&vgdev->obj_free_work);
> -	flush_work(&vgdev->ctrlq.dequeue_work);
> -	flush_work(&vgdev->cursorq.dequeue_work);
> -	flush_work(&vgdev->config_changed_work);
>  	virtio_reset_device(vgdev->vdev);
> +	disable_work_sync(&vgdev->config_changed_work);
> +	disable_work_sync(&vgdev->ctrlq.dequeue_work);
> +	disable_work_sync(&vgdev->cursorq.dequeue_work);
> +	flush_work(&vgdev->obj_free_work);
>  	virtio_gpu_reclaim_vbufs(vgdev);
> +	atomic_set(&vgdev->pending_commands, 0);
>  	vgdev->vdev->config->del_vqs(vgdev->vdev);
> -	mutex_destroy(&vgdev->obj_restore_lock);
>  }

[Severity: Medium]
Can calling virtio_reset_device() before disable_work_sync() on
config_changed_work stall device removal for 5 seconds and access config
space after reset?

virtio_dev_remove() already calls virtio_config_core_disable() before
drv->remove(), so config-change interrupts cannot re-queue
config_changed_work during virtio_gpu_deinit().  If
virtio_gpu_config_changed_work_func() was already running and waiting on
resp_wq for a display-info reply, resetting the device first aborts the
reply and forces disable_work_sync() to wait out the full 5 * HZ
timeout.

It also lets the running work item read events_read or write
events_clear in virtio config space after the device has been reset.
Stopping config_changed_work before virtio_reset_device() avoids both
the stall and the post-reset register accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065318.514-=
1-luob87709@gmail.com?part=3D1
