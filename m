Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F39E606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzoFVFe6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3F9410E938;
	Wed, 16 Dec 2026 12:50:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 832CC10E3A7;
 Wed, 16 Dec 2026 12:50:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4E9BB42D67;
 Wed, 16 Dec 2026 12:50:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D511F00936;
 Wed, 16 Dec 2026 12:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797425447;
 bh=Sqllj4PA1j09S3z6gLfIo4S4lvqwJqkAX9wD9Q6TUtY=;
 h=Date:From:To:Cc:Subject;
 b=gzoFVFe6Pyz+0ievj05rTvSeI0sZfmgnFAvUm5fgPBYQpel57uU1805OsMBhMLEB+
 khbDvLdfYCBwjyk5OyTIkn7cbnlpeAhKd0TmGVi1BxR+sNYrBem/8Zb3rAV3VSBKfa
 41tYAHwtX3TEsxhU3+BoNgEbqYsb0axoyhXE78wkex7DgRHX7JGEcxX+mFtZArMeLI
 gdQkMy2elpyDgD63F48LE4xdh+FyIXnCcgUw3TXUMXvyLqTGmOqlPloHrIbTtMXybO
 X57ci5LJ1M3Nt/4oyaISYTnoAJLFSpERrYEGBc4mQmrWKD67ujBRunw8CYFJNHhxU5
 2VrhSikhoAUUQ==
Date: Wed, 16 Dec 2026 12:50:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Simona Vetter <simona.vetter@ffwll.ch>,
 Intel Graphics <intel-gfx@lists.freedesktop.org>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Fixes tags need work in the drm-misc tree
Message-ID: <ayKJI4vaHkgelah4@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="WjerFrNtujzQCKGr"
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--WjerFrNtujzQCKGr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In commit

  d0fa875da6215 ("drm/msm/dp: validate modes against the trained link, not the sink's claim")

Fixes tag

  Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support"

has these problem(s):

  - Subject has leading but no trailing parentheses

--WjerFrNtujzQCKGr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiiSIACgkQJNaLcl1U
h9CqSgf/aOLiEx87YSmsUcLTAyUKxNvma2/659a8m2TaOxJTm05pq/efxhIR73Xg
waU92vvH0O6tkxSYSc/qI/JMMU9P/DtDDE0p4pHzw6/U3C5Z/fjZGlm6tfGZTr50
30mVvUEPpgwYft+r3Y3LRVGDusQQ/GVHEVQGgFssqlHcNnpig9DkJ9IStD/QP1ze
V2H46hZkM0PG+9kr5Xc2NZtx2mzGUqESPt9+QYrCvoQT6qg4f0Jepc+WuDU7cn5u
SgGxbEwq8YcqjbQKQvZcTo+BgC9umQNdrPS+MRyHtWyZ0LuVjPvqSec9O9X+UQTB
JnWOdHFTfXLuR6OuU2gB7pW30Wwtmg==
=PETr
-----END PGP SIGNATURE-----

--WjerFrNtujzQCKGr--
