Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DEF606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 06:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=RAsk6wB+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EB7910E3E8;
	Sun, 13 Dec 2026 06:54:54 +0000 (UTC)
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch
 [109.224.244.106])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB54010E446
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 06:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
 s=protonmail2; t=1797144883; x=1797404083;
 bh=tYkIJwFatJz25OWQ85U9JzZjnBDgbGS0VS5cG203f/w=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=RAsk6wB+gpFvax0LVY2yQuCgRny28eNq/pPV8PDnpg+lMKMf2EcxBQPPtlOP1o05f
 qJlCkI3PzX+KWAD93w5X0q1NcMdC0Z02iB5eM4p+Ev00aObKIiCdDuyLaOAEnqRDPb
 HBKUj1ABOrLbCJ0d+TmpWh8rFEIYNDgfYIL0ZSck7UnM9fg1GmRObp6nXByV3BXeFc
 D2LN9r/BR5Vn97d6D5bKT8/cR72sSkPofWB+Z/bWKk1/7afod4xTM3mSofTGsLoT5x
 6Cs8prImHz/In4owB78gv77YnaCZxD6RjTwBrUzl7oBh6NJ/deWs7LdpvlaPn8VYvh
 Ey8fJezpnkKOQ==
X-Pm-Submission-Id: 4jnDZP62sLz2SchD
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Cc: dakr@kernel.org, aliceryhl@google.com, daniel.almeida@collabora.com,
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, boqun@kernel.org,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, tmgross@umich.edu, boris.brezillon@collabora.com,
 Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>
Subject: [PATCH v11 2/2] drm/tyr: put iomem behind the hardware gate
Date: Sun, 13 Dec 2026 09:54:02 +0300
Message-ID: <20260813-tyr-reset-impl-v11-2-5531806bcb64@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20260813-tyr-reset-impl-v11-0-5531806bcb64@onurozkan.dev>
References: <20260813-tyr-reset-impl-v11-0-5531806bcb64@onurozkan.dev>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the iomem mapping into HwGate. Firmware, MMU and the reset worker
borrow the gate from the pinned DRM registration data. Callers obtain
HwAccessGuard before accessing iomem so the reset worker waits for
ongoing accesses.

Acquire the gate once per address-space operation and pass the guarded
iomem reference to its helpers. This prevents nested gate acquisition
from deadlocking with reset and keeps each operation protected throughout.

Suggested-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Signed-off-by: Onur Özkan <work@onurozkan.dev>

---
 drivers/gpu/drm/tyr/driver.rs            | 31 ++++++-----
 drivers/gpu/drm/tyr/fw.rs                | 20 +++----
 drivers/gpu/drm/tyr/mmu.rs               |  6 +--
 drivers/gpu/drm/tyr/mmu/address_space.rs | 93 +++++++++++++++++++-------------
 drivers/gpu/drm/tyr/reset.rs             | 22 ++++----
 drivers/gpu/drm/tyr/reset/hw_gate.rs     | 44 +++++++++++----
 6 files changed, 131 insertions(+), 85 deletions(-)

diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
index 0f24c303ce23..6343c62ad8d1 100644
--- a/drivers/gpu/drm/tyr/driver.rs
+++ b/drivers/gpu/drm/tyr/driver.rs
@@ -68,8 +68,8 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
     // before clocks/regulators are dropped. So keep this field before them to
     // ensure the correct drop order.
     #[pin]
-    #[uses('iomem: invariant)]
-    pub(crate) reset: reset::ResetHandle<'iomem>,
+    #[uses('hw: invariant)]
+    pub(crate) reset: reset::ResetHandle<'hw>,
 
     /// Firmware sections.
     #[pin]
@@ -78,8 +78,8 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
 
     /// MMU shared by the firmware and its buffer objects.
     #[pin]
-    #[uses('iomem: invariant)]
-    mmu: Mmu<'iomem>,
+    #[uses('hw: invariant)]
+    mmu: Mmu<'hw>,
 
     #[pin]
     clks: Mutex<Clocks>,
@@ -87,8 +87,9 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
     #[pin]
     regulators: Mutex<Regulators>,
 
-    /// GPU MMIO register mapping.
-    pub(crate) iomem: IoMem<'drm>,
+    /// Shared gate that coordinates hardware access with GPU reset.
+    #[pin]
+    hw: reset::HwGate<'drm>,
 
     /// GPU information read from hardware during probe.
     pub(crate) gpu_info: GpuInfo,
@@ -124,8 +125,8 @@ fn probe<'bound>(
 
             let iomem = request.iomap_sized::<SZ_2M>()?;
 
+            // Probe has exclusive access to the hardware before registration.
             reset::run_reset(pdev.as_ref(), &iomem)?;
-
             let gpu_info = GpuInfo::new(&iomem);
             gpu_info.log(pdev.as_ref());
 
@@ -147,15 +148,21 @@ fn probe<'bound>(
                     pdev.as_ref(),
                     unreg_dev,
                     try_pin_init!(TyrDrmRegistrationData {
-                        iomem,
+                        hw <- reset::HwGate::new(iomem),
                         gpu_info,
-                        mmu <- Mmu::new(pdev.as_ref(), iomem, gpu_info),
-                        fw <- Firmware::new(pdev.as_ref(), iomem, &ddev, mmu.get_ref(), gpu_info),
+                        mmu <- Mmu::new(pdev.as_ref(), hw.get_ref(), gpu_info),
+                        fw <- Firmware::new(
+                            pdev.as_ref(),
+                            hw.get_ref(),
+                            &ddev,
+                            mmu.get_ref(),
+                            gpu_info,
+                        ),
                         _: { fw.boot()?; },
                         pdev,
                         // SAFETY: The registration is owned by platform driver data,
-                        // and the reset handle is dropped before `iomem`.
-                        reset <- reset::ResetHandle::new(pdev, iomem),
+                        // and the reset handle is dropped before `hw`.
+                        reset <- reset::ResetHandle::new(pdev, hw.get_ref()),
                         clks <- new_mutex!(Clocks {
                             _core: core_clk,
                             _stacks: stacks_clk,
diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index 19607c50d595..8e22a27af6f2 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -37,10 +37,7 @@
 };
 
 use crate::{
-    driver::{
-        IoMem,
-        TyrDrmDevice, //
-    },
+    driver::TyrDrmDevice,
     fw::parser::{
         FwParser,
         ParsedSection, //
@@ -66,6 +63,7 @@
             JOB_IRQ_RAWSTAT, //
         }, //
     },
+    reset::HwGate,
     vm::Vm, //
 };
 
@@ -150,8 +148,8 @@ pub(crate) struct Firmware<'mmu>
 where
     exists<'res>: 'mmu,
 {
-    /// Iomem need to access registers.
-    iomem: &'mmu IoMem<'mmu>,
+    /// Shared gate that coordinates hardware access with GPU reset.
+    hw: &'mmu HwGate<'mmu>,
 
     /// List of firmware sections.
     #[uses('res: invariant)]
@@ -223,13 +221,13 @@ fn load(
     /// Load firmware and map sections into MCU VM.
     pub(crate) fn new<'a, 'res>(
         dev: &'res Device<Bound>,
-        iomem: &'mmu IoMem<'mmu>,
+        hw: &'mmu HwGate<'mmu>,
         ddev: &'a TyrDrmDevice,
         mmu: &'mmu Mmu<'res>,
         gpu_info: &'a GpuInfo,
     ) -> impl PinInit<Self, Error> + use<'a, 'mmu, 'res> {
         try_pin_init!(Self {
-            iomem,
+            hw,
             vm <- Vm::new(dev, ddev, mmu, gpu_info),
             sections: {
                 let vm = vm.get_ref();
@@ -273,7 +271,8 @@ pub(crate) fn new<'a, 'res>(
     }
 
     pub(crate) fn boot(&self) -> Result {
-        let io = self.iomem;
+        let hw_guard = self.hw.access();
+        let io = hw_guard.iomem();
 
         // Discard any stale global interrupt.
         io.write_reg(JOB_IRQ_CLEAR::zeroed().with_glb(true));
@@ -303,7 +302,8 @@ pub(crate) fn boot(&self) -> Result {
     }
 
     fn stop(&self) -> Result {
-        let io = self.iomem;
+        let hw_guard = self.hw.access();
+        let io = hw_guard.iomem();
         io.write_reg(MCU_CONTROL::zeroed().with_req(McuControlMode::Disable));
 
         if let Err(e) = poll::read_poll_timeout(
diff --git a/drivers/gpu/drm/tyr/mmu.rs b/drivers/gpu/drm/tyr/mmu.rs
index 03c2df8f33e2..d6b0845f47c3 100644
--- a/drivers/gpu/drm/tyr/mmu.rs
+++ b/drivers/gpu/drm/tyr/mmu.rs
@@ -27,7 +27,6 @@
 };
 
 use crate::{
-    driver::IoMem,
     gpu::GpuInfo,
     mmu::address_space::{
         AddressSpaceManager,
@@ -37,6 +36,7 @@
         gpu_control::AS_PRESENT,
         MAX_AS, //
     },
+    reset::HwGate,
     slot::SlotManager, //
 };
 
@@ -56,7 +56,7 @@ impl<'res> Mmu<'res> {
     /// Create an MMU component for this device.
     pub(crate) fn new(
         dev: &'res Device<Bound>,
-        iomem: &'res IoMem<'res>,
+        hw: &'res HwGate<'res>,
         gpu_info: &GpuInfo,
     ) -> impl PinInit<Self, Error> + 'res {
         let present = AS_PRESENT::from_raw(gpu_info.as_present).present().get();
@@ -64,7 +64,7 @@ pub(crate) fn new(
             as_manager <- {
                 let slot_count = present.count_ones().try_into()?;
 
-                let address_space_manager = AddressSpaceManager::new(dev, iomem, present)?;
+                let address_space_manager = AddressSpaceManager::new(dev, hw, present)?;
                 let as_slot_manager =
                     SlotManager::new(address_space_manager, slot_count).inspect_err(|e| {
                         dev_err!(
diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 6b6888049564..2c59860e71c8 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -50,6 +50,7 @@
         split_u64,
         MAX_AS, //
     },
+    reset::HwGate,
     slot::{
         LockedSeat,
         Seat,
@@ -148,12 +149,16 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
+///
+/// Each hardware operation acquires the hardware-access gate once and passes the
+/// guarded MMIO reference to its helpers. Helpers must not re-enter the gate while
+/// an operation holds an SRCU read-side guard.
 pub(crate) struct AddressSpaceManager<'a> {
     /// Parent device used for logging.
     dev: &'a Device<Bound>,
 
-    /// Memory-mapped I/O region for GPU register access.
-    iomem: &'a IoMem<'a>,
+    /// Shared gate that coordinates hardware access with GPU reset.
+    hw: &'a HwGate<'a>,
 
     /// Bitmask of present address space slots from GPU_AS_PRESENT register.
     as_present: u32,
@@ -162,11 +167,11 @@ pub(crate) struct AddressSpaceManager<'a> {
 impl<'a> AddressSpaceManager<'a> {
     /// Creates a new address space manager.
     ///
-    /// Initializes the manager with references to the platform device and
-    /// I/O memory region, along with the bitmask of available AS slots.
+    /// Initializes the manager with the device, hardware-access gate and bitmask
+    /// of available AS slots.
     pub(super) fn new(
         dev: &'a Device<Bound>,
-        iomem: &'a IoMem<'a>,
+        hw: &'a HwGate<'a>,
         as_present: u32,
     ) -> Result<AddressSpaceManager<'a>> {
         if as_present.trailing_ones() != as_present.count_ones() {
@@ -179,7 +184,7 @@ pub(super) fn new(
         }
         Ok(Self {
             dev,
-            iomem,
+            hw,
             as_present,
         })
     }
@@ -216,8 +221,7 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Waits for an AS slot to become ready (not active).
     ///
     /// Returns an error if polling times out after 10ms or if register access fails.
-    fn as_wait_ready(&self, as_nr: usize) -> Result {
-        let io = self.iomem;
+    fn as_wait_ready(&self, io: &IoMem<'_>, as_nr: usize) -> Result {
         let op = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
             Ok(io.read(status_reg))
@@ -231,9 +235,8 @@ fn as_wait_ready(&self, as_nr: usize) -> Result {
     /// Sends a command to an AS slot.
     ///
     /// Returns an error if waiting for ready times out or if register write fails.
-    fn as_send_cmd(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
-        self.as_wait_ready(as_nr)?;
-        let io = self.iomem;
+    fn as_send_cmd(&mut self, io: &IoMem<'_>, as_nr: usize, cmd: MmuCommand) -> Result {
+        self.as_wait_ready(io, as_nr)?;
         let command_reg = COMMAND::try_at(as_nr).ok_or(EINVAL)?;
         io.write(command_reg, COMMAND::zeroed().with_command(cmd));
         Ok(())
@@ -242,20 +245,23 @@ fn as_send_cmd(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     /// Sends a command to an AS slot and waits for completion.
     ///
     /// Returns an error if sending the command fails or if waiting for completion times out.
-    fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
-        self.as_send_cmd(as_nr, cmd)?;
-        self.as_wait_ready(as_nr)?;
+    fn as_send_cmd_and_wait(&mut self, io: &IoMem<'_>, as_nr: usize, cmd: MmuCommand) -> Result {
+        self.as_send_cmd(io, as_nr, cmd)?;
+        self.as_wait_ready(io, as_nr)?;
         Ok(())
     }
 
     /// Enables an AS slot with the provided configuration.
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
-    fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
+    fn as_enable(
+        &mut self,
+        io: &IoMem<'_>,
+        as_nr: usize,
+        as_config: &AddressSpaceConfig,
+    ) -> Result {
         self.validate_as_slot(as_nr)?;
 
-        let io = self.iomem;
-
         let (transtab_lo, transtab_hi) = split_u64(as_config.transtab);
         io.write(
             TRANSTAB_LO::try_at(as_nr).ok_or(EINVAL)?,
@@ -286,7 +292,7 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
             MEMATTR_HI::from_raw(memattr_hi),
         );
 
-        self.as_send_cmd_and_wait(as_nr, MmuCommand::Update)?;
+        self.as_send_cmd_and_wait(io, as_nr, MmuCommand::Update)?;
 
         Ok(())
     }
@@ -294,13 +300,11 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
     /// Disables an AS slot and clears its configuration.
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
-    fn as_disable(&mut self, as_nr: usize) -> Result {
+    fn as_disable(&mut self, io: &IoMem<'_>, as_nr: usize) -> Result {
         self.validate_as_slot(as_nr)?;
 
         // Flush AS before disabling
-        self.as_send_cmd_and_wait(as_nr, MmuCommand::FlushMem)?;
-
-        let io = self.iomem;
+        self.as_send_cmd_and_wait(io, as_nr, MmuCommand::FlushMem)?;
 
         io.write(
             TRANSTAB_LO::try_at(as_nr).ok_or(EINVAL)?,
@@ -334,7 +338,7 @@ fn as_disable(&mut self, as_nr: usize) -> Result {
             TRANSCFG_HI::from_raw(transcfg_hi),
         );
 
-        self.as_send_cmd_and_wait(as_nr, MmuCommand::Update)?;
+        self.as_send_cmd_and_wait(io, as_nr, MmuCommand::Update)?;
 
         Ok(())
     }
@@ -346,7 +350,7 @@ fn as_disable(&mut self, as_nr: usize) -> Result {
     /// power-of-two region aligned to its size.
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
-    fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
+    fn as_start_update(&mut self, io: &IoMem<'_>, as_nr: usize, region: &Range<u64>) -> Result {
         self.validate_as_slot(as_nr)?;
 
         // Avoid both an empty range and an inverted range.
@@ -396,8 +400,6 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
         // because log2(32 KiB) = 15.
         let lockaddr_size = lock_region_log2 - 1;
 
-        let io = self.iomem;
-
         // The LOCKADDR base field stores address bits 63:12, so remove the low 12 bits
         // before passing this value to the register macro helper.
         // These bits are guaranteed to be zero anyway because of the minimum
@@ -418,24 +420,24 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
             LOCKADDR_HI::from_raw(lockaddr_hi),
         );
 
-        self.as_send_cmd_and_wait(as_nr, MmuCommand::Lock)
+        self.as_send_cmd_and_wait(io, as_nr, MmuCommand::Lock)
     }
 
     /// Completes an atomic translation table update.
     ///
     /// Returns an error if the slot is invalid or if the flush command fails.
-    fn as_end_update(&mut self, as_nr: usize) -> Result {
+    fn as_end_update(&mut self, io: &IoMem<'_>, as_nr: usize) -> Result {
         self.validate_as_slot(as_nr)?;
-        self.as_send_cmd_and_wait(as_nr, MmuCommand::FlushPt)?;
+        self.as_send_cmd_and_wait(io, as_nr, MmuCommand::FlushPt)?;
         Ok(())
     }
 
     /// Flushes the translation table cache for an AS slot.
     ///
     /// Returns an error if the slot is invalid or if the flush command fails.
-    fn as_flush(&mut self, as_nr: usize) -> Result {
+    fn as_flush(&mut self, io: &IoMem<'_>, as_nr: usize) -> Result {
         self.validate_as_slot(as_nr)?;
-        self.as_send_cmd_and_wait(as_nr, MmuCommand::FlushPt)
+        self.as_send_cmd_and_wait(io, as_nr, MmuCommand::FlushPt)
     }
 }
 
@@ -450,13 +452,16 @@ fn seat(slot_data: &Self::SlotData) -> &LockedSeat<Self, MAX_AS> {
     /// Activates a VM in a hardware slot.
     fn activate(&mut self, slot_idx: usize, slot_data: &Self::SlotData) -> Result {
         let as_config = slot_data.as_config()?;
-        self.as_enable(slot_idx, &as_config)
+        let hw_guard = self.hw.access();
+        self.as_enable(hw_guard.iomem(), slot_idx, &as_config)
     }
 
     /// Evicts a VM from a hardware slot.
     fn evict(&mut self, slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
-        self.as_flush(slot_idx)?;
-        self.as_disable(slot_idx)?;
+        let hw_guard = self.hw.access();
+        let io = hw_guard.iomem();
+        self.as_flush(io, slot_idx)?;
+        self.as_disable(io, slot_idx)?;
         Ok(())
     }
 }
@@ -470,7 +475,10 @@ pub(super) fn start_vm_update(
     ) -> Result {
         let seat = vm_as_data.as_seat.access(self);
         match seat.slot() {
-            Some(slot) => self.as_start_update(slot, region),
+            Some(slot) => {
+                let hw_guard = self.hw.access();
+                self.as_start_update(hw_guard.iomem(), slot, region)
+            }
             _ => Ok(()),
         }
     }
@@ -496,7 +504,10 @@ pub(super) fn extend_vm_update(
 
         let seat = vm_as_data.as_seat.access(self);
         match seat.slot() {
-            Some(slot) => self.as_start_update(slot, region),
+            Some(slot) => {
+                let hw_guard = self.hw.access();
+                self.as_start_update(hw_guard.iomem(), slot, region)
+            }
             _ => Ok(()),
         }
     }
@@ -505,7 +516,10 @@ pub(super) fn extend_vm_update(
     pub(super) fn end_vm_update(&mut self, vm_as_data: &VmAsData<'res>) -> Result {
         let seat = vm_as_data.as_seat.access(self);
         match seat.slot() {
-            Some(slot) => self.as_end_update(slot),
+            Some(slot) => {
+                let hw_guard = self.hw.access();
+                self.as_end_update(hw_guard.iomem(), slot)
+            }
             _ => Ok(()),
         }
     }
@@ -514,7 +528,10 @@ pub(super) fn end_vm_update(&mut self, vm_as_data: &VmAsData<'res>) -> Result {
     pub(super) fn flush_vm(&mut self, vm_as_data: &VmAsData<'res>) -> Result {
         let seat = vm_as_data.as_seat.access(self);
         match seat.slot() {
-            Some(slot) => self.as_flush(slot),
+            Some(slot) => {
+                let hw_guard = self.hw.access();
+                self.as_flush(hw_guard.iomem(), slot)
+            }
             _ => Ok(()),
         }
     }
diff --git a/drivers/gpu/drm/tyr/reset.rs b/drivers/gpu/drm/tyr/reset.rs
index 48d148f77a4a..1a10e196fdde 100644
--- a/drivers/gpu/drm/tyr/reset.rs
+++ b/drivers/gpu/drm/tyr/reset.rs
@@ -21,7 +21,7 @@
 
 mod hw_gate;
 
-use hw_gate::HwGate;
+pub(crate) use hw_gate::HwGate;
 
 use kernel::{
     device::{
@@ -77,18 +77,15 @@ unsafe impl AtomicType for ResetState {
     type Repr = i32;
 }
 
-/// Internal reset orchestrator that owns the state, [`HwGate`], and work item.
+/// Internal reset orchestrator that borrows the [`HwGate`].
 #[pin_data]
 struct Controller<'ctrl> {
     /// Parent platform device.
     pdev: &'ctrl platform::Device<Bound>,
-    /// Mapped register space needed for reset operations.
-    iomem: &'ctrl IoMem<'ctrl>,
     /// State shared by reset schedulers and the worker.
     state: Atomic<ResetState>,
-    /// Drains reset-sensitive hardware accesses before a reset.
-    #[pin]
-    hw: HwGate,
+    /// Shared gate that coordinates hardware access with GPU reset.
+    hw: &'ctrl HwGate<'ctrl>,
 }
 
 impl<'ctrl> ScopedWorkItem for Controller<'ctrl> {
@@ -101,13 +98,12 @@ impl<'ctrl> Controller<'ctrl> {
     /// Creates a reset controller.
     fn new(
         pdev: &'ctrl platform::Device<Bound>,
-        iomem: &'ctrl IoMem<'ctrl>,
+        hw: &'ctrl HwGate<'ctrl>,
     ) -> impl PinInit<Self, Error> {
         try_pin_init!(Self {
             pdev,
-            iomem,
             state: Atomic::new(ResetState::Idle),
-            hw <- HwGate::new(),
+            hw,
         })
     }
 
@@ -135,7 +131,7 @@ fn reset_work(&self) {
         dev_dbg!(self.pdev, "Starting GPU reset.\n");
 
         let reset_guard = self.hw.close();
-        let reset_result = run_reset(self.pdev.as_ref(), self.iomem);
+        let reset_result = run_reset(self.pdev.as_ref(), reset_guard.iomem());
         let _ = self.try_transition(ResetState::InProgress, ResetState::Idle);
         drop(reset_guard);
 
@@ -171,9 +167,9 @@ impl<'reset> ResetHandle<'reset> {
     /// running [`Drop`], since it owns work that may borrow from `'reset`.
     pub(crate) unsafe fn new(
         pdev: &'reset platform::Device<Bound>,
-        iomem: &'reset IoMem<'reset>,
+        hw: &'reset HwGate<'reset>,
     ) -> impl PinInit<Self, Error> {
-        let controller = Controller::new(pdev, iomem);
+        let controller = Controller::new(pdev, hw);
 
         try_pin_init!(Self {
             wq: Queue::new_ordered().build(c"tyr-reset-wq")?,
diff --git a/drivers/gpu/drm/tyr/reset/hw_gate.rs b/drivers/gpu/drm/tyr/reset/hw_gate.rs
index 54754f9fc05f..201f8c953078 100644
--- a/drivers/gpu/drm/tyr/reset/hw_gate.rs
+++ b/drivers/gpu/drm/tyr/reset/hw_gate.rs
@@ -18,9 +18,13 @@
     },
 };
 
+use crate::driver::IoMem;
+
 /// Synchronizes GPU hardware access with reset.
 #[pin_data]
-pub(super) struct HwGate {
+pub(crate) struct HwGate<'hw> {
+    /// GPU MMIO register mapping.
+    iomem: IoMem<'hw>,
     /// Admits readers and is held exclusively while the reset worker owns the
     /// hardware.
     #[pin]
@@ -30,30 +34,37 @@ pub(super) struct HwGate {
     srcu: Srcu,
 }
 
-impl HwGate {
+impl<'hw> HwGate<'hw> {
     /// Creates an open hardware-access gate.
-    pub(super) fn new() -> impl PinInit<Self, Error> {
+    pub(crate) fn new(iomem: IoMem<'hw>) -> impl PinInit<Self, Error> {
         try_pin_init!(Self {
+            iomem,
             gate_lock <- new_mutex!(()),
             srcu <- kernel::new_srcu!(),
         })
     }
 
     /// Enters a reset-sensitive hardware-access section.
-    #[expect(dead_code)]
-    fn access(&self) -> HwAccessGuard<'_> {
+    ///
+    /// This gate is not reentrant. Acquire it once for the whole hardware operation
+    /// and pass the guard's MMIO reference to helpers. Re-entering while holding a
+    /// guard can deadlock with a reset holding `gate_lock` while draining readers.
+    pub(crate) fn access(&self) -> HwAccessGuard<'_, 'hw> {
         let gate_lock = self.gate_lock.lock();
         let srcu = self.srcu.read_lock();
         drop(gate_lock);
 
-        HwAccessGuard { _srcu: srcu }
+        HwAccessGuard {
+            gate: self,
+            _srcu: srcu,
+        }
     }
 
     /// Stops new readers and drains admitted readers for the reset worker.
     ///
     /// Callers must serialize write-side access. The reset controller's state
     /// machine provides that serialization.
-    pub(super) fn close(&self) -> HwClosedGuard<'_> {
+    pub(super) fn close(&self) -> HwClosedGuard<'_, 'hw> {
         let gate_lock = self.gate_lock.lock();
 
         // Holding `gate_lock` prevents new readers from entering SRCU. Readers
@@ -61,6 +72,7 @@ pub(super) fn close(&self) -> HwClosedGuard<'_> {
         self.srcu.synchronize();
 
         HwClosedGuard {
+            gate: self,
             _gate_lock: gate_lock,
         }
     }
@@ -68,13 +80,27 @@ pub(super) fn close(&self) -> HwClosedGuard<'_> {
 
 /// Shared hardware access that blocks reset until dropped.
 #[must_use = "the gate is released when the guard is dropped"]
-struct HwAccessGuard<'a> {
+pub(crate) struct HwAccessGuard<'a, 'hw> {
+    gate: &'a HwGate<'hw>,
     _srcu: srcu::Guard<'a>,
 }
 
+impl<'a, 'hw> HwAccessGuard<'a, 'hw> {
+    pub(crate) fn iomem(&self) -> &IoMem<'hw> {
+        &self.gate.iomem
+    }
+}
+
 /// Exclusive hardware access for the reset worker that blocks new hardware
 /// accesses until dropped.
 #[must_use = "the gate stays closed until the guard is dropped"]
-pub(super) struct HwClosedGuard<'a> {
+pub(super) struct HwClosedGuard<'a, 'hw> {
+    gate: &'a HwGate<'hw>,
     _gate_lock: MutexGuard<'a, ()>,
 }
+
+impl<'a, 'hw> HwClosedGuard<'a, 'hw> {
+    pub(super) fn iomem(&self) -> &IoMem<'hw> {
+        &self.gate.iomem
+    }
+}
-- 
2.51.2
