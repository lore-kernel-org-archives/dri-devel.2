Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB35606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=c40o9zsf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14EDB10F4F3;
	Mon,  7 Dec 2026 17:31:44 +0000 (UTC)
X-Greylist: delayed 903 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 17:31:37 UTC
Received: from sender5-op-o10.zoho.com (sender5-op-o10.zoho.com
 [165.173.182.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E78C210F4FB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:31:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796663791; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=h6CNH9/+wK8lGjkKZCTnuda1K1qsecl/CP2vMNBlQhNkrpH9Mm8HRPqYi6vrIKSGdf+j+UYpSsOgWyyofppRitkF6lQmhFeCjOO3/7E6t0u9pcW/VcxeSd7EvynxaLCgqjRmmGYkHkoRceIOYZlmQcdhSSeVAQC7h9fgpp0STV0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796663791;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=Xwfe7yrvHTxX8HG/wNJVxm9CFMHyTPuP7JQ8P7UIUUM=; 
 b=eyt/utaVxaaP2hvrL9dtBwoE8AgYYRD4lzNad6Wu8LN93hdZ9t3brEtsUIt7DJ3elbc23m549CWoCOfaLreucvb1KIGj5RYFcRDhIDo0mLmeQNBUEVsXI2GPKPstKeeLMOGp3YgCh8ZQxg6DIhisPbX3fZgl6W5ci/JxntH5f9Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=c40o9zsfxfulrL9q/5Z6kG9XPPtNIsVE1eGtSsOC+1HLoEP+BKCFMtI1GrN5txlsUucA4jNCJuh9I9bllZWDZ6C9SLpNh/zjiFhkTDZpTRFm9XQIDKzCy+fGRts3XKy/biPK+LHJ6Pi7s5sinvW2V2+hYC51yWtEUURKTN2iM7s=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=Xwfe7yrvHTxX8HG/wNJVxm9CFMHyTPuP7JQ8P7UIUUM=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796663790468624.6690348393125;
 Mon, 7 Dec 2026 09:16:30 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Mon, 07 Dec 2026 10:16:04 -0700
Subject: [PATCH v2 2/2] drm/tyr: unmap regions out-of-sync with gpuvm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-b4-mark_failed-v2-2-ff64d4da1553@collabora.com>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
In-Reply-To: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 alvin.sun@linux.dev, Sami Tolvanen <samitolvanen@google.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=10140;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=L31Nqg9aCH5gWBlEtDBHzH60zwLMHFGVoynwAMyqe/Y=;
 b=owGbwMvMwCVWuULzOU9c7WvG02pJDNliL+/u65++bZvRkafbK3IYdwXvN0/iP9PDd6rx2RqjL
 9fm2Fbbd5SyMIhxMciKKbKctTfqEa96b6Q7/38zzBxWJpAhDFycAjCRk28Z/nD+ikrZttfk45cz
 2ZWhy3UMJ609EOhTukjo/+qID4zui2wYGU4frprcfJDTsUZ5/7LbgU+bExSZGyfNeXsi8NiyJZL
 5ZowA
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a mapping fails either during sm_step_map() or on sm_step_remap(), an
error is returned without updating gpuvm so that a page table may be left
partially mapped and out of sync with gpuvm bookkeeping.

Keep track of the range that may be out of sync and make the unmapping
functions aware of these potentially inconsistent regions so that they can
unmap the remaining mapped pages without failing on holes in the page
table.

Marking the VM unusable and disabling its hardware address space following
a failed page-table update will be addressed in a follow-up patch when
the vm_bind ioctl is enabled.

Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 drivers/gpu/drm/tyr/vm.rs | 132 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 121 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 345d3e9c2b32..ed16bd4e230f 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -71,6 +71,25 @@
     regs::gpu_control::MMU_FEATURES,
 };
 
+/// With a 4KiB granule, 2MiB is the smallest block mapping size
+/// and corresponds to a 2 MiB huge page.
+///
+/// ARM64 LPAE stage 1 translation (4 KiB granule):
+///
+/// L0 (512 GiB per entry)
+///  |
+/// L1 (1 GiB per entry) ---- 1 GiB block
+///  |
+/// L2 (2 MiB per entry) ---- 2 MiB block
+///  |
+/// L3 (4 KiB per entry) ---- 4 KiB page
+///
+/// See [AArch64 Memory Management Guide - Translation granule].
+///
+/// [AArch64 Memory Management Guide - Translation granule]:
+/// https://support.arm.com/documentation/101811/0106/Translation-granule
+const PT_MIN_BLOCK_SIZE: usize = usize::SZ_2M;
+
 impl_flags!(
     /// Flags controlling virtual memory mapping behavior.
     ///
@@ -327,9 +346,64 @@ fn drop(&mut self) {
 /// Implements [`DriverGpuVm`] to provide VM operation callbacks (map, unmap, remap)
 /// and associated types for buffer objects, virtual addresses, and contexts.
 pub(crate) struct GpuVmData<'a> {
+    /// Range that failed page-table updates may have left out of sync with
+    /// the VA tree. Outside it, the page table matches the VA tree. It is
+    /// empty until the first failure.
+    pt_out_of_sync: Range<u64>,
     _phantom: PhantomData<&'a ()>,
 }
 
+impl<'drm> GpuVmData<'drm> {
+    /// Records the region potentially left out of sync with gpuvm
+    /// after a failed page-table update.
+    fn mark_failed(&mut self, _context: &PtUpdateContext<'_, '_>, region: &Range<u64>) {
+        // Out of an abundance of caution, expand the affected region
+        // in case it was mapped as a block (i.e. a huge page).
+        let block = Alignment::new::<{ PT_MIN_BLOCK_SIZE }>();
+        let end = region.end.align_up(block).unwrap_or(u64::MAX);
+        let region = region.start.align_down(block)..end;
+
+        let span = &mut self.pt_out_of_sync;
+        *span = if span.is_empty() {
+            region
+        } else {
+            span.start.min(region.start)..span.end.max(region.end)
+        };
+        // TODO when vm bind is enabled:
+        // 1) Turn the VM into a state where it can't be used.
+        // 2) disable the hardware address space so that gpu can't access failed mapping
+    }
+
+    /// Unmaps `region` from the page table.
+    ///
+    /// A failed update can leave holes in the range it covered, so only the
+    /// part of `region` inside `pt_out_of_sync` is unmapped page by page.
+    fn unmap(&mut self, context: &PtUpdateContext<'_, '_>, region: Range<u64>) -> Result {
+        // Determine if any part of the region may be out of sync with gpuvm.
+        let span = &self.pt_out_of_sync;
+        let to_probe = region.start.max(span.start)..region.end.min(span.end);
+
+        if to_probe.is_empty() {
+            return self.unmap_in_sync(context, region);
+        }
+
+        self.unmap_in_sync(context, region.start..to_probe.start)
+            .and_then(|()| pt_unmap_mapped(context.dev, context.pt, to_probe.clone()))
+            .and_then(|()| self.unmap_in_sync(context, to_probe.end..region.end))
+            .inspect_err(|_| self.mark_failed(context, &region))
+    }
+
+    /// Unmaps `region`, which lies outside `pt_out_of_sync` and so is fully mapped.
+    fn unmap_in_sync(&mut self, context: &PtUpdateContext<'_, '_>, region: Range<u64>) -> Result {
+        if pt_unmap(context.dev, context.pt, region.clone()).is_ok() {
+            return Ok(());
+        }
+
+        self.mark_failed(context, &region);
+        pt_unmap_mapped(context.dev, context.pt, region)
+    }
+}
+
 /// Per-mapping private data stored on each `GpuVa`.
 ///
 /// A remap splits an existing mapping and may have to rebuild page-table
@@ -395,6 +469,7 @@ pub(crate) fn new<'b>(
                 range.clone(),
                 reserve_range,
                 GpuVmData::<'res> {
+                    pt_out_of_sync: 0..0,
                     _phantom: PhantomData::<&()>,
                 },
             )
@@ -707,6 +782,7 @@ fn sm_step_map<'op>(
                             start_iova..(start_iova + total_mapped),
                         );
                     }
+                    self.mark_failed(context, &(start_iova..start_iova + op.length()));
                     return Err(e);
                 }
             };
@@ -719,7 +795,9 @@ fn sm_step_map<'op>(
             let total_mapped = iova - start_iova;
 
             if total_mapped > 0 {
-                let _ = pt_unmap(context.dev, context.pt, start_iova..iova);
+                if pt_unmap(context.dev, context.pt, start_iova..iova).is_err() {
+                    self.mark_failed(context, &(start_iova..iova));
+                }
             }
 
             dev_err!(
@@ -746,7 +824,7 @@ fn sm_step_unmap<'op>(
         let length = op.va().length();
 
         let region = start_iova..(start_iova + length);
-        pt_unmap(context.dev, context.pt, region.clone()).inspect_err(|e| {
+        self.unmap(context, region.clone()).inspect_err(|e| {
             dev_err!(
                 context.dev,
                 "Failed to unmap region {:#x}..{:#x}: {:?}",
@@ -823,7 +901,7 @@ fn sm_step_remap<'op>(
         if region_end > region_start {
             let region = region_start..region_end;
             context.extend_lock(region.clone())?;
-            pt_unmap(context.dev, context.pt, region.clone()).inspect_err(|e| {
+            self.unmap(context, region.clone()).inspect_err(|e| {
                 dev_err!(
                     context.dev,
                     "Failed to unmap remap region {:#x}..{:#x}: {:?}",
@@ -842,7 +920,8 @@ fn sm_step_remap<'op>(
                 head_paddr,
                 unmap_start - aligned_start,
                 prot,
-            )?;
+            )
+            .inspect_err(|_| self.mark_failed(context, &(region_start..region_end)))?;
         }
         if let Some(tail_paddr) = tail_paddr {
             pt_map(
@@ -852,7 +931,8 @@ fn sm_step_remap<'op>(
                 tail_paddr,
                 aligned_end - unmap_end,
                 prot,
-            )?;
+            )
+            .inspect_err(|_| self.mark_failed(context, &(region_start..region_end)))?;
         }
 
         let (op_remapped, remap_ret) =
@@ -948,8 +1028,8 @@ fn get_pgsize(addr: u64, size: u64) -> (usize, usize) {
 /// virtual address `iova`, using the protection flags specified in `prot`. It
 /// automatically selects optimal page sizes to minimize page table overhead.
 ///
-/// If the mapping fails partway through, all successfully mapped pages are
-/// unmapped before returning an error.
+/// If the mapping fails partway through, an attempt is made to unmap
+/// all successfully mapped pages before returning an error.
 ///
 /// Returns the number of bytes successfully mapped.
 fn pt_map(
@@ -1054,10 +1134,10 @@ fn pt_unmap(dev: &Device, pt: &IoPageTable<'_, ARM64LPAES1>, range: Range<u64>)
 
         // SAFETY:
         // No other io-pgtable operation can currently access this range because Tyr holds
-        // the gpuvm_unique mutex for the entire sm_unmap() operation.
-        // We know that this page table has one or more consecutive mappings
-        // starting at `iova` with the total size of `pgcount * pgsize` because
-        // gpuvm callbacks provide exactly the range that was previously mapped.
+        // the gpuvm_unique mutex for all vm update operations.
+        // Every range passed here is fully mapped, so this page table has one
+        // or more consecutive mappings starting at `iova` with the total size
+        // of `pgcount * pgsize`.
         let unmapped = unsafe { pt.unmap_pages(iova_usize, pgsize, pgcount) };
 
         if unmapped == 0 {
@@ -1072,3 +1152,33 @@ fn pt_unmap(dev: &Device, pt: &IoPageTable<'_, ARM64LPAES1>, range: Range<u64>)
 
     Ok(())
 }
+
+/// Unmaps the pages of `range` that are still mapped, skipping any holes.
+fn pt_unmap_mapped(dev: &Device, pt: &IoPageTable<'_, ARM64LPAES1>, range: Range<u64>) -> Result {
+    let mut run_start = None;
+    let mut iova = range.start;
+
+    while iova < range.end {
+        let iova_usize = usize::try_from(iova).map_err(|_| EOVERFLOW)?;
+
+        // SAFETY: The VM update holds the `gpuvm_unique` mutex, so no other
+        // io-pgtable operation runs on this page table.
+        let mapped = unsafe { pt.iova_to_phys(iova_usize) }.is_some();
+
+        match (mapped, run_start) {
+            (true, None) => run_start = Some(iova),
+            (false, Some(start)) => {
+                pt_unmap(dev, pt, start..iova)?;
+                run_start = None;
+            }
+            _ => {}
+        }
+
+        iova += u64::SZ_4K;
+    }
+
+    match run_start {
+        Some(start) => pt_unmap(dev, pt, start..range.end),
+        None => Ok(()),
+    }
+}

-- 
2.56.0

