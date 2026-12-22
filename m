Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB58606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VA+CVfLI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BE9410E5BB;
	Tue, 22 Dec 2026 18:13:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B62610E5BB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:13:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DB267418E4;
 Tue, 22 Dec 2026 18:13:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD2D71F000D9;
 Tue, 22 Dec 2026 18:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963210;
 bh=8Sf0e/0h97nUWQWzSiZdEyqFUBnpZHqOzr9cXcaGwy4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VA+CVfLISBQSH3PNXY62xrTpzgttcBoPIUpVNyapCo4aLkevsS4XAW6Or/eVekfds
 xKx4fgFk/es4wPX1R3NjgC+uIIjRPxpdAXezk+rOs/jsq7akVRO+brFFjXH0LTwayX
 gLFmgSZEdz5rB1wShimC7l4OBn59vy8T/oKIgGowxlhPe5nxOB1ZoU/hRaCrB7kIoG
 nxmyJkH3JYFetB0IbMb5IHZJrsYeqZKidSd2e5mbjXBw7mSjGmOZSYzgduHYbu8TJt
 /Gip0aK4dhXQtafToh09BlASV09THP+0niClOmxSvdt8LVwXez9LCRANdEL3bleK7p
 q6O+095dEoC2w==
Message-ID: <sashiko-outbox-284786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/vkms: Keep composition enabled for concurrent users
To: "Aditya Tipre" <tipreaditya@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261222175926.99863-1-tipreaditya@gmail.com>
References: <20261222175926.99863-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:13:30 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/vkms: vkms_composer_get() fast path bypasses disabled-CRTC
  vblank check
--

commit eefbdafe7f28e73ac1f7cccae39cbc40e206a532
Author: Aditya Tipre <tipreaditya@gmail.com>

drm/vkms: Keep composition enabled for concurrent users

This commit replaces the boolean composer_enabled flag in vkms_output with
a composer_users counter so concurrent CRC capture and writeback users keep
composition active.  It also tracks per-job writeback references for
cleanup and propagates vblank errors from vkms_set_crc_source().

Link: https://lore.kernel.org/r/c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.=
com/

> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/=
vkms_composer.c
> index 6ef98984183d0..37fd435abe4a8 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
> @@ -827,19 +827,44 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, c=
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
> +	spin_lock_irq(&out->lock);
> +	if (out->composer_users) {
> +		out->composer_users++;
> +		spin_unlock_irq(&out->lock);
> +		return 0;
> +	}
> +	spin_unlock_irq(&out->lock);
> +
> +	ret =3D drm_crtc_vblank_get(&out->crtc);
> +	if (ret)
> +		return ret;
> +
> +	spin_lock_irq(&out->lock);
> +	already_enabled =3D out->composer_users !=3D 0;
> +	out->composer_users++;
> +	spin_unlock_irq(&out->lock);
> +
> +	/* Another user may have enabled composition while we got vblank. */
> +	if (already_enabled)
> +		drm_crtc_vblank_put(&out->crtc);
> +
> +	return 0;
> +}
> +
> +void vkms_composer_put(struct vkms_output *out)
> +{
> +	bool last_user;
> =20
>  	spin_lock_irq(&out->lock);
> -	old_enabled =3D out->composer_enabled;
> -	out->composer_enabled =3D enabled;
> +	last_user =3D --out->composer_users =3D=3D 0;
>  	spin_unlock_irq(&out->lock);
> =20
> -	if (old_enabled)
> +	if (last_user)
>  		drm_crtc_vblank_put(&out->crtc);
>  }

[Severity: Low]
Can the fast path in vkms_composer_get() bypass the disabled-CRTC check
when starting CRC capture?

After writeback completes, vkms_wb_cleanup_job() is deferred to
system_long_wq, so out->composer_users stays non-zero until cleanup runs.
If the CRTC is disabled while crtc_crc_open() races with it,
vkms_composer_get() returns 0 instead of -EINVAL from drm_crtc_vblank_get():

CPU0                              CPU1
                                  crtc_crc_open()
                                    /* releases crtc->mutex */
drm_crtc_vblank_off()
  vblank->enabled =3D false
                                    vkms_set_crc_source()
                                      vkms_composer_get()
                                        out->composer_users++
                                        return 0  <-- skips vblank check

Opening the debugfs CRC data file then succeeds on a disabled CRTC, and
subsequent reads stall.

drm_crtc_vblank_get() and drm_crtc_vblank_put() already refcount users
atomically and return -EINVAL when vblank is disabled.  Calling them
unconditionally in vkms_composer_get() and vkms_composer_put() avoids this
race and drops the double-checked locking and extra flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175926.9986=
3-1-tipreaditya@gmail.com?part=3D1
