Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E83F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=EfDtc/3I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACF0110F230;
	Mon, 30 Nov 2026 16:11:21 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E0BC10F230
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:11:16 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jdTXb37PJzKsY7;
 Mon, 30 Nov 2026 17:11:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; 
 t=1796055071; h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=W1ert315+IzEphz/8+r/FPEE1cTT5wLD3azhVyGAfcI=;
 b=EfDtc/3IcebdoLLY+DWJ0jSsjLxzbQRJ1OxV0S3scqFlZB3Cc0vwqsf1AQkUlMJpl4W5au
 Noy149d7IsLi3K+RpzCc3sAFw0BO8ajQo27fThET+r3X+JR/UlNaLThBUN2+MaAv4j+Qfd
 mZ7DgYYhRkRNFAYylUZMopzjf4TKKzxDM7TUIFNjcytrk92dLeNnpG9aDB0HtpNr8EvrMY
 +e3SNIlav6X8yZ+HYTeSQmNqRPUjmlKbP4AOUWfp7y/n9EASFkSAj26eRqEfeWuUcomdwP
 jTgZgFKRXYfQdKHPo+IdjS1fji46uJ0t/J8SV6yw79gsRWVDyzuqg8Q6/9Q8vw==
Message-ID: <53f1f00685326e496561467802c258136b1a316f.camel@mailbox.org>
Subject: Re: [PATCH 0/2] rust: dma_buf: add dma-fence signalling sections
From: Philipp Stanner <phasta@mailbox.org>
To: Danilo Krummrich <dakr@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, Sumit Semwal	
 <sumit.semwal@linaro.org>, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, Alice Ryhl
 <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng	
 <boqun@kernel.org>, =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg	 <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, Tamir
 Duberstein	 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?ISO-8859-1?Q?=D6zkan?=	 <work@onurozkan.dev>,
 linux-media@vger.kernel.org, 	dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, 	rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 17:11:06 +0100
In-Reply-To: <DN69Y3A64AJG.3SOFZ9ADV9HKS@kernel.org>
References: <20261127-dma-fence-signalling-v1-0-c44e8f4910ca@collabora.com>
 <DN6838W1WF2T.2FLQ4AOZX5B40@garyguo.net>
 <DN69MGXVNYTK.3QKU099BIJXHQ@kernel.org>
 <DN69Y3A64AJG.3SOFZ9ADV9HKS@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 45ea03fae8a99da2b51
X-MBO-RS-META: gj33uaqwgps3ogeposyf6kquintki94u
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
Reply-To: phasta@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-27 at 21:26 +0100, Danilo Krummrich wrote:
> On Fri Nov 27, 2026 at 9:11 PM CET, Danilo Krummrich wrote:
> > On Fri Nov 27, 2026 at 7:59 PM CET, Gary Guo wrote:
> > > Do you need it being a guard? You can do things like
> > >=20
> > > =C2=A0=C2=A0=C2=A0 let a =3D SignallingSection::begin();
> > > =C2=A0=C2=A0=C2=A0 let b =3D SignallingSection::begin();
> > > =C2=A0=C2=A0=C2=A0 drop(a);
> > > =C2=A0=C2=A0=C2=A0 drop(b);
> > >=20
> > > to break nesting. A closure-based approach wouldn't have this issue.
> >=20
> > I also think that a closure-based design would be better.
> >=20
> > Another nit, "signaling" is much more common in the kernel than "signal=
ling".
>=20
> Well, while this is true, the API already inconsistent about this in exac=
tly the
> functions you are abstracting here, so nevermind. :)

I try to go for signaling with one l in all code that I write. Maybe we
can agree on that style.
