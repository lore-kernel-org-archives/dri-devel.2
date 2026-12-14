Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6BB606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=URTbSu8v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FA4310ECED;
	Tue, 15 Dec 2026 00:00:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2227910ECED
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:00:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E00E84477C;
 Tue, 15 Dec 2026 00:00:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797292806;
 b=WcxtzpBj1NkzX1eXc31FkVJgRlo25QuZjjw1ZU+ba6b2m6VP69/vTFAcvCyMsLMspy8M
 Wr3JSDAi+YjxqtJLE3ygb9CFz4CxdgwQMtKWed5ozK5dzDjlOUi7GgikKlSMbMX31NuIu
 BMDcSrrNQf7+c+N0KjN2kW6RssDLxr/UqfzcJZzTQy9lzyE+E2SXmCFhi0sw6Mv2KSZ5N
 CGyn7He2DqTpdW281BwfyGLsT1jLsGXsP9cOllHowX/pSnwrEvD3Yi1ejXKARFKECjeih
 PjpSghs7NRPzKf27Lj0RJE9ggZnWR220/x+p7IozWY0+Izt1jBFf9YqJrh9XR9xIOeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797292806;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
 bh=AYxbtSVdmYmKH/bsioc34HBBGjL6gMpyDer9nlWrb1s=;
 b=ztLRwc6DuafsTrf3T94CL99EvZC2QLo9LFbo4i577FJGUClYRrfXcS2+u+cmbDIAwc+4
 VR1qDiXOWvZfTFfnR1B+0YE7T5fdrXjuHbrQi73uc5yxaC9E4XuT2upMafe70s6kyU8jz
 erUt3XIGa1xWIN3xEQMvykLS0HBABGDCk44a057ToB/PnhpKjeSWBkGIJPsKfIaa6jlzx
 btRYjh0occVRrNpuR+FEffgEGgiiZCK23PKGWZsWUS0W9N+8NU9JnF+SotoMxHhnwVWMq
 ejNSEN8onmGee7UFOdglhOrUaZH1UqpvtauQb41K91Dxqyhzozf16aLLcI9WuCK1EJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8E1711F01566;
 Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
 t=1797292806; bh=AYxbtSVdmYmKH/bsioc34HBBGjL6gMpyDer9nlWrb1s=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=URTbSu8vPk1JDifx4yoMzlR8O9b+b7x6+NTAhao3NLYiipBGCDgwjbycgxMDOG8A/
 SgYMd89hyHOliqehExoLYw2Ov6w8+1tA/NxEbwZ2R/9DmaL3eitorO/S3WIWeOwVX1
 2z9uiJGvBORS2WcYTuLZ6OLUOwg8ce0xuj4FjoR0=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1607053E0C;
 Tue, 15 Dec 2026 00:00:05 +0000 (UTC)
From: Alvin Sun <alvin.sun@linux.dev>
Date: Tue, 15 Dec 2026 07:47:45 +0800
Subject: [PATCH v8 2/9] rust: task: add task_size()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-tyr-ioctls-v8-2-d37cfdea70e6@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797292802; l=2487;
 i=alvin.sun@linux.dev; s=20260317; h=from:subject:message-id;
 bh=b+Ftpp8QkMvEVBKgBbKurPld99+c1OicbdsEllmLNJU=;
 b=j2eNUDW5O2Ar/8pNN7zD9GDeFB7if1k6usPEH2FFsec1onEnseenHLW8Q44i2fdGsoIHt0aub
 JcaHKKbcLTqD59iGvoLR2OOw5QWYKODUy2wMn4pSu9W9R6EWkwQtBA6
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

From: Sami Tolvanen <samitolvanen@google.com>

Tyr lets userspace pick GPU virtual addresses, so it needs the address
space size of the calling task to offer a GPU range that the CPU can
map at the same addresses. TASK_SIZE_OF() is a macro, so reading it
from Rust needs a helper.

Add CurrentTask::task_size(). It is bound to the current task because
TASK_SIZE_OF() falls back to TASK_SIZE on architectures that do not
define it, and TASK_SIZE describes the current task.

The C helper returns size_t so the value binds as usize, as
rust_helper_dma_max_mapping_size() does.

Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
Co-developed-by: Alvin Sun <alvin.sun@linux.dev>
Signed-off-by: Alvin Sun <alvin.sun@linux.dev>
---
 rust/helpers/task.c |  6 ++++++
 rust/kernel/task.rs | 12 ++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/rust/helpers/task.c b/rust/helpers/task.c
index b46b1433a67e8..f4c2972cb1a9b 100644
--- a/rust/helpers/task.c
+++ b/rust/helpers/task.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/kernel.h>
+#include <linux/mm.h>
 #include <linux/sched/task.h>
 
 __rust_helper void rust_helper_might_resched(void)
@@ -13,6 +14,11 @@ __rust_helper struct task_struct *rust_helper_get_current(void)
 	return current;
 }
 
+__rust_helper size_t rust_helper_current_task_size(void)
+{
+	return TASK_SIZE_OF(current);
+}
+
 __rust_helper void rust_helper_get_task_struct(struct task_struct *t)
 {
 	get_task_struct(t);
diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index a989c3f67fda0..9cfc72892ca89 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -325,6 +325,18 @@ pub fn mm(&self) -> Option<&MmWithUser> {
         Some(unsafe { MmWithUser::from_raw(mm) })
     }
 
+    /// Returns the size of the userspace address space of the current task.
+    ///
+    /// This is the first address above the userspace range, so it is smaller
+    /// for a task running in compat mode than for a native one. See
+    /// `TASK_SIZE_OF()` in [`include/linux/sched.h`](srctree/include/linux/sched.h).
+    #[doc(alias = "TASK_SIZE_OF")]
+    #[inline]
+    pub fn task_size(&self) -> usize {
+        // SAFETY: FFI call without preconditions, valid in any context.
+        unsafe { bindings::current_task_size() }
+    }
+
     /// Access the pid namespace of the current task.
     ///
     /// This function does not touch the refcount of the namespace or use RCU protection.

-- 
2.43.0


