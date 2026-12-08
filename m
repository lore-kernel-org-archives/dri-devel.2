Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0E0606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=el9TnMI6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B091F10E625;
	Tue,  8 Dec 2026 11:23:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E29B10E449;
 Tue,  8 Dec 2026 11:23:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D216241786;
 Tue,  8 Dec 2026 11:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3391F0092B;
 Tue,  8 Dec 2026 11:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729024;
 bh=WY/KcQJV2ogIhByfUVq6ww9P14xtoZsL0iGWLcVye84=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=el9TnMI6jhO/48k8auAVx7i6dpyt19ghAwU4S2BLNtsEE1UgWFOiT2RZsRvmZg5/E
 fCFE5dJclSgJ89nARV/y5uoseOWzn7MrKf1Ywk3QUx82bDmaK19vo6LlYG0nWUCRJo
 P1Cxk7Hl9/r6rjO7VxN+ZzeN4SX3gK0Y/8sc7O0vDHiHsKT6O2He8fiQPSUefwQsQS
 SI31mBJI5QIVCEJa5up8xpC6E0iS0FiNVBteqz6tWnXamNDId59QI01LJV0f9fgfIh
 xQnY3dDeJygKMYo2HH0xgZAV+rgtiNM3OcwqQYEqUXcbrVsYXscwV1E7JpL/Csihej
 0RsdNrqFJT/Bw==
Date: Tue, 8 Dec 2026 11:23:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robdclark@gmail.com>, Sean Paul <seanpaul@chromium.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-msm tree
Message-ID: <c7a118bf-fecd-4cd1-a19f-7ee4d6284d79@sirena.org.uk>
References: <axbbCNgsoaf8zFof@sirena.org.uk>
 <20261207205351.925398-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="8v2dBNZEGogVEK1S"
Content-Disposition: inline
In-Reply-To: <20261207205351.925398-1-sashal@kernel.org>
X-Cookie: Vax Vobiscum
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--8v2dBNZEGogVEK1S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 03:53:51PM -0500, Sasha Levin wrote:
> On Mon, Dec 07, 2026 at 04:12:56PM +0000, Mark Brown wrote:
> >  	ret =3D drm_mode_config_create_initial_state(ddev);
> >  	if (ret)
> > -		goto err_msm_uninit;
> > +		goto err_destroy_event_threads;
>=20
> This leaves the irq installed. We're past msm_irq_install() here, and
> since cb59a53567c8 ("drm/msm: unwind msm_drm_kms_init() on failure")
> msm_drm_init() no longer calls msm_drm_kms_uninit() when this fails.
>=20
> I think it needs this on top (compile tested only), and the same when
> drm-msm gets merged into drm:

It looked like there was either a preexisting bug or some cleanup coming
in via some other path that wasn't immediately obvious from the context.

--8v2dBNZEGogVEK1S
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsX6LsACgkQJNaLcl1U
h9C4yQf+Loi4UiyGFmeEbon3LCuIKJk9usx4esGiDnwp6BuceguqUqJaMuY2mdDk
VhBVR1DgFs2FcdLg8OHsCaXfWoIrhNq7Nj4MmsNruOJAnwbhyIQPtS8C8VZzdVh0
rs2q9cbkvCYSCjzbT5Zv48kbfGWcGeYWfa+ZQ/dNLQutBI7xTKs6aENVtfg/6Cs4
cKuAk73UlzjvDrQyjbuacgUYwlmLNXoMLJ+bADFPVwt9Mdd6VyOU91Lo7Js2LWPj
JUnEJrzVd3Tr2Tq+LlPyDXuvRQ78pEBBpRC1pu17KxNyvB504gHA4IAg4lbRJRyI
oS8Q4XHBpIOws6xWhrDiKDWVWBKCSg==
=nLRq
-----END PGP SIGNATURE-----

--8v2dBNZEGogVEK1S--
