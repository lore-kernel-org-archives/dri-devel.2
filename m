Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D625606A33E
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=NJcBXSRa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Lgill5wD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A276B1124B1;
	Thu,  3 Dec 2026 10:14:52 +0000 (UTC)
Received: from fout-a4-smtp.messagingengine.com
 (fout-a4-smtp.messagingengine.com [103.168.172.147])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BFE710E556
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:14:36 +0000 (UTC)
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
 by mailfout.phl.internal (Postfix) with ESMTP id D49E9EC02DD
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:14:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-12.internal (MEProxy); Thu, 03 Dec 2026 05:14:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm2; t=1796292875;
 x=1796379275; bh=1w1znGyT0J/t30H4rv7+um7fGUHfYIKefuLnDeLsROA=; b=
 NJcBXSRa2wjUfxaz5qNiFUu+IbNkL46cg4rIUOQXQouhTBXtLwpo3U98xiB6Avtz
 hq6K9pwIM/V5EI3x4USBe7De9PUv+Tc1evm3L07dzXPWfvZQHQ4f0WdlaVTZzRIa
 DMXB2WsGsf6IGd2zeB7Cm39ilfRGFinrHOBSyVWO+sggMZzyFVDHEVnSeF3Wo4+d
 AAz8gNEcgWXPeUowBBetP3UfhIjN9/iEy8ADFOMf73FO1pIUcxF7hH6tHN2F7VrQ
 +6+lEe/iAbTKlYHQ63FNFKiMdc0tfEiSMA1CRne7+ZSgj8zJYDBpYx8RtLg22eMp
 DJmKp3m5z3Fm6rzeONzuZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796292875; x=
 1796379275; bh=1w1znGyT0J/t30H4rv7+um7fGUHfYIKefuLnDeLsROA=; b=L
 gill5wDl3dTNiCzlSPZOh7ThhFafbC5eP87Higi31mEGN8H1FVf+UYYHlqNz5I+K
 Fpw0q+OLfbpPGTk4UlM6qxryUnEVb48pKlUrxs4gDv5f6+5EhID0Xol8EBvHBvG0
 QETkrOKnUQtfp98833bf4eG7kaMsoz/KIemcN9wtWCkLwbfjRBXZIGDFXegZAYMb
 NCYNY/ztn9qDVd3w/PJFuHuVMfylqmoGE5mOV0r0CiYe3ibAYc5KQOX9H62yfGgx
 WDyHK5UReVEgUZ0REYWVOTW2+o8bcxn2rp+mJKskBu/3g9OsHJZQz7w6sRF+pHyp
 9B4B46SCt1ZuvpbvmMQag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796292875; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:eCQDN1J/BB3/uEJvG9z+uRAWSwAQNUkQFOjPWwdrW/y9OTx
 399ZX+ro9M5KsYKpYgiC2oYUUayUrvtsgW6zorEEQZTqJSbc2sb9T6oKABCiTdis
 wJlJZqiyslS8HEoFaXLwmraera+nnagaJkhPoG+1uV2Tx3Z1Vz3jC+Ybryy84C8R
 hhmVTL2vlJXKYT84/z04UQ5AGLuoCZNiqMtO6jdZ3JMDDdc64UHCbGw2xI4DjqDv
 doMD3Db25BmrMBcw+kEhUQtfi9gYQxuVTQid2XBfG/PQD3134fWyepcqYlTVEdKv
 GKbqwo4nfMLzj3tNlClGbKAoMrJK4lejtmG5ZWg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:Rjc+kOygDN1VeoYGgZ6iSgyryFJbaHbnDJaUFARc4QU=:7LcbK1faKa2K/71/CNojDk7ZTze9zbew+WQnx0EzXJg=;
X-ME-Sender: <xms:C0ERaxjEVxeoVCjT7oQZrSSvWC8O-Ba2q9Vz9UfmG5CQDYeqIkQ55A>
 <xme:C0ERa_U_ClKMciNJmUy9u9bwnHBo3o19xKe1MZPEsBwbP2zBGDi5Z1gBRK2h9smhG
 8-FyVHSGphRKuu77RfCpyXqGsSeJ6koeawL_0gfeWev2aZPSYMqYJe1>
X-ME-Received: <xmr:C0ERa5HCgNnzxUFg5U-nvKvOxnRc00za9eBL-2E3rAAH_Qxpt2pGYHqgTchtNnWf75_wzyJ_GFiyEBvwRI449BEFCvNW884BiVhanw>
X-ME-Proxy-Cause: dmFkZTGIXaKEO4tylt+VztNibcPQJWZEQIkrL48k3SRWdRoFsH0O+tcoLbjFcTxiW22B5/
 iR3XoU6p4HWjsK3s2ffQRot0b0VTI6LnOSx16s/X4Hc5pl23alEdWNJPteEc7SuT04IN3K
 CC/JugOobNwCGZASGot+gYSgHOOSgcqWMUEypGoqg1H2ZzTXkvnulwAXxLPSVw9dyh7jGp
 s8J3kOliA2a57NFFfH8du7IaAfk0+8d9owgVGVHKZ757l6COniR6Q3X88VrKo44utXUqAS
 4ruteOYPYlBDXKCmQnElIdiRlUKHq/iLzUPv+l9IeqadYKy4AdRi0j6VGvjm4gk3NZ7yZI
 9B6xyepO+Sp8Ss0lvFx7q9+1Uq8FbFI8T1ILeRiJeLIOVTssuoi2tapF6z2tQM1VhNQAwu
 JPIVG+9HOCJg63SJMA+YB6FaX9qdmT8tBtpVLuiOskNm2koxAVapi9uiSQTYO/0wPxNWwS
 0tNKSDFeovgb2R5WKLgaWDtawv+weqRQbnD9tkORJV0qL1Znw+7oT3pQvd9RSC3jpRD4t3
 bP2wTGHf0cjuumELHtKL+KvsTYQYepyF9JQCZdhaDvm2J6DZxhHtWxvuJecJ+BZ6YEXosF
 gOkj8hh7r9PUQ3os5YefyQLqXNrf9zTI832pMvPQy3p8WhaKfgzuf0rkju+w
X-ME-Proxy: <xmx:C0ERa_98XKq2JlaUgCpFd2esaACQJDLQOiLZceI5t5JwnXP0Gn0yhw>
 <xmx:C0ERa538s6LeolcPa7jlFiVzBIZ4OyDbh43sCgeKj78pEnxoi9hNhA>
 <xmx:C0ERa3n0SrqaJchgpCZOXS2IGKp3DDEp3j2zgCiTVNDkAazi9scRvA>
 <xmx:C0ERa__jvoA5OZdVCBolPhi4bM3WxBKX4QtKsdn09eobnTVN-P-GMw>
 <xmx:C0ERa4KXzhqitwNZDOOK_lyQf8UoINdRkDN-RhQzHU4CiwVoM9LfT-cb>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 05:14:34 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 03 Dec 2026 11:14:07 +0100
Subject: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 Janne Grunau <j@jannau.net>, stable+noautosel@kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8621; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=7LcbK1faKa2K/71/CNojDk7ZTze9zbew+WQnx0EzXJg=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmxBRwbe1LhXOqtLXx3+svT4jQ26C6R+tdamNZc99t+RL
 jX/nc2EjlIWBjEuBlkxRZYk7ZcdDKtrFGNqH4TBzGFlAhnCwMUpABMp+Mzwv14sRzHiwM6HgW0r
 olT9l+iLzzU9Oee/97kfFjPnMd2d5cDwT2f+f9/iGJdG4/KfHRNbvyaXeeae1oo8uVLAU/ifeYU
 eAwA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The C drm_gem_shmem_prime_import_sg_table() helper function uses
`__drm_gem_shmem_create()` to create shmem objects. In the absence of a
`gem_create_object` callback this allocates just a `struct
drm_gem_shmem_object` resulting in buffer overflows when using it as
Rust `Object<t>`.
Implementing the `gem_create_object` callback for RUST DRM drivers is
not sufficient as `__drm_gem_shmem_create()` uses `kfree(obj)` in error
paths. This is unsound if the DriverObject contains fields with
non-trivial `Drop` implementations as noted in [1].

Imported BOs have no userspace creation arguments, so extend
`DriverObject` with a `create_imported(dev, size)` constructor and
implement it for Tyr's `BoData`, Nova, and the in-tree KUnit driver.

Tested with the asahi downstream driver.

Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-aliceryhl@google.com/ [1]
Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
Cc: stable+noautosel@kernel.org # no in tree users
Suggested-by: Alice Ryhl <aliceryhl@google.com>
Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/gpu/drm/nova/gem.rs  |  4 +++
 drivers/gpu/drm/tyr/gem.rs   |  4 +++
 rust/kernel/drm/driver.rs    |  2 +-
 rust/kernel/drm/gem/mod.rs   |  9 ++++++
 rust/kernel/drm/gem/shmem.rs | 71 +++++++++++++++++++++++++++++++++++++++++++-
 5 files changed, 88 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nova/gem.rs b/drivers/gpu/drm/nova/gem.rs
index 2b6fe9dc0bfa..2e17422e76f5 100644
--- a/drivers/gpu/drm/nova/gem.rs
+++ b/drivers/gpu/drm/nova/gem.rs
@@ -27,6 +27,10 @@ impl gem::DriverObject for NovaObject {
     fn new(_dev: &NovaDevice, _size: usize, _args: Self::Args) -> impl PinInit<Self, Error> {
         try_pin_init!(NovaObject {})
     }
+
+    fn create_imported(_dev: &NovaDevice, _size: usize) -> impl PinInit<Self, Error> {
+        try_pin_init!(NovaObject {})
+    }
 }
 
 impl NovaObject {
diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index 3bf3787f5c3f..4b61bb04c845 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -48,6 +48,10 @@ impl gem::DriverObject for BoData {
     fn new(_dev: &TyrDrmDevice, _size: usize, args: BoCreateArgs) -> impl PinInit<Self, Error> {
         try_pin_init!(Self { flags: args.flags })
     }
+
+    fn create_imported(_dev: &TyrDrmDevice, _size: usize) -> impl PinInit<Self, Error> {
+        try_pin_init!(Self { flags: 0 })
+    }
 }
 
 /// Type alias for Tyr GEM buffer objects.
diff --git a/rust/kernel/drm/driver.rs b/rust/kernel/drm/driver.rs
index f6db91e81e79..7e8e842421a4 100644
--- a/rust/kernel/drm/driver.rs
+++ b/rust/kernel/drm/driver.rs
@@ -118,7 +118,7 @@ pub trait Driver {
     type RegistrationData<'a>: Send + Sync + 'a;
 
     /// The type used to manage memory for this driver.
-    type Object: AllocImpl;
+    type Object: AllocImpl<Driver = Self>;
 
     /// The type used to represent a DRM File (client)
     type File: drm::file::DriverFile;
diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index e1ebad77ebe2..e01b8311dd89 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -98,6 +98,15 @@ fn new(
         args: Self::Args,
     ) -> impl PinInit<Self, Error>;
 
+    /// Create a new driver data object for a GEM object that is being imported
+    /// from another driver (e.g. via dma-buf).
+    ///
+    /// Imported objects are allocated by the importing helper, which only
+    /// provides the device and size. There is no driver-supplied
+    /// [`DriverObject::Args`], so drivers must initialize the per-object
+    /// state without those arguments.
+    fn create_imported(dev: &drm::Device<Self::Driver>, size: usize) -> impl PinInit<Self, Error>;
+
     /// Open a new handle to an existing object, associated with a File.
     fn open(_obj: &DriverAllocImpl<Self>, _file: &DriverFile<Self>) -> Result {
         Ok(())
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 264ab188f77d..d6977673e21a 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -32,6 +32,7 @@
         SysMem,
         SysMemBackend, //
     },
+    page::page_align,
     prelude::*,
     scatterlist,
     sync::{
@@ -345,6 +346,67 @@ pub fn new(
         Ok(obj)
     }
 
+    /// Create a new shmem GEM object from another driver's scatter/gather table of pinned pages.
+    ///
+    /// This is a Rust re-implemetation of `drm_gem_shmem_prime_import_sg_table()` to avoid
+    /// creating and destroying `Self` in C code.
+    /// This function imports a scatter/gather table exported via DMA-BUF by another driver.
+    /// It should be only called via the &drm_driver.gem_prime_import_sg_table callback.
+    extern "C" fn prime_import_sg_table_callback(
+        raw_dev: *mut bindings::drm_device,
+        raw_attach: *mut bindings::dma_buf_attachment,
+        raw_sgt: *mut bindings::sg_table,
+    ) -> *mut bindings::drm_gem_object {
+        // SAFETY: raw_attach is a valid pointer to `bindings::dma_buf_attachment` created
+        // by `dma_buf_attach` in `drm_gem_prime_import_dev` the only caller of this
+        // callback.
+        let size = match page_align(unsafe { (*(*raw_attach).dmabuf).size }) {
+            Some(size) => size,
+            None => return EINVAL.to_ptr(),
+        };
+
+        // SAFETY: The DRM shmem helper only invokes this callback for a registered DRM device of
+        // type `T::Driver`, which is `Self`'s driver per the `AllocImpl` impl below.
+        let dev: &Device<T::Driver> = unsafe { Device::from_raw(raw_dev) };
+
+        let new: Pin<KBox<Self>> = match KBox::try_pin_init(
+            try_pin_init!(Self {
+                obj <- Opaque::init_zeroed(),
+                parent_resv_obj: None,
+                sgt_res: ManuallyDrop::new(SetOnce::new()),
+                sgt_lock <- new_mutex!(()),
+                inner <- T::create_imported(dev, size),
+            }),
+            GFP_KERNEL,
+        ) {
+            Ok(new) => new,
+            Err(e) => return e.to_ptr(),
+        };
+
+        // SAFETY: `new.as_raw()` is guaranteed to be valid by the initialization above.
+        unsafe { (*new.as_raw()).funcs = &Self::VTABLE };
+
+        // SAFETY: The arguments are all valid via the type invariants.
+        if let Err(e) = to_result(unsafe {
+            bindings::drm_gem_shmem_init(dev.as_raw(), new.as_raw_shmem(), size, true)
+        }) {
+            return e.to_ptr();
+        };
+
+        // SAFETY: `new` is an initialized `Self` never moved outside of this function so it is
+        // safe to initialized `drm_gem_shmem_object::sgt` with `raw_sgt` as expected by the caller
+        // of this function.
+        unsafe { (*new.as_raw_shmem()).sgt = raw_sgt };
+
+        // SAFETY: We never move out of `self`. Ownership of the allocation is transferred to the
+        // C side.
+        let new = KBox::into_raw(unsafe { Pin::into_inner_unchecked(new) });
+
+        // SAFETY: `new` was just produced by `KBox::into_raw` and so is a valid pointer to an
+        // initialized `Self`. `obj.base` is the embedded `drm_gem_object` the caller expects.
+        unsafe { &raw mut (*(*new).obj.get()).base }
+    }
+
     /// Creates and returns an owned reference to a virtual kernel memory mapping for this object.
     #[inline]
     pub fn owned_vmap<const SIZE: usize>(&self) -> Result<VMapOwned<T, SIZE>> {
@@ -395,7 +457,7 @@ impl<T: DriverObject> driver::AllocImpl for Object<T> {
         prime_handle_to_fd: None,
         prime_fd_to_handle: None,
         gem_prime_import: None,
-        gem_prime_import_sg_table: Some(bindings::drm_gem_shmem_prime_import_sg_table),
+        gem_prime_import_sg_table: Some(Object::<T>::prime_import_sg_table_callback),
         dumb_create: None,
         dumb_map_offset: None,
     };
@@ -625,6 +687,13 @@ fn new(
         ) -> impl PinInit<Self, Error> {
             try_pin_init!(KunitObject {})
         }
+
+        fn create_imported(
+            _dev: &drm::Device<KunitDriver>,
+            _size: usize,
+        ) -> impl PinInit<Self, Error> {
+            try_pin_init!(KunitObject {})
+        }
     }
 
     #[vtable]

-- 
2.56.1

