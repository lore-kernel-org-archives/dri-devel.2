Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B023B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JjViTzk/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16C6510E8DA;
	Thu, 10 Dec 2026 14:30:56 +0000 (UTC)
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42A8D10E8DA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:30:49 +0000 (UTC)
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c55c654be69so46205366b.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796913047; x=1797517847;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
 b=JjViTzk/weLm8oiBUoFpyIWNSeV57+Ug5ayQgx4xpo7x9azLrZ94xWypeSQKgZp7j/
 0iD1+E+dyfUZtRvlw3Ds0J0UpJYZd0Zb+FRVE4AjbkD4E9CTxUcPda+rTYIEBR89lNeb
 E17YEDqP1Vsdcznt8NZZbyn33SoOpqFLWj7Exk8vb1mVd0tdofPON4yH5KWGXhXHQOzl
 uuNNMOo2fxLCt2EuRVbPXeI1rMGNQsNhapk3bKmeXXK7htSEFIIM2Rqr2+mBfuZ+1BnL
 VK6EY/K6nSO1lzTjwlQ5JJgtiIV0mitu3WFTdq8ExdzWqDuEmbjpQGUF8TYT9ULWB9YU
 y/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913047; x=1797517847;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
 b=kjNVtQPvLvkobW5TMDAxyjmrUjSg2EyppabnnPD3Si2cce4YzESdtpqndQiCBhGm6I
 qHsV88CFunN8njuUuwE+E95ukFlM0Q3kGp66yMRsEH+gpYJBD6XMH/n/8puvnxBZe1ao
 XRZJzWH6Ijrb0XB3sgTmLlMAnIzFAGwOswtVTHxuBKZDOieFAllLjmX0327jufDwviw9
 HzFryjBpkCLfy1VTciLwfealfg+GojWdKjmtZfGxaViKZRfR+jMKiSYuP2NBDAmEU0o2
 i9xROJuKWYuq0xZkLxEBHku8nOD7cA83xuaVMkkup2kPAvcKfYd3QHh0IIiWEbAHKELB
 RU7A==
X-Forwarded-Encrypted: i=1;
 AL+hErEBUD368HftxzgUlI4SY19QA8RYnu7VYFMb2wVcV2Q2Y/sDt4Dq5dHj9isw0CborpzhQquKN5lMa3Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH9j6TUmYU5lJySV3s26sSR7j0UNi/R6fwOT6tbxwHjQI0AGYTs
 LDFhmwKtJDdA16Axf6ng2mQpKFep+UuvfznU0r5Znpl908QEjPHNR3OHX+ZUpb2qP3RDgzPadiu
 e5jRV5uDrfqzABkyBQA==
X-Received: from edsw14.prod.google.com ([2002:aa7:da4e:0:b0:6bb:9d61:a5c4])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:7951:b0:c25:5159:6a25 with SMTP id
 a640c23a62f3a-c55ac46586bmr206379266b.6.1796913046928; 
 Thu, 10 Dec 2026 06:30:46 -0800 (PST)
Date: Thu, 10 Dec 2026 14:30:36 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIu3GmsC/x2MSQqEQAwAvyI5G+iFUfAr4kE7GQ24kXYGRfrvN
 h6roOqGyCocoSluUP5LlG3NYMsCwtSvI6NQZnDGVdZZg8el2OviHQ4/mQm/cuKHazKBgiHvIZe
 7ctbvte1SegCIjEgdZQAAAA==
X-Change-Id: 20261210-tyr-arm32-build-fix-5e7d0cdc0d33
X-Developer-Key: i=aliceryhl@google.com; a=openpgp;
 fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3100; i=aliceryhl@google.com; 
 h=from:subject:message-id;
 bh=SeU3lHS6Dtg5APCj//sSZBfBH+FeS1fkuEsSyI8MFIs=; 
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrGreRCma8NmxSTkF00cLTx/h32sNausw1CvwJd
 c7O/QQfpO6JAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxq3kQAKCRAEWL7uWMY5
 RvJrEACqo/qKXJTXQs3wz7cfOFW2tqvpdPxiJ/P8aGpnxVpO+ydVDv4vzXe4Jt8WAoEusYrmNQ3
 bpGBY/15xVXP15WqhlpQ4uhPxFSbKo2khzHfPa1QTabHZjY5LFWT+fX/khm1W8GzEdGHoUKsCsG
 N/Ps9QZztWiZkCG/e9RU5xZRQeSt6cq7g6azpK/ag4PdmUN4Ps9UjxBqoj136HJ6pM+q0IGCstt
 e9sFJzoBVW9yHopKMr/0a+/4hebNrLwdKZ7wmG0YN/P2I5NbUMAVpXHV4UXb+aY9lBdgut6jrmv
 Op/ohJaFu4HzwAT3+io4ptOpE50C/lY7qBjaxsWz7c7N55ZwI6NUpMOkB5NxLtVmJ9CIh96wqqb
 Ns49Pqt/lxnAP/N22oA6L/Zek+c8n4j9yAY539DMVB4oJNge7pivDDVFBrQ5QtogrR1LP0ChduZ
 FRAf6/AEl1y5sSowxWjWK6wEDuv+KUJupWY1zL+ZtIY8Y9lnv7lDKbfQB06Y7OPPds1Jjqhgtlp
 Q/LXJRlNnUVad7yhTAzUeVUOg2PZbsviC/ewLjEUJ5oQYUAna06s5Ho7mkRPc9e3wUJ5bMhtaGN
 PaVUQnbdjFdiDa+eQKzOFCq960lIpOiMojDMmbucvn1WyqbInHTe7nXrz9pWWba3KVsrEYu8jjp
 MFOm5mZkkQ3Yi3w==
X-Mailer: b4 0.14.3
Message-ID: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
Subject: [PATCH] rust: io: register: assert RegisterArrayLoc index bound in
 offset()
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 "=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>,
 dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 driver-core@lists.linux.dev, llvm@lists.linux.dev, 
 Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 32-bit ARM with Rust 1.85.0 and CLIPPY=1, building Tyr with
CONFIG_DRM_TYR=y fails to link with an undefined reference to
rust_build_error in AddressSpaceManager::as_start_update().

    ld.lld: error: undefined symbol: rust_build_error
    >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/address_space.rs:0)
    >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_space::AddressSpaceManager>::as_start_update) in archive vmlinux.a

In most other cases where bounds-checks have failed in this
manner, it was because the index came from the caller, so if the
function is not marked #[inline(always)] and doesn't get inlined, the
bounds check is not optimized out. But this isn't the case for
as_start_update(), as the relevant bounds check occurs within the
function, rather than in the caller.

For some reason, marking as_start_update() with #[inline(always)] seems
to fix it anyway, but as far as I can tell, this is a matter of ordering
of optimization passes and seems quite fragile.

However, a much more direct fix is to add the bounds information that
the compiler needs to optimize this out as an unchecked assertion. Thus,
add a call to assert_unchecked() to RegisterArrayLoc::offset().

Reported-by: Miguel Ojeda <ojeda@kernel.org>
Closes: https://lore.kernel.org/r/20261210082013.12462-1-ojeda@kernel.org
Fixes: 20ba6a1dbcb9 ("rust: io: add `register!` macro")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/io/register.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/io/register.rs b/rust/kernel/io/register.rs
index 08129e20698d..ec76a0fc69bf 100644
--- a/rust/kernel/io/register.rs
+++ b/rust/kernel/io/register.rs
@@ -172,6 +172,10 @@ pub trait RegisterArray: Sized {
 }
 
 /// Location of an array register.
+///
+/// # Invariants
+///
+/// `self.0 < T::SIZE`.
 pub struct RegisterArrayLoc<T: RegisterArray>(usize, PhantomData<T>);
 
 impl<T: RegisterArray> RegisterArrayLoc<T> {
@@ -180,6 +184,7 @@ impl<T: RegisterArray> RegisterArrayLoc<T> {
     pub fn new(idx: usize) -> Self {
         build_assert!(idx < T::SIZE);
 
+        // INVARIANT: `idx < T::SIZE` is checked by `build_assert!` above.
         Self(idx, PhantomData)
     }
 
@@ -187,6 +192,7 @@ pub fn new(idx: usize) -> Self {
     #[inline(always)]
     pub fn try_new(idx: usize) -> Option<Self> {
         if idx < T::SIZE {
+            // INVARIANT: `idx < T::SIZE` was just checked above.
             Some(Self(idx, PhantomData))
         } else {
             None
@@ -209,6 +215,9 @@ impl<Base: ?Sized, T> IoLoc<Base, T> for RegisterArrayLoc<T>
 {
     #[inline(always)]
     fn offset(self) -> usize {
+        // SAFETY: By the type invariants, `self.0 < T::SIZE`.
+        unsafe { core::hint::assert_unchecked(self.0 < T::SIZE) };
+
         T::OFFSET + self.0 * T::STRIDE
     }
 }

---
base-commit: 34a06dc40a08a7e85cb1a4cb4325f197a43bc035
change-id: 20261210-tyr-arm32-build-fix-5e7d0cdc0d33

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

