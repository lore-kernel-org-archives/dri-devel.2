Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4EA606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9U1E++j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A589E10E79E;
	Thu,  3 Dec 2026 21:50:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE1F010EB64
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 21:50:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 333E061DFD;
 Thu,  3 Dec 2026 21:50:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBBF1F0092C;
 Thu,  3 Dec 2026 21:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796334628;
 bh=3VLxGoXWX4ONQ8qUMEx+jnd66NcrDQQ7Q1PFgfqaUtY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=A9U1E++joe7/12a8fN9pezLhUAnWmaGBvJOYjlHyvfpmkUpBOewYk1bjCiDPOZCr1
 mgNV6PbFhdzAoAVjwd/Mna0Uf2a+7O5XZs7LVujAbys2T5g7zTcgHmSu1No9gBbFyw
 MJPgJD3JSRlmjUJeuLg4W7y62ru2vC7aHq6pDdxC92V+IzlbTZb3uR7kroCuglY/Ok
 dKZEnQMzdxe1GHyM0ECrsfyR7ktxnKypq7JI8r4x2wHXrWduBCjyjoZHv2W0wBnspQ
 iX6GEizsOtT4SvaVm5tIcTG/NQKH/u2wLxbW0i95OZTI5cRPw9eWyXQgbPTFmaUxX1
 pAGR15Y9cPbEQ==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org,
	acourbot@nvidia.com
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] gpu: nova-core: mm: move TLB register access behind the
 mutex
Date: Thu,  3 Dec 2026 22:50:03 +0100
Message-ID: <20261203215019.2870117-2-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203215019.2870117-1-dakr@kernel.org>
References: <20261203215019.2870117-1-dakr@kernel.org>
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

Store the BAR reference in the TLB mutex and use a with_bar_locked()
helper to serialize register access. This makes the locking requirement
more explicit (e.g. when adding operations such as fault replay and
cancellation).

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/nova-core/mm/tlb.rs | 70 ++++++++++++++++++---------------
 1 file changed, 39 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/tlb.rs b/drivers/gpu/nova-core/mm/tlb.rs
index fff66dc03549..eb32b95623be 100644
--- a/drivers/gpu/nova-core/mm/tlb.rs
+++ b/drivers/gpu/nova-core/mm/tlb.rs
@@ -64,57 +64,65 @@ pub(crate) enum TlbAckMode with TryFrom<Bounded<u32, 2>> {
 
 /// TLB manager for GPU translation buffer operations.
 #[pin_data]
-pub(crate) struct Tlb<'gpu> {
-    bar: Bar0<'gpu>,
+pub(crate) struct Tlb<'tlb>
+where
+    // Hide the mutex's invariant resource lifetime so `Tlb` remains covariant.
+    exists<'res>: 'tlb,
+{
     /// TLB flush serialization lock.
     ///
     /// Do not hold this lock across reclaimable memory allocations; see the
     /// [MM locking rules](crate::mm#locking).
     #[pin]
-    lock: Mutex<()>,
+    #[uses('res: invariant)]
+    bar: Mutex<Bar0<'res>>,
 }
 
-impl<'gpu> Tlb<'gpu> {
+impl<'tlb> Tlb<'tlb> {
     /// Create a new TLB manager.
-    pub(super) fn new(bar: Bar0<'gpu>) -> impl PinInit<Self> {
+    pub(super) fn new(bar: Bar0<'tlb>) -> impl PinInit<Self> {
         pin_init!(Self {
-            bar,
-            lock <- new_mutex!((), "tlb_flush"),
+            bar <- new_mutex!(bar, "tlb_flush"),
         })
     }
 
+    /// Runs `f` with the TLB locked.
+    fn with_bar_locked<R>(&self, f: impl FnOnce(Bar0<'_>) -> R) -> R {
+        self.with_bar(|bar| f(*bar.lock()))
+    }
+
     /// Flush the GPU TLB for a specific page directory base.
     ///
     /// This invalidates all TLB entries associated with the given PDB address.
     /// Must be called after modifying page table entries to ensure the GPU sees
     /// the updated mappings.
     pub(super) fn flush(&self, pdb_addr: VramAddress) -> Result {
-        let _guard = self.lock.lock();
+        self.with_bar_locked(|bar| {
+            // Write PDB address.
+            bar.write_reg(regs::NV_TLB_FLUSH_PDB_LO::from_pdb_addr(
+                pdb_addr.into_raw(),
+            ));
+            bar.write_reg(regs::NV_TLB_FLUSH_PDB_HI::from_pdb_addr(
+                pdb_addr.into_raw(),
+            ));
 
-        // Write PDB address.
-        self.bar.write_reg(regs::NV_TLB_FLUSH_PDB_LO::from_pdb_addr(
-            pdb_addr.into_raw(),
-        ));
-        self.bar.write_reg(regs::NV_TLB_FLUSH_PDB_HI::from_pdb_addr(
-            pdb_addr.into_raw(),
-        ));
+            // Trigger flush.
+            bar.write_reg(
+                regs::NV_TLB_FLUSH_CTRL::zeroed()
+                    .with_all_va(true)
+                    .with_ack(TlbAckMode::None)
+                    .with_trigger(true),
+            );
 
-        // Trigger flush.
-        self.bar.write_reg(
-            regs::NV_TLB_FLUSH_CTRL::zeroed()
-                .with_all_va(true)
-                .with_ack(TlbAckMode::None)
-                .with_trigger(true),
-        );
+            // Poll for completion.
+            read_poll_timeout(
+                || Ok(bar.read(regs::NV_TLB_FLUSH_CTRL)),
+                |ctrl: &regs::NV_TLB_FLUSH_CTRL| !ctrl.trigger(),
+                Delta::ZERO,
+                Delta::from_secs(2),
+            )?;
 
-        // Poll for completion.
-        read_poll_timeout(
-            || Ok(self.bar.read(regs::NV_TLB_FLUSH_CTRL)),
-            |ctrl: &regs::NV_TLB_FLUSH_CTRL| !ctrl.trigger(),
-            Delta::ZERO,
-            Delta::from_secs(2),
-        )?;
-
-        Ok(())
+            Ok(())
+        })
     }
 }
-- 
2.56.1

