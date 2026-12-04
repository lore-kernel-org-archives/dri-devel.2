Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B849D606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKDbjr60
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3110D10E745;
	Fri,  4 Dec 2026 11:49:24 +0000 (UTC)
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB427112F25
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:49:17 +0000 (UTC)
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-c5274877dc9so5918466b.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 03:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796384956; x=1796989756;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
 b=gKDbjr608ddQkQnTanbogEQ+0hQV6iSar/Yc06uc/47i1HoSqKuBetvMyJAVBOVZcV
 VwYsIlGg6XfQDo0e6YkrGYDatXAqI2Wu+ZUJmPfxM4Fmul+0+UJycf079isCdgPtnAvb
 /ZBJ31n7waUXivKSClfFfVBBpC9WA4g0Bto9Vh8k8e6KTe2jQtdILyt8vX35ORLpFQ9s
 +0wEL7tR84O1GBIe86sPOYEAd1oY4mcgK+HpIB4apuhdkvWdr1dEfmP8qIVXiAfWqZmj
 3GmWclashrF6q/vdPb26aio2tiDBCgZdfF8Oo7AlTmkkDu1uVi6VyWb/QLyeMGymdPYa
 qQUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384956; x=1796989756;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
 b=oZbq53dVTM+pJjg7qEHQCgLHkdSccWxP71U8ztZMpi4nW32fbYQQ26Ehcw6mfAfgR/
 84NZo+XeXuZwiPBeKdXlanTVLyIERJMQYdb1BfsTpuaP2Y1+bZfJZAfU+w2934JilV9U
 /eQgXw37iaSK2fQYdvjYwK1yZkBLrZGe574XhvUxbpj1CUHW232d53kbUuq0Cw1g9/PH
 d9VUnCiK2EFTiVANMcrwwDStttt0bHkVyfYUBrpanfklDhVHP4kMTDNYwfh8fMsi1drA
 Tbihmy33MNX7tvxzS4fX1orIhKXevvfztbwaFGX6nWM1HyP6z31KKfLKpGstPgHzLs1V
 CD8g==
X-Forwarded-Encrypted: i=1;
 AL+hErG+DLsYOwEGKLwWPNZAJIvmnJxmVpIT2Vt6e9speepDrFd+VPNUs+gkY0Nch3Cciy5VJlXY8xBs07w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/g0qF3Gm+78HxLp41HrjliqggR8DKuuxDrF7tUDy+Zh+s8lqMf
 mIX7ss8oskHja2+MMLFULYa11B+RnVCCxmFkFvj5NjHzdkqaEk1EYbhxKk/SYgV3j99/tea2I1q
 ev/mwVpJy49X7nJxE1g==
X-Received: from ejvi3.prod.google.com ([2002:a17:906:4ec3:b0:c51:a9b5:4329])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:86aa:b0:c51:24a3:208 with SMTP id
 a640c23a62f3a-c5262473941mr116140966b.9.1796384956076; 
 Fri, 04 Dec 2026 03:49:16 -0800 (PST)
Date: Fri,  4 Dec 2026 11:49:14 +0000
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204114914.2151379-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
From: Alice Ryhl <aliceryhl@google.com>
To: Janne Grunau <j@jannau.net>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 "=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>,
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:14:09AM +0100, Janne Grunau wrote:
> GEM shmem objects imported through gem_prime_import_sg_table wrapping
> drm_gem_shmem_prime_import_sg_table() do not own their SG table.
> SGTableMap::drop() must not free it since it will be freed on exporter
> side once the DMAbuf is not used anymore.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_table()")
> Cc: stable+noautosel@kernel.org # no in-tree users
> Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Janne Grunau <j@jannau.net>

The code change itself looks good to me. Could we also update the
`# Invariants` and doc comments on `Object<T>` and `SGTableMap<T>` to
document imported objects? Something along the lines of:

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -98,6 +98,11 @@
 ///
 /// - `obj` contains a valid initialized `struct drm_gem_shmem_object` for the lifetime of this
 ///   object.
+/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was initialized at import time to a
+///   valid, pinned, DMA-mapped `struct sg_table` that remains valid and unmodified until
+///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in `free_callback`.
+/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is owned by `sgt_res` (initialized
+///   at most once by `SGTableMap::new()` and unmapped/freed when `SGTableMap` is dropped).
 #[repr(C)]
 #[pin_data]
 pub struct Object<T: DriverObject> {
@@ -105,7 +110,8 @@
     obj: Opaque<bindings::drm_gem_shmem_object>,
     /// Parent object that owns this object's DMA reservation object.
     parent_resv_obj: Option<ARef<Object<T>>>,
-    /// Devres object for unmapping any SGTable on driver-unbind.
+    /// Devres object revoking SGTable access on driver-unbind (and unmapping it for non-imported
+    /// objects).
     sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
     #[pin]
     /// Lock for protecting initialization of `sgt_res`.
@@ -582,14 +588,18 @@
 
 /// A reference to a GEM object that is known to have a mapped [`SGTable`].
 ///
-/// This is used by the Rust bindings with [`Devres`] in order to ensure that mappings for SGTables
-/// on GEM shmem objects are revoked on driver-unbind.
+/// This is used by the Rust bindings with [`Devres`] to revoke Rust access to a GEM shmem object's
+/// [`SGTable`] on driver-unbind. For non-imported objects, dropping this value also unmaps and
+/// frees the underlying `struct sg_table`; for PRIME-imported objects, the `dma_buf` attachment
+/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM object is freed.
 ///
 /// # Invariants
 ///
-/// - `self.obj` always points to a valid GEM object.
-/// - This object is proof that `self.obj.owner.sgt_res` has an initialized and valid pointer to an
-///   [`SGTable`].
+/// - `self.obj` always points to a valid [`Object`] for the lifetime of `self`.
+/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initialized, valid `struct sg_table`
+///   that is not modified or freed for the lifetime of `self`.
+/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.as_ref().as_raw_shmem()).sgt`
+///   and is responsible for unmapping and freeing it on drop.
 ///
 /// [`SGTable`]: scatterlist::SGTable
 pub struct SGTableMap<T: DriverObject> {
@@ -616,21 +626,27 @@
         }
         let _lock = DmaResvGuard::new(obj);
 
-        // SAFETY: We acquired the lock needed for calling this function above
-        // and the GEM object is not imported.
+        // SAFETY:
+        // - We acquired the `dma_resv` lock above.
+        // - Per our type invariants, since `!obj.is_imported()`, `self` owns `shmem->sgt` and it
+        //   is valid and initialized.
         unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_shmem()) };
     }
 }
 
 impl<T: DriverObject> SGTableMap<T> {
     fn new(obj: &Object<T>) -> impl Init<Self, Error> {
-        // INVARIANT:
-        // - We call drm_gem_shmem_get_pages_sgt below and check whether or not it succeeds,
-        //   fulfilling the invariant of SGTableMap that the object's `sgt` field is initialized.
         // SAFETY:
         // - `obj` is fully initialized, making this function safe to call.
         from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(obj.as_raw_shmem()) })?;
 
+        // INVARIANT:
+        // - `SGTableMap` is only stored in `obj.sgt_res` (initialized at most once under
+        //   `obj.sgt_lock` and dropped in `free_callback` before `obj` is released), so
+        //   `self.obj` remains valid for the lifetime of `self`.
+        // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for imported objects this reuses
+        //   the pre-populated `sgt` (valid until `drm_gem_shmem_release()`); for non-imported
+        //   objects it allocates and DMA-maps `sgt` exclusively for `self`.
         Ok(Self { obj: obj.into() })
     }
 }

Alice
