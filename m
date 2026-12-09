Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD60606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osg8ys4+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3234A10ECB8;
	Wed,  9 Dec 2026 21:31:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9389B10ECB8
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:31:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with UTF8SMTP id BEB2560E62;
 Wed,  9 Dec 2026 21:31:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9850B1F00936;
 Wed,  9 Dec 2026 21:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796851908;
 bh=NfDRpPE6F0nzavgxhziuZ5hlC5ZbVWcHUO91NDc4DNk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Osg8ys4+U/4oahpxkp8FP3DbQn/SFFKLIM6Eec/CSGFTxN8+GPbPQ/e0uku6tp4+z
 G/Wj1rJRiaT0YtQCi3vnql+3L7tX0XBu1gLGqpMtjNVLLBHp3Vik14LSFcOMpBOoUy
 21Lazd+JCFpsAal0YmKv6A4F+0rKYf6Bb59xn7Qs/zk/sH14E6Sp0JMi5uU/UPhQRV
 G9MpByFcwocC7dk1eqCPwTZRhxlmC/7OXzOya/NxAsLAqN+HYHLQknHXl/9XR8LbPg
 9kH+3htrdIK6p0LCiO6IvVoe3lTrIRGKTiLi4swgIqP9+OejhwWoJHEM5Upe6p30Ru
 rWlTjfbYSgZ9g==
Date: Wed, 9 Dec 2026 22:31:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, Drew Fustini <fustini@kernel.org>,
 Guo Ren <guoren@kernel.org>, 
 Fu Wei <wefu@redhat.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org,
 linux-clk@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Boris Brezillon <boris.brezillon@collabora.com>,
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 Maurice Hieronymus <mhi@mailbox.org>
Subject: Re: [PATCH v6 0/7] Clk improvements
Message-ID: <axnIcLTCWlAEI06O@monoceros>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
 <179682705202.3916230.191731446262150517.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="4rvog7lz4i5zfsvq"
Content-Disposition: inline
In-Reply-To: <179682705202.3916230.191731446262150517.b4-reply@b4>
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


--4rvog7lz4i5zfsvq
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v6 0/7] Clk improvements
MIME-Version: 1.0

Hey Jerome,

On Wed, Dec 09, 2026 at 03:37:32PM +0100, Jerome Brunet wrote:
> Daniel, would you mind resending without devres and pwm change please ?
> I'd prefer to apply the series as whole, with its cover letter.

If you provide a stable branch (or tag), I'll merge that into the PWM
tree and apply the pwm patch on top. Otherwise I'd appreciate a ping
when the preconditions for the PWM patch landed.

Best regards
Uwe

--4rvog7lz4i5zfsvq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZyL4ACgkQj4D7WH0S
/k58HQgAthFKWhCTw62AWYb4dZv9YRcGgsQOUldpPAdpC7OVk/u9ySo4xVAmrBmL
g1tBOteocMW5BsGSRDQV59I/RUT3hnCn07KR/ZUzqUGUVV+iRwNze4VRSFw8G2Zk
MqNopRpJ6amBERaO9Y+l/p1WtLxvYBekciORtsPxylZ7gYd48gwHeJJ4IrIVh8NL
wgGpa4aradxBq9FzHQm+KbmSYZ84zAPDIGvwv7CVS4G3cdpR9B3nP1Gq9UaCFBfw
kBhuv6/5Xv+WX/SwLYfZhPIs7ZyMLZZKnaQRmHDtF71WA9AqR6fPdnVS2jf0HHUw
AspPATEvz3+FJ3m9qnwwqXxVClTiTg==
=ZHnB
-----END PGP SIGNATURE-----

--4rvog7lz4i5zfsvq--
