Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDF6606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=UeN4kGOe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ji+EQPNd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A0EA10E865;
	Sat,  5 Dec 2026 13:18:01 +0000 (UTC)
Received: from fhigh-b7-smtp.messagingengine.com
 (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C7D510E865
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:17:50 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 11CCA7A014F
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:17:50 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:17:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm2; t=1796476669;
 x=1796563069; bh=l+DsDLsp44rqCjIgIyi3IF4aa+iUaKJxB6mDDvMEt8Q=; b=
 UeN4kGOeNR6OeFBVtbk8avBwzxrEerx6K41iNQcsgHIta3L7YP/0yKU5WCa8Jo6R
 ESAw/7U6hW5i4STxRKeno1OLjJRkX3fCE3kwlLB06zrlZ18Nx8J91NxkbnnFn9KA
 Q/pFtIEtwn8kWsaQWF6rP4nGQ/bjjICvd8Sxe3nI66i9IlybYkX0IKx31YBwQ+4z
 F7nwWqdfWWhPnjAq/PcBx79ixNhf87uz0MVEq8I5XSRlHUFuozH0unFfCjdgnqXH
 iV1JVdfA/yo/HsXGMVHDh7XH10RIe5sVF4VNXqLo0sSy9Nf3zWiFMpIKOkrk4XAQ
 dH4MggB+noNkROl9qZ2yYw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796476669; x=
 1796563069; bh=l+DsDLsp44rqCjIgIyi3IF4aa+iUaKJxB6mDDvMEt8Q=; b=j
 i+EQPNd/+0zs7lZCp0F3wp3hmAIUTGWFbAXCa5eodt0cQfu8R/KjehTrIrPcu9Ud
 sDIiD/8us1yzpYnt0T5S8fdyinZfmKid6q4YSlLdhB01JZrT6iR5ZynmCTUvcOjZ
 AWk/NaIWsxFAmzOX3nTHF/8DbXo9W9S9IDNTu17kuhFTOIA+cwN35xeXfLInyIiG
 r7ohUH9R6t+x72CwNj+ntvbZgckRm9DFdIYC0Ud8mNN+1HwMI4Pm4KmRBpPwJJo9
 2Me6BovXaG3ielbF2xdbOMBHsa48be9UpcNwDZ9QzKsGXeazWH4F+8YOyzE6jyiv
 PTf2y433X5UH0w+0xlO0g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796476669; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:PskE2cgSoCNA7nEqZpEpAavCIJzZ+okSCQJLHchT/UukLus
 mqLRQoPzv+jYmN06jO8pSKgT+rNJNsQ635tFWPykVBZQd09ENoFvF/EJNeLYaA0g
 iajhOgBAhn/NSbFpasS+3/hDDYlTLCL2uu6MVOkQ0VF7DH1IbRtWNb735x0RiVSJ
 CVT5QnN0GvkC+3oHMxfmzNRHzcB3lSVq61O9rzAR9d+8nB/45EjdoTPZQuNsViop
 ir+OENlcbubeiefg+V7ZQZ/hkwxndIeYIRGi3077v/QQKLy703murv9F8xq/bDtF
 vISao9UhNRpBEye4jkxHXIvzzaAZr88tOfjbhXg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:pDsmuXIMkJwyAEzsDOGrdMk7qBqbgwHpyn/UEMf9dM8=:dNrGyAQLt/lgDuV684kCgIZdcHcxpkvhP+bI8qsi7FM=;
X-ME-Sender: <xms:_A4Ua68Ud4xUypODNs7f5B3W3maY-SrrGw8cZeOltCGFk81orMwEOg>
 <xme:_A4Ua2oeyhd1iaBeEIw735J37D3YEPv6z9SCleAVJcG7oK2vJDS4EV891NVwpTamG
 QVl9Lx8BbYFycbj-7SMOnXvlr3CzowIn49-xEj5JG4-Zjn9qzgHs6dY>
X-ME-Received: <xmr:_A4UazFMq0uWB28_x62f3fWhS4tKTnGnKC50v9GOWdk1HXa1NzJ_EfIcBmBjuRmV9rEVqL_RkFkeTJZkIOaDhSpJ3jylfryb76yrFw>
X-ME-Proxy-Cause: dmFkZTFZg1Kw8J+XI8vXMb05ABu2kNJxZqul+KlYLFfY8NL5j5wnJlnDzHQ7210J0ZdcWH
 UdgJDHu7ryWG2KWXM7bWo9k7y1lupYG5uVZanqq5cbf5PLdUnpxHdd7043NG8jU+4Fp3R2
 y+N9pnsrkZrUBBoGOawynjOMoStxcpWhrXEimRAofUK+3FPtlmEp7v5sahZuVhlb5HC5Kw
 cuZJ5jskyn+WZcgCn8HmyMF4fawWCd0G1nOMsBzS1ojWCblZM9OuG1ssawLL7x/BXi84LM
 WiQOfVkdImCi4tlV/j3KT8cTqnBh9q6iA4CsokdrBTpivb7Heku41SxQK3TGe0xqG/a0tE
 CJfdiPPqIIR4Bn3KnH1e+NhmUyH5G5LCWqXZPjT9JWnYGIgAcXxXRC/wKLDd24SzNeVe9c
 Dm4JkozgJirr1XnlPer8blIIG68a79THeXflf5lM3HAKO70cRvWt0KfVBOgAuBe17Lcl8D
 SiMDrrZmq66T6mnQURSB5TUT3LA4dlDUH6dPVO6jpmo1OBdwep0MS0htyq9GUHHoIZ0wDM
 7OQ5TDZbJxizgniV1Ddt7xvlTuLJf5EKKZbcKWhuVDwxjzikjkfapzvmU6BbRwR5jvY4tj
 uYIkeJhlEa+rxvH7GZtkakoQA+6a0c1QHuw+NmQoKMacXpm/kIo67962HQAQ
X-ME-Proxy: <xmx:_A4Ua90mXwml8GO588NG4Nkq_CI-k3WQOB8l2yQLpZA7tvD6PAPGQg>
 <xmx:_A4UaxMwn_71OK3_l_tgpNlAitBetUNNKf7fqLqJV3gvLazuN-LrBA>
 <xmx:_A4Ua-Vx7dj69Bdj078Hb1HJFNkiM8IRIeJ2XmAYFJRNpHTTFDcBtw>
 <xmx:_A4Ua729YuLspNHionhXCOx7FdEWgFMLdZ6FYUJn4sJBedObI6eo5w>
 <xmx:_Q4Ua9WwWXazl5B7Wqv0TY-0Cvqi3EuTy_gZuvbBg6EZTHYFniYWKMEl>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:17:47 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sat, 05 Dec 2026 14:17:08 +0100
Subject: [PATCH v4 3/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-rust-drm-gem-shmem-imported-sgt-v4-3-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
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
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Janne Grunau <j@jannau.net>, stable+noautosel@kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5581; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=dNrGyAQLt/lgDuV684kCgIZdcHcxpkvhP+bI8qsi7FM=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwRvoexS9wu+6/0elQpajpBVtj3j+tnfS3R9dFLrS/zH
 OpiebC+o5SFQYyLQVZMkSVJ+2UHw+oaxZjaB2Ewc1iZQIYwcHEKwERmz2JkWDHf75926/+9PQzn
 jc2m1257x8PqHq/zXDYlc9uETZc+BzIydPX8iWmtPhe7sWa1kIfLr1UCqe67LqSd7J9067hW9vW
 HTAA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SG table of GEM shmem objects imported through
gem_prime_import_sg_table() is owned by the dma-buf and will be freed by
drm_prime_gem_destroy(). Do not free it in SGTableMap::drop()
Update shmem::Object<T> and SGTableMap<T> documentation to reflect the
differences between imported and an non-imported Objects as proposed in
[1].

Link: https://lore.kernel.org/rust-for-linux/20261204114914.2151379-1-aliceryhl@google.com/ [1]
Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_table()")
Cc: stable+noautosel@kernel.org # no in-tree users
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 rust/kernel/drm/gem/shmem.rs | 39 +++++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 901960d71673..bb96b8ab5196 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -97,6 +97,11 @@ fn default() -> Self {
 ///
 /// - `obj` contains a valid initialized `struct drm_gem_shmem_object` for the lifetime of this
 ///   object.
+/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was initialized at import time to a
+///   valid, pinned, DMA-mapped `struct sg_table` that remains valid and unmodified until
+///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in `free_callback`.
+/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is owned by `sgt_res` (initialized
+///   at most once by `SGTableMap::new()` and unmapped/freed when `SGTableMap` is dropped).
 #[repr(C)]
 #[pin_data]
 pub struct Object<T: DriverObject> {
@@ -104,7 +109,8 @@ pub struct Object<T: DriverObject> {
     obj: Opaque<bindings::drm_gem_shmem_object>,
     /// Parent object that owns this object's DMA reservation object.
     parent_resv_obj: Option<ARef<Object<T>>>,
-    /// Devres object for unmapping any SGTable on driver-unbind.
+    /// Devres object revoking SGTable access on driver-unbind (and unmapping it for non-imported
+    /// objects).
     sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
     #[pin]
     /// Lock for protecting initialization of `sgt_res`.
@@ -513,14 +519,18 @@ unsafe impl<D, R, const SIZE: usize> Sync for VMap<D, R, SIZE>
 
 /// A reference to a GEM object that is known to have a mapped [`SGTable`].
 ///
-/// This is used by the Rust bindings with [`Devres`] in order to ensure that mappings for SGTables
-/// on GEM shmem objects are revoked on driver-unbind.
+/// This is used by the Rust bindings with [`Devres`] to revoke Rust access to a GEM shmem object's
+/// [`SGTable`] on driver-unbind. For non-imported objects, dropping this value also unmaps and
+/// frees the underlying `struct sg_table`; for PRIME-imported objects, the `dma_buf` attachment
+/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM object is freed.
 ///
 /// # Invariants
 ///
-/// - `self.obj` always points to a valid GEM object.
-/// - This object is proof that `self.obj.owner.sgt_res` has an initialized and valid pointer to an
-///   [`SGTable`].
+/// - `self.obj` always points to a valid [`Object`] for the lifetime of `self`.
+/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initialized, valid `struct sg_table`
+///   that is not modified or freed for the lifetime of `self`.
+/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.as_ref().as_raw_shmem()).sgt`
+///   and is responsible for unmapping and freeing it on drop.
 ///
 /// [`SGTable`]: scatterlist::SGTable
 pub struct SGTableMap<T: DriverObject> {
@@ -542,9 +552,15 @@ impl<T: DriverObject> Drop for SGTableMap<T> {
     fn drop(&mut self) {
         // SAFETY: `obj` is always valid via our type invariants
         let obj = unsafe { self.obj.as_ref() };
+        if obj.is_imported() {
+            return;
+        }
         let _lock = DmaResvGuard::new(obj);
 
-        // SAFETY: We acquired the lock needed for calling this function above
+        // SAFETY:
+        // - We acquired the `dma_resv` lock above.
+        // - Per our type invariants, since `!obj.is_imported()`, `self` owns `shmem->sgt` and it
+        //   is valid and initialized.
         unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_shmem()) };
     }
 }
@@ -557,9 +573,12 @@ fn new(obj: &Object<T>) -> impl Init<Self, Error> + '_ {
             from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(obj.as_raw_shmem()) })?;
 
             // INVARIANT:
-            // - We call drm_gem_shmem_get_pages_sgt above and check whether or not it succeeds,
-            //   fulfilling the invariant of SGTableMap that the object's `sgt` field is
-            //   initialized.
+            // - `SGTableMap` is only stored in `obj.sgt_res` (initialized at most once under
+            //   `obj.sgt_lock` and dropped in `free_callback` before `obj` is released), so
+            //   `self.obj` remains valid for the lifetime of `self`.
+            // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for imported objects this reuses
+            //   the pre-populated `sgt` (valid until `drm_gem_shmem_release()`); for non-imported
+            //   objects it allocates and DMA-maps `sgt` exclusively for `self`.
             Ok(try_init!(Self { obj: obj.into() }))
         })
     }

-- 
2.56.1

