Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7313606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BswkbtfS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 125AF10E228;
	Tue, 29 Dec 2026 21:03:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D40810E228
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:02:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E456D404C1;
 Tue, 29 Dec 2026 21:02:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6201F000D9;
 Tue, 29 Dec 2026 21:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798578174;
 bh=COr1BUsJYawphiHHYjnAkNA5lVp6PXYBiFmeMq9Y+fc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BswkbtfS5Yg6R68L4ryoCjfkGUDE80xj4UxEX0nOo8rbDIdSyjJ47VSrJkbM8/H09
 MwePoD0utkSxTn+2JwsrrbfitCM7Q+4nMY77rJM0t4pj94kWKnYPfpBnM9cG2iEHVT
 +0ipUC8cmOoyVKYhIAZTQm8L0G0iD3+0J41YMnZ0OSSmM0XML+uQakxwZ61KxVuKFo
 2/LqrbtNcPgPQSPVtRGE4MBTwoQvY5ghmPka4KaUA0lj/glyb45+U4NyuqjIsGyzS6
 9oaydCv9wGUT71JG3UQ947kwDQPeuqAxa6YYLcs/+9fTR5v4HvkYT/P/CD8JkA/dy6
 zFqkYAv317tcg==
Message-ID: <sashiko-outbox-292090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/4] drm: release the suspended state when the device
 is unregistered
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261229205106.3376485-4-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
 <20261229205106.3376485-4-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 21:02:54 +0000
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
- [Medium] drm: unlocked suspend_state teardown in
  drm_modeset_unregister_all() races
--

commit 198a67117fc71c9d23b71245c5e2abbd1a1d94da
Author: Wahid Khan <wahidzk0091@gmail.com>

drm: release the suspended state when the device is unregistered

This commit drops dev->mode_config.suspend_state in
drm_modeset_unregister_all() so that a device removed while suspended or
failing to resume releases its saved atomic state and drm_device reference.

> diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode=
_config.c
> index 0d814424c6987..c7680061ffd70 100644
> --- a/drivers/gpu/drm/drm_mode_config.c
> +++ b/drivers/gpu/drm/drm_mode_config.c
> @@ -76,6 +76,15 @@ void drm_modeset_unregister_all(struct drm_device *dev)
>  	drm_encoder_unregister_all(dev);
>  	drm_crtc_unregister_all(dev);
>  	drm_plane_unregister_all(dev);
> +
> +	/*
> +	 * A device which goes away while suspended is not resumed, and the
> +	 * saved state holds a reference on it.
> +	 */
> +	if (dev->mode_config.suspend_state) {
> +		drm_atomic_commit_put(dev->mode_config.suspend_state);
> +		dev->mode_config.suspend_state =3D NULL;
> +	}
>  }

[Severity: Medium]
Can this race with drm_mode_config_helper_resume() and double-put
dev->mode_config.suspend_state?

drm_mode_config_helper_resume() passes dev->mode_config.suspend_state to
drm_atomic_helper_resume(), which calls drm_atomic_commit_put() before
drm_mode_config_helper_resume() clears the pointer to NULL.  Not all
drivers serialize device unregistration against the suspend/resume helpers.

For example, in amdgpu with vga_switcheroo and virtual display enabled,
amdgpu_switcheroo_set_state() invokes drm_mode_config_helper_resume()
under vgasr_mutex without holding device_lock, while amdgpu_pci_remove()
holds device_lock and calls drm_dev_unplug() before
amdgpu_device_fini_sw() unregisters the switcheroo client:

CPU0                              CPU1
amdgpu_switcheroo_set_state()     amdgpu_pci_remove()
  ...                               drm_dev_unplug()
  drm_mode_config_helper_resume()     drm_modeset_unregister_all()
    drm_atomic_helper_resume()
      ...
      drm_atomic_commit_put(s)
                                        if (suspend_state)
                                          drm_atomic_commit_put(s)
                                            <-- use-after-free
    suspend_state =3D NULL

If drm_modeset_unregister_all() reads the pointer before CPU0 clears it,
the second drm_atomic_commit_put() causes a use-after-free and kref
underflow, or frees the state while CPU0 is still committing it.  In the
opposite ordering, a concurrent drm_mode_config_helper_suspend() can store
a new suspend_state after unregister sees NULL, leaking the state and its
drm_device reference.

Clearing dev->mode_config.suspend_state before handing it to
drm_atomic_helper_resume() and serializing suspend_state updates against
unregistration would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229205106.3376=
485-1-wahidzk0091@gmail.com?part=3D3
