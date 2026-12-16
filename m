Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AA8606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PtJoOHZ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B6C311259A;
	Wed, 16 Dec 2026 08:45:19 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CD3C11259A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797410712;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=nK+6qvXB7HqXwUkrOPTPAefTnU7PtcqSK+6/mlDzHbY=;
 b=PtJoOHZ5jPBB05LWtM5nG9iFRBneWD086J+GSSWRgG9ZaPIHwBh74wH/WR4HxqwJEaT0Zv
 /9f4+HJfqF7ln7Hiacra3NjB+N79BN8ROMKJ3apieZ87lnULWCCy/NtTy5Ra+m0vS0WYiv
 gj3Ywc3iFaYkik+7zbTqzIu4NicEWtk=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-94-kZnyuVO7PSq0a1Uc3k9xNg-1; Wed,
 16 Dec 2026 08:45:06 +0000
X-MC-Unique: kZnyuVO7PSq0a1Uc3k9xNg-1
X-Mimecast-MFC-AGG-ID: kZnyuVO7PSq0a1Uc3k9xNg_1797410703
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 171B11956094; Wed, 16 Dec 2026 08:45:03 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2DAF318004F9; Wed, 16 Dec 2026 08:44:56 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:23 +0100
Subject: [PATCH 5/7] rust: drm: add bridge consumer abstractions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=9818;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=6rKE9MC2wGCoBA53NlPt9UOgR22shEV2ycqXAbkUZC4=;
 b=dPO9ZkN+y3XnKyGjmFEfDlhL7/+2s8ipNVBbq/P2MBxNsgmc5lqccN1MelBPPQhGhw6yDsxAi
 tNjTiFts0HkBxjXAyfzBR20FxotbsKowEPpj1y4dCTUbznABPsu7HcW
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: Nv4_knDBO5hrsgMIC4XMbNKsRq-XmRZVBMmn6wZpwc4_1797410703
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

Add a Rust abstraction for the DRM bridge subsystem, covering
the consumer side of the bridge API.

`Bridge` wraps a reference-counted `struct drm_bridge` and
implements `AlwaysRefCounted`. It exposes consumer-side
operations (attaching the bridge to an encoder chain,
filling connector modes, and reading EDID data and notifying
hot plug detection status) and provides the `from_of_node()`
associated method for looking up a registered bridge by
device tree node.

`AttachFlags` wraps `enum drm_bridge_attach_flags` and allows
combining the flags passed to `attach()`.

Since `of_drm_find_and_get_bridge()` is a static inline stub
when `CONFIG_OF` is disabled, add a C helper so that it is
always callable from Rust bindings.

Following patches will handle the producer side.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/drm.c              |   8 ++
 rust/kernel/drm/bridge.rs       | 176 ++++++++++++++++++++++++++++++++++++++++
 rust/kernel/drm/mod.rs          |   1 +
 4 files changed, 186 insertions(+)

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 6e3a3044b909..0713927dc020 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -30,6 +30,7 @@
 
 #include <linux/acpi.h>
 #include <linux/gpu_buddy.h>
+#include <drm/drm_bridge.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_device.h>
 #include <drm/drm_drv.h>
diff --git a/rust/helpers/drm.c b/rust/helpers/drm.c
index 65f3f22b0e1d..470ec3b00122 100644
--- a/rust/helpers/drm.c
+++ b/rust/helpers/drm.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 
+#include <drm/drm_bridge.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gem_shmem_helper.h>
 #include <drm/drm_vma_manager.h>
@@ -75,4 +76,11 @@ rust_helper_drm_gem_shmem_object_mmap(struct drm_gem_object *obj, struct vm_area
 }
 
 #endif /* CONFIG_DRM_GEM_SHMEM_HELPER */
+
+__rust_helper struct drm_bridge *
+rust_helper_of_drm_find_and_get_bridge(struct device_node *np)
+{
+	return of_drm_find_and_get_bridge(np);
+}
+
 #endif /* CONFIG_DRM */
diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
new file mode 100644
index 000000000000..0cbf9492c30e
--- /dev/null
+++ b/rust/kernel/drm/bridge.rs
@@ -0,0 +1,176 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! DRM bridge abstractions.
+//!
+//! C header: [`include/drm/drm_bridge.h`](srctree/include/drm/drm_bridge.h)
+
+use crate::{
+    bindings,
+    drm::{
+        connector::{Connector, ConnectorStatus},
+        edid::Edid,
+        encoder::Encoder,
+    },
+    error::to_result,
+    of,
+    prelude::*,
+    sync::aref::{ARef, AlwaysRefCounted},
+    types::Opaque,
+};
+use core::ops::BitOr;
+use core::ptr::{null_mut, NonNull};
+
+/// Flags for [`Bridge::attach`].
+#[derive(Clone, Copy)]
+pub struct AttachFlags(bindings::drm_bridge_attach_flags);
+
+impl AttachFlags {
+    /// When this flag is set the bridge shall not create a drm_connector.
+    pub const NO_CONNECTOR: Self =
+        Self(bindings::drm_bridge_attach_flags_DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+}
+
+impl BitOr for AttachFlags {
+    type Output = Self;
+
+    fn bitor(self, rhs: Self) -> Self::Output {
+        Self(self.0 | rhs.0)
+    }
+}
+
+/// A DRM bridge object.
+///
+/// Wraps `struct drm_bridge`. Instances are reference-counted via `drm_bridge_get()` and
+/// `drm_bridge_put()`; use `ARef<Bridge>` to hold an owned reference.
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to a `struct drm_bridge` with a
+/// positive reference count.
+#[repr(transparent)]
+pub struct Bridge(Opaque<bindings::drm_bridge>);
+
+impl Bridge {
+    /// Creates a reference from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must be a valid, non-null `struct drm_bridge` pointer that remains
+    /// valid for the lifetime `'a`.
+    pub unsafe fn from_raw<'a>(ptr: *mut bindings::drm_bridge) -> &'a Self {
+        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    /// Returns the raw pointer to the underlying `struct drm_bridge`.
+    pub fn as_raw(&self) -> *mut bindings::drm_bridge {
+        self.0.get()
+    }
+
+    /// Called by a kms driver to link the bridge to an encoder's chain. The `previous`
+    /// argument specifies the previous bridge in the chain. If `None`, the bridge is
+    /// linked directly at the encoder's output. Otherwise it is linked at the
+    /// previous bridge's output.
+    ///
+    /// If non-`None`, the previous bridge must already be attached by a call to this
+    /// function.
+    ///
+    /// The bridge to be attached must have been previously added to the global
+    /// bridge list with `drm_bridge_add()`.
+    pub fn attach(
+        &self,
+        encoder: &Encoder,
+        previous: Option<&Bridge>,
+        flags: AttachFlags,
+    ) -> Result {
+        // SAFETY: `encoder.as_raw()`, `self.as_raw()` and the `previous` bridge
+        // (if any) are valid pointers by their type invariants. On success,
+        // `drm_bridge_attach()` takes its own reference on the attached bridge.
+        to_result(unsafe {
+            bindings::drm_bridge_attach(
+                encoder.as_raw(),
+                self.as_raw(),
+                previous.map_or(null_mut(), |p| p.as_raw()),
+                flags.0,
+            )
+        })
+    }
+
+    /// Fill all modes currently valid for the sink into the connector.
+    ///
+    /// If the bridge supports output modes retrieval, as reported by the
+    /// DRM_BRIDGE_OP_MODES bridge ops flag, call &drm_bridge_funcs.get_modes to
+    /// fill the connector with all valid modes and return the number of modes
+    /// added. Otherwise return 0.
+    pub fn get_modes(&self, connector: &Connector) -> Result<i32> {
+        // SAFETY: `self.as_raw()` and `connector.as_raw()` are valid pointers
+        // by their type invariants. The C function returns the number of modes
+        // added, or a negative errno on failure.
+        let ret = unsafe { bindings::drm_bridge_get_modes(self.as_raw(), connector.as_raw()) };
+        if ret < 0 {
+            Err(Error::from_errno(ret))
+        } else {
+            Ok(ret)
+        }
+    }
+
+    /// Notify the bridge of a hot plug detection status change.
+    ///
+    /// Call &drm_bridge_funcs.hpd_notify with the given status, and the
+    /// previously registered hot plug detection callback, if any. This function
+    /// is meant to be called by bridge drivers, in case of a change in the
+    /// output status, and should only be used in combination with
+    /// DRM_BRIDGE_OP_HPD.
+    pub fn hpd_notify(&self, status: ConnectorStatus) {
+        // SAFETY: `self.as_raw()` is a valid pointer by the type invariants,
+        // and `status` maps to a valid `enum drm_connector_status` value.
+        unsafe { bindings::drm_bridge_hpd_notify(self.as_raw(), status as _) }
+    }
+
+    /// Read the EDID data of the connected display.
+    ///
+    /// If the bridge supports output EDID retrieval, as reported by the
+    /// DRM_BRIDGE_OP_EDID bridge ops flag, call &drm_bridge_funcs.edid_read to
+    /// get the EDID and return it. Otherwise return `None`.
+    ///
+    /// Ownership of the returned EDID is transferred to the caller; it is
+    /// released when the returned [`Edid`] is dropped.
+    pub fn edid_read(&self, connector: &Connector) -> Option<Edid> {
+        // SAFETY: `self.as_raw()` and `connector.as_raw()` are valid pointers
+        // by their type invariants. Ownership of the returned EDID is
+        // transferred to us; the caller frees it via `drm_edid_free()`.
+        let ptr = unsafe { bindings::drm_bridge_edid_read(self.as_raw(), connector.as_raw()) };
+        Edid::from_raw_owned(ptr)
+    }
+
+    /// Look up a bridge by device tree node.
+    ///
+    /// Returns the bridge registered for `node` with its reference count
+    /// incremented, or `ENODEV` if no bridge is registered for the node.
+    pub fn from_of_node(node: &of::Node) -> Result<ARef<Self>> {
+        // SAFETY: `node.as_raw()` is a valid `struct device_node` pointer by
+        // the type invariants. The function returns NULL when no bridge is
+        // registered for the node, and a bridge with an incremented
+        // reference count otherwise.
+        let ptr = unsafe { bindings::of_drm_find_and_get_bridge(node.as_raw().cast_mut()) };
+        if ptr.is_null() {
+            return Err(ENODEV);
+        }
+        // SAFETY: `ptr` is non-null and we own the reference count taken by
+        // the lookup; the new `ARef` takes it over.
+        Ok(unsafe { ARef::from_raw(NonNull::new_unchecked(ptr.cast())) })
+    }
+}
+
+// SAFETY: By the type invariants, this type is always refcounted.
+unsafe impl AlwaysRefCounted for Bridge {
+    fn inc_ref(&self) {
+        // SAFETY: The type invariant guarantees the pointer is valid.
+        unsafe { bindings::drm_bridge_get(self.as_raw()) };
+    }
+
+    unsafe fn dec_ref(obj: NonNull<Self>) {
+        // SAFETY: The existence of `obj` guarantees the refcount is positive.
+        unsafe { bindings::drm_bridge_put(obj.cast().as_ptr()) };
+    }
+}
diff --git a/rust/kernel/drm/mod.rs b/rust/kernel/drm/mod.rs
index 954ae3c932f1..58da59824eef 100644
--- a/rust/kernel/drm/mod.rs
+++ b/rust/kernel/drm/mod.rs
@@ -2,6 +2,7 @@
 
 //! DRM subsystem abstractions.
 
+pub mod bridge;
 pub mod connector;
 pub mod device;
 pub mod driver;

-- 
2.55.0

