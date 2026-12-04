Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924BC606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx/enAN5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0486F112E4F;
	Fri,  4 Dec 2026 09:35:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 504AA112E37;
 Fri,  4 Dec 2026 09:35:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8EC0D6012A;
 Fri,  4 Dec 2026 09:35:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B3D1F000CE;
 Fri,  4 Dec 2026 09:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796376939;
 bh=uV/rGuzvPgVHBznHLjLpLjyVjnjEKKyeoYeRtI5qji8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=fx/enAN5aSiPycHkBr2op0agtX/6e9H7dLGh2ooUrYLkDnRI+tGh5TkPz/ASF/oQI
 iMzkeMPnuh12jJWiEhBy8XbXT+lHLKF6wUQtOPl737rFCfwPKSog8lfHLzZ7jmak1p
 S9ynFXBIYHbe4ZVWBpVrXIo4XHzGfAzZA5/0nyd6PTwlEVVQHF1honMeoM0DtRdNsB
 MO9dCAUytLHBoh/UkQjN2oRTh8z/aI4AZz1GkGRGoPEwUaa2ESuAe7kZK1WpbLPfAU
 C0W40ohoAUrZCYPDTcTehnez1XwYQuTCztkLvdOmI2OTqFuZlDS4mh+p6UnPkRdBnZ
 8EOV1m85whxfQ==
Date: Fri, 4 Dec 2026 10:35:35 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Linus Torvalds <torvalds@linux-foundation.org>,
 Uma Shankar <uma.shankar@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
Message-ID: <axKJOZiBEbKyIBIO@houat>
References: <20261203204011.28738-1-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="57hdj4rumcka3gng"
Content-Disposition: inline
In-Reply-To: <20261203204011.28738-1-jani.nikula@intel.com>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--57hdj4rumcka3gng
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 10:40:10PM +0200, Jani Nikula wrote:
> To break patterns, you have to break patterns.
>=20
> After 12+ years of drm/i915 maintainership, it's time to move on.
>=20
> Jani out, Uma in.

Thanks a lot for all the work you've been doing over the years, and good
luck wherever you go next.

And congrats Uma :)

Acked-by: Maxime Ripard <mripard@kernel.org>

> Fixes: 47f956477dc6 ("MAINTAINERS: Updates for drm/i915")
> Cc: Linus Torvalds <torvalds@linux-foundation.org>
> Cc: Uma Shankar <uma.shankar@intel.com>
> Acked-by: Dave Airlie <airlied@redhat.com>
> Acked-by: Simona Vetter <simona.vetter@ffwll.ch>
> Acked-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
> Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Acked-by: Tvrtko Ursulin <tursulin@ursulin.net>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
>=20
> ---
>=20
> Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Maxime Ripard <mripard@kernel.org>
> Cc: Thomas Hellstr=F6m <thomas.hellstrom@linux.intel.com>
> Cc: Thomas Zimmermann <tzimmermann@suse.de>
> ---
>  MAINTAINERS | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index eb441f2a371a..941e64018d3b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13381,8 +13381,8 @@ F:	drivers/mtd/devices/mtd_intel_dg.c
>  F:	include/linux/intel_dg_nvm_aux.h
> =20
>  INTEL DRM DISPLAY FOR XE AND I915 DRIVERS
> -M:	Jani Nikula <jani.nikula@linux.intel.com>
>  M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
> +M:	Uma Shankar <uma.shankar@intel.com>
>  L:	intel-gfx@lists.freedesktop.org
>  L:	intel-xe@lists.freedesktop.org
>  S:	Supported
> @@ -13392,10 +13392,10 @@ F:	drivers/gpu/drm/xe/compat-i915-headers
>  F:	include/drm/intel/
> =20
>  INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo, Moo=
restown and derivative)
> -M:	Jani Nikula <jani.nikula@linux.intel.com>
>  M:	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
>  M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
>  M:	Tvrtko Ursulin <tursulin@ursulin.net>
> +M:	Uma Shankar <uma.shankar@intel.com>
>  L:	intel-gfx@lists.freedesktop.org
>  S:	Supported
>  W:	https://drm.pages.freedesktop.org/intel-docs/
> --=20
> 2.47.3
>=20

--57hdj4rumcka3gng
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxKJXgAKCRAnX84Zoj2+
dj+NAYCMLoLctjRcMvAPKVwz9nq8fQHgdp8OaKay8OY+8o1+F/072AcqOJesOn7X
WogeZwsBfi4POGDpCQaim1pYLtlrTlp9Jyy0Duh47oiFLm0iplifB1o82sfx8YSN
HLbTWmzfLA==
=gNQQ
-----END PGP SIGNATURE-----

--57hdj4rumcka3gng--
