Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBC4606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyNgLxW6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1098113473;
	Fri, 11 Dec 2026 15:30:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E34EB113473
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:30:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D5BBA62F67;
 Fri, 11 Dec 2026 15:30:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7211F01562;
 Fri, 11 Dec 2026 15:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003026;
 bh=xJWRLSEByigqbwDnp/Y9LKeBZ0zWtUmfsQEgs0Y4JdI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=WyNgLxW6xJe8RaRtLhFgLP1vpTcNTWV1Bb5BV7ZOqiQfsu0YQ74WnwMGg/YTvo4rz
 J+pk0kZA1EYrlxQ8oDWJh6SIfK10LBugCCi+RkrVT6Wj06WYz8ijBL7aguJaLx5W7d
 P/bIN2qMTmU+pas+7HEde46xVR26QUbj5qbkG3Okczu8cZwobQrj2FhCfCgUO0mdAb
 RZIrWMYzJY1UpXfq41KnFnaFj3yxqqyxghMRcrPRYyLiXXUPWMpddwFzv86EzyK0UE
 mwZiJZSVmcEEfXQxZcjHztC5yT3aiTZ+EAi6tuBABplqPxvqQ7lA00J8tXiaNvKVSh
 uUX/kiBuc/ttw==
Date: Fri, 11 Dec 2026 16:30:23 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Valeriy.Yatsenko@bshg.com, simon.holesch@bshg.com, 
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
 Leonhard Hesse <leonhard.hesse@bshg.com>,
 =?utf-8?B?TcOgeGlt?= Pedraza Padilla <maximpedraza@gmail.com>, 
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
Message-ID: <axwWzDCCK_OHmxZl@houat>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
 <20261202103901.577431-5-dario.binacchi@amarulasolutions.com>
 <axlyHTzqvNwrLoRA@houat>
 <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="zkn4birumtkqahjo"
Content-Disposition: inline
In-Reply-To: <CABGWkvqoSV6c+Jc1jMxyLyGrW+DLw-3Nrm0xO8JXL_Y8y00svg@mail.gmail.com>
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


--zkn4birumtkqahjo
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH v2 4/6] drm/mxsfb: Implement hw state readout
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 03:43:49PM +0100, Dario Binacchi wrote:
> Hi Maxime,
>=20
> On Wed, Dec 9, 2026 at 4:24=E2=80=AFPM Maxime Ripard <mripard@kernel.org>=
 wrote:
> >
> > Hi,
> >
> > On Wed, Dec 02, 2026 at 11:38:52AM +0100, Dario Binacchi wrote:
> > > +     /* The clock rate is rounded and may not match the one of the m=
ode */
> > > +     if (!drm_atomic_helper_sro_find_refresh_from_clk(mxsfb->drm, mx=
sfb->clk,
> > > +                                                      mode->htotal,
> > > +                                                      mode->vtotal,
> > > +                                                      &pixel_clock))
> > > +             return -EINVAL;
> > > +
> > > +     mode->clock =3D DIV_ROUND_CLOSEST(pixel_clock, 1000);
> > > +
> >
> > Why do you need to round things down here? the helper above should make
> > that unnecessary?
>=20
> You are right, a plain division is enough. Dropped in v3.

That's not what I meant, I was wondering why you were rounding down the
clock returned by the helper, but I just realized that it's because
mode->clock is in khz, when the helper returns a frequency in hertz.

Maxime

--zkn4birumtkqahjo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxwXCgAKCRAnX84Zoj2+
dveXAYCcmJX1dwTPqgo6te7FL9oeTa07Gyu4tPh2AORCrekwWKVhn3hexnq3uOyg
jkdVEU8BgKm5PGYM4GSoXUrPXAu5QGgMJc9UKmL4OzPvPgFB/TzjYYsyiaoQPi9V
8QXHpRuRmA==
=1gol
-----END PGP SIGNATURE-----

--zkn4birumtkqahjo--
