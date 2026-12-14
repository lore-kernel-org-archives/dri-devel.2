Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE85606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=kSjiJeeG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 436D110FB3C;
	Tue, 15 Dec 2026 00:00:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 602B810FB37
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:00:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 42FF344D24;
 Tue, 15 Dec 2026 00:00:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797292809;
 b=O2rYyIYXU4XXURqsXRXmTzEYAuHa76WOnco5ntPUWaXgR28kyr+3TiwqZFuCUjQx5MHR
 qIp4C+g+TLQVtJtEMN71n/vmUCI53zw5st/vFZ4jT9ft3UYPpv0HJs0MBq1iFBxGor40t
 QBbmrsDHcUAL8AIvrCILmlukKbQGUXC5tXmRPHvv6NF1Qjn4SCilrjfBVrH27d47/zqDr
 nVjOFp0U1OpEetpwshCtkoBgqwi/dZzAKznInOBMk0gG9hvnLUSLS9wSwFl3pALeSkyOp
 xpSk9ttDGjGalskmR8JxLKfA/CGxIT5WtXW9POE1tploZGmsNxbnegcaYLmzvHnVnDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797292809;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
 bh=UGXcm2MzSJiJx4qoKvEUsw6bjtj7FON9JhceBXXSbNU=;
 b=OrQVMFucWoqZOFywEllbF4/8E3ZaTMtUp6F/GOLFRBo32tqupDl3XWbMzY4qG5Gizvxa
 hnumIUPDk3OlyyD8HgqSP6YrHmkRJZRrPIZiV334lVVmstL95hSydJHpxwagrpgTaka28
 BtvZHqDgzZW2obmoEDXgqa5oyKBzbx2WX7pKn8Yv0XnqQnrsJiqKHfgDIS9v2xW/5zKP8
 KZ9rueApdHaWCQntS0kiAlttHoQNsCu3akZ1Mg8rgh3IARvVcd4S3z4NAJmkHj61R+log
 lFS3kqQZ+gqqajWyCFb4k9cZlFZ8oFHT1MtH+Po/Q04dQRJPKR4Vb5K3UnjVaH+/XqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 34E6A1F0156B;
 Tue, 15 Dec 2026 00:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
 t=1797292809; bh=UGXcm2MzSJiJx4qoKvEUsw6bjtj7FON9JhceBXXSbNU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=kSjiJeeGHhpx14uzJWglBypduaMvFK7Hi1ylen5kLIvpmQYluKm1nrFAlROx5621C
 kCPAlsK95B6jc4q947ttpGMhuiTtrsIDJL2kkO2W+mOUvPwYevi2UkpDhE3rvJ2u8I
 ZksMCmkuKtpqgDdb2FjOKs9pLbut15HsQPNVC2Ao=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D7FDC53E1E;
 Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
From: Alvin Sun <alvin.sun@linux.dev>
Date: Tue, 15 Dec 2026 07:47:49 +0800
Subject: [PATCH v8 6/9] drm/tyr: add BO creation and lookup helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-tyr-ioctls-v8-6-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
In-Reply-To: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: Sami Tolvanen <samitolvanen@google.com>, rust-for-linux@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797292802; l=3238;
 i=alvin.sun@linux.dev; s=20260317; h=from:subject:message-id;
 bh=vERolSI35kgVm1BoRnQzBcGEtyg8Bnqv/sP14bgE8eY=;
 b=HKjLb3ciWGfur07Lc4IC9KkGu268v91RI4TRUkl4X2PAaywBsooPFftdtvca4++rYVPHuFmWt
 9lUVVn1g4imAsjrjRY0T2DNoUGaCv5CEGwdyHL86tdpYwLwx3g0yiMf
X-Developer-Key: i=alvin.sun@linux.dev; a=ed25519;
 pk=CHcwQp8GSoj25V/L1ZWNSQjWp9eSIb0s9LKr0Nm3WuE=
X-Endpoint-Received: by B4 Relay for alvin.sun@linux.dev/20260317 with
 auth_id=684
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add helpers for the BO ioctls: new_object() creates a GEM object with
the size aligned up to PAGE_SIZE, and lookup_handle() resolves a handle
for a DRM file.

new_object() fetches the sg_table immediately after allocation, which
makes the DMA API flush the stale zero lines left by page zeroing
before they can clobber write-combine data on eviction. Add a getter
for the creation flags, which BO_MMAP_OFFSET uses.

Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
---
 drivers/gpu/drm/tyr/gem.rs | 57 ++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index a1840ae810946..a4ee354cf3945 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -7,10 +7,16 @@
 use core::ops::Range;
 
 use kernel::{
+    device::{
+        Bound,
+        Device, //
+    },
     drm::gem::{
         self,
-        shmem, //
+        shmem,
+        BaseObject, //
     },
+    page::PAGE_SIZE,
     prelude::*,
     sync::aref::ARef, //
 };
@@ -20,6 +26,7 @@
         TyrDrmDevice,
         TyrDrmDriver, //
     },
+    file::TyrDrmFile,
     vm::{
         Vm,
         VmMapFlags, //
@@ -32,6 +39,14 @@ pub(crate) struct BoData {
     flags: u32,
 }
 
+impl BoData {
+    /// Returns the flags the BO was created with.
+    #[expect(dead_code)]
+    pub(crate) fn flags(&self) -> u32 {
+        self.flags
+    }
+}
+
 /// Provides a way to pass arguments when creating BoData
 /// as required by the gem::DriverObject trait.
 pub(crate) struct BoCreateArgs {
@@ -54,11 +69,49 @@ fn create_imported(_dev: &TyrDrmDevice, _size: usize) -> impl PinInit<Self, Erro
 /// Type alias for Tyr GEM buffer objects.
 pub(crate) type Bo = gem::shmem::Object<BoData>;
 
+/// Create a new GEM buffer object.
+#[expect(dead_code)]
+pub(crate) fn new_object(
+    ddev: &TyrDrmDevice,
+    pdev: &Device<Bound>,
+    size: usize,
+    flags: u32,
+) -> Result<ARef<Bo>> {
+    if size == 0 {
+        return Err(EINVAL);
+    }
+
+    let aligned_size = size.checked_next_multiple_of(PAGE_SIZE).ok_or(EINVAL)?;
+
+    let bo = Bo::new(
+        ddev,
+        aligned_size,
+        shmem::ObjectConfig {
+            map_wc: true,
+            parent_resv_obj: None,
+        },
+        BoCreateArgs { flags },
+    )?;
+
+    // The pages are zeroed through write-back mappings, leaving stale zero
+    // lines in the CPU caches; a later eviction would clobber write-combine
+    // data. sg_table() lets the DMA API clean them on non-coherent devices.
+    bo.sg_table(pdev)?;
+
+    Ok(bo)
+}
+
+/// Look up a GEM object by handle for a DRM file.
+#[expect(dead_code)]
+pub(crate) fn lookup_handle(file: &TyrDrmFile, handle: u32) -> Result<ARef<Bo>> {
+    Bo::lookup_handle(file, handle)
+}
+
 /// Creates a dummy GEM object to serve as the root of a GPUVM.
 pub(crate) fn new_dummy_object(ddev: &TyrDrmDevice) -> Result<ARef<Bo>> {
     let bo = Bo::new(
         ddev,
-        4096,
+        PAGE_SIZE,
         shmem::ObjectConfig {
             map_wc: true,
             parent_resv_obj: None,

-- 
2.43.0


