Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A800606A681
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=TdICdib4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A763C10ECE9;
	Tue, 15 Dec 2026 00:00:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B52110FB3E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:00:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 36505411D4;
 Tue, 15 Dec 2026 00:00:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797292810;
 b=c/cc1SiPZZlcStDW4H5R41ZuLlqVeTtspyQTKy8H8vW3ADGD1EWdKT0x1eV5jMhKZsT+
 Lik3jT9eaODrjWakoVaL0pR17v8BSvH6JqPsanN0QTj54k7CXeaesFUVsCR0eE4bhBCo6
 JRFo/YRMseW/3YtOa6Uq1WoLUygDBe6m9xddXYbi7hXhMguyRtGq5/shHvZhGIDQPloXi
 WYnfX23PC0z3JeyKx63PS0qhSozuslQQXgz2FVMGaolC+CNZFFGEt0QXkW6jqhZ+k8uSa
 l5S0FRJykbAuNwE2900cpfE/k+MFNgvg9CAC4FquGNqceuTIW2RNNmvPIoT4Vte+Qjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797292810;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
 bh=nhxmwINEwTkxBuSE6XET0uCaXQcPFeMtxPdSFiGOPaw=;
 b=k3DdVTwUAt51oItXLbMGMGMBe8c8YHFvtpVWr/WygMYNJWjw31HD0cCjDiyj3s+T6EZA
 VCr7OWZYdAW1IHgZ09mzfEnVjjzSK+wF6e2RBuNRfIc28/2bVUBIaQlJc7lIbpj97eOb9
 6fWJx4tAwmg6sTjgRf8JVmxbf+HKdwV75RV/CNRVhpasrIQEOxNb2J0LnsdIo7KGYSz2F
 wAoCEgSVH2sRsxaE+4JQaiGvFRBjeE0E2TxIDyn2b6gxICT0AUDeezah8Q/nrCctS6qrK
 gSrh0OAPAIQC7bx8pSCdtn84TOXQ7mOVJk2ut3Ex9j3uYK0GaG25sJ1VQX86n/0+kpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6205D1F0156A;
 Tue, 15 Dec 2026 00:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
 t=1797292810; bh=nhxmwINEwTkxBuSE6XET0uCaXQcPFeMtxPdSFiGOPaw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=TdICdib4I1GQ+7rLGqp1DesNz5nLOe7HLburwX5s4JOZwWGqyCc+UKVkgPDK6QGiE
 iAoSaVuDFyTWoV0wYHy42QzIbbe1GKGaww6iSkJ2n3olPT1ADdXUrd0xrSNA0zImxY
 AHLfyPi5gXfsw019iabqQuHKFn8bm8JU3WP0Jx5A=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 12EFB53E22;
 Tue, 15 Dec 2026 00:00:06 +0000 (UTC)
From: Alvin Sun <alvin.sun@linux.dev>
Date: Tue, 15 Dec 2026 07:47:50 +0800
Subject: [PATCH v8 7/9] drm/tyr: honor the WB_MMAP BO flag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-tyr-ioctls-v8-7-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
In-Reply-To: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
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
 Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: Sami Tolvanen <samitolvanen@google.com>, rust-for-linux@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Ke Sun <sunke@kylinos.cn>, 
 Alvin Sun <alvin.sun@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797292803; l=1528;
 i=alvin.sun@linux.dev; s=20260317; h=from:subject:message-id;
 bh=KFWi6UFvFTvg8boV+bPQZMec85rbLI2ZO2Xd1E8L8oI=;
 b=WSb0zUrGk8XzLSqhMRb3AcWbsJ0n9awA18QN0RS87UbCfYas6cvf4BWcSyTQiHKu63Ms1vsoa
 pE3bCF3MpQfCMogwM0LiRIWXX80oMjjk1gFskdkjbsVSfKMd0KqfQK+
X-Developer-Key: i=alvin.sun@linux.dev; a=ed25519;
 pk=CHcwQp8GSoj25V/L1ZWNSQjWp9eSIb0s9LKr0Nm3WuE=
X-Endpoint-Received: by B4 Relay for alvin.sun@linux.dev/20260317 with
 auth_id=684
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tyr maps every BO write-combine, which only helps sequential
writes; reads and non-sequential writes are slow. Honor
DRM_PANTHOR_BO_WB_MMAP so userspace can choose write-back caching
for CPU-heavy buffers, as Panthor does.

Userspace is responsible for cache maintenance of WB_MMAP mappings.

Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
---
 drivers/gpu/drm/tyr/gem.rs | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index a4ee354cf3945..a89dd85fbc266 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -19,6 +19,7 @@
     page::PAGE_SIZE,
     prelude::*,
     sync::aref::ARef, //
+    uapi,             //
 };
 
 use crate::{
@@ -69,6 +70,11 @@ fn create_imported(_dev: &TyrDrmDevice, _size: usize) -> impl PinInit<Self, Erro
 /// Type alias for Tyr GEM buffer objects.
 pub(crate) type Bo = gem::shmem::Object<BoData>;
 
+/// Returns whether a BO should be mapped write-combine.
+pub(crate) fn should_map_wc(flags: u32) -> bool {
+    flags & uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_WB_MMAP == 0
+}
+
 /// Create a new GEM buffer object.
 #[expect(dead_code)]
 pub(crate) fn new_object(
@@ -87,7 +93,7 @@ pub(crate) fn new_object(
         ddev,
         aligned_size,
         shmem::ObjectConfig {
-            map_wc: true,
+            map_wc: should_map_wc(flags),
             parent_resv_obj: None,
         },
         BoCreateArgs { flags },

-- 
2.43.0


