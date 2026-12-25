Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055FB606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVRCinoU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE26F10EA63;
	Sun, 27 Dec 2026 17:19:58 +0000 (UTC)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC13810E1DC
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:05:16 +0000 (UTC)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f5a104417eso31444145ad.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798218316; x=1798823116; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
 b=BVRCinoUAXlWsLg3XjRgvD8lYysMl6skEsprjKZQwD+J5RuAvvZ9NgY0+JZJ8vU3lJ
 b1+34gHtehZqo3jxUGVv8Hc6UcPGpnOiMrcVWh35/sk9yC5WZqbI/DY01Wut8QTSw9+j
 seH2Q4/gJlWlBMNMDOqwlh4ZylYHh+OFQrV5A38As975Pte4JSmQ7JneQPEgBqStSQiG
 RUbOGUDYqpASAzp8n/6yhI4dP+fVWb72YeQcG4u0th3u4pOaxPj+3stC33ZvrrnRiVrm
 fsAbcrBuRpaD1rcAGwkl9Svh6jZC2RZziNXpXqSVwCQKQqjVlj2yltXTFlkPu4n6xCpn
 RSLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798218316; x=1798823116;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SdPlotF10tdAyqZ7C4vZfXWxmHJW+fwWrfoEmXQz+kY=;
 b=1PkAFIteRc0CiHEqgvToIH59k+URzEVOtSHPAp5R8FYLNKgBTE42bOBmgekFDYDpVg
 7YNDvBYg1mroXBkTJ/YNvOXKU3bK3iRuvdBCC/XN58P9yfDyCCQUHOqZNQ0PuSYWRWKG
 jDxMGvS9l9i7J4bRuy+WBA2LQ508vybAJzZITSkyM3GEUfTPxbDyNiGlaly7is+Ev6QK
 b3N5ZZW+DowcJ4KWlpeP1LN+S/u0H5W/Ehq5VoJx9znJxsjp3Rot06xvH9LrFSaBV2hf
 kuR3hgi5LkUC5Sp8ViFYbUCh+Ahm3YZusG+xfVP5XI+wwyStHTpWIbJ3CP0CdD3rEXWo
 HmgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEzpzeRxgzW+ocIWfKzHwdx+dMzcZY8tCMyrwjOSHNGRHziOj97y9IdLa7R1wufz1lIfI3wCPHkRa8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH9BvD2Hyu4uIGti+IBDbrVM3KLUZoZ4ekjpQUpWzdiqTsMM3VO
 Cdc1+KBBkIy72If+GufdXVBnKqN5BDIAqpzz6JQGytKYLUxmNn1gdEUl
X-Gm-Gg: AZFdTZeH2a7/LZ1qPU9zc3OETtkAK/0q/QuAAVzEpJ5uyDxZvrWyNjRVt0OtJ6PZWSo
 FAPVgbrqoetO0ymia+Ra4vGz1TbMp7TVFOUyYnxfvTZuBE1dRwQaexTdgre3sL84aPEiWurq6ju
 LLBwu+OYfC25d/3f0wguqmp7I7Lo9UFkS2GL8A3ihyQpCyh71DEdQFytloRpmmZMgTK6bi5H5jZ
 +wo4/1tLAVx92ZBrRl2+AbRXp51ARZnek6U49urwQkCjkttAw1NDZVHuBc+WT35GkHZotTswOfc
 Zrqp5tSGU/pfRZ8v3iJETjLhi78oMBAy2fAZNU5rIqCz40a7WoEsMed3ALvs6kderu0P1+A/itJ
 jZNaqkt2yVAwEYvFQ74MtY26YV8tCDQN9m8V2wbmKV+kPRnAd0Q0muUbcYAExyWqtkvrCk+6VQ5
 Ry0ZGWVvacmh2tHLG/niYfWppML3LgEr8hv41iz4TozGOXSLvp3D3GVAgz9J9Uo0KzKW1HHC1k7
 KIYQSyRRvUbrWuAzuW8SSwqqUvKXcNHceBfgm7Sy474vx5q2EBssfeyJlFXjVGnPmftFWJN3SO7
 +Wo/OQSPeGXq50mJUeLHm6CSF4SNm2BcaTfcQRYs+6HEaVlDhllJ5htUcQNkHl/SO0cfJBEehjZ
 M21WO
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id
 d9443c01a7336-2f76588b4a2mr91109865ad.11.1798218316192; 
 Fri, 25 Dec 2026 09:05:16 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f72aa4b2aesm113069465ad.36.2026.12.25.09.04.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:05:15 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com,
 tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 lyude.paul@maintainer.cc, gregkh@linuxfoundation.org,
 abdiel.janulgue@gmail.com, christian.koenig@amd.com,
 igor.korotin@linux.dev, johan@kernel.org, liam@infradead.org,
 phasta@kernel.org, rafael@kernel.org, robin.murphy@arm.com,
 sumits@kernel.org, dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev, linaro-mm-sig@lists.linaro.org,
 linux-block@vger.kernel.org, linux-media@vger.kernel.org,
 linux-mm@kvack.org, Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Subject: [PATCH v2 2/2] rust: docs: pluralize rustdoc section headers
Date: Fri, 25 Dec 2026 22:04:25 +0500
Message-ID: <20261225170425.89314-2-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
References: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the preferred plural section names `# Examples` and `# Invariants` in
Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1110
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/debugfs/file_ops.rs  | 2 +-
 rust/kernel/dma_buf/dma_fence.rs | 2 +-
 rust/kernel/i2c.rs               | 2 +-
 rust/kernel/io.rs                | 2 +-
 rust/kernel/page.rs              | 2 +-
 rust/kernel/sync/set_once.rs     | 2 +-
 rust/kernel/uaccess.rs           | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/debugfs/file_ops.rs b/rust/kernel/debugfs/file_ops.rs
index 47acc48..7a863aa 100644
--- a/rust/kernel/debugfs/file_ops.rs
+++ b/rust/kernel/debugfs/file_ops.rs
@@ -20,7 +20,7 @@ use crate::{
 
 use core::marker::PhantomData;
 
-/// # Invariant
+/// # Invariants
 ///
 /// `FileOps<T>` will always contain an `operations` which is safe to use for a file backed
 /// off an inode which has a pointer to a `T` in its private data that is safe to convert
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index d396355..9c1b6b2 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -275,7 +275,7 @@ impl<T> From<AllocError> for CallbackError<T> {
 ///
 /// When the fence signals, the callback will be invoked.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```rust
 /// use kernel::dma_buf::FenceCallback;
diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b15e73b..047a98b 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -237,7 +237,7 @@ macro_rules! module_i2c_driver {
 ///
 /// Drivers must implement this trait in order to get a i2c driver registered.
 ///
-/// # Example
+/// # Examples
 ///
 ///```
 /// # use kernel::{acpi, bindings, device::Core, i2c, of};
diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index 1dae2dc..fbf17e8 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -1232,7 +1232,7 @@ impl<'a, T: IoBase<'a>> Io<'a> for T {}
 
 /// A view of memory-mapped I/O region.
 ///
-/// # Invariant
+/// # Invariants
 ///
 /// `ptr` points to a valid and aligned memory-mapped I/O region for the duration lifetime `'a`.
 pub struct Mmio<'a, T: ?Sized> {
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 1c0796e..ab1562c 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -70,7 +70,7 @@ pub const fn page_align(addr: usize) -> Option<usize> {
 /// This type provides a borrowed version of a [`Page`] that is owned by some other entity, e.g. a
 /// [`Vmalloc`] allocation such as [`VBox`].
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::{bindings, prelude::*};
diff --git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs
index 139cef0..7bb6796 100644
--- a/rust/kernel/sync/set_once.rs
+++ b/rust/kernel/sync/set_once.rs
@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell, mem::MaybeUninit};
 /// - `init == 2` if and only if `value` is initialized and valid for shared
 ///   access.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::sync::SetOnce;
diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index 9c79309..e4b8267 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -559,7 +559,7 @@ impl UserSliceWriter {
     /// Note: The memory may be concurrently modified by hardware (e.g., DMA). In such cases,
     /// the copied data may be inconsistent, but this does not cause undefined behavior.
     ///
-    /// # Example
+    /// # Examples
     ///
     /// Copy the first 256 bytes of a DMA coherent allocation into a userspace buffer:
     ///
-- 
2.98.0

