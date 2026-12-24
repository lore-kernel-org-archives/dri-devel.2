Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE891606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bm6BEOep
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BFB410EEC3;
	Thu, 24 Dec 2026 05:59:26 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F9EC10EE32
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:59:20 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so18575465e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798091958; x=1798696758; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HVppmUHAl4U/gwkL68UAJx7ROPEIAamRmi2uz/AlNMQ=;
 b=Bm6BEOepvp1oJoE5l51XhfYIF8HFNyxopFoj5wZCRSMvGF9LSaFYUx3n26CBwW48ke
 ipOoBHxUDQZ/4FzKxUSeEVszqXNDvbnxAl8yghLi1HWwpDtqiQ0+/xHu2ZLSMGKp8B2k
 pdktV4ahyM+bUjxXUZ3oUGAsfNFzwRg8B6mPb+bToi4DooRMz7c/lJJz30OwNUH8OnV6
 TDmO5t8u4S1qIYYOWKdMxfxlqtT0jvUPiEIwOYhPvZjjMFn1rwSRatGD+Va+/lTgqeak
 2tsn4oExZBXeaXddSpolfNAx80XNtreV2890k0ywDnj0ZMgMIoeCkM8jpu6FlFT2UtNC
 IHTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091958; x=1798696758;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HVppmUHAl4U/gwkL68UAJx7ROPEIAamRmi2uz/AlNMQ=;
 b=qaUzgvcfU5HT/2qe9hFMd8apuOMNw8L7lvBZGOwPYpC3hXkH8UBUxCeEAQCZUQ7rS3
 ElyKtFBlxFlhDpH/F8opD0S2SW6ehwimKxkN07TYv6KHcC0Jb6/34NgBeHRSs6GSvD6e
 LWyGOcmNtrikuUX216LBUo1tFEIIwhB8MJUaGEfLJeAAWSASyb0ySDSS6UMQMOBLzlDR
 tMvleVuxoPeOtG1MrtdVqLJAb6gzjHNUE/hT1u8JUOx1CX5mJlvXT4TMtZsRDxH78EH/
 FLDWCzgCQo8KDNrS0e2DHkeT/Ctn5wVC7+Z0pGZKMva+IxUrOx0L+SSLeNYrhx9ddhpa
 QcAA==
X-Gm-Message-State: AB4q+uECy2y0ayFySZDgG1HimYZRIazMclctDeqqkoY/xSDSvbcR7zO5
 Z7c7/PZGWLwQs3VlZ3Q5eoyhvWUOCXby73+M6e6htz5yKVPEHCV2JTUq
X-Gm-Gg: AZFdTZeexkZCVU/CvcueV6K4XE27f3lGWeYi+O1MoClEHypS9EIrb1OZEs+yOXnyhT7
 PtSxNC26++O8sUSGLNCety1Hv+zJ02YtG01WI1nV5BV2EzMNCre8NKQouACvPMeqySL9y3Aoo2m
 kqHrd7REw4qYG6JNtaHj3PuwwdYnn6qvVhQ+kz6KZaWJE3GTx8gbIk4s68Olh8WDT4Z9LJ3yx9y
 HYw0rKmwc9J0E1+WJsXjO1dtchzasxMhKBhXkNBoaM4VBcKn59NN0Z80+aEX+4wUq6UV3zC3GsC
 8pdxux19bDcMNScVmHuj6OCEmDgUryBYEvegFQTcfF2Ow9jpP2CYQDodgfNtYyApWHmbEq6M3r3
 +FcVXtxKGeGhGK44KUhvkZjYTeZ6bfCPTbj21wpeZ2kcGNYhtc6iHlgvQ+sZOlmB8D+ALquEcK4
 YJgQy5nSAONXIocINJ05lD6l8I67RSgQOSYVt/0EsSRK+g/goR73KqwpoV/gRpYx94I302hO9zk
 Odpz1ORD51WCgbIQ3NxmYpa7dRbdGda5gctAHiEmUzqI3LHphR30vWf1boXhJVglLieZU2b8PMP
 EWiS/ABMYBkK1U7u8iE2hvi52+/1MEzQr7DuKGv1KucA1BjBpyzq1qabeCc=
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id
 5b1f17b1804b1-4bdcf8cf3admr149277005e9.18.1798091958310; 
 Wed, 23 Dec 2026 21:59:18 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.59.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:59:17 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 24 Dec 2026 06:58:56 +0100
Subject: [PATCH 2/2] rust: drm: gpuvm: Use DmaResvGuard in
 GpuVmBoAlloc::obtain()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-drm-dma-resv-guard-v1-2-6daba87ad557@gmail.com>
References: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
In-Reply-To: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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

Replace the manual dma_resv_lock()/dma_resv_unlock() calls and raw resv
pointer with DmaResvGuard, using GpuVm::resv_obj() to get the GEM object
that owns the GPUVM's dma_resv.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 rust/kernel/drm/gpuvm/mod.rs   | 7 ++++---
 rust/kernel/drm/gpuvm/vm_bo.rs | 9 +++------
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/rust/kernel/drm/gpuvm/mod.rs b/rust/kernel/drm/gpuvm/mod.rs
index 23e73da865fb..d3281d98ccea 100644
--- a/rust/kernel/drm/gpuvm/mod.rs
+++ b/rust/kernel/drm/gpuvm/mod.rs
@@ -244,10 +244,11 @@ pub fn is_extobj(&self, obj: &T::Object) -> bool {
         drop(unsafe { KBox::from_raw(me) })
     }
 
+    /// Returns the GEM object that provides this GPUVM's common `dma_resv`.
     #[inline]
-    fn raw_resv(&self) -> *mut bindings::dma_resv {
-        // SAFETY: `r_obj` is immutable and valid for duration of GPUVM.
-        unsafe { (*(*self.as_raw()).r_obj).resv }
+    pub(crate) fn resv_obj(&self) -> &T::Object {
+        // SAFETY: `r_obj` is immutable, refcounted, and valid for the duration of the GPUVM.
+        unsafe { <T::Object as IntoGEMObject>::from_raw((*self.as_raw()).r_obj) }
     }
 }
 
diff --git a/rust/kernel/drm/gpuvm/vm_bo.rs b/rust/kernel/drm/gpuvm/vm_bo.rs
index 5989972da829..86651f765813 100644
--- a/rust/kernel/drm/gpuvm/vm_bo.rs
+++ b/rust/kernel/drm/gpuvm/vm_bo.rs
@@ -2,6 +2,8 @@
 
 use super::*;
 
+use kernel::drm::gem::DmaResvGuard;
+
 /// Represents that a given GEM object has at least one mapping on this [`GpuVm`] instance.
 ///
 /// Does not assume that GEM lock is held.
@@ -225,14 +227,9 @@ pub(super) fn obtain(self) -> ARef<GpuVmBo<T>> {
         // Note that we must call `extobj_add` even if `ptr != me` to avoid a race condition where
         // we could end up using the extobj before the thread with `ptr == me` calls extobj_add.
         if ret.gpuvm().is_extobj(ret.obj()) {
-            let resv_lock = ret.gpuvm().raw_resv();
-            // TODO: Use a proper lock guard here once a dma_resv lock abstraction exists.
-            // SAFETY: The GPUVM is still alive, so its resv lock is too.
-            unsafe { bindings::dma_resv_lock(resv_lock, ptr::null_mut()) };
+            let _guard = DmaResvGuard::new(ret.gpuvm().resv_obj());
             // SAFETY: We hold the GPUVMs resv lock.
             unsafe { bindings::drm_gpuvm_bo_extobj_add(ptr) };
-            // SAFETY: We took the lock, so we can unlock it.
-            unsafe { bindings::dma_resv_unlock(resv_lock) };
         }
 
         ret

-- 
2.56.1

