Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0CB606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEq1GEjb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4B181128D3;
	Wed, 16 Dec 2026 13:37:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 726C51128D8;
 Wed, 16 Dec 2026 13:37:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 72462620B0;
 Wed, 16 Dec 2026 13:37:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC1D1F01562;
 Wed, 16 Dec 2026 13:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428262;
 bh=KRBuVGmhkMsRN+nPOwkm+gJw8P99zRGdvQ1KsZyddmM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=VEq1GEjbw+MZdDgZSI8ce7Fyv6wCZ4OFIZkti97V9gMb36FUJjfuiUYoQgNVDfeRh
 RLP6wg4AKXpvmoQwcc1uezz+OSW8YpsN4U9lkww4Ob+WjpkY3tFf/SPO7OMq+BgQw4
 BXO/Sg6bMGFzw6wFryGBZnyu81dmxpDumCWFUBHWP7xZrBXVg/yvFQpSWAbbrRMr1d
 BFqvvPaF0l29pDYr3dXOwmO665iR6pgSzCzgYQ/ndsaT5tYVqi3Y7u8RKyVC127FSg
 moiRBK7S1jnlLXc1h/2IeAE+uz+aqNgOERjeSACNk0tlrzNwmbgK+7/RRDMhDu7Xmq
 yi9W9fMWCpQzw==
Date: Wed, 16 Dec 2026 14:37:38 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayKTmVsDMMVlN7VK@houat>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <ayHVL1xZ4MGd1wvF@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="m4wshyiq32ioqapa"
Content-Disposition: inline
In-Reply-To: <ayHVL1xZ4MGd1wvF@intel.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--m4wshyiq32ioqapa
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 02:02:55AM +0200, Ville Syrj=E4l=E4 wrote:
> On Tue, Dec 15, 2026 at 05:54:15PM +0100, Maxime Ripard wrote:
> > On Tue, Dec 15, 2026 at 12:09:50PM +0100, Andr=E9 Jerleke via B4 Relay =
wrote:
> > > From: Andr=E9 Jerleke <andre@nadox.se>
> > >=20
> > > If "max bpc" changes, connectors_changed gets set, and that always
> > > causes a full modeset. i915 and amdgpu compare the old and the new st=
ate
> > > and skip modesets that aren't needed, but they only clear mode_change=
d,
> > > so it doesn't help in this case.
> >=20
> > Then it might be what we need to fix.
>=20
> connectors_changed really was added just to differentiate routing
> changes from other updates. The naming wasn't great though which
> probably has lead to people misusing it for other things as well.
>=20
> The idea was that connectors_changed only gets flagged for things that
> really need a full modeset, while mode_changed (another bad name given
> how it gets used these days) gets flagged for things that nominally
> require a full modeset, but the driver may be able to optimize away.
>=20
> Having two flags that basically do the same thing doesn't make much
> real sense. So I'm thinking the cleanest thing would be to rename
> connectors_changed to routing_changed and only set it for routing
> changes in the core/helpers.

I definitely agree we need to rename that flag then, because it really
wasn't clear to me up until your message :)

> Or if people want to keep some kind of "some state changed on the
> connectors" flag for whatever reason then just add a separate
> routing_changed flag.
>=20
> Also I don't think drm_atomic_helper_check_modeset() should even
> be checking these properties itself, but rather it should leave
> them to the connector's .atomic_check() to figure out (just
> like we do for all other properties).

I'm not really sure we need to push it to the drivers either. We have
plenty of drivers and the majority will screw it up given the chance. I
don't dispute removing it from _check_modeset() though if you feel it's
necessary, but we'll need another helper that most drivers will use
without thinking about it.

Maxime

--m4wshyiq32ioqapa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayKUGAAKCRAnX84Zoj2+
duNYAX9WOAvkXi3qmWQ0mnL5804yJr9LOqJ6pSRuzDPIUtyjIyMRudoTepMmwk+R
LZEsaa0BgJX+I4IvUhUIdEFSoD7KYBEAxKUVCLKQsNl/aMyaobL7Tciyw5rTwSvp
5e2TNq0v6A==
=WSRa
-----END PGP SIGNATURE-----

--m4wshyiq32ioqapa--
