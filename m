Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D39606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vwb7gsF4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A706A10E518;
	Tue, 29 Dec 2026 17:18:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F349210F614
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:18:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29CCB60132;
 Tue, 29 Dec 2026 17:18:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A85D71F000D9;
 Tue, 29 Dec 2026 17:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798564710;
 bh=r76GoFNbkljpkYUTktpogH2TbCUdKTQCr+OnnHVXQJQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Vwb7gsF4oj6hTqaiIk0RCmzwOcHMRw192IXfx0jKGuW+DkHSjgQiSvdgVY6UytmPF
 rB3RYaU/2qS6WkkPQJZP6mls6eehgmZQrz7weyxeHiWFZb6cPInECF9X/IFE0xJICn
 To5mAZipk5aqGmsSaKv9F328E+sWvwCIQkSma+x8WfcgKp6I888rSxeu2ttnxVd84w
 IIjuTM0nYDb3FDTo/WKgTIm9b4oDN9QpxD1j9ayd1ZMoW56bKueD8cn+HDHZ3jDYxU
 M1AWsdyb3olifhDUuKvx1WBLaiKqqvJn9j1aN+uvONRhzSKfmjJJLlvtnocR6MS9Ym
 kPHywjSOTV+NQ==
Message-ID: <sashiko-outbox-291908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/virtio: don't use freed virtqueues after a
 failed resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229170049.3268035-2-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
 <20261229170049.3268035-2-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:18:30 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/virtio: drm_dev_exit() before virtio_gpu_drop_vbuf() causes
  UAF
- [Medium] drm/virtio: invalid cap_cache entry left on dropped
  get_capset command
--

commit 44976da18506b74f06e561483123dcf5a2544e6c
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This commit clears ctrlq.vq and cursorq.vq in virtgpu_freeze() when the
virtqueues are deleted and drops commands when ctrlq.vq is NULL so a failed
resume does not leave later commands touching freed virtqueues.  It also
cleans up dropped commands by signaling their fences, releasing their
objects, and failing pending waits.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..219fa859204d2 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c

[ ... ]

> @@ -425,6 +433,31 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *v=
gvq, unsigned int num_elem)
>  	return 0;
>  }
> =20
> +/*
> + * A command which cannot be queued still has to give up its objects and
> + * signal its fence, which would otherwise never happen.
> + */
> +static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
> +				 struct virtio_gpu_vbuffer *vbuf,
> +				 struct virtio_gpu_fence *fence)
> +{
> +	virtio_gpu_vbuf_sync_for_cpu(vgdev, vbuf);
> +	if (fence) {
> +		dma_fence_set_error(&fence->f, -ENODEV);
> +		dma_fence_signal(&fence->f);
> +		if (fence->e) {
> +			drm_send_event(vgdev->ddev, &fence->e->base);
> +			fence->e =3D NULL;
> +		}
> +	}
> +	if (vbuf->objs) {
> +		if (fence)
> +			virtio_gpu_array_unlock_resv(vbuf->objs);
> +		virtio_gpu_array_put_free(vbuf->objs);
> +	}
> +	free_vbuf(vgdev, vbuf);
> +}
> +
>  static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
>  				     struct virtio_gpu_vbuffer *vbuf,
>  				     struct virtio_gpu_fence *fence,
> @@ -436,10 +469,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_g=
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
> @@ -459,10 +490,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_g=
pu_device *vgdev,
>  		 * synchronize_srcu() wait in drm_dev_unplug().
>  		 */
>  		if (vgdev->vqs_released) {
> -			if (fence && vbuf->objs)
> -				virtio_gpu_array_unlock_resv(vbuf->objs);
> -			free_vbuf(vgdev, vbuf);
>  			drm_dev_exit(idx);
> +			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
>  			return -ENODEV;
>  		}
>  		goto again;

[Severity: High]
Can calling virtio_gpu_drop_vbuf() outside drm_dev_enter()/drm_dev_exit()
cause a use-after-free on vgdev->vdev and lock a destroyed
vgdev->obj_restore_lock?

In virtio_gpu_probe(), drm_dev_alloc(&driver, vdev->dev.parent) pins the
parent PCI device rather than &vdev->dev.  Once drm_dev_exit(idx) releases
the SRCU read lock (or when drm_dev_enter() has already failed), device
removal can finish before virtio_gpu_drop_vbuf() runs:

CPU0                                 CPU1
virtio_gpu_queue_ctrl_sgs()
  drm_dev_enter()
  wait_event(... || vqs_released)
                                     virtio_pci_remove()
                                       virtio_gpu_remove()
                                         virtio_gpu_release_vqs()
                                         drm_dev_unplug() (waits SRCU)
  if (vgdev->vqs_released)
    drm_dev_exit(idx)
                                         virtio_gpu_deinit()
                                           mutex_destroy(&obj_restore_lock)
                                       pci_disable_device()
                                       put_device(&vp_dev->vdev.dev)
    virtio_gpu_drop_vbuf()
      virtio_gpu_vbuf_sync_for_cpu()
        vgdev->vdev->dev.parent      <-- use-after-free

For a queued transfer with sync_for_cpu set (such as
DRM_IOCTL_VIRTGPU_TRANSFER_FROM_HOST), virtio_gpu_vbuf_sync_for_cpu()
dereferences the freed vgdev->vdev and runs dma_sync_sgtable_for_cpu() on a
disabled PCI device.

In addition, if virtio_gpu_array_put_free(vbuf->objs) drops the last
reference on a GEM object whose handle was closed while queued,
virtio_gpu_remove_from_restore_list() acquires vgdev->obj_restore_lock after
virtio_gpu_deinit() has already destroyed it.

Using vgdev->ddev->dev instead of vgdev->vdev->dev.parent, running
virtio_gpu_vbuf_sync_for_cpu() before drm_dev_exit(idx), and moving
mutex_destroy(&vgdev->obj_restore_lock) to virtio_gpu_release() (or using
drmm_mutex_init()) would avoid both problems.

[ ... ]

> @@ -1073,6 +1102,10 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_de=
vice *vgdev,
>  	if (version > vgdev->capsets[idx].max_version)
>  		return -EINVAL;
> =20
> +	/* The entry for a dropped command would never become valid. */
> +	if (!vgdev->ctrlq.vq)
> +		return -ENODEV;
> +
>  	cache_ent =3D kzalloc_obj(*cache_ent);
>  	if (!cache_ent)
>  		return -ENOMEM;

[Severity: Medium]
Can virtio_gpu_cmd_get_capset() still leave a permanently invalid cache_ent
in vgdev->cap_cache when virtio_gpu_queue_ctrl_buffer() drops the command?

After this unlocked check, virtio_gpu_cmd_get_capset() performs three
GFP_KERNEL allocations, adds cache_ent with is_valid =3D=3D 0 to
vgdev->cap_cache, and ignores the return value of
virtio_gpu_queue_ctrl_buffer().  If virtgpu_freeze() clears vgdev->ctrlq.vq
in that window, or if the device is unplugged (where drm_dev_enter() fails
while ctrlq.vq remains non-NULL), virtio_gpu_queue_ctrl_buffer() drops the
command and returns -ENODEV while cache_ent stays in vgdev->cap_cache.

Every later DRM_IOCTL_VIRTGPU_GET_CAPS call for that capset then finds the
invalid entry in virtio_gpu_get_caps_ioctl(), sleeps uninterruptibly in
wait_event_timeout() for 5 seconds, and returns -EBUSY instead of -ENODEV,
remaining broken even after a subsequent successful resume.

Checking the return value of virtio_gpu_queue_ctrl_buffer() and removing
cache_ent on failure would prevent poisoning the cache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170049.3268=
035-1-wahidzk0091@gmail.com?part=3D1
