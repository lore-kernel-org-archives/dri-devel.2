Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717EA606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4opkw07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C84910EA43;
	Sun, 27 Dec 2026 17:19:53 +0000 (UTC)
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com
 [209.85.215.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E4DA10E076
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:04:51 +0000 (UTC)
Received: by mail-pg1-f178.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so1492174a12.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 09:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798218290; x=1798823090; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
 b=Y4opkw07ZUvXRZ97QYMqDyBKL5YA0Nqv8TYtRCK3U9h2ZOisRU9hI/MG4Pn8JI1KIc
 Gf2+p5JBeP4QP+Nk+ArZ5tAQaG8TRyh+A+pCx0CFH7/0A/vwBBa0eKsDSsy5Unf2fiAR
 gQ+O6iGdR0wyCiGclHdu0CSaxEfTiZe/XyFJKy1esDxisyhFSj8JuxPGnjMeXg2aXJV/
 Owt+cO0NWKkR9JUKApofe5xDuuEPvWz3fD1r1aZNACrM6PvIoECEHadn3pVMS/CBf8e7
 3WprkQi+6yxb4ppf8sPlDQ0AyMoxh9xgx2dbV2ixbaMNLteA3a3IDhAmPsNprGBJ6LLW
 n9ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798218290; x=1798823090;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8CxyS6FcjYdnHeFJjnvXwBCgHB9CaFs41bG4PlG6RVc=;
 b=c4ZfAAx8CykgBYZ7jJlSZpvKDxAMRh2/fQCN7yEz/8OoH2X37Jm+EXQT2B/bOCmyCU
 2XoYIHNp8nDc1LEwdQlJhLCTaN7VhImwzsgLofK0Cmoh4LK7zDLzyGL1AYHI8YwI51yL
 nFUFX/H580+LQKhxzM2FA5jbUTxksGni95DMp5E1/qI1z7VqyUiP6qPj/gy+ZKhmU+oF
 NjtYQkwFcMyc+vt/ghdw9FSCrjQqNPkRZfmcvIgt1T2NoKI9sIp/UkYKiMbvaS+H3GqT
 zxMNPnuxEuWfRbvVX5qXrqdm2M3nKAYaP6HPBIVL+PBoNHGgErb76pD7McPVayweI1nS
 0fkw==
X-Forwarded-Encrypted: i=1;
 AL+hErHYpAlGVjI0nGkRCvvlE6aTuTGwdQFDXK4PRtvf3cucQaK/jjOVY2WljcKK/wnt2S71P4zzqiAZ4sk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJENwbQjGT/m1XXzpVpYsmFZ6uqIbP6SN+NF4u+tQ3OCi2EAO5
 8AJCh2JNeM1VSEDpKWpxeeUVoxP5cYt0akUlyk/J6pR2rRmReUWmZFvB
X-Gm-Gg: AZFdTZdHuIE20oL5y95xwvZ9xXOZaWeh4dxYhYjzkIkbjjyamzWQummMHkScV0SlGzr
 hyqN45/jj36IIdvOzLqKqQEB2T3c4IDtVpX/TGJ2dB3x84rgV0dBK88ddeYd51yP1l/rrcb2p1l
 dEsnQj3e2v6dkwN000mEwY+8c4QaBcWfk/zn0hXp7TzcdQqiJmfnmLTfp6oiOG5WdXAe+U84Mk9
 srsWGzIMC63nIwXI7XK0TpZf5KJWeeCLPA0Mr9hPmU0luGgbslLxRProH991xBgR0Kn85WqAiaz
 l6HXU+ENJL76CGyIt9LCeIV7+UQ5DVfdG+Y0+sEXeUDuu5GyaOyMHiePmCO39SmS6a4zQTfyK2f
 l3tS84UuQupbvfSNp+5y+VIZcyM2kiJRfYJiK0ZrBwY7MGOA7yTcv/fy3jStMdFtgvVRtcABRqO
 UrbcoG4jy6WnCP4t0EAzbuRWE79flaCxDTTLCsG6ePwOnrCNhKyFuDuM1k3QGU2QYBCZceKrHG7
 CaAHieKoDzlL0ls4cPhqxoIOZ6FwRKkHuZDlG0k4CFzoAzhAL5642lkmUV0fZlVdh81aQpv2JLY
 3yx+cTowhoPPbeq6b2/rtYYAEm0BMaX1nJdxjlR+ExqhmBMLdEHi/jITeNOAdmADoSGeyC9SyD/
 VLk0v
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id
 98e67ed59e1d1-3bbbbbd0e86mr10148435a91.67.1798218290591; 
 Fri, 25 Dec 2026 09:04:50 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cbb5sm15394068b3a.38.2026.12.25.09.04.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:04:50 -0800 (PST)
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
Subject: [PATCH v2 1/2] rust: docs: remove consecutive empty rustdoc lines
Date: Fri, 25 Dec 2026 22:04:24 +0500
Message-ID: <20261225170425.89314-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync + FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline", fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {
 
 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into a red-black tree. One
 /// can be obtained by directly allocating it ([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0

