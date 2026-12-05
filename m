Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F2E606A32F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=NIPAzIIQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZrKX5uJn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DBE710E6A8;
	Sat,  5 Dec 2026 13:17:54 +0000 (UTC)
Received: from fout-b1-smtp.messagingengine.com
 (fout-b1-smtp.messagingengine.com [202.12.124.144])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 584F010E6A8
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:17:43 +0000 (UTC)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfout.stl.internal (Postfix) with ESMTP id B92D11D00104
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 08:17:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Sat, 05 Dec 2026 08:17:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm2; t=1796476661;
 x=1796563061; bh=YfnDW7Pu4vjHJyq89Kf0jTS4CwpS9mLQSw9OWBYfz8w=; b=
 NIPAzIIQf2XaLjocMqtNTMNiPNKXSE3S31iVqmhQPPBDlqe28b34hAaq6H2U10do
 AAwP5aF7TKHx0hMZUBTTTHIH5z3njUTIxvBVydqXydG2shEXk4adgPpWKQGUIgC4
 qOVzh+FN588kB95RZws1y6LiVHEx1myGFwIyMwmjpecrSsSgpxo1QvfdKdWoUaZP
 wQ6pYwvZUMy+PTDHCoL0CKZuZjaLare9m80Uq5DQhh2c57L3UM+F+l8pNqA9Qclq
 Xixurv7Ciyw47lbsisFB5r0ZpNSL2XsDYnrtUoAnEgDY1Qa8Q+4jyTAaPxqCHrc5
 dP3y15fjp5slQaAHORpMqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796476661; x=
 1796563061; bh=YfnDW7Pu4vjHJyq89Kf0jTS4CwpS9mLQSw9OWBYfz8w=; b=Z
 rKX5uJnVApWGzXREY5tmepyjw/O7/XSmt6sMbevcC9HHDRZToW8cetzP9XfvqJMb
 EzbV2zmEAYlOS7l9mwz1mHez7CdB8joJy2+jv1M47vxjBhnFzE6h7u72hNrjjhFT
 x2fK52BruQe03MGViDFxGzYDNFkyDFpTSDm5j9gqilyjvTcskuOlpu3pfJ1S1p24
 qhiE4ScYusYOqJawxJ7jPuXH/mA7Zhf9farwtbMyWAw2VZ/KDL4LaccQdDbBTJp7
 epPpfsXPrtQz3CoCwSkgrQREA9tkUxrMavlYVJEn3J1qQNEFtLOIE8xDsU3yucTu
 FHPD4MQcLA+nbmclReGow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796476661; d=jannau.net; mf=PGpAamFubmF1Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:a37jq9yd0grFPJKtDHeaNhim9NjLvkwcXTfPgU5TEmtAmDp
 4NIA8//XdTChjzQ/hwzXgN8+KkiwFYwTesSKyHxNXjzYiVs3cX6ZfesIYofLLj3u
 6kjUCTEfXIPHo6mdr5at9EqsaY0qX59uxsRvr9lSH8qBZb0Nx2srN4+Z+tE1T3oI
 za/7Xue1peuJRfNJYA5L/RiFjVs0+qyyM++fI2sgfkgGYahgfqRGjkSu3R9tF4tQ
 I5ZrlMXKo826alkEjb4ViMlaVcL67+VZlAySKve/zqrtwpcPcSVamWAnKNc6g2tt
 cvQTUb5Y3DpRS1IUoYj+ZV69lqYdwg/3KZyG71Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:9XzHpGUYlKfmbGuSdmoaot8/RDGPqaSOREIgpsMikZM=:Y1t6V41/Qw7SLCjK5YOB3IAYfnisL9yThldKYdii2Kk=;
X-ME-Sender: <xms:9Q4Ua90Irkrqm5d6Rp6XgbTMEK245hvp4l1baPjZ3D1SPOzlDxVLPQ>
 <xme:9Q4Ua9w2Wde-P3Q4oaYDgfFZuPu72lhqrHsguUAyan2ynQe7Zd8OmtT0PN0AlSRvN
 -11sH8pvTMjti-WT4uLOC_6fnAhl3_86o7h1sRcz__tsv_fyMiyFNgN>
X-ME-Received: <xmr:9Q4Ua9NEdzLrBLTWxbLmePfVF6hOo04WzLY_5IxPL83LK_zkL2U_Fr_RHT-2ohcVb6hVzshqd0Y5T78h2B9-c3ay8DKbPl1Y62iRgg>
X-ME-Proxy-Cause: dmFkZTGFsNOFz9QyJnbyhuQ9FudNOK/rwDdoan9cGk5XlKi4K0iojMLzD/xj0YCKR8lNwZ
 ojhBXiZv2Dg1MFYUktFsSowPz79gY4c/xtsV/0oLWCDoy1Q+Pj7rimR+aSlc5VU3tXjUcW
 /Wd4jj02A6/VlKpVTXaednqY6TaiLcfInjOm05rLlT+X8O0TqWl6OELR25G9j6EJC9hmuF
 kTb4yiHQL82HIuJ8mChzg44ghuYm9mPT4jqgoDFwyuYrB38uoeAmB8UtjMi5FzfYo/I6bi
 n6Ivq2lhVaoWA52nIc3QWlaFpcI/tF7GTYBpEo2r1O6Xg35/GzTtanQ2uM+/4Q75wWdKqV
 c0N2zDbuUy7C6zEgHvUTjwRpMtB0+C1tr0VupfEQWtEhMcDSey3NWnR1OaDQRzrSZpqmaN
 fZewnWjyzVZbf3DiEvov6BSydKJQsLB0Nck53bpQlD3xaorBUObaZ8EljuWk3glMtfWdoL
 EIN6VRKPQ1N0w4sW/03MefVU8KlRjrGTzEa0/c/zW5vi3VZm7vlyiPOgjVWj0FmSun086c
 v/v1ENLINmfliTAx41IER2r6tPCqNkvIobSuiWPYi7B79oK0ZJTBEh2BgMSSGenmwZKT57
 VX9T8qQkZnJ8V4NFzjnzZgWMdYrH3r2ecMTVLw7kJ4BtSEtG+5qWopC33l4w
X-ME-Proxy: <xmx:9Q4Uay7-IiEb07Ca0Hi4qxtPUOaCrkOzZDNbwmaiI3j6n0jBhC1gBw>
 <xmx:9Q4Ua0ficx80ImnD72j4rwjDe6VCWmMZ5TFKxIFfMhs9HSfxAZmNlQ>
 <xmx:9Q4Ua4jGEEqVgqbP-2bdG1hWQ43C6tIs_iHAf7j5MxfF5ClxD_4GfA>
 <xmx:9Q4Ua0MVtq1VdpOE_naRqjuxpZPMDkGmmoZ1qaN8c87gJPEP4-cFbg>
 <xmx:9Q4Ua1ziadUZ6gXqdx5_ixiqMdphYwjHOAnTC3PeUl2r-97vl1WtdPIt>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:17:40 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sat, 05 Dec 2026 14:17:07 +0100
Subject: [PATCH v4 2/5] rust: drm: gem: add an is_imported() accessor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-rust-drm-gem-shmem-imported-sgt-v4-2-f6ccbdafbb76@jannau.net>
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
 Janne Grunau <j@jannau.net>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1818; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=ZVRzS724oW6vI4oaTIuJ2qf0TD6fKxd6nQaC1lrRX+k=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwRvoebo4oPnY65t69kXkd9zp/oPH6m6ROuLJD6wSPG6
 XGj//D7jlIWBjEuBlkxRZYk7ZcdDKtrFGNqH4TBzGFlAhnCwMUpABNxfs3wV8LCmH/LDtvk/H4u
 Nw/7rttfTxv/sf/qmZ+dtdfmXYScMcP/qLRvNS2OkQHCku9nPth2+7HA1/SzK9XL+bvCdMoicoN
 ZAQ==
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

From: Sami Tolvanen <samitolvanen@google.com>

Drivers need to check whether a GEM object is PRIME-imported.

Add BaseObject::is_imported(), wrapping drm_gem_is_imported() through a
C helper shim.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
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
index 123a3896f2a5..3e4f5bfb5d60 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -210,6 +210,14 @@ fn size(&self) -> usize {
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
     ///

-- 
2.56.1

