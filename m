Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D6E606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RECdFZBG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A57A10E516;
	Mon,  7 Dec 2026 14:16:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80EB710E516
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:16:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B5D9E61213;
 Mon,  7 Dec 2026 14:16:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FA231F0093B;
 Mon,  7 Dec 2026 14:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796653009;
 bh=E9VsyNLlhp/RZlFYzkCPjxKKaA/vDxwF3CEoYCFM03U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RECdFZBG6lJEei7ndXd3upvEd/7inJTj+fyYZ7f4Phpcoa/dNeGLcPdXI0RZVIjPQ
 BG9NPeu93MTvqUJiIckWh6kYL6B4pSWKpcH/E4yoK0wWeQgCvEhs15w+DhR4tpUrHs
 AFdoqAF2BUyJAh7b75vMZ0TwZ3ANsxKdie5YTQz54Fx2GSftnaLXuFnpIIZsvJjEZp
 unb/P+AiuqBv5HQOVJeN8veDk0T1zMrsVqpcKJrc8pqS85bJMGeFoKWTGli6kD/ZqR
 oVqRg9c6X26yNcaw1ZuTXTNTuLZwLatCmoeNEn9eFikLelho5B2QU086enBq3RK1Hu
 xRWSKCSBCnbfA==
Message-ID: <sashiko-outbox-254222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rust: drm: gem: validate the object type when looking
 up a handle
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
References: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:16:48 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] rust: drm: gem: lookup_handle() check masks broken shmem
  ALLOC_OPS
- [Low] rust: drm: gem: missing #[inline] on is_valid_object() helpers
- [Low] rust: drm: gem: duplicated is_valid_object() body in gem and
  shmem
- [Low] rust: drm: gem: Fixes trailer cites c284d3e42338 instead of
  80df573af9ef
--

commit d5a5c3380ccdc394e3aa70bd1d203ff1129a331c
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

> rust: drm: gem: validate the object type when looking up a handle
>
> The GEM handle table belongs to a drm_file and can contain objects
> allocated by the C helpers as well as Rust objects. The shmem allocation
> operations expose drm_gem_shmem_dumb_create() and
> drm_gem_shmem_prime_import_sg_table(), which can create plain C shmem
> objects. Looking up such a handle and converting it to the driver's Rust
> object type interprets memory beyond the C allocation as Rust fields.
>
> Check the free callback before converting a lookup result to Self, and
> release the lookup reference if the object belongs to another
> implementation. Require both sealed IntoGEMObject implementations to
> provide this check and document the pointer validity requirement.
>
> The existing driver type constraints identify the Rust object type once
> the C helper objects have been excluded. Tyr currently has no caller of
> lookup_handle(), so this addresses soundness of the abstraction.
>
> Fixes: c284d3e42338 ("rust: drm: gem: Add GEM object abstraction")
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>

[Severity: Low]
Should the Fixes tag cite 80df573af9ef ("rust: drm: gem: shmem: Add DRM
shmem helper abstraction") instead of c284d3e42338 ("rust: drm: gem: Add
GEM object abstraction")?

Commit c284d3e42338 only added rust/kernel/drm/gem/mod.rs with all
ALLOC_OPS callbacks set to None, so C helpers could not insert plain C
GEM objects into a drm_file handle table.  The shmem callbacks were
introduced by 80df573af9ef.

> diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
> index 85657a39e1464..1749d080fef9f 100644
> --- a/rust/kernel/drm/gem/mod.rs
> +++ b/rust/kernel/drm/gem/mod.rs

[ ... ]

> @@ -168,6 +181,20 @@ unsafe fn from_raw<'a>(self_ptr: *mut bindings::drm_=
gem_object) -> &'a Self {
>          // function
>          unsafe { &*crate::container_of!(Opaque::cast_from(self_ptr), Obj=
ect<T, Ctx>, obj) }
>      }
> +
> +    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> boo=
l {
> +        // SAFETY: The caller guarantees that the object and its functio=
n table are valid.
> +        let funcs =3D unsafe { (*obj).funcs.as_ref() };
> +
> +        funcs.is_some_and(|funcs| {
> +            funcs.free.is_some_and(|free| {
> +                core::ptr::fn_addr_eq(
> +                    free,
> +                    Self::free_callback as unsafe extern "C" fn(*mut bin=
dings::drm_gem_object),
> +                )
> +            })
> +        })
> +    }
>  }

[Severity: Low]
This isn't a bug, but per the kernel Rust guidelines small functions in
kernel crate abstractions should be marked #[inline].  Both new
is_valid_object() implementations (here and in
rust/kernel/drm/gem/shmem.rs) omit #[inline].

[ ... ]

> @@ -207,12 +237,20 @@ fn lookup_handle<D, F>(file: &drm::File<F>, handle:=
 u32) -> Result<ARef<Self>>
>              return Err(ENOENT);
>          }
> =20
> +        // SAFETY: The lookup reference keeps the object and its immutab=
le function table alive.
> +        if !unsafe { Self::is_valid_object(ptr) } {
> +            // SAFETY: `drm_gem_object_lookup()` returned an owned refer=
ence.
> +            unsafe { bindings::drm_gem_object_put(ptr) };
> +            return Err(EINVAL);
> +        }

[Severity: Medium]
Does filtering bare C objects in lookup_handle() mask the root cause in
shmem::Object::ALLOC_OPS and leave a broken UAPI contract?

In rust/kernel/drm/gem/shmem.rs, Object::ALLOC_OPS wires
gem_prime_import_sg_table and dumb_create to C shmem helpers while leaving
gem_create_object as None.  Because gem_create_object is NULL,
__drm_gem_shmem_create() allocates bare C drm_gem_shmem_object instances.

With this check, DRM_IOCTL_PRIME_FD_TO_HANDLE (for foreign dma-bufs) and
DRM_IOCTL_MODE_CREATE_DUMB still succeed and return handles that fail with
EINVAL when passed to driver ioctls using lookup_handle(), while also
bypassing DriverObject::open() and DriverObject::close().

Setting dumb_create and gem_prime_import_sg_table to None in
shmem::Object::ALLOC_OPS until Rust-wrapped allocation is supported would
reject those ioctls at creation or import time instead of handing out
unusable handles, and would avoid needing is_valid_object().

[ ... ]

> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> index 24cb5343e0db9..e6d85874550f6 100644
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs
> @@ -380,6 +380,20 @@ unsafe fn from_raw<'a>(obj: *mut bindings::drm_gem_o=
bject) -> &'a Self {
>              &*container_of!(obj, Self, obj)
>          }
>      }
> +
> +    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> boo=
l {
> +        // SAFETY: The caller guarantees that the object and its functio=
n table are valid.
> +        let funcs =3D unsafe { (*obj).funcs.as_ref() };
> +
> +        funcs.is_some_and(|funcs| {
> +            funcs.free.is_some_and(|free| {
> +                core::ptr::fn_addr_eq(
> +                    free,
> +                    Self::free_callback as unsafe extern "C" fn(*mut bin=
dings::drm_gem_object),
> +                )
> +            })
> +        })
> +    }
>  }

[Severity: Low]
Can this duplicated is_valid_object() body be factored out?

This implementation is identical to Object::is_valid_object() in
rust/kernel/drm/gem/mod.rs.  Moving the unsafe (*obj).funcs check into a
single crate-private helper in gem/mod.rs (taking the expected free
callback) would avoid duplicating both the unsafe block and the check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-emailbox-r=
eview-0006-v1-1-71ac62a864d7@gmail.com?part=3D1
