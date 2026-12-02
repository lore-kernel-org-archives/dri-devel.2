Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB9F606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGpfS0Kx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C38381121DB;
	Wed,  2 Dec 2026 13:17:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39E6E1121DB;
 Wed,  2 Dec 2026 13:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B2B7D61F8B;
 Wed,  2 Dec 2026 13:17:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE721F00896;
 Wed,  2 Dec 2026 13:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796217422;
 bh=OvU0eglD0yQGQca3FiwSlOWOhnAqN5d+RgTaoZgEl0M=;
 h=Date:From:To:Cc:Subject;
 b=XGpfS0KxWs5wy+hr/4gBKaZj1g/fMuM4OFngM35UAMhnEYMz36nfOpdtuxOydiZX5
 8sc/d+GfbFKuJq+EQy4CefvwqzwVkdhrnvVW6tkyd11BKuZF9G0AsEpPm00TCPTIB3
 pzu3PNmsWwt867jIs+lZ8FQb1tUUD5+3yYWdrH0F4gnMoFmlOc2VC95oVwz+AtffXi
 3Ijn8mq25Y0ZLA/2cszdyeGl2ZDI3xFsYFgOMqLUkt1/TKN9AKaIgq1FBHX5pgX2hq
 /0apOml6AL7k3sSxn9ymd2an4dP8EmzqbvQKtUpTVGwj0x5IQBSbuB8IWliCYGajHm
 /7msfo5/r1qqg==
Date: Wed, 2 Dec 2026 13:16:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>
Cc: Intel Graphics <intel-gfx@lists.freedesktop.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Osama Abdelkader <osama.abdelkader@gmail.com>,
 Simona Vetter <simona.vetter@ffwll.ch>, Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: linux-next: manual merge of the drm tree with the drm-misc-fixes tree
Message-ID: <axAaSgBp9AknfglS@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Mf0MDIPFFHpR9K7G"
Content-Disposition: inline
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Mf0MDIPFFHpR9K7G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm tree got a conflict in:

  drivers/gpu/drm/panel/panel-raydium-rm68200.c

between commit:

  69623df21da0b ("drm/panel: raydium-rm68200: Set prepare_prev_first")

=66rom the drm-misc-fixes tree and commit:

  9ebe0565cf49d ("drm/panel: Use managed helpers in Novatek and Raydium pan=
els")

=66rom the drm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/gpu/drm/panel/panel-raydium-rm68200.c
index cc87f587ca78f,07de94ee45606..0000000000000
--- a/drivers/gpu/drm/panel/panel-raydium-rm68200.c
+++ b/drivers/gpu/drm/panel/panel-raydium-rm68200.c
@@@ -360,14 -343,13 +343,15 @@@ static int rm68200_probe(struct mipi_ds
  	if (ret)
  		return ret;
 =20
 +	ctx->panel.prepare_prev_first =3D true;
 +
- 	drm_panel_add(&ctx->panel);
+ 	ret =3D devm_drm_panel_add(dev, &ctx->panel);
+ 	if (ret)
+ 		return ret;
 =20
- 	ret =3D mipi_dsi_attach(dsi);
+ 	ret =3D devm_mipi_dsi_attach(dev, dsi);
  	if (ret < 0) {
  		dev_err(dev, "mipi_dsi_attach() failed: %d\n", ret);
- 		drm_panel_remove(&ctx->panel);
  		return ret;
  	}
 =20

--Mf0MDIPFFHpR9K7G
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQGkkACgkQJNaLcl1U
h9AXIAf+PIOHFUK36epYyphjqvZlP9+YywDcwqNF8hSd4Nh+Rb68EpQLM3k0yCUt
LcsLwyVO+f3JyEFAsqZrMeJ6Y0ec/YR8Sepfd3iTHgwbd7aj+bHS3GbgKzcTScWM
vYctkP46t31smooeoDqkkLFmsSM8ErlRwvXsboPdjbdtegtbaylqcVFZ5CIElbWW
wzQjyJ1905u7pjy5TFLWhKYUgxTazXgNQxNwbhuxReCsvHCh3axuebQCBLdTLIJ3
zF+jaqjtI3Neg6kHv1uMATtFmW+2XoINNM3q14hUvqK3TJBl30XuDgInyzJfhvuH
XuivdX2sQ6eObehoTDH+y2mNS3J0uQ==
=YLGm
-----END PGP SIGNATURE-----

--Mf0MDIPFFHpR9K7G--
