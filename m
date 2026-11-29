Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EA7606A325
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=matt3o12.de header.i=@matt3o12.de header.a=rsa-sha256 header.s=securedbylima-20230709 header.b=MEwg1ABd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF50710ED05;
	Sun, 29 Nov 2026 22:25:24 +0000 (UTC)
Received: from bulk0.mail-out.lima-city.de (bulk0.mail-out.lima-city.de
 [91.216.248.212])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B51B10ECFE
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:25:05 +0000 (UTC)
From: Matteo Kloiber <kernel@matt3o12.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=matt3o12.de;
 s=securedbylima-20230709; t=1795991104;
 bh=79RdmsKs2OAl1NaTb6H3t5upEvjq1LRdTgYS3P9xb5U=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=MEwg1ABdn421S/xdTO8Hdlcldw1JT59tjgY9RUjVFm8ZIQHfxfCJwGk+9TXTOXjz2
 p7YdoUqY6cOlk8/omvJJYvK+lswHkE3NikiwsQE0kh0Qedrc1bzYd+z7nfjJLWTzvv
 0cwwywDljP53zCnTX6+FAiNEORs6v7EeESPFNN9VxcllHBBUhug5VKPSSR8undTfia
 Ow4AjPb2IsVrR0OuxTorIwZMoMbYIlqS3w4fcR5XDcbNmzyc0KC63XBD3zWbuTu+Bx
 FwEg/Xib3CTCtcVGKzuKW4namxOQ1X8aHOtH54zTZnoG5pZoTU3fpJeQ7Kj+Chz38q
 7msH6dT813Gsg==
To: Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 Abdiel Janulgue <abdiel.janulgue@gmail.com>,
 Robin Murphy <robin.murphy@arm.com>,
 Andreas Hindborg <a.hindborg@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
 Miguel Ojeda <ojeda@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Bjorn Helgaas <bhelgaas@google.com>,
 =?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev,
 linux-kernel@vger.kernel.org, Matteo Kloiber <kernel@matt3o12.de>
Subject: [RFC PATCH v2 08/10] rust: iommu: require a dma::Handle for
 IoPageTable::new()
Date: Sun, 29 Nov 2026 23:24:27 +0100
Message-ID: <20261129222429.2380652-9-kernel@matt3o12.de>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261129222429.2380652-1-kernel@matt3o12.de>
References: <20261129222429.2380652-1-kernel@matt3o12.de>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The io-pgtable code DMA-maps its table pages for the device when the
tables are not walked coherently, which depends on the device's DMA
parameters.

Take a dma::Handle instead of the device in IoPageTable::new(), and
record in the type invariant that the device has been configured.
Convert Tyr, the only user.

Signed-off-by: Matteo Kloiber <kernel@matt3o12.de>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  2 +-
 rust/kernel/iommu/pgtable.rs             | 24 +++++++++++++-----------
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index de7dce8e9ee6..ed131b8a6b57 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -102,7 +102,7 @@ pub(crate) fn new<'a>(
             coherent_walk: false,
         };
 
-        let page_table_init = IoPageTable::new(dma.device(), pt_config);
+        let page_table_init = IoPageTable::new(dma, pt_config);
 
         try_pin_init!(Self {
             as_seat: LockedBy::new(&mmu.as_manager, Seat::NoSeat),
diff --git a/rust/kernel/iommu/pgtable.rs b/rust/kernel/iommu/pgtable.rs
index 5f9b42ca92c2..78acef800011 100644
--- a/rust/kernel/iommu/pgtable.rs
+++ b/rust/kernel/iommu/pgtable.rs
@@ -12,10 +12,7 @@
 use crate::{
     alloc,
     bindings,
-    device::{
-        Bound,
-        Device, //
-    },
+    dma,
     error::to_result,
     io::PhysAddr,
     prelude::*, //
@@ -57,10 +54,11 @@ pub struct Config {
 ///
 /// # Invariants
 ///
-/// The pointer references a valid io page table.
+/// The pointer references a valid io page table whose device's DMA parameters have been
+/// configured and remain unchanged for the lifetime of the page table.
 pub struct IoPageTable<'a, F: IoPageTableFmt> {
     ptr: NonNull<bindings::io_pgtable_ops>,
-    _dev: PhantomData<&'a Device<Bound>>,
+    _dma: PhantomData<dma::Handle<'a>>,
     _marker: PhantomData<F>,
 }
 
@@ -77,8 +75,10 @@ pub trait IoPageTableFmt: 'static {
 
 impl<'a, F: IoPageTableFmt> IoPageTable<'a, F> {
     /// Create a new `IoPageTable`.
+    ///
+    /// Requires a configured DMA handle because non-coherent page tables may use DMA mappings.
     #[inline]
-    pub fn new(dev: &'a Device<Bound>, config: Config) -> Result<IoPageTable<'a, F>> {
+    pub fn new(dma: dma::Handle<'a>, config: Config) -> Result<IoPageTable<'a, F>> {
         let mut raw_cfg = bindings::io_pgtable_cfg {
             quirks: config.quirks,
             pgsize_bitmap: config.pgsize_bitmap,
@@ -86,7 +86,7 @@ pub fn new(dev: &'a Device<Bound>, config: Config) -> Result<IoPageTable<'a, F>>
             oas: config.oas,
             coherent_walk: config.coherent_walk,
             tlb: &raw const NOOP_FLUSH_OPS,
-            iommu_dev: dev.as_raw(),
+            iommu_dev: dma.as_raw(),
             ..Zeroable::zeroed()
         };
 
@@ -94,15 +94,17 @@ pub fn new(dev: &'a Device<Bound>, config: Config) -> Result<IoPageTable<'a, F>>
         // * The raw_cfg pointer is valid for the duration of this call.
         // * The provided `FLUSH_OPS` contains valid function pointers that accept a null pointer
         //   as cookie.
-        // * The caller ensures that the io pgtable does not outlive the device.
+        // * The DMA handle ensures that the device is configured and remains bound for `'a`.
+        //   The returned page table cannot outlive this lifetime.
         let ops = unsafe {
             bindings::alloc_io_pgtable_ops(F::FORMAT, &mut raw_cfg, core::ptr::null_mut())
         };
 
-        // INVARIANT: We successfully created a valid page table.
+        // INVARIANT: We successfully created a valid page table. The DMA handle guarantees
+        // that its device's parameters are configured and remain unchanged for `'a`.
         Ok(IoPageTable {
             ptr: NonNull::new(ops).ok_or(ENOMEM)?,
-            _dev: PhantomData,
+            _dma: PhantomData,
             _marker: PhantomData,
         })
     }
-- 
2.51.2

