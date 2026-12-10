Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F2B606A331
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKwC52Wc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE21C10E6E0;
	Thu, 10 Dec 2026 13:38:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7095C10E051
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:38:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C3F0C6126D;
 Thu, 10 Dec 2026 13:38:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 606BD1F00936;
 Thu, 10 Dec 2026 13:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796909888;
 bh=nirgTDIY6JYmmd/3NISWn1Z9FaELLFe657/r14YMlwU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BKwC52WcCIsPGMW4MCNLXGwSszUqESGrSFma4IFS8//JGIhNVPfaUwD9BzHkMGOif
 7mXcjikBW4b5E8p/peLGf2BNOmFfMG4DOWDkey8ptCWn+zCR7rPzb+zH4SHGF7mD+X
 ajZdpLPoNc/3ZzzUMsOL2RvJfXJOUdQ9n9F3nHXrqhyc3a+2ikXS6fARxlLygRVf3t
 8D6mJDzuxcjHbrWp6HjlqIqelkd6KOQjfkw0jwS5DrrsYwxbeeatrYStWKM2p1/hQ5
 SR2f85q1zASY/61A6pUxtAvANX3q4He1Y04ubMFFFSlYLRGa47FVdhE0C50E7jzVNu
 clgPLXsw5R7pA==
Message-ID: <sashiko-outbox-261172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 2/2] drm/sun4i: backend: report coverage
 blending for alpha-capable planes
To: "Yang Siyuan" <hsyysy@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev
In-Reply-To: <20261210132216.1032735-3-hsyysy@163.com>
References: <20261210132216.1032735-1-hsyysy@163.com>
 <20261210132216.1032735-3-hsyysy@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:38:07 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/sun4i: missing drm_plane_cleanup() on error in
  sun4i_layer_init_one()
- [Low] drm/sun4i: missing Fixes trailer for
  validate_blend_mode_for_alpha_formats()
- [Low] drm/sun4i: inaccurate DE1 premultiply hardware claim in commit
  message
--

commit c911939c4988ed9b6d2dba2b6ce5553da4e9cd00
Author: Yang Siyuan <hsyysy@163.com>

> drm/sun4i: backend: report coverage blending for alpha-capable planes
>
> The DE1 backend planes expose ARGB8888, ARGB4444 and ARGB1555, but the
> driver does not create a blend mode property for them, so the new
> validate_blend_mode_for_alpha_formats() also warns on A10, A20, A31 and
> A33:
>
>   sun4i-drm display-engine: [drm] [PLANE:31:plane-0] pixel format with
>   alpha exposed but blend mode not setup. Please fix.
>
> The backend blends a layer onto the pipe below with the layer's own alpha
> channel and has no premultiply control, which is the DRM "coverage"
> equation.  Advertise DRM_MODE_BLEND_COVERAGE for these planes as well.

[Severity: Low]
Is it accurate to say the DE1 backend hardware has no premultiply control?

SUN4I_BACKEND_ATTCTL_REG0() in sun4i_backend.h omits the LAY_PREMULCTL
field (bits 21:20), and sun4i_backend_bind() leaves the registers zeroed.
Stating that the driver does not program premultiply control avoids
recording an unverified hardware limit across all seven DE1 SoC variants.

Also, sun4i_layer_formats and sun4i_backend_layer_formats expose
DRM_FORMAT_RGBA5551 and DRM_FORMAT_RGBA4444 in addition to the three ARGB
formats listed above.

>
> Signed-off-by: Yang Siyuan <hsyysy@163.com>

[Severity: Low]
This fixes the warning added by validate_blend_mode_for_alpha_formats().
Should this include:

  Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format wi=
th alpha exposed")

> diff --git a/drivers/gpu/drm/sun4i/sun4i_layer.c b/drivers/gpu/drm/sun4i/=
sun4i_layer.c
> index d65587d96d9ee..0e6e0d1d91183 100644
> --- a/drivers/gpu/drm/sun4i/sun4i_layer.c
> +++ b/drivers/gpu/drm/sun4i/sun4i_layer.c
> @@ -228,6 +228,13 @@ static struct sun4i_layer *sun4i_layer_init_one(stru=
ct drm_device *drm,
>  	drm_plane_create_zpos_property(&layer->plane, layer->id,
>  				       0, SUN4I_BACKEND_NUM_LAYERS - 1);
> =20
> +	ret =3D drm_plane_create_blend_mode_property(&layer->plane,
> +						   BIT(DRM_MODE_BLEND_COVERAGE));
> +	if (ret) {
> +		dev_err(drm->dev, "Couldn't add blend mode property\n");
> +		return ERR_PTR(ret);
> +	}

[Severity: Medium]
Does this error path leave &layer->plane on drm->mode_config.plane_list
after layer is freed, causing a use-after-free?

layer is allocated with devm_kzalloc(drm->dev, ...) inside the devres
group component_bind() opens on adev->parent for sun4i_tcon_bind().  If
drm_plane_create_blend_mode_property() fails, component_bind() frees
layer via devres_release_group() while &layer->plane stays on plane_list.

sun4i_drv_bind() then calls drm_mode_config_cleanup(), which walks
plane_list and runs plane->funcs->destroy(plane) on the freed memory.
Calling drm_plane_cleanup(&layer->plane) before returning ERR_PTR(ret)
would unlink it first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210132216.1032=
735-1-hsyysy@163.com?part=3D2
