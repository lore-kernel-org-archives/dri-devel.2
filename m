Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88427606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBT31gmW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41B70112569;
	Wed, 16 Dec 2026 08:34:56 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BE8F112013
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:06:05 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so8634085e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797347164; x=1797951964; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HilVXUBURp6YSVusyjBYwVESfwJRE+AO+2kG2LTHzG8=;
 b=MBT31gmW7YDIfK76rBPCHDiuOHcapqDktPCrOMsBPtcgREr4WzSlyljhs6zdHu/iuC
 QcNbRWi/Cl54ZhLz6RgxqYrCJSu/vy/vtiBXYhWmOpfK/egO7LypGf1aF0IKZJ/uyls+
 OdRqwuHIiV/CnTKWTZ5BR5l9lDdw/3PpHjCS2pqhNUIK3c3lknW3C0U7fvtXuFQ8eRYy
 11PTP0GoZerAf3EDsqdNrlG/K9na+qotAZev19L31mb6FZP8KNqPhAwSSDD3qo1XBq4B
 HQO+Pf1eLr21bGVVQcL69vZt2NZWDX5N4r9rEPVwmAjv1H9OXQIwvto7W+thCBq2RIhp
 bnXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347164; x=1797951964;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HilVXUBURp6YSVusyjBYwVESfwJRE+AO+2kG2LTHzG8=;
 b=IUqiUX0706o9jxUasnt7ocF+TPB9+U3BlQXOY94w4NuKNYg7ggZFfSgX0l03o3LD4J
 2mvVcQZj0qDuXrS5cJtBMYn573ceDO0GCz1Z/yldqQu+SR3UmgUROLoP4wHgH2IvDrXt
 CAAmy8SWHbAhd1a7qjomohQumx7dp7H2957tSQv2BnVqTk1vlLF6ThSssswnIz6E/0R0
 2JU/q7JLGQEILRJq7fMRe1Q7c5vjYE8LF1SzK6v+46AhmdWwm77HbX9Z53eQyWYfv9Qi
 MFgQUUt/NyXAz+rD9VbM2X48eyw08qdzyw1h4TE5LI1+EEZHTi3OHK4jTiatTI4b+m1E
 IIyA==
X-Forwarded-Encrypted: i=1;
 AL+hErHeLPZHXHJwRYwDdBw3ZBL4muE1xXd88j8W7ZEtzYnvL5rIZZa7le9vWuEr82FQklV7ARD5I2Eq4Bo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEE3T6jCldgcSACN6n+n0j2yCsT4dF+TuCcSGAvSuuoQKzWsS5i
 47oasz20w/7hsVNF/yGAlzIMp0++lZDfA5zHFucngZI9X+Em+x02uTGR
X-Gm-Gg: AZFdTZdqRoyRt1tMnGc1x1iR8OPGGEmmTCOp39t1hVw0iw1GxwHYiTt+vgV2/8Fcxua
 pgsXVBTn56o585z/nCwr1Xp1JZ/3mtAdzfopf9j1F3J4XiYKD1Kf8tr2qM9gcvGLjFCiE5PdVa6
 n27W228wj9SboUTmyQF6+BaX8KAkD46TmCEBZccBs1ZF3zZ51EfFGrn29qi76vu+6m894gi+33q
 9PVNdbvFxSrRKNy9DQ2aMRaEkJYgOayHZEEefTi2pQOdZGSDyJdARPmuzjsyjocQod+ARbJL28x
 QjHc4E/UTYR8iO2I3qimNO8r+U2dQY7xFijVCfSU6FelNZfNIAN4BAsYJAWg5nUqQpmDIO6a8Ny
 vtUh7J0vKZUjg6HoR2Z9lDsg1DejoewR65BurndBJ6O7aXXuTdo4kMTIySeEuORXIq8yqos9gWI
 CPZSgCx/QLEB0SBBn+XfaUmCHkaSSYbiC63dkNLErNFtp2Zkl8VMnjTV8TK9jNie+8RxJDWMZ1O
 D9bFLa0BzIGbB76L8JL/kAmVbzGQR46Z1ixxnhA7cORtews6QRm2/k2GHT+J3f0O4+DYdwi7UbP
 xUvFnDIxZ/HZFkGqREeCCRlNi9ShkRiknAPKSI7kD3Hsv8s=
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bc368171bdmr200855975e9.1.1797347163728; 
 Tue, 15 Dec 2026 07:06:03 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aebf83sm324668475e9.4.2026.12.15.07.06.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:06:01 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Sumit Semwal <sumits@kernel.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] rust: dma_buf: dma_fence: mark trivial Fence wrappers as
 inline
Date: Tue, 15 Dec 2026 18:05:58 +0300
Message-ID: <20261215150558.1359-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

When building the kernel with CONFIG_RUST=y using the kernel.org
llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
trivial dma_fence wrapper symbols are emitted in rust/kernel.o:

  - Fence::lock
  - Fence::as_raw
  - <FenceGuard as Drop>::drop
  - <Fence as AlwaysRefCounted>::inc_ref
  - <Fence as AlwaysRefCounted>::dec_ref

These methods are thin wrappers around C dma_fence functions
(dma_fence_get, dma_fence_put, dma_fence_lock_irqsave,
dma_fence_unlock_irqrestore) or trivial field accessors, while callers
such as Fence::is_signaled() and Fence::seqno() are already marked
as `#[inline]`.

Mark them and FenceGuard::deref() as `#[inline]` so callers invoke the
underlying C functions directly without going through Rust wrapper
trampolines.

After applying this patch, running
`nm --defined-only --demangle=rust rust/kernel.o | grep dma_fence`
produces no output.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (2938a4ce7) with LLVM 23.1.7, rustc 1.100.1,
bindgen 0.73.2, and CONFIG_RUST_DEBUG_ASSERTIONS=y: rustfmt --check,
LLVM=1 CLIPPY=1 build of rust/kernel.o and rust/doctests_kernel_generated.o
all pass with zero warnings, and all 5 dma_fence symbols are no longer
emitted in rust/kernel.o.

 rust/kernel/dma_buf/dma_fence.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
index 18a43e1bb..7c9fadf65 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -470,12 +470,14 @@ struct FenceGuard<'a> {
 impl<'a> Deref for FenceGuard<'a> {
     type Target = &'a Fence;
 
+    #[inline]
     fn deref(&self) -> &Self::Target {
         &self.inner
     }
 }
 
 impl Drop for FenceGuard<'_> {
+    #[inline]
     fn drop(&mut self) {
         // SAFETY: `fence` is valid because `self` is valid. `flag_ptr` is
         // merely a pointer to an integer, which lives as long as this function.
@@ -526,6 +528,7 @@ pub fn is_signaled(&self) -> bool {
     }
 
     /// Lock the fence. A helper only to be used internally in this module.
+    #[inline]
     fn lock(&self) -> FenceGuard<'_> {
         let mut guard = FenceGuard {
             inner: self,
@@ -547,6 +550,7 @@ pub fn seqno(&self) -> u64 {
         unsafe { (*self.as_raw()).seqno }
     }
 
+    #[inline]
     fn as_raw(&self) -> *mut bindings::dma_fence {
         self.inner.get()
     }
@@ -566,11 +570,13 @@ pub unsafe fn from_raw<'a>(ptr: *mut bindings::dma_fence) -> &'a Self {
 // SAFETY: These implement the C backends refcounting methods which are proven
 // to work correctly.
 unsafe impl AlwaysRefCounted for Fence {
+    #[inline]
     fn inc_ref(&self) {
         // SAFETY: `self.as_raw()` is a pointer to a valid `struct dma_fence`.
         unsafe { bindings::dma_fence_get(self.as_raw()) }
     }
 
+    #[inline]
     unsafe fn dec_ref(ptr: NonNull<Self>) {
         // SAFETY: `ptr` is never a NULL pointer; and when `dec_ref()` is called
         // the fence is by definition still valid.
-- 
2.53.0.windows.1

