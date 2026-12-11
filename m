Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DF0606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CpY8GzWp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFF79113455;
	Fri, 11 Dec 2026 14:36:14 +0000 (UTC)
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFCD9113455
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:36:08 +0000 (UTC)
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6b706aec674so898494a12.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796999767; x=1797604567;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=I8iukGDNRk8kOqZ4UoTfnfjIK+A+riwKKDruuXX1Jso=;
 b=CpY8GzWprT+7rsIe4BFTIFStcy0t1Nl5eGz12y7XDbX7Zg6bPjfFQy+a/VLLpxSMT4
 RQH7DymgMkt/L9svvq91GXc++37TEAx7uNlhIshVnhZZputz201hdG2iFeD7vAJK8NvG
 0YAZzXccw6AO0iaV5X2dmse4LLFwo3/ZfD6bDUK+ndrf8W5mtT1a6NY4FEyAtP/ihHEv
 fP6hcyQDg/SAGROi+HU59P3xKX/nCbifrtABIdKo5s1WW6kOA85G6AyOdopRMLatNwmh
 3hjordn7vzsprMRrjmBY2vo4BJK5YDI/waz+YlZzqqvu/8aH3rHZe+QEXn6hXPl2/34I
 LVvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999767; x=1797604567;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=I8iukGDNRk8kOqZ4UoTfnfjIK+A+riwKKDruuXX1Jso=;
 b=pobsYhRUO8+23ZXm8KlZq3M/V98hKlnTldTPto4nVxBzdgbuFTzfBWgp3oN9pJFycv
 c8JgKVZm6TPlEump95V8H7/p8iCcmaX7deRtc88eF0q+kuUnSYWP6pc+/BchndJSIm0S
 WUb+tzQGZDSK6wsFm0aUflOYxFb9Q2shgrZaB1/qqGRAT7x5NwGw0VAttu99qZ5T+cCo
 dM2OocjV5KKq22VlaY4Od8r53ulgU9u/wFIYpTWfCuEmnXguS7xC3rnvbqhpSdx/T/wd
 hivluH70Ip+GcXIn/JzXa8A2lrbh6/CZtgyQYvMTknBux8t9cNE9rRfdEHEaJRV0Fz6M
 lheg==
X-Forwarded-Encrypted: i=1;
 AL+hErFjgylhU3YRfJ+S4nTiG+tYTtgIalCC/Acc2xoXVzeGLbIF1GYz0zzffxJFWgiGeVM02DyY+u+nGGU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9LsiMSNseGVhUiyjTsE/lnumuh64Zw/J5JJv6BMDpROXVmfSn
 ioWVDLgBfdijUbTe3TExCyS9WJnvm7L3Z4YYlSqFOXPQ6HjBiZ+P9ukpVtEjIK7ZYqrlacRn15R
 fqdz7L778Y8Dc0X8MXg==
X-Received: from edcob24.prod.google.com
 ([2002:a05:6402:ca18:b0:6ba:8583:4c36])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:4283:b0:6bc:ab23:9489 with SMTP id
 4fb4d7f45d1cf-6c16af74d59mr1845557a12.15.1796999766943; 
 Fri, 11 Dec 2026 06:36:06 -0800 (PST)
Date: Fri, 11 Dec 2026 14:35:58 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAE0KHGsC/13MSw7CIBSF4a00d+w1PIRYR92H6aDClZLY0oCSm
 oa9i3Xm8D/J+TZIFD0luDQbRMo++TDXEIcGzDjMjtDb2iCY0OzENbrllSe0cUJayWCrB80VvzG
 rJNTTEunu1x289rVHn54hvnc/8+/6oxRT/1TmyLBVZ8m0JSs1dS4E96CjCRP0pZQPPyBK5K0AA AA=
X-Change-Id: 20260416-gpuvm-drm-exec-96a6151b0d53
X-Developer-Key: i=aliceryhl@google.com; a=openpgp;
 fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=7543; i=aliceryhl@google.com; 
 h=from:subject:message-id;
 bh=JXGxiWPlGiD7gNjYZV6Fqp6Baexo/RtoHP1q0sz6ajo=; 
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrHApRgLWe8bWIAhRJ9OiO7LPaNQ19OupQRWKxK
 zwkSfa/wGeJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxwKUQAKCRAEWL7uWMY5
 RglhD/9g6IHUFUZ/0c4NV3Eto3vGbbP6sImWmGE6hoH+Y+2C4x3QQtv9WVqf9aDd6YGxgnkmepR
 Hf09NtS01uRyT7FzrvHzhGk7IdHds3i5nPPwg+wIEMKR3Vcje9XW/4zmse1yCEhNFWkXr4MCzrR
 FFZstGIFPMEonEaO9so2zPOJsear/SZeMLSzHrtMfeGOrU/CdxHhKAdTlTDs1sXgMckMFYmQYh2
 szRal5R2vqN3wReYsQ7XuGmogagrDZis22ZAw61m4YlIBgZy7rDOCdF1eGGeCrGp3vA+FxQN4/m
 Td4HUxUjphuv7ue/PWcbrLiKLg1xqqSgQH4RWbjSY93+jWYLrcoycP6bFoyu0kfMXrKJLDEl3pE
 O8IxQ2r8aU14PkRjHZM1S6ruxK2DLM8d5Vst2sHMTQ/72SaY7llLMBbrxUovo+iymPs2ZuBPP9o
 wdKtQUgCwI/EYqeVOdJlhrIVCyLXYjFV6efyVQux1In3KpYHyHJzYqwMH9wgK41kab2HMBc7mK5
 /fXrHxnK7xNl9JZkZS5YaW3lO/fYT0EvkGwS+hviKL7261x5gO0yMMosO9zVhVmD2lVWCE7aTmH
 LZ9DVzJuJB68HIpFYp4m9VRVrX6M8tutdFAXOmMTz1cxLy/SW+K5jhyYMUP2l9uRaLzjvy9ddIr
 RBhMlJ48Y2Bh0rw==
X-Mailer: b4 0.14.3
Message-ID: <20261211-gpuvm-drm-exec-v2-1-c260f6b90a42@google.com>
Subject: [PATCH v2] drm/gpuvm: rust: add drm_gpuvm_exec support
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 "=?utf-8?q?Thomas_Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, Gary Guo <gary@garyguo.net>, 
 "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>,
 Philipp Stanner <pstanner@redhat.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, 
 "=?utf-8?q?Christian_K=C3=B6nig?=" <christian.koenig@amd.com>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 "=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>,
 linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds support for simple usage of drm_gpuvm_exec() for locking all
of the dma reservations and adding fences to them. For more complex
usage that does not involve locking all reservations, it is expected
that the ww-mutex abstractions will be used instead.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Changes in v2:
- Rebase onto drm-rust-next.
- Drop the stub dma_fence patch now that rust/kernel/dma_buf/dma_fence.rs i=
s merged; expose `Fence::as_raw()` as `pub`.
- Format `dma_buf` imports vertically (Onur =C3=96zkan).
- Derive `Copy, Clone, Debug, PartialEq, Eq` on `DmaResvUsage` and add `#[i=
nline]` to `PinnedDrop::drop` on `GpuVmExec`.
- Link to v1: https://lore.kernel.org/r/20260505-gpuvm-drm-exec-v1-0-958306=
ded36e@google.com
---
 rust/bindings/bindings_helper.h  |  2 ++
 rust/helpers/drm_gpuvm.c         |  6 ++++
 rust/kernel/dma_buf/dma_fence.rs |  4 ++-
 rust/kernel/dma_buf/mod.rs       | 18 ++++++++++
 rust/kernel/drm/gpuvm/mod.rs     | 75 ++++++++++++++++++++++++++++++++++++=
++++
 5 files changed, 104 insertions(+), 1 deletion(-)

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helpe=
r.h
index 3791af0aadc7..fe2a2dd12a4a 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -157,6 +157,8 @@ const vm_flags_t RUST_CONST_HELPER_VM_MIXEDMAP =3D VM_M=
IXEDMAP;
 const vm_flags_t RUST_CONST_HELPER_VM_HUGEPAGE =3D VM_HUGEPAGE;
 const vm_flags_t RUST_CONST_HELPER_VM_NOHUGEPAGE =3D VM_NOHUGEPAGE;
=20
+const u32 RUST_CONST_HELPER_DRM_EXEC_INTERRUPTIBLE_WAIT =3D DRM_EXEC_INTER=
RUPTIBLE_WAIT;
+
 #if IS_ENABLED(CONFIG_GPU_BUDDY)
 const unsigned long RUST_CONST_HELPER_GPU_BUDDY_RANGE_ALLOCATION =3D GPU_B=
UDDY_RANGE_ALLOCATION;
 const unsigned long RUST_CONST_HELPER_GPU_BUDDY_TOPDOWN_ALLOCATION =3D GPU=
_BUDDY_TOPDOWN_ALLOCATION;
diff --git a/rust/helpers/drm_gpuvm.c b/rust/helpers/drm_gpuvm.c
index 4130b6325213..30fb1777fbf2 100644
--- a/rust/helpers/drm_gpuvm.c
+++ b/rust/helpers/drm_gpuvm.c
@@ -23,4 +23,10 @@ bool rust_helper_drm_gpuvm_is_extobj(struct drm_gpuvm *g=
puvm,
 	return drm_gpuvm_is_extobj(gpuvm, obj);
 }
=20
+__rust_helper
+void rust_helper_drm_gpuvm_exec_unlock(struct drm_gpuvm_exec *vm_exec)
+{
+	drm_gpuvm_exec_unlock(vm_exec);
+}
+
 #endif // CONFIG_RUST_DRM_GPUVM
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fen=
ce.rs
index a1d851656562..ed2a3e8fbabd 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -554,7 +554,9 @@ pub fn seqno(&self) -> u64 {
         unsafe { (*self.as_raw()).seqno }
     }
=20
-    fn as_raw(&self) -> *mut bindings::dma_fence {
+    /// Returns the raw [`bindings::dma_fence`] pointer.
+    #[inline]
+    pub fn as_raw(&self) -> *mut bindings::dma_fence {
         self.inner.get()
     }
=20
diff --git a/rust/kernel/dma_buf/mod.rs b/rust/kernel/dma_buf/mod.rs
index 4764a828642e..c263da5fe23c 100644
--- a/rust/kernel/dma_buf/mod.rs
+++ b/rust/kernel/dma_buf/mod.rs
@@ -12,3 +12,21 @@
     FenceContext,
     FenceContextOps, //
 };
+
+/// How the fences from a `dma_resv` obj are used.
+///
+/// Please see [the C-side documentation][dma_resv_usage] for more details=
.
+///
+/// [dma_resv_usage]: https://docs.kernel.org/driver-api/dma-buf.html#c.dm=
a_resv_usage
+#[repr(u32)]
+#[derive(Copy, Clone, Debug, PartialEq, Eq)]
+pub enum DmaResvUsage {
+    /// For in kernel memory management only (e.g. copying, clearing memor=
y).
+    Kernel =3D bindings::dma_resv_usage_DMA_RESV_USAGE_KERNEL,
+    /// Implicit write synchronization for userspace submissions.
+    Write =3D bindings::dma_resv_usage_DMA_RESV_USAGE_WRITE,
+    /// Implicit read synchronization for userspace submissions.
+    Read =3D bindings::dma_resv_usage_DMA_RESV_USAGE_READ,
+    /// No implicit sync (e.g. preemption fences, page table updates, TLB =
flushes).
+    Bookkeep =3D bindings::dma_resv_usage_DMA_RESV_USAGE_BOOKKEEP,
+}
diff --git a/rust/kernel/drm/gpuvm/mod.rs b/rust/kernel/drm/gpuvm/mod.rs
index 23e73da865fb..dc6b25d508ca 100644
--- a/rust/kernel/drm/gpuvm/mod.rs
+++ b/rust/kernel/drm/gpuvm/mod.rs
@@ -16,6 +16,10 @@
         Flags as AllocFlags, //
     },
     bindings,
+    dma_buf::{
+        DmaResvUsage,
+        Fence, //
+    },
     drm,
     drm::gem::IntoGEMObject,
     error::to_result,
@@ -218,6 +222,30 @@ pub fn obtain(
         Ok(GpuVmBoAlloc::new(self, obj, data)?.obtain())
     }
=20
+    /// Prepare this GPUVM.
+    ///
+    /// The parameter indicates how many fences to preallocate space for.
+    #[inline]
+    pub fn prepare(&self, num_fences: u32) -> impl PinInit<GpuVmExec<'_, T=
>, Error> {
+        try_pin_init!(GpuVmExec {
+            exec <- Opaque::try_ffi_init(|exec: *mut bindings::drm_gpuvm_e=
xec| {
+                // SAFETY: exec is valid but unused memory, so we can writ=
e.
+                unsafe {
+                    ptr::write_bytes(exec, 0u8, 1usize);
+                    ptr::write(&raw mut (*exec).vm, self.as_raw());
+                    ptr::write(&raw mut (*exec).flags, bindings::DRM_EXEC_=
INTERRUPTIBLE_WAIT);
+                    ptr::write(&raw mut (*exec).num_fences, num_fences);
+                }
+
+                // SAFETY: If successful, this `struct drm_gpuvm_exec` rem=
ains valid until this is
+                // unlocked because it's pinned and unlocks it in drop. Th=
e contained pointer to
+                // `self` remains valid because `GpuVmExec` borrows from `=
self`.
+                to_result(unsafe { bindings::drm_gpuvm_exec_lock(exec) })
+            }),
+            _gpuvm: PhantomData,
+        })
+    }
+
     /// Clean up buffer objects that are no longer used.
     #[inline]
     pub fn deferred_cleanup(&self) {
@@ -332,3 +360,50 @@ fn deref(&self) -> &GpuVm<T> {
         &self.0
     }
 }
+
+/// The exec token for preparing the objects.
+///
+/// # Invariants
+///
+/// Owns a GPUVM exec context.
+#[pin_data(PinnedDrop)]
+pub struct GpuVmExec<'vm, T: DriverGpuVm> {
+    #[pin]
+    exec: Opaque<bindings::drm_gpuvm_exec>,
+    _gpuvm: PhantomData<&'vm mut GpuVm<T>>,
+}
+
+impl<'vm, T: DriverGpuVm> GpuVmExec<'vm, T> {
+    /// Add a fence.
+    ///
+    /// The caller must ensure that the preallocated space for fences is s=
ufficient.
+    #[inline]
+    pub fn resv_add_fence(
+        &self,
+        fence: &Fence,
+        private_usage: DmaResvUsage,
+        extobj_usage: DmaResvUsage,
+    ) {
+        // SAFETY: This method takes a refcount on the fence, so it's only=
 required to be valid for
+        // the duration of this method. If there is not enough space for t=
he pre-allocated fence,
+        // then this leads to a BUG_ON() but does not trigger UB.
+        unsafe {
+            bindings::drm_gpuvm_resv_add_fence(
+                (*self.exec.get()).vm,
+                &raw mut (*self.exec.get()).exec,
+                fence.as_raw(),
+                private_usage as u32,
+                extobj_usage as u32,
+            )
+        }
+    }
+}
+
+#[pinned_drop]
+impl<'vm, T: DriverGpuVm> PinnedDrop for GpuVmExec<'vm, T> {
+    #[inline]
+    fn drop(self: Pin<&mut Self>) {
+        // SAFETY: We hold the lock, so it's safe to unlock.
+        unsafe { bindings::drm_gpuvm_exec_unlock(self.exec.get()) };
+    }
+}

---
base-commit: b398a942e2c825c9e2e0053278ba9a98c8bb4779
change-id: 20260416-gpuvm-drm-exec-96a6151b0d53

Best regards,
--=20
Alice Ryhl <aliceryhl@google.com>

