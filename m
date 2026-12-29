Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C05D606A684
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL99axCR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC3A810E192;
	Tue, 29 Dec 2026 16:53:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 763E410E192
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:52:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42E1043668;
 Tue, 29 Dec 2026 16:52:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11BC71F000D9;
 Tue, 29 Dec 2026 16:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798563177;
 bh=zI4WtzH9Vlv/JEwus1EgxJhXexIyUKUZIDyhKS1rzyI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gL99axCRgdnbpAeMksBo0sAB1NUN9V/f7/37MDpvIgjCtkJM406OQ04oTjX5UMyWg
 TVn8j+aJyxk5agPlzeinNsvu4oM+QWZhNkPRPHP4LnIz2+ax61K3tIUXbvd0LtmfuC
 DUqlsBImY6DoaOy66mXgXclktFdkHIR5AYygoWotyj8qARFqZHhx2sFaofejoYD6dc
 UK5FPOiKP7Yqz4Sbo/WkYO9SXt5DZ033mVfRTqt1SisIkaU/EGjEUQN2XWUweosO8+
 MR9CV2qnn1S8XFDMdrlF2AQnOYpo8iirdkbUBMwyLpLl3SYB4Xnbz1T7n7q6tYmBFg
 /b43vejZGVFRg==
Message-ID: <sashiko-outbox-291855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/vkms: Keep composition enabled for concurrent users
To: "Aditya Tipre" <tipreaditya@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229163921.55589-1-tipreaditya@gmail.com>
References: <20261229163921.55589-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:52:56 +0000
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
- [Low] drm/vkms: redundant shared vblank ref multiplexing in
  vkms_composer_get()
--

commit 67addf5d1062c60a182fa5cef7a4b5ed9a57ba8a
Author: Aditya Tipre <tipreaditya@gmail.com>

drm/vkms: Keep composition enabled for concurrent users

This commit replaces the boolean composer_enabled flag with a
composer_users reference count and splits vkms_set_composer() into
vkms_composer_get() and vkms_composer_put() so concurrent CRC capture
and writeback users do not disable composition prematurely.

Link: https://lore.kernel.org/r/c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.=
com/

> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/=
vkms_composer.c
> index 6ef98984183d0..3ff796de21506 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -827,19 +827,40 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, c=
onst char *src_name,
>  	return 0;
>  }
> =20
> -void vkms_set_composer(struct vkms_output *out, bool enabled)
> +int vkms_composer_get(struct vkms_output *out)
>  {
> -	bool old_enabled;
> +	bool already_enabled;
> +	int ret;
> =20
> -	if (enabled)
> -		drm_crtc_vblank_get(&out->crtc);
> +	/*
> +	 * A writeback job can still hold a composer reference after the
> +	 * CRTC is disabled. Check vblank availability for every new user.
> +	 */
> +	ret =3D drm_crtc_vblank_get(&out->crtc);
> +	if (ret)
> +		return ret;
> =20
>  	spin_lock_irq(&out->lock);
> -	old_enabled =3D out->composer_enabled;
> -	out->composer_enabled =3D enabled;
> +	already_enabled =3D out->composer_users !=3D 0;
> +	out->composer_users++;
>  	spin_unlock_irq(&out->lock);
> =20
> -	if (old_enabled)
> +	/* All composer users share one vblank reference. */
> +	if (already_enabled)
> +		drm_crtc_vblank_put(&out->crtc);
> +
> +	return 0;
> +}
> +
> +void vkms_composer_put(struct vkms_output *out)
> +{
> +	bool last_user;
> +
> +	spin_lock_irq(&out->lock);
> +	last_user =3D --out->composer_users =3D=3D 0;
> +	spin_unlock_irq(&out->lock);
> +
> +	if (last_user)
>  		drm_crtc_vblank_put(&out->crtc);
>  }

[Severity: Low]
Can each composer user keep its own vblank reference instead of sharing
one?

vkms_composer_get() already calls drm_crtc_vblank_get() for every user,
and DRM vblank refcounting handles concurrent holders.  Dropping the
reference unconditionally in vkms_composer_put() removes already_enabled,
last_user, and the extra drm_crtc_vblank_put() on concurrent calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163921.5558=
9-1-tipreaditya@gmail.com?part=3D1
