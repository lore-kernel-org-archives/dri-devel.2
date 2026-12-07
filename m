Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09A1606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKDNP2b+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F17F10FC2F;
	Tue,  8 Dec 2026 15:44:31 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F3BD10F37B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:47:38 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso22209135ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796651257; x=1797256057; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
 b=EKDNP2b+V6gKNda5PHouUo+8vvpWTkip7uRXpE/8CmOsidBzQMynK/jzeykLuumnCK
 pukZwKtnkr3DghCWxyihbIHVZGsA5T5Wo9X/CBmoeeXmicygGuYYORo78STUMUQX3CR+
 t7D7ONNHOD1tDo//J7pPDaz6BPae1Z7lEf7OYLM/8aBPnxWePSw88rJBKj7HLIeiiLJS
 U+beNjxdqrDpeJT0t2wZCRZLSbzH9GE7go5P5YN/a4TyYenDhxLhakj/BEBsv+pOSjJ+
 QOCvoWl+/eGAHEp2vgE5hkmktBdXcykJjY+/9S2hF2eQ8hEcU04VVMSVFoXsbDwBW/2S
 84bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796651258; x=1797256058;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
 b=UgDZcxm3NTVVPMDhVqbXZIxGlEuPPbVKmqh4RDls/3Sm3qOIyg3TRnj/VKP5cGcho8
 aDvae5Utjm5E0mNMnNOvybTFDeX6hRrewmNXz3mxurcm5ZYgxZ6vxDNVzrBICxhQWBT2
 KpXG3sBl1FS5V7BtHzOlLSYD97IgSrSvAPL3P1863NsxYOv4iNRPL353QkgL1VT8TVf9
 Y/jROmsbbdYzsMKkzdDenChL6kLMu5+njaq5Rqqx2fMN9t35IFhieGmiqQPs55oik63K
 PAa6GAFAkmIzmamCZTd78oz815kgvzRxHbOQgZ8e+PmXejrOQxJtLgx/qIr39hYTa2Su
 A39A==
X-Forwarded-Encrypted: i=1;
 AL+hErGnz4WUBFbdozCeUEpwQav93UG7nAa1R6ZUQeP9kPmsIQJuKRkuI9xabDo+txLBn6GD7VyTscygqD8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEydfgnXri8mw6kG8FaJeb+HcHgEC5991yQjHFHgE+L97doyeku
 N3+t2HYiv2+hQNxGbi7Zhzr3TLj5B8VYyscZtnz1ToZIpP/Zo/7k7rmP
X-Gm-Gg: AZFdTZe64eguF2m1luFETv798C9iIbVf2L37PKKJRH+cPuef8z0UDuIyiwjk3tZQNfM
 sThTPnLk1CqkHC0C5cH3w6e1Xx56734sh58rBmhYVZWCQmsX1t/Yd/IdHZItKJzGZb5wDQo6R5V
 F4Y0F5lugOSJ9nW6zohfUkn8OsXqQrym/hK6TVZSlAah89K0x/A1+Mdm9irxg2RPf70lbflaeFr
 mFT8TD4/ZmjR1721avT/N9BL1q9e7SdLaK0Huaq3CIfyu7Lr4UKzqsYhd7ftNpWFIbnuFlirzIu
 vwax3sYZp32cNdsElYTIm3e0ThqyTTd7+D3Bdn9HMS9dbyyY4RMWYxKGFBnLksiQo2GJ0X4/TYB
 PdB79OQ+U6dMwGoqhbS3RU9mS42PVGfNrh7e7s8F7goRLO0Yrtotkvq7ut2JpUuGhJALPqNbQpz
 YcEIqU62cGw530oOJ2JCABnbEwVRFt6CDz0WDQCfPXcBkCWyWRnPkHHB2LEF9r75kBaGPSCx2CT
 IqDDGNTiszRX4JD/cUEHOpJSsSg+iyPM8tNPS8JIgPh31bKlTV13OOPyDl9xE+rDpXJwlyywc1N
 7G7j30ERSRutnlRnqQDE7JWrHSMPGullhPDbMEDfS46WKLK7BY/fkkMHZAxHHfdiS5c/LtzsK4g
 ccpY4vEZGQWTNMmqmIz6OmTaR
X-Received: by 2002:a17:903:350c:b0:2ea:fb8b:258d with SMTP id
 d9443c01a7336-2f1ba00a22fmr99953795ad.6.1796651257472; 
 Mon, 07 Dec 2026 05:47:37 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm50626375ad.9.2026.12.07.05.47.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:47:37 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Asahi Lina <lina+kernel@asahilina.net>, Lyude Paul <lyude@redhat.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 llvm@lists.linux.dev
Subject: [PATCH] rust: drm: gem: validate the object type when looking up a
 handle
Date: Mon,  7 Dec 2026 21:47:14 +0800
Message-ID: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261207-emailbox-review-0006-54c92db617bb
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GEM handle table belongs to a drm_file and can contain objects
allocated by the C helpers as well as Rust objects. The shmem allocation
operations expose drm_gem_shmem_dumb_create() and
drm_gem_shmem_prime_import_sg_table(), which can create plain C shmem
objects. Looking up such a handle and converting it to the driver's Rust
object type interprets memory beyond the C allocation as Rust fields.

Check the free callback before converting a lookup result to Self, and
release the lookup reference if the object belongs to another
implementation. Require both sealed IntoGEMObject implementations to
provide this check and document the pointer validity requirement.

The existing driver type constraints identify the Rust object type once
the C helper objects have been excluded. Tyr currently has no caller of
lookup_handle(), so this addresses soundness of the abstraction.

Fixes: c284d3e42338 ("rust: drm: gem: Add GEM object abstraction")
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0006

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

Tyr currently has no lookup_handle() caller. Please consider the
backport scope together with users of the DRM Rust abstractions.
---
 rust/kernel/drm/gem/mod.rs   | 44 +++++++++++++++++++++++++++++++++++++++++---
 rust/kernel/drm/gem/shmem.rs | 14 ++++++++++++++
 2 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 85657a39e146..1749d080fef9 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -122,6 +122,19 @@ pub trait IntoGEMObject: Sized + super::private::Sealed {
     /// - The caller promises that holding the immutable reference returned by this function does
     ///   not violate rust's data aliasing rules and remains valid throughout the lifetime of `'a`.
     unsafe fn from_raw<'a>(self_ptr: *mut bindings::drm_gem_object) -> &'a Self;
+
+    /// Returns whether `obj` was allocated by this implementation.
+    ///
+    /// Generic GEM helpers may put objects of another implementation into the
+    /// same `drm_file` handle namespace (for example, the C shmem helpers used
+    /// by `drm_gem_shmem_dumb_create()`). A handle therefore does not, on its
+    /// own, prove that the object is an instance of `Self`.
+    ///
+    /// # Safety
+    ///
+    /// `obj` must point to a valid, reference-counted GEM object whose function
+    /// table remains valid and unchanged for the duration of the call.
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool;
 }
 
 extern "C" fn open_callback<T: DriverObject>(
@@ -168,6 +181,20 @@ unsafe fn from_raw<'a>(self_ptr: *mut bindings::drm_gem_object) -> &'a Self {
         // function
         unsafe { &*crate::container_of!(Opaque::cast_from(self_ptr), Object<T, Ctx>, obj) }
     }
+
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool {
+        // SAFETY: The caller guarantees that the object and its function table are valid.
+        let funcs = unsafe { (*obj).funcs.as_ref() };
+
+        funcs.is_some_and(|funcs| {
+            funcs.free.is_some_and(|free| {
+                core::ptr::fn_addr_eq(
+                    free,
+                    Self::free_callback as unsafe extern "C" fn(*mut bindings::drm_gem_object),
+                )
+            })
+        })
+    }
 }
 
 /// Base operations shared by all GEM object classes
@@ -195,6 +222,9 @@ fn create_handle<D, F>(&self, file: &drm::File<F>) -> Result<u32>
     }
 
     /// Looks up an object by its handle for a given `File`.
+    ///
+    /// Returns [`ENOENT`] if the handle does not exist, or [`EINVAL`] if the
+    /// object was allocated by a different GEM implementation.
     fn lookup_handle<D, F>(file: &drm::File<F>, handle: u32) -> Result<ARef<Self>>
     where
         Self: AllocImpl<Driver = D> + AlwaysRefCounted,
@@ -207,12 +237,20 @@ fn lookup_handle<D, F>(file: &drm::File<F>, handle: u32) -> Result<ARef<Self>>
             return Err(ENOENT);
         }
 
+        // SAFETY: The lookup reference keeps the object and its immutable function table alive.
+        if !unsafe { Self::is_valid_object(ptr) } {
+            // SAFETY: `drm_gem_object_lookup()` returned an owned reference.
+            unsafe { bindings::drm_gem_object_put(ptr) };
+            return Err(EINVAL);
+        }
+
         // SAFETY:
         // - A `drm::Driver` can only have a single `File` implementation.
         // - `file` uses the same `drm::Driver` as `Self`.
-        // - Therefore, we're guaranteed that `ptr` must be a gem object embedded within `Self`.
-        // - And we check if the pointer is null befoe calling from_raw(), ensuring that `ptr` is a
-        //   valid pointer to an initialized `Self`.
+        // - `is_valid_object()` checked that the object uses this implementation's free callback,
+        //   excluding objects allocated by the C helpers. Together with the driver type above,
+        //   this ensures that `ptr` is embedded in an initialized `Self`.
+        // - The lookup reference keeps the object alive until ownership is passed to the `ARef`.
         let obj = unsafe { Self::from_raw(ptr) };
 
         // SAFETY:
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 24cb5343e0db..e6d85874550f 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -380,6 +380,20 @@ unsafe fn from_raw<'a>(obj: *mut bindings::drm_gem_object) -> &'a Self {
             &*container_of!(obj, Self, obj)
         }
     }
+
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool {
+        // SAFETY: The caller guarantees that the object and its function table are valid.
+        let funcs = unsafe { (*obj).funcs.as_ref() };
+
+        funcs.is_some_and(|funcs| {
+            funcs.free.is_some_and(|free| {
+                core::ptr::fn_addr_eq(
+                    free,
+                    Self::free_callback as unsafe extern "C" fn(*mut bindings::drm_gem_object),
+                )
+            })
+        })
+    }
 }
 
 impl<T: DriverObject> driver::AllocImpl for Object<T> {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0006-54c92db617bb

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

