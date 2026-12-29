Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0731606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 23:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrlPsiUX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FAC910EC75;
	Tue, 29 Dec 2026 23:02:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAF0B10EC75
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 23:02:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6FBF84395C;
 Tue, 29 Dec 2026 23:02:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 232D61F000D9;
 Tue, 29 Dec 2026 23:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798585364;
 bh=wv5/SAQKtlPU61ihj5iRXd/omPlGfG4JykTx6rYfeiY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HrlPsiUXCOdeunjdVisoI1pDV5sePIqVp/CWnGqYbysmQexVqrqW3IGQNekbxDldx
 ronCcPwYsyn+5Z2v/u3qD11EoWVYg2WtUNNURB0hrKWrv7k4ZHFDVqYRdnezxBWxbV
 4dHcRZ7J4Tx5Pj7YXoCqbUtR0Ilj/zY2ADnbFEM3nR1EXHOIvMn6gW6MlHZ1UydGzh
 Shs+k1DNsVi90DkHMNHNdMgW/gF5Ko+w1TTRWgGNmPj+bj/3nKHsA+LtLIonJxlhc0
 noykjP2pqvN9Uah6LNRtNqZyGDm5IRv8nq0rkYbHIEljIjQMHMqacQjkBN8XQQ5XzF
 kVvF9vR5uEf7w==
Message-ID: <sashiko-outbox-292154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/4] drm/virtio: release the suspended state on unbind
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229225139.3461470-4-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
 <20261229225139.3461470-4-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 23:02:43 +0000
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
- [Low] drm/virtio: virtio_gpu_remove() accesses internal
  mode_config.suspend_state
--

commit 79b1914fb1f94ac1af0cf1ffc6a44490f73ee357
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit drops dev->mode_config.suspend_state in virtio_gpu_remove()
so that unbinding a suspended virtio-gpu device does not leak a reference
to the drm_device.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 196003a57a973..1eb8154be0bec 100644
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
Should virtio_gpu_remove() reach directly into dev->mode_config.suspend_sta=
te
instead of handling this in DRM core?

struct drm_mode_config::suspend_state is internal to drm_modeset_helper.c,
and no other driver accesses it directly.  Handling the cleanup only in
virtio_gpu_remove() leaves the same drm_device reference leak in other
unbindable DRM drivers that use drm_mode_config_helper_suspend().

Moving this teardown into drm_atomic_helper_shutdown() or a dedicated
drm_mode_config_helper_* helper would keep suspend_state private and cover
all drivers.

Also, when virtgpu_restore() fails in virtio_gpu_find_vqs(), the device
cannot resume afterward, so deferring cleanup to virtio_gpu_remove() keeps
suspend_state and its framebuffers and GEM objects pinned until unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229225139.3461=
470-1-wahidzk0091@gmail.com?part=3D3
