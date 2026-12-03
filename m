Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B898606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f59aYGFc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2C5C11293E;
	Thu,  3 Dec 2026 14:38:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6251711295D
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:38:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D70C34550D;
 Thu,  3 Dec 2026 14:38:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D81A1F000C1;
 Thu,  3 Dec 2026 14:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796308720;
 bh=Pw868bEcsXbpvL9qDvIBW5CYMP/a/ScZCMi6oYefaM8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=f59aYGFcCM7GSUk6mm6hOkbIsT6he0vdJVAkD5SMR0TdOqlkDqkvoXCapPK+Zp9JK
 ZsxwFTfRiMkxWKzeO6H//1M213ev1klEubp+0Abj0FJtBzAg6bzYWpAcvBLKOfN6+C
 AX9PuXMkSsM7ETkjD9dg/CVstDwLplJM3cEac48IVv0uUQxG6z5SkjBNZvQ5NjaB1f
 OVwrUQtZPsFAHwiYVMZYIs0UqgGO7MVO2xfK52PIrDjtGIhTEYmt0kL+ugZAe9yEfS
 LmzcAZfz/Rl1gRecvj55bnEAORZnM2vkLpS5/cSLSo4/Bjl/eyc1+LWG0X4NFNWG2X
 USnvmgbVKx5KQ==
Date: Thu, 3 Dec 2026 15:38:38 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Alexandre Courbot <acourbot@nvidia.com>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, 
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
 John Hubbard <jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>, 
 Timur Tabi <ttabi@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>,
 nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
Message-ID: <axF-3kSu3JfPGDon@houat>
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com>
 <axF2hLqWs-uJhuDb@houat>
 <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="spjbj7nfba6k6zac"
Content-Disposition: inline
In-Reply-To: <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--spjbj7nfba6k6zac
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 03:32:42PM +0100, Miguel Ojeda wrote:
> On Thu, Dec 3, 2026 at 3:03=E2=80=AFPM Maxime Ripard <mripard@kernel.org>=
 wrote:
> >
> > It looks like you have a spurious comment here?
>=20
> It is a workaround to get `rustfmt` to do what we want, which avoids
> merge conflicts; please see:
>=20
>   https://docs.kernel.org/rust/coding-guidelines.html#imports
>=20
> (We are trying to get that feature stabilized in `rustfmt`; we may get
> it for the next Debian Stable; otherwise, the next one)
>=20
> I hope that helps!

Yeah, it does. Sorry for the noise :)

Maxime

--spjbj7nfba6k6zac
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaxF+7QAKCRAnX84Zoj2+
dr/dAX0VFFlf1fS4VbUdWIVD/gGuD02lkEWSUWbTFrxSEYmoTz7l74VZ/3cWEnlT
6JSbndsBfiApcCCQs1gZoZgYFSXR0J7IvmwzQ+WuY+xucR0IVM/0pEuLzCsvl+Fl
xSbV0tKjyQ==
=5ETU
-----END PGP SIGNATURE-----

--spjbj7nfba6k6zac--
