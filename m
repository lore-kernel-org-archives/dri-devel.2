Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841C4606A68C
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9JeGrNa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B278610F3DB;
	Tue, 29 Dec 2026 08:26:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F39F10F3DB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:26:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6A9EB612AD;
 Tue, 29 Dec 2026 08:26:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA27C1F000DA;
 Tue, 29 Dec 2026 08:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798532767;
 bh=i37an3Ate77AEc9hNneLEDx4NnxZT2IX2lJENgcc+nk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m9JeGrNakpDLJEIFEDo48tloToVKTRK0XKSl1QOSkAStRjMkKdPtm/N0ETICB/17R
 IwBx1OZRo/d86FETiLlrOmhokR88bvpYlEmQFOgx5UzJ3Cgk1BsWby2eBXywKGk276
 fo/NsR2bTITQYA5tvL7VjwAJ5/mQ7mAFK3QH4PhIGD5I4APIqyI/a37VVaboNy/x20
 usJkZF+Uh9IcdV7jI1yCeYCDLK7LkdysE+yCBiNOmTSqwUt6pUZ7RqYeFeglnZCw0/
 n5Cj6HPL57bp0cT2dxq672PnSz9glSrs+/SyBOFgXUJ2fFK7eMIgALFwp15e25T9VX
 4V0/8twy+tYmw==
Message-ID: <sashiko-outbox-291273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/virtio: don't use freed virtqueues after a failed
 resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229080949.2868013-1-wahidzk0091@gmail.com>
References: <20261229080949.2868013-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 08:26:06 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/virtio: NULL deref in virtio_gpu_notify() and
  virtio_gpu_panic_notify()
- [High] drm/virtio: UAF from del_vqs() before nulling vq pointers and
  unlocked reads
- [High] drm/virtio: UAF from virtio_gpu_drop_vbuf() scheduling
  obj_free_work on unplug
- [High] drm/virtio: execbuffer leaks fence event and exports unemitted
  fence on !vq
- [High] drm/virtio: permanent wait_event() hang in vram_mmap and
  get_uuid on !vq
- [High] drm/virtio: unemitted fence wait hangs cursor commit worker
  when ctrlq.vq NULL
- [Medium] drm/virtio: guest/host state desync when dropping commands
  with NULL ctrlq.vq
- [Medium] drm/virtio: hibernation object restore skipped after failed
  hibernation resume
- [Medium] drm/virtio: skipped obj_free_work flush and early vq publish
  on restore
- [Medium] drm/virtio: virtio_gpu_cmd_get_capset() poisons cap_cache on
  NULL ctrlq
- [Medium] drm/virtio: leak of mode_config.suspend_state on unbind after
  failed resume
- [Medium] drm/virtio: missing DMA CPU sync and flag reset in
  virtio_gpu_drop_vbuf()
- [Low] drm/virtio: leak of vbuf and objs in
  virtio_gpu_panic_queue_ctrl_sgs()
--

commit c9b64bd94b52222f29b79b94c0c7fc72f6ccbc13
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This commit clears ctrlq.vq and cursorq.vq when virtgpu_freeze() deletes
the virtqueues, drops commands when those pointers are NULL, and skips
virtqueue teardown on a second suspend or deinit.  It also adds
virtio_gpu_drop_vbuf() to release objects attached to dropped commands.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 52c174f9bff7f..5b80a2c72e0cb 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
> @@ -199,6 +199,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>  	struct virtio_gpu_device *vgdev =3D dev->dev_private;
>  	int error;
> =20
> +	/* A failed resume left nothing to suspend and no virtqueues. */
> +	if (!vgdev->ctrlq.vq)
> +		return 0;
> +

[Severity: Medium]
Can a later suspend/resume recovery skip restoring hibernation objects?

During hibernation freeze, virtgpu_freeze() calls
virtio_gpu_object_unref_all() to drop host-side resources.  If
virtgpu_restore() then fails before virtgpu_hibernation_restore(),
virtio_gpu_pm_notifier() still clears vgdev->hibernated on
PM_POST_HIBERNATION.

When a subsequent S3 suspend/resume brings the device back via this early
return, virtgpu_hibernation_restore() sees vgdev->hibernated as false and
skips virtio_gpu_object_restore_all(), leaving pre-hibernation resources
missing on the host when drm_mode_config_helper_resume() restores displays.

[Severity: Medium]
Does skipping flush_work(&vgdev->obj_free_work) here let obj_free_work race
with virtgpu_restore() before virtio_device_ready()?

Commands dropped via virtio_gpu_drop_vbuf() schedule vgdev->obj_free_work
on the non-freezable system_wq.  On the next restore, virtio_gpu_find_vqs()
publishes ctrlq.vq before virtio_device_ready() clears vq->broken and sets
VIRTIO_CONFIG_S_DRIVER_OK:

CPU0 (virtgpu_restore)            CPU1 (obj_free_work)
virtio_gpu_find_vqs()
  vgdev->ctrlq.vq =3D vqs[0]
                                  virtio_gpu_free_object()
                                    virtio_gpu_cmd_unref_resource()
                                      virtio_gpu_queue_ctrl_sgs()
                                        virtqueue_add_sgs() <-- -EIO
virtio_device_ready()

With CONFIG_VIRTIO_HARDEN_NOTIFICATION, __vring_new_virtqueue() starts
with vq->broken =3D true, so virtqueue_add_sgs() fails with -EIO, triggering
WARN_ON(ret) while virtio_gpu_queue_ctrl_sgs() still returns 0 and leaks
both the vbuf and the object.  Without it, virtio_gpu_notify() can kick
the virtqueue before DRIVER_OK is set.

[ ... ]

> @@ -227,6 +231,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
> =20
>  	virtio_reset_device(vdev);
>  	vdev->config->del_vqs(vdev);
> +	/* Commands must fail until virtgpu_restore() finds new ones. */
> +	vgdev->ctrlq.vq =3D NULL;
> +	vgdev->cursorq.vq =3D NULL;
> =20
>  	return 0;

[Severity: High]
Can clearing vgdev->ctrlq.vq without resetting vgdev->pending_commands
cause a NULL pointer dereference in virtio_gpu_notify() and
virtio_gpu_panic_notify()?

Ioctls such as virtio_gpu_resource_create_ioctl() increment
vgdev->pending_commands without calling virtio_gpu_notify().  If those
buffers complete and displays are off so drm_mode_config_helper_suspend()
does not notify, virtgpu_freeze() clears vgdev->ctrlq.vq while
pending_commands is still non-zero.

After a failed resume, the next virtio_gpu_notify() (or
virtio_gpu_panic_notify() from virtio_gpu_panic_resource_flush()) sees a
non-zero pending_commands and passes NULL to virtqueue_kick_prepare().
virtio_gpu_notify() also re-reads vgdev->ctrlq.vq outside ctrlq.qlock
before calling virtqueue_notify().

[Severity: High]
Can freeing the virtqueues in del_vqs() before clearing ctrlq.vq and
cursorq.vq cause a slab use-after-free?

virtgpu_freeze() flushes obj_free_work before ctrlq.dequeue_work and
virtio_gpu_wait_queue(), so responses draining during freeze can
re-schedule obj_free_work on system_wq.  virtio_gpu_queue_ctrl_sgs()
snapshots vgdev->ctrlq.vq outside ctrlq.qlock and never re-checks it under
the lock:

CPU0 (virtgpu_freeze)             CPU1 (obj_free_work)
                                  virtio_gpu_queue_ctrl_sgs()
                                    vq =3D vgdev->ctrlq.vq
vdev->config->del_vqs(vdev)
                                    spin_lock(&ctrlq.qlock)
                                    virtqueue_add_sgs(vq, ...)
                                      <-- use-after-free
vgdev->ctrlq.vq =3D NULL

virtio_gpu_queue_cursor() has the same unlocked snapshot,
virtio_gpu_panic_queue_ctrl_sgs() can observe a dangling ctrlq.vq between
del_vqs() and the NULL store, and virtio_gpu_find_vqs() publishes the new
pointers without qlock or release ordering.  Clearing the pointers under
qlock and flushing obj_free_work before del_vqs() would close this window.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virti=
o/virtgpu_kms.c
> index 1d4d3bf46a202..368b45779d0af 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
> @@ -352,8 +352,11 @@ void virtio_gpu_deinit(struct drm_device *dev)
>  	flush_work(&vgdev->cursorq.dequeue_work);
>  	flush_work(&vgdev->config_changed_work);
>  	virtio_reset_device(vgdev->vdev);
> -	virtio_gpu_reclaim_vbufs(vgdev);
> -	vgdev->vdev->config->del_vqs(vgdev->vdev);
> +	/* There are no virtqueues left after a failed resume. */
> +	if (vgdev->ctrlq.vq) {
> +		virtio_gpu_reclaim_vbufs(vgdev);
> +		vgdev->vdev->config->del_vqs(vgdev->vdev);
> +	}
>  	mutex_destroy(&vgdev->obj_restore_lock);
>  }

[Severity: Medium]
Does unbinding after a failed resume leak dev->mode_config.suspend_state?

virtgpu_freeze() saves the duplicated atomic state in
dev->mode_config.suspend_state via drm_mode_config_helper_suspend().  When
resume fails, drm_mode_config_helper_resume() never runs, and neither
virtio_gpu_deinit() nor drm_mode_config_cleanup() releases suspend_state.

The leaked atomic commit keeps references on active framebuffers and
connectors, triggering WARN_ON splats in drm_mode_config_cleanup() during
teardown.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..9975c917909c5 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
> @@ -397,6 +397,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct vir=
tio_gpu_device *vgdev,
>  	if (vgdev->has_indirect)
>  		elemcnt =3D 1;
> =20
> +	if (!vq)
> +		return -ENODEV;
> +
>  	if (vq->num_free < elemcnt)
>  		return -ENOMEM;

[Severity: Low]
Does returning -ENODEV here leak vbuf and vbuf->objs?

virtio_gpu_panic_update_dumb_bo() allocates objs, takes a GEM object
reference, and allocates vbuf from vgdev->vbufs before calling into this
function, and virtio_panic_flush() does not clean them up on error
(virtio_gpu_panic_cmd_resource_flush() also ignores the return value).
When exercised via CONFIG_DRM_PANIC_DEBUG debugfs after a failed resume,
the leaked vbuf and GEM reference trigger teardown warnings on unbind.
Checking !vgdev->ctrlq.vq before allocating would avoid the leak without
freeing in panic context.

[ ... ]

> @@ -425,6 +428,19 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *v=
gvq, unsigned int num_elem)
>  	return 0;
>  }
> =20
> +/* A command which cannot be queued still has to give up its objects. */
> +static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
> +				 struct virtio_gpu_vbuffer *vbuf,
> +				 struct virtio_gpu_fence *fence)
> +{
> +	if (vbuf->objs) {
> +		if (fence)
> +			virtio_gpu_array_unlock_resv(vbuf->objs);
> +		virtio_gpu_array_put_free_delayed(vgdev, vbuf->objs);
> +	}
> +	free_vbuf(vgdev, vbuf);
> +}

[Severity: High]
Can scheduling vgdev->obj_free_work from virtio_gpu_drop_vbuf() on the
post-unplug path cause a use-after-free of vgdev?

virtio_gpu_deinit() flushes obj_free_work and destroys obj_restore_lock
during virtio_gpu_remove(), while open fds keep dev->ref alive.  When the
last 3D client closes its fd, virtio_gpu_gem_object_close() calls
virtio_gpu_cmd_context_detach_resource() right before drm_minor_release()
tears down the device:

CPU0 (drm_release)                CPU1 (obj_free_work)
drm_close_helper()
  virtio_gpu_gem_object_close()
    virtio_gpu_queue_ctrl_sgs()
      !drm_dev_enter()
      virtio_gpu_drop_vbuf()
        schedule_work(&obj_free_work)
drm_minor_release()
  drm_dev_put()
    virtio_gpu_release()
      virtio_gpu_free_vbufs()
    drm_managed_release()
      kfree(vgdev)
                                  virtio_gpu_array_put_free_work()
                                    spin_lock(&vgdev->obj_free_lock)
                                      <-- use-after-free

virtio_gpu_release() does not flush obj_free_work, so the worker accesses
freed vgdev, destroyed obj_restore_lock, and destroyed vgdev->vbufs.

[Severity: Medium]
Should virtio_gpu_drop_vbuf() sync the sgtable back for the CPU and clear
bo->from_host_pending when vbuf->sync_for_cpu is set?

virtio_gpu_cmd_transfer_from_host_3d() calls dma_sync_sgtable_for_device()
and sets vbuf->sync_for_cpu and bo->from_host_pending before queuing.
Dropping the vbuf bypasses virtio_gpu_dequeue_ctrl_func(), leaving the
sgtable owned by the device while userspace accesses the shmem pages and
leaving bo->from_host_pending stuck true after a later resume, which
forces unnecessary dma_resv_wait_timeout() waits in
virtio_gpu_transfer_to_host_ioctl().

> @@ -436,10 +452,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_g=
pu_device *vgdev,
>  	struct virtqueue *vq =3D vgdev->ctrlq.vq;
>  	int ret, idx;
> =20
> -	if (!drm_dev_enter(vgdev->ddev, &idx)) {
> -		if (fence && vbuf->objs)
> -			virtio_gpu_array_unlock_resv(vbuf->objs);
> -		free_vbuf(vgdev, vbuf);
> +	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
> +		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
>  		return -ENODEV;
>  	}

[Severity: High]
Does dropping commands on !vq cause virtio_gpu_execbuffer_ioctl() to export
an unemitted fence and leak struct virtio_gpu_fence_event?

virtio_gpu_cmd_submit() and virtio_gpu_submit() discard the -ENODEV return
value, so ret stays 0 in virtio_gpu_execbuffer_ioctl() even though
virtio_gpu_fence_emit() never ran.  It then exports a fence with
seqno =3D=3D 0, which hits WARN_ON_ONCE(f->seqno =3D=3D 0) in
virtio_gpu_fence_signaled() and can never signal.

Because ret is 0, the cleanup path also skips drm_event_cancel_free() for
ring-polled fence events.  drm_events_release() only unlinks
pending_event_list on fd close without freeing, permanently leaking each
virtio_gpu_fence_event and depleting file->event_space.

[Severity: High]
Can dropping MAP_BLOB or RESOURCE_ASSIGN_UUID on !vq cause a permanent
uninterruptible hang in virtio_gpu_vram_mmap() and
virtgpu_virtio_get_uuid()?

virtio_gpu_cmd_map() ignores -ENODEV from virtio_gpu_queue_ctrl_buffer()
and returns 0 with vram->map_state left at STATE_INITIALIZING.  When
userspace mmaps the blob, virtio_gpu_vram_mmap() blocks forever in
uninterruptible wait_event(vgdev->resp_wq,
vram->map_state !=3D STATE_INITIALIZING) while holding mm->mmap_lock, even
after a later resume restores the virtqueues.

virtio_gpu_cmd_resource_assign_uuid() similarly ignores -ENODEV and leaves
bo->uuid_state at STATE_INITIALIZING, causing virtgpu_virtio_get_uuid() to
hang permanently in wait_event().

[Severity: High]
Can virtio_gpu_cursor_plane_update() deadlock an atomic commit worker on an
unemitted fence when ctrlq.vq is NULL?

virtio_gpu_cmd_transfer_to_host_2d() ignores -ENODEV when !vq skips
virtio_gpu_fence_emit(), and virtio_gpu_cursor_plane_update() then calls
dma_fence_wait(&vgplane_st->fence->f, true) with no timeout.  For
nonblocking atomic commits, drm_atomic_helper_commit() runs this on a
system_dfl_wq kworker that cannot receive userspace signals, permanently
wedging the commit worker and blocking later commits and unbind.

virtio_gpu_resource_flush() likewise ignores -ENODEV and calls
dma_fence_wait_timeout() on the unemitted fence, hitting
WARN_ON_ONCE(f->seqno =3D=3D 0) and stalling 50 ms per update.

[Severity: Medium]
Does dropping commands silently while expecting a later resume to recover
desynchronize guest and host state?

Most virtio_gpu_cmd_* callers ignore -ENODEV and commit guest state
changes anyway.  For example, virtio_gpu_driver_postclose() returns ctx_id
to ctx_id_ida even though CTX_DESTROY was dropped, allowing context ID
collisions after recovery, while virtio_gpu_cmd_create_resource() still
marks bo->created =3D true and virtio_gpu_cmd_unref_resource() frees the
guest BO and hw_res_handle without unreffing it on the host.

Note also that virtio_device_restore_priv() sets VIRTIO_CONFIG_S_FAILED on
a failed restore, which virtio_device_freeze() and
virtio_device_restore_priv() preserve across a second suspend/resume.

[Severity: Medium]
Can virtio_gpu_cmd_get_capset() permanently poison vgdev->cap_cache when
ctrlq.vq is NULL?

virtio_gpu_cmd_get_capset() links a new cache_ent with is_valid =3D=3D 0 on=
to
vgdev->cap_cache before queuing the command, then ignores -ENODEV when !vq
drops it.  Even after a subsequent resume restores the virtqueues, every
later DRM_IOCTL_VIRTGPU_GET_CAPS for that capset matches the invalid entry,
stalls 5 seconds in wait_event_timeout(), and fails with -EBUSY until
unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229080949.2868=
013-1-wahidzk0091@gmail.com?part=3D1
