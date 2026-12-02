Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBF4606A339
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8aYS/DY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D48221120BF;
	Wed,  2 Dec 2026 10:41:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E2F81120BF
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:41:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AA27762737;
 Wed,  2 Dec 2026 10:41:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4BB1F000C1;
 Wed,  2 Dec 2026 10:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796208092;
 bh=c7xRsd2bWgrQC18ZPtndaCecv/IWXpj+yO3iCZpO71w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d8aYS/DYCuksvlu+nU+Z1WrC+Vw8G4KFjKpBNPxIjKzHFzZGgQNz9wrBnmrPXNolc
 AQV43MEOJfQo76XNPIenwogdchpQY8nlqEPlX4bpA+z8ZLH42oOWaSULsVA5DEX8Gg
 LMYjQTfn/DpAM/AOvWcvP6zelSYlSGukTmfJVckBu8zF/GhayFh3FrbcjFH3Hl5OM5
 TtzZbU4ZIxq/oyhdh8OKAZDIMqmYPR9635qHrMMmgXKl/Ao14rAFleKuzqY3X/cCj5
 1YfeSjs/ujFV5Bm0BmeKfUp5Cg8FgXuEOHXJy8sq5+0c2kVX9QupWlQcWhRL0dx3kV
 Vn0dxb9JzLogw==
Message-ID: <sashiko-outbox-245491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/vkms: skip planes that have no framebuffer
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261202-vkms-cursor-ci-v1-2-ff0140820268@gmail.com>
References: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
 <20261202-vkms-cursor-ci-v1-2-ff0140820268@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:41:31 +0000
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

commit 2e72d6803c42a45dea03a11c7071f0b5d99277d5
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: skip planes that have no framebuffer

This commit adds a !plane_state->fb check to the loops in
vkms_crtc_atomic_check() to exclude planes without a framebuffer from
vkms_state->active_planes.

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
Can !plane_state->fb ever be true for a plane in crtc_state->plane_mask?

drm_atomic_set_crtc_for_plane() only keeps a plane in
crtc_state->plane_mask while plane_state->crtc is set, and
drm_atomic_plane_check() (called by drm_atomic_check_only() before
vkms_crtc_atomic_check()) rejects any plane state with crtc && !fb with
-EINVAL.  Every plane visited by drm_for_each_plane_mask() here therefore
already has a non-NULL plane_state->fb, making the !plane_state->fb check
unreachable while vkms_plane_atomic_check() still returns early on
!new_plane_state->fb before drm_atomic_helper_check_plane_state() can
clear new_plane_state->visible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-vkms-curso=
r-ci-v1-0-ff0140820268@gmail.com?part=3D2
