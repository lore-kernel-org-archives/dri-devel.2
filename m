Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB26606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcNPb/xM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 433A510F34A;
	Mon, 30 Nov 2026 23:20:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 818C710F54B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 23:20:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1B3D94405A;
 Mon, 30 Nov 2026 23:20:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462911F00898;
 Mon, 30 Nov 2026 23:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796080805;
 bh=JAz6ABRz5k1h02/LTRgvygzmY4G3gr8N4ld1c62C57o=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=fcNPb/xM5fjkHyK7GnisllY4PnwyNOp3SWpWAYM0cxrb4k7uVFRv9rzvOuotn8gEe
 Kcm5+IMwNNo4pmESj+1AQWT6cg9Ft1lq0CUJW3axVV8ILtxW7u137EBMvxn7KmheUQ
 YelA6nHRTg8GUUlnK8P8za0e3Ny/L5GS9GkiIvwRcJLGAFYHP++9Kt1xUbqATekNhY
 H//lcjPGJNWR9+vvJ2BuT/PhN/+mNCFqCYKK9ph829z3sPolnmy2KmrqvD+F0pkDSn
 yxiXKE0viAWA4Xz4lRzv/f8cH2uecM/Fq4v65nR4urRE1XheYWAtuQpv+EUiOUvHMM
 z0VKBMET71QnA==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org, aliceryhl@google.com, daniel.almeida@collabora.com,
 airlied@gmail.com, simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net,
 ojeda@kernel.org, boqun@kernel.org, bjorn3_gh@protonmail.com,
 a.hindborg@kernel.org, tmgross@umich.edu, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] drm/tyr: use pin-init self-referential support
Date: Tue,  1 Dec 2026 00:19:36 +0100
Message-ID: <20261130231950.955224-3-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130231950.955224-1-dakr@kernel.org>
References: <20261130231950.955224-1-dakr@kernel.org>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that pin-init supports self-referential structs, Arc is no longer
needed just to share resources whose lifetimes are bounded by their
owners.

Use pin-init's self-referential support to share the MMIO mapping, MMU
and firmware VM through borrows instead of Arc, avoiding their separate
allocations and reference counts.

Hide the invariant resource lifetime shared by the VM and its sections
behind an existential lifetime that outlives 'mmu, so Firmware only needs
a single lifetime parameter.

Cc: Gary Guo <gary@garyguo.net>
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/drm/tyr/driver.rs            |  38 +++---
 drivers/gpu/drm/tyr/fw.rs                | 152 ++++++++++++-----------
 drivers/gpu/drm/tyr/gem.rs               |  15 +--
 drivers/gpu/drm/tyr/mmu.rs               |  36 +++---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  14 +--
 drivers/gpu/drm/tyr/tyr.rs               |   5 +
 drivers/gpu/drm/tyr/vm.rs                |  93 +++++++-------
 7 files changed, 179 insertions(+), 174 deletions(-)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index 557f2ec0a767..a2fa7350f144 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -29,7 +29,7 @@
     regulator::Regulator,
     sizes::SZ_2M,
     sync::{
-        Arc,
+        aref::ARef,
         Mutex, //
     },
     time, //
@@ -71,7 +71,14 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
     pub(crate) pdev: &'drm platform::Device<Bound>,
 
     /// Firmware sections.
-    pub(crate) fw: Firmware<'drm>,
+    #[pin]
+    #[uses('mmu: invariant)]
+    pub(crate) fw: Firmware<'mmu>,
+
+    /// MMU shared by the firmware and its buffer objects.
+    #[pin]
+    #[uses('iomem: invariant)]
+    mmu: Mmu<'iomem>,
 
     #[pin]
     clks: Mutex<Clocks>,
@@ -80,7 +87,7 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
     regulators: Mutex<Regulators>,
 
     /// GPU MMIO register mapping.
-    pub(crate) iomem: Arc<IoMem<'drm>>,
+    pub(crate) iomem: IoMem<'drm>,
 
     /// GPU information read from hardware during probe.
     pub(crate) gpu_info: GpuInfo,
@@ -135,7 +142,7 @@ fn probe<'bound>(
 
             let request = pdev.io_request_by_index(0).ok_or(ENODEV)?;
 
-            let iomem = Arc::new(request.iomap_sized::<SZ_2M>()?, GFP_KERNEL)?;
+            let iomem = request.iomap_sized::<SZ_2M>()?;
 
             issue_soft_reset(pdev.as_ref(), &iomem)?;
             gpu::l2_power_on(pdev.as_ref(), &iomem)?;
@@ -152,18 +159,7 @@ fn probe<'bound>(
             unsafe { pdev.dma_set_mask_and_coherent(DmaMask::try_new(pa_bits)?)? };
 
             let unreg_dev = drm::UnregisteredDevice::<TyrDrmDriver>::new(pdev)?;
-
-            let mmu = Mmu::new(pdev.as_ref(), iomem.as_arc_borrow(), &gpu_info)?;
-
-            let firmware = Firmware::new(
-                pdev.as_ref(),
-                iomem.clone(),
-                &unreg_dev,
-                mmu.as_arc_borrow(),
-                &gpu_info,
-            )?;
-
-            firmware.boot()?;
+            let ddev = ARef::from(&*unreg_dev);
 
             Ok(try_pin_init!(TyrPlatformDriverData {
                 // SAFETY: `_reg` is stored in `TyrPlatformDriverData` and dropped when the
@@ -171,9 +167,13 @@ fn probe<'bound>(
                 _reg <- unsafe { drm::Registration::new(
                     pdev.as_ref(),
                     unreg_dev,
-                    pin_init!(TyrDrmRegistrationData {
+                    try_pin_init!(TyrDrmRegistrationData {
+                        iomem,
+                        gpu_info,
+                        mmu <- Mmu::new(pdev.as_ref(), iomem, gpu_info),
+                        fw <- Firmware::new(pdev.as_ref(), iomem, &ddev, mmu.get_ref(), gpu_info),
+                        _: { fw.boot()?; },
                         pdev,
-                        fw: firmware,
                         clks <- new_mutex!(Clocks {
                             core: core_clk,
                             stacks: stacks_clk,
@@ -183,8 +183,6 @@ fn probe<'bound>(
                             _mali: mali_regulator,
                             _sram: sram_regulator,
                         }),
-                        iomem,
-                        gpu_info,
                     }),
                 )},
                 _: { dev_dbg!(pdev, "Tyr initialized correctly.") },
diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index 6521c5c1b63a..698c3e9b6845 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -29,10 +29,6 @@
     num::Bounded,
     prelude::*,
     str::CString,
-    sync::{
-        Arc,
-        ArcBorrow, //
-    },
     time, //
 };
 
@@ -131,7 +127,7 @@ fn try_from_fw(value: u32) -> Result<Self> {
 }
 
 /// A parsed section of the firmware binary.
-struct Section<'res> {
+struct Section<'a, 'res> {
     // Raw firmware section data for reset purposes
     #[expect(dead_code)]
     data: KVec<u8>,
@@ -139,34 +135,41 @@ struct Section<'res> {
     // Keep the BO backing this firmware section so that both the
     // GPU mapping and CPU mapping remain valid until the Section is dropped.
     #[expect(dead_code)]
-    mem: gem::KernelBo<'res>,
+    mem: gem::KernelBo<'a, 'res>,
 }
 
 /// Loaded firmware with sections mapped into MCU VM.
-pub(crate) struct Firmware<'res> {
+#[pin_data(PinnedDrop)]
+pub(crate) struct Firmware<'mmu>
+where
+    exists<'res>: 'mmu,
+{
     /// Iomem need to access registers.
-    iomem: Arc<IoMem<'res>>,
-
-    /// MCU VM.
-    vm: Arc<Vm<'res>>,
+    iomem: &'mmu IoMem<'mmu>,
 
     /// List of firmware sections.
-    #[expect(dead_code)]
-    sections: KVec<Section<'res>>,
+    #[uses('res: invariant)]
+    sections: KVec<Section<'vm, 'res>>,
+
+    /// MCU VM.
+    #[pin]
+    #[uses('res: invariant)]
+    vm: Vm<'mmu, 'res>,
 }
 
-impl<'res> Drop for Firmware<'res> {
-    fn drop(&mut self) {
+#[pinned_drop]
+impl PinnedDrop for Firmware<'_> {
+    fn drop(self: Pin<&mut Self>) {
         // Stop the MCU before releasing its firmware mappings and memory.
         let _ = self.stop();
 
         // AS slots retain a VM ref, we need to kill the circular ref manually.
-        self.vm.kill();
+        self.with_vm(|vm| vm.kill());
     }
 }
 
-impl<'res> Firmware<'res> {
-    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'res>, data: &KVec<u8>) -> Result {
+impl<'mmu> Firmware<'mmu> {
+    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'_, '_>, data: &KVec<u8>) -> Result {
         if data.is_empty() {
             return Ok(());
         }
@@ -212,62 +215,65 @@ fn load(
     }
 
     /// Load firmware and map sections into MCU VM.
-    pub(crate) fn new(
+    pub(crate) fn new<'a, 'res>(
         dev: &'res Device<Bound>,
-        iomem: Arc<IoMem<'res>>,
-        ddev: &TyrDrmDevice,
-        mmu: ArcBorrow<'_, Mmu<'res>>,
-        gpu_info: &GpuInfo,
-    ) -> Result<Firmware<'res>> {
-        let vm = Vm::new(dev, ddev, mmu, gpu_info)?;
-        vm.activate()?;
-
-        let result = (|| {
-            let (fw, parsed_sections) = Self::load(dev, ddev, gpu_info)?;
-            let mut sections = KVec::new();
-            for parsed in parsed_sections {
-                let size = u64::from(parsed.va.end.checked_sub(parsed.va.start).ok_or(EINVAL)?);
-
-                let va = u64::from(parsed.va.start);
-
-                let mut mem = KernelBo::new(
-                    ddev,
-                    vm.clone(),
-                    size,
-                    KernelBoVaAlloc::Explicit(va),
-                    parsed.vm_map_flags,
-                )?;
-
-                let section_start = parsed.data_range.start as usize;
-                let section_end = parsed.data_range.end as usize;
-                let mut data = KVec::new();
-
-                // Ensure that the firmware slice is not out of bounds.
-                let fw_data = fw.data();
-                let bytes = fw_data.get(section_start..section_end).ok_or(EINVAL)?;
-                data.extend_from_slice(bytes, GFP_KERNEL)?;
-
-                Self::init_section_mem(dev, &mut mem, &data)?;
-
-                sections.push(Section { data, mem }, GFP_KERNEL)?;
-            }
-
-            Ok(Firmware {
-                iomem,
-                vm: vm.clone(),
-                sections,
-            })
-        })();
-
-        if result.is_err() {
-            vm.kill();
-        }
-
-        result
+        iomem: &'mmu IoMem<'mmu>,
+        ddev: &'a TyrDrmDevice,
+        mmu: &'mmu Mmu<'res>,
+        gpu_info: &'a GpuInfo,
+    ) -> impl PinInit<Self, Error> + use<'a, 'mmu, 'res> {
+        try_pin_init!(Self {
+            iomem,
+            vm <- Vm::new(dev, ddev, mmu, gpu_info),
+            sections: {
+                let vm = vm.get_ref();
+                vm.activate()?;
+
+                let result: Result<_> = (|| {
+                    let (fw, parsed_sections) = Self::load(dev, ddev, gpu_info)?;
+                    let mut sections = KVec::new();
+                    for parsed in parsed_sections {
+                        let size =
+                            u64::from(parsed.va.end.checked_sub(parsed.va.start).ok_or(EINVAL)?);
+
+                        let va = u64::from(parsed.va.start);
+
+                        let mut mem = KernelBo::new(
+                            ddev,
+                            vm,
+                            size,
+                            KernelBoVaAlloc::Explicit(va),
+                            parsed.vm_map_flags,
+                        )?;
+
+                        let section_start = parsed.data_range.start as usize;
+                        let section_end = parsed.data_range.end as usize;
+                        let mut data = KVec::new();
+
+                        // Ensure that the firmware slice is not out of bounds.
+                        let fw_data = fw.data();
+                        let bytes = fw_data.get(section_start..section_end).ok_or(EINVAL)?;
+                        data.extend_from_slice(bytes, GFP_KERNEL)?;
+
+                        Self::init_section_mem(dev, &mut mem, &data)?;
+
+                        sections.push(Section { data, mem }, GFP_KERNEL)?;
+                    }
+
+                    Ok(sections)
+                })();
+
+                if result.is_err() {
+                    vm.kill();
+                }
+
+                result?
+            },
+        })
     }
 
     pub(crate) fn boot(&self) -> Result {
-        let io = &self.iomem;
+        let io = self.iomem;
 
         // Discard any stale global interrupt.
         io.write_reg(JOB_IRQ_CLEAR::zeroed().with_glb(true));
@@ -284,7 +290,7 @@ pub(crate) fn boot(&self) -> Result {
         ) {
             let status = io.read(MCU_STATUS);
             dev_err!(
-                self.vm.dev(),
+                self.with_vm(|vm| vm.dev()),
                 "MCU failed to boot, status: {:?}",
                 status.value()
             );
@@ -297,7 +303,7 @@ pub(crate) fn boot(&self) -> Result {
     }
 
     fn stop(&self) -> Result {
-        let io = &self.iomem;
+        let io = self.iomem;
         io.write_reg(MCU_CONTROL::zeroed().with_req(McuControlMode::Disable));
 
         if let Err(e) = poll::read_poll_timeout(
@@ -308,7 +314,7 @@ fn stop(&self) -> Result {
         ) {
             let status = io.read(MCU_STATUS);
             dev_err!(
-                self.vm.dev(),
+                self.with_vm(|vm| vm.dev()),
                 "MCU failed to stop, status: {:?}",
                 status.value()
             );
diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index c9f9e5592e41..ecf22a277fc0 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -12,10 +12,7 @@
         shmem, //
     },
     prelude::*,
-    sync::{
-        aref::ARef,
-        Arc, //
-    }, //
+    sync::aref::ARef, //
 };
 
 use crate::{
@@ -82,16 +79,16 @@ pub(crate) enum KernelBoVaAlloc {
 /// a GEM object with automatic GPU virtual address (VA) space mapping and cleanup.
 ///
 /// When dropped, the buffer is automatically unmapped from the GPU VA space.
-pub(crate) struct KernelBo<'res> {
+pub(crate) struct KernelBo<'a, 'res> {
     /// The underlying GEM buffer object.
     bo: ARef<Bo>,
     /// The GPU VM this buffer is mapped into.
-    vm: Arc<Vm<'res>>,
+    vm: &'a Vm<'a, 'res>,
     /// The GPU VA range occupied by this buffer.
     va_range: Range<u64>,
 }
 
-impl<'res> KernelBo<'res> {
+impl<'a, 'res> KernelBo<'a, 'res> {
     /// Creates a new kernel-owned buffer object and maps it into GPU VA space.
     ///
     /// This function allocates a new shmem-backed GEM object and immediately maps
@@ -99,7 +96,7 @@ impl<'res> KernelBo<'res> {
     /// cleaned up when the [`KernelBo`] is dropped.
     pub(crate) fn new(
         ddev: &TyrDrmDevice,
-        vm: Arc<Vm<'res>>,
+        vm: &'a Vm<'a, 'res>,
         size: u64,
         va_alloc: KernelBoVaAlloc,
         flags: VmMapFlags,
@@ -138,7 +135,7 @@ pub(crate) fn bo(&self) -> &Bo {
     }
 }
 
-impl Drop for KernelBo<'_> {
+impl Drop for KernelBo<'_, '_> {
     fn drop(&mut self) {
         let va = self.va_range.start;
         let size = self.va_range.end - self.va_range.start;
diff --git a/drivers/gpu/drm/tyr/mmu.rs b/drivers/gpu/drm/tyr/mmu.rs
index e708a181aedb..23daa7ad81d6 100644
--- a/drivers/gpu/drm/tyr/mmu.rs
+++ b/drivers/gpu/drm/tyr/mmu.rs
@@ -21,7 +21,6 @@
     new_mutex,
     prelude::*,
     sync::{
-        Arc,
         ArcBorrow,
         Mutex, //
     }, //
@@ -57,26 +56,27 @@ impl<'res> Mmu<'res> {
     /// Create an MMU component for this device.
     pub(crate) fn new(
         dev: &'res Device<Bound>,
-        iomem: ArcBorrow<'_, IoMem<'res>>,
+        iomem: &'res IoMem<'res>,
         gpu_info: &GpuInfo,
-    ) -> Result<Arc<Mmu<'res>>> {
+    ) -> impl PinInit<Self, Error> + 'res {
         let present = AS_PRESENT::from_raw(gpu_info.as_present).present().get();
-        let slot_count = present.count_ones().try_into()?;
+        try_pin_init!(Self {
+            as_manager <- {
+                let slot_count = present.count_ones().try_into()?;
 
-        let address_space_manager = AddressSpaceManager::new(dev, iomem.into(), present)?;
-        let as_slot_manager =
-            SlotManager::new(address_space_manager, slot_count).inspect_err(|e| {
-                dev_err!(
-                    dev,
-                    "Failed to initialize MMU slot manager with {} slots: {:?}",
-                    slot_count,
-                    e
-                );
-            })?;
-        let mmu_init = try_pin_init!(Self{
-            as_manager <- new_mutex!(as_slot_manager),
-        });
-        Arc::pin_init(mmu_init, GFP_KERNEL)
+                let address_space_manager = AddressSpaceManager::new(dev, iomem, present)?;
+                let as_slot_manager =
+                    SlotManager::new(address_space_manager, slot_count).inspect_err(|e| {
+                        dev_err!(
+                            dev,
+                            "Failed to initialize MMU slot manager with {} slots: {:?}",
+                            slot_count,
+                            e
+                        );
+                    })?;
+                new_mutex!(as_slot_manager)
+            },
+        })
     }
 
     /// Assign a VM to an AS slot, provide a translation table,
diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 49899d395249..f6fdc70a7c58 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -152,7 +152,7 @@ pub(crate) struct AddressSpaceManager<'a> {
     dev: &'a Device<Bound>,
 
     /// Memory-mapped I/O region for GPU register access.
-    iomem: Arc<IoMem<'a>>,
+    iomem: &'a IoMem<'a>,
 
     /// Bitmask of present address space slots from GPU_AS_PRESENT register.
     as_present: u32,
@@ -165,7 +165,7 @@ impl<'a> AddressSpaceManager<'a> {
     /// I/O memory region, along with the bitmask of available AS slots.
     pub(super) fn new(
         dev: &'a Device<Bound>,
-        iomem: Arc<IoMem<'a>>,
+        iomem: &'a IoMem<'a>,
         as_present: u32,
     ) -> Result<AddressSpaceManager<'a>> {
         if as_present.trailing_ones() != as_present.count_ones() {
@@ -216,7 +216,7 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     ///
     /// Returns an error if polling times out after 10ms or if register access fails.
     fn as_wait_ready(&self, as_nr: usize) -> Result {
-        let io = &*self.iomem;
+        let io = self.iomem;
         let op = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
             Ok(io.read(status_reg))
@@ -232,7 +232,7 @@ fn as_wait_ready(&self, as_nr: usize) -> Result {
     /// Returns an error if waiting for ready times out or if register write fails.
     fn as_send_cmd(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
         self.as_wait_ready(as_nr)?;
-        let io = &*self.iomem;
+        let io = self.iomem;
         let command_reg = COMMAND::try_at(as_nr).ok_or(EINVAL)?;
         io.write(command_reg, COMMAND::zeroed().with_command(cmd));
         Ok(())
@@ -253,7 +253,7 @@ fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
         self.validate_as_slot(as_nr)?;
 
-        let io = &*self.iomem;
+        let io = self.iomem;
 
         let transtab = as_config.transtab;
         io.write(
@@ -299,7 +299,7 @@ fn as_disable(&mut self, as_nr: usize) -> Result {
         // Flush AS before disabling
         self.as_send_cmd_and_wait(as_nr, MmuCommand::FlushMem)?;
 
-        let io = &*self.iomem;
+        let io = self.iomem;
 
         io.write(
             TRANSTAB_LO::try_at(as_nr).ok_or(EINVAL)?,
@@ -394,7 +394,7 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
         // because log2(32 KiB) = 15.
         let lockaddr_size = lock_region_log2 - 1;
 
-        let io = &*self.iomem;
+        let io = self.iomem;
 
         // The LOCKADDR base field stores address bits 63:12, so remove the low 12 bits
         // before passing this value to the register macro helper.
diff --git a/drivers/gpu/drm/tyr/tyr.rs b/drivers/gpu/drm/tyr/tyr.rs
index e7ec450bdc9c..7575a5365353 100644
--- a/drivers/gpu/drm/tyr/tyr.rs
+++ b/drivers/gpu/drm/tyr/tyr.rs
@@ -5,6 +5,11 @@
 //! The name "Tyr" is inspired by Norse mythology, reflecting Arm's tradition of
 //! naming their GPUs after Nordic mythological figures and places.
 
+#![allow(
+    clippy::multiple_bound_locations,
+    reason = "pin_data generates additional outlives bounds for borrowed fields"
+)]
+
 use crate::driver::TyrPlatformDriver;
 
 mod driver;
diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index e15f314b9c2e..c3551b531989 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -50,7 +50,6 @@
     sync::{
         aref::ARef,
         Arc,
-        ArcBorrow,
         Mutex, //
     },
     uapi, //
@@ -316,11 +315,11 @@ pub(crate) struct GpuVmData<'a> {
 ///
 /// Each VM can be mapped into a hardware address space slot.
 #[pin_data]
-pub(crate) struct Vm<'res> {
+pub(crate) struct Vm<'a, 'res> {
     /// Data referenced by an AS when the VM is active
     as_data: Arc<VmAsData<'res>>,
     /// MMU manager.
-    mmu: Arc<Mmu<'res>>,
+    mmu: &'a Mmu<'res>,
     /// Parent device used for DMA mapping and page-table operations.
     dev: &'res Device<Bound>,
     /// DRM GPUVM core for managing virtual address space.
@@ -333,59 +332,59 @@ pub(crate) struct Vm<'res> {
     va_range: Range<u64>,
 }
 
-impl<'res> Vm<'res> {
+impl<'a, 'res> Vm<'a, 'res> {
     /// Creates a new GPU virtual address space.
     ///
     /// The VM is initialized with a page table configured according to the GPU's
     /// address translation capabilities and registered with the GPUVM framework.
-    pub(crate) fn new(
+    pub(crate) fn new<'b>(
         dev: &'res Device<Bound>,
-        ddev: &TyrDrmDevice,
-        mmu: ArcBorrow<'_, Mmu<'res>>,
-        gpu_info: &GpuInfo,
-    ) -> Result<Arc<Vm<'res>>> {
-        let mmu_features = MMU_FEATURES::from_raw(gpu_info.mmu_features);
-        let va_bits = mmu_features.va_bits().get();
-        let pa_bits = mmu_features.pa_bits().get();
-
-        let range = 0..(1u64 << va_bits);
-        let reserve_range = 0..0u64;
-
-        // dummy_obj is used to initialize the GPUVM tree.
-        let dummy_obj = gem::new_dummy_object(ddev).inspect_err(|e| {
-            dev_err!(dev, "Failed to create dummy GEM object: {:?}", e);
-        })?;
+        ddev: &'b TyrDrmDevice,
+        mmu: &'a Mmu<'res>,
+        gpu_info: &'b GpuInfo,
+    ) -> impl PinInit<Self, Error> + 'b
+    where
+        'a: 'b,
+    {
+        pin_init::pin_init_scope(move || {
+            let mmu_features = MMU_FEATURES::from_raw(gpu_info.mmu_features);
+            let va_bits = mmu_features.va_bits().get();
+            let pa_bits = mmu_features.pa_bits().get();
+
+            let range = 0..(1u64 << va_bits);
+            let reserve_range = 0..0u64;
+
+            // dummy_obj is used to initialize the GPUVM tree.
+            let dummy_obj = gem::new_dummy_object(ddev).inspect_err(|e| {
+                dev_err!(dev, "Failed to create dummy GEM object: {:?}", e);
+            })?;
 
-        let gpuvm_unique = GpuVm::new::<Error, _>(
-            c"Tyr::GpuVm",
-            ddev,
-            &*dummy_obj,
-            range.clone(),
-            reserve_range,
-            GpuVmData::<'res> {
-                _phantom: PhantomData::<&()>,
-            },
-        )
-        .inspect_err(|e| {
-            dev_err!(dev, "Failed to create GpuVm: {:?}", e);
-        })?;
-        let gpuvm = ARef::from(&*gpuvm_unique);
+            let gpuvm_unique = GpuVm::new::<Error, _>(
+                c"Tyr::GpuVm",
+                ddev,
+                &*dummy_obj,
+                range.clone(),
+                reserve_range,
+                GpuVmData::<'res> {
+                    _phantom: PhantomData::<&()>,
+                },
+            )
+            .inspect_err(|e| {
+                dev_err!(dev, "Failed to create GpuVm: {:?}", e);
+            })?;
+            let gpuvm = ARef::from(&*gpuvm_unique);
 
-        let as_data = Arc::pin_init(VmAsData::new(&mmu, dev, va_bits, pa_bits), GFP_KERNEL)?;
+            let as_data = Arc::pin_init(VmAsData::new(mmu, dev, va_bits, pa_bits), GFP_KERNEL)?;
 
-        let vm = Arc::pin_init(
-            pin_init!(Self{
+            Ok(try_pin_init!(Self {
                 as_data,
                 dev,
-                mmu: mmu.into(),
+                mmu,
                 gpuvm,
                 gpuvm_unique <- new_mutex!(gpuvm_unique),
                 va_range: range,
-            }),
-            GFP_KERNEL,
-        )?;
-
-        Ok(vm)
+            }))
+        })
     }
 
     /// Returns the parent device used by this VM for DMA mapping and page-table operations.
@@ -424,11 +423,11 @@ pub(crate) fn kill(&self) {
     ///
     /// This handles both map and unmap operations by coordinating between the
     /// GPUVM framework and the hardware page table.
-    fn exec_op<'a>(
+    fn exec_op<'b>(
         &self,
         gpuvm_unique: &mut UniqueRefGpuVm<GpuVmData<'res>>,
         req: VmOpRequest<'res>,
-        resources: &'a mut VmOpResources<'res>,
+        resources: &'b mut VmOpResources<'res>,
     ) -> Result {
         let pt = &self.as_data.page_table;
 
@@ -437,7 +436,7 @@ fn exec_op<'a>(
                 let mut pt_upd = PtUpdateContext::new(
                     self.dev,
                     pt,
-                    &self.mmu,
+                    self.mmu,
                     &self.as_data,
                     req.region,
                     PtOpType::Map(PtMapArgs {
@@ -459,7 +458,7 @@ fn exec_op<'a>(
                 let mut pt_upd = PtUpdateContext::new(
                     self.dev,
                     pt,
-                    &self.mmu,
+                    self.mmu,
                     &self.as_data,
                     req.region,
                     PtOpType::Unmap,
-- 
2.56.1

