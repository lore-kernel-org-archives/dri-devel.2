Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62445606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sYUfw6jV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC58010EE73;
	Thu, 24 Dec 2026 05:59:25 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 333F310EE32
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:59:13 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so23321365e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798091951; x=1798696751; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9cj0FUuaIoGPCmMaTfKKXMUz/Sj/KyYO2Pmm5Wfu6qI=;
 b=sYUfw6jVAz4M5f0G6OnnDpPZOuhi9Bdhfe3MhD/gXC/yM9uAdlNySUmka+3QAIBDIX
 uZtqoKGqX0nQ79E0KWy9rsp6UE8Isk3VIxJKWeI/rcpICVzMxzSULcqCbMLMZSj229p0
 A/OJOARxWZLcno3GZGp6YMTrUJ8gGmruz5mDQwrbl2aHhQAkYelg6zJk04KgHmNuA/ID
 3U6yfVm+waGjREtw9j67SakPurWIVzc06Yg+2yC56g7fRZbNtPL4+vQ4U2uFk1Psow1D
 9De3eAgcRpvGbd5dOgf9RG9V8dI+CcqUr2Y09RCu897aUuwzwWfixbD70PBSkGETvxXT
 Wo9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091951; x=1798696751;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9cj0FUuaIoGPCmMaTfKKXMUz/Sj/KyYO2Pmm5Wfu6qI=;
 b=rbVeqK+w8b/htfLoLOr587IRnRGbE5RkLa8MKIS2iuo4/r8bmC/f9INVwVmmTWNFI6
 mne4yZodQMH0rAAlDL93tG7O0LxsOOD+U6lRJsYNYxFt1WSo5ylQcVJMEGjaLHgeJ32T
 fkdT8KchjTzSJ+V6qNo73BVjziqPEqVW3pOfJNrmk3QXezmjS/pnYBg5Vjfn5j2x9Fpx
 Kn4niRPLDl5AgRiwzUAK+WFh5phSSFaBtLaTWYwsBZIWdU2JtQfpE9sdTBv8vs0nVOYC
 VDnp3N0YynNoYaEpXW5dmYn79hCZU2eiNIpHlaZR7PGyT+AhqXWox47cmco+uWTpTpqF
 BY0A==
X-Gm-Message-State: AB4q+uEjhaqnckNgURaahC1fLsAfUnbMe4gf9Epo5W/KJl82Nc2L/KTx
 UN1ktnHMgoUjz9rF9Y+lZ6k3kVSMEcMYjosCQZJnmAaE1kbebQRxSnl+
X-Gm-Gg: AZFdTZdFJFR5opClDAB9x1NkYum5mW9iLpeURLrxkyds0bxP0/1VcptM0DMHU73Qntt
 jS1X3ulFVPfNWAvp8KJE83DS54IKmD5KY6sIfseekxfz3UA89WElp/WWV5Mu6CVBnYs9ACtV3Zo
 sW4yLcsuK3nfs5otKGAhA/Vby/J0ri/lcqtCf/7spDiPcJlgV+ZvM5Bp2rQ1a/GIqi0k1rjgIgB
 BdCMspuEwFLKGVVBFblWw1NNmfBLFLsyK4bUKygrE3fGdsy0h7gEJqEsDWtrnJnV5+wIiwialUR
 Vi9xWI+Vc7qp/bvOphdoXZoKBHloNMZs8qIjccYluieVwO9JRX3JOTKpYhx4c0jI7Z3ryUFKHt6
 f1K8P0gH18jYIOd90vuxE+YqtF2UIl1KsgCTayE25Uckjcr/LIGmYOir2CIK6OZccZi3l+44gyt
 k9JKRl1iZz4BWV5MZRgfohSqLftFkQh8bvAfwxrr5V7Oi7AMKWm9g0iBfyL7TY8daH+YWGnPgDp
 VcO2eaquyZW2OUj8G0CvYH7LaClT2yI1WDANQiiBKTdDuJjWed2ymoVSG11KbzOHAFYj7F+WWfz
 izeWVo2hfuA4fMVZyPapZ6k+c/f8VRK+wFmgvAFfgK4M9BgwululhBOub3A=
X-Received: by 2002:a7b:c311:0:b0:4bb:5f12:336a with SMTP id
 5b1f17b1804b1-4bdccf5624cmr126689535e9.10.1798091951267; 
 Wed, 23 Dec 2026 21:59:11 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.59.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:59:10 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 24 Dec 2026 06:58:55 +0100
Subject: [PATCH 1/2] rust: drm: gem: Move DmaResvGuard to gem/mod.rs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-drm-dma-resv-guard-v1-1-6daba87ad557@gmail.com>
References: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
In-Reply-To: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move DmaResvGuard from shmem.rs to gem/mod.rs and make it generic over
IntoGEMObject.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 rust/kernel/drm/gem/mod.rs   | 29 ++++++++++++++++++++++++++++-
 rust/kernel/drm/gem/shmem.rs | 43 ++++---------------------------------------
 2 files changed, 32 insertions(+), 40 deletions(-)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 00e38e10e58d..e13ee8bb3f33 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -290,7 +290,10 @@ fn create_mmap_offset(&self) -> Result<u64> {
 impl<T: IntoGEMObject> BaseObject for T {}
 
 /// Crate-private base operations shared by all GEM object classes.
-#[cfg_attr(not(CONFIG_RUST_DRM_GEM_SHMEM_HELPER), expect(unused))]
+#[cfg_attr(
+    not(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM)),
+    expect(unused)
+)]
 pub(crate) trait BaseObjectPrivate: IntoGEMObject {
     /// Return a pointer to this object's dma_resv.
     fn raw_dma_resv(&self) -> *mut bindings::dma_resv {
@@ -301,6 +304,30 @@ fn raw_dma_resv(&self) -> *mut bindings::dma_resv {
 
 impl<T: IntoGEMObject> BaseObjectPrivate for T {}
 
+/// Locks a `dma_resv` object and unlocks it when dropped.
+#[cfg(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM))]
+pub(crate) struct DmaResvGuard<'a, T: IntoGEMObject>(&'a T, crate::types::NotThreadSafe);
+
+#[cfg(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM))]
+impl<'a, T: IntoGEMObject> DmaResvGuard<'a, T> {
+    #[inline]
+    pub(crate) fn new(obj: &'a T) -> Self {
+        // SAFETY: This lock is initialized throughout the lifetime of `obj`.
+        unsafe { bindings::dma_resv_lock(obj.raw_dma_resv(), core::ptr::null_mut()) };
+
+        Self(obj, crate::types::NotThreadSafe)
+    }
+}
+
+#[cfg(any(CONFIG_RUST_DRM_GEM_SHMEM_HELPER, CONFIG_RUST_DRM_GPUVM))]
+impl<'a, T: IntoGEMObject> Drop for DmaResvGuard<'a, T> {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: We are releasing the lock grabbed during the creation of this object.
+        unsafe { bindings::dma_resv_unlock(self.0.raw_dma_resv()) };
+    }
+}
+
 /// A base GEM object.
 ///
 /// # Invariants
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 4c3943d9af7f..a02707f03319 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -4,11 +4,6 @@
 //!
 //! C header: [`include/linux/drm/drm_gem_shmem_helper.h`](srctree/include/drm/drm_gem_shmem_helper.h)
 
-// TODO:
-// - There are a number of spots here that manually acquire/release the DMA reservation lock using
-//   dma_resv_(un)lock(). In the future we should add support for ww mutex, expose a method to
-//   acquire a reference to the WwMutex, and then use that directly instead of the C functions here.
-
 use crate::{
     container_of,
     device::{
@@ -41,10 +36,7 @@
         Mutex,
         SetOnce, //
     },
-    types::{
-        NotThreadSafe,
-        Opaque, //
-    },
+    types::Opaque,
 };
 use core::{
     ffi::c_void,
@@ -56,14 +48,12 @@
         Deref,
         DerefMut, //
     },
-    ptr::{
-        self,
-        NonNull, //
-    },
+    ptr::NonNull,
 };
 use gem::{
     BaseObject,
     BaseObjectPrivate,
+    DmaResvGuard,
     DriverObject,
     IntoGEMObject, //
 };
@@ -464,31 +454,6 @@ impl<T: DriverObject> driver::AllocImpl for Object<T> {
     };
 }
 
-/// Private helper-type for holding the `dma_resv` object for a GEM shmem object.
-///
-/// When this is dropped, the `dma_resv` lock is dropped as well.
-///
-// TODO: This should be replace with a WwMutex equivalent once we have such bindings in the kernel.
-struct DmaResvGuard<'a, T: DriverObject>(&'a Object<T>, NotThreadSafe);
-
-impl<'a, T: DriverObject> DmaResvGuard<'a, T> {
-    #[inline]
-    fn new(obj: &'a Object<T>) -> Self {
-        // SAFETY: This lock is initialized throughout the lifetime of `object`.
-        unsafe { bindings::dma_resv_lock(obj.raw_dma_resv(), ptr::null_mut()) };
-
-        Self(obj, NotThreadSafe)
-    }
-}
-
-impl<'a, T: DriverObject> Drop for DmaResvGuard<'a, T> {
-    #[inline]
-    fn drop(&mut self) {
-        // SAFETY: We are releasing the lock grabbed during the creation of this object.
-        unsafe { bindings::dma_resv_unlock(self.0.raw_dma_resv()) };
-    }
-}
-
 /// A reference to a virtual mapping for an shmem-based GEM object in kernel address space.
 ///
 /// # Invariants
@@ -747,7 +712,7 @@ fn compile_time_vmap_sizes() -> Result {
         let vmap = obj.vmap::<{ PAGE_SIZE - 100 }>()?;
 
         // Verify the owner matches
-        assert!(ptr::eq(vmap.owner(), obj.deref()));
+        assert!(core::ptr::eq(vmap.owner(), obj.deref()));
 
         // Verify the size matches the actual object size
         assert_eq!(vmap.size(), PAGE_SIZE);

-- 
2.56.1

