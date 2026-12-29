Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC6B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5Wba/Mq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DFD610F315;
	Tue, 29 Dec 2026 18:53:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 789B810F315
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 18:53:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8037E6127A;
 Tue, 29 Dec 2026 18:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0431F000D9;
 Tue, 29 Dec 2026 18:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798570411;
 bh=pvsQUStTqqtBIpH8vS1glbr2cUEHvZ1uw4KXM7zuDTo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=P5Wba/Mqo1q3I0EYXj1XfBwzHCNx9VFGc70vG6jKpCl1v1tmk+VleoAJ6ERQAwyd0
 JUJq6495BdvcibChcfOuXTziq7dafgwqtN5L9wS1Oc1MI+D0tWydXe0wU6a7FilFLx
 S4f2oO6Wz4VGctFLyUdcynv1mrroG5x8ys52gw7m/QlB/NRQjzDx7hPUyebkhZM+iD
 HjsHkxJswOPAG6IdKnqfoEK6eIBTy3/0O3zg6LbrS6q/EiVd//Yzz/O3r44AC/oV7v
 eJC+BC1tsJrudvI6bt8aBs6YL7w2bV9rtg4P8fRuNrj30nqKHeuqFnjLN4ZLxmLp5K
 Wf8HsT9wivQZA==
Message-ID: <sashiko-outbox-291952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] drm/virtio: release the suspended state on unbind
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229184237.3310076-4-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
 <20261229184237.3310076-4-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 18:53:30 +0000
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
- [Low] drm/virtio: direct access to DRM-internal
  mode_config.suspend_state
--

commit b7856413cedc1290bbfb35d0bdd3db1f7775a13a
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit drops any leftover dev->mode_config.suspend_state in
virtio_gpu_remove() so a failed resume does not leave a lingering reference
on the drm_device.

> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virti=
o/virtgpu_drv.c
> index 09b0d1bf5ba83..969cfb0a7e500 100644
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
Should virtio_gpu_remove() reach into dev->mode_config.suspend_state direct=
ly
instead of handling this in DRM core?

dev->mode_config.suspend_state is internal to drm_mode_config_helper_suspen=
d()
and drm_mode_config_helper_resume(), and no other driver touches it directl=
y.
The same drm_device reference leak affects the other drivers using those
helpers if unbound while suspended or after a failed resume.

Releasing any remaining suspend_state in DRM core teardown, such as
drm_atomic_helper_shutdown() or drm_dev_unregister(), would preserve
encapsulation and fix all callers uniformly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229184237.3310=
076-1-wahidzk0091@gmail.com?part=3D3
