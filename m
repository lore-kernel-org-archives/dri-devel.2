Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304A3606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKWXLkqv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DB8810EB99;
	Fri, 11 Dec 2026 12:29:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4405410EC20
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:29:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 51300629A8;
 Fri, 11 Dec 2026 12:29:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E541F00A07;
 Fri, 11 Dec 2026 12:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796992174;
 bh=rDiWsW/nDGRq2ABueMxVJwYsWaU0a2g8hLcchFqopqM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=jKWXLkqvFTX19DAS6XDyfuXyEaLJIsE89v+V7CaG+CFRoiF56LhHBcyPwKQiCTEC9
 08WeSaa1KkXRsOL8ZE6c5HtrnwwwYHABXKjis51o02rtx3oVOB0yieGgPC/VMAo19r
 hT0MAn8y5WPSc50yPoQtjAoVypq60mFWLY1PAsdcwgHIQmYsXVow8FkCzyxApjf5Mp
 yIDEuB+1hyRvtz30Yn20JBkG4yfo9WBl7VXiqMREBZm8jK6MMG/shxU5bXaBgBKJEN
 6KmuHB6MQZW3BOaF3Jv48I47+2ACrsiQDBZbpIG9RuEDFbNeajOCSWWcqT1yrAJhhi
 utf47kRN/ZHdQ==
Date: Fri, 11 Dec 2026 12:29:29 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Pengpeng Hou <hppiscas@163.com>, Alex Deucher <alexander.deucher@amd.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
Message-ID: <93950756-11c7-47c7-9704-ae769cc32b1e@sirena.org.uk>
References: <axq3MliwtNjjHPNt@sirena.org.uk>
 <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
 <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
 <CAPM=9tykPADTCJCrEDgiSM7xU=4-yyk0TRhCuh6GMtvcyssM8Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="B4KpvMwS1NeRVpxU"
Content-Disposition: inline
In-Reply-To: <CAPM=9tykPADTCJCrEDgiSM7xU=4-yyk0TRhCuh6GMtvcyssM8Q@mail.gmail.com>
X-Cookie: Never trust an operating system.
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


--B4KpvMwS1NeRVpxU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 01:24:37PM +1000, Dave Airlie wrote:
> Ack for dropping the drm tree in favour of the drm-tip one.

Done.

--B4KpvMwS1NeRVpxU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb7KgACgkQJNaLcl1U
h9CbKwf8DQteV81QzLIJUFErcahAIy5WU+6RjieNKYxPwUAzZdS2Ds+LaJWOeZNi
FiIi3KmSHPn8lert+2kZ2UYoFXLeoH7p0aZLs2rnmz1qn5efTZo6jKcpctUYpOyQ
0qN/j/4AuDPtsX3O80s3OOU6whoGWUOT597L0sJZI+9R75I8gWHQvLcDMW/r6kr5
3lzwS47TX++VjKHwj+EvLk22cOdLYMXWXaLjtLuyIB19Fvx2ttMpE2Av21TJfbrX
GIDYKzfdiuG4bV7Sg6Nyif7xKY/iHoaRMrl1LNQ6Fodam1G2xtErkCbnVUchTMv1
fXpA0SfqG22vqmqPn+cMZl1dgWorCA==
=Fcog
-----END PGP SIGNATURE-----

--B4KpvMwS1NeRVpxU--
