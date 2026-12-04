Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B702A606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFJN0rMX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 308F310E664;
	Fri,  4 Dec 2026 08:30:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27BBF10E664
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:30:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 420EF626AF;
 Fri,  4 Dec 2026 08:30:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA32C1F00897;
 Fri,  4 Dec 2026 08:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796373051;
 bh=akb0+T86IYAHfpSpzxNDgnvg/0oUfgNqzWCIOBwnddU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hFJN0rMXXs9e2GrDqAAUy56Pgwjegy1ql/CeYcB1ideJpy+BttR4rVn1Hpm3Dv+LY
 xWxwTawAOMnVxbHU+4XawKTs5BQXCsLKs6L5XhPJVDj6di+eIaxDvXtzXrzjitfUcD
 QqoxgQ7kyxkbkceeaI+5AQJWOeomqPrlKnn/qaoSfvQbD6qtzGOaAOgl80JN5eAAYQ
 zpZvIklos38kN0YGAF585CcMYc7PROz2ZmDmU1JkD+CpR4Ho9M4fBRxMEUXlk3jRpA
 pQuoIVCgsIFzvzJaYCW2Rn8v7AQIGG5rVYk6MioYZDbR5HK1jkVeMwaovHGDMNqI7B
 Gyg4fylNtRgZg==
Message-ID: <sashiko-outbox-249396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
 <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:30:50 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/meson: visible check bypasses OSD1 offset alignment
  validation
--

commit a206a4eb63f9b00457aac18f015af8890bc450de
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: honor framebuffer offsets for the primary plane

This commit adds fb->offsets[0] to the primary plane scanout address and
rejects unaligned scanout addresses in meson_plane_atomic_check().

> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/=
meson_plane.c
> index c17afe6712f93..30afeadc7e010 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c

[ ... ]

> @@ -92,11 +97,23 @@ static int meson_plane_atomic_check(struct drm_plane =
*plane,
>  	 * - Upscaling up to 5x, vertical and horizontal
>  	 * - Final coordinates must match crtc size
>  	 */
> -	return drm_atomic_helper_check_plane_state(new_plane_state,
> -						   crtc_state,
> -						   FRAC_16_16(1, 5),
> -						   DRM_PLANE_NO_SCALING,
> -						   false, true);
> +	ret =3D drm_atomic_helper_check_plane_state(new_plane_state,
> +						  crtc_state,
> +						  FRAC_16_16(1, 5),
> +						  DRM_PLANE_NO_SCALING,
> +						  false, true);
> +	if (ret || !new_plane_state->visible)
> +		return ret;
> +
> +	if (fb->modifier !=3D DRM_FORMAT_MOD_LINEAR)
> +		alignment =3D meson_vpu_is_compatible(meson_plane->priv,
> +						    VPU_COMPATIBLE_G12A) ? 64 : 16;
> +
> +	gem =3D drm_fb_dma_get_gem_obj(fb, 0);
> +	if (!IS_ALIGNED(gem->dma_addr + fb->offsets[0], alignment))
> +		return -EINVAL;
> +
> +	return 0;
>  }

[Severity: Medium]
Can returning early on !new_plane_state->visible bypass the alignment check
while meson_plane_atomic_update() still programs the unaligned osd1_addr?

When userspace commits an offscreen primary plane on an active CRTC with an
unaligned fb->offsets[0], drm_atomic_helper_check_plane_state() sets
visible to false and returns 0.  drm_atomic_helper_commit_planes() still
calls meson_plane_atomic_update() regardless of visible.

meson_plane_atomic_update() does not check new_state->visible and still
sets priv->viu.osd1_addr and enables OSD1.  meson_canvas_config() then
rounds unaligned linear addresses up, reading up to 7 bytes past a tightly
sized GEM buffer, and AFBC receives an unaligned header address.

Checking alignment whenever fb is set, or disabling OSD1 in
meson_plane_atomic_update() when !new_state->visible, would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-meson-g12a=
-osd2-v4-0-ad356340dbd6@baylibre.com?part=3D1
