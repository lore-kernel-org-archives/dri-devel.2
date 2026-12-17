Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAA6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 07:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d22HHBKS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBED6112D3B;
	Thu, 17 Dec 2026 07:53:37 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 998BC112D47
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:53:31 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8e1e3569cf9so194875b3a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797494011; x=1798098811; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
 b=d22HHBKSYIk/q68jSs9BLCZyiFb+V72qfPt+m0I8twX3aQz2Ujt7Z2pbb4lcMo05Sl
 P/yhcS87udnvycBDeQeZX3GGQ30H2QawwP01r4m7sIQmk7yRUepnbw03e1inGMiAyS3d
 DL8GO7R+EDDVykPCu/LeMxX3zUw99lRIPmy9jKuVY1lip6hUXi7wyfLow48keDTATnfh
 ercMEGOICW6JOm3Jgkb/84nQj3cHoj9yOH2o/66K3Rrhr0ZkYFZtzFN7TMoPOpagm/sE
 Iz5AiZbatYGcXlNb0zinhjXq42ngEMoVMUb64m0tnADJ0mi46nG+UD6NR12HR7w81XpT
 Jd0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797494011; x=1798098811;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
 b=gW1punx9Bt0FiH7BpBnkvi6kTR2HoG8HP4x9MzRSzQkJ8VHP2sINAy4x0jKT5zY6Gm
 7XIB/6aVqeJdjhYzzyGNSpmTVS5B6V96enlC2s2eSuvQLYjwZXoLuRGRaWaqX/4g0hUv
 irJ6ptN7zKfWosySw9V8VOEVlp7GWnmDDnFHEt/VZe4GFGcHhpsIpV7r6p15iHJD7TKT
 +SYMEQ/9JflsJWqJrcBeneZmgSKn2t4oodybVMWe78MyWk5KklTsFQFZTC18dJzyN71I
 hoGgNDTzluQ/XiEAgbov6fp46IHl8ngacQo94aSxh6Msaooqh5VIoYhkevOoM/117mmE
 Mo4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFY8y1hQmgg5RofFwhcNIYkhEPs4IXOJgBEHDc/GNSdJgzTHH1zgQfYJ8sGtYF+WmgG4pf22rbcric=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEH8UEgeZ7xror5NxNIyvI0MvDH7+WYZlv5L3Kc4G6t/JYbugpI
 LwG1CK+kD17bm7fW5bptVifAl+Dwpdf/IRiFtzEDRMqpS1chAmvkmtD5
X-Gm-Gg: AZFdTZfv6bV4ijmVg1ELG6LficgtQSCy0bn/ajrJ52QFpoMk1YyAwJK+sPrzd6JnfU0
 1+BnowlZ/U1G28c0oKRYd31j5ayRfncaQjiVTRLCfsthqW+wm6rDFed6F51xzJe+I3+F/NwqL06
 LdQOznsu+kI2kPbzJCTHkx1AxGtYtNxYWSPwf2pvSEMvMfY07Jqe9lM5vgMDON7M+KOLlrKnsx0
 6bJDYN38rtsj1/CqW1Cen2XWjG73Fr3CXNBz9daSYaNyWX7r0ySB7UGgoLIcNbechk9rzuCDK6S
 pmpR5IoYCnIirVKLLkCb5OwtIk0mBJPznYgVIpylT+6krdt+v9wXAATh/w3jlR8mAdvEcnLdvUK
 BHw5mbW999LSNQi6MCp+70aOvoSSib+bIuD/IFzktZbZTFayGUC/HqcjPWsZ1MLagi/Xk92aqjN
 NYFA5bf2lDWd8aDkb/ya2LyGos/2E8gpep6N9j0j2XRPj9mGmjbR0EuOiMA6gFiixdPLnn7n56J
 UFTTr2j41me3ByIsmFUrqAN0aYjjy1FwCr1lYS9fhKWSM9ZKiNRPkCaVOqzn1VxYY/CzNN/qHrH
 Q/iB5Mzeriffq7X5bf+X4vl8GO+1q/FovxjoAbJpjQ1CPOw/0463mc6mbVj9vtc/WUCofm5yO6Z
 Ik8xRiX9sQTQZJV0VgBgvYpeK78RuATXuEYtQ29SaFMsy7uI=
X-Received: by 2002:a05:6a00:1f04:b0:8e2:3cd6:4243 with SMTP id
 d2e1a72fcca58-8f21091addbmr774638b3a.22.1797494010955; 
 Wed, 16 Dec 2026 23:53:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.53.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 23:53:30 -0800 (PST)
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
Subject: [PATCH 2/2] drm/tyr: stop polling AS slots after a command timeout
Date: Thu, 17 Dec 2026 15:52:32 +0800
Message-ID: <20261217-batch4-work-v1-2-43f61b22479e@gmail.com>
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

Link: https://lore.kernel.org/all/20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index cadf400d2f19..3522444f3674 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -150,2 +150,5 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots whose last readiness poll timed out.
+    as_fault: u32,
+
     /// Parent device used for logging.
@@ -179,2 +182,3 @@ pub(super) fn new(
         Ok(Self {
+            as_fault: 0,
             dev,
@@ -217,5 +221,8 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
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
@@ -223,6 +230,30 @@ fn as_wait_ready(&self, as_nr: usize) -> Result {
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
@@ -253,3 +284,3 @@ fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
@@ -296,3 +327,3 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
     fn as_disable(&mut self, as_nr: usize) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
@@ -396,2 +427,4 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
 
+        self.as_wait_ready(as_nr)?;
+
         let io = &*self.iomem;

-- 
2.43.0

