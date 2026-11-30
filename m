Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261D3606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzzhwV60
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC8F610F558;
	Mon, 30 Nov 2026 23:20:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEA2610E295
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 23:20:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 219D961227;
 Mon, 30 Nov 2026 23:20:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5961F000C1;
 Mon, 30 Nov 2026 23:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796080800;
 bh=Wpsz9C3t97DNN+e1sH+CFSIi9m9YZfS1lmT4QNhYSX8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=PzzhwV60oZLTTixShN5jF8FzzyFaSGAQhcyh0BDGEbRYE/w6ARgJJUe7bHNTW/WZJ
 VQq/1Jol+bf4abwyR8PcrrKYcpg9fcPzhKpVmH9WOUqZpXhBkoY9cxT/mXJ+E0PYXk
 JwJzc3EeEfafjXcdAWBwdLmTaUxttS1VIx45kDA0o/NDuyNsDf1icFRhXL4uY9NuUa
 7MPa/e6kVMzrVzwNn6//GVrTUtDJtRjQvhWcyMLFkxVK11SqSrfIRZr+2QzHp4EcSZ
 o2ulTmQj1nqk2YiYJUdi1cZb0L+KAJx4/ZKP7r1wDc3ovpd1ZkXiHlvKSP8yxDrIb6
 jmBN/v/U10yXw==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org, aliceryhl@google.com, daniel.almeida@collabora.com,
 airlied@gmail.com, simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net,
 ojeda@kernel.org, boqun@kernel.org, bjorn3_gh@protonmail.com,
 a.hindborg@kernel.org, tmgross@umich.edu, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] drm/tyr: clarify resource lifetime names
Date: Tue,  1 Dec 2026 00:19:35 +0100
Message-ID: <20261130231950.955224-2-dakr@kernel.org>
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

Use generic names for covariant lifetime parameters and 'res for
invariant device resource lifetimes throughout Tyr's firmware, buffer,
VM and MMU code.

Apply this convention consistently in preparation for introducing
additional borrow lifetimes with self-referential pin-init.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/drm/tyr/fw.rs                | 26 +++----
 drivers/gpu/drm/tyr/gem.rs               |  8 +-
 drivers/gpu/drm/tyr/mmu.rs               | 24 +++---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 44 +++++------
 drivers/gpu/drm/tyr/vm.rs                | 96 ++++++++++++------------
 5 files changed, 99 insertions(+), 99 deletions(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..6521c5c1b63a 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -131,7 +131,7 @@ fn try_from_fw(value: u32) -> Result<Self> {
 }
 
 /// A parsed section of the firmware binary.
-struct Section<'drm> {
+struct Section<'res> {
     // Raw firmware section data for reset purposes
     #[expect(dead_code)]
     data: KVec<u8>,
@@ -139,23 +139,23 @@ struct Section<'drm> {
     // Keep the BO backing this firmware section so that both the
     // GPU mapping and CPU mapping remain valid until the Section is dropped.
     #[expect(dead_code)]
-    mem: gem::KernelBo<'drm>,
+    mem: gem::KernelBo<'res>,
 }
 
 /// Loaded firmware with sections mapped into MCU VM.
-pub(crate) struct Firmware<'drm> {
+pub(crate) struct Firmware<'res> {
     /// Iomem need to access registers.
-    iomem: Arc<IoMem<'drm>>,
+    iomem: Arc<IoMem<'res>>,
 
     /// MCU VM.
-    vm: Arc<Vm<'drm>>,
+    vm: Arc<Vm<'res>>,
 
     /// List of firmware sections.
     #[expect(dead_code)]
-    sections: KVec<Section<'drm>>,
+    sections: KVec<Section<'res>>,
 }
 
-impl<'drm> Drop for Firmware<'drm> {
+impl<'res> Drop for Firmware<'res> {
     fn drop(&mut self) {
         // Stop the MCU before releasing its firmware mappings and memory.
         let _ = self.stop();
@@ -165,8 +165,8 @@ fn drop(&mut self) {
     }
 }
 
-impl<'drm> Firmware<'drm> {
-    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
+impl<'res> Firmware<'res> {
+    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'res>, data: &KVec<u8>) -> Result {
         if data.is_empty() {
             return Ok(());
         }
@@ -213,12 +213,12 @@ fn load(
 
     /// Load firmware and map sections into MCU VM.
     pub(crate) fn new(
-        dev: &'drm Device<Bound>,
-        iomem: Arc<IoMem<'drm>>,
+        dev: &'res Device<Bound>,
+        iomem: Arc<IoMem<'res>>,
         ddev: &TyrDrmDevice,
-        mmu: ArcBorrow<'_, Mmu<'drm>>,
+        mmu: ArcBorrow<'_, Mmu<'res>>,
         gpu_info: &GpuInfo,
-    ) -> Result<Firmware<'drm>> {
+    ) -> Result<Firmware<'res>> {
         let vm = Vm::new(dev, ddev, mmu, gpu_info)?;
         vm.activate()?;
 
diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index 3bf3787f5c3f..c9f9e5592e41 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -82,16 +82,16 @@ pub(crate) enum KernelBoVaAlloc {
 /// a GEM object with automatic GPU virtual address (VA) space mapping and cleanup.
 ///
 /// When dropped, the buffer is automatically unmapped from the GPU VA space.
-pub(crate) struct KernelBo<'drm> {
+pub(crate) struct KernelBo<'res> {
     /// The underlying GEM buffer object.
     bo: ARef<Bo>,
     /// The GPU VM this buffer is mapped into.
-    vm: Arc<Vm<'drm>>,
+    vm: Arc<Vm<'res>>,
     /// The GPU VA range occupied by this buffer.
     va_range: Range<u64>,
 }
 
-impl<'drm> KernelBo<'drm> {
+impl<'res> KernelBo<'res> {
     /// Creates a new kernel-owned buffer object and maps it into GPU VA space.
     ///
     /// This function allocates a new shmem-backed GEM object and immediately maps
@@ -99,7 +99,7 @@ impl<'drm> KernelBo<'drm> {
     /// cleaned up when the [`KernelBo`] is dropped.
     pub(crate) fn new(
         ddev: &TyrDrmDevice,
-        vm: Arc<Vm<'drm>>,
+        vm: Arc<Vm<'res>>,
         size: u64,
         va_alloc: KernelBoVaAlloc,
         flags: VmMapFlags,
diff --git a/drivers/gpu/drm/tyr/mmu.rs b/drivers/gpu/drm/tyr/mmu.rs
index 5e88c9e6a4cd..e708a181aedb 100644
--- a/drivers/gpu/drm/tyr/mmu.rs
+++ b/drivers/gpu/drm/tyr/mmu.rs
@@ -43,23 +43,23 @@
 
 pub(crate) mod address_space;
 
-pub(crate) type AsSlotManager<'drm> = SlotManager<AddressSpaceManager<'drm>, MAX_AS>;
+pub(crate) type AsSlotManager<'res> = SlotManager<AddressSpaceManager<'res>, MAX_AS>;
 
 /// Locked wrapper for carrying out virtual memory (VM) operations on the MMU.
 #[pin_data]
-pub(crate) struct Mmu<'drm> {
+pub(crate) struct Mmu<'res> {
     /// Slot Manager instance used to allocate hardware slots and write to MMU registers.
     #[pin]
-    pub(crate) as_manager: Mutex<AsSlotManager<'drm>>,
+    pub(crate) as_manager: Mutex<AsSlotManager<'res>>,
 }
 
-impl<'drm> Mmu<'drm> {
+impl<'res> Mmu<'res> {
     /// Create an MMU component for this device.
     pub(crate) fn new(
-        dev: &'drm Device<Bound>,
-        iomem: ArcBorrow<'_, IoMem<'drm>>,
+        dev: &'res Device<Bound>,
+        iomem: ArcBorrow<'_, IoMem<'res>>,
         gpu_info: &GpuInfo,
-    ) -> Result<Arc<Mmu<'drm>>> {
+    ) -> Result<Arc<Mmu<'res>>> {
         let present = AS_PRESENT::from_raw(gpu_info.as_present).present().get();
         let slot_count = present.count_ones().try_into()?;
 
@@ -81,17 +81,17 @@ pub(crate) fn new(
 
     /// Assign a VM to an AS slot, provide a translation table,
     /// and update the MMU to make the VM resident.
-    pub(crate) fn activate_vm(&self, vm_as_data: ArcBorrow<'_, VmAsData<'drm>>) -> Result {
+    pub(crate) fn activate_vm(&self, vm_as_data: ArcBorrow<'_, VmAsData<'res>>) -> Result {
         self.as_manager.lock().activate_vm(vm_as_data)
     }
 
     /// Evict a VM from its AS slot and flush the MMU.
-    pub(crate) fn deactivate_vm(&self, vm_as_data: &VmAsData<'drm>) -> Result {
+    pub(crate) fn deactivate_vm(&self, vm_as_data: &VmAsData<'res>) -> Result {
         self.as_manager.lock().deactivate_vm(vm_as_data)
     }
 
     /// Flush MMU translation caches after a VM update.
-    pub(crate) fn flush_vm(&self, vm_as_data: &VmAsData<'drm>) -> Result {
+    pub(crate) fn flush_vm(&self, vm_as_data: &VmAsData<'res>) -> Result {
         self.as_manager.lock().flush_vm(vm_as_data)
     }
 
@@ -103,7 +103,7 @@ pub(crate) fn flush_vm(&self, vm_as_data: &VmAsData<'drm>) -> Result {
     /// If the VM is not resident, this is a NOP.
     pub(crate) fn start_vm_update(
         &self,
-        vm_as_data: &VmAsData<'drm>,
+        vm_as_data: &VmAsData<'res>,
         region: &Range<u64>,
     ) -> Result {
         self.as_manager.lock().start_vm_update(vm_as_data, region)
@@ -114,7 +114,7 @@ pub(crate) fn start_vm_update(
     /// If the VM is resident, this will let GPU accesses on the updated
     /// range go through, in case any of them were blocked.
     /// If the VM is not resident, this is a NOP.
-    pub(crate) fn end_vm_update(&self, vm_as_data: &VmAsData<'drm>) -> Result {
+    pub(crate) fn end_vm_update(&self, vm_as_data: &VmAsData<'res>) -> Result {
         self.as_manager.lock().end_vm_update(vm_as_data)
     }
 }
diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..49899d395249 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -72,27 +72,27 @@ struct AddressSpaceConfig {
 
 /// Virtual memory (VM) address space data for use in MMU operations.
 #[pin_data]
-pub(crate) struct VmAsData<'drm> {
+pub(crate) struct VmAsData<'res> {
     /// This address-space seat tracks this VM's binding to a hardware address space slot.
     /// It can only be accessed when holding the `Mmu::as_manager` lock.
-    as_seat: LockedSeat<AddressSpaceManager<'drm>, MAX_AS>,
+    as_seat: LockedSeat<AddressSpaceManager<'res>, MAX_AS>,
 
     /// Virtual address bits for this address space.
     va_bits: u8,
 
     /// The page table which maps GPU virtual addresses to physical addresses for this VM.
     #[pin]
-    pub(crate) page_table: IoPageTable<'drm, ARM64LPAES1>,
+    pub(crate) page_table: IoPageTable<'res, ARM64LPAES1>,
 }
 
-impl<'drm> VmAsData<'drm> {
+impl<'res> VmAsData<'res> {
     /// Creates VM address space data by initializing all of its fields.
     pub(crate) fn new<'a>(
-        mmu: &'a Mmu<'drm>,
-        dev: &'drm Device<Bound>,
+        mmu: &'a Mmu<'res>,
+        dev: &'res Device<Bound>,
         va_bits: u32,
         pa_bits: u32,
-    ) -> impl pin_init::PinInit<VmAsData<'drm>, Error> + 'a {
+    ) -> impl pin_init::PinInit<VmAsData<'res>, Error> + 'a {
         let pt_config = Config {
             quirks: 0,
             pgsize_bitmap: SZ_4K | SZ_2M,
@@ -147,27 +147,27 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
-pub(crate) struct AddressSpaceManager<'drm> {
+pub(crate) struct AddressSpaceManager<'a> {
     /// Parent device used for logging.
-    dev: &'drm Device<Bound>,
+    dev: &'a Device<Bound>,
 
     /// Memory-mapped I/O region for GPU register access.
-    iomem: Arc<IoMem<'drm>>,
+    iomem: Arc<IoMem<'a>>,
 
     /// Bitmask of present address space slots from GPU_AS_PRESENT register.
     as_present: u32,
 }
 
-impl<'drm> AddressSpaceManager<'drm> {
+impl<'a> AddressSpaceManager<'a> {
     /// Creates a new address space manager.
     ///
     /// Initializes the manager with references to the platform device and
     /// I/O memory region, along with the bitmask of available AS slots.
     pub(super) fn new(
-        dev: &'drm Device<Bound>,
-        iomem: Arc<IoMem<'drm>>,
+        dev: &'a Device<Bound>,
+        iomem: Arc<IoMem<'a>>,
         as_present: u32,
-    ) -> Result<AddressSpaceManager<'drm>> {
+    ) -> Result<AddressSpaceManager<'a>> {
         if as_present.trailing_ones() != as_present.count_ones() {
             dev_err!(
                 dev,
@@ -436,9 +436,9 @@ fn as_flush(&mut self, as_nr: usize) -> Result {
     }
 }
 
-impl<'drm> SlotOperations<MAX_AS> for AddressSpaceManager<'drm> {
+impl<'a> SlotOperations<MAX_AS> for AddressSpaceManager<'a> {
     /// VM address space data associated with a hardware slot.
-    type SlotData = Arc<VmAsData<'drm>>;
+    type SlotData = Arc<VmAsData<'a>>;
 
     fn seat(slot_data: &Self::SlotData) -> &LockedSeat<Self, MAX_AS> {
         &slot_data.as_seat
@@ -458,11 +458,11 @@ fn evict(&mut self, slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
     }
 }
 
-impl<'drm> AsSlotManager<'drm> {
+impl<'res> AsSlotManager<'res> {
     /// Locks a region for translation table updates if the VM has an active slot.
     pub(super) fn start_vm_update(
         &mut self,
-        vm_as_data: &VmAsData<'drm>,
+        vm_as_data: &VmAsData<'res>,
         region: &Range<u64>,
     ) -> Result {
         let seat = vm_as_data.as_seat.access(self);
@@ -476,7 +476,7 @@ pub(super) fn start_vm_update(
     }
 
     /// Completes translation table updates and unlocks the region.
-    pub(super) fn end_vm_update(&mut self, vm_as_data: &VmAsData<'drm>) -> Result {
+    pub(super) fn end_vm_update(&mut self, vm_as_data: &VmAsData<'res>) -> Result {
         let seat = vm_as_data.as_seat.access(self);
         match seat.slot() {
             Some(slot) => {
@@ -488,7 +488,7 @@ pub(super) fn end_vm_update(&mut self, vm_as_data: &VmAsData<'drm>) -> Result {
     }
 
     /// Flushes the translation table cache if the VM has an active slot.
-    pub(super) fn flush_vm(&mut self, vm_as_data: &VmAsData<'drm>) -> Result {
+    pub(super) fn flush_vm(&mut self, vm_as_data: &VmAsData<'res>) -> Result {
         let seat = vm_as_data.as_seat.access(self);
         match seat.slot() {
             Some(slot) => {
@@ -500,12 +500,12 @@ pub(super) fn flush_vm(&mut self, vm_as_data: &VmAsData<'drm>) -> Result {
     }
 
     /// Activates a VM by assigning it to a hardware slot.
-    pub(super) fn activate_vm(&mut self, vm_as_data: ArcBorrow<'_, VmAsData<'drm>>) -> Result {
+    pub(super) fn activate_vm(&mut self, vm_as_data: ArcBorrow<'_, VmAsData<'res>>) -> Result {
         self.activate(vm_as_data.into())
     }
 
     /// Deactivates a VM by evicting it from its hardware slot.
-    pub(super) fn deactivate_vm(&mut self, vm_as_data: &VmAsData<'drm>) -> Result {
+    pub(super) fn deactivate_vm(&mut self, vm_as_data: &VmAsData<'res>) -> Result {
         self.evict(&vm_as_data.as_seat)
     }
 }
diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 1dd11b2b1253..e15f314b9c2e 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -155,19 +155,19 @@ fn try_from(value: u32) -> Result<Self, Self::Error> {
 }
 
 /// Arguments for a virtual memory map operation.
-struct VmMapArgs<'drm> {
+struct VmMapArgs<'res> {
     /// Access permissions and caching behavior for the mapping.
     flags: VmMapFlags,
     /// GEM buffer object registered with the GPUVM framework.
-    vm_bo: ARef<GpuVmBo<GpuVmData<'drm>>>,
+    vm_bo: ARef<GpuVmBo<GpuVmData<'res>>>,
     /// Offset in bytes from the start of the buffer object.
     bo_offset: u64,
 }
 
 /// Type of virtual memory operation.
-enum VmOpType<'drm> {
+enum VmOpType<'res> {
     /// Map a GEM buffer object into the virtual address space.
-    Map(VmMapArgs<'drm>),
+    Map(VmMapArgs<'res>),
     /// Unmap a region from the virtual address space.
     Unmap,
 }
@@ -177,20 +177,20 @@ enum VmOpType<'drm> {
 /// VM operations may require allocating new GPUVA objects to track mappings.
 /// To avoid allocation failures during the operation, preallocate the
 /// maximum number of GPUVAs that might be needed.
-struct VmOpResources<'drm> {
+struct VmOpResources<'res> {
     /// Preallocated GPUVA objects for remap operations.
     ///
     /// Partial unmap requests or map requests overlapping existing mappings
     /// will trigger a remap call, which needs to register up to three VA
     /// objects (one for the new mapping, and two for the previous and next
     /// mappings).
-    preallocated_gpuvas: [Option<GpuVaAlloc<GpuVmData<'drm>>>; 3],
+    preallocated_gpuvas: [Option<GpuVaAlloc<GpuVmData<'res>>>; 3],
 }
 
 /// Request to execute a virtual memory operation.
-struct VmOpRequest<'drm> {
+struct VmOpRequest<'res> {
     /// Request type.
-    op_type: VmOpType<'drm>,
+    op_type: VmOpType<'res>,
 
     /// Region of the virtual address space covered by this request.
     region: Range<u64>,
@@ -218,18 +218,18 @@ enum PtOpType {
 /// automatically flushes changes when dropped. It ensures that the
 /// Memory Management Unit (MMU) state is properly managed and Translation
 /// Lookaside Buffer (TLB) entries are flushed.
-pub(crate) struct PtUpdateContext<'ctx, 'drm> {
+pub(crate) struct PtUpdateContext<'a, 'res> {
     /// Device used for DMA-mapping GEM shmem SG tables.
-    dev: &'ctx Device<Bound>,
+    dev: &'a Device<Bound>,
 
     /// Page table.
-    pt: &'ctx IoPageTable<'drm, ARM64LPAES1>,
+    pt: &'a IoPageTable<'res, ARM64LPAES1>,
 
     /// MMU manager.
-    mmu: &'ctx Mmu<'drm>,
+    mmu: &'a Mmu<'res>,
 
     /// Reference to the address space data to pass to the MMU functions.
-    as_data: &'ctx VmAsData<'drm>,
+    as_data: &'a VmAsData<'res>,
 
     /// Region of the virtual address space covered by this request.
     region: Range<u64>,
@@ -238,24 +238,24 @@ pub(crate) struct PtUpdateContext<'ctx, 'drm> {
     op_type: PtOpType,
 
     /// Preallocated resources that can be used when executing the request.
-    resources: &'ctx mut VmOpResources<'drm>,
+    resources: &'a mut VmOpResources<'res>,
 }
 
-impl<'ctx, 'drm> PtUpdateContext<'ctx, 'drm> {
+impl<'a, 'res> PtUpdateContext<'a, 'res> {
     /// Creates a new page table update context.
     ///
     /// This prepares the MMU for a page table update.
     /// The context will automatically flush the TLB and
     /// complete the update when dropped.
     fn new(
-        dev: &'ctx Device<Bound>,
-        pt: &'ctx IoPageTable<'drm, ARM64LPAES1>,
-        mmu: &'ctx Mmu<'drm>,
-        as_data: &'ctx VmAsData<'drm>,
+        dev: &'a Device<Bound>,
+        pt: &'a IoPageTable<'res, ARM64LPAES1>,
+        mmu: &'a Mmu<'res>,
+        as_data: &'a VmAsData<'res>,
         region: Range<u64>,
         op_type: PtOpType,
-        resources: &'ctx mut VmOpResources<'drm>,
-    ) -> Result<PtUpdateContext<'ctx, 'drm>> {
+        resources: &'a mut VmOpResources<'res>,
+    ) -> Result<PtUpdateContext<'a, 'res>> {
         mmu.start_vm_update(as_data, &region)?;
 
         Ok(Self {
@@ -270,7 +270,7 @@ fn new(
     }
 
     /// Finds one of our pre-allocated VAs.
-    fn preallocated_gpuva(&mut self) -> Result<GpuVaAlloc<GpuVmData<'drm>>> {
+    fn preallocated_gpuva(&mut self) -> Result<GpuVaAlloc<GpuVmData<'res>>> {
         self.resources
             .preallocated_gpuvas
             .iter_mut()
@@ -280,7 +280,7 @@ fn preallocated_gpuva(&mut self) -> Result<GpuVaAlloc<GpuVmData<'drm>>> {
 
     /// Returns an unused GPUVA object to the preallocated pool.
     /// If the pool is already full, the unused allocation is simply dropped.
-    fn return_preallocated_gpuva(&mut self, gpuva: GpuVaAlloc<GpuVmData<'drm>>) {
+    fn return_preallocated_gpuva(&mut self, gpuva: GpuVaAlloc<GpuVmData<'res>>) {
         if let Some(slot) = self
             .resources
             .preallocated_gpuvas
@@ -308,42 +308,42 @@ fn drop(&mut self) {
 ///
 /// Implements [`DriverGpuVm`] to provide VM operation callbacks (map, unmap, remap)
 /// and associated types for buffer objects, virtual addresses, and contexts.
-pub(crate) struct GpuVmData<'drm> {
-    _phantom: PhantomData<&'drm ()>,
+pub(crate) struct GpuVmData<'a> {
+    _phantom: PhantomData<&'a ()>,
 }
 
 /// GPU virtual address space.
 ///
 /// Each VM can be mapped into a hardware address space slot.
 #[pin_data]
-pub(crate) struct Vm<'drm> {
+pub(crate) struct Vm<'res> {
     /// Data referenced by an AS when the VM is active
-    as_data: Arc<VmAsData<'drm>>,
+    as_data: Arc<VmAsData<'res>>,
     /// MMU manager.
-    mmu: Arc<Mmu<'drm>>,
+    mmu: Arc<Mmu<'res>>,
     /// Parent device used for DMA mapping and page-table operations.
-    dev: &'drm Device<Bound>,
+    dev: &'res Device<Bound>,
     /// DRM GPUVM core for managing virtual address space.
     #[pin]
-    gpuvm_unique: Mutex<UniqueRefGpuVm<GpuVmData<'drm>>>,
+    gpuvm_unique: Mutex<UniqueRefGpuVm<GpuVmData<'res>>>,
     /// Non-core part of the GPUVM. Can be used for stuff that doesn't modify the
     /// internal mapping tree, like GpuVm::obtain()
-    gpuvm: ARef<GpuVm<GpuVmData<'drm>>>,
+    gpuvm: ARef<GpuVm<GpuVmData<'res>>>,
     /// VA range for this VM.
     va_range: Range<u64>,
 }
 
-impl<'drm> Vm<'drm> {
+impl<'res> Vm<'res> {
     /// Creates a new GPU virtual address space.
     ///
     /// The VM is initialized with a page table configured according to the GPU's
     /// address translation capabilities and registered with the GPUVM framework.
     pub(crate) fn new(
-        dev: &'drm Device<Bound>,
+        dev: &'res Device<Bound>,
         ddev: &TyrDrmDevice,
-        mmu: ArcBorrow<'_, Mmu<'drm>>,
+        mmu: ArcBorrow<'_, Mmu<'res>>,
         gpu_info: &GpuInfo,
-    ) -> Result<Arc<Vm<'drm>>> {
+    ) -> Result<Arc<Vm<'res>>> {
         let mmu_features = MMU_FEATURES::from_raw(gpu_info.mmu_features);
         let va_bits = mmu_features.va_bits().get();
         let pa_bits = mmu_features.pa_bits().get();
@@ -362,7 +362,7 @@ pub(crate) fn new(
             &*dummy_obj,
             range.clone(),
             reserve_range,
-            GpuVmData::<'drm> {
+            GpuVmData::<'res> {
                 _phantom: PhantomData::<&()>,
             },
         )
@@ -389,7 +389,7 @@ pub(crate) fn new(
     }
 
     /// Returns the parent device used by this VM for DMA mapping and page-table operations.
-    pub(crate) fn dev(&self) -> &'drm Device<Bound> {
+    pub(crate) fn dev(&self) -> &'res Device<Bound> {
         self.dev
     }
 
@@ -426,9 +426,9 @@ pub(crate) fn kill(&self) {
     /// GPUVM framework and the hardware page table.
     fn exec_op<'a>(
         &self,
-        gpuvm_unique: &mut UniqueRefGpuVm<GpuVmData<'drm>>,
-        req: VmOpRequest<'drm>,
-        resources: &'a mut VmOpResources<'drm>,
+        gpuvm_unique: &mut UniqueRefGpuVm<GpuVmData<'res>>,
+        req: VmOpRequest<'res>,
+        resources: &'a mut VmOpResources<'res>,
     ) -> Result {
         let pt = &self.as_data.page_table;
 
@@ -524,9 +524,9 @@ pub(crate) fn map_bo_range(
         };
         let mut resources = VmOpResources {
             preallocated_gpuvas: [
-                Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
+                Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
             ],
         };
         let result = {
@@ -577,9 +577,9 @@ pub(crate) fn unmap_range(&self, va: u64, size: u64) -> Result {
                 [None, None, None]
             } else {
                 [
-                    Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                    Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
-                    Some(GpuVaAlloc::<GpuVmData<'drm>>::new(GFP_KERNEL)?),
+                    Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                    Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
+                    Some(GpuVaAlloc::<GpuVmData<'res>>::new(GFP_KERNEL)?),
                 ]
             },
         };
@@ -595,13 +595,13 @@ pub(crate) fn unmap_range(&self, va: u64, size: u64) -> Result {
     }
 }
 
-impl<'drm> DriverGpuVm for GpuVmData<'drm> {
+impl<'a> DriverGpuVm for GpuVmData<'a> {
     type Driver = TyrDrmDriver;
     type Object = Bo;
     type VmBoData = ();
     type VaData = ();
     type SmContext<'ctx>
-        = PtUpdateContext<'ctx, 'drm>
+        = PtUpdateContext<'ctx, 'a>
     where
         Self: 'ctx;
 
-- 
2.56.1

