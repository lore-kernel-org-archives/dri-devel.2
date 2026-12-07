Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628B1606A685
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3wNAbJ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1419A10FC46;
	Tue,  8 Dec 2026 15:44:29 +0000 (UTC)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88BAD10F37B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:48:11 +0000 (UTC)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so1305014b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796651291; x=1797256091; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
 b=x3wNAbJ8nEXPHTOY6CwzKIE5ddIB0MRnI5pgkmaN/fRNDzK5BWkp/2XLVya097ItXq
 zd0mIbIwGN+wrWSctPBsi856M07V+nRmD8/fA2w6bsynFJttmV8snExHcOhwUXg9+FHz
 R62p3qXYnXJElALYjKaB8W03L872A3q4AL46HWUdrvd4KHHVdBVS012LDR2710X+M6ZS
 1tf0fNbPAApTXjRsufXrv6iw6EtpTjnBrQLMFV7DEvenXQjRkzlcm5e/ZahaN+PhbjlU
 oolnvuSQwCKyT43G4uiu2nxDeHltjzv8pbDNBREQQc9lo1dmd2j3q7DaJViXNbBARcAN
 eQAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796651291; x=1797256091;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
 b=26xa+3dX3TvZAIqshMdzBDWFY3PoLSr3oMFJe1jA2Klx9iopvLwDTOdneqMX3rK7AA
 SIhpSxhAqrwaMhWqH94z3S2cmyGpEMQ5fBqKoQF/yem9GqRoXQzx2JLsclldokPuW9fY
 dkq10y9QsfQKzl02ARWZyi+pVA012lMs81hJ5N9bqZCcD9sNao3mbqbnksrc3zs0k1eD
 q6On88QnJBBQd8d1d3aE5EL81y2Y4SgqJkpgCdgkust0Jcrftg9iFISg1NmTYHEphg9y
 HIfeDf7LtITvEkH1Lb+Cv7YI0MoV10QtP2UHfZDSo5/Dxf1r7DKdMA2lfiGawZoEYT1I
 AL0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHDB75JJqN6LCPaV/wG+AOwU9o0s51uVY0gYSHwtwNzN86AmlS4Q6jTXiSNVUPsjcl4IOxATNBAmww=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFMNJ5bCtZEaHZJWMJ5ZzmCqQd+hSDpUeO9ej/0MMs/IWwgQR1b
 hHf5QWV+altCrZlQlaSjH7NkBsihlNWBoHSytMcYIjwW8H8a3+dc8EW0
X-Gm-Gg: AZFdTZdMg7z4/5sup2aEtSPK/JZjXH5/BnE+6bKIFii3o59Ib9ceK1Nzv0vVsuXn4Hq
 qNr9l1D1JVGckDVx6FZY6jLa1Kk/cwMfTbVIA3HWKj4j/LbmQM6sD6xhRXMP0hjmNOsWb4NmS6O
 u1FgMx+fBrz9ctXzqBI+NP9Pzu40CSYBXgwtQGfvOVQsJUJ1oC4+fHSB+Z7eD9m4puzx6LFwsSe
 jGLgdVXwV/+OeINrdIsfl59BnSLYx2UdNJVRwpJf7SxGglgreJ9cGS2UORCdn7qyCXaH/9ofr1o
 YLWYPhw0t8Hyeq9/8LEdZlatRX7h94LQwAiMMsM8ma6QZYHZbnEf4gemD18xmcvqVdTnLAnxXbb
 ngNr5NC0Y5CBG3GzcDj52WXGSGeig9spyLWsMV0PNRLIhMN0nCfE5Phes2CfXvGc4DNvTry/z2I
 0Si1zBfPLB4nZ14HAVE267KfGYEmcTe3O8qaWQ7OfiZ9tflAMoFyEsZ3o4THs4Bzo4Ki6nY6Def
 LYHdFL6xXgCdU3EmbUcg1fCWNdbyKzXCCqvJveCUelZ9qPXa4mtArskEZIUxK9fxKNRD21Mm60e
 qjhfIuQfjCz/szUQzJ8p7Y9kMI8cxQUfJ/JC13uRW+DfB51geBi8k2ubC5bcUY/56h0F8Lk/nxM
 6Fj3Mqiz1Dut7Zpho/mYQTBe9nkxnYGOOVA+dC7bfgBSZEwY=
X-Received: by 2002:a17:90b:3807:b0:3b5:32db:11b with SMTP id
 98e67ed59e1d1-3b5e0658b61mr10356563a91.22.1796651290724; 
 Mon, 07 Dec 2026 05:48:10 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8df62c4e1ddsm4017804b3a.25.2026.12.07.05.47.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:48:10 -0800 (PST)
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
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 llvm@lists.linux.dev
Subject: [PATCH] drm/tyr: stop polling AS slots after a command timeout
Date: Mon,  7 Dec 2026 21:47:55 +0800
Message-ID: <20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261207-emailbox-review-0008-8a3b667d648b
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

An AS command that leaves AS_STATUS active causes every subsequent
command to wait for the full 10 ms polling timeout. Tyr currently has
no reset support to recover the slot.

Remember slots whose readiness poll returned ETIMEDOUT and return EIO
for subsequent waits on those slots. Validate the slot before accessing
the register or shifting the fault mask, and record only polling
timeouts. Other errors retain their original meaning.

The first timeout is returned unchanged and logged once. A faulted slot
stays unavailable for commands until the address space manager is
destroyed. This limits repeated waits during error handling.
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0008

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..969729818012 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -148,6 +148,9 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots with a command timeout, retained for this manager's lifetime.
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
@@ -215,16 +219,28 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Waits for an AS slot to become ready (not active).
     ///
     /// Returns an error if polling times out after 10ms or if register access fails.
-    fn as_wait_ready(&self, as_nr: usize) -> Result {
+    /// After a timeout, further waits on this slot return [`EIO`].
+    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
+        self.validate_as_slot(as_nr)?;
+        if self.as_fault & (1 << as_nr) != 0 {
+            return Err(EIO);
+        }
+
         let io = &*self.iomem;
         let op = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
             Ok(io.read(status_reg))
         };
         let cond = |status: &STATUS| -> bool { !status.active_ext() };
-        poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10))?;
+        let result =
+            poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10));
 
-        Ok(())
+        if matches!(result, Err(ETIMEDOUT)) {
+            self.as_fault |= 1 << as_nr;
+            dev_err!(self.dev, "AS {} command timed out", as_nr);
+        }
+
+        result.map(|_| ())
     }
 
     /// Sends a command to an AS slot.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0008-8a3b667d648b

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

