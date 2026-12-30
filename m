Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14496606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 00:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv0klRDG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78C6F10E937;
	Wed, 30 Dec 2026 00:53:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDB4710E937
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 00:53:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EB4B360101;
 Wed, 30 Dec 2026 00:53:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70B7B1F000D9;
 Wed, 30 Dec 2026 00:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798592005;
 bh=gO+TYYtp4L0mcrgCGysygSTRbkFJ5pUeJuCeE0qOfIw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Wv0klRDGzqDMOmuK2K6P4sbrBDFOe11s0tvfOD8frD7Bl9CeyTBes6Z56HdRawCgk
 Ei2NAIx/9et6PikRld6MYD21yUzaTn7Rb+GqIu/UVJOn5reQ4vLK5n+ceI0MERUzZ3
 Cr0BWbcIGesNWGVog09rcmVqWUKN0/rmn3cnHrHz3A/gmmqfg4jSCi/KUNbWPh3O/Y
 Nl8d+AzXve9twh0VickGOfqRtyycpE+wo90zL0aEYYzWwgptXUYqW3BFnkJ8YEMfdQ
 UnNVMI4vgth5K1hYFIMKrfZe+Kv3xQ+o4d63HfZXOjT823fgGSNRH606GxA1owpfTI
 2+7Sq8BykygVQ==
Message-ID: <sashiko-outbox-292213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/4] drm/virtio: release the suspended state on unbind
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230004141.3556022-4-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
 <20261230004141.3556022-4-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 00:53:25 +0000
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
- [Low] drm: opt-in suspend_state discard helper leaves leak in other
  DRM drivers
--

commit 6e0548971dceca0f5baf541bf5ea377fbf1f267a
Author: Wahid Khan <wahidzk0091@gmail.com>

drm/virtio: release the suspended state on unbind

This commit adds drm_mode_config_helper_discard_state() to drop the
modeset state saved in dev->mode_config.suspend_state, and calls it from
virtio_gpu_remove().

> diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_m=
odeset_helper.c
> index cca623eb23e53..d78853668a169 100644
> --- a/drivers/gpu/drm/drm_modeset_helper.c
> +++ b/drivers/gpu/drm/drm_modeset_helper.c

[ ... ]

> @@ -262,3 +263,26 @@ int drm_mode_config_helper_resume(struct drm_device =
*dev)
>  	return ret;
>  }
>  EXPORT_SYMBOL(drm_mode_config_helper_resume);
> +
> +/**
> + * drm_mode_config_helper_discard_state - drop the state saved by suspend
> + * @dev: DRM device
> + *
> + * drm_mode_config_helper_suspend() keeps the modeset state, and with it=
 a
> + * reference on @dev, for drm_mode_config_helper_resume(). A driver whose
> + * device can go away without having been resumed calls this when the de=
vice
> + * is removed. It does nothing if there is no saved state.
> + *
> + * The caller must not run concurrently with suspend or resume.
> + */
> +void drm_mode_config_helper_discard_state(struct drm_device *dev)
> +{
> +	struct drm_atomic_commit *state =3D dev->mode_config.suspend_state;
> +
> +	if (!state)
> +		return;
> +
> +	dev->mode_config.suspend_state =3D NULL;
> +	drm_atomic_commit_put(state);
> +}
> +EXPORT_SYMBOL(drm_mode_config_helper_discard_state);

[Severity: Low]
Should dev->mode_config.suspend_state be discarded centrally in core DRM
unregistration instead of through an opt-in helper?

Over 40 other DRM drivers call drm_mode_config_helper_suspend(),
including hotpluggable USB drivers such as udl, which still leak their
drm_device if disconnected while suspended (for example,
udl_usb_disconnect() -> drm_dev_unplug()).

Once drm_dev_unregister() or drm_modeset_unregister_all() runs, the
device is being torn down and cannot resume, so clearing suspend_state
there would fix all drivers at once without a new exported symbol.

If drm_mode_config_helper_discard_state() is kept as a standalone helper,
it lacks the if (!dev) check present in drm_mode_config_helper_suspend()
and drm_mode_config_helper_resume().

The @suspend_state kernel-doc in include/drm/drm_mode_config.h also still
says it is cleared only by drm_mode_config_helper_resume().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230004141.3556=
022-1-wahidzk0091@gmail.com?part=3D3
