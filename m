Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A637D606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+ulYpgc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FA8310FBAF;
	Tue,  8 Dec 2026 15:43:22 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2007510F35E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:47:14 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so20288615ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796651233; x=1797256033; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
 b=p+ulYpgcEUSfqw3sS1lkA7QjmZaEZi/Kc/+SgM+uLvuf700msAQj/rmp0Dki7MAirn
 Di/fG9i20lGbqPo78ynUWEPe8D77QNToQOw0vHUnNS827NZeF5r5StG0qJ1wifw85K9S
 xTerkloMNjTTUcWShnFNFPu8AoJBQXBGrH9YBxcEAwf3C+1acbC84sVZ/GWuzHzsz7If
 G3M9YPu2xZq1wwCh9Cyfhs4gfG1Fj9ql30lgi5N9fw91cHISo6gB0rpu9hCKoD1WwEDm
 6ic2zO6eSNe4tIbMuVtKPTgmYJgjlwvSgnOK+Fcy0Wmx7kfVbsPOWHG0LrtNqaHPMM3k
 3CEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796651233; x=1797256033;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
 b=LDNGeF98DNAljWu2DNtqRrE31L9baSx6GC8h8iOfW3u6s/3++GH7rJukuyQ2OAZ0CQ
 7IgI3FRZ29snDsRnV2Q77YXOlxqFGZsLDoIOU1QrO5X6B3VLUFwp8EPNlOBK1dz73GkD
 +YldVI8KaBJo1qtO2pH8MRY30pF2jDWh4lhZGkGtVKKrIcEydJmh7ukQ10QmsNjKtj6J
 BqE7tGHKlR/9K4xIRdV0hKxgYKrm7GSqprg6ZZWRXo3oPMshTwSFHq/2yDR/ahAUVR/a
 WnAnThfyMWUZZ9J96kltrs7OxfjCy+TfIlYlDYWbZk/w/OhsR16d8MNxQUxouPOjLFmn
 RQdw==
X-Forwarded-Encrypted: i=1;
 AL+hErHqMQFAMaBOwswQTc1tpZ+nGmZUErD7dqDq+fvhvXJFdZXP0sTfPfcGf6QU8dK2YtmB9CPrxmfv3LQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF3/zecIEVev2EXX4wtGy1rvkFLtjL1jepSSp9W0utfml9DMQ8o
 B1t8p7GTsRoy02jAQZOWLAQfSwuEqLyf+Q8E1befyIsJpKiiIM241Y5b
X-Gm-Gg: AZFdTZfQWwyndbw+RqnHSqRIdrAnyI4d8nDJn+XHQozyf2xK7LjPwhP9LcpDw7+YzBm
 OWa5UOqKjkd2KJdcBPGSwRqy/2VVZqahP+ewu6leWJNYHdtxxbmdaZZW2GGci7l6kj1BHdMu6Jk
 YZZ6rciQaQDHn26R7hmkDBQ2Gvuoqk3uHqwfYF1OIcOThtE4lLpueGhTeUlGmzcPcC7Tz5kSrxD
 dke0xco+36GJM3Wlk7okofYtJ6GtM8+xD02A1l4Uf5U+YJRRfHylosDttfbLsNEev6N9+ReZSEO
 yrHtHYTfXcMcGOZ9y3lQeK4KVaiUH/C1Cr3nlSDCkzQ0zQ3YT8eRwP3C3ayIRzKwFjqMTTWbZa8
 yjF/cf59MOoU6XYFwYLbtkf4pA81RyI9LlxXULRYy9B7WMxhfF+wRnAA4H7WNtVXCuQnoXz8bDX
 3d1QJb11JWeXgNJetOT1LXb+HLt7OBrZRcjmZeh2EliB5gyz/PnU71GzS3Ty81ZpVFcadcyD4nR
 tyNOfFovVJShsPMVbqibpeTCU39sQsCURmDLrI15Qn2QkxEftlnZ+oO9/obiRBvfR7tok/8YWwj
 2ZUMQE2WpjopCnsQ2CGPxyV0MCgL285VxO4uOqjsTz7tTfTYDCmM67VKMM21emaE2cWXlalmI5n
 wXgCufcFcWiuFCYofmfUuqiXG
X-Received: by 2002:a17:903:2f85:b0:2f0:4ebf:84e3 with SMTP id
 d9443c01a7336-2f1ba25a6afmr103227695ad.60.1796651233403; 
 Mon, 07 Dec 2026 05:47:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1e21ba94csm40286235ad.41.2026.12.07.05.46.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:47:12 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Deborah Brouwer <deborah.brouwer@collabora.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 llvm@lists.linux.dev
Subject: [PATCH] drm/tyr: retain slot data when activation fails
Date: Mon,  7 Dec 2026 21:46:53 +0800
Message-ID: <20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261207-emailbox-review-0005-a0640523a1d5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SlotManager::activate_slot() drops the supplied slot data when the
activation callback returns an error. The callback can have programmed
hardware before failing. In particular, AddressSpaceManager::as_enable()
writes the page-table address before issuing UPDATE, which can time out.
Dropping the last Arc<VmAsData> then releases a page table that hardware
may still reference.

Keep the slot data in a faulted slot when activation fails and exclude
that slot from subsequent allocations. Leave the seat unassigned so a
retry cannot bypass the activation callback. This extends the resource
retention already used for failed evictions to failed activations.

Faulted slots remain unavailable for the lifetime of the slot manager.
Recovering them requires hardware recovery support.

Fixes: ae047468e047 ("drm/tyr: add Memory Management Unit (MMU) support")
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0005

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

Host tests using slot.rs reproduce resource loss on the baseline and
check retention, retries, allocation and eviction after the fix.
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  8 ++++----
 drivers/gpu/drm/tyr/slot.rs              | 27 ++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..cadf400d2f19 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -135,10 +135,10 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
         Ok(AddressSpaceConfig {
             transcfg,
             // SAFETY: The SlotManager holds an `Arc<VmAsData>` as SlotData while this
-            // TTBR is programmed and stores that Arc in the active slot before
-            // returning. Eviction flushes and disables the slot before releasing
-            // the Arc; if eviction fails, the slot retains it. Therefore the page
-            // table cannot be dropped while the GPU is using it.
+            // TTBR is programmed and retains that Arc in an active or faulted slot
+            // before returning. Successful eviction flushes and disables the slot
+            // before releasing the Arc. Failed activation or eviction retains the
+            // Arc, so the page table cannot be dropped while the GPU is using it.
             transtab: unsafe { pt.ttbr() },
             memattr: MEMATTR::from_mair(pt.mair()).into_raw(),
         })
diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
index d194ead53f71..1aa4d220b729 100644
--- a/drivers/gpu/drm/tyr/slot.rs
+++ b/drivers/gpu/drm/tyr/slot.rs
@@ -127,6 +127,12 @@ enum Slot<D> {
 
     /// Slot is idle.
     Idle(SlotInfo<D>),
+
+    /// Activation failed and hardware may still reference the slot data.
+    Faulted {
+        /// Retained until the slot manager is destroyed, as with a failed eviction.
+        _slot_data: D,
+    },
 }
 
 pub(crate) type LockedSeat<T, const MAX_SLOTS: usize> = LockedBy<Seat, SlotManager<T, MAX_SLOTS>>;
@@ -140,6 +146,9 @@ pub(crate) trait SlotOperations<const MAX_SLOTS: usize>: Sized {
     fn seat(slot_data: &Self::SlotData) -> &LockedSeat<Self, MAX_SLOTS>;
 
     /// Called when a slot is being activated for a seat.
+    ///
+    /// On error, the slot is made unavailable and its data is retained until the
+    /// slot manager is destroyed, since hardware may already reference it.
     fn activate(&mut self, _slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
         Ok(())
     }
@@ -214,7 +223,8 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
 
         let mut slot_info = match mem::take(&mut self.slots[slot_idx]) {
             Slot::Active(slot_info) | Slot::Idle(slot_info) => slot_info,
-            Slot::Free => {
+            slot => {
+                self.slots[slot_idx] = slot;
                 *T::seat(slot_data).access_mut(self) = Seat::NoSeat;
                 return Err(EINVAL);
             }
@@ -235,7 +245,14 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
 
     /// Activates a slot for the given seat.
     fn activate_slot(&mut self, slot_idx: usize, slot_data: T::SlotData) -> Result {
-        self.manager.activate(slot_idx, &slot_data)?;
+        if let Err(err) = self.manager.activate(slot_idx, &slot_data) {
+            // The activation callback may have programmed hardware before failing.
+            // Keep its resources alive and prevent reuse of the slot.
+            self.slots[slot_idx] = Slot::Faulted {
+                _slot_data: slot_data,
+            };
+            return Err(err);
+        }
         self.record_active_slot(slot_idx, slot_data);
         Ok(())
     }
@@ -260,7 +277,7 @@ fn allocate_slot(&mut self, slot_data: T::SlotData) -> Result {
                         idle_slot_seqno = slot_info.seqno;
                     }
                 }
-                Slot::Active(_) => (),
+                Slot::Active(_) | Slot::Faulted { .. } => (),
             }
         }
 
@@ -288,8 +305,8 @@ fn idle_slot(&mut self, slot_idx: usize, locked_seat: &LockedSeat<T, MAX_SLOTS>)
             // Preserve an already-idle slot.
             Slot::Idle(slot_info) => Slot::Idle(slot_info),
 
-            // A free slot remains free.
-            Slot::Free => Slot::Free,
+            // Preserve free and faulted slots.
+            slot => slot,
         };
 
         // If the seat was active, make it idle, or keep it idle if it was already idle.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0005-a0640523a1d5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

