Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CF9606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjLke1UQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FD1810E81D;
	Tue, 29 Dec 2026 18:55:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5AF110E81D
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 18:55:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EBD2961290;
 Tue, 29 Dec 2026 18:55:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FCA11F000D9;
 Tue, 29 Dec 2026 18:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798570523;
 bh=yUDf5cV1yR4ctjVc1dU7Qt7aUAt8m9UxPdiduv/LWVU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CjLke1UQ52jG6Dz5JPhOma7ZfLaNnxEPMkyTtVvNh7WB/5be9CO5cy+zlKUJiV3RS
 DAOZgZnXb5hf3IC2KKrIVjXF+xHGpNtLOzKZUXjwUpbqucQbB64YPJWmY4FurJJ2C7
 lgNuaI+PU2h5rzq2N7cDb/CeA70QMBDnfYzGtFNxYK0QRO4pW/ipw+CdvkKaa0G/Yt
 U3ZmCMlwY81EWIYu2u9xbTmGmV7MzaQBxhfQak3Qht7aRPlW4tCqiXsXa6f0EYg8L3
 1nUoo4b6RGRpTas9MDrlkTsVV3rO0VQLItBKdETp6WOvAP46z413ivN+P/Wjl3LKU5
 NVd6btvMklKpQ==
Message-ID: <sashiko-outbox-291956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] drm/virtio: fail ioctls with -ENODEV after a
 failed resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229184237.3310076-5-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
 <20261229184237.3310076-5-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 18:55:23 +0000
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
- [Medium] drm/virtio: KMS ioctls succeed while dropping commands
  without ctrlq.vq
- [Medium] drm/virtio: virtgpu_gem_prime_export() succeeds after
  dropping UUID command
--

commit aa92ff0c6ccb053e4287f1212dd377730e274961
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: fail ioctls with -ENODEV after a failed resume

This commit adds !vgdev->ctrlq.vq checks returning -ENODEV across GEM,
PRIME import, and virtio-gpu ioctl handlers so userspace sees an error
when a failed resume leaves no virtqueues.

> Return -ENODEV from the ioctls which create resources, contexts or
> handles, submit commands or transfer data, so that userspace can tell
> that the device is gone. Userspace is frozen while suspend and resume
> replace the queues, so it only finds them missing after a failure.

[Severity: Medium]
Should KMS modesetting ioctls also return -ENODEV when vgdev->ctrlq.vq
is NULL?

Commits on pre-existing framebuffers via DRM_IOCTL_MODE_ATOMIC or
DRM_IOCTL_MODE_PAGE_FLIP still return 0 while
virtio_gpu_primary_plane_update() and virtio_gpu_cursor_plane_update()
silently drop transfer, scanout, flush, and cursor commands.

In addition, virtio_gpu_prepare_imported_obj() calls
virtio_gpu_object_attach(), which marks bo->attached =3D true even though
the attach command was dropped.

Rejecting active commits in virtio_gpu_plane_atomic_check() after the
!new_plane_state->fb early return would fail these ioctls with -ENODEV
while still allowing drm_atomic_helper_shutdown() during device removal.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/vir=
tio/virtgpu_prime.c
> index a47783b47dcc8..2ad06a0e95e4d 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_prime.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
> @@ -349,6 +349,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struc=
t drm_device *dev,
>  		}
>  	}
> =20
> +	if (!vgdev->ctrlq.vq)
> +		return ERR_PTR(-ENODEV);
> +
>  	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
>  		return drm_gem_prime_import(dev, buf);

[Severity: Medium]
Does virtgpu_gem_prime_export() in this same file also need a
!vgdev->ctrlq.vq check?

When DRM_IOCTL_PRIME_HANDLE_TO_FD exports a non-blob GEM object on a
device with has_resource_assign_uuid enabled, virtgpu_gem_prime_export()
calls virtio_gpu_resource_assign_uuid() ->
virtio_gpu_cmd_resource_assign_uuid().

virtio_gpu_cmd_resource_assign_uuid() catches the -ENODEV from
virtio_gpu_queue_ctrl_buffer(), sets bo->uuid_state =3D STATE_ERR, and
still returns 0, so the ioctl succeeds and hands userspace a dma-buf fd
whose later virtgpu_virtio_get_uuid() lookup fails with -ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229184237.3310=
076-1-wahidzk0091@gmail.com?part=3D4
