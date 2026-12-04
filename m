Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10EC606A32F
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltJXiRoK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D08BB112D36;
	Fri,  4 Dec 2026 07:59:59 +0000 (UTC)
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com
 [209.85.219.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1FD410E41E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 03:48:41 +0000 (UTC)
Received: by mail-qv1-f49.google.com with SMTP id
 6a1803df08f44-9213eb1f3a7so3568566d6.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 19:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796356121; x=1796960921; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DIimMg0D4x49oVslfs0fxTX6L2UwEJWWVYdGF90ZKRE=;
 b=ltJXiRoKZSYw6Oi65tlMTnaJRttEWm6aST79R8gkpnYwniz6oM+5KJa5o/5U8+sQtd
 y99uPBZbcXp1TwecKlREPMVGdwg87/s2P2S9+uB/oIfw+9SMXKGYzmO+LHslc6j26hKH
 3/Q1skYIE1Eb3FxVeIFm4zotlNe8S/jTuY+tvW6918055ebw3+g8NuQ4W37PK/6vQjQD
 gLM1abzpqSVV0KkBlXFaAyI/snqMkUfhtZ4oEFfnF0vQOoD7Y7/E34FaSCReGqoUcsIr
 G+hJrVrUZ3l3ylshL+4H/g/irLuqWde5/b6//7/1k93Pot8sWEXt0dDNx/F37U33WGAd
 Ohog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796356121; x=1796960921;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DIimMg0D4x49oVslfs0fxTX6L2UwEJWWVYdGF90ZKRE=;
 b=ssbAkhdBJQthRHeiW4egRS6hTiovopQQaAPwZ9NCGczbz/KBjP5vg16SfnHmIRZ5Li
 YIzO7L0A9f+m35swUZFhHDYrTXqBVastp0TBJkNK9GCjsyYiA1y7kOlkPR5z9LHzGaCI
 tm6xzDDM7i7jwCiOophrhssnnQA9cQ3DDfgOmTb1befinWynBVzZNfW6zU9lyMpTcpB5
 FoiQ0wy0hCOlckAy2W0zTgCnZwC4F7Xx4tRsijx2EiHaxNDEQEVG1fY9+TaW3LbjgcJN
 4hVHl5lhWsGBo2M9IwjGTGDZ5frkTi9vkTBoA4FA9UuuSLuNoZyb6hd0HmQtNpjtYjq/
 2iig==
X-Forwarded-Encrypted: i=1;
 AL+hErHsbpBs6wKpQEsLjS9rS4UXEXDzkMycfgqiQ+5i97FIg7aRJ52YTv/d1vKi8Yd1RT0OKil5AXTT268=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8kIgFs/0llRgP9/feDCwlEhgB2pU9ix6KyJFbeWVzRSxVEof2p
 kyveBaYJ4OI7lWp26aiC3KRuzuEBHp+nmDAfM7e3q3Mi4l06ZHaJHifR
X-Gm-Gg: AZFdTZfLCw8IAsMuJ0n8WetyVrMJEn50/nNzLPgIFJtMQMscBJvxDHWQS+zumEU72Qz
 6zvk8AdOJ9LYjHoiNNL2AhEdhPqz4xo0Uhc5lXpbaAjHWbMLVLtFhtR7Dp5SeAJ22arIvI3yWED
 upiIHzh2WxaDmT/BDTmzdQCdHfnaiUt5Jk983pGT04WG/iBN+123ErSLa3rXjEmjA57r1v8XPsl
 AUdQlv9OIXBzvKyeP/EyLSqe9F6kB3fygQ/kgtikIVRQDjszaSO9sXXkHc1ia2lzqFYZ/obvcMQ
 IIokL8n7e2UB5MZ2B2ZfIpub6HP/TcNboAt4MZCsE8QY9/wQzZMAKajKlseTSywdEuDmDlwYnva
 8igrS31081JKyG4k3OVuh/+I6MSGh5fFC/T8teBo44uubbQ/bPgL4zkXXC1Z+ZC6kCVrCi7FLWx
 nl9MQs/UqWlqdlMVV9cqcy9Fyt2mW3tRf5Jy0NahgGlCTSCAheAugMHiA0gKtgZ0abAZghvxS+C
 gKWKQr+IzyHwNMjIPcaoXaMN/OwWMP2e7mhZjbE0ZpMVUnOJ6U84bPhLvt18yAZhHEujrzLzk76
 21d1qIAleXU71bTFnCAazQ6CnoYE67Q40C3+Ca/K4DjwILdBmhNxvi5r4aYPISemSlJtTLgpGDl
 v1m1iwrPplrt6CbUaAd0MINYs9pGDrXF7gurZcRuEZpAvfg==
X-Received: by 2002:a05:6214:3d9b:b0:921:3a0b:673f with SMTP id
 6a1803df08f44-921e23b0874mr11363916d6.7.1796356120719; 
 Thu, 03 Dec 2026 19:48:40 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com.
 [64.98.249.166]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05627a5sm12766766d6.10.2026.12.03.19.48.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 19:48:40 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: ojeda@kernel.org, acourbot@nvidia.com, gary@garyguo.net,
 Boming Kong <michaelkongboming@gmail.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Yury Norov <yury.norov@gmail.com>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jakub Kicinski <kuba@kernel.org>, Alex Deucher <alexander.deucher@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jens Axboe <axboe@kernel.dk>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
Subject: [PATCH v2] rust: bitfield: implement compile-time bitfield! overlap
 check
Date: Thu,  3 Dec 2026 22:48:27 -0500
Message-ID: <20261204034830.117532-1-michaelkongboming@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

This commit implemented compile-time bitfield! overlapping check to avoid
unintended overlaps between fields within a bitfield! and cause subtle
driver bug.

This commit also introduce per-field #[allow_overlap] for user to
opt-out overlap checks.

Updated nova-core's MMU ver2.rs PDE and PTE definition to adapt this new
function.

As register! builds upon bitfield!, it inherits overlap checking without
requiring changes to it's own implementation

Previous discussion: https://lore.kernel.org/rust-for-linux/20261130081359.158313-1-michaelkongboming@gmail.com/

Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
---

Changes in v2:
- Enable overlap checking by default.
- Introduce per-field #[allow_overlap]
- Update affected nova-core mmu v2 definitions and existing tests.
- Drop the separate register! patch, as register! now inherits
  overlap checking from bitfield!.

Note: overlapping fields without #[allow_overlap] would fail to compile
as intended, but KUnit cannot reveal this case so I verified it
manually. Is this acceptable or are there any preferred ways to test
this scenario?

 drivers/gpu/nova-core/mm/pagetable/ver2.rs |  2 ++
 rust/kernel/bitfield.rs                    | 38 ++++++++++++++++++++--
 2 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
index d7169a0fcf..59f6f40c88 100644
--- a/drivers/gpu/nova-core/mm/pagetable/ver2.rs
+++ b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
@@ -109,6 +109,7 @@ pub(in crate::mm) struct Pte(u64) {
         /// Atomic operations disabled.
         7:7     atomic_disable;
         /// Frame number for system memory.
+        #[allow_overlap]
         53:8    frame_number_sys => Pfn;
         /// Frame number for video memory.
         32:8    frame_number_vid => Pfn;
@@ -171,6 +172,7 @@ pub(in crate::mm) struct Pde(u64) {
         /// Disable Address Translation Services.
         5:5     no_ats;
         /// Table frame number for system memory.
+        #[allow_overlap]
         53:8    table_frame_sys => Pfn;
         /// Table frame number for video memory.
         32:8    table_frame_vid => Pfn;
diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
index 8d7d781753..fe67cfe9a4 100644
--- a/rust/kernel/bitfield.rs
+++ b/rust/kernel/bitfield.rs
@@ -359,7 +359,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
     // Definitions requiring knowledge of individual fields: private and public field accessors,
     // and `Debug` implementation.
     (@fields $vis:vis $name:ident $storage:ty {
-        $($(#[doc = $doc:expr])* $hi:literal:$lo:literal $field:ident
+        $($(#[$attr:ident $(= $doc:expr)?])* $hi:literal:$lo:literal $field:ident
             $(?=> $try_into_type:ty)?
             $(=> $into_type:ty)?
         ;
@@ -371,7 +371,7 @@ impl $name {
         $(
         $crate::bitfield!(@private_field_accessors $vis $name $storage : $hi:$lo $field);
         $crate::bitfield!(
-            @public_field_accessors $(#[doc = $doc])* $vis $name $storage : $hi:$lo $field
+            @public_field_accessors $($(#[doc = $doc])?)* $vis $name $storage : $hi:$lo $field
             $(?=> $try_into_type)?
             $(=> $into_type)?
         );
@@ -379,6 +379,9 @@ impl $name {
         }
 
         $crate::bitfield!(@debug $name { $($field;)* });
+        $crate::bitfield!(@lohi_chk $name $storage {
+            $($(#[$attr $(= $doc)?])* $field;)*
+        });
     };
 
     // Private field accessors working with the exact `Bounded` type for the field.
@@ -540,6 +543,35 @@ const fn [<__with_ $field>](
         );
     };
 
+    (@allow_overlap doc = $doc:expr) => { false };
+    (@allow_overlap allow_overlap) => { true };
+
+    (@lohi_chk $name:ident $storage:ty {
+        $($(#[$attr:ident $(= $doc:expr)?])* $field:ident;)*
+    }) => {
+        ::kernel::macros::paste!(
+        const _: () = {
+            let masks: &[$storage] = &[
+                $(if false $(|| $crate::bitfield!(@allow_overlap $attr $(= $doc)?))* {
+                    0
+                } else {
+                    $name::[<$field:upper _MASK>]
+                }),*
+            ];
+            let err_msg: &[&str] = &[
+                $(concat!(stringify!($field), " overlaps a previous field")),*
+            ];
+            let mut used: $storage = 0;
+            let mut i = 0;
+            while i < masks.len() {
+                ::core::assert!(used & masks[i] == 0, "{}", err_msg[i]);
+                used |= masks[i];
+                i += 1;
+            }
+        };
+        );
+    };
+
     // `Debug` implementation.
     (@debug $name:ident { $($field:ident;)* }) => {
         impl ::kernel::fmt::Debug for $name {
@@ -637,6 +669,7 @@ struct TestU64(u64) {
         struct TestU16(u16) {
             15:8      field_15_8;
             7:4       field_7_4; // Partial overlap with `field_5_4`.
+            #[allow_overlap]
             5:4       field_5_4 => Priority;
             3:1       field_3_1;
             0:0       field_0;
@@ -645,6 +678,7 @@ struct TestU16(u16) {
 
     bitfield! {
         struct TestU8(u8) {
+            #[allow_overlap]
             7:0       field_7_0; // Full byte overlap.
             7:4       field_7_4;
             3:2       field_3_2;
-- 
2.56.1

