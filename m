Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3F7606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Ezt2EQ+M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BA6410F370;
	Mon, 28 Dec 2026 22:44:57 +0000 (UTC)
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54B8E10F2F1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:44:13 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jyrx55DCczKm4c;
 Mon, 28 Dec 2026 23:44:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1798497849;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=p0J6kT5+Q979MeUCL/jz0Z5dJoFjn9wCzYJv7tt0RYk=;
 b=Ezt2EQ+MCde1KqoWj5ZLB2MzA0a6IaNqamXe9VUxP0VpV+7ZY8Gnwb166rowNf+s3YUC65
 acJZ1lwG8STVBc1h5TSZfe/0vDXX6Th/unyZfdO24K9FrMMii9lh/wFae3T17q2KGfEWU/
 iMKj+OUA/sZQ1VVERRc89qQ5r+US520WmzquRxhqxn6zjlXcmllx2BcP3e+4CRs2FcZu16
 EhZTymIVFdoWriu+7mbVDgmP/dg2gg9PaTLcZIGXvZXNoL/f2ofkkitory6WOgjU7kEKCT
 vlHyzpgu5O/v7XH4Inz5YOOl6Dp9GoYU8GQY7lDPM5iQwgryjKsyCoDy1y7vAw==
From: Maurice Hieronymus <mhi@mailbox.org>
Date: Mon, 28 Dec 2026 23:44:00 +0100
Subject: [PATCH v6 2/7] rust: pci: rework device enabling API
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-rust-pci-edu-driver-v6-2-b865661fb8b2@mailbox.org>
References: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
To: Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Lyude Paul <lyude.paul@maintainer.cc>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Lucas Costa <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798497844; l=6884;
 i=mhi@mailbox.org; s=20260525; h=from:subject:message-id;
 bh=PnTr/Y9vLg6pN9lapv9xhU6kyNZ8llBriVrOwwrLDuQ=;
 b=3ert+3mU0u174NWEZguCFpWAdNb5/pJtJ1axT5vubOw2IGm+0HOQNlR86dPMGVErWBQxHm0Fw
 nJ+F7obSZsxCtNAiTIz90htmc7NhR1UTAH3sMV+wHFVwozYtgPhUJLY
X-Developer-Key: i=mhi@mailbox.org; a=ed25519;
 pk=AHlEkGG3hpXZHntlEzF42Ip/LFyXWOgsNUvaHqAnV80=
X-MBO-RS-META: hii48w9sgojkdzkbfygwpwk3ddu4hnp5
X-MBO-RS-ID: 7879ab1c9962d290744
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`enable_device_mem()` wraps the unmanaged `pci_enable_device_mem()` and
has no disable counterpart, so the enable count is leaked on driver
unbind and the device does not come back up on a subsequent probe.

Replace it with `enable_device()`, which wraps `pci_enable_device()`
and returns a `DeviceEnableGuard<'a>`: dropping the guard runs
`pci_disable_device()`. The guard borrows the device's bound scope
(`&'a Device<Bound>`), so it cannot outlive the driver binding, and
since it is the only way to enable the device from safe code, the
enable count always stays balanced.

Obtaining the guard still requires a `&Device<Core>`, i.e. a bus
callback. Unlike `pci_enable_device_mem()`, `pci_enable_device()`
enables I/O and memory resources.

Convert nova-core and the SR-IOV samples, storing the guard as the last
field of the driver data so the device is disabled only after everything
else is torn down.

Link: https://lore.kernel.org/rust-for-linux/DJOEYVBS17MJ.1YD3TNGQBWHNK@kernel.org
Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Maurice Hieronymus <mhi@mailbox.org>
---
 drivers/gpu/nova-core/driver.rs      |  7 +++++--
 rust/kernel/pci.rs                   | 34 +++++++++++++++++++++++++++++++---
 samples/rust/rust_driver_sriov/pf.rs |  7 +++++--
 samples/rust/rust_driver_sriov/vf.rs | 12 ++++++++----
 4 files changed, 49 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
index 89f53944597c..e8c6a6d7be32 100644
--- a/drivers/gpu/nova-core/driver.rs
+++ b/drivers/gpu/nova-core/driver.rs
@@ -40,6 +40,8 @@ pub(crate) struct NovaCore<'bound> {
     pub(crate) gpu: Gpu<'bar>,
     bar: pci::Bar<'bound, BAR0_SIZE>,
     bar1: pci::Bar<'bound>,
+    // Declared last so the device stays enabled until everything above is torn down.
+    _enable: pci::DeviceEnableGuard<'bound>,
 }
 
 pub(crate) struct NovaCoreDriver;
@@ -110,9 +112,10 @@ fn probe<'bound>(
                 crate::NovaCoreModule::check_bind_allowed(pdev)?;
             },
 
-            _: {
-                pdev.enable_device_mem()?;
+            _enable: {
+                let enable = pdev.enable_device()?;
                 pdev.set_master();
+                enable
             },
 
             bar: pdev.iomap_region_sized::<BAR0_SIZE>(0, c"nova-core/bar0")?,
diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 88f4e1cd5a9a..6ba92609a88e 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -827,6 +827,26 @@ pub fn driver_has_sriov_configure(&self) -> bool {
     }
 }
 
+/// A guard that keeps the device's I/O and memory resources enabled.
+///
+/// # Invariants
+///
+/// The device's enable count was incremented once for this guard; dropping the guard decrements
+/// it again.
+#[must_use = "if unused, the device will be immediately disabled"]
+pub struct DeviceEnableGuard<'a> {
+    dev: &'a Device<device::Bound>,
+}
+
+impl Drop for DeviceEnableGuard<'_> {
+    #[inline]
+    fn drop(&mut self) {
+        // SAFETY: `self.dev.as_raw()` is a valid pointer to a `struct pci_dev`, and by the type
+        // invariant this guard holds one increment of the device's enable count.
+        unsafe { bindings::pci_disable_device(self.dev.as_raw()) };
+    }
+}
+
 impl<'a> Device<device::Core<'a>> {
     /// Returns the total number of VFs, or [`None`] if SR-IOV is not available.
     #[inline]
@@ -840,10 +860,18 @@ pub fn sriov_get_totalvfs(&self) -> Option<NonZero<u16>> {
         NonZero::new(total_vfs as u16)
     }
 
-    /// Enable memory resources for this device.
-    pub fn enable_device_mem(&self) -> Result {
+    /// Enable I/O and memory resources for this device.
+    ///
+    /// The device stays enabled for the lifetime of the returned guard; dropping the guard
+    /// disables the device again. The guard borrows the device's bound scope, so it cannot
+    /// outlive the driver binding.
+    #[inline]
+    pub fn enable_device(&self) -> Result<DeviceEnableGuard<'_>> {
         // SAFETY: `self.as_raw` is guaranteed to be a pointer to a valid `struct pci_dev`.
-        to_result(unsafe { bindings::pci_enable_device_mem(self.as_raw()) })
+        to_result(unsafe { bindings::pci_enable_device(self.as_raw()) })?;
+
+        // INVARIANT: `pci_enable_device()` succeeded, so the enable count was incremented once.
+        Ok(DeviceEnableGuard { dev: self })
     }
 
     /// Enable bus-mastering for this device.
diff --git a/samples/rust/rust_driver_sriov/pf.rs b/samples/rust/rust_driver_sriov/pf.rs
index c367c891abf4..7c7f57d77932 100644
--- a/samples/rust/rust_driver_sriov/pf.rs
+++ b/samples/rust/rust_driver_sriov/pf.rs
@@ -48,6 +48,8 @@ pub(crate) struct PfDriverData<'bound> {
     #[pin]
     _registration: pci::VfRegistration<'bound, PfApiForLt>,
     pdev: &'bound pci::Device<Bound>,
+    // Declared last so the device stays enabled until SR-IOV is disabled.
+    _enable: pci::DeviceEnableGuard<'bound>,
 }
 
 kernel::pci_device_table!(
@@ -90,9 +92,10 @@ fn probe<'bound>(
                     }),
                 )
             },
-            _: {
-                pdev.enable_device_mem()?;
+            _enable: {
+                let enable = pdev.enable_device()?;
                 pdev.set_master();
+                enable
             },
             pdev,
         })
diff --git a/samples/rust/rust_driver_sriov/vf.rs b/samples/rust/rust_driver_sriov/vf.rs
index 256b1b3dfab7..6e4c863cab42 100644
--- a/samples/rust/rust_driver_sriov/vf.rs
+++ b/samples/rust/rust_driver_sriov/vf.rs
@@ -12,6 +12,10 @@
 
 pub(crate) struct SampleVfDriver;
 
+pub(crate) struct VfDriverData<'bound> {
+    _enable: pci::DeviceEnableGuard<'bound>,
+}
+
 kernel::pci_device_table!(
     VF_TABLE,
     <SampleVfDriver as pci::Driver>::IdInfo,
@@ -25,14 +29,14 @@
 #[vtable]
 impl pci::Driver for SampleVfDriver {
     type IdInfo = ();
-    type Data<'bound> = Self;
+    type Data<'bound> = VfDriverData<'bound>;
 
     const ID_TABLE: pci::IdTable<Self::IdInfo> = &VF_TABLE;
 
     fn probe<'bound>(
         pdev: &'bound pci::Device<Core<'_>>,
         _info: Option<&'bound Self::IdInfo>,
-    ) -> impl PinInit<Self, Error> + 'bound {
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
         dev_info!(
             pdev,
             "Probe Rust SR-IOV VF sample (PCI ID: {}, 0x{:x}).\n",
@@ -43,9 +47,9 @@ fn probe<'bound>(
         let request = PfApi::submit(pdev)?;
         dev_info!(pdev, "Submitted request {} through PF data.\n", request);
 
-        pdev.enable_device_mem()?;
+        let enable = pdev.enable_device()?;
         pdev.set_master();
 
-        Ok(Self)
+        Ok(VfDriverData { _enable: enable })
     }
 }

-- 
2.56.1

