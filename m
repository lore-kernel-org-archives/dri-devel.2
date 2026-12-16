Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F63606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=axmDEmea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B175112594;
	Wed, 16 Dec 2026 08:45:11 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77C08112594
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797410703;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=i4EnGFEw8MzAZs9xi5LwFy8RccsMFtanCIKUSVE09FM=;
 b=axmDEmeah5XTJAh/JuWpE9ZVP9HUcxlLJ+z84rUQdNLHB/EusDkhQpVPocad+igZ3G6ffz
 aJjAmOacai9zldf6dxSONAwetdt8behWje2as4QvDhlW8hC+8NIhHKiZp3jOSsyNp2JxE7
 1ZENqWIBuDeQMIuLu74Eojq+vZG0qGo=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-651-afXQJ0uzMreh4kaDPO5WZA-1; Wed,
 16 Dec 2026 08:44:59 +0000
X-MC-Unique: afXQJ0uzMreh4kaDPO5WZA-1
X-Mimecast-MFC-AGG-ID: afXQJ0uzMreh4kaDPO5WZA_1797410697
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C0C5B1956044; Wed, 16 Dec 2026 08:44:56 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 22F6B180034F; Wed, 16 Dec 2026 08:44:50 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:22 +0100
Subject: [PATCH 4/7] rust: drm: add EDID abstraction
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-drm_bridge_bindings-v1-4-6d6239c260c0@redhat.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=6065;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=nUd8EtVgFbfLHGMIXrXkxzC2xWOSXTDsohVW3oFd4/Y=;
 b=rqE9giELd3xD+U580ptvHJjyukPIR2x/7kISdeLF/XmKnLzxmPt3gqNiQqyM0e78mvu8DOL+v
 4T2n/8u6XaJDkI3zJrRaFviNIxt2CDwAopbzZrefS3RgODGeySLM46a
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: Yi5-7PoKSnvu6NqHKFsf-dgUDeMh9RHyytfemyHYRjI_1797410697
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

Add a Rust abstraction for `struct drm_edid`, the kernel's
wrapper around an EDID data blob.

The `Edid` owns the underlying `struct drm_edid` and releases it
via `drm_edid_free()` in `Drop`. Reading EDID data is supported
over an I2C DDC adapter (`read_ddc()`), and through a custom
transport implementing `EdidReadBlocks` trait (`read_custom()`).
Additionally, `I2cAdapter::as_raw()` is made to `pub(create)` so
it can be passed to the C side.

This abstraction is needed by the DRM bridge abstractions added
in the following patches.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/drm/edid.rs         | 96 +++++++++++++++++++++++++++++++++++++++++
 rust/kernel/drm/mod.rs          |  1 +
 rust/kernel/i2c.rs              |  2 +-
 4 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 82e0806059bc..6e3a3044b909 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -33,6 +33,7 @@
 #include <drm/drm_connector.h>
 #include <drm/drm_device.h>
 #include <drm/drm_drv.h>
+#include <drm/drm_edid.h>
 #include <drm/drm_encoder.h>
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
diff --git a/rust/kernel/drm/edid.rs b/rust/kernel/drm/edid.rs
new file mode 100644
index 000000000000..d536f9d6a504
--- /dev/null
+++ b/rust/kernel/drm/edid.rs
@@ -0,0 +1,96 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! DRM EDID abstraction.
+//!
+//! C header: [`include/drm/drm_edid.h`](srctree/include/drm/drm_edid.h)
+
+use crate::{
+    bindings,
+    drm::connector::Connector,
+    error::Result,
+    ffi::{c_int, c_uint, c_void},
+    i2c,
+};
+use core::ptr::NonNull;
+
+/// Transport for reading EDID blocks, passed to [`Edid::read_custom`].
+pub trait EdidReadBlocks {
+    /// Reads `buf.len()` bytes from EDID `block` number `block` into `buf`.
+    fn read_block(&mut self, buf: &mut [u8], block: u32) -> Result;
+}
+
+/// An EDID (`struct drm_edid`)
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to an owned
+/// `struct drm_edid`.
+pub struct Edid(NonNull<bindings::drm_edid>);
+
+impl Edid {
+    /// Creates an owned instance from a raw pointer returned by the C EDID
+    /// API, taking over its ownership. Returns `None` if `ptr` is NULL.
+    pub(crate) fn from_raw_owned(ptr: *const bindings::drm_edid) -> Option<Self> {
+        NonNull::new(ptr.cast_mut()).map(Self)
+    }
+
+    /// Read EDID using the given I2C adapter.
+    ///
+    /// The EDID may be overridden using debugfs override_edid or firmware EDID,
+    /// in this priority order. Having either of them bypasses actual EDID reads.
+    pub fn read_ddc(connector: &Connector, ddc: &i2c::I2cAdapter) -> Option<Self> {
+        // SAFETY: `connector.as_raw()` and `ddc.as_raw()` are valid pointers
+        // by their type invariants. On success, ownership of the returned
+        // EDID is transferred to us; on failure, NULL is returned.
+        let ptr = unsafe { bindings::drm_edid_read_ddc(connector.as_raw(), ddc.as_raw()) };
+        Self::from_raw_owned(ptr)
+    }
+
+    /// When the I2C adapter connected to the DDC bus is hidden behind a device that
+    /// exposes a different interface to read EDID blocks this function can be used
+    /// to get EDID data using a custom block read function.
+    ///
+    /// As in the general case the DDC bus is accessible by the kernel at the I2C
+    /// level, drivers must make all reasonable efforts to expose it as an I2C
+    /// adapter instead of abusing this function.
+    ///
+    /// The EDID may be overridden using debugfs override_edid or firmware EDID,
+    /// in this priority order. Having either of them bypasses actual EDID reads.
+    pub fn read_custom<R: EdidReadBlocks>(connector: &Connector, reader: &mut R) -> Option<Self> {
+        // SAFETY: `reader` is valid for the duration of the call.
+        // `drm_edid_read_custom()` invokes `read_block` synchronously and
+        // does not retain the context. Ownership of the returned EDID is
+        // transferred to us on success.
+        let ptr = unsafe {
+            bindings::drm_edid_read_custom(
+                connector.as_raw(),
+                Some(read_block_trampoline::<R>),
+                reader as *mut R as *mut c_void,
+            )
+        };
+        Self::from_raw_owned(ptr)
+    }
+}
+
+impl Drop for Edid {
+    fn drop(&mut self) {
+        // SAFETY: per the invariants, we own `self.0`.
+        unsafe { bindings::drm_edid_free(self.0.as_ptr()) };
+    }
+}
+
+unsafe extern "C" fn read_block_trampoline<R: EdidReadBlocks>(
+    ctx: *mut c_void,
+    buf: *mut u8,
+    block: c_uint,
+    len: usize,
+) -> c_int {
+    // SAFETY: `ctx` is the `&mut R` we passed in, valid for this synchronous
+    // call; `buf` is writable for `len` bytes per the C contract.
+    let reader = unsafe { &mut *(ctx as *mut R) };
+    let slice = unsafe { core::slice::from_raw_parts_mut(buf, len) };
+    match reader.read_block(slice, block) {
+        Ok(()) => 0,
+        Err(e) => e.to_errno(),
+    }
+}
diff --git a/rust/kernel/drm/mod.rs b/rust/kernel/drm/mod.rs
index 67d97915740b..954ae3c932f1 100644
--- a/rust/kernel/drm/mod.rs
+++ b/rust/kernel/drm/mod.rs
@@ -5,6 +5,7 @@
 pub mod connector;
 pub mod device;
 pub mod driver;
+pub mod edid;
 pub mod encoder;
 pub mod file;
 pub mod gem;
diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b4ff25c830fc..84bbbf71cd5d 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -379,7 +379,7 @@ pub struct I2cAdapter<Ctx: device::DeviceContext = device::Normal>(
 );
 
 impl<Ctx: device::DeviceContext> I2cAdapter<Ctx> {
-    fn as_raw(&self) -> *mut bindings::i2c_adapter {
+    pub(crate) fn as_raw(&self) -> *mut bindings::i2c_adapter {
         self.0.get()
     }
 }

-- 
2.55.0

