Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83822606A32C
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=PxAoYIUT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42FEC10FB37;
	Tue, 15 Dec 2026 00:00:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ACF210ECE9
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:00:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD9BA45439;
 Tue, 15 Dec 2026 00:00:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797292809;
 b=gqZ3FtBd6A47MSWBWTZJMVgVUj0PQjzJa9qrao16UA+mUbgJeBmEOWn41F3WZrehzbN/
 aaze8RHY9+iQbg4LkHa3QNO/he+ifLNb4dhcFnq/IcgpMAang0LZ9Lv9T/A1Ew2txPRpp
 +QqMTW5MbhH9i0rFZcM2j/5PwhMZb7ZxYwM508CfIXiaCh1mtx4ujGzKXh+cbs6gPxqwg
 Oy9OUDKALHkSY5m5+xtfWDxHwJGwEDWJVjEZoXYiR8FLoYF+PjXdt584YuBIZyZclPDOz
 f5q2i5/2/WGNJJOUGbmxPJAtsg1PMjNOFcKl/7lSH2xd5rzbcEYKtPRk1I6qTi4Y/jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797292809;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
 bh=IVI3Hlnmj+xUA0HAUYWgQxYJMtQsRyzhNCR62c7CRoI=;
 b=SBzGtiN62rcY3DzQAYMAjMj9it4+QyXchkBMR4v9IiFVeja1rD1TKBOFmDePJv/xEMVN
 Ks7QUvkYfxpyat3WB621WzWEcLj7gNhSXHKx2PUiZtfPHTX/y41UKfF/rj3x8cH0NRmIz
 NLOgjICmET+I1OQM6TC5hF0MNanyNuK6Z+SJ67bOU2/rQ8GQrBDwuyr4YdXc2xGgl0WmB
 468PiCHm8A8N7AOfrj5yjTy7p53a4GwKjE+pf+4ugLGriCSYCbYVrShPO7V7ClzNOkBMG
 cGHrDICB6xFABLmzgjHPeLqU5RYiKirIcIL3cB/CVCbVLvdNsLjNsahlEAdhbD1tG2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 32E8A1F01569;
 Tue, 15 Dec 2026 00:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
 t=1797292809; bh=IVI3Hlnmj+xUA0HAUYWgQxYJMtQsRyzhNCR62c7CRoI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=PxAoYIUT7s8DUCxf4yQboYOC9a78RP9cNZl+ezZQNMbrlPs04AEKxCeALk6V9igck
 5EARtPhh4t7S6cUTt8gfBXQlC0ndLZAMhwRT24BfV80ey3f8y4lAI4WJDAGMpFDp+7
 WkEaTvAr3VFXtWud9ObbiUhlyxu10jBxraTnldo8=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A6A2953E1A;
 Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
From: Alvin Sun <alvin.sun@linux.dev>
Date: Tue, 15 Dec 2026 07:47:48 +0800
Subject: [PATCH v8 5/9] drm/tyr: add VA layouts for the MCU VM and user VMs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-tyr-ioctls-v8-5-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
In-Reply-To: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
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
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: Sami Tolvanen <samitolvanen@google.com>, rust-for-linux@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797292802; l=10729;
 i=alvin.sun@linux.dev; s=20260317; h=from:subject:message-id;
 bh=SYlVac5xGoFGb/SAOyBYZ0LR/1F0F9vuxHTY+X5xgt8=;
 b=dbWiDkFpxtmLAZSgAxMUsPLW2ntwxL9ebS9r19icT76DMiF5xo9knOMMIUwi9J8NrQh1OK1o+
 c9s7/g+323yA9cUzvZl/QJ8DOh/JtNuL8ZrVaT2krkxRokm33ashOys
X-Developer-Key: i=alvin.sun@linux.dev; a=ed25519;
 pk=CHcwQp8GSoj25V/L1ZWNSQjWp9eSIb0s9LKr0Nm3WuE=
X-Endpoint-Received: by B4 Relay for alvin.sun@linux.dev/20260317 with
 auth_id=684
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Vm::new() creates a VM that spans the whole GPU address range,
0..1 << va_bits. Its only caller creates the MCU VM.

User VMs, which VM_CREATE adds later in this series, cannot use that
range as is, because the uAPI splits a user VM in two. User space gets
the lower part, and the kernel keeps the rest for objects it maps into
the VM. The MCU VM does not need the whole range either, since firmware
sections are mapped at 32-bit addresses and Panthor creates this VM
with a 4 GiB range.

Add VmLayout, which holds the full range of a VM and its user part, and
replace Vm::new() with two constructors:

- Vm::new_for_fw() covers 0..4G and has no user part.
- Vm::new_for_user() covers the whole GPU range and splits it with
  VmLayout::compute().

The split follows panthor_vm_create_check_args() and leaves the kernel
at least 256 MiB.

Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
---
 drivers/gpu/drm/tyr/fw.rs |   3 +-
 drivers/gpu/drm/tyr/vm.rs | 167 +++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 153 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index 19607c50d5953..f069af75c8c00 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -51,7 +51,6 @@
         KernelBoVaAlloc, //
     },
     gpu::GpuInfo,
-
     mmu::Mmu,
     regs::{
         gpu_control::{
@@ -230,7 +229,7 @@ pub(crate) fn new<'a, 'res>(
     ) -> impl PinInit<Self, Error> + use<'a, 'mmu, 'res> {
         try_pin_init!(Self {
             iomem,
-            vm <- Vm::new(dev, ddev, mmu, gpu_info),
+            vm <- Vm::new_for_fw(dev, ddev, mmu, gpu_info),
             sections: {
                 let vm = vm.get_ref();
                 vm.activate()?;
diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 81fad916241e0..b28868627646e 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -8,6 +8,7 @@
 //! mapped into hardware address space (AS) slots for GPU execution.
 
 use core::marker::PhantomData;
+use core::num::NonZeroU64;
 use core::ops::Range;
 
 use kernel::{
@@ -49,7 +50,10 @@
         Alignable,
         Alignment, //
     },
-    sizes::SizeConstants,
+    sizes::{
+        LargeSizeConstants,
+        SizeConstants, //
+    },
     sync::{
         aref::ARef,
         Arc,
@@ -181,6 +185,90 @@ fn try_from(value: u32) -> Result<Self, Self::Error> {
     }
 }
 
+/// User VA size request for a user VM.
+pub(crate) enum UserVaRequest {
+    /// Split based on `task_size()` and the GPU VA range.
+    Auto,
+    /// Caller-specified size; construction guarantees `> 0`.
+    Fixed(NonZeroU64),
+}
+
+impl UserVaRequest {
+    /// UAPI boundary normalization: `0` -> [`Auto`](Self::Auto).
+    #[expect(dead_code)]
+    pub(crate) fn from_uapi(v: u64) -> Self {
+        match NonZeroU64::new(v) {
+            Some(size) => Self::Fixed(size),
+            None => Self::Auto,
+        }
+    }
+}
+
+/// Final user/kernel VA layout for a VM.
+pub(crate) struct VmLayout {
+    /// Full GPU VA range covered by this VM.
+    pub(crate) full: Range<u64>,
+    /// User-accessible VA range. Empty for MCU VMs.
+    pub(crate) user: Range<u64>,
+}
+
+impl VmLayout {
+    /// Kernel VA range, reserved for future kernel object allocation.
+    #[expect(dead_code)]
+    pub(crate) fn kernel(&self) -> Range<u64> {
+        self.user.end..self.full.end
+    }
+
+    /// Compute a user/kernel split for a user VM from the full GPU VA range and
+    /// a user request.
+    pub(crate) fn compute(full: Range<u64>, req: UserVaRequest) -> Result<Self> {
+        // Minimum VA space reserved for kernel objects (heaps, ring buffers, ...).
+        const MIN_KERNEL_VA: u64 = u64::SZ_256M;
+
+        if full.end <= MIN_KERNEL_VA {
+            return Err(EINVAL);
+        }
+
+        let user_max = full.end - MIN_KERNEL_VA;
+
+        let user_end = match req {
+            UserVaRequest::Fixed(v) => {
+                let user_size = v.get();
+                if user_size > user_max {
+                    return Err(EINVAL);
+                }
+                user_size
+            }
+            UserVaRequest::Auto => {
+                let task_size = u64::from_safe_cast(current!().task_size());
+                let candidate = if task_size < full.end {
+                    task_size
+                } else {
+                    // If the range exceeds 4G, split it in two so CPU and
+                    // GPU share the same addresses (SVM).
+                    if full.end > u64::SZ_4G {
+                        full.end / 2
+                    } else {
+                        user_max
+                    }
+                };
+                candidate.min(user_max)
+            }
+        };
+
+        let delta = full.end - user_end;
+        // Pick a kernel VA range that's a power of two, to have a clear split.
+        let kernel_va_range = 1u64 << delta.ilog2();
+        let kernel_va_start = full.end - kernel_va_range;
+        let full_start = full.start;
+
+        Ok(Self {
+            full,
+            user: full_start..kernel_va_start,
+        })
+    }
+}
+
 /// Arguments for a virtual memory map operation.
 struct VmMapArgs<'res> {
     /// Access permissions and caching behavior for the mapping.
@@ -437,21 +525,68 @@ pub(crate) struct Vm<'a, 'res> {
     /// Non-core part of the GPUVM. Can be used for stuff that doesn't modify the
     /// internal mapping tree, like GpuVm::obtain()
     gpuvm: ARef<GpuVm<GpuVmData<'res>>>,
-    /// VA range for this VM.
-    va_range: Range<u64>,
+    /// VA layout for this VM.
+    pub(crate) layout: VmLayout,
 }
 
 impl<'a, 'res> Vm<'a, 'res> {
-    /// Creates a new GPU virtual address space.
+    /// Creates the MCU/firmware VM.
     ///
-    /// The VM is initialized with a page table configured according to the GPU's
-    /// address translation capabilities and registered with the GPUVM framework.
-    pub(crate) fn new<'b>(
+    /// The MCU VM is entirely kernel-managed: it has no user-accessible range.
+    pub(crate) fn new_for_fw<'b>(
         dev: &'res Device<Bound>,
         ddev: &'b TyrDrmDevice,
         mmu: &'a Mmu<'res>,
         gpu_info: &'b GpuInfo,
     ) -> impl PinInit<Self, Error> + 'b
+    where
+        'a: 'b,
+    {
+        // As in panthor: the CSF MCU is a Cortex-M7 and can only address 4G.
+        let layout = VmLayout {
+            full: 0..u64::SZ_4G,
+            user: 0..0u64,
+        };
+        Self::new_internal(dev, ddev, mmu, gpu_info, layout)
+    }
+
+    /// Creates a user VM, splitting the GPU VA range per `user_va`.
+    #[expect(dead_code)]
+    pub(crate) fn new_for_user<'b>(
+        dev: &'res Device<Bound>,
+        ddev: &'b TyrDrmDevice,
+        mmu: &'a Mmu<'res>,
+        gpu_info: &'b GpuInfo,
+        user_va: UserVaRequest,
+    ) -> impl PinInit<Self, Error> + 'b
+    where
+        'a: 'b,
+    {
+        pin_init::pin_init_scope(move || {
+            let mmu_features = MMU_FEATURES::from_raw(gpu_info.mmu_features);
+            let va_bits = mmu_features.va_bits().get();
+            let range = 0..(1u64 << va_bits);
+
+            let layout = VmLayout::compute(range.clone(), user_va).inspect_err(|_| {
+                dev_dbg!(
+                    dev,
+                    "Failed to split GPU VA range {:#x}..{:#x} into user and kernel regions\n",
+                    range.start,
+                    range.end
+                );
+            })?;
+            Ok(Self::new_internal(dev, ddev, mmu, gpu_info, layout))
+        })
+    }
+
+    /// Initializes a VM with the given layout.
+    fn new_internal<'b>(
+        dev: &'res Device<Bound>,
+        ddev: &'b TyrDrmDevice,
+        mmu: &'a Mmu<'res>,
+        gpu_info: &'b GpuInfo,
+        layout: VmLayout,
+    ) -> impl PinInit<Self, Error> + 'b
     where
         'a: 'b,
     {
@@ -460,7 +595,6 @@ pub(crate) fn new<'b>(
             let va_bits = mmu_features.va_bits().get();
             let pa_bits = mmu_features.pa_bits().get();
 
-            let range = 0..(1u64 << va_bits);
             let reserve_range = 0..0u64;
 
             // dummy_obj is used to initialize the GPUVM tree.
@@ -472,7 +606,7 @@ pub(crate) fn new<'b>(
                 c"Tyr::GpuVm",
                 ddev,
                 &*dummy_obj,
-                range.clone(),
+                layout.full.clone(),
                 reserve_range,
                 GpuVmData::<'res> {
                     pt_out_of_sync: 0..0,
@@ -492,7 +626,7 @@ pub(crate) fn new<'b>(
                 mmu,
                 gpuvm,
                 gpuvm_unique <- new_mutex!(gpuvm_unique),
-                va_range: range,
+                layout,
             }))
         })
     }
@@ -523,7 +657,10 @@ pub(crate) fn kill(&self) {
         // TODO: Turn the VM into a state where it can't be used.
         let _ = self.deactivate();
         let _ = self
-            .unmap_range(self.va_range.start, self.va_range.end - self.va_range.start)
+            .unmap_range(
+                self.layout.full.start,
+                self.layout.full.end - self.layout.full.start,
+            )
             .inspect_err(|e| {
                 dev_err!(self.dev, "Failed to unmap range during deactivate: {:?}", e);
             });
@@ -660,14 +797,14 @@ pub(crate) fn unmap_range(&self, va: u64, size: u64) -> Result {
 
         let end = va.checked_add(size).ok_or(EINVAL)?;
 
-        if va < self.va_range.start || end > self.va_range.end {
+        if va < self.layout.full.start || end > self.layout.full.end {
             dev_err!(
                 self.dev,
                 "Unmap range {:#x}..{:#x} exceeds VM range {:#x}..{:#x}",
                 va,
                 end,
-                self.va_range.start,
-                self.va_range.end
+                self.layout.full.start,
+                self.layout.full.end
             );
             return Err(EINVAL);
         }
@@ -677,7 +814,7 @@ pub(crate) fn unmap_range(&self, va: u64, size: u64) -> Result {
             region: va..end,
         };
 
-        let full_vm = va == self.va_range.start && end == self.va_range.end;
+        let full_vm = va == self.layout.full.start && end == self.layout.full.end;
 
         let mut resources = VmOpResources {
             preallocated_gpuvas: if full_vm {

-- 
2.43.0


