Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A43606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alasSTop
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DF4410EA5A;
	Wed,  2 Dec 2026 13:10:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D9D710EA5A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:09:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 11B744412D;
 Wed,  2 Dec 2026 13:09:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C711F00927;
 Wed,  2 Dec 2026 13:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796216997;
 bh=JsTCykrFZRx9lF7EA8magVJlNbglL4JNPBDmRsA/sSI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=alasSTopFVMvEpMT95RVyVW6GpWkorbcDIMO8CIFzC1JCEekLPEYdg1D6sm2SBnA4
 EaB55MzDsHv6btX+lWdcUKRHNlFIEwEP2M3yNeXGc5LZ/OYMjuW4R3QNEYMysjqmrL
 g2dzCIorCJKInKX6U7q8I25aefm6ozhvSaFMJ+rhlzyto1nVShkUX3YSYwA8yPQja7
 R0EeqPLyKt7mwaBIoMSfTr9gHLq9ae58ScbNgQQqiBYI2XAZ+sAAPQ4VqpepPhEM2F
 Gbt3jQH+VRdxBdyMEq3lgvcrdj+BPjbzvKeiRVscE2wzwkXKyuCWAlEmMErDFEyctz
 TkPugAzRg/Ltg==
Message-ID: <sashiko-outbox-245845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/vkms: skip planes that have no framebuffer
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261202-vkms-cursor-ci-v2-2-210aae7dd3d7@gmail.com>
References: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
 <20261202-vkms-cursor-ci-v2-2-210aae7dd3d7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:09:57 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/vkms: dead !plane_state->fb check in
  vkms_crtc_atomic_check()
--

commit ff2475266a72766f837c669474a13dc8e53ca901
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: skip planes that have no framebuffer

This commit adds a !plane_state->fb check alongside !plane_state->visible
when populating vkms_state->active_planes in vkms_crtc_atomic_check().

> diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms=
_crtc.c
> index 019d7bc90cdcb..3f98fac7ce92b 100644
> --- a/drivers/gpu/drm/vkms/vkms_crtc.c
> +++ b/drivers/gpu/drm/vkms/vkms_crtc.c
> @@ -133,7 +133,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *cr=
tc,
>  		plane_state =3D drm_atomic_get_new_plane_state(crtc_state->state, plan=
e);
>  		WARN_ON(!plane_state);
> =20
> -		if (!plane_state->visible)
> +		if (!plane_state->visible || !plane_state->fb)
>  			continue;
> =20
>  		i++;
> @@ -148,7 +148,7 @@ static int vkms_crtc_atomic_check(struct drm_crtc *cr=
tc,
>  	drm_for_each_plane_mask(plane, crtc->dev, crtc_state->plane_mask) {
>  		plane_state =3D drm_atomic_get_new_plane_state(crtc_state->state, plan=
e);
> =20
> -		if (!plane_state->visible)
> +		if (!plane_state->visible || !plane_state->fb)
>  			continue;
> =20
>  		vkms_state->active_planes[i++] =3D

[Severity: Medium]
Can plane_state->fb ever be NULL for a plane in crtc_state->plane_mask?

drm_atomic_set_crtc_for_plane() only keeps a plane in crtc_state->plane_mask
while plane_state->crtc =3D=3D crtc, and drm_atomic_check_only() runs
drm_atomic_plane_check() before vkms_crtc_atomic_check(), rejecting any pla=
ne
state with crtc && !fb with -EINVAL.  Every plane visited by
drm_for_each_plane_mask(..., crtc_state->plane_mask) therefore already has a
non-NULL plane_state->fb, making !plane_state->fb dead code here.

If a disabled plane retains a stale plane_state->visible =3D=3D true, that =
happens
because vkms_plane_atomic_check() returns early when !new_plane_state->fb
before calling drm_atomic_helper_check_plane_state(), without clearing
new_plane_state->visible:

drivers/gpu/drm/vkms/vkms_plane.c:vkms_plane_atomic_check() {
	...
	if (!new_plane_state->fb || WARN_ON(!new_plane_state->crtc))
		return 0;

	ret =3D drm_atomic_helper_check_plane_state(new_plane_state, crtc_state,
						  DRM_PLANE_NO_SCALING,
						  DRM_PLANE_NO_SCALING,
						  can_position, true);
	...
}

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-vkms-curso=
r-ci-v2-0-210aae7dd3d7@gmail.com?part=3D2
