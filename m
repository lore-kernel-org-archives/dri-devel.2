Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D87606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYUB5Ahn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 072A010F816;
	Tue, 29 Dec 2026 17:10:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D95410F77D
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:10:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B5A160245;
 Tue, 29 Dec 2026 17:10:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CAF1F000DA;
 Tue, 29 Dec 2026 17:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798564206;
 bh=cmq1qL8E1whiUtrm3sGB6hZVGcpyiJX3HIM7+n4Kp2k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lYUB5Ahn81ilgO84OChLUcl/gFXnQ9NXFE/OmDSeM8sh43giAnEKwMkb+TFQ039D4
 WcJsImN2xiE/xLzB+waEwFl5RU7aYSzvSAYDjMnw2t6iyVRHyRBxs72aV2nRr5RG0u
 g+kRAa7v9uhArAYMBcJ+UigIv/xxQPXU3LZZfH/Si7qSBzslfZPppyYw/f9vZ3AUlo
 DV4Xw9ddZAqcQAbPybxqikY+l2h9H2wiWt7qvjXcn/sIj027LS5htyUG26O5OZ/W9E
 Ze/CoG68r0c26tQB6v81VdxtEBkrOtmJYBOfgox6KjEUgRkI3m5H8ABAwqv9MtVUWF
 a+0/xKEo3uTZw==
Message-ID: <sashiko-outbox-291895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/virtio: release the suspended state on unbind
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229170049.3268035-4-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
 <20261229170049.3268035-4-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:10:05 +0000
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
- [Low] drm/virtio: direct access to helper-internal
  mode_config.suspend_state
--

commit 5e25345a906b4b66e5815a8896b9334a60c639f1
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit drops any leftover dev->mode_config.suspend_state in
virtio_gpu_remove() so that a failed resume does not leak a reference
on the drm_device during driver unbind.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 1b5ca5e3ce16e..b16020cd252fc 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
> @@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *=
vdev)
>  	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
>  		drm_atomic_helper_shutdown(dev);
> =20
> +	/*
> +	 * A failed resume leaves the state saved by suspend behind, which
> +	 * holds a reference on the device.
> +	 */
> +	if (dev->mode_config.suspend_state) {
> +		drm_atomic_commit_put(dev->mode_config.suspend_state);
> +		dev->mode_config.suspend_state =3D NULL;
> +	}

[Severity: Low]
Should DRM core release dev->mode_config.suspend_state instead of
open-coding it in virtio_gpu_remove()?

struct drm_mode_config documents suspend_state as helper-internal state
managed by drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume(), and no other driver touches it directly.

The same drm_device reference leak affects every other driver using
drm_mode_config_helper_suspend() when unbound after a failed resume.
Releasing a lingering suspend_state in drm_dev_unregister() or
drm_atomic_helper_shutdown() would fix all callers at once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170049.3268=
035-1-wahidzk0091@gmail.com?part=3D3
