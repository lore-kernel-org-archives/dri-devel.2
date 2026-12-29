Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4995606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqlE0YNi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C03310EA2A;
	Tue, 29 Dec 2026 22:10:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7046F10EA2A
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:09:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8B021605EB;
 Tue, 29 Dec 2026 22:09:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145E81F000DA;
 Tue, 29 Dec 2026 22:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798582197;
 bh=npLFcUbGgYcGVylLU+RdRFD8g9gYXrOwRNLqS+vWTRs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GqlE0YNi8jnVzj765VLB+csre2DlBZzryp8pZJEDixcXxWybQB6uKgFmM7F+VFc1N
 S2TbiS5ly2dDr28Zzgs0lfBiDZa5yM7ihTG7XRcKUUsSpr4sDRAMUsgZv5QCPpuGtF
 PJgFN44LMzcvfI0Dh6Yrp6sXCIsmTvMk4eOc+4sQ5mN8zroVCQdutfbp4xUyTXF9/i
 Lc1wkhBesRZLMauvf0bLQQRQgTld79EjHNnomKX4d8ZES5290KTKIBqIKB1ddZfcbP
 v1LMcafRAmIk4drQ7Yx+FoCjScDcz4mzVZEVmatM6VEnYGQFmKGPrdexkqm5Y7PjmV
 TX8hWgPIyEotA==
Message-ID: <sashiko-outbox-292122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/4] drm/virtio: fail ioctls with -ENODEV after a
 failed resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229215320.3412961-5-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
 <20261229215320.3412961-5-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 22:09:56 +0000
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
- [Medium] drm/virtio: missing ctrlq.vq check in virtio_gpu_vram_mmap()
- [Low] drm/virtio: plain ctrlq.vq checks race with virtgpu_freeze() and
  restore
--

commit 62365646ed6438061a56749e1e5c07e9eb1e6271
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: fail ioctls with -ENODEV after a failed resume

This commit adds checks for a missing ctrlq.vq across ioctls, GEM/PRIME
hooks, and atomic check callbacks so that userspace requests fail with
-ENODEV after a failed resume instead of silently dropping commands.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/v=
irtio/virtgpu_display.c
> index dfc3aed03b8e0..8f94ef92e376a 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_display.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_display.c

[ ... ]

> @@ -122,6 +123,15 @@ static void virtio_gpu_crtc_atomic_disable(struct dr=
m_crtc *crtc,
>  static int virtio_gpu_crtc_atomic_check(struct drm_crtc *crtc,
>  					struct drm_atomic_commit *state)
>  {
> +	struct virtio_gpu_device *vgdev =3D crtc->dev->dev_private;
> +	struct drm_crtc_state *crtc_state =3D
> +		drm_atomic_get_new_crtc_state(state, crtc);
> +
> +	/* The modeset would be dropped. Turning the CRTC off has to work. */
> +	if (!vgdev->ctrlq.vq && crtc_state->enable &&
> +	    drm_atomic_crtc_needs_modeset(crtc_state))
> +		return -ENODEV;
> +
>  	return 0;
>  }

[Severity: Low]
Can this unlocked read of vgdev->ctrlq.vq race with virtgpu_freeze() and
virtgpu_restore()?

Even with CONFIG_SUSPEND_FREEZER enabled, non-freezable system_wq work
such as drm_client_sysrq_restore_work_fn() -> drm_client_dev_restore()
can reach virtio_gpu_crtc_atomic_check() and
virtio_gpu_plane_atomic_check() concurrently with queue teardown and
recreation:

CPU0 (suspend)                    CPU1 (system_wq)
virtgpu_freeze()
  drm_mode_config_helper_suspend()
  virtio_gpu_stop_queue(&ctrlq)
    WRITE_ONCE(ctrlq.stopped, true)
                                  drm_client_sysrq_restore_work_fn()
                                    drm_client_dev_restore()
                                      ...
                                        virtio_gpu_crtc_atomic_check()
                                          !vgdev->ctrlq.vq  <-- data race
  vgdev->ctrlq.vq =3D NULL

The same plain store happens on restore in virtio_gpu_find_vqs() before
virtio_gpu_start_queue() clears ctrlq.stopped, and when
CONFIG_SUSPEND_FREEZER is disabled all twelve new ctrlq.vq checks are
exposed.  This causes a plain-access data race on vgdev->ctrlq.vq and
lets an atomic check accept a commit while ctrlq.stopped is already true
so its host commands are dropped.

Checking READ_ONCE(vgdev->ctrlq.stopped) instead would avoid both the
data race and the stopped-vs-vq window across these checks.

[ ... ]

> diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/vir=
tio/virtgpu_ioctl.c
> index 81e70a12b3569..11887c766b1d2 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c

[ ... ]

> @@ -561,6 +570,9 @@ static int virtio_gpu_resource_create_blob_ioctl(stru=
ct drm_device *dev,
>  	struct virtio_gpu_fpriv *vfpriv =3D file->driver_priv;
>  	struct drm_virtgpu_resource_create_blob *rc_blob =3D data;
> =20
> +	if (!vgdev->ctrlq.vq)
> +		return -ENODEV;
> +
>  	if (verify_blob(vgdev, vfpriv, &params, rc_blob,
>  			&guest_blob, &host3d_blob))
>  		return -EINVAL;

[Severity: Medium]
Should virtio_gpu_vram_mmap() also check for missing virtqueues and
return -ENODEV?

For a pre-suspend deferred-mapping VRAM blob, virtio_gpu_vram_mmap()
calls virtio_gpu_vram_map_deferred() -> virtio_gpu_vram_map(), which
inserts vram->vram_node into vgdev->host_visible_mm and queues
VIRTIO_GPU_CMD_RESOURCE_MAP_BLOB.  Because virtio_gpu_cmd_map() catches
the dropped-command error, sets STATE_ERR, and returns 0, vram->vram_node
remains allocated until object destruction and mmap() returns -EINVAL
instead of -ENODEV.

For a pre-suspend VRAM blob already in STATE_OK, virtio_gpu_vram_mmap()
calls io_remap_pfn_range() on the reset device's host-visible PCI BAR
and reports success to userspace instead of -ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229215320.3412=
961-1-wahidzk0091@gmail.com?part=3D4
