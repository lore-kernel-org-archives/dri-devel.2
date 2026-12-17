Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38E1606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pflyk6cO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06B2D112D46;
	Thu, 17 Dec 2026 07:53:21 +0000 (UTC)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CC98112D3B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:53:15 +0000 (UTC)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso218259b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797493995; x=1798098795; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
 b=Pflyk6cOpv3p3L7IqnsAolX5ewjSKd4Dq0bYzppjlTmMI41INOxJW5QjjvyuNQdKCg
 oPZcBCSM6j0QJ6zLUuTFs6gaioEIBc9+X70H3i74tZFdf/H/3xxf/AbaykjCzYsBqvRC
 nShZZsP+BdLkH9CsVt91SSGRcy1z/4SGUJFv4C2eNPSIcB6JMnY5ndz9KQp/l+S+mniq
 bCExdKKE/vM/e93hQrTf35w2OQZeNjYeouhD0dOVdcOkGbHP+fc7RkeGrydoLJtM9kyu
 wjpFNIhpfwNwQ+FO8NLSnVEQPmjvLjIU0X6ZYVc0uKY7rhxiTwdoMMxu4d1sXAdTqPeP
 blOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797493995; x=1798098795;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
 b=SO4U4y5fnVhhvqgAbzcGK1Of2tN47pnqa9XZ0K1XYwwpRIkTi+mx2mj5pSmppAqvlz
 9tgWTOk1UG0FmzwZZq1eMTaTrpGgGMHWN2Pu9k0igLgL7cJ5Mjxgl77eT5o7IecHbpjW
 G9r6BhfzXOtfNme7ufHLyax1QIR2Ws4yhrz98Ih5Ra9cSmGvZlrc2E1iaf1HSfcWCMbZ
 r7oJO1V6LBmg1MBthl0u5CAaybvK9H/QM4+ZhUAv6tn2W/XU3i+LYUodri0R1U+yKCjN
 n4wb3DnEIvLVKliyuqp59+QPeeBLynZAxfw/S48hYp+KlKb0zkTDqZxmz1POafsQcuAH
 jQGA==
X-Forwarded-Encrypted: i=1;
 AL+hErGTNyJ1zdGPvxL/dOZpzwBEVzaUGo9G7ow+wd31ryPk6usBasbU5hz4MxuHcCwiqmWoHL0JGMHq/I4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEnYDoV89QOxo3aUMIwvi0FT+MURSv6aBGk/Fmp1XCNkOTYTfQy
 xnGmqbfzuRxb5aL0740tsSiy3xFs5pQx0fHvxd0vKo84lL6QyrHzXhac
X-Gm-Gg: AZFdTZcoO/D+/PUJhqVqyfDzYo/A9+r3+OVyDEAP4PXIiXKmNEfrsoP/uNK0/VRLuvR
 jBQL645Dhmhj6up6WdUr/1kBxh+GIm8FerhV55LQypxX+Wv6O3h/UWh/9NgXZk0GSzjOQMxLAgg
 XQ3Fv1KeUNKmohU310NOt1momMrwDi8o+iCi4xX/LQZjBiz1mk9Q6v94iilzfKC2O8pRAVVH5EQ
 DlbamXCu+guXDs2cJwi9WlIU3AXK6BCL2Y7G58MpVydByOxXXiSMFxqUPlzyjnPznlfeoIKnGGZ
 cTnWKYRdNVDT5qHf8Kh6xe7sG1BDwyuB9kuvB+J2Ac/qfXA7LaFew49ldGgZqTz3RM3PtDF7FTw
 252QWBa9vJtWhmrPtLQ1Le3zLzs/wAfymt+EYU7YTl1lCytq88ouXIFvd9+p0Co/ShwhXPh1TjZ
 znTrtejldBMoj8FpZdxQ5QUlkbC8qK+1rx9dzyM6Lypw9XgGFnjoitMWlQJDj1qFiJWY7sWsBxk
 UYTrpJ2C6q5NTw0xtouSJFqTrykuEV7qsK6bNoVWsUm5qG0aaHZWKfXyfaKleVel620FtoHAhcF
 gd7fSQdvwszBRgDSjF1Q+ICPIgF5f4/ELGC1w26ZikIvyBpfFauyO06O9lu/oAN0yH+vZFg1cDD
 iXAY4NoDLmyeQl3qJ5r+V/dQy4OdpqCv+dASGC5+xIkd3tcM=
X-Received: by 2002:a05:6a00:28cd:b0:8df:f053:7236 with SMTP id
 d2e1a72fcca58-8f210f22938mr693563b3a.47.1797493994563; 
 Wed, 16 Dec 2026 23:53:14 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.53.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:53:14 -0800 (PST)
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
 llvm@lists.linux.dev, stable@vger.kernel.org
Subject: [PATCH 1/2] drm/tyr: retain slot data when activation fails
Date: Thu, 17 Dec 2026 15:52:31 +0800
Message-ID: <20261217-batch4-work-v1-1-43f61b22479e@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
References: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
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
Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  8 ++++----
 drivers/gpu/drm/tyr/slot.rs              | 27 ++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..cadf400d2f19 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -137,6 +137,6 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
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
diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
index d194ead53f71..1aa4d220b729 100644
--- a/drivers/gpu/drm/tyr/slot.rs
+++ b/drivers/gpu/drm/tyr/slot.rs
@@ -129,2 +129,8 @@ enum Slot<D> {
     Idle(SlotInfo<D>),
+
+    /// Activation failed and hardware may still reference the slot data.
+    Faulted {
+        /// Retained until the slot manager is destroyed, as with a failed eviction.
+        _slot_data: D,
+    },
 }
@@ -142,2 +148,5 @@ pub(crate) trait SlotOperations<const MAX_SLOTS: usize>: Sized {
     /// Called when a slot is being activated for a seat.
+    ///
+    /// On error, the slot is made unavailable and its data is retained until the
+    /// slot manager is destroyed, since hardware may already reference it.
     fn activate(&mut self, _slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
@@ -216,3 +225,4 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
             Slot::Active(slot_info) | Slot::Idle(slot_info) => slot_info,
-            Slot::Free => {
+            slot => {
+                self.slots[slot_idx] = slot;
                 *T::seat(slot_data).access_mut(self) = Seat::NoSeat;
@@ -237,3 +247,10 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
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
@@ -262,3 +279,3 @@ fn allocate_slot(&mut self, slot_data: T::SlotData) -> Result {
                 }
-                Slot::Active(_) => (),
+                Slot::Active(_) | Slot::Faulted { .. } => (),
             }
@@ -290,4 +307,4 @@ fn idle_slot(&mut self, slot_idx: usize, locked_seat: &LockedSeat<T, MAX_SLOTS>)
 
-            // A free slot remains free.
-            Slot::Free => Slot::Free,
+            // Preserve free and faulted slots.
+            slot => slot,
         };

-- 
2.43.0

