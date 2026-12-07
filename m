Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA9E606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkEewwpq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAD4710E9F5;
	Mon,  7 Dec 2026 11:37:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA1C810F28F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:37:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9593409A2;
 Mon,  7 Dec 2026 11:37:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4031F0093B;
 Mon,  7 Dec 2026 11:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796643472;
 bh=API8U9/yiAPjVA2ScqUZaCVYCX54v61VrH0VvB59BEo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PkEewwpq7HBiEDmLDeo9YkPJ656phhmDA5YUe1khonfzI+cOIbNtKeIDJd4w59Ho+
 g36Dw/v0rQOYcQU8JN1VeM1Pk48MZoq6fXTAq0KkApLyFbp9PYQ3ZkTGqMScLmLhvE
 25ky3SUmO6AhYUq0big4olrz9hZHK3H5LSBgITMTsC5E1G8EOAkvwF4u5JCYIDcDZ8
 cLGYm0tGS3udnwLRo5IhAqHWGUwE451YP/LY9OZFn5Z9SUCSAXfse5wRLq31+rTmzu
 6zT5HoKH1Pdg41/cseOAd0pGvuGkVN2PtrtraQP3iDmYmqmZYikZ0TccL4yakxM9vl
 572b2qkxkrydg==
Message-ID: <sashiko-outbox-253916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not
 only hibernation
To: "Thomas Huth" <thuth@redhat.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261207111654.524381-1-thuth@redhat.com>
References: <20261207111654.524381-1-thuth@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:37:51 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/virtio: S3 suspend permitted with virgl 3D and replays
  HOST3D_GUEST blobs
--

commit c44b36ae88aa13d904753376ea0dc716f0b3fb4d
Author: Thomas Huth <thuth@redhat.com>

drm/virtio: Restore objects after suspend-to-RAM, not only hibernation

This commit removes vgdev->hibernated so virtgpu_freeze() and
virtgpu_restore() always unreference and recreate objects on
obj_restore_list across device resets, including suspend-to-RAM.  It
reduces virtio_gpu_pm_notifier() to rejecting hibernation with virgl 3D.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virti=
o/virtgpu_kms.c
> index 1d4d3bf46a202..b113c7a0f524c 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
> @@ -145,19 +145,9 @@ static int virtio_gpu_pm_notifier(struct notifier_bl=
ock *nb, unsigned long mode,
>  						struct virtio_gpu_device,
>  						pm_nb);
> =20
> -	switch (mode) {
> -	case PM_HIBERNATION_PREPARE:
> -		if (vgdev->has_virgl_3d) {
> -			DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
> -			return notifier_from_errno(-EPERM);
> -		}
> -
> -		vgdev->hibernated =3D true;
> -		break;
> -
> -	case PM_POST_HIBERNATION:
> -		vgdev->hibernated =3D false;
> -		break;
> +	if (mode =3D=3D PM_HIBERNATION_PREPARE && vgdev->has_virgl_3d) {
> +		DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
> +		return notifier_from_errno(-EPERM);
>  	}
> =20
>  	return NOTIFY_DONE;

[Severity: High]
Should virtio_gpu_pm_notifier() also reject PM_SUSPEND_PREPARE when
vgdev->has_virgl_3d is set?

When S3 takes the virtgpu_freeze()/virtgpu_restore() reset path, the reset
wipes host-side virgl 3D contexts and 3D resources that are never
recreated.  With vgdev->hibernated removed, virtgpu_restore() now also runs
virtio_gpu_object_restore_all() during S3 on virgl devices.

Because verify_blob() leaves params->virgl false for
VIRTGPU_BLOB_MEM_HOST3D_GUEST blobs, virtio_gpu_object_create() puts them
on obj_restore_list.  On S3 resume, virtio_gpu_object_restore_all() replays
them against destroyed ctx_id and blob_id values, breaking 3D rendering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207111654.5243=
81-1-thuth@redhat.com?part=3D1
