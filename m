Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEA7606A329
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hN3x0Ozh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 609BE11258A;
	Wed, 16 Dec 2026 08:44:54 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF0D1112598
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797410686;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LI27MH8vx1q0yAal5EWRWHTXaIbBPxjgbudJovodk7A=;
 b=hN3x0Ozh2SHkYbiY6hNKKPcqXi+85tH+dD8aw9iZXC7JPcMvEFXHq/097++z31Asw8EDMg
 bwdap7MIkMJiAYZtLIeQ6WHzfiTaqaipgA6iduOwt9P8J5AxsInfEVjQAkBplMatlz+hVP
 qAzyNE8AkQKjEPpjF50Fv/Dn3/OiYMA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-279-N4BAH9fdPrK9G7dA9Lgzcw-1; Wed,
 16 Dec 2026 08:44:41 +0000
X-MC-Unique: N4BAH9fdPrK9G7dA9Lgzcw-1
X-Mimecast-MFC-AGG-ID: N4BAH9fdPrK9G7dA9Lgzcw_1797410678
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 427C119560AD; Wed, 16 Dec 2026 08:44:38 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 284EA18004F9; Wed, 16 Dec 2026 08:44:31 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:19 +0100
Subject: [PATCH 1/7] rust: of: add Node type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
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
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=4346;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=VoO7aYV8UQ7K9LZOgbXaFV+sL91XeZ2Q8ptELr+89vY=;
 b=rr3iwp2S+C7ucwXPU/98GiEvlska8/3b8y6Bl3kjDctmUkWqvBx1e2P2nY8mn93rmAc7sT83a
 AnaO64QaVm+BRHm6p/XE4P7Gcx5tegFcyN5JDSdPpulFIjWeFTmUXmy
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: tlDPZ_SFM76O-Z_AYaBGfdEUHJZoJ-Vm3Seul56yUAQ_1797410678
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a Rust abstraction for `struct device_node`, the device
tree node type.

`Node` wraps `struct device_node` type pointer and implements
`AlwaysRefCounted`, allowing owned references to device
tree nodes to be held. To do so, add C helpers to make
them always accessible from Rust bindings, independently
from the configuration.

This abstraction is needed for subsequent patches, in particular
for creating drm_bridge instances from a device's node.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/helpers/device.c |  5 +++++
 rust/helpers/of.c     | 10 +++++++++
 rust/kernel/of.rs     | 60 +++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 75 insertions(+)

diff --git a/rust/helpers/device.c b/rust/helpers/device.c
index 3be4ee590784..d6087ac862c6 100644
--- a/rust/helpers/device.c
+++ b/rust/helpers/device.c
@@ -30,3 +30,8 @@ __rust_helper const char *rust_helper_dev_name(const struct device *dev)
 {
 	return dev_name(dev);
 }
+
+__rust_helper struct device_node *rust_helper_device_of_node(const struct device *dev)
+{
+	return dev->of_node;
+}
diff --git a/rust/helpers/of.c b/rust/helpers/of.c
index 8f62ca69e8ba..dca306852975 100644
--- a/rust/helpers/of.c
+++ b/rust/helpers/of.c
@@ -6,3 +6,13 @@ __rust_helper bool rust_helper_is_of_node(const struct fwnode_handle *fwnode)
 {
 	return is_of_node(fwnode);
 }
+
+__rust_helper struct device_node *rust_helper_of_node_get(struct device_node *node)
+{
+	return of_node_get(node);
+}
+
+__rust_helper void rust_helper_of_node_put(struct device_node *node)
+{
+	of_node_put(node);
+}
diff --git a/rust/kernel/of.rs b/rust/kernel/of.rs
index d0318f62afd7..5a146100ae02 100644
--- a/rust/kernel/of.rs
+++ b/rust/kernel/of.rs
@@ -4,9 +4,13 @@
 
 use crate::{
     bindings,
+    device::Device,
     device_id::{RawDeviceId, RawDeviceIdIndex},
     prelude::*,
+    sync::aref::AlwaysRefCounted,
+    types::Opaque,
 };
+use core::ptr::NonNull;
 
 /// IdTable type for OF drivers.
 pub type IdTable<T> = &'static dyn kernel::device_id::IdTable<DeviceId, T>;
@@ -53,3 +57,59 @@ macro_rules! of_device_table {
         $crate::module_device_table!("of", $crate::of::DeviceId, $($tt)*);
     };
 }
+
+/// A device tree node (`struct device_node`).
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to a `struct device_node`
+/// with a positive reference count.
+#[repr(transparent)]
+pub struct Node(Opaque<bindings::device_node>);
+
+impl Node {
+    /// Creates a reference from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must be a valid, non-null `struct device_node` pointer that remains
+    /// valid for the lifetime `'a`.
+    pub unsafe fn from_raw<'a>(ptr: *const bindings::device_node) -> &'a Self {
+        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    /// Returns the raw pointer to the underlying `struct device_node`.
+    pub(crate) fn as_raw(&self) -> *const bindings::device_node {
+        self.0.get() as _
+    }
+
+    /// Returns the device tree node of `dev`, if it has one.
+    ///
+    /// The returned reference is borrowed from `dev`: the device keeps its
+    /// node for as long as it exists.
+    pub fn from_device<'a>(dev: &'a Device) -> Option<&'a Self> {
+        // SAFETY: By the type invariants, `dev.as_raw()` is a valid pointer to a
+        // `struct device`.
+        let ptr = unsafe { bindings::device_of_node(dev.as_raw()) };
+        if ptr.is_null() {
+            return None;
+        }
+        // SAFETY: `ptr` is non-null, as checked above, and lives for as long as
+        // `dev`.
+        Some(unsafe { Self::from_raw(ptr) })
+    }
+}
+
+// SAFETY: By the type invariants, this type is always refcounted.
+unsafe impl AlwaysRefCounted for Node {
+    fn inc_ref(&self) {
+        // SAFETY: The type invariant guarantees the pointer is valid.
+        unsafe { bindings::of_node_get(self.as_raw().cast_mut()) };
+    }
+
+    unsafe fn dec_ref(obj: NonNull<Self>) {
+        // SAFETY: The safety requirements guarantee that the refcount is non-zero.
+        unsafe { bindings::of_node_put(obj.cast().as_ptr()) };
+    }
+}

-- 
2.55.0

