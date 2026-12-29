Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128CC606A68F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEgW9ZVa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E35C10E88F;
	Tue, 29 Dec 2026 19:59:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A42F310E88F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 19:59:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4783440794;
 Tue, 29 Dec 2026 19:59:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3921F000D9;
 Tue, 29 Dec 2026 19:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798574362;
 bh=4R6SpqiZEftd/5bsKt9qW9CGv5P4Pfh4duTnqq4wxac=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MEgW9ZVajFtNDfh59I3JnYs6d5cTwGchH1t1HhNTevISgz3YnGhAIV7F501D0q596
 9cRb/6dCPKfMavMsqTc2qg3YVVNMMgzgjmL9zxKFJ6ElGvest2aKmC83s6HTuSUwfz
 mt6+hEOUtc0r2QdNZBttQXsQ7jVbjpugavW/WVS1dEkBPuC8KXrk3YxdSR4t1naBnv
 kXdUiM6DF2QOFfaRWhKIko/F97mpa53g104cmM2slxs6+AFJGg+J09UY6oF97+abJB
 96IOdJfp8/t1yvc72r4t5PDYwruyPrKlTD0XbTEkua8t+OfdkFauXp3fG5udrB5VUf
 iVpIJcASsApfA==
Message-ID: <sashiko-outbox-292039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/4] drm/virtio: don't use freed virtqueues after a
 failed resume
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229194259.3341229-2-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
 <20261229194259.3341229-2-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 19:59:21 +0000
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
- [Medium] drm/virtio: virtio_gpu_cmd_get_capset() leaves invalid
  cap_cache entry
--

commit a62ad787988775b03ea67bf6ab3e353512230c6a
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: don't use freed virtqueues after a failed resume

This commit clears ctrlq.vq and cursorq.vq in virtgpu_freeze() and checks
them in the command queuing, notification, panic, and teardown paths so
commands are dropped cleanly instead of touching freed virtqueues after a
failed resume.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio=
/virtgpu_vq.c
> index d99fb9e326e81..9899b91db3af0 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_vq.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_vq.c

[ ... ]

> @@ -1073,6 +1106,10 @@ int virtio_gpu_cmd_get_capset(struct virtio_gpu_de=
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
Can virtio_gpu_cmd_get_capset() still leave an invalid entry in
vgdev->cap_cache?

CPU0                                    CPU1
virtio_gpu_cmd_get_capset()
  if (!vgdev->ctrlq.vq) // non-NULL
  list_add_tail(&cache_ent->head, ...)
                                        virtgpu_freeze()
                                          vgdev->ctrlq.vq =3D NULL
  virtio_gpu_queue_ctrl_buffer()
    -> -ENODEV (ignored)  <-- cache_ent stays invalid

Because virtio_gpu_cmd_get_capset() inserts cache_ent with is_valid =3D=3D 0
and ignores the -ENODEV return from virtio_gpu_queue_ctrl_buffer(), the
entry stays invalid even after a successful suspend and resume.

Every subsequent DRM_IOCTL_VIRTGPU_GET_CAPS for that capset ID and version
then hits the cached entry in virtio_gpu_get_caps_ioctl(), sleeps for 5
seconds in wait_event_timeout(), and fails with -EBUSY.

The same happens after device unplug, where drm_dev_unplug() drops the
command while vgdev->ctrlq.vq is still non-NULL.  Handling a non-zero
return from virtio_gpu_queue_ctrl_buffer() rather than relying only on the
early unlocked check would cover both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229194259.3341=
229-1-wahidzk0091@gmail.com?part=3D1
