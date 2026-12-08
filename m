Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2ECF606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0mKGAmq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E58110FC7F;
	Tue,  8 Dec 2026 16:00:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8834D10FC7F
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:00:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0B4D161B2A;
 Tue,  8 Dec 2026 16:00:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66151F0092B;
 Tue,  8 Dec 2026 16:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796745627;
 bh=7tMMHYtec4BmAP2mYV0JnyQCtVg8hORP0s6cCe6/Za4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Y0mKGAmqc/H5aQfl7xytgPJ6esvm3gZ4txnlqljsUElkwJw28IMJpZyUaGmwRc/47
 Hrm6mZJT4BMka81ad0wP8K0vBkBtr1UEroK0sLROmNznwikoEpjrnWMCrBl9znm6bd
 NtD1xYsTlZ8m+zdbh278XpCg8s6NEAZ5UO1AXva/P0TYGJAUIZnQRzkdoDJnx85xp2
 TnPodooekHoJsEePAEQ4/mSFL73hnpN5u2vKcbUqYfOg77dAxh+aFEv5XY4huD6QxW
 xk+9TpVjOIvhsvv42uYmlAawWbQd28f4Fgy+Cja8zcOjUQfftQ44BhwNBz3FZ7RWUL
 Ot7x8QxLWbzYw==
Message-ID: <sashiko-outbox-256972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/malidp: reject zero-sized source rectangle
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206031343.60-1-shxzhaosr@163.com>
References: <20261206031343.60-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 16:00:27 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/malidp: sub-pixel src size bypasses zero check in
  malidp_de_plane_check()
- [Low] drm/malidp: wrong Fixes trailer and inverted division
  description
--

commit 43f1d4c23ae7fea7950cba2ba72771e75fa2299e
Author: Shirong Zhao <shxzhaosr@163.com>

> drm/malidp: reject zero-sized source rectangle
>
> malidp_crtc_atomic_check() converts the source size to U32.32 and divides
> the destination size by it:
>
>         h_upscale_factor =3D div_u64((u64)pstate->crtc_w << 32, pstate->s=
rc_w);
>         v_upscale_factor =3D div_u64((u64)pstate->crtc_h << 32, pstate->s=
rc_h);
>
> src_w/src_h come straight from the userspace atomic plane state.
> malidp_de_plane_check() validates crtc_w/crtc_h but not src_w/src_h, and
> drm_atomic_plane_check() only bounds the source rectangle from above, so a
> DRM atomic commit with SRC_W or SRC_H set to 0 reaches this division and
> raises a divide error.
>
> Reject a zero source size in malidp_de_plane_check().
>
> Fixes: ad49f8602fe8 ("drm/arm: Add support for Mali Display Processors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

[Severity: Low]
Should the Fixes tag point to 28ce675b7474 ("drm: mali-dp: Add plane
upscaling support")?  ad49f8602fe8 ("drm/arm: Add support for Mali Display
Processors") had no scaling division and already rejected zero source sizes.

Also, the description reverses the operands:
malidp_crtc_atomic_check_scaling() converts the destination size
(crtc_w/crtc_h) to 32.32 and divides by src_w/src_h.  The new comment
similarly names malidp_crtc_atomic_check() instead of the scaling helper.

> diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/ma=
lidp_planes.c
> index 38db3d192773a..8673fa5bc91d9 100644
> --- a/drivers/gpu/drm/arm/malidp_planes.c
> +++ b/drivers/gpu/drm/arm/malidp_planes.c
> @@ -542,6 +542,14 @@ static int malidp_de_plane_check(struct drm_plane *p=
lane,
>  	    (new_plane_state->crtc_h < mp->hwdev->min_line_size))
>  		return -EINVAL;
> =20
> +	/*
> +	 * malidp_crtc_atomic_check() divides crtc_w/crtc_h by src_w/src_h, so a
> +	 * zero source rectangle would be a divide by zero.  The core only boun=
ds
> +	 * src_w/src_h from above.
> +	 */
> +	if (!new_plane_state->src_w || !new_plane_state->src_h)
> +		return -EINVAL;

[Severity: Medium]
Can sub-pixel src_w/src_h values (1..0xffff) still slip past this check and
program zero-sized dimensions into the hardware?

src_w and src_h are 16.16 fixed-point values, and malidp_se_check_scaling()
passes min_scale =3D 0 to drm_atomic_helper_check_plane_state().  When
1 <=3D src_w <=3D crtc_w, malidp_crtc_atomic_check_scaling() overflows u32
h_upscale_factor, and src_w >> 16 programs 0 into the layer and scaler size=
s.

Checking !(new_plane_state->src_w >> 16) || !(new_plane_state->src_h >> 16)
(or checking against mp->hwdev->min_line_size) prevents both the divide by
zero and the u32 overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206031343.60-1=
-shxzhaosr@163.com?part=3D1
