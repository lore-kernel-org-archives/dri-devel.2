Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899BF606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgKw0Do/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00E4C10E0DB;
	Fri, 18 Dec 2026 19:58:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41CD810E0DB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:58:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D91CB401B5;
 Fri, 18 Dec 2026 19:58:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797623907;
 b=Z1kwYQXGg/TJALSYkqz4SJasxE8aDBfyPFxcyV1529mhVA7fYEQ1Rvk1diP1bsvz/aPv
 Pt63NZPwVzSgI/S2QH8d2PFA5otPTxf9+YEIBieHXvknxJ23S7XYmYGvB3RpWgaapBX16
 1YbZOI5t3cMwPaK7rgKgkcNWeiQWzY3qYay6nA1Fb4iWzoEslabw9PfLPmoAPEZqCz2MD
 HZ5PZK+quL2I32aycrqC1VvF65aVtd7VC/2+PZqI5IJKE4g/XMYhkC0QDBK8a5l8Pu3q9
 J6YpXyr3eUBlG1s/KSma38kd9aXC4aHwcoqaaakoqgDUC+La8lbosGGRaB8HuCo5kJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797623907;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=1Z+vTq3AcreP5e0DP0tBMg5Yk/he17N3sTVHTyiIKN4=;
 b=XWXYABt9Q8cveIPVDSLBl3HYI6RSm2o6cUmHHRO26mBWcYWDXRckOukY2970fhYkMvbK
 V4PlOfgJnNJVS7XulWYx2of6L4QNK5hrE4dAajCATdr9/biBdBpvyJGhCUlqlmqSPbeM6
 mCIY4q6Xri3ow+egf2avga5xjXy7w9MLuTHHL5ktfri3kiyXrkum05U+B2U0DCfq9ABCN
 sFN6YU4KwYIGzu8Gpmo5KsAiCPDH5vcrGIAIUY+b92oZ0hbRImbNT1AYplRitdIE9fyUa
 mQk1T4nNSXO9CVKJPw7RHRnP2UX+tcp5gzgykSbx8hs9CEi13g7F7n0LayZhPmLhm0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2B0D61F000D9;
 Fri, 18 Dec 2026 19:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797623907;
 bh=1Z+vTq3AcreP5e0DP0tBMg5Yk/he17N3sTVHTyiIKN4=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=dgKw0Do/qJ7d57VLFqAAv0wlHmV9Xg6LSJ+EAKG8/Lh3s66d1H7yoFDw83gefWeRA
 WqY0ePpSDJ/cNn3aZ3AjhoHKO42fRX+YFARgA2vesrDzTrCNWDRoMI+7pysD0CcB5V
 HaMEp84A0uUvDN1z48RkfWUCdR/FI4J4YETNeATj4ujB+eVanYjthTbDCaR0h3fWZK
 vOzA7LrClq74grrjF/JV6nIFiwChlNMnIHq2OHrx6bsMjiFRKg13Doj8sIrPZAZVqf
 Iiiulzc0EL2IGGshtrsrGftLkO4ysK/QjpLsSFmIIcbsUedc0+zqnRltTOriTb2pA5
 wzAG5e2KKlgdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B03C8554B6;
 Fri, 18 Dec 2026 19:58:26 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 20:58:22 +0100
Subject: [PATCH] gpu: nova-core: mm: prepare one path per leaf page table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-perf-nova-pt-prepare-v1-1-9802a38b1cc1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAF2QJWsC/zWMwQqDMBBEf0X23KUmB6v9ldLDJllrCo1hE0UQ/
 92kpbd5w8zbIbF4TnBvdhBeffJzKKAuDdiJwovRu8KgW90prXqMLCOGeSWMGaNwJGG8GTU4arn
 r3QDlWvrRb1/t4/njtJg321xddWEoMRqhYKdaOfmgLClf/wEDbxmO4wRFdA6/oQAAAA==
X-Change-ID: 20261218-perf-nova-pt-prepare-7b19da0e68d9
To: Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Gary Guo <gary@garyguo.net>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797623906; l=3956;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=gOtwaqyi1BvbyyoKi0ykiVOR7z/++vJkX/1TOaNJoBA=;
 b=F7J2AOv9ueu7TI09Wa/arobnwKS5tnnN3ss3tyCyvNx7+PvuwoZXktOQeSTemzU5XF6kBC3eT
 gVVrKClJnpODW8yUTZ+9Q0doNBrKvSHFcUbAaST0Pp0bNOB1zD/l0GX
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: peder.bergan@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peder Bergan <peder.bergan@gmail.com>

Preparing a mapping walks the page directory hierarchy for each
virtual page. Each walk takes the PRAMIN lock and reads the directory
entries, even when the previous page used the same path.

All PTEs in a leaf table share the same directory entries. Prepare
the path for the first page in the range and advance to the next
leaf boundary after each call. This also covers ranges that start
partway through a table.

For the 16 KiB block in the BAR1 self-test, mapping within one leaf
reduces calls to ensure_single_pte_path() from four to one (75%).
For a 2 MiB mapping aligned to a leaf boundary, the count drops from
512 to one (99.8%). Missing directories still trigger retries within
each call.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
I built nova-core with and without CONFIG_NOVA_CORE_SELFTESTS and
compared the old and new traversal loops in a standalone Rust test.
I haven't tested this on hardware.

OpenAI Codex assisted with coding and testing.
---
 drivers/gpu/nova-core/mm/pagetable/map.rs | 17 ++++++++++-------
 drivers/gpu/nova-core/mm/vmm.rs           |  4 ++--
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/pagetable/map.rs b/drivers/gpu/nova-core/mm/pagetable/map.rs
index 3a2a96ab40b8cb..b3a1ad2f310b7a 100644
--- a/drivers/gpu/nova-core/mm/pagetable/map.rs
+++ b/drivers/gpu/nova-core/mm/pagetable/map.rs
@@ -160,8 +160,7 @@ fn ensure_single_pte_path(
 
     /// Prepare page table resources for mapping `num_pages` pages starting at `vfn_start`.
     ///
-    /// Reserves capacity in `page_table_allocs`, then walks the hierarchy
-    /// per-VFN to prepare pages for all missing PDEs.
+    /// Reserves capacity in `page_table_allocs`, then prepares pages for missing PDEs.
     pub(super) fn prepare_map(
         &self,
         mm: &GpuMm<'_>,
@@ -175,11 +174,15 @@ pub(super) fn prepare_map(
         let pt_upper_bound = M::pt_pages_upper_bound(num_pages);
         page_table_allocs.reserve(pt_upper_bound, GFP_KERNEL)?;
 
-        // Walk the hierarchy per-VFN to prepare pages for all missing PDEs.
-        for i in 0..num_pages {
-            let i_u64: u64 = i.into_safe_cast();
-            let vfn = Vfn::new(vfn_start.raw() + i_u64);
-            self.ensure_single_pte_path(mm, vfn, pt_pages)?;
+        // All PTEs in a leaf table share the same PDEs. Walk once per table,
+        // accounting for a range that starts partway through the first one.
+        let entries: u64 = M::entries_per_page(M::PTE_LEVEL).into_safe_cast();
+        let num_pages: u64 = num_pages.into_safe_cast();
+        let mut vfn = vfn_start.raw();
+        let end = vfn + num_pages;
+        while vfn < end {
+            self.ensure_single_pte_path(mm, Vfn::new(vfn), pt_pages)?;
+            vfn += entries - vfn % entries;
         }
         Ok(())
     }
diff --git a/drivers/gpu/nova-core/mm/vmm.rs b/drivers/gpu/nova-core/mm/vmm.rs
index 16f4ee54f3a357..2bedc7173ad8fd 100644
--- a/drivers/gpu/nova-core/mm/vmm.rs
+++ b/drivers/gpu/nova-core/mm/vmm.rs
@@ -214,8 +214,8 @@ pub(super) fn read_mapping(&self, mm: &GpuMm<'_>, vfn: Vfn) -> Result<Option<Pfn
 
     /// Prepare resources for mapping `num_pages` pages.
     ///
-    /// Allocates a contiguous VA range, then walks the hierarchy per-VFN to prepare pages
-    /// for all missing PDEs. Returns a [`PreparedMapping`] with the VA allocation.
+    /// Allocates a contiguous VA range, then prepares the page tables covering it.
+    /// Returns a [`PreparedMapping`] with the VA allocation.
     ///
     /// If `va_range` is not `None`, the VA range is constrained to the given range. Safe
     /// to call outside the fence signalling critical path.

---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261218-perf-nova-pt-prepare-7b19da0e68d9

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


