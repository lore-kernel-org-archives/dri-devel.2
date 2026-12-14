Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94317606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR3esD12
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D70410F654;
	Mon, 14 Dec 2026 13:39:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0EBA10F668
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:39:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7EAC943A9C;
 Mon, 14 Dec 2026 13:39:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E09B1F00936;
 Mon, 14 Dec 2026 13:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797255557;
 bh=Awn5CbCZQCf7afZ5Dlcam+C1YyMjB8tyqPcP9fR1Kwc=;
 h=Date:From:To:Cc:Subject;
 b=DR3esD12e7WCcioiOIl3BWGq84EPaA6i7O5Bep4felqu8FTrHx7q4I4ul6Ge34jcR
 fT+gRaTh/dGFCuJU2RV54m3YJCoSYyXbodgT/H8BU1ozCP5Jr2ee9yeIXCg9tQaDib
 le3BvSP+1qRYsp6TLwhU6B4P56szORS5ZxtQZH6t6HPwbrakvPwRuPRzJxclvHYfLm
 09Wze8E6Fb+U5YjaF+xynxwgMdHcHsYnknkA3reywOemJXTRtmp2u7lPfIe8W876Jz
 e+h9SCv5fcvW6SNK6lqRr4nVyXzUEpCbT+SOSq4EoqC9awAZ9TAb9oSuo7LORxqq/I
 mt4IjivQZEd+A==
Date: Mon, 14 Dec 2026 13:39:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
 DRI <dri-devel@lists.freedesktop.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Fixes tags need work in the drm-tip tree
Message-ID: <ax_xgeFflRM-itiD@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="jv9iutYAcGc+tiXh"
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--jv9iutYAcGc+tiXh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In commit

  d0fa875da6215 ("drm/msm/dp: validate modes against the trained link, not the sink's claim")

Fixes tag

  Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support"

has these problem(s):

  - Subject has leading but no trailing parentheses

--jv9iutYAcGc+tiXh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8YEACgkQJNaLcl1U
h9DG2Qf7Bi/nPE2hXLj/qjJJg8GX02rl8PCbBc1uQwEeyeiSsAbeXB7jaYqjFLEb
GgHjcVJF4xh373gQf+J5wdTwfa9tBTVUyjfZym2yPTfNcYTHQEbYoUK7ar0nwmj7
ilV8C8zSOzniQla5q48XvShlrlp4oM1E2bspMxVg7nJi2ZrgJQoLB5T2OoAR29og
bsnBnP3MjhARqQyZgcPop2NJ1YJkO7Rq/IREgdzt6ZAdjZFIEmLYd5HXWgkxt2mG
6RZcVcTp3buXaTfDzrtCsNxPD3JaC9bdq2qRrizzLELPerPC3pvMH93Cx54xCSbG
Mn7P9rv6iTTRrfu7uv+2lYARO+Q3Rg==
=ysYN
-----END PGP SIGNATURE-----

--jv9iutYAcGc+tiXh--
