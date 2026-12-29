Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9A5606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bckQXHAE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4ABB010E0AB;
	Tue, 29 Dec 2026 09:02:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEB2310E0AB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:02:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1DB24605D9;
 Tue, 29 Dec 2026 09:02:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900A31F000D9;
 Tue, 29 Dec 2026 09:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798534931;
 bh=X++zcUsucR8DRsUliwIoiMI9DDijxE8E4k/a+yiSrBc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bckQXHAEa5WQ7dkvRFuuMloPjUo/fQeL/2ihc4gA/6ioemKtQwoEWkzLOEL56rkoB
 7312+c1gDHofHO8bz0ewcANs3jrSz0NrobxsPf92dsjGSrKjUAhlU0tPvmVQmNXl8Z
 5dRM07cscbhuuogqwp2/nI77jXzvbfBFzfRzZh5dvba5yFfZvNXNgdkyrn+Z1SWt8t
 92VVQhc40QR/qCP6TOqnA8Hx4H2uEUbCEcHCRbd6iMOf0aztKsLBzUQc0zI88BNfds
 G0aN5zKDu04Tl+8dwI6b+36+fzNA1rOdanZWAJLhFCsjlqhIm15nUDEoxnYJa02Vqw
 ITOvrc+gyx1IA==
Message-ID: <sashiko-outbox-291303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/virtio: don't use freed virtqueues after a
 failed resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229084509.2891465-1-wahidzk0091@gmail.com>
References: <20261229080949.2868013-1-wahidzk0091@gmail.com>
 <20261229084509.2891465-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:02:11 +0000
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

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/virtio: virtio_gpu_drop_vbuf() before drm_dev_exit()
  deadlocks unplug
- [High] drm/virtio: permanent D-state hang in
  virtio_gpu_detach_object_fenced()
- [High] drm/virtio: execbuffer leaks fence event and exports unemitted
  fence
- [High] drm/virtio: unemitted fence wait hangs
  virtio_gpu_cursor_plane_update()
- [High] drm/virtio: permanent D-state hang in virtio_gpu_vram_mmap() on
  NULL vq
- [High] drm/virtio: permanent D-state hang in virtgpu_virtio_get_uuid()
  on NULL vq
- [Medium] drm/virtio: hibernation objects not restored on later S3
  recovery
- [Medium] drm/virtio: NULL deref in virtio_gpu_notify() racing
  virtgpu_freeze()
- [Medium] drm/virtio: leak of mode_config.suspend_state on unbind after
  failed resume
- [Medium] drm/virtio: guest/host state desync after dropping commands
  on NULL vq
- [Medium] drm/virtio: virtio_gpu_cmd_get_capset() poisons cap_cache on
  NULL vq
- [Medium] drm/virtio: virtio_gpu_cmd_get_capset() poisons cap_cache on
  NULL ctrlq
- [Medium] drm/virtio: missing DMA CPU sync and flag reset in
  virtio_gpu_drop_vbuf()
- [Low] drm/virtio: leak of vbuf and objs in
  virtio_gpu_panic_queue_ctrl_sgs()
--

commit 1c7ffbef776042da21b8aa386d7978a1e522575d
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This commit clears ctrlq.vq and cursorq.vq when virtgpu_freeze() deletes the
virtqueues and checks for NULL virtqueue pointers in the command queuing,
notification, freeze, and deinit paths.  It also adds virtio_gpu_drop_vbuf()
to release objects carried by dropped commands.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 52c174f9bff7f..5a1d7dcde76a5 100644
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
>  	error =3D drm_mode_config_helper_suspend(dev);
>  	if (error) {
>  		DRM_ERROR("suspend error: %d\n", error);

[Severity: Medium]
Can a later S3 suspend/resume after a failed hibernation resume skip restor=
ing
host objects?

On PM_HIBERNATION_PREPARE, virtio_gpu_pm_notifier() sets vgdev->hibernated =
=3D
true, and virtgpu_freeze() calls virtio_gpu_object_unref_all() to unref
objects on the host.  If hibernation resume fails before
virtgpu_hibernation_restore() runs, PM_POST_HIBERNATION still clears
vgdev->hibernated =3D false.  When a later S3 suspend/resume recovers the d=
evice
via this early return, virtgpu_hibernation_restore() sees vgdev->hibernated=
 =3D=3D
false and skips virtio_gpu_object_restore_all(), leaving active scanout
framebuffers and other non-virgl resources missing on the host.

[Severity: Medium]
Does allowing a later suspend/resume to recover after commands were dropped=
 on
a NULL ctrlq.vq leave guest and host protocol state out of sync?

Because dev->unplugged remains false while ctrlq.vq is NULL, userspace ioct=
ls
continue mutating guest state even though commands are dropped with -ENODEV:
virtio_gpu_cmd_unref_resource() calls virtio_gpu_cleanup_object() and recyc=
les
hw_res_handle and host_visible_mm nodes while the host still holds them,
virtio_gpu_driver_postclose() recycles ctx_id after CTX_DESTROY is dropped,
and resource/context creation helpers still set bo->created and
vfpriv->context_created for ghost objects.  In addition,
virtio_device_restore_priv() sets VIRTIO_CONFIG_S_FAILED on the failed resu=
me
and preserves it across the subsequent suspend/resume cycle.

[ ... ]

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
> =20

[Severity: Medium]
Does unbinding after a failed resume leak dev->mode_config.suspend_state?

virtgpu_freeze() saves the duplicated drm_atomic_commit (holding references=
 to
every connector and active pre-suspend framebuffer) in
dev->mode_config.suspend_state via drm_mode_config_helper_suspend().  When
resume fails, drm_mode_config_helper_resume() never runs, and neither
virtio_gpu_remove(), virtio_gpu_deinit(), nor drm_mode_config_cleanup()
releases suspend_state.  Allowing unbind to proceed past virtio_gpu_deinit()
then hits WARN_ON(!list_empty(&dev->mode_config.connector_list)) and
WARN_ON(!list_empty(&dev->mode_config.fb_list)) in drm_mode_config_cleanup(=
).

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..1f43358f4a635 100644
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
> =20

[Severity: Low]
Does returning -ENODEV here leak vbuf and vbuf->objs?

virtio_gpu_panic_update_dumb_bo() -> virtio_gpu_panic_cmd_transfer_to_host_=
2d()
allocates objs (taking a GEM reference) and vbuf from vgdev->vbufs, expecti=
ng
the panic queue path to own them, and virtio_gpu_panic_cmd_resource_flush()
also allocates vbuf and ignores the return value.  On a live kernel with
CONFIG_DRM_PANIC_DEBUG, triggering a panic screen through debugfs while
ctrlq.vq is NULL leaks those allocations until unbind warns.  Checking
!vgdev->ctrlq.vq before allocating in virtio_panic_flush() avoids the leak.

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
> +		virtio_gpu_array_put_free(vbuf->objs);
> +	}
> +	free_vbuf(vgdev, vbuf);
> +}
> +

[Severity: Medium]
Should virtio_gpu_drop_vbuf() also sync the sgtable back for the CPU and cl=
ear
bo->from_host_pending when vbuf->sync_for_cpu is set?

Before queuing, virtio_gpu_cmd_transfer_from_host_3d() calls
dma_sync_sgtable_for_device(), sets vbuf->sync_for_cpu =3D true, and sets
bo->from_host_pending =3D true.  When the command is dropped instead of
completing through virtio_gpu_dequeue_ctrl_func(), bo->base.sgt stays synced
for the device while userspace accesses the pages (triggering
CONFIG_DMA_API_DEBUG warnings), and bo->from_host_pending stays true so lat=
er
virtio_gpu_transfer_to_host_ioctl() calls stall in dma_resv_wait_timeout().
Since the BO reservation is still held before virtio_gpu_array_unlock_resv(=
),
virtio_gpu_drop_vbuf() can call dma_sync_sgtable_for_cpu() and
smp_store_release(&bo->from_host_pending, false) there.

>  static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
>  				     struct virtio_gpu_vbuffer *vbuf,
>  				     struct virtio_gpu_fence *fence,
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
> =20

[Severity: High]
Can dropping a fenced detach command on a NULL vq permanently wedge
virtio_gpu_detach_object_fenced() in uninterruptible sleep?

When an imported dma-buf is closed while ctrlq.vq is NULL,
virtgpu_dma_buf_free_obj() locks dmabuf->resv and calls
virtio_gpu_detach_object_fenced() -> virtio_gpu_cmd_resource_detach_backing=
().
The -ENODEV return is discarded without emitting the fence, so
dma_fence_wait(&fence->f, false) hits WARN_ON_ONCE(f->seqno =3D=3D 0) in
virtio_gpu_fence_signaled() and sleeps forever in D-state while holding
dmabuf->resv, deadlocking other users of the dma-buf and blocking suspend.

[Severity: High]
Does dropping an execbuffer command on a NULL vq leak
struct virtio_gpu_fence_event and export an unemitted fence?

virtio_gpu_cmd_submit() discards the -ENODEV return value, so
virtio_gpu_execbuffer_ioctl() finishes with ret =3D=3D 0.  It then exports =
the
unemitted fence (seqno =3D=3D 0, triggering WARN_ON_ONCE and hanging waiter=
s) and
skips drm_event_cancel_free().  Because drm_events_release() on fd close on=
ly
unlinks pending events without freeing them, repeated execbuffer ioctls from
an unprivileged render-node client leak unbounded kernel slab memory.

[Severity: High]
Can dropping a cursor transfer command on a NULL vq permanently wedge a
system_dfl_wq atomic commit worker?

virtio_gpu_cursor_plane_update() calls virtio_gpu_cmd_transfer_to_host_2d()
(which discards -ENODEV) and then waits without a timeout in
dma_fence_wait(&vgplane_st->fence->f, true) on the unemitted fence.  For
nonblocking atomic commits running on a system_dfl_wq kworker, userspace
signals cannot interrupt the wait, permanently wedging the commit worker and
blocking subsequent commits, resume, and shutdown.  virtio_gpu_resource_flu=
sh()
similarly hits WARN_ON_ONCE(f->seqno =3D=3D 0) and stalls 50 ms per flush.

[Severity: High]
Can dropping VIRTIO_GPU_CMD_RESOURCE_MAP_BLOB on a NULL vq cause a permanent
D-state hang in virtio_gpu_vram_mmap()?

virtio_gpu_cmd_map() ignores -ENODEV and returns 0 while vram->map_state
remains STATE_INITIALIZING.  When userspace then calls mmap() on the blob,
virtio_gpu_vram_mmap() blocks forever in uninterruptible
wait_event(vgdev->resp_wq, vram->map_state !=3D STATE_INITIALIZING) while
holding mm->mmap_lock, preventing process freezing on a later suspend attem=
pt.

[Severity: High]
Can dropping VIRTIO_GPU_CMD_RESOURCE_ASSIGN_UUID on a NULL vq cause a
permanent D-state hang in virtgpu_virtio_get_uuid()?

virtio_gpu_cmd_resource_assign_uuid() discards -ENODEV and returns 0 while
bo->uuid_state remains STATE_INITIALIZING.  When a dma-buf consumer later
calls virtio_dma_buf_get_uuid() -> virtgpu_virtio_get_uuid(), it sleeps
forever in uninterruptible wait_event() because
virtio_gpu_cmd_resource_uuid_cb() will never run, even after a later resume.

[Severity: Medium]
Does dropping VIRTIO_GPU_CMD_GET_CAPSET on a NULL vq permanently poison
vgdev->cap_cache?

virtio_gpu_cmd_get_capset() links cache_ent with is_valid =3D=3D 0 onto
vgdev->cap_cache before calling virtio_gpu_queue_ctrl_buffer() and ignores
-ENODEV.  Because virtio_gpu_cmd_capset_cb() never runs, future
DRM_IOCTL_VIRTGPU_GET_CAPS calls for that capset find the invalid entry, sk=
ip
re-querying the host, sleep 5 seconds, and fail with -EBUSY even after a
subsequent resume restores the virtqueues.

[Severity: Medium]
Can an unprivileged render-node client querying an uncached capset while
ctrlq.vq is NULL permanently break DRM_IOCTL_VIRTGPU_GET_CAPS for all users
across recovery?

Because virtio_gpu_cmd_get_capset() leaves the unvalidated entry on the
device-global vgdev->cap_cache when -ENODEV is discarded, any compositor or
other client requesting that (cap_set_id, cap_set_ver) after a later
successful resume hits the poisoned entry in virtio_gpu_get_caps_ioctl() and
stalls for 5 seconds before failing with -EBUSY until the driver is unbound.

> @@ -459,9 +473,7 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gp=
u_device *vgdev,
>  		 * synchronize_srcu() wait in drm_dev_unplug().
>  		 */
>  		if (vgdev->vqs_released) {
> -			if (fence && vbuf->objs)
> -				virtio_gpu_array_unlock_resv(vbuf->objs);
> -			free_vbuf(vgdev, vbuf);
> +			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
>  			drm_dev_exit(idx);
>  			return -ENODEV;
>  		}

[Severity: High]
Can calling virtio_gpu_drop_vbuf() before drm_dev_exit(idx) deadlock
drm_dev_unplug() in synchronize_srcu()?

If a command waiting on a full ctrlq holds the last reference to an imported
dma-buf, virtio_gpu_drop_vbuf() synchronously invokes
virtgpu_dma_buf_free_obj() while still inside the drm_dev_enter() SRCU read
section:

CPU0                               CPU1
virtio_gpu_queue_ctrl_sgs()        virtio_gpu_remove()
  drm_dev_enter(..., &idx)
  wait_event(..., vqs_released)
                                     virtio_gpu_release_vqs()
                                       vgdev->vqs_released =3D true
                                       wake_up_all(...)
                                     drm_dev_unplug()
                                       dev->unplugged =3D true
                                       synchronize_srcu() <-- blocks
  if (vgdev->vqs_released)
    virtio_gpu_drop_vbuf()
      drm_gem_object_put()
        virtgpu_dma_buf_free_obj()
          virtio_gpu_detach_object_fenced()
            dma_fence_wait() <-- sleeps forever

Because the detach command is dropped once dev->unplugged is true,
dma_fence_wait() never returns, drm_dev_exit(idx) is never reached, and
drm_dev_unplug() deadlocks permanently while CPU0 holds dmabuf->resv.  In t=
he
window before dev->unplugged is set, the destructor can also re-enter
virtio_gpu_queue_ctrl_sgs() and queue new commands after vqs_released was s=
et.
Calling drm_dev_exit(idx) before virtio_gpu_drop_vbuf() avoids holding the
SRCU read lock across GEM teardown.

> @@ -580,7 +592,7 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device=
 *vgdev)
>  {
>  	bool notify;
> =20
> -	if (!atomic_read(&vgdev->pending_commands))
> +	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
>  		return;
> =20
>  	atomic_set(&vgdev->pending_commands, 0);
> @@ -594,7 +606,7 @@ void virtio_gpu_notify(struct virtio_gpu_device *vgde=
v)
>  {
>  	bool notify;
> =20
> -	if (!atomic_read(&vgdev->pending_commands))
> +	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
>  		return;
> =20
>  	spin_lock(&vgdev->ctrlq.qlock);

[Severity: Medium]
Can virtio_gpu_notify() dereference a NULL vgdev->ctrlq.vq when racing with
virtgpu_freeze()?

virtgpu_freeze() clears vgdev->ctrlq.vq =3D NULL without holding ctrlq.qloc=
k and
without flushing obj_free_work after virtio_gpu_wait_queue().  Completed ct=
rlq
responses during virtio_gpu_wait_queue() can schedule obj_free_work, which
runs virtio_gpu_notify() concurrently:

CPU0 (kworker: obj_free_work)      CPU1 (suspend)
                                   virtgpu_freeze()
                                     flush_work(&vgdev->obj_free_work)
                                     virtio_gpu_wait_queue()
virtio_gpu_free_object()
  virtio_gpu_notify()
    if (!vgdev->ctrlq.vq || ...)
                                     vgdev->ctrlq.vq =3D NULL
    spin_lock(&vgdev->ctrlq.qlock)
    virtqueue_kick_prepare(
      vgdev->ctrlq.vq) <-- NULL dereference

virtio_gpu_notify() re-reads vgdev->ctrlq.vq unchecked for both
virtqueue_kick_prepare() and virtqueue_notify(), and virtio_gpu_panic_notif=
y()
similarly re-reads vgdev->ctrlq.vq unchecked after the initial test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229084509.2891=
465-1-wahidzk0091@gmail.com?part=3D1
