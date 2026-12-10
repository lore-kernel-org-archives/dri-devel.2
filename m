Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429E6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D9aTlfYI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A414B10ED47;
	Thu, 10 Dec 2026 15:32:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16A3F10ED21
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:32:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D679840B09;
 Thu, 10 Dec 2026 15:32:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D29A1F00936;
 Thu, 10 Dec 2026 15:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796916743;
 bh=45Wn9agWvb8YKHDmCDqUFlJLHSDYmIHwQvQb4YJu+ss=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=D9aTlfYI8zYuxc2m/czH4kLvyp/L0p1u9I1L8gEaYZmTqn5aqH+kkr5iWAeLKUxxa
 +eIYv+AuFa5Ph2ImsS1oF6Jxjm66SSw+RHwSE5KlRIHG2f+L6apOUIry7504YXB879
 gVT0G3ZAHnaXwhJ1HMwjHrX/Xb68eumok6zij8Vs9fBjhYzE1eSC5UD0PV7BPDc2re
 4ZFPUsb8FN8yXWa3QH1bH5KCJ/LD1g/+yIe5CF+5fKBMdMbT8l2NkQE9/kpHLxNdU5
 i6j5NtxJAZNzi3lgDFO5jYC4ZyNihDHzP0dW+ASDE8YXagBue+M//1vybrY1UdTZe7
 2GkyA/SDyCVnw==
Message-ID: <sashiko-outbox-261463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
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
Cc: "Philipp Stanner" <phasta@kernel.org>, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-serial@vger.kernel.org, "Oliver
 Mangold" <oliver.mangold@pm.me>, "Viresh Kumar" <viresh.kumar@linaro.org>,
 =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <ukleinek@kernel.org>,
 media-ci@linuxtv.org
In-Reply-To: <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
 <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:32:19 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rust: aref: safe RefCounted::inc_ref() breaks
  Ownable/RefCounted soundness
- [Low] rust: types: undisclosed AlwaysRefCounted and RefCounted
  re-export
- [Low] rust: docs: outdated AlwaysRefCounted references after
  RefCounted split
--

commit c1eb026fc5ea84565b165392c0d23813a058c56b
Author: Oliver Mangold <oliver.mangold@pm.me>

rust: rename `AlwaysRefCounted` to `RefCounted`

This commit splits AlwaysRefCounted into RefCounted (required by ARef<T>)
and a new AlwaysRefCounted: RefCounted marker trait (required by
From<&T> for ARef<T>), and updates existing implementers across the kernel
crate to implement both traits.

[ ... ]

> diff --git a/rust/kernel/sync/aref.rs b/rust/kernel/sync/aref.rs
> index 1876e40c76df4..6bc58aae38ed9 100644
> --- a/rust/kernel/sync/aref.rs
> +++ b/rust/kernel/sync/aref.rs

[ ... ]

> @@ -50,9 +48,8 @@
>  /// at least until matching decrements are performed.
>  ///
>  /// Implementers must also ensure that all instances are reference-count=
ed. (Otherwise they
> -/// won't be able to honour the requirement that [`AlwaysRefCounted::inc=
_ref`] keep the object
> -/// alive.)
> -pub unsafe trait AlwaysRefCounted {
> +/// won't be able to honour the requirement that [`RefCounted::inc_ref`]=
 keep the object alive.)
> +pub unsafe trait RefCounted {
>      /// Increments the reference count on the object.
>      fn inc_ref(&self);

[ ... ]

> +pub unsafe trait AlwaysRefCounted: RefCounted {}

[Severity: Medium]
Can safe code bypass AlwaysRefCounted by calling RefCounted::inc_ref() on a
&T dereferenced from Owned<T>?

Owned<T> implements Deref<Target =3D T>, so safe code can call
RefCounted::inc_ref(&*owned) even when T omits AlwaysRefCounted.  That can
trigger refcount_inc() on zero if owned instances are not refcounted, or
bump a refcount of 1 behind Owned<T>'s back, breaking uniqueness and leakin=
g.

RefCounted's safety comment also still requires all instances to be
reference-counted, preventing conditionally refcounted types from soundly
implementing it.  In addition, ARef::from_raw() is broadened to T: RefCount=
ed
without requiring that an ARef<T> may coexist with a live Owned<T>.

Generic code over T: RefCounted can therefore call b.inc_ref() and
ARef::from_raw(NonNull::from(b)) on &*owned while meeting every documented
precondition, creating an ARef<T> alongside an exclusive Owned<T> and
causing aliasing undefined behavior or a use-after-free.

Should RefCounted::inc_ref() be made unsafe (or gated on AlwaysRefCounted),
and should ARef::from_raw() document the Owned<T> coexistence precondition?

>  /// An owned reference to an always-reference-counted object.
>  ///
>  /// The object's reference count is automatically decremented when an in=
stance of [`ARef`] is
> @@ -80,7 +95,7 @@ pub unsafe trait AlwaysRefCounted {
>  ///
>  /// The pointer stored in `ptr` is non-null and valid for the lifetime o=
f the [`ARef`] instance. In
>  /// particular, the [`ARef`] instance owns an increment on the underlyin=
g object's reference count.
> -pub struct ARef<T: AlwaysRefCounted> {
> +pub struct ARef<T: RefCounted> {

[Severity: Low]
Should this doc comment and other stale AlwaysRefCounted references be
updated to match the new RefCounted bound?

ARef<T> now only requires T: RefCounted, not AlwaysRefCounted.  A few other
comments have the same mismatch:

- rust/kernel/device.rs (Device and Normal docs) and rust/kernel/drm/device=
.rs
  (Normal docs) still restrict only AlwaysRefCounted to Normal, whereas
  implementing RefCounted alone for a scoped DeviceContext would now allow
  an ARef<Device<Ctx>> to escape its scope.
- rust/kernel/drm/gem/mod.rs documents impl_aref_for_gem_obj! as implementi=
ng
  only RefCounted, omitting that it also implements AlwaysRefCounted.
- rust/kernel/pwm.rs (Chip::new()) still says ARef::from_raw() manages the
  pointer via AlwaysRefCounted.

[ ... ]

> diff --git a/rust/kernel/types.rs b/rust/kernel/types.rs
> index b23e1d60cdd65..f97b8ab6dad55 100644
> --- a/rust/kernel/types.rs
> +++ b/rust/kernel/types.rs
> @@ -18,9 +18,15 @@
>      ForLt, //
>  };
> =20
> -pub use crate::owned::{
> -    Ownable,
> -    Owned, //
> +pub use crate::{
> +    owned::{
> +        Ownable,
> +        Owned, //
> +    },
> +    sync::aref::{
> +        AlwaysRefCounted,
> +        RefCounted, //
> +    }, //
>  };

[Severity: Low]
Is this re-export of AlwaysRefCounted and RefCounted in kernel::types
intentional, or a leftover from a rebase?

Commit 79e25710e722 ("rust: types: remove temporary re-exports of ARef and
AlwaysRefCounted") removed these re-exports once in-tree users moved to
crate::sync::aref, and the commit message does not mention re-adding them
(nor is ARef re-exported).

Because of this re-export, eight modified files (including
rust/kernel/device.rs and rust/kernel/fs/file.rs) split their imports across
crate::sync::aref and crate::types, and rust/kernel/owned.rs links to
crate::types::RefCounted, while the remaining files use crate::sync::aref.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-unique-ref=
-v23-0-e0aaf7edc1b5@kernel.org?part=3D4
