Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E132B606A327
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl+/nUld
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B6EE10E6F7;
	Wed,  9 Dec 2026 21:38:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D909710E6F7
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:37:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3530460E71;
 Wed,  9 Dec 2026 21:37:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACDA51F00A15;
 Wed,  9 Dec 2026 21:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796852274;
 bh=P51vS1u/m4VKokPB/QsOfKrLyeCzp0jBMtARP6U37es=;
 h=Subject:From:In-Reply-To:Date:Cc:References:To;
 b=Tl+/nUldAm6EGhnQHI/oPCn/66AkzAEnXkjV+0uPAsNZHp/Vn8BeP1m7xLpPMQ3I2
 OmrkPQvmLnErb6Zo/+xE5+L7aycXKTGbNQA1nLlMPyC8iQSsaURW8HxgqZwc7Vf8ci
 236gEtwGU3DS3f5ZEpx53MejXCi5LruR7LaP6kfqaID1oh8yu2V7ogJ4tx5YI8SCWK
 HBdHpspGomwv5WZOt2jgCjjbOqWwfTpRODvL1F82He102lY+Ls0rRhjxP7D/2bwrVk
 7EGrM2Mk7hjV3D20x6ETbW7m1gn3ghaj+/yG+EHbPAr9zzxPzI+CCBMFiFn57bkSlZ
 9/1HgLfMVS+rQ==
Received: from smtpclient.apple (localhost [127.0.0.1])
 by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id DAEBF69857B9;
 Wed,  9 Dec 2026 18:37:52 -0300 (-03)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
Date: Wed, 9 Dec 2026 18:37:42 -0300
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
 Fu Wei <wefu@redhat.com>,
 =?utf-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org,
 linux-clk@vger.kernel.org, rust-for-linux@vger.kernel.org,
 Boris Brezillon <boris.brezillon@collabora.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Content-Transfer-Encoding: quoted-printable
Message-Id: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
To: Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jerome,

> On 9 Dec 2026, at 18:31, Maurice Hieronymus <mhi@mailbox.org> wrote:
>=20
> On Wed Dec 9, 2026 at 7:58 PM CET, Daniel Almeida wrote:
>> Based on a patch by Maurice Hieronymus.
>=20
> Sorry, your question on v6 got lost in my inbox. I'm happy with the
> Co-developed-by, so feel free to restore it:
>=20
> Co-developed-by: Maurice Hieronymus <mhi@mailbox.org>
> Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
>=20
> If it goes in as is, the "Based on a patch by" line is fine with me =
too.
> Thanks for carrying this forward.
>=20
> Best,
> Maurice
>=20

Can you add this on apply? This version came out today, a newer version
would be spam imho.

Let me know.

=E2=80=94 Daniel=
