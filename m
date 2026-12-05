Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41553606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=06hveIpZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2TTtfQcM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A50A410E883;
	Sat,  5 Dec 2026 13:18:17 +0000 (UTC)
Received: from fhigh-b7-smtp.messagingengine.com
 (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33AD010E883
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:18:06 +0000 (UTC)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.stl.internal (Postfix) with ESMTP id BD8E67A013C
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:18:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 08:18:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm2; t=1796476684;
 x=1796563084; bh=sWnA+mi1MwI8WqJMDmM2kqJFjAA515f7WqY7jzedWXo=; b=
 06hveIpZr948aU0WW0yUTOegmyuem99BRKLMg5aVdAszrYH9Hws6yI5c+KW9Fb8k
 Bcfv+hxEcLZEpJH4hfcUzIF2PNZC7auYSfm+cAXnEmoDI489hkRvJnKquGeiosg2
 miWlElNZwDevx65iI5mYigVcxQI1hUN+kPDWR4snmwZjHedmQQIQb08HA+VuOdsZ
 YXDz0mRCn/wW6Zhdz4LhFIaMzE9QW0+AnDykS/wH5mPmoUuMA5Mc2kJV6H8IfIoq
 HcoAICY00AWBjaBKEpDJaRs/q2ZoMQ+GW1BTfvIOBze2/rc2xXtl/VBaChFcfGhx
 fRDvJIdUQ5cbDPvllp7bTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796476684; x=
 1796563084; bh=sWnA+mi1MwI8WqJMDmM2kqJFjAA515f7WqY7jzedWXo=; b=2
 TTtfQcMfuryf5PIfamCq5OhsvV1B7LNOhoUDTHYwpBu23YF0Z1JwY1wo6Z/cyTCG
 bIwcEiclguyZU7YqFDpR4JWd/+oYJiohyjWnx9V8LwjlfGARGZgD+ej7AeblCWJV
 ktzwHY+pGyVcwC6Js6kvhvw5i223i3unM/wZipkT3dJ8KWuLlwwegBkMf5nJfB5h
 /fF0KkV6zjm0K/i4s+IKv/mR+qoswHmFfKV9c+rQO2tW6ct5zbRb+7eeipF5cLJ7
 KPFGLzUPkKzF13+SEqU9vtUq6hRIS65HDMjIkox76uPbY/xfkcCKUu0nBVo+95jq
 zqkTFirRR0U45o6x8I19w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796476684; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:Dj7l9WXhnkJEUa1WOJ3bGQZM6hTj4mpDDT/SNaqKg/Xeb0v
 uie+V4wpsAi2IuVXcSPj8luNDz29AZZUw8BfMsZaGpXXtU0PvCpYHV4iwZcLaR2o
 sGIl7hqsnTEggNqZd3WNJjVepZdBSrXwhmZpbfVYalo//bBqTsn9s71nM1nIRtKe
 lJ4hRwT3+Rmh3n8L8mjS69CW9kYhIPg463mxVzVnLX8FzfQ+b1B2JTp9VAG0T19l
 jqhpbWOsoc1ort/SlGHRnCNyrojadIm+zQ5Sfct9+6nXXRrQqcz6HQIJEmgv4Hjz
 yWgHVbtcucrAolQulph4DOHzGrUtjFciShA4cvw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:sx2YB+uRsKJONJSsZDKonSvA164jZz3Ohclu4jlx6+c=:TSKg1C+ZWgVCtnOtUGBUigA1bddfSgcLHVwOtcQkTbY=;
X-ME-Sender: <xms:DA8Ua4MTe2UXSAvAlvEwNM2lzOBOBDz1jXYvbsHcpemBmeO035guWg>
 <xme:DA8Ua64W4NjRCEZ5C14dWcYztazPubb_VQAxfxx46-qfHhKZYv90RVVEXm0ZwNf_v
 0jMlPa4J8be2E5Vdz0sXLRXDQFgu_jH5NDzvxPbNITYywrqLR3rRIg>
X-ME-Received: <xmr:DA8UayUZwxV4PX3KuwBkogHcTz_C2Av7TnEsJNoZFSof0cPsBuVhwOiwrUKmigCe1BqoFqHLqVSnAa3kZGO02OOYlK8fNUsFxLwWig>
X-ME-Proxy-Cause: dmFkZTEVqSKniqigutDaOU2o9EZRqziZDXNPvwlloAl9F9oQJJyqZSi5T2ivTZ5tr2B1Iy
 OKN8qqNJ2BFzeLsWzVKgY1Sq7QvcYazu4VjGrSh9Q1kZNR87UrG9TxekMp+ydUbYPSrTUq
 KnQbh9FKFGFMSf9+PCwbpzyQT2BO0Bc+9Y/0PPO0GOXb2yQG92WUdKSQCgbGHBF3YeF3Te
 k21Ak0kkoFEAMiZN1QnxCMN8I2gfgvg/EctQvInQwLyF2DEIizkQDVzfcmFZ8+V2z3SmTL
 Bm5ndtHR+g+InhvHNsTYwpiaxoOsO2vMjgLcUYQeZvkS/ndAs88RDE6Bc2N4OyVpHSKVb5
 tQns8hiQXFs/GnsxrE7wIElVVeSFdqP5l2f1NMe0lqKKRjzU1OHQmCj7AIYRxUOlq3wDuA
 SJiXI6UbUWxoXgCSsuSAEQ2qNBxKCWhaOulwn+uN9vxbj4j4KYZct8tf3IwUlw7Xk0YQxC
 ZyBsuMGqq6lsZRZYbBBS3stbb5SPjX9KPipu+Ub/A5rIR1yBD9wEGTCAU0iqaXINTfvHiR
 8O6nCxG37NXCTo0sJ1Cn2ce6tNVKPjKCxwg5UcdnGS0jCZylvFn/nJkCpVnIhIEU9iU3FL
 4zulcefaUqWQgA3a+dByJ8mknMkj1N9tK2JY2HBmeVrmzkbiI6NnkRt9EgPw
X-ME-Proxy: <xmx:DA8Ua8GilACGSDwk_twgfspvT0YhvR_OmtM-sPlPGaF-0Ozbzb1hRA>
 <xmx:DA8UayfI4zsr8eQKgdQurXjFLZsuiTBvF14rNR-ROdONNlivQYGdUQ>
 <xmx:DA8Ua2kqNBqSfabuwRPXdu_f6AAHDzHhXAIYhKMVN7LkBBXEHYCkYA>
 <xmx:DA8Ua_Hl9cjp5Z-uUmHXhfDqGxrNdOf7psmUAKwzc297nXtsrmOeYQ>
 <xmx:DA8Ua4sHGChlQgw32PjSm-zKGUyRNDoy4fXQbSSvXWM1hrWdPgAUffVk>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:18:03 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sat, 05 Dec 2026 14:17:10 +0100
Subject: [PATCH v4 5/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-rust-drm-gem-shmem-imported-sgt-v4-5-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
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
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Janne Grunau <j@jannau.net>, stable+noautosel@kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=8700; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=TSKg1C+ZWgVCtnOtUGBUigA1bddfSgcLHVwOtcQkTbY=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwRvodMG2zSL635brHnUeqd7ydWmCz6fDtTZfccroWVl
 9+vPPb9V0cpC4MYF4OsmCJLkvbLDobVNYoxtQ/CYOawMoEMYeDiFICJMLxkZOj33i/Z+WrbjW0X
 uOL7OzfvrcmdLVF40/9C1T3PKIU+P2OGn4ydCScd3yxcvfdgiujScJ245eFamrvez9y3oFXq/xZ
 xRyYA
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/gpu/drm/nova/gem.rs  |  4 +++
 drivers/gpu/drm/tyr/gem.rs   |  4 +++
 rust/kernel/drm/driver.rs    |  2 +-
 rust/kernel/drm/gem/mod.rs   |  9 ++++++
 rust/kernel/drm/gem/shmem.rs | 71 +++++++++++++++++++++++++++++++++++++++++++-
 5 files changed, 88 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nova/gem.rs b/drivers/gpu/drm/nova/gem.rs
index 2a21ff8ba579..419ad5604496 100644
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
index ecf22a277fc0..a1840ae81094 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -45,6 +45,10 @@ impl gem::DriverObject for BoData {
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
index 3e16a67801a0..6b13405361cd 100644
--- a/rust/kernel/drm/driver.rs
+++ b/rust/kernel/drm/driver.rs
@@ -127,7 +127,7 @@ pub trait Driver {
     type RegistrationData<'a>: Send + Sync + 'a;
 
     /// The type used to manage memory for this driver.
-    type Object: AllocImpl;
+    type Object: AllocImpl<Driver = Self>;
 
     /// The type used to represent a DRM File (client).
     ///
diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 3e4f5bfb5d60..00e38e10e58d 100644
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
index 41f31adb2371..e0af54eb3656 100644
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
@@ -346,6 +347,67 @@ pub fn new(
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
@@ -396,7 +458,7 @@ impl<T: DriverObject> driver::AllocImpl for Object<T> {
         prime_handle_to_fd: None,
         prime_fd_to_handle: None,
         gem_prime_import: None,
-        gem_prime_import_sg_table: Some(bindings::drm_gem_shmem_prime_import_sg_table),
+        gem_prime_import_sg_table: Some(Object::<T>::prime_import_sg_table_callback),
         dumb_create: None,
         dumb_map_offset: None,
     };
@@ -643,6 +705,13 @@ fn new(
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

