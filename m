Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4AC606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=itx.no header.i=@itx.no header.a=rsa-sha256 header.s=mx.itx.no header.b=FGr4cU/v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79B0411292C;
	Thu, 10 Dec 2026 09:36:13 +0000 (UTC)
Received: from mx.itxnorge.no (itx-kvm-14.itxnorge.no [91.189.121.228])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1828A11270C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:54:40 +0000 (UTC)
Message-ID: <514652b0e449672aaea72d62287a75e8d1bd024a.camel@itx.no>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=itx.no; s=mx.itx.no;
 t=1796853278;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=a0QQVR1KA3Mo1itiO8swYrzs+tTXzrdpaMQ/Pxf89eg=;
 b=FGr4cU/vpgVMRxXV5oVbU1u/HD+grsgQBM0pf60ZFlnsuqGIozOvZUZ6YaInLWcbSHs2V8
 O6o/lRA7u75FHTlmOK8w4gwhdOzaZIS5ZW1C67RasYkV6hH1ZaxP1P9zx0EUwtIGqM9Oog
 0bXoAteX+R2PxCDb6rWY9DZUpU90Nog=
Subject: Re: [PATCH] fbdev: atyfb: Fix the pcim_request_region() check
From: Stian Halseth <stian@itx.no>
To: Helge Deller <deller@gmx.de>, Shixiong Ou <oushixiong@kylinos.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:54:36 +0100
In-Reply-To: <0d2a0a92-41ba-4f71-a861-9a32db4433ea@gmx.de>
References: <20261129222747.499487-1-stian@itx.no>
 <0d2a0a92-41ba-4f71-a861-9a32db4433ea@gmx.de>
Content-Type: multipart/signed; micalg="pgp-sha512";
 protocol="application/pgp-signature"; boundary="=-mKkoCgyJNriXsbqy9oGX"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--=-mKkoCgyJNriXsbqy9oGX
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi Helge,


On Wed, 2026-12-09 at 16:59 +0100, Helge Deller wrote:
>=20
> > aty128fb has the same inverted check twice, from e36aa3669e0f
> > ("fbdev: aty128fb: Convert to managed PCI and ioremap API"). I have no
> > Rage 128 to test a fix on, so it is not part of this patch.
> Do you (or Shixiong Ou) nevertheless mind sending a patch fixing this?
>=20

Not at all, it's on its way. I can only compile-test it though, as I have n=
o Rage 128.

/Stian

--=-mKkoCgyJNriXsbqy9oGX
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTK1ph9OaYoND1R57zoeAEuJe36VgUCaxnOHAAKCRDoeAEuJe36
VuGaAP43OEga7Olr6fes6zoRyNXFjNGpTY9gCTK5CSMqTroURwEAniPc6rWp2Iao
tCfB+lkbxLYtMt8cFyEf1k1e2vc9FwM=
=saoc
-----END PGP SIGNATURE-----

--=-mKkoCgyJNriXsbqy9oGX--
