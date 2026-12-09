Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5EE606A338
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4X8lJ/t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A75A10E862;
	Wed,  9 Dec 2026 13:21:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C4F210E862
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 13:21:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7A7B7601C4;
 Wed,  9 Dec 2026 13:21:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29F11F0092B;
 Wed,  9 Dec 2026 13:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796822504;
 bh=/pb7gCJxFQiCYoB4EF74FZ/aTxbFu3Wluz9Fn2iLTAs=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=B4X8lJ/tjpagycjvn8W7w3QBFxLP5iTbuHD9RdBiHq84JnbbbQ7/VU6nktEro8zuE
 e/tY0upcgZuyonKimV64fdYgV/+FhKts5bLnVfNZNyXmCGgY+p0khmmbGlgeTA1ZbR
 1LMXjL2BcBH9WdXyBDcKaOzD3FoDqbHegmATvPhVoWb68enMMU/lcfMJ0MAV4VYebR
 21KG0IHoAcnsiMXQ5riPcHp2oyha2PiYlIxmnjZa4q9pj3tE0CedkBdoGEDS4vOiFX
 p+nnsm6vFK5T3JYjEIKi98AYyXMxsh8x9tnNmSSeFHDpBBg1j+OulW5jbtKDvK0873
 DAjIbLI12+nbg==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Markus Probst <markus.probst@posteo.de>, Danilo Krummrich
 <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka
 <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Uladzislau
 Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?=
 Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Christian Brauner
 <brauner@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Dave Ertman
 <david.m.ertman@intel.com>, Leon
 Romanovsky <leon@kernel.org>, Paul Moore <paul@paul-moore.com>, Serge
 Hallyn <sergeh@kernel.org>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan
 Kara <jack@suse.cz>, Igor Korotin <igor.korotin@linux.dev>, Viresh Kumar
 <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, Stephen Boyd
 <sboyd@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Krzysztof
 =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Pavel Tikhomirov
 <ptikhomirov@virtuozzo.com>, Michal Wilczynski <m.wilczynski@samsung.com>,
 Ira Weiny <iweiny@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Johan
 Hovold
 <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, Christian
 =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>, Dave Jiang
 <dave.jiang@intel.com>, Jason
 Gunthorpe <jgg@ziepe.ca>, Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang
 <zhiw@nvidia.com>, Jonathan Cameron <jic23@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 driver-core@lists.linux.dev, linux-block@vger.kernel.org,
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fsdevel@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org, Oliver
 Mangold <oliver.mangold@pm.me>, Viresh Kumar <viresh.kumar@linaro.org>, Uwe
 =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Subject: Re: [PATCH v22 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
In-Reply-To: <e4c77581b1c09f8e0c8be570283f653a2a7e2147.camel@posteo.de>
References: <20261116-unique-ref-v22-0-12029383206d@kernel.org>
 <20261116-unique-ref-v22-4-12029383206d@kernel.org>
 <e4c77581b1c09f8e0c8be570283f653a2a7e2147.camel@posteo.de>
Date: Wed, 09 Dec 2026 14:21:23 +0100
Message-ID: <87tskm4mjw.fsf@t14s.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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

Markus Probst <markus.probst@posteo.de> writes:

> On Mon, 2026-11-16 at 15:21 +0100, Andreas Hindborg wrote:
>> From: Oliver Mangold <oliver.mangold@pm.me>
>>=20
>> There are types where it may both be reference counted in some cases and
>> owned in others. For such types, obtaining an `ARef<T>` from a `&T` may =
be
>> unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
>>=20
>> Therefore, we split `AlwaysRefCounted` into `RefCounted` (which `ARef<T>`
>> would require) and a marker trait to indicate that the `&T` -> `ARef<T>`
>> conversion is sound for the type. A type that implements `Ownable` may
>> only implement the marker trait if it allows an `ARef<T>` to exist
>> together with an `Owned<T>`.
>>=20
>> - Rename `AlwaysRefCounted` to `RefCounted`.
>> - Add a new unsafe trait `AlwaysRefCounted`.
>> - Implement the new trait `AlwaysRefCounted` for the newly renamed
>>   `RefCounted` implementations. This leaves functionality of existing
>>   implementers of `AlwaysRefCounted` intact.
>>=20
>> Suggested-by: Alice Ryhl <aliceryhl@google.com>
>> Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
>> [ Andreas: Updated commit message, rebased on v7.4-rc2, converted new
>>   implementers, relaxed the `ForeignOwnable` bound for `ARef<T>`, updated
>>   safety comments. ]
>> Acked-by: Igor Korotin <igor.korotin.linux@gmail.com>
>> Acked-by: Danilo Krummrich <dakr@kernel.org>
>> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
>> Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
>> Acked-by: Uwe Kleine-K=C3=B6nig <ukleinek@kernel.org> # for pwm.rs
>
> I haven't unterstood yet what use case this has, so I am trusting the
> other ACKs here. Maybe a precise example would help?

There are types that may be both reference counted in some cases and
owned in others. For such types, obtaining an `ARef<T>` from a `&T` may
be unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.

For instance, in block we want to have both `Owned<Request<_>>` and
`ARef<Request<_>>`. The `Owned<_>` variant represents unique ownership
in this case, so it should not co-exist with the `ARef<_>` kind.

Before applying this patch, it is always possible to obtain an `ARef<T>`
when holding `&T`. As `Owned<T>` derefs to `&T`, without this change it
would be possible to obtain an `ARef<Request<_>>` while holding an
`Owned<Request<_>>` via the deref on the latter.

So we split up the trait to allow types that opt in on the `&Foo` ->
`ARef<Foo>` conversion, and types that do not. To do this, we rename
`AlwaysRefCounted` to `RefCounted` and add a new trait
`AlwaysRefCounted`. We then keep `impl<T: AlwaysRefCounted> From<&T> for
ARef<T>` for the new trait so that only types that implement both the
traits get the conversion.

Does that make sense?

Best regards,
Andreas Hindborg


