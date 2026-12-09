Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA18B606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rq4O9529
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41270112002;
	Wed,  9 Dec 2026 07:59:11 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 370BE10E110
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:59:05 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8e292a53ff5so392237b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796803145; x=1797407945; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
 b=rq4O9529rebtsKHzHwgrp39KdS0WEFUddD+JHzVqH9EAepb8GhjQ7TZXWThbuL+Ijl
 CbFE+Ws0a/tKv1p8zqWBi8B/SFhfZq/7OPozA0dGeO1TQnW+11NcTy2U4DEJvIVsKNui
 siKYB8C3Dq3sYVfBg847YIUxpcElHvh3DrIHjrg7SIXN2MuOp4oGYeCoKXv7EPhl34At
 LDP7ucfAk3r436929zeknd67lj+HqRaFJxOaGZvhzmVDSdm33KRQxPDoCMAFww1QMiU7
 2zr37mgZBr+/49I1MRiCjEPfxGzwrXrdX/Sgf/BcXOuEJgNGiU4hbd7NxPauYriaJ/rg
 zLsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796803145; x=1797407945;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
 b=UYHE6UQbiuRJxMeKLRrMC/RgqRNySOYAQ1NDR1+RUTCTj55yfU8x9FdnqMcm5l1iYo
 Tqk4PWYn4shBfT/+PNotifblZHESs/6hOKjwJ++Grcz7/HcaE9NmRb8t/xZWVnP6Czgb
 EnJeWQj3RShMcAYKpR1IVp5uiy16OSwPSje+6p+FkbxxayX5Yv0+kqtChcX96XSHtdG6
 l/UWfPudl51bdT6Blcy957NbET5O8CbmXMBfecn43AxMXp16/Aa6sccw/5WTVGst7GDr
 k6JDek9Zds+RSZE/eJy6jfv3GX8GSHgbgz1/gZHRl8zX04xId7O03XfTCyAB+SSj6j3F
 mblw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGPkpTKgUjEoI/Y4QG14IbONnJqeHmsTTAF3DYoIv7E4rtxPyBs3OPAZ7JSWryoPRxnEykDAcVqWI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHkRzcWarsNUDBA+xDIKfyuXHUVbnTPTYWBazt9pDl286Qe8fc
 Ihlxarql8z8FcsB47FzozANBJk1KTZyUYgPpz29NmFfRGFjiJgrs7Oma
X-Gm-Gg: AZFdTZcAY3QHlXip1ZQy+d0QkXWQvP23X01xidCUAEluXO1mP/EZcnN9/Vgz1kO0bI6
 bLZmDHtYYR/iQgdc6oEhNYz6nI2dWpswmuiyIgdgJNemp5DOD5x4toxX8RodE3zTY3h5xEB/5qd
 JcTErUay5AjHEqLlowic8RhLenRHP5hGO/ssKn9ldQSGQkN9+SX0dftRldV06jkEdeSNj7Ck75h
 +WEl9HLZnXN4KRH3CDhe9g37iUBjG/lEp/2XzVsc8675+e04Qhy0kovjRlyYA/bXE8pkN7uVN3R
 GpSjli6h3+Ro80/peCQGYdASzbWzuypxpxovMr1BiiN4T3eHBNhbwfqe6OTJObcgoZN2HxV3Ca0
 7ZunUAjSRm/NPeRaIF2hdiYqmUKC9MW0wUPckdtuDBrbQV38wBVTxQYAbySHPJYpC8SdSbQYA/h
 V5E8FdesbBVOKAZhO/ml3I47uG7QvdOt1+iKur4kAG6dciaXcDDecgsPcHwht4YMlO7rUSsSMAK
 m2qCbPvVEnqe4oxUrhqVcGdfgjjfY6mQw4gPOBrYK6ISYDSZNepgipB6r43vSXrwsaIVKivKCfU
 h2v1jAhuTsbrcwD7j334n3J8iumVKPe+RSv8LDnJEBaPzg2fo8GiydSdk55gGmymKVRj1Zv8vhZ
 ra8uxd9dFgOAOncwTVZPjpuwX
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id
 98e67ed59e1d1-3b86f6ebdd2mr2281601a91.24.1796803144556; 
 Tue, 08 Dec 2026 23:59:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884ca7feasm986884a91.12.2026.12.08.23.58.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:59:04 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>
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
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 llvm@lists.linux.dev
Subject: [PATCH v2] drm/tyr: stop polling AS slots after a command timeout
Date: Wed,  9 Dec 2026 15:58:48 +0800
Message-ID: <20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261207-emailbox-review-0008-8a3b667d648b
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

An AS command that leaves AS_STATUS active causes every subsequent
command to wait for the full 10 ms polling timeout. Tyr currently has
no reset support to recover a stuck command.

Remember slots whose readiness poll returned ETIMEDOUT. On a subsequent
wait, read STATUS once and return EIO if the slot is still active.
Clear the timeout bit once the slot becomes idle so that a late command
completion does not permanently prevent later commands or teardown.
Also recheck STATUS after a polling timeout before recording the fault,
since the task may have been preempted after its last register read.

Check readiness before writing the AS configuration or LOCKADDR
registers. This prevents a retry from overwriting parameters while an
earlier command is still active. Validate the slot before accessing
registers or shifting the timeout mask, and preserve non-timeout errors.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0008

Changes in v2:
- Check readiness before configuration and LOCKADDR register writes.
- Recheck a timed-out slot once, and clear the bit when it becomes idle.
- Recheck STATUS at the polling deadline before recording a timeout.

v1: https://lore.kernel.org/all/20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com/

Build-tested rust/kernel.o and drivers/gpu/drm/tyr/tyr.o with LLVM=1
and CLIPPY=1 on Linux v7.4-rc5 (fe6ff8d5d675).
Ten host tests extracted the actual AS methods and replaced MMIO and
polling with controlled inputs. They cover parameter writes after a
fault, late completion, recovered and stuck slots, invalid indices,
register errors, normal commands, and slot isolation. All ten pass
with v2.
---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..d3ae28d12a03 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -148,6 +148,9 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots whose last readiness poll timed out.
+    as_fault: u32,
+
     /// Parent device used for logging.
     dev: &'drm Device<Bound>,
 
@@ -177,6 +180,7 @@ pub(super) fn new(
             return Err(EINVAL);
         }
         Ok(Self {
+            as_fault: 0,
             dev,
             iomem,
             as_present,
@@ -215,16 +219,43 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Waits for an AS slot to become ready (not active).
     ///
     /// Returns an error if polling times out after 10ms or if register access fails.
-    fn as_wait_ready(&self, as_nr: usize) -> Result {
+    /// A slot that previously timed out is checked once and returns [`EIO`] while
+    /// it is still active. If it has become idle, its timeout state is cleared.
+    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
+        self.validate_as_slot(as_nr)?;
         let io = &*self.iomem;
-        let op = || {
+        let read_status = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
             Ok(io.read(status_reg))
         };
+        let fault_bit = 1 << as_nr;
+        if self.as_fault & fault_bit != 0 {
+            if read_status()?.active_ext() {
+                return Err(EIO);
+            }
+            self.as_fault &= !fault_bit;
+            return Ok(());
+        }
+
         let cond = |status: &STATUS| -> bool { !status.active_ext() };
-        poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10))?;
+        let result = poll::read_poll_timeout(
+            &read_status,
+            cond,
+            Delta::from_micros(50),
+            Delta::from_millis(10),
+        );
 
-        Ok(())
+        if matches!(result, Err(ETIMEDOUT)) {
+            // The slot may have completed while this task was preempted after
+            // the last status read. Check once more before recording a timeout.
+            if !read_status()?.active_ext() {
+                return Ok(());
+            }
+            self.as_fault |= fault_bit;
+            dev_err!(self.dev, "AS {} command timed out", as_nr);
+        }
+
+        result.map(|_| ())
     }
 
     /// Sends a command to an AS slot.
@@ -251,7 +282,7 @@ fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
     fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
         let io = &*self.iomem;
 
@@ -294,7 +325,7 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
     fn as_disable(&mut self, as_nr: usize) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
         // Flush AS before disabling
         self.as_send_cmd_and_wait(as_nr, MmuCommand::FlushMem)?;
@@ -394,6 +425,8 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
         // because log2(32 KiB) = 15.
         let lockaddr_size = lock_region_log2 - 1;
 
+        self.as_wait_ready(as_nr)?;
+
         let io = &*self.iomem;
 
         // The LOCKADDR base field stores address bits 63:12, so remove the low 12 bits

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0008-8a3b667d648b

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

