Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C23606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9ibzIis
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E300C10F781;
	Tue, 29 Dec 2026 17:15:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AAA410F781
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:15:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 221794403F;
 Tue, 29 Dec 2026 17:15:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBD541F000DA;
 Tue, 29 Dec 2026 17:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798564533;
 bh=G03tIItQuZYMirp6qsF1ftE1Jw1vQP1nXynehG05tXg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=b9ibzIis9v2ATQ/U/1H4XVEFPhrHcDK4Byfhr6TVS3E/83qPHbUPuKdJtIXac4qNS
 oBQ3abAWp7mdOh3h8qIrWT0WqJNRxqsDdQUHU0Rnc3CqgzsNRRlxdE112moV2YPrry
 TSWt8FDWAIVTX2cNKTfC7lKhR3rEuhBzMS7yNFyAYC+qN19xaDafTh8OJw5HHflaHb
 bagaSm81frhx5J79NMvDA5aj1mJ/5FlWnU/njXFG7zHH8PEenRzYh/eC1Wxt1BwBF/
 8DrXrgYjDFs5olRErkw4OQXlqiqWUbU80VAjOt8klxXvHhkJq32e55HshltyLXz5sn
 StoEjeF3XdRhg==
Message-ID: <sashiko-outbox-291906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/virtio: fail ioctls with -ENODEV after a failed
 resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229170049.3268035-5-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
 <20261229170049.3268035-5-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:15:32 +0000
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
  virtio_gpu_gem_object_open()
- [Medium] drm/virtio: KMS ioctls report success after dropping commands
  without ctrlq.vq
--

commit a82f589de9121bf181b8da4295362e57458cd21c
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: fail ioctls with -ENODEV after a failed resume

This commit adds !vgdev->ctrlq.vq checks returning -ENODEV to virtio-gpu
resource creation, transfer, context init, prime import, and execbuffer
ioctls so userspace sees an error when a failed resume leaves no
virtqueues.

> Return -ENODEV from the ioctls which create resources or contexts, submit
> commands or transfer data, so that userspace can tell that the device is
> gone.

[Severity: Medium]
Should KMS modesetting ioctls also return -ENODEV when vgdev->ctrlq.vq is
NULL?

virtio_gpu_plane_atomic_check() and virtio_gpu_plane_prepare_fb() do not
check vgdev->ctrlq.vq, so active-framebuffer commits such as
DRM_IOCTL_MODE_ATOMIC still run virtio_gpu_primary_plane_update(),
dropping transfer, scanout, and flush commands while returning 0.

For imported buffers, virtio_gpu_prepare_imported_obj() also calls
virtio_gpu_object_attach(), marking bo->attached true even though the
attach command is dropped.

Checking !vgdev->ctrlq.vq for active framebuffers in
virtio_gpu_plane_atomic_check() would return -ENODEV while preserving
disabling commits from drm_atomic_helper_shutdown() during unbind.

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
> =20

[Severity: Medium]
Can self-exported dma-bufs bypass this check and still queue dropped
commands via virtio_gpu_gem_object_open()?

The self-import fast path right above returns obj before checking
vgdev->ctrlq.vq, and drm_gem_handle_create_tail() then calls
virtio_gpu_gem_object_open() (which is also reached by DRM_IOCTL_GEM_OPEN
and DRM_IOCTL_MODE_GETFB).

On a virgl 3D device without ctrlq.vq, virtio_gpu_gem_object_open() calls
virtio_gpu_create_context() when !vgdev->has_context_init and queues
context create and attach commands that are dropped, marking
vfpriv->context_created true for a nonexistent host context and returning 0.

Checking !vgdev->ctrlq.vq in virtio_gpu_gem_object_open() and returning
-ENODEV lets drm_gem_handle_create_tail() unwind cleanly for all three
ioctls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170049.3268=
035-1-wahidzk0091@gmail.com?part=3D4
