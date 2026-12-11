Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5087B606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyA2pDMr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE0EB10E3C8;
	Fri, 11 Dec 2026 14:27:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B28C10E3A9;
 Fri, 11 Dec 2026 14:27:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4491A409F4;
 Fri, 11 Dec 2026 14:27:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655C61F01562;
 Fri, 11 Dec 2026 14:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796999236;
 bh=up7byUqDCDBpxl5eXGvIECJD8ERVJSYX79qjuTYhmIE=;
 h=Date:From:To:Cc:Subject;
 b=HyA2pDMrznFwjMaT4LIrNpmatEkx1rT83tFmC7uHHcsCcp8RCJ7ydABLGTx1/Hy6Y
 u1u4B30gTlLvRWZHEvOCd6S/rDhXY50OiZTH3y8nlzg9RX1eS26jcUYfhU2fQjrHu7
 4qj9YeVQAD57syB/mOXl6eyv+ZsehjmLld1gbazb+79WOZr0W9bBATUybdPI3Xb+Md
 oyfkX08zh63bI1ZYhdoJzP//nTx6qb0E+mCMxx+kn3KvWKzVxZ/VGKwTlV2JRCCe8L
 DHV8aK/J6rsVp9jkEHOqkP/C4UZS51atdsKi549YDpGkokebDJ4VtifwhcVywFFS/f
 Ofdx3XYwsx2AA==
Date: Fri, 11 Dec 2026 14:27:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Simona Vetter <simona.vetter@ffwll.ch>,
 Intel Graphics <intel-gfx@lists.freedesktop.org>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>
Subject: linux-next: manual merge of the drm-misc tree with the drm-tip tree
Message-ID: <axwIP0A7v7biPx2L@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="mxrxKClNFsG+Vlxs"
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--mxrxKClNFsG+Vlxs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm-misc tree got a conflict in:

  drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c

between commit:

  8a855474bcd37 ("drm/nouveau: leave GSP-capable GPUs to nova-core when req=
uested")

=66rom the drm-tip tree and commit:

  8696a6fe5987a ("drm/nouveau/mmu: Set cpu_coherent flag at runtime for Teg=
ra")

=66rom the drm-misc tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
index 7e0127ff415f0,96f66285555f2..0000000000000
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/pci.c
@@@ -1692,8 -1691,9 +1691,9 @@@ nvkm_device_pci_new(struct pci_dev *pci
  		pci_disable_device(pci_dev);
  		return -ENOMEM;
  	}
 -	*pdevice =3D &pdev->device;
  	pdev->pdev =3D pci_dev;
 +	pdev->bind_gsp =3D bind_gsp;
+ 	pdev->device.cpu_coherent =3D !IS_ENABLED(CONFIG_ARM);
 =20
  	ret =3D nvkm_device_ctor(&nvkm_device_pci_func, quirk, &pci_dev->dev,
  			       pci_is_pcie(pci_dev) ? NVKM_DEVICE_PCIE :

--mxrxKClNFsG+Vlxs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscCD8ACgkQJNaLcl1U
h9CbAAf/Tko3niTOGRTeTc+Kg18qSeyxdNoOJyZiTB+TQPA2+dZI1RITxd8l6I/L
Xs+2Pc8YbGJuIXHF95vgRJdOJbAvqmEnAq1dnQqLRpKbAsm5z5QDr2AZJvtkFrux
UjUf2hYPvOXF4IyVUxXiuLB/JYC2M3MtaTV0Sd6ZgXjYhnYWUJO5w+W4RBw7zra+
gE1RbKsS8t/S9HogCsCwJG5+YNd9Jua8nL37qCmQjMY/hm6TFW2mM0BZS4B1/2Ph
wWzbjtmQ48BT01FlsivbwnY3F+pMUp2kOTCPdBLsMJgf8UxWw8TgWOHh7kR/CC5X
SIHBaEgM7lLpORxwZ2JSWglYsjSumQ==
=GFfE
-----END PGP SIGNATURE-----

--mxrxKClNFsG+Vlxs--
