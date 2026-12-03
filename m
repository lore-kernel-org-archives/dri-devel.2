Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BB3606A335
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=P62UGjWu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Nk8aiRkE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4494E10E628;
	Thu,  3 Dec 2026 10:14:50 +0000 (UTC)
Received: from fhigh-a7-smtp.messagingengine.com
 (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9154610E628
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:14:38 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id F25C71400187
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:14:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 05:14:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm2; t=1796292877;
 x=1796379277; bh=5BHqavIALIlC+UWVo06QXxM83QAQ+AvVALTz3XQex7Q=; b=
 P62UGjWuUDiQ6CzMKk9zK9tivEwDK8AI7rD9SOlcEFIDo63pP+KXTXwV/O5UgQPR
 dEfy9vN7zx8EVH8PIdjbZD0vzgqxbvkq16praAakS+KkXZsu06YZRurvsTLoAjuO
 3bJV0WXl/DFI0ieOlm+jQGR11EHWE3Mx6K/Ii8UyU/lfmhRXz5+/uw4mG6SEcdN/
 u6Q9U/QgznxhnvpiVyVv0X6Wf5nj/8jBai0hEv6W2X3BR1usYX1qsLohM/kegRVq
 I9SGY4GytoOqUecbyrPPfBASPt/s1U0SUPHFMW7+NEtjfw96t01tYavGPmwDQhAU
 N7j5VkQb3XAsjIeOC3O+0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796292877; x=
 1796379277; bh=5BHqavIALIlC+UWVo06QXxM83QAQ+AvVALTz3XQex7Q=; b=N
 k8aiRkE/SHX17rTgaGPBmtU929xulrgEnmJjlOVF1m6jv8DavaUWiftlrCbF5HkP
 09w0YYvoWWrHq5gd+KA4fhlFCqVRgqOfBq/q5lik2rbXhAbeZmqz+LzXVIcKBWMN
 Bg30egr/2XgpujIj7GRca3jTHj3o5LqyeMVS7kwiN4f5IITf0sqUg+p5pNYYkg5/
 cMctheuSTtGxd/QeDgBzuke9xPthVPDWwOnufJzgMbYahrxhzdfJ8HuWH3Bq+Ct6
 djuOsl/xF4WuIubt04uy37hUyk4YSV9wKcp7dyr4CrigiCu8C6UIyiZtaRn7EjDF
 YHZa18beZlfwaDcuvMjuQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796292877; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:ozCOsxkdsCZR01DpBr0Tu+v7X2ai6C06MCzPDbIY3RbUvUd
 5q99s99kYFAs6XuKtIed5vgXMLC1P6xVnJsFBMMtRMKBmPAeWiDIYxAZbipADIss
 bLnwPIi+lCyYMT7vswwHF5UOPvozOeZBRLDyNlyAskGnZx3bOPPOFGyaSdTp+ARi
 8NbM4Mo0HFmiRyNuOSke2C9jcSDs4+NragZFid6BarpRK/MlfJOz9sgXt6EjUR0/
 SmJNCHSgqo4QacjWaYvwhBzZFPS4IH/XwV3nk5ODHaB3RfwqSZjc2PbhT3c/fIBw
 0NcFK2gwAHpzJhcMINc/H3XWlPM1ditXP5Khs3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:ngZotZKCL9YRCm5TOh0CtRoD4WZwBSR7xRgCNlgn9x0=:1bx9DN5MPD6KYnS8N52UakPtZzdAPuWKsdEJ7CtASHg=;
X-ME-Sender: <xms:DUERayKAI_z-Wf1HWayiz94nQp4Zb-v7ToFzV6t54-xo313piQbGNQ>
 <xme:DUERa7PRRMPmraCrIczVA8GlrR4YrwsoJeHsDdcmmdzULIDG5vfcHorWdGLGfwuYQ
 oe2lq0MzGf9w5pzo35my57DykpVE6CRf8-TOYsNe8ZdInn5zOGKRRIh>
X-ME-Received: <xmr:DUERa1rwP7qZ2jIqqfuf-43pcnyDwQYI-lEZYc2XUTt34mLXpFJc3z1rfs2EjQasCIjA_1xh0Z1biGjPU7LKooazL0M2ZMXc7SQYmw>
X-ME-Proxy-Cause: dmFkZTFaqfGs/I9+aDB3VGN75CXN+21ZsrXE+S5U92AhYCcUDc+p3ecpWk0vBZZPe/Wkea
 sGtxtkdG3nJLC52yNTrCO0JOlwIVPI0Tl6O4UvUfBZqt47PXHBmrDAmihqZqClW9020Y7V
 reGMmlhlHY0YdjN0eOigOehSEZTMOw0xh6KoOr5xW7At0yHz0cZafM9wto5/EXnPUeZknn
 m9ZRlqOAdkjhVpKrZwLN1SUVzlT/JB2qYy0gvJ7nqSVoTsaRBWoFQdYcopaCGs/OQTwZMW
 5Gxqbs2jgfPog6iVlaoREQ3/1c16D7ik+MaFRo4VwFfOT+rB9LiP2sItWl5NR04CYUL9LK
 JUk594Asyvg/H/kyOz/7B/xv0nNRD2Cwquhl2wTcrm2IURwaKVhugD7A7oydm3rgUQ3S3C
 UPJAYREC6MCB88//cNV/OvfhB4dRKORIs2vKkDpH96sKflc4gcGVC/y4DUtTLzLcn7H53N
 lIe8yl6eDqwb2i2igfQuEVHbRBo+wkUxzFR9KIip82idkSyVcHHhmqYk88Mj56LKPZ4vnn
 7jA+2Ndwr3+tMGEJ6enGoKRe2NjLQq65cCydECKKi/5dOOWzQeEgYRG0OoEukke7wxreib
 Vn0vpS4XxH1zGLM9/XHnEfc/slT8RMGB6siGZFFBnZdvCiM3IWeXfEZoOKOw
X-ME-Proxy: <xmx:DUERa1F4_LD9NpdIGv0mz7xjTPB36Uid-_NyGqzuDucCGzW5_r4Z_w>
 <xmx:DUERayK8lHafcoy0uM-KzQ9mElCb2v5RgZRpHzPJnKDAeFms1ZR4xg>
 <xmx:DUERayg_93OmXWciT9sAR0Vl9ytF0hxHclNO6s4XWhYjkwIhp8vCgA>
 <xmx:DUERa04sqJZOqrECs10gj20oKT66spU9pIRCRV1zP0iNm2v5x6G9pg>
 <xmx:DUERa8LuA2AsVF3AucjLCWgu8MFGIx5cQ1oFpknkifDvlhw9QMLWj7_C>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 05:14:37 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 03 Dec 2026 11:14:08 +0100
Subject: [PATCH v3 4/5] rust: drm: gem: add an is_imported() accessor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-rust-drm-gem-shmem-imported-sgt-v3-4-8ca393e83e20@jannau.net>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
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
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 Janne Grunau <j@jannau.net>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1820; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=xshlJWd/u0/ShZcxh+KU2OAY3Ta3Ro3vrgMticrbvzo=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmxBR8bty+ZfnHx0Y3nXMdEPrN+C7rK/NP/asy7qbm5kl
 Fkc362gjlIWBjEuBlkxRZYk7ZcdDKtrFGNqH4TBzGFlAhnCwMUpABO5u47hv0dsvlDUuvkCjeZ8
 N26kMvG8Do5Oe2Xq5a4z9d9m80L7OkaGm8FL/8RsX6W79OG5M1bfLH43Gz7RPLnWzL4/TGW22pU
 SZgA=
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sami Tolvanen <samitolvanen@google.com>

Drivers need to check whether a GEM object is PRIME-imported.

Add BaseObject::is_imported(), wrapping drm_gem_is_imported() through a
C helper shim.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 rust/helpers/drm.c         | 6 ++++++
 rust/kernel/drm/gem/mod.rs | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/rust/helpers/drm.c b/rust/helpers/drm.c
index 65f3f22b0e1d..8cf3ca7aeeb2 100644
--- a/rust/helpers/drm.c
+++ b/rust/helpers/drm.c
@@ -16,6 +16,12 @@ __rust_helper void rust_helper_drm_gem_object_put(struct drm_gem_object *obj)
 	drm_gem_object_put(obj);
 }
 
+__rust_helper bool
+rust_helper_drm_gem_is_imported(const struct drm_gem_object *obj)
+{
+	return drm_gem_is_imported(obj);
+}
+
 __rust_helper __u64
 rust_helper_drm_vma_node_offset_addr(struct drm_vma_offset_node *node)
 {
diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index e01b8311dd89..8cedfabe712b 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -187,6 +187,14 @@ fn size(&self) -> usize {
         unsafe { (*self.as_raw()).size }
     }
 
+    /// Returns whether the object's backing buffer is imported from another
+    /// driver.
+    #[inline]
+    fn is_imported(&self) -> bool {
+        // SAFETY: `self.as_raw()` is guaranteed to be a pointer to a valid `struct drm_gem_object`.
+        unsafe { bindings::drm_gem_is_imported(self.as_raw()) }
+    }
+
     /// Creates a new handle for the object associated with a given `File`
     /// (or returns an existing one).
     fn create_handle<D, F>(&self, file: &drm::File<F>) -> Result<u32>

-- 
2.56.1

