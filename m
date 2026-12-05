Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A36606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qdsczsi7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E16F10E09D;
	Sat,  5 Dec 2026 13:33:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2567510E09D
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:33:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E129445C82;
 Sat,  5 Dec 2026 13:33:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939E91F00A2E;
 Sat,  5 Dec 2026 13:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796477627;
 bh=ihLT9KbeWJH54YB/Wmu9wOSnF3fZjlaDEvputsiFDT4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Qdsczsi7fs9YNl751q1crZ4iu+gGg3lSKTxbksUtLQMnWvh7/jK1woboL7be/SUOP
 gCKgs0uUpDtX/kqunzNm2Gc/F78XyMU83MhPQF3znmMKf1tcQWr7J3ecVdSx1i8QV1
 RNoZOcF02iHRPOdOfCOhjHiV84/5XrysLuz0IxEW5vm1yRLg/uknYQUuLv5Pv38fuy
 TlgOOEEG1e710vd5lsizaDGULk+PJdoi/4ERBS4VlpA7JqCRjaQw6tfwd2T+sDoFU5
 VKTA0FF8iRywbgM58sooH/xkM8ttlp2hFlKU117zpVoKpkj/yR/GAvmWgwqiAcOEpQ
 3ByBDUqbtjmPw==
Message-ID: <sashiko-outbox-251579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
To: "Janne Grunau" <j@jannau.net>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>, =?utf-8?b?Qmo=?=
 =?utf-8?b?w7ZybiBSb3kgQmFyb24=?= <bjorn3_gh@protonmail.com>,
 "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Lyude Paul" <lyude@redhat.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev,
 stable+noautosel@kernel.org, "Deborah
 Brouwer" <deborah.brouwer@collabora.com>, media-ci@linuxtv.org
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-5-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
 <20261205-rust-drm-gem-shmem-imported-sgt-v4-5-f6ccbdafbb76@jannau.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 13:33:46 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rust: drm: shmem: narrowed provenance in
  prime_import_sg_table_callback()
- [Low] rust: drm: shmem: no INVARIANT comment in
  prime_import_sg_table_callback()
--

commit 93fbf9fffcbe36057059749efd20c7a4b1a389f5
Author: Janne Grunau <j@jannau.net>

rust: drm: gem: shmem: Implement prime_import_sg_table callback

This commit implements a Rust gem_prime_import_sg_table callback for
shmem GEM objects to avoid C-side object allocation and teardown, and
adds a create_imported() constructor to DriverObject for Nova, Tyr, and
the KUnit test driver.

Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-alicer=
yhl@google.com/

> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> index 41f31adb23717..e0af54eb36564 100644
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs

[ ... ]

> @@ -346,6 +347,67 @@ pub fn new(
>          Ok(obj)
>      }
> =20
> +    /// Create a new shmem GEM object from another driver's scatter/gath=
er table of pinned pages.
> +    ///
> +    /// This is a Rust re-implemetation of `drm_gem_shmem_prime_import_s=
g_table()` to avoid
> +    /// creating and destroying `Self` in C code.
> +    /// This function imports a scatter/gather table exported via DMA-BU=
F by another driver.
> +    /// It should be only called via the &drm_driver.gem_prime_import_sg=
_table callback.
> +    extern "C" fn prime_import_sg_table_callback(
> +        raw_dev: *mut bindings::drm_device,
> +        raw_attach: *mut bindings::dma_buf_attachment,
> +        raw_sgt: *mut bindings::sg_table,
> +    ) -> *mut bindings::drm_gem_object {

[ ... ]

> +        let new: Pin<KBox<Self>> =3D match KBox::try_pin_init(
> +            try_pin_init!(Self {
> +                obj <- Opaque::init_zeroed(),
> +                parent_resv_obj: None,
> +                sgt_res: ManuallyDrop::new(SetOnce::new()),
> +                sgt_lock <- new_mutex!(()),
> +                inner <- T::create_imported(dev, size),
> +            }),
> +            GFP_KERNEL,
> +        ) {
> +            Ok(new) =3D> new,
> +            Err(e) =3D> return e.to_ptr(),
> +        };

[Severity: Low]
Object<T> documents an "# Invariants" section covering the initialized
drm_gem_shmem_object and the imported sgt field.  Per the kernel Rust
coding guidelines, should constructing Self here carry an // INVARIANT:
comment explaining how those invariants are satisfied?

[ ... ]

> +        // SAFETY: We never move out of `self`. Ownership of the allocat=
ion is transferred to the
> +        // C side.
> +        let new =3D KBox::into_raw(unsafe { Pin::into_inner_unchecked(ne=
w) });
> +
> +        // SAFETY: `new` was just produced by `KBox::into_raw` and so is=
 a valid pointer to an
> +        // initialized `Self`. `obj.base` is the embedded `drm_gem_objec=
t` the caller expects.
> +        unsafe { &raw mut (*(*new).obj.get()).base }
> +    }

[Severity: Medium]
Does (*new).obj.get() narrow pointer provenance to the obj field here?

Opaque::get() takes &self, so (*new).obj.get() creates a temporary
shared reference restricted to the obj subobject.  When C later passes
the returned pointer to Object::free_callback(), container_of! accesses
sibling fields and frees the full Object<T> via KBox::from_raw().

Under Rust's aliasing models that is undefined behavior.  Using
&raw mut (*Opaque::cast_into(&raw const (*new).obj)).base avoids the
intermediate reference and preserves the full allocation provenance.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-rust-drm-g=
em-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net?part=3D5
