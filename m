Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D96606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOzIuWS5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A65FD112408;
	Wed,  9 Dec 2026 16:10:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65EA3112408
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:10:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0951943B8F;
 Wed,  9 Dec 2026 16:10:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1383A1F0092B;
 Wed,  9 Dec 2026 16:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796832640;
 bh=Z2z3Pfkv3I755cmjUCMic4FcIW3gSJX0QC0RsWFvW/0=;
 h=From:To:Cc:Subject:Date;
 b=WOzIuWS55eSYwXMwoYHuxK+dpdPJP6VaEXysmu9fS1QChoiVcGJDU4MD4b0TADD0u
 dI1QBK8MuwpKBC0nZ0t66QIl/ZW7BC29Joloj3wLs3z1yvP4LDxSf7gPg/yYr55PyC
 AVhzkP0uKO7Whzjv4LyWLqHb1gRLvjMtbS/DFPileA+6uShASgQuKLLEXsGoUtR9bK
 mC/5RZmSZ3rdVTcdKdvP1gHlLiXfDIs3haTWmAsoesD5Fa1sZd8aF/fesX7mYCbWWr
 5aH5U6f/CdyjNcZ0lp4AhOMAvQs2hvIIba1hHVsPoRZ9/M7JaoESKWphMxq62TxrEu
 F/rv7S9OkWOrg==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org, aliceryhl@google.com, airlied@gmail.com, simona@ffwll.ch,
 daniel.almeida@collabora.com, ojeda@kernel.org, boqun@kernel.org,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, tmgross@umich.edu, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev, alvin.sun@linux.dev
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: [PATCH] rust: drm: expose pinned registration data
Date: Wed,  9 Dec 2026 17:10:17 +0100
Message-ID: <20261209161032.1613851-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DriverFile::open() receives an ordinary shared reference to registration
data, so drivers cannot use pin-init's with_project_ref() to project
self-referential fields together and preserve their lifetime
relationships.

Registration structurally pins its data from initialization until the
data is dropped. Expose this guarantee by passing Pin<&RegistrationData>
through registration_data_with() and DriverFile::open().

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/drm/nova/file.rs |  2 +-
 drivers/gpu/drm/tyr/file.rs  |  2 +-
 rust/kernel/drm/device.rs    | 18 +++++++++++++-----
 rust/kernel/drm/file.rs      |  2 +-
 rust/kernel/drm/gem/shmem.rs |  2 +-
 rust/kernel/drm/ioctl.rs     |  2 +-
 6 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/nova/file.rs b/drivers/gpu/drm/nova/file.rs
index 8b800f821e2c..ec8c2b4f7559 100644
--- a/drivers/gpu/drm/nova/file.rs
+++ b/drivers/gpu/drm/nova/file.rs
@@ -104,7 +104,7 @@ impl drm::file::DriverFile<'_> for File {
 
     fn open(
         _device: &NovaDevice<Registered>,
-        _reg_data: &DrmRegData<'_>,
+        _reg_data: Pin<&DrmRegData<'_>>,
     ) -> impl PinInit<Self, Error> {
         Ok(Self)
     }
diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
index 78c2147328e1..54a3fc836ee3 100644
--- a/drivers/gpu/drm/tyr/file.rs
+++ b/drivers/gpu/drm/tyr/file.rs
@@ -63,7 +63,7 @@ impl drm::file::DriverFile<'_> for TyrDrmFileData {
 
     fn open(
         _device: &TyrDrmDevice<Registered>,
-        _reg_data: &TyrDrmRegistrationData<'_>,
+        _reg_data: Pin<&TyrDrmRegistrationData<'_>>,
     ) -> impl PinInit<Self, Error> {
         Ok(Self {})
     }
diff --git a/rust/kernel/drm/device.rs b/rust/kernel/drm/device.rs
index c460ba3706bf..f23b23292eef 100644
--- a/rust/kernel/drm/device.rs
+++ b/rust/kernel/drm/device.rs
@@ -450,7 +450,7 @@ pub struct RegistrationGuard<'a, T: drm::Driver> {
 }
 
 impl<T: drm::Driver> Device<T, Registered> {
-    /// Returns a reference to the registration data with lifetime shortened from `'static`.
+    /// Returns a pinned reference to the registration data with lifetime shortened from `'static`.
     ///
     /// # Safety
     ///
@@ -458,27 +458,35 @@ impl<T: drm::Driver> Device<T, Registered> {
     /// it, as that would be unsound for types that are invariant over their lifetime parameter
     /// (e.g. it must be passed through an HRTB-bounded closure).
     #[inline]
-    unsafe fn registration_data_unchecked(&self) -> &T::RegistrationData<'_> {
+    unsafe fn registration_data_unchecked(&self) -> Pin<&T::RegistrationData<'_>> {
         // SAFETY:
         // - `Registered` guarantees the parent bus device is bound, hence the pointer is valid.
         // - The pointer cast from `Of<'static>` to `Of<'_>` is layout-compatible since lifetimes
         //   are erased at runtime.
         // - Caller guarantees the reference is only used behind an HRTB, making the lifetime
         //   shortening sound regardless of variance.
-        unsafe { (*self.registration_data.get()).cast::<_>().as_ref() }
+        let data = unsafe { (*self.registration_data.get()).cast::<_>().as_ref() };
+
+        // SAFETY: `Registration::data` is structurally pinned and remains in place until dropped.
+        unsafe { Pin::new_unchecked(data) }
     }
 
-    /// Access the registration data through a closure, with the lifetime tied to the closure
+    /// Access pinned registration data through a closure, with the lifetime tied to the closure
     /// scope.
     ///
     /// The data is owned by [`Registration`](drm::Registration) and is guaranteed to remain valid
     /// as long as the device is registered, since [`Registration`](drm::Registration)'s `drop`
     /// calls `drm_dev_unplug()` which waits for all `drm_dev_enter()` critical sections to
     /// complete.
+    ///
+    /// The data is structurally pinned, allowing `with_project_ref` to project self-referential
+    /// fields together and preserve their lifetime relationships.
+    ///
+    /// Callers that only need a shared reference can use [`Pin::get_ref`].
     #[inline]
     pub fn registration_data_with<R, F>(&self, f: F) -> R
     where
-        F: for<'a> FnOnce(&'a T::RegistrationData<'a>) -> R,
+        F: for<'a> FnOnce(Pin<&'a T::RegistrationData<'a>>) -> R,
     {
         // SAFETY: `Registered` guarantees the device is registered and the parent bus device is
         // bound. The closure's HRTB `for<'a>` prevents the caller from smuggling in references
diff --git a/rust/kernel/drm/file.rs b/rust/kernel/drm/file.rs
index c77b082a12b5..a780c96b3f4b 100644
--- a/rust/kernel/drm/file.rs
+++ b/rust/kernel/drm/file.rs
@@ -30,7 +30,7 @@ pub trait DriverFile<'a>: Sized + Send + Sync {
     /// `reg_data` with lifetime `'a`.
     fn open(
         device: &drm::Device<Self::Driver, drm::Registered>,
-        reg_data: &'a <Self::Driver as drm::Driver>::RegistrationData<'a>,
+        reg_data: Pin<&'a <Self::Driver as drm::Driver>::RegistrationData<'a>>,
     ) -> impl PinInit<Self, Error>;
 }
 
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 2a07990ef366..a4b5c91366af 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -605,7 +605,7 @@ impl drm::file::DriverFile<'_> for KunitFile {
 
         fn open(
             _device: &drm::Device<KunitDriver, drm::Registered>,
-            _reg_data: &(),
+            _reg_data: Pin<&()>,
         ) -> impl PinInit<Self, Error> {
             Ok(Self)
         }
diff --git a/rust/kernel/drm/ioctl.rs b/rust/kernel/drm/ioctl.rs
index 0ed7dfaac851..627608c68e1f 100644
--- a/rust/kernel/drm/ioctl.rs
+++ b/rust/kernel/drm/ioctl.rs
@@ -198,7 +198,7 @@ macro_rules! declare_drm_ioctls {
                             let file = unsafe { $crate::drm::File::from_raw(raw_file) };
 
                             match guard.registration_data_with(|reg_data| {
-                                $func(&*guard, reg_data, data, file)
+                                $func(&*guard, reg_data.get_ref(), data, file)
                             }) {
                                 Err(e) => e.to_errno(),
                                 Ok(i) => i.try_into()

base-commit: a4c8dd96fdb1fce27ca86bbf060b4f0706393be4
-- 
2.56.1

