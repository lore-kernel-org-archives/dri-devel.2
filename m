Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D4D606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMAoBpGb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D67B1127D8;
	Wed, 16 Dec 2026 11:50:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E2951127CB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:49:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 837C16261E;
 Wed, 16 Dec 2026 11:49:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C24D1F00936;
 Wed, 16 Dec 2026 11:49:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797421797;
 bh=WJRt8Bny91zVlRCuuN2bbH2NsEynv1rhAtK341Uyz2U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZMAoBpGbO/+LAxdppk/OuHSmFigD8FLJmmpI49E9IaGTt6ZxAdCxyK7ExsDF/pcOS
 7SfXswdlA8645Xar2eEXxjiga6VOu4RTTExbzhtCZnHbgPEul9GNdmsQ0ySQZbQlck
 IG3dcxvhqT0K+yjOsI2pDF5QTwtRag2JZWZ2EMSUVnL1hZCedKXZf+645vJHAfT9VS
 TpjCzgpRH+4DsqDMwvALCPzCHtueEihlJMf4ifk4V38LJha0CdLKyrImH/v4CXzUFu
 9Mn+P+sD5iA8kpOiOAlWIOElpiSd90+1p/RTjXqukv1tTX4kEu/gh9LmWjA2udL7Jm
 DVWPLUifdR7yA==
Message-ID: <sashiko-outbox-272935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 2/5] rust: types: add Ownable/Owned types
To: "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Danilo Krummrich" <dakr@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Gary Guo" <gary@garyguo.net>, 
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir
 Duberstein" <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>,
 "Lyude Paul" <lyude@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Christian Brauner" <brauner@kernel.org>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Dave Ertman" <david.m.ertman@intel.com>,
 "Leon
 Romanovsky" <leon@kernel.org>, "Paul Moore" <paul@paul-moore.com>, "Serge
 Hallyn" <sergeh@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Igor Korotin" <igor.korotin@linux.dev>, "Viresh
 Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>,
 "Michal Wilczynski" <m.wilczynski@samsung.com>, "Ira
 Weiny" <iweiny@kernel.org>, "Matthew Brost" <matthew.brost@intel.com>,
 =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>, "Johan
 Hovold" <johan@kernel.org>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Saeed
 Mahameed" <saeedm@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Jonathan
 Cameron" <jic23@kernel.org>, "Markus Probst" <markus.probst@posteo.de>
Cc: "Philipp Stanner" <phasta@kernel.org>,
 "Oliver Mangold" <oliver.mangold@pm.me>, 
 =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>,
 =?utf-8?b?QmVub8OudCBkdSBHYXJyZWF1?= <benoit@dugarreau.fr>, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, "Asahi
 Lina" <lina+kernel@asahilina.net>, media-ci@linuxtv.org
In-Reply-To: <20261215-unique-ref-v24-2-ceae387e3f20@kernel.org>
References: <20261215-unique-ref-v24-0-ceae387e3f20@kernel.org>
 <20261215-unique-ref-v24-2-ceae387e3f20@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:49:54 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rust: owned: Owned<T> covariance allows UAF with coexisting
  references
--

commit f57cebe8df25d3673e8abff950d8f2557598e49b
Author: Asahi Lina <lina+kernel@asahilina.net>

rust: types: add Ownable/Owned types

This commit introduces the Ownable trait and Owned<T> unique owning pointer
type in rust/kernel/owned.rs and re-exports them from kernel::types.

Link: https://lore.kernel.org/all/20250202-rust-page-v1-1-e3170d7fe55e@asah=
ilina.net/

> diff --git a/rust/kernel/owned.rs b/rust/kernel/owned.rs
> new file mode 100644
> index 0000000000000..ce36322ee5d25
> --- /dev/null
> +++ b/rust/kernel/owned.rs
> @@ -0,0 +1,268 @@

[ ... ]

> +pub struct Owned<T: Ownable> {
> +    ptr: NonNull<T>,
> +}

[Severity: Medium]
Can Owned<T> being covariant in T allow a use-after-free in safe Rust when
coexisting references such as ARef<T> are permitted?

Because Owned<T> holds only NonNull<T>, it is covariant in T.  Ownable
allows a !Unpin type T to coexist with other handles like ARef<T> without
requiring T to be invariant, while Owned::as_pin_mut() hands out
Pin<&mut T> to safe code.

Consider a covariant !Unpin type Foo<'a> that allows ARef<Foo<'a>> to
coexist with Owned<Foo<'a>>, stores a &'a u8 via Pin<&mut Self>, and reads
Option<&'a u8> via &Self.

From a valid pair of Owned<Foo<'static>> and ARef<Foo<'static>>, safe code
can coerce the Owned handle to Owned<Foo<'local>>, store a reference to a
stack local through as_pin_mut(), and read it back via the ARef as
&'static u8 after the local leaves scope.

Making Owned<T> invariant in T (for example with PhantomData<*mut T>,
matching UnsafePinned<T>) or requiring T to be invariant whenever
coexisting references are allowed would close this soundness hole.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-unique-ref=
-v24-0-ceae387e3f20@kernel.org?part=3D2
