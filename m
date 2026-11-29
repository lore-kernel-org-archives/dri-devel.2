Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3252606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=matt3o12.de header.i=@matt3o12.de header.a=rsa-sha256 header.s=securedbylima-20230709 header.b=jbHqD3MN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FC1010ED00;
	Sun, 29 Nov 2026 22:25:24 +0000 (UTC)
Received: from bulk0.mail-out.lima-city.de (bulk0.mail-out.lima-city.de
 [91.216.248.212])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E559510ECFA
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:25:01 +0000 (UTC)
From: Matteo Kloiber <kernel@matt3o12.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=matt3o12.de;
 s=securedbylima-20230709; t=1795991100;
 bh=aKZbUgIy8fafzMu3nYvUCyDVGjQ5NGc+El/5Zp4sUO8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=jbHqD3MNnQCBdt6mpqIwp8XJJJhTJQRFdvqgPnb544hzn8Uv3odkNIyp6GJb0TQZg
 H3MVx0P3RoJHZfbUtpkMHmNBpuYrmH/UPTTWjL9Pu8W9hoY1sOFYy3p1lKRrQztqfy
 UACJFL30ZctzKuPivhajLKbN4skI24m6iA674bFLln2qUCs9s87BPswj5VJKF1swmv
 L/tBh+8diMlWMv16iNV8LRmyizSXwfTf0KA2VihhLY6yzhKR+OOaR6eAfvHyOJ8uZW
 uCxECTGrlJT8XWrW6XxWBSgFZomv5par5E9PBBREkefCVBBP44521RiI8GBHldnFMN
 C2ZHnTzf/+QLQ==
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
Subject: [RFC PATCH v2 05/10] samples: rust: dma: configure DMA through
 dma::Setup
Date: Sun, 29 Nov 2026 23:24:24 +0100
Message-ID: <20261129222429.2380652-6-kernel@matt3o12.de>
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

Replace the unsafe dma::Device setter with dma::Setup::configure() and
use the returned dma::Handle for the coherent allocation and the SG
table. Both APIs still take a device, so hand them dma.device() for
now.

Set the maximum segment size to 64 KiB explicitly. This is the value
the PCI core sets for every device, and the sample relied on it
implicitly.

Signed-off-by: Matteo Kloiber <kernel@matt3o12.de>
---
 samples/rust/rust_dma.rs | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/samples/rust/rust_dma.rs b/samples/rust/rust_dma.rs
index b6a36d10bf74..c84107e5b2c3 100644
--- a/samples/rust/rust_dma.rs
+++ b/samples/rust/rust_dma.rs
@@ -4,15 +4,17 @@
 //!
 //! To make this driver probe, QEMU must be run with `-device pci-testdev`.
 
+use core::num::NonZeroU32;
+
 use kernel::{
     device::{
         Bound,
         Core, //
     },
     dma::{
+        self,
         Coherent,
         DataDirection,
-        Device,
         DmaMask, //
     },
     io::{
@@ -27,6 +29,7 @@
         Owned,
         SGTable, //
     }, //
+    sizes::SizeConstants,
 };
 
 struct DmaSampleDriver;
@@ -77,19 +80,23 @@ impl pci::Driver for DmaSampleDriver {
 
     fn probe<'bound>(
         pdev: &'bound pci::Device<Core<'_>>,
-        _tokens: pci::InitTokens<'bound>,
+        tokens: pci::InitTokens<'bound>,
         _info: Option<&'bound Self::IdInfo>,
     ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+        let pci::InitTokens { dma: setup, .. } = tokens;
         pin_init::pin_init_scope(move || {
             dev_info!(pdev, "Probe DMA test driver.\n");
 
             let mask = DmaMask::new::<64>();
 
-            // SAFETY: There are no concurrent calls to DMA allocation and mapping primitives.
-            unsafe { pdev.dma_set_mask_and_coherent(mask)? };
+            let dma = setup.configure(dma::Params {
+                streaming_mask: Some(mask),
+                coherent_mask: Some(mask),
+                max_seg_size: Some(const { NonZeroU32::new(u32::SZ_64K).unwrap() }),
+            })?;
 
             let ca: Coherent<'_, [MyStruct]> =
-                Coherent::zeroed_slice(pdev.as_ref(), TEST_VALUES.len(), GFP_KERNEL)?;
+                Coherent::zeroed_slice(dma.device(), TEST_VALUES.len(), GFP_KERNEL)?;
 
             for (i, value) in TEST_VALUES.into_iter().enumerate() {
                 io_project!(ca, [panic: i]).copy_write(MyStruct::new(value.0, value.1));
@@ -98,7 +105,7 @@ fn probe<'bound>(
             let size = 4 * page::PAGE_SIZE;
             let pages = VVec::with_capacity(size, GFP_KERNEL)?;
 
-            let sgt = SGTable::new(pdev.as_ref(), pages, DataDirection::ToDevice, GFP_KERNEL);
+            let sgt = SGTable::new(dma.device(), pages, DataDirection::ToDevice, GFP_KERNEL);
 
             Ok(try_pin_init!(Self::Data {
                 pdev,
-- 
2.51.2

