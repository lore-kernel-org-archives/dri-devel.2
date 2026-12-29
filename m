Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932D2606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPIUg37O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03E1610F897;
	Tue, 29 Dec 2026 19:55:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F85310F381
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 19:55:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EE5794403E;
 Tue, 29 Dec 2026 19:55:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A31521F000D9;
 Tue, 29 Dec 2026 19:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798574140;
 bh=AnulqMuDPC1rHDrxj/DNqmXo0bRXSrKbt4oLhE8E/iI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iPIUg37OSLrTo7p9dKTyul//U6UO/fiT8/kfzuKrXPpZgHrc8r/heivoGk1xPe6fv
 tB6s+hM901aff6Qczc2LXDuIKJCtmJHkFkGH32jEnyUkTKid0RzCIY+7d2LXidgxw9
 +dLufpq+kVI33qjkVat6FXB/H+kDZgc0f6UsObcv8HQBJUtLZilV26p4irmnkiGbS4
 KRDvLC6wC4NvbfWQcZ6GoAFqC2yD5FIPSUC05LhT9slHrhUob1iWjHbOgWDvh8KSYT
 KSduALNavh+c6Pan7GDe51QLSsCFSby/jlIiXPLKyBuvjwVse+kiARf9mqHYx2bYbX
 PIOTKEApp5rbg==
Message-ID: <sashiko-outbox-292036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] drm/virtio: fail ioctls with -ENODEV after a
 failed resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229194259.3341229-5-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
 <20261229194259.3341229-5-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:55:40 +0000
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
- [Medium] drm/virtio: missing ctrlq.vq check in
  virtio_gpu_crtc_atomic_check()
- [Low] drm/virtio: virtgpu_gem_dma_buf_funcs omits open check for
  missing ctrlq.vq
--

commit 278ba3023149309a19b756eef996da656a526171
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: fail ioctls with -ENODEV after a failed resume

This patch returns -ENODEV from virtio-gpu ioctls, plane updates, and
dma-buf export/import paths when vgdev->ctrlq.vq is NULL after a failed
resume.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virti=
o/virtgpu_gem.c
> index d2f0b8a3f172b..fd59389ae9647 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_gem.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_gem.c

[ ... ]

> @@ -106,6 +109,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object =
*obj,
>  	struct virtio_gpu_fpriv *vfpriv =3D file->driver_priv;
>  	struct virtio_gpu_object_array *objs;
> =20
> +	if (!vgdev->ctrlq.vq)
> +		return -ENODEV;
> +
>  	if (!vgdev->has_virgl_3d)
>  		goto out_notify;

[Severity: Low]
Should virtgpu_gem_dma_buf_funcs in drivers/gpu/drm/virtio/virtgpu_prime.c
also wire up .open =3D virtio_gpu_gem_object_open?

It currently only sets .free, so when has_resource_blob is set without
has_virgl_3d, opening an already-imported foreign dma-buf via
DRM_IOCTL_GEM_OPEN skips this check and returns a new handle to a dead
resource instead of -ENODEV.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/vir=
tio/virtgpu_plane.c
> index 60768f06f949a..7893f42dd377c 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_plane.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
> @@ -109,12 +109,17 @@ static int virtio_gpu_plane_atomic_check(struct drm=
_plane *plane,
>  										 plane);
>  	struct virtio_gpu_object *bo;
>  	bool is_cursor =3D plane->type =3D=3D DRM_PLANE_TYPE_CURSOR;
> +	struct virtio_gpu_device *vgdev =3D plane->dev->dev_private;
>  	struct drm_crtc_state *crtc_state;
>  	int ret;
> =20
>  	if (!new_plane_state->fb || WARN_ON(!new_plane_state->crtc))
>  		return 0;
> =20
> +	/* The update would be dropped. Disabling a plane still has to work. */
> +	if (!vgdev->ctrlq.vq)
> +		return -ENODEV;

[Severity: Medium]
Can a CRTC-only atomic modeset or enable commit still bypass this check
when no plane has a framebuffer attached?

Because virtio_gpu_crtc_atomic_check() in virtgpu_display.c always
returns 0, such a commit succeeds instead of failing with -ENODEV.
virtio_gpu_crtc_mode_set_nofb() then queues a SET_SCANOUT command that is
silently dropped and virtio_gpu_crtc_atomic_enable() turns vblank on.

Checking new_crtc_state->enable && !vgdev->ctrlq.vq in
virtio_gpu_crtc_atomic_check() would reject CRTC enable and modeset
commits while still allowing drm_atomic_helper_disable_all() on unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229194259.3341=
229-1-wahidzk0091@gmail.com?part=3D4
