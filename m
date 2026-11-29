Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2ED606A327
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=matt3o12.de header.i=@matt3o12.de header.a=rsa-sha256 header.s=securedbylima-20230709 header.b=M9ctF1Pz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7138410E840;
	Sun, 29 Nov 2026 22:25:16 +0000 (UTC)
Received: from bulk0.mail-out.lima-city.de (bulk0.mail-out.lima-city.de
 [91.216.248.212])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A7BE10ECFD
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:25:04 +0000 (UTC)
From: Matteo Kloiber <kernel@matt3o12.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=matt3o12.de;
 s=securedbylima-20230709; t=1795991103;
 bh=gt+PLLpDWiFy/1+S4MNIBNuEIE/gZ0e7eQS2OWQR+/E=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=M9ctF1PzIR4LgeAfbqsmwNKFz7tQLLgkmzu2LLjvUSYa80gJ0ym6rlkc2vbtcUM0w
 EwPBDOCjFGGab9Cdw32z05+PkFKW84ENDT99Tz+JkpO4ZW434UNaSw5JVDDK+b/3hF
 t3m67NTr6sLecKmFB+WhVwyC4XjwemFV6KL9RreZnK17KJFEE6yt2WH9+5DatcEC68
 rabLUXB13yA2RDg3YalRYVkSZaENJVLErHCR1DcaSIgHzauiIhsxnTYyvDrsG32jwU
 DN5dTz5MiqNuAPjhv4NCZARixYKd5EjIv3u4aDdoOtb44qf0ktI55pmFOlWiGLxnSA
 9131Ko+N8Tgfg==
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
Subject: [RFC PATCH v2 07/10] rust: scatterlist: require a dma::Handle for
 SGTable::new()
Date: Sun, 29 Nov 2026 23:24:26 +0100
Message-ID: <20261129222429.2380652-8-kernel@matt3o12.de>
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

SGTable::new() maps pages for a plain bound device. The mapping depends
on the device's DMA mask and maximum segment size, so it must not be
created before they are set.

Take a dma::Handle instead of the device. Convert nova-core and the DMA
sample, which already hold one.

Signed-off-by: Matteo Kloiber <kernel@matt3o12.de>
---
 drivers/gpu/nova-core/firmware/radix3.rs |  7 +++----
 rust/kernel/scatterlist.rs               | 22 +++++++++++-----------
 samples/rust/rust_dma.rs                 |  2 +-
 3 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/radix3.rs b/drivers/gpu/nova-core/firmware/radix3.rs
index a00a583f7351..1dfe6b96ab45 100644
--- a/drivers/gpu/nova-core/firmware/radix3.rs
+++ b/drivers/gpu/nova-core/firmware/radix3.rs
@@ -52,19 +52,18 @@ pub(crate) struct Radix3<'a> {
 impl<'a> Radix3<'a> {
     /// Builds a radix3 page table over `data`, mapped for the device to read. May sleep.
     pub(crate) fn new(dma: dma::Handle<'a>, data: VVec<u8>) -> impl PinInit<Self, Error> + 'a {
-        let dev = dma.device();
         let size = data.len();
 
         pin_init::pin_init_scope(move || {
             Ok(try_pin_init!(Self {
-                data <- SGTable::new(dev, data, DataDirection::ToDevice, GFP_KERNEL),
+                data <- SGTable::new(dma, data, DataDirection::ToDevice, GFP_KERNEL),
                 level2 <- {
                     build_lvl(&data)
-                        .map(|l2| SGTable::new(dev, l2, DataDirection::ToDevice, GFP_KERNEL))?
+                        .map(|l2| SGTable::new(dma, l2, DataDirection::ToDevice, GFP_KERNEL))?
                 },
                 level1 <- {
                     build_lvl(&level2)
-                        .map(|l1| SGTable::new(dev, l1, DataDirection::ToDevice, GFP_KERNEL))?
+                        .map(|l1| SGTable::new(dma, l1, DataDirection::ToDevice, GFP_KERNEL))?
                 },
                 level0: {
                     // Allocate the level 0 page table as a device-visible DMA object, and map the
diff --git a/rust/kernel/scatterlist.rs b/rust/kernel/scatterlist.rs
index 3a5250f85000..9a9deb7ace2e 100644
--- a/rust/kernel/scatterlist.rs
+++ b/rust/kernel/scatterlist.rs
@@ -333,12 +333,13 @@ impl<P> Owned<P>
 where
     for<'a> P: page::AsPageIter<Iter<'a> = VmallocPageIter<'a>> + 'static,
 {
-    fn new(
-        dev: &Device<Bound>,
+    fn new<'a>(
+        dma: dma::Handle<'a>,
         mut pages: P,
         dir: dma::DataDirection,
         flags: alloc::Flags,
-    ) -> Result<impl PinInit<Self, Error> + '_> {
+    ) -> Result<impl PinInit<Self, Error> + 'a> {
+        let dev = dma.device();
         let page_iter = pages.page_iter();
         let size = page_iter.size();
 
@@ -406,7 +407,7 @@ impl<P> SGTable<Owned<P>>
     ///
     /// # Parameters
     ///
-    /// * `dev`: The [`Device`] that will be performing the DMA.
+    /// * `dma`: A handle for the device whose DMA parameters have been configured.
     /// * `pages`: The entity providing the backing pages. It must implement [`page::AsPageIter`].
     ///   The ownership of this entity is moved into the new [`SGTable<Owned>`].
     /// * `dir`: The [`dma::DataDirection`] of the DMA transfer.
@@ -416,18 +417,17 @@ impl<P> SGTable<Owned<P>>
     ///
     /// ```
     /// use kernel::{
-    ///     device::{Bound, Device},
     ///     dma, page,
     ///     prelude::*,
     ///     scatterlist::{SGTable, Owned},
     /// };
     ///
-    /// fn test(dev: &Device<Bound>) -> Result {
+    /// fn test(dma: dma::Handle<'_>) -> Result {
     ///     let size = 4 * page::PAGE_SIZE;
     ///     let pages = VVec::<u8>::with_capacity(size, GFP_KERNEL)?;
     ///
     ///     let sgt = KBox::pin_init(SGTable::new(
-    ///         dev,
+    ///         dma,
     ///         pages,
     ///         dma::DataDirection::ToDevice,
     ///         GFP_KERNEL,
@@ -436,14 +436,14 @@ impl<P> SGTable<Owned<P>>
     ///     Ok(())
     /// }
     /// ```
-    pub fn new(
-        dev: &Device<Bound>,
+    pub fn new<'a>(
+        dma: dma::Handle<'a>,
         pages: P,
         dir: dma::DataDirection,
         flags: alloc::Flags,
-    ) -> impl PinInit<Self, Error> + '_ {
+    ) -> impl PinInit<Self, Error> + 'a {
         try_pin_init!(Self {
-            inner <- Owned::new(dev, pages, dir, flags)?
+            inner <- Owned::new(dma, pages, dir, flags)?
         })
     }
 }
diff --git a/samples/rust/rust_dma.rs b/samples/rust/rust_dma.rs
index 1233aac8fe23..8fb5b90d7aaa 100644
--- a/samples/rust/rust_dma.rs
+++ b/samples/rust/rust_dma.rs
@@ -105,7 +105,7 @@ fn probe<'bound>(
             let size = 4 * page::PAGE_SIZE;
             let pages = VVec::with_capacity(size, GFP_KERNEL)?;
 
-            let sgt = SGTable::new(dma.device(), pages, DataDirection::ToDevice, GFP_KERNEL);
+            let sgt = SGTable::new(dma, pages, DataDirection::ToDevice, GFP_KERNEL);
 
             Ok(try_pin_init!(Self::Data {
                 pdev,
-- 
2.51.2

