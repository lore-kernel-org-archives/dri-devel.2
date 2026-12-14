Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B2F606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KujxOdK6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 601F510E0E7;
	Mon, 14 Dec 2026 04:29:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA82810E0E7
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:29:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 695274391A;
 Mon, 14 Dec 2026 04:29:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797222540;
 b=DQMMqSvHRbELWKoFImCAqpsk+toxSSjgUAzF5n08hurjixDt+0GI2uEyere8btErvmiA
 PQS7mQpmEo0+uGGX9EdRagJmGX12n4T4gMPhidhDCpiKwEKEx4TZy4Br/gIRdafhr3bl0
 9NIU+YUtCpsmmq42H8xvdbFv43VtbHDMmLFhVXgT6AqybFXqdzSQaee7UGEcxnsbS8/tk
 2bY5HfGy9zQUPoLmFpb2Ak1zlTUvFnahyu9bPgtxaJt0vlmuof9MkZxSH9BtXq8Vlx6is
 6XH3cksjKdcEFGFEH79cJrQauc7HplHyl6iQqnmlrWcjZjDtMc8NaVm4E68WTu7xKyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797222540;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=nSMi44z5OLwh2UqWarZoByFr6Pmm5h1sz9CpeHASuxY=;
 b=tNI7JuHuC3xrUO4He7v6pltGLx7mrb84jmLAsO4CJp19xBwRPcY0H48rGCdH7PWmTDrj
 DfuJBfRaecn7CvCw3a/LSHuLh/qpaCxpP6T/MSJhnNBEOSaivAFc5nfMxQEU6wJydfgQM
 U04mlfORZQ5SLN9VZJOMX5N/EWUMSmPJrr2jc4WpdIaXmy9SHRhQ/Y7vIJ+VvmaLHheVW
 BRgnJsQPaISFhc9lrEXNTicElO1DtPcDnFLDasW6eGNRHWDaz1BlYSzKDl4Sum9ng0aAu
 JvzPonC0JC9L0S9N4T+YtXDvoyzYOTVqlq1oJyksK6iq5FVOxhMKjVOvSUWy87nF4Cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8055F1F01563;
 Mon, 14 Dec 2026 04:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797222540;
 bh=nSMi44z5OLwh2UqWarZoByFr6Pmm5h1sz9CpeHASuxY=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=KujxOdK6lAf3SyJEJ3k5yvzY4iLco9Y0lHiTUPchWrzgyfmzCyX0gk7LCplZAm6E1
 RgkK9NnVHTrGS2Igea+1rczOj05SebDwn/FFfpt52m0jRVx7kNeQSjEeZBMKxtbeGB
 RBItlnR6IDyAxHft/Sxy4zq89ldMl+4gOv4mOsT7/v7pPi4AX1UoWT6M2Tuodem2WV
 ACE/gO/H/gCUy2XjtBc0681twZigIxRaQX0Fm+6xRXJDN2hGGJXcfeXIKZHjrJbQPy
 glf/riRX82YtUHnlGxHWiqQc6Vdg0hO8Dm/UBIuKRnClrDetOcYgnfA5lMFe03imCD
 SgwkkE7jdLCFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EE5F35392E;
 Mon, 14 Dec 2026 04:28:58 +0000 (UTC)
From: Adam Elkerkouri via B4 Relay
 <devnull+adamelkerkouri.protonmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:28:53 -0500
Subject: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTOJLQHBqxAXME5lWLSkA6gQ7
 m6V5Vv8v4NyFFa4ZTtEXkUl+ASTZ0BD55+M8kgGe7GVsaZAH9YO3UuZcOMYKEwfdL0prw2RLWq
 CVE6Rnbz/1/Z+Wpd+ZJp/KziOL0hZdFp3AAAA
X-Change-ID: 20261213-nova-fwsec-zerocopy-fb1579cc238c
To: Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Adam Elkerkouri <adamelkerkouri@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797222538; l=5901;
 i=adamelkerkouri@protonmail.com; s=20261214; h=from:subject:message-id;
 bh=RfS+Aulnz0W2h+ykcFPVD+j6bQI3DQXS+uAJvDYx3Vw=;
 b=uG9wm14YW985MZaYlzOcuJucvReu0publM6kZhTiV5xB9zsSXjhddWUN+BoMHLzZUi3WX6OUS
 cPk9r9apJ8vBFcTueB4orQLLjIU3p7y6b6VjuDf/pVEYpGnHHyqZJ36
X-Developer-Key: i=adamelkerkouri@protonmail.com; a=ed25519;
 pk=JJcwQpNXHVp0TYchOFfkloRHN1eYa1dhGinoWza9tjs=
X-Endpoint-Received: by B4 Relay for adamelkerkouri@protonmail.com/20261214
 with auth_id=1868
X-Original-From: Adam Elkerkouri <adamelkerkouri@protonmail.com>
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
Reply-To: adamelkerkouri@protonmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Adam Elkerkouri <adamelkerkouri@protonmail.com>

Replace the manual `unsafe impl`s of `transmute::{FromBytes, AsBytes}`
with `zerocopy` derives, and switch callers to `ref_from_prefix()` and
`mut_from_prefix()`. This lets the compiler check the layout instead of
relying on `SAFETY` comments. No functional change intended.

Converted using Claude. I have reviewed and compiled, I have not
runtime-tested.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Adam Elkerkouri <adamelkerkouri@protonmail.com>
---
 drivers/gpu/nova-core/firmware/fwsec.rs | 52 ++++++++++-----------------------
 1 file changed, 16 insertions(+), 36 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index db6aa0a70370..3c541aa2e427 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -21,10 +21,11 @@
     },
     num::casts::FromSafeCast,
     prelude::*,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    },
+};
+
+use zerocopy_derive::{
+    Immutable,
+    KnownLayout, //
 };
 
 use crate::{
@@ -51,26 +52,22 @@
 const NVFW_FALCON_APPIF_ID_DMEMMAPPER: u32 = 0x4;
 
 #[repr(C)]
-#[derive(Debug)]
+#[derive(Debug, FromBytes, KnownLayout, Immutable)]
 struct FalconAppifHdrV1 {
     version: u8,
     header_size: u8,
     entry_size: u8,
     entry_count: u8,
 }
-// SAFETY: Any byte sequence is valid for this struct.
-unsafe impl FromBytes for FalconAppifHdrV1 {}
 
 #[repr(C, packed)]
-#[derive(Debug)]
+#[derive(Debug, FromBytes, KnownLayout, Immutable)]
 struct FalconAppifV1 {
     id: u32,
     dmem_base: u32,
 }
-// SAFETY: Any byte sequence is valid for this struct.
-unsafe impl FromBytes for FalconAppifV1 {}
 
-#[derive(Debug)]
+#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
 #[repr(C, packed)]
 struct FalconAppifDmemmapperV3 {
     signature: u32,
@@ -91,12 +88,8 @@ struct FalconAppifDmemmapperV3 {
     ucode_cmd_mask1: u32,
     multi_tgt_tbl: u32,
 }
-// SAFETY: Any byte sequence is valid for this struct.
-unsafe impl FromBytes for FalconAppifDmemmapperV3 {}
-// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
-unsafe impl AsBytes for FalconAppifDmemmapperV3 {}
 
-#[derive(Debug)]
+#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
 #[repr(C, packed)]
 struct ReadVbios {
     ver: u32,
@@ -105,12 +98,8 @@ struct ReadVbios {
     size: u32,
     flags: u32,
 }
-// SAFETY: Any byte sequence is valid for this struct.
-unsafe impl FromBytes for ReadVbios {}
-// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
-unsafe impl AsBytes for ReadVbios {}
 
-#[derive(Debug)]
+#[derive(Debug, FromBytes, IntoBytes, KnownLayout)]
 #[repr(C, packed)]
 struct FrtsRegion {
     ver: u32,
@@ -119,22 +108,15 @@ struct FrtsRegion {
     size: u32,
     ftype: u32,
 }
-// SAFETY: Any byte sequence is valid for this struct.
-unsafe impl FromBytes for FrtsRegion {}
-// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
-unsafe impl AsBytes for FrtsRegion {}
 
 const NVFW_FRTS_CMD_REGION_TYPE_FB: u32 = 2;
 
+#[derive(FromBytes, IntoBytes, KnownLayout)]
 #[repr(C, packed)]
 struct FrtsCmd {
     read_vbios: ReadVbios,
     frts_region: FrtsRegion,
 }
-// SAFETY: Any byte sequence is valid for this struct.
-unsafe impl FromBytes for FrtsCmd {}
-// SAFETY: This struct doesn't contain uninitialized bytes and doesn't have interior mutability.
-unsafe impl AsBytes for FrtsCmd {}
 
 const NVFW_FALCON_APPIF_DMEMMAPPER_CMD_FRTS: u32 = 0x15;
 const NVFW_FALCON_APPIF_DMEMMAPPER_CMD_SB: u32 = 0x19;
@@ -153,11 +135,9 @@ pub(crate) enum FwsecCommand {
 
 /// A single signature that can be patched into a FWSEC image.
 #[repr(transparent)]
+#[derive(FromBytes)]
 pub(crate) struct Bcrt30Rsa3kSignature([u8; BCRT30_RSA3K_SIG_SIZE]);
 
-/// SAFETY: A signature is just an array of bytes.
-unsafe impl FromBytes for Bcrt30Rsa3kSignature {}
-
 impl From<[u8; BCRT30_RSA3K_SIG_SIZE]> for Bcrt30Rsa3kSignature {
     fn from(sig: [u8; BCRT30_RSA3K_SIG_SIZE]) -> Self {
         Self(sig)
@@ -238,7 +218,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
 
         let hdr = ucode
             .get(hdr_offset..)
-            .and_then(FalconAppifHdrV1::from_bytes_prefix)
+            .and_then(|b| FalconAppifHdrV1::ref_from_prefix(b).ok())
             .ok_or(EINVAL)?
             .0;
 
@@ -256,7 +236,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
 
             let app = ucode
                 .get(entry_offset..)
-                .and_then(FalconAppifV1::from_bytes_prefix)
+                .and_then(|b| FalconAppifV1::ref_from_prefix(b).ok())
                 .ok_or(EINVAL)?
                 .0;
 
@@ -273,7 +253,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
 
             let dmem_mapper = ucode
                 .get_mut(dmem_mapper_offset..)
-                .and_then(FalconAppifDmemmapperV3::from_bytes_mut_prefix)
+                .and_then(|b| FalconAppifDmemmapperV3::mut_from_prefix(b).ok())
                 .ok_or(EINVAL)?
                 .0;
 
@@ -291,7 +271,7 @@ fn new_fwsec(bios: &Vbios, cmd: FwsecCommand) -> Result<Self> {
 
             let frts_cmd = ucode
                 .get_mut(frts_cmd_offset..)
-                .and_then(FrtsCmd::from_bytes_mut_prefix)
+                .and_then(|b| FrtsCmd::mut_from_prefix(b).ok())
                 .ok_or(EINVAL)?
                 .0;
 

---
base-commit: dafa9218c3bfdef1d86111e4d2c298cb37a1aea3
change-id: 20261213-nova-fwsec-zerocopy-fb1579cc238c

Best regards,
--  
Adam Elkerkouri <adamelkerkouri@protonmail.com>


