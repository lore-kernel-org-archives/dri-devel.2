Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD94606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ay2thApa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96CE910E73B;
	Tue, 29 Dec 2026 21:07:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAA0E10F8DB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:07:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 02F1D6014D;
 Tue, 29 Dec 2026 21:07:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102EF1F000D9;
 Tue, 29 Dec 2026 21:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798578440;
 bh=Kra2cgHDI9kCn7MvoJEhGXr1Ub0jhKYRxG6rcTqR2ZA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ay2thAparjKLW5w8gRKJFfLHpjj2bxQ963DNrfSCK6BvbGBN1S91wGjWwtXXR8sUm
 l38KTesXeQbQQbQOyLAiBJHXsGNKpXPxp+8GbN048I4kDfrgzzWCXMetKRu16P/QyT
 toW6BpkFmO7MdFLDVJzHmTqon2Spddah7n3EZUmBOO8MmJ4jv5a/mo8TUhWlmqZMAv
 s7eMRx086UZ/rGQh/mgLDoO9UwL3a6Vpre4qEj2RkLESV6yB2rONDc3LsIoSbZbxq1
 i4bIAf+X4hPy+dKoMqO6Mv0PLHC91KjEtZHPvV5Lh1OJ0JOumkXibo+eiX6E4rE0f8
 k+L5NRQ1e0HHw==
Message-ID: <sashiko-outbox-292092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/4] drm/virtio: don't use freed virtqueues after a
 failed resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229205106.3376485-2-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
 <20261229205106.3376485-2-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:07:16 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/virtio: drm_dev_exit() before virtio_gpu_drop_vbuf()
  races with deinit
--

commit 6b6a11d53d17a5a5b9e287735ff91fbfa675e317
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This commit clears ctrlq.vq and cursorq.vq when virtgpu_freeze() deletes
them, drops commands queued while the virtqueues are gone, and completes
their fences, object references, and response waiters with errors.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..5e260a24c7d51 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c

[ ... ]

> @@ -459,10 +494,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_g=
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

[Severity: Medium]
Can calling drm_dev_exit() before virtio_gpu_drop_vbuf() race with
virtio_gpu_deinit() and cause a use-after-free on vgdev->ctrlq.vq?

If another thread closes the GEM handle while CPU0 sleeps in wait_event(),
vbuf->objs holds the last reference on the object.  Once CPU0 calls
drm_dev_exit(), virtio_gpu_deinit() frees the virtqueues without clearing
vgdev->ctrlq.vq or vgdev->pending_commands and destroys
vgdev->obj_restore_lock:

CPU0 (ioctl on full ctrlq)        CPU1 (unbind / hot-unplug)
virtio_gpu_queue_ctrl_sgs()
  drm_dev_enter()
  wait_event(ack_queue, ...)
                                  virtio_gpu_remove()
                                    virtio_gpu_release_vqs()
                                      vgdev->vqs_released =3D true
                                      wake_up_all(ack_queue)
                                    drm_dev_unplug()
                                      synchronize_srcu()
  drm_dev_exit(idx)
                                    virtio_gpu_deinit()
                                      del_vqs()  /* ctrlq.vq freed */
                                      mutex_destroy(&obj_restore_lock)
  virtio_gpu_drop_vbuf()
    virtio_gpu_array_put_free()
      drm_gem_object_put()
        virtio_gpu_free_object()
          mutex_lock(&obj_restore_lock)  <-- destroyed mutex
          virtio_gpu_notify()
            virtqueue_kick_prepare(ctrlq.vq)  <-- use-after-free

When vgdev->pending_commands is non-zero (for example from an earlier
virtio_gpu_resource_create_ioctl(), which queues without notifying),
virtio_gpu_notify() sees the dangling ctrlq.vq and passes it to
virtqueue_kick_prepare() and virtqueue_notify().

Calling virtio_gpu_drop_vbuf() before drm_dev_exit(idx) would keep
virtio_gpu_deinit() from tearing down the virtqueues and obj_restore_lock
until the drop finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229205106.3376=
485-1-wahidzk0091@gmail.com?part=3D1
