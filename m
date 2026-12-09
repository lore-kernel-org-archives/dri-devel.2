Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8255606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvtZcStO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CD2E112724;
	Wed,  9 Dec 2026 22:39:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7879A11272D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 22:39:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 79ADB60CE8;
 Wed,  9 Dec 2026 22:39:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BFD51F0092B;
 Wed,  9 Dec 2026 22:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796855983;
 bh=vpqoLAMn1ytpeMwdX0jSlmxX858JlSsV8IZrXz6jte8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=mvtZcStOQDdm+EqmOgeLWgK71rgBshyMIvfHfD4elzMxY0ay7tomsKQd5R91NRT5H
 su/cZ6ZEBXBEvMq1P1e0zO4DQpqW7ViQysJ+oBT44ERsY3rEkWIZ7ofGZw09KDlTjR
 tgXD0uN70twKrXymMaMRZNsoU1DuyWonQeiGPpRLtw5/XnFuvfqSKJT2FCtwjnH7TO
 yuKSADT84bYWTX6rWO5Ae+hNIMtNdglk3gF4LPW2MiBGGZ1wkdqkzYUrtV/E1PTYO1
 Bb8OsFfcgXl0tlvFF0+Z3P9TZDYxrRv54pkMjdZqFaukWLGc8Jwba8Mvx/7IftSv6W
 gm1cAFpo+pneQ==
Date: Wed, 9 Dec 2026 22:39:36 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linux-next@vger.kernel.org
Subject: Re: linux-next: switch to the unified DRM branch
Message-ID: <2f2a886e-4d28-40ee-aa21-163425a73bb9@sirena.org.uk>
References: <DNGA1JWKRPCI.2X73OFTZLEEZR@kernel.org>
 <00b92f8c-7540-417b-ae16-76cf29bffa40@sirena.org.uk>
 <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="XqSlu/eSdf4RGoik"
Content-Disposition: inline
In-Reply-To: <DNGK2A0YKKKN.FM3Z63UHOI24@kernel.org>
X-Cookie: glibido:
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--XqSlu/eSdf4RGoik
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 11:29:14PM +0100, Danilo Krummrich wrote:
> On Wed Dec 9, 2026 at 11:20 PM CET, Mark Brown wrote:

> > I have added the drm-tip tree, but given your comment about acks I've
> > left the drm and drm-rust trees for now (hopefully this doesn't go too
> > badly).  I have listed you, David and drm-devel as contacts for the
> > drm-tip tree.

> For drm-rust/for-linux-next feel free to remove it; for drm I talked to Dave and
> he seemed fine with that too, but I rather have him or Sima reply here.

OK, it's gone.

> Keeping both shouldn't cause any issues, the drm and drm-rust merges should just
> become a no-op.

Yeah, I figured it should be pretty safe given the contents.  drm-tip is
actually just after drm currently but I expect it'll work out until drm
gets dropped.

Thanks for doing this!

--XqSlu/eSdf4RGoik
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZ2KgACgkQJNaLcl1U
h9B7VAf/SjRLPEhM5x7w0Wo2gev4xoZe4NqhxcPq+5gJqxGVEzaEritL/FReg0Bp
3NEiaxFExOxE1PVe/UYEybMisElTSOZzo/xJayIUX1k+sGl/3dx6RxoENDkynsPz
OB5xRVSyNGrbVOlPLvSVkUXWIGGJxcYRc8mLGW0XABPeWxHxAS6XBJEc/rfsftOK
nLjYLG8n/B4dxhLmB/hCWtiUAl7KHg7y7ctJxAhyXW1+fCEWJ73gWJ5zOD0rhUxY
FJBrbCO+FjthOmGhI+jGXjYn7BwVkByIRufWp10oRCygXNiOaOYr6ekvMN59U7qI
ST8sZebFMz6VW8fOy62rCzLZyliGlA==
=eRBP
-----END PGP SIGNATURE-----

--XqSlu/eSdf4RGoik--
