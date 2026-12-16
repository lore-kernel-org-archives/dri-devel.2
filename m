Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2296606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQL0XElD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16ECD11259B;
	Wed, 16 Dec 2026 08:45:24 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DDE511259B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797410716;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t1ckDSk37omoNdnXhDe9xpzAnDmVKz0r/kEoGM6Dmzc=;
 b=YQL0XElDcq9cKgSQrbL9zhTxukRf8k8TV4A5XOeWc5QSaXgVc/AED1VwM+ssen+GY3B6fD
 9sakuTPqMMeqtQtKPlTFeJxI0VyL0dX9e8417gvRFqaOSPzdNh115sOsGDeh2KvEIate5+
 M/4sK2ShKi6pYTKD4b4xElDz4QHGajw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-612-S6K-WZmrOTatBdM67cYnQw-1; Wed,
 16 Dec 2026 08:45:12 +0000
X-MC-Unique: S6K-WZmrOTatBdM67cYnQw-1
X-Mimecast-MFC-AGG-ID: S6K-WZmrOTatBdM67cYnQw_1797410709
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7740018004DF; Wed, 16 Dec 2026 08:45:09 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 77DF4180034C; Wed, 16 Dec 2026 08:45:03 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:24 +0100
Subject: [PATCH 6/7] rust: drm: add bridge producer abstractions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-drm_bridge_bindings-v1-6-6d6239c260c0@redhat.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=44676;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=270MgvhNkBcPSiMx4jPVRKTeZN2SWvaEDHlb7rFwAkE=;
 b=h43VPQkvmnWq43gqVzcFiYMvQXlNvCTjmUdSMECl1BXWB/PVkK/PpOw7SwXdCCdbijoLchSjY
 5gGq/k+4DONCGsMkYQhZ3sBtB/m01DYAM8CYFjSHLnAElAcIR3Vm0qM
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: zZEmUFrWTTv_r6BnxLQVEKOyn6vHlKpQL0JpQo8zFEM_1797410709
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

Add the producer side of the DRM bridge abstraction: registering
a bridge driver and its callbacks.

`BridgeFuncs` is a `#[vtable]` trait that bridge drivers implement
to provide their callbacks. `BridgeFuncsVTable` builds a
`struct drm_bridge_funcs` from `BridgeFuncs` through `extern "C"`
trampolines, using the `HAS_*` flags generated by `#[vtable]` to
populate optional callbacks selectively and to derive
`drm_bridge->ops`, so a bridge cannot advertise an operation flag
without implementing the corresponding hook. The mandatory atomic
state hooks are always wired to the C helpers, as
`drm_bridge_attach()` invokes them unconditionally through
`drm_bridge_priv_state_funcs`.

The atomic callbacks (`atomic_pre_enable`, `atomic_enable`,
`atomic_disable` and `atomic_post_disable`) do not expose the
`struct drm_atomic_state` parameter yet. Bridges that need to
inspect the atomic commit state cannot be implemented until
bridge state support is added.

`BridgeContainer<T>` is a `#[repr(C)]` struct embedding `ManuallyDrop<T>`
at offset zero followed by the `drm_bridge`, so `__devm_drm_bridge_alloc`
allocates both in a single `kzalloc` call. A separate
`devm_add_action_or_reset` runs T's destructor before the block is
reclaimed.

`Bridge::new` wraps `__devm_drm_bridge_alloc`, fills `of_node`, `ops`
and `type_`, and returns an `ARef<Bridge>`; `Registration::register`
adds the bridge to the global registry, following the pattern
established by the panel abstraction.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/bindings/bindings_helper.h |   1 +
 rust/kernel/drm/bridge.rs       | 950 +++++++++++++++++++++++++++++++++++++++-
 rust/kernel/drm/edid.rs         |  11 +
 3 files changed, 959 insertions(+), 3 deletions(-)

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 0713927dc020..427c5c0f64fe 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -30,6 +30,7 @@
 
 #include <linux/acpi.h>
 #include <linux/gpu_buddy.h>
+#include <drm/drm_atomic_state_helper.h>
 #include <drm/drm_bridge.h>
 #include <drm/drm_connector.h>
 #include <drm/drm_device.h>
diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
index 0cbf9492c30e..00b7e54b55bd 100644
--- a/rust/kernel/drm/bridge.rs
+++ b/rust/kernel/drm/bridge.rs
@@ -6,19 +6,23 @@
 
 use crate::{
     bindings,
+    device::Device,
     drm::{
-        connector::{Connector, ConnectorStatus},
+        connector::{Connector, ConnectorStatus, ConnectorType},
         edid::Edid,
         encoder::Encoder,
     },
-    error::to_result,
+    error::{from_err_ptr, to_result},
     of,
     prelude::*,
     sync::aref::{ARef, AlwaysRefCounted},
     types::Opaque,
 };
+use core::marker::PhantomData;
+use core::mem::{offset_of, ManuallyDrop, MaybeUninit};
 use core::ops::BitOr;
-use core::ptr::{null_mut, NonNull};
+use core::ptr::{null, null_mut, NonNull};
+use pin_init::zeroed;
 
 /// Flags for [`Bridge::attach`].
 #[derive(Clone, Copy)]
@@ -38,6 +42,244 @@ fn bitor(self, rhs: Self) -> Self::Output {
     }
 }
 
+/// Hardware support status of a mode.
+///
+/// This enum is used to filter out modes not supported by the driver/hardware
+/// combination.
+///
+/// C header: [`include/drm/drm_modes.h`](srctree/include/drm/drm_modes.h)
+#[repr(i32)]
+pub enum ModeStatus {
+    /// Mode OK.
+    Ok = 0,
+    /// Horizontal sync out of range.
+    Hsync = 1,
+    /// Vertical sync out of range.
+    Vsync = 2,
+    /// Mode has illegal horizontal timings.
+    HIllegal = 3,
+    /// Mode has illegal vertical timings.
+    VIllegal = 4,
+    /// Requires an unsupported linepitch.
+    BadWidth = 5,
+    /// No mode with a matching name.
+    Nomode = 6,
+    /// Interlaced mode not supported.
+    NoInterlace = 7,
+    /// Doublescan mode not supported.
+    NoDoublescan = 8,
+    /// Multiscan mode not supported.
+    NoVscan = 9,
+    /// Insufficient video memory.
+    Mem = 10,
+    /// Mode width too large for specified virtual size.
+    VirtualX = 11,
+    /// Mode height too large for specified virtual size.
+    VirtualY = 12,
+    /// Insufficient video memory given virtual size.
+    MemVirt = 13,
+    /// No fixed clock available.
+    Noclock = 14,
+    /// Clock required is too high.
+    ClockHigh = 15,
+    /// Clock required is too low.
+    ClockLow = 16,
+    /// Clock/mode isn't in a `ClockRange`.
+    ClockRange = 17,
+    /// Horizontal timing was out of range.
+    BadHvalue = 18,
+    /// Vertical timing was out of range.
+    BadVvalue = 19,
+    /// VScan value out of range.
+    BadVscan = 20,
+    /// Horizontal sync too narrow.
+    HsyncNarrow = 21,
+    /// Horizontal sync too wide.
+    HsyncWide = 22,
+    /// Horizontal blanking too narrow.
+    HblankNarrow = 23,
+    /// Horizontal blanking too wide.
+    HblankWide = 24,
+    /// Vertical sync too narrow.
+    VsyncNarrow = 25,
+    /// Vertical sync too wide.
+    VsyncWide = 26,
+    /// Vertical blanking too narrow.
+    VblankNarrow = 27,
+    /// Vertical blanking too wide.
+    VblankWide = 28,
+    /// Exceeds panel dimensions.
+    Panel = 29,
+    /// Width too large for interlaced mode.
+    InterlaceWidth = 30,
+    /// Only one width is supported.
+    OneWidth = 31,
+    /// Only one height is supported.
+    OneHeight = 32,
+    /// Only one resolution is supported.
+    OneSize = 33,
+    /// Monitor doesn't accept reduced blanking.
+    NoReduced = 34,
+    /// Stereo modes not supported.
+    NoStereo = 35,
+    /// YCbCr 4:2:0 modes not supported.
+    No420 = 36,
+    /// Mode has become stale.
+    Stale = -3,
+    /// Unspecified reason.
+    Bad = -2,
+    /// Error condition.
+    Error = -1,
+}
+
+impl TryFrom<i32> for ModeStatus {
+    type Error = Error;
+
+    fn try_from(v: i32) -> Result<Self> {
+        match v {
+            0 => Ok(Self::Ok),
+            1 => Ok(Self::Hsync),
+            2 => Ok(Self::Vsync),
+            3 => Ok(Self::HIllegal),
+            4 => Ok(Self::VIllegal),
+            5 => Ok(Self::BadWidth),
+            6 => Ok(Self::Nomode),
+            7 => Ok(Self::NoInterlace),
+            8 => Ok(Self::NoDoublescan),
+            9 => Ok(Self::NoVscan),
+            10 => Ok(Self::Mem),
+            11 => Ok(Self::VirtualX),
+            12 => Ok(Self::VirtualY),
+            13 => Ok(Self::MemVirt),
+            14 => Ok(Self::Noclock),
+            15 => Ok(Self::ClockHigh),
+            16 => Ok(Self::ClockLow),
+            17 => Ok(Self::ClockRange),
+            18 => Ok(Self::BadHvalue),
+            19 => Ok(Self::BadVvalue),
+            20 => Ok(Self::BadVscan),
+            21 => Ok(Self::HsyncNarrow),
+            22 => Ok(Self::HsyncWide),
+            23 => Ok(Self::HblankNarrow),
+            24 => Ok(Self::HblankWide),
+            25 => Ok(Self::VsyncNarrow),
+            26 => Ok(Self::VsyncWide),
+            27 => Ok(Self::VblankNarrow),
+            28 => Ok(Self::VblankWide),
+            29 => Ok(Self::Panel),
+            30 => Ok(Self::InterlaceWidth),
+            31 => Ok(Self::OneWidth),
+            32 => Ok(Self::OneHeight),
+            33 => Ok(Self::OneSize),
+            34 => Ok(Self::NoReduced),
+            35 => Ok(Self::NoStereo),
+            36 => Ok(Self::No420),
+            -3 => Ok(Self::Stale),
+            -2 => Ok(Self::Bad),
+            -1 => Ok(Self::Error),
+            _ => Err(EINVAL),
+        }
+    }
+}
+
+/// Display information (`struct drm_display_info`).
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to a `struct
+/// drm_display_info`.
+#[repr(transparent)]
+pub struct DisplayInfo(Opaque<bindings::drm_display_info>);
+
+impl DisplayInfo {
+    /// Creates a reference to a [`DisplayInfo`] from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must be a valid, non-null `struct drm_display_info` pointer that
+    /// remains valid for at least the lifetime `'a`.
+    pub(crate) unsafe fn from_raw<'a>(ptr: *mut bindings::drm_display_info) -> &'a Self {
+        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+}
+
+/// A DRM display mode (`struct drm_display_mode`).
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to a `struct
+/// drm_display_mode`.
+#[repr(transparent)]
+pub struct DisplayMode(Opaque<bindings::drm_display_mode>);
+
+impl DisplayMode {
+    /// Creates a reference to a [`DisplayMode`] from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must be a valid, non-null `struct drm_display_mode` pointer that
+    /// remains valid for at least the lifetime `'a`.
+    pub(crate) unsafe fn from_raw<'a>(ptr: *mut bindings::drm_display_mode) -> &'a Self {
+        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    /// Returns the dot clock frequency in kHz.
+    pub fn clock(&self) -> i32 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).clock }
+    }
+
+    /// Returns the horizontal display resolution.
+    pub fn hdisplay(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).hdisplay }
+    }
+
+    /// Returns the horizontal sync start position.
+    pub fn hsync_start(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).hsync_start }
+    }
+
+    /// Returns the horizontal sync end position.
+    pub fn hsync_end(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).hsync_end }
+    }
+
+    /// Returns the horizontal total size.
+    pub fn htotal(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).htotal }
+    }
+
+    /// Returns the vertical display resolution.
+    pub fn vdisplay(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).vdisplay }
+    }
+
+    /// Returns the vertical sync start position.
+    pub fn vsync_start(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).vsync_start }
+    }
+
+    /// Returns the vertical sync end position.
+    pub fn vsync_end(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).vsync_end }
+    }
+
+    /// Returns the vertical total size.
+    pub fn vtotal(&self) -> u16 {
+        // SAFETY: The inner pointer is valid per the type invariants.
+        unsafe { (*self.0.get()).vtotal }
+    }
+}
+
 /// A DRM bridge object.
 ///
 /// Wraps `struct drm_bridge`. Instances are reference-counted via `drm_bridge_get()` and
@@ -51,6 +293,75 @@ fn bitor(self, rhs: Self) -> Self::Output {
 pub struct Bridge(Opaque<bindings::drm_bridge>);
 
 impl Bridge {
+    /// Allocates and initialises a new bridge, together with its driver
+    /// data.
+    ///
+    /// The bridge is allocated with `devm_drm_bridge_alloc()` semantics: the
+    /// initial reference count is dropped when `dev` is unbound, and `T` is
+    /// dropped at that point too. Use [`Registration::register`] to add the
+    /// bridge to the global bridge registry.
+    pub fn new<T: BridgeFuncs>(dev: &Device, data: T, type_: ConnectorType) -> Result<ARef<Self>> {
+        // SAFETY: `dev` is valid by its type invariants;
+        // `BridgeFuncsVTable::build()` returns a valid, static
+        // `drm_bridge_funcs` pointer.
+        let container = from_err_ptr(unsafe {
+            bindings::__devm_drm_bridge_alloc(
+                dev.as_raw(),
+                core::mem::size_of::<BridgeContainer<T>>(),
+                offset_of!(BridgeContainer<T>, bridge),
+                BridgeFuncsVTable::<T>::build(),
+            )
+        })? as *mut BridgeContainer<T>;
+
+        // SAFETY: `container` is a valid pointer to the block allocated by
+        // `__devm_drm_bridge_alloc`, whose `data` field has not been
+        // initialised yet.
+        unsafe {
+            core::ptr::write(
+                core::ptr::addr_of_mut!((*container).data),
+                ManuallyDrop::new(data),
+            );
+        };
+
+        // SAFETY:
+        // - `dev.as_raw()` is a pointer to a valid and bound device.
+        // - `container.cast()` is a valid pointer to the initialised
+        //   `BridgeContainer<T>`.
+        to_result(unsafe {
+            // `devm_add_action_or_reset` calls `drop_bridge_data` on failure,
+            // so `data` is dropped even if this registration fails.
+            // Registering after `__devm_drm_bridge_alloc` ensures devres LIFO
+            // order: `drop_bridge_data` runs before the initial bridge
+            // reference is dropped, and thus before the container is freed.
+            bindings::devm_add_action_or_reset(
+                dev.as_raw(),
+                Some(drop_bridge_data::<T>),
+                container.cast(),
+            )
+        })?;
+
+        // SAFETY: `__devm_drm_bridge_alloc` was successful, hence `raw` points
+        // to the initialised `drm_bridge` at the given offset in the block.
+        let raw = unsafe {
+            (container as *mut u8)
+                .add(offset_of!(BridgeContainer<T>, bridge))
+                .cast::<bindings::drm_bridge>()
+        };
+
+        // SAFETY: `raw` is valid per the above; the three fields are
+        // expected to be filled by the driver before registration.
+        unsafe {
+            (*raw).of_node =
+                of::Node::from_device(dev).map_or(null_mut(), |n| n.as_raw().cast_mut());
+            (*raw).ops = BridgeFuncsVTable::<T>::ops();
+            (*raw).type_ = type_ as i32;
+        }
+
+        // SAFETY: `__devm_drm_bridge_alloc` was successful, hence `raw` is
+        // valid and the refcount is non-zero.
+        Ok(unsafe { ARef::from_raw(NonNull::new_unchecked(raw.cast())) })
+    }
+
     /// Creates a reference from a raw pointer.
     ///
     /// # Safety
@@ -174,3 +485,636 @@ unsafe fn dec_ref(obj: NonNull<Self>) {
         unsafe { bindings::drm_bridge_put(obj.cast().as_ptr()) };
     }
 }
+
+/// Operations implemented by a DRM bridge driver.
+///
+/// Implement this trait to provide a DRM bridge driver and its callbacks. Use
+/// [`Bridge::new`] to allocate the bridge, passing the driver data as `T`.
+///
+/// The atomic hooks do not expose the `struct drm_atomic_state` parameter in
+/// this version of the abstraction; the state passed by the DRM core is
+/// dropped by the trampolines.
+///
+/// C header: [`include/drm/drm_bridge.h`](srctree/include/drm/drm_bridge.h)
+#[vtable]
+pub trait BridgeFuncs {
+    /// This callback is invoked whenever our bridge is being attached to a
+    /// [`Encoder`]. The flags argument tunes the behaviour of the attach
+    /// operation (see DRM_BRIDGE_ATTACH_*).
+    fn attach(&self, _bridge: &Bridge, _encoder: &Encoder, _flags: AttachFlags) -> Result {
+        Ok(())
+    }
+
+    /// This callback is invoked whenever our bridge is being detached from a
+    /// [`Encoder`].
+    fn detach(&self, _bridge: &Bridge) {}
+
+    /// This callback is used to check if a specific mode is valid in this
+    /// bridge. This should be implemented if the bridge has some sort of
+    /// restriction in the modes it can display. For example, a given bridge
+    /// may be responsible to set a clock value. If the clock can not
+    /// produce all the values for the available modes then this callback
+    /// can be used to restrict the number of modes to only the ones that
+    /// can be displayed.
+    fn mode_valid(&self, _bridge: &Bridge, _info: &DisplayInfo, _mode: &DisplayMode) -> ModeStatus {
+        ModeStatus::Ok
+    }
+
+    /// This callback is used to validate and adjust a mode. The parameter
+    /// mode is the display mode that should be fed to the next element in
+    /// the display chain, either the final &drm_connector or the next
+    /// &drm_bridge. The parameter adjusted_mode is the input mode the bridge
+    /// requires. It can be modified by this callback and does not need to
+    /// match mode. See also &drm_crtc_state.adjusted_mode for more details.
+    ///
+    /// This is the only hook that allows a bridge to reject a modeset. If
+    /// this function passes all other callbacks must succeed for this
+    /// configuration.
+    fn mode_fixup(
+        &self,
+        _bridge: &Bridge,
+        _mode: &DisplayMode,
+        _adjusted_mode: &DisplayMode,
+    ) -> Result {
+        Ok(())
+    }
+
+    /// This callback should set the given mode on the bridge. It is called
+    /// after the @mode_set callback for the preceding element in the display
+    /// pipeline has been called already. If the bridge is the first element
+    /// then this would be &drm_encoder_helper_funcs.mode_set. The display
+    /// pipe (i.e. clocks and timing signals) is off when this function is
+    /// called.
+    ///
+    /// The adjusted_mode parameter is the mode output by the CRTC for the
+    /// first bridge in the chain. It can be different from the mode
+    /// parameter that contains the desired mode for the connector at the end
+    /// of the bridges chain, for instance when the first bridge in the chain
+    /// performs scaling. The adjusted mode is mostly useful for the first
+    /// bridge in the chain and is likely irrelevant for the other bridges.
+    fn mode_set(&self, _bridge: &Bridge, _mode: &DisplayMode, _adjusted_mode: &DisplayMode) {}
+
+    /// This callback should enable the bridge. It is called right before
+    /// the preceding element in the display pipe is enabled. If the
+    /// preceding element is a bridge this means it's called before that
+    /// bridge's @atomic_pre_enable or @pre_enable function. If the preceding
+    /// element is a [`Encoder`] it's called right before the encoder's
+    /// &drm_encoder_helper_funcs.atomic_enable hook.
+    ///
+    /// The display pipe (i.e. clocks and timing signals) feeding this bridge
+    /// will not yet be running when this callback is called. The bridge must
+    /// not enable the display link feeding the next bridge in the chain (if
+    /// there is one) when this callback is called.
+    fn atomic_pre_enable(&self, _bridge: &Bridge) {}
+
+    /// This callback should enable the bridge. It is called right after the
+    /// preceding element in the display pipe is enabled. If the preceding
+    /// element is a bridge this means it's called after that bridge's
+    /// @atomic_enable or @enable function. If the preceding element is a
+    /// [`Encoder`] it's called right after the encoder's
+    /// &drm_encoder_helper_funcs.atomic_enable hook.
+    ///
+    /// The display pipe (i.e. clocks and timing signals) feeding this bridge
+    /// is running when this callback is called. The bridge must not enable
+    /// the display link feeding the next element in the chain (if there is
+    /// one) before this callback is called.
+    fn atomic_enable(&self, _bridge: &Bridge) {}
+
+    /// This callback should disable the bridge. It is called right before the
+    /// preceding element in the display pipe is disabled. If the preceding
+    /// element is a bridge this means it's called before that bridge's
+    /// @atomic_disable or @disable function. If the preceding element is a
+    /// [`Encoder`] it's called right before the encoder's
+    /// &drm_encoder_helper_funcs.atomic_disable hook.
+    ///
+    /// The bridge must not disable the display link feeding the next element
+    /// in the chain (if there is one) before this callback is called.
+    fn atomic_disable(&self, _bridge: &Bridge) {}
+
+    /// This callback should disable the bridge. It is called right after the
+    /// preceding element in the display pipe is disabled. If the preceding
+    /// element is a bridge this means it's called after that bridge's
+    /// @atomic_disable or @disable function. If the preceding element is a
+    /// [`Encoder`] it's called right after the encoder's
+    /// &drm_encoder_helper_funcs.atomic_disable hook.
+    ///
+    /// The display pipe (i.e. clocks and timing signals) feeding this bridge
+    /// is off when this callback is called.
+    fn atomic_post_disable(&self, _bridge: &Bridge) {}
+
+    /// Fill all modes currently valid for the sink into the connector.
+    ///
+    /// This callback is optional. Bridges that implement it shall set the
+    /// DRM_BRIDGE_OP_MODES flag in their &drm_bridge->ops (this is done
+    /// automatically by the abstraction).
+    ///
+    /// The connector parameter shall be used for the sole purpose of filling
+    /// modes, and shall not be stored internally by bridge drivers for future
+    /// usage.
+    ///
+    /// Returns the number of modes added by calling drm_mode_probed_add().
+    fn get_modes(&self, _bridge: &Bridge, _connector: &Connector) -> Result<i32> {
+        Ok(0)
+    }
+
+    /// Read the EDID data of the connected display.
+    ///
+    /// This callback is the preferred way of reporting mode information for a
+    /// display connected to the bridge output. Bridges that support reading
+    /// EDID shall implement this callback and leave the `get_modes` callback
+    /// unimplemented.
+    ///
+    /// The caller of this operation shall first verify the output connection
+    /// status and refrain from reading EDID from a disconnected output.
+    ///
+    /// Returns a newly allocated [`Edid`] on success, or `None` otherwise.
+    /// Ownership of the returned EDID is transferred to the DRM core.
+    fn edid_read(&self, _bridge: &Bridge, _connector: &Connector) -> Option<Edid> {
+        None
+    }
+
+    /// Detect if the bridge is connected to a sink.
+    ///
+    /// This callback is optional. Bridges that implement it shall set the
+    /// DRM_BRIDGE_OP_DETECT flag in their &drm_bridge->ops (this is done
+    /// automatically by the abstraction).
+    fn detect(&self, _bridge: &Bridge, _connector: &Connector) -> ConnectorStatus {
+        ConnectorStatus::Unknown
+    }
+
+    /// This callback should enable hot plug detection for the bridge. It is
+    /// called when hot plug detection is desired for the bridge, for example
+    /// after enabling hot plug detection in a upstream driver.
+    ///
+    /// Bridges that implement it shall set the DRM_BRIDGE_OP_HPD flag in
+    /// their &drm_bridge->ops (this is done automatically by the
+    /// abstraction).
+    fn hpd_enable(&self, _bridge: &Bridge) {}
+
+    /// This callback should disable hot plug detection for the bridge. It is
+    /// called when hot plug detection is not desired for the bridge anymore,
+    /// for example before disabling hot plug detection in a upstream driver.
+    fn hpd_disable(&self, _bridge: &Bridge) {}
+
+    /// Notify the bridge of a hot plug detection status change.
+    ///
+    /// This callback is optional and may be implemented by bridges that need
+    /// to be notified of display connection or disconnection for internal
+    /// reasons. One use case is to reset the internal state of CEC
+    /// controllers for HDMI bridges.
+    fn hpd_notify(&self, _bridge: &Bridge, _connector: &Connector, _status: ConnectorStatus) {}
+}
+
+// Outer allocation layout used by `Bridge::new`.
+//
+// `__devm_drm_bridge_alloc` allocates a block of
+// `size_of::<BridgeContainer<T>>()` bytes, places `struct drm_bridge` at
+// `offset_of!(BridgeContainer<T>, bridge)`, and stores the block's base
+// address in `bridge->container`.
+//
+// Lifetime:
+//   1. `__devm_drm_bridge_alloc` registers a devres action that drops the
+//      bridge's initial reference count when the device is unbound.
+//   2. A devres action registered right after allocation calls `drop_in_place`
+//      on the `data` field (T's destructor) when the device is unbound.
+//   3. `__drm_bridge_free` calls `kfree(bridge->container)` when the kref
+//      hits zero, freeing the entire block.
+//
+// `data` is `ManuallyDrop<T>` so that Rust does not implicitly drop it; the
+// devres action owns the destructor call. Devres LIFO order guarantees that
+// `drop_bridge_data` runs before the initial reference is dropped, so `T` is
+// always dropped before the container is freed.
+#[repr(C)]
+struct BridgeContainer<T> {
+    data: ManuallyDrop<T>,
+    bridge: MaybeUninit<bindings::drm_bridge>,
+}
+
+// Devres action: run T's destructor before the container is freed.
+//
+// # Safety
+//
+// `ptr` must be the base of a live `BridgeContainer<T>` whose `data` field
+// was initialised by `Bridge::new` and has not yet been dropped.
+unsafe extern "C" fn drop_bridge_data<T>(ptr: *mut core::ffi::c_void) {
+    // SAFETY: Caller guarantees `ptr` is the base of a live
+    // `BridgeContainer<T>` with an initialised `data` field. `data` is at
+    // offset 0, so `ptr as *mut T` is valid.
+    unsafe { core::ptr::drop_in_place(ptr as *mut T) };
+}
+
+/// A vtable for the DRM core to interact with a bridge driver.
+///
+/// A `bindings::drm_bridge_funcs` vtable is constructed from pointers to the
+/// `extern "C"` functions of this struct, exposed through
+/// `BridgeFuncsVTable::VTABLE`.
+///
+/// For general documentation of these methods, see the kernel source
+/// documentation related to `struct drm_bridge_funcs` in
+/// [`include/drm/drm_bridge.h`](srctree/include/drm/drm_bridge.h).
+pub(crate) struct BridgeFuncsVTable<T: BridgeFuncs>(PhantomData<T>);
+
+impl<T: BridgeFuncs> BridgeFuncsVTable<T> {
+    // Recover &T from bridge->container.
+    //
+    // # Safety
+    //
+    // `bridge` must be a valid pointer to a live `drm_bridge` allocated by
+    // `Bridge::new`, whose `container` field points to the base of a live
+    // `BridgeContainer<T>` with an initialised `data` field.
+    unsafe fn data_from_bridge<'a>(bridge: *mut bindings::drm_bridge) -> &'a T {
+        // SAFETY: Caller guarantees `bridge` is valid and `bridge->container`
+        // points to the base of a live `BridgeContainer<T>` with an
+        // initialised `data` field. `data` is at offset 0, so
+        // `container as *const T` is valid.
+        unsafe { &*((*bridge).container as *const T) }
+    }
+
+    unsafe extern "C" fn attach_callback(
+        bridge: *mut bindings::drm_bridge,
+        encoder: *mut bindings::drm_encoder,
+        flags: bindings::drm_bridge_attach_flags,
+    ) -> i32 {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `encoder` is a valid `drm_encoder` pointer per the callback
+        // contract.
+        let encoder_ref = unsafe { Encoder::from_raw(encoder) };
+        match T::attach(data, bridge_ref, encoder_ref, AttachFlags(flags)) {
+            Ok(()) => 0,
+            Err(e) => e.to_errno(),
+        }
+    }
+
+    unsafe extern "C" fn detach_callback(bridge: *mut bindings::drm_bridge) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        T::detach(data, bridge_ref);
+    }
+
+    unsafe extern "C" fn mode_valid_callback(
+        bridge: *mut bindings::drm_bridge,
+        info: *const bindings::drm_display_info,
+        mode: *const bindings::drm_display_mode,
+    ) -> bindings::drm_mode_status {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `info`is a valid pointer supplied by the DRM core for the
+        // duration of the callback.
+        let info_ref = unsafe { DisplayInfo::from_raw(info.cast_mut()) };
+        // SAFETY: `mode`is a valid pointer supplied by the DRM core for the
+        // duration of the callback.
+        let mode_ref = unsafe { DisplayMode::from_raw(mode.cast_mut()) };
+        T::mode_valid(data, bridge_ref, info_ref, mode_ref) as bindings::drm_mode_status
+    }
+
+    unsafe extern "C" fn mode_fixup_callback(
+        bridge: *mut bindings::drm_bridge,
+        mode: *const bindings::drm_display_mode,
+        adjusted_mode: *mut bindings::drm_display_mode,
+    ) -> bool {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `mode`is a valid pointer supplied by the DRM core for the
+        // duration of the callback.
+        let mode_ref = unsafe { DisplayMode::from_raw(mode.cast_mut()) };
+        // SAFETY: `adjusted_mode`is a valid pointer supplied by the DRM core
+        // for the duration of the callback.
+        let adjusted_ref = unsafe { DisplayMode::from_raw(adjusted_mode) };
+        T::mode_fixup(data, bridge_ref, mode_ref, adjusted_ref).is_ok()
+    }
+
+    unsafe extern "C" fn mode_set_callback(
+        bridge: *mut bindings::drm_bridge,
+        mode: *const bindings::drm_display_mode,
+        adjusted_mode: *const bindings::drm_display_mode,
+    ) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `mode`is a valid pointer supplied by the DRM core for the
+        // duration of the callback.
+        let mode_ref = unsafe { DisplayMode::from_raw(mode.cast_mut()) };
+        // SAFETY: `adjusted_mode`is a valid pointer supplied by the DRM core
+        // for the duration of the callback.
+        let adjusted_ref = unsafe { DisplayMode::from_raw(adjusted_mode.cast_mut()) };
+        T::mode_set(data, bridge_ref, mode_ref, adjusted_ref);
+    }
+
+    unsafe extern "C" fn atomic_pre_enable_callback(
+        bridge: *mut bindings::drm_bridge,
+        _state: *mut bindings::drm_atomic_commit,
+    ) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        T::atomic_pre_enable(data, bridge_ref);
+    }
+
+    unsafe extern "C" fn atomic_enable_callback(
+        bridge: *mut bindings::drm_bridge,
+        _state: *mut bindings::drm_atomic_commit,
+    ) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        T::atomic_enable(data, bridge_ref);
+    }
+
+    unsafe extern "C" fn atomic_disable_callback(
+        bridge: *mut bindings::drm_bridge,
+        _state: *mut bindings::drm_atomic_commit,
+    ) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        T::atomic_disable(data, bridge_ref);
+    }
+
+    unsafe extern "C" fn atomic_post_disable_callback(
+        bridge: *mut bindings::drm_bridge,
+        _state: *mut bindings::drm_atomic_commit,
+    ) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        T::atomic_post_disable(data, bridge_ref);
+    }
+
+    unsafe extern "C" fn get_modes_callback(
+        bridge: *mut bindings::drm_bridge,
+        connector: *mut bindings::drm_connector,
+    ) -> i32 {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `connector` is a valid `drm_connector` pointer supplied by
+        // the DRM core for the duration of the callback.
+        let connector_ref = unsafe { Connector::from_raw(connector) };
+        match T::get_modes(data, bridge_ref, connector_ref) {
+            Ok(count) => count,
+            Err(e) => e.to_errno(),
+        }
+    }
+
+    unsafe extern "C" fn edid_read_callback(
+        bridge: *mut bindings::drm_bridge,
+        connector: *mut bindings::drm_connector,
+    ) -> *const bindings::drm_edid {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `connector` is a valid `drm_connector` pointer supplied by
+        // the DRM core for the duration of the callback.
+        let connector_ref = unsafe { Connector::from_raw(connector) };
+        match T::edid_read(data, bridge_ref, connector_ref) {
+            Some(edid) => edid.into_raw(),
+            None => null(),
+        }
+    }
+
+    unsafe extern "C" fn detect_callback(
+        bridge: *mut bindings::drm_bridge,
+        connector: *mut bindings::drm_connector,
+    ) -> bindings::drm_connector_status {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `connector` is a valid `drm_connector` pointer supplied by
+        // the DRM core for the duration of the callback.
+        let connector_ref = unsafe { Connector::from_raw(connector) };
+        T::detect(data, bridge_ref, connector_ref) as bindings::drm_connector_status
+    }
+
+    unsafe extern "C" fn hpd_enable_callback(bridge: *mut bindings::drm_bridge) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        T::hpd_enable(data, bridge_ref);
+    }
+
+    unsafe extern "C" fn hpd_disable_callback(bridge: *mut bindings::drm_bridge) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        T::hpd_disable(data, bridge_ref);
+    }
+
+    unsafe extern "C" fn hpd_notify_callback(
+        bridge: *mut bindings::drm_bridge,
+        connector: *mut bindings::drm_connector,
+        status: bindings::drm_connector_status,
+    ) {
+        // SAFETY: The C DRM core only invokes callbacks on a live,
+        // initialised bridge allocated by `Bridge::new` (see
+        // `data_from_bridge`).
+        let data = unsafe { Self::data_from_bridge(bridge) };
+        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the callback
+        // contract.
+        let bridge_ref = unsafe { Bridge::from_raw(bridge) };
+        // SAFETY: `connector` is a valid `drm_connector` pointer supplied by
+        // the DRM core for the duration of the callback.
+        let connector_ref = unsafe { Connector::from_raw(connector) };
+        // The DRM core only passes valid `enum drm_connector_status` values;
+        // `Unknown` is the harmless fallback for an invalid one.
+        let status = ConnectorStatus::try_from(status).unwrap_or(ConnectorStatus::Unknown);
+        T::hpd_notify(data, bridge_ref, connector_ref, status);
+    }
+
+    // The `drm_bridge->ops` flags, derived from which hooks `T` implements.
+    //
+    // `DRM_BRIDGE_OP_DETECT` iff `detect` is implemented, `DRM_BRIDGE_OP_EDID`
+    // iff `edid_read` is implemented, `DRM_BRIDGE_OP_MODES` iff `get_modes` is
+    // implemented, and `DRM_BRIDGE_OP_HPD` iff either `hpd_enable` or
+    // `hpd_disable` is implemented.
+    fn ops() -> bindings::drm_bridge_ops {
+        let mut ops: bindings::drm_bridge_ops = 0;
+
+        if T::HAS_DETECT {
+            ops |= bindings::drm_bridge_ops_DRM_BRIDGE_OP_DETECT;
+        }
+        if T::HAS_EDID_READ {
+            ops |= bindings::drm_bridge_ops_DRM_BRIDGE_OP_EDID;
+        }
+        if T::HAS_GET_MODES {
+            ops |= bindings::drm_bridge_ops_DRM_BRIDGE_OP_MODES;
+        }
+        if T::HAS_HPD_ENABLE || T::HAS_HPD_DISABLE {
+            ops |= bindings::drm_bridge_ops_DRM_BRIDGE_OP_HPD;
+        }
+
+        ops
+    }
+
+    const VTABLE: bindings::drm_bridge_funcs = bindings::drm_bridge_funcs {
+        attach: if T::HAS_ATTACH {
+            Some(Self::attach_callback)
+        } else {
+            None
+        },
+        detach: if T::HAS_DETACH {
+            Some(Self::detach_callback)
+        } else {
+            None
+        },
+        mode_valid: if T::HAS_MODE_VALID {
+            Some(Self::mode_valid_callback)
+        } else {
+            None
+        },
+        mode_fixup: if T::HAS_MODE_FIXUP {
+            Some(Self::mode_fixup_callback)
+        } else {
+            None
+        },
+        mode_set: if T::HAS_MODE_SET {
+            Some(Self::mode_set_callback)
+        } else {
+            None
+        },
+        atomic_pre_enable: if T::HAS_ATOMIC_PRE_ENABLE {
+            Some(Self::atomic_pre_enable_callback)
+        } else {
+            None
+        },
+        atomic_enable: if T::HAS_ATOMIC_ENABLE {
+            Some(Self::atomic_enable_callback)
+        } else {
+            None
+        },
+        atomic_disable: if T::HAS_ATOMIC_DISABLE {
+            Some(Self::atomic_disable_callback)
+        } else {
+            None
+        },
+        atomic_post_disable: if T::HAS_ATOMIC_POST_DISABLE {
+            Some(Self::atomic_post_disable_callback)
+        } else {
+            None
+        },
+        get_modes: if T::HAS_GET_MODES {
+            Some(Self::get_modes_callback)
+        } else {
+            None
+        },
+        edid_read: if T::HAS_EDID_READ {
+            Some(Self::edid_read_callback)
+        } else {
+            None
+        },
+        detect: if T::HAS_DETECT {
+            Some(Self::detect_callback)
+        } else {
+            None
+        },
+        hpd_enable: if T::HAS_HPD_ENABLE {
+            Some(Self::hpd_enable_callback)
+        } else {
+            None
+        },
+        hpd_disable: if T::HAS_HPD_DISABLE {
+            Some(Self::hpd_disable_callback)
+        } else {
+            None
+        },
+        hpd_notify: if T::HAS_HPD_NOTIFY {
+            Some(Self::hpd_notify_callback)
+        } else {
+            None
+        },
+        atomic_create_state: Some(bindings::drm_atomic_helper_bridge_create_state),
+        atomic_duplicate_state: Some(bindings::drm_atomic_helper_bridge_duplicate_state),
+        atomic_destroy_state: Some(bindings::drm_atomic_helper_bridge_destroy_state),
+
+        ..zeroed()
+    };
+
+    pub(crate) const fn build() -> &'static bindings::drm_bridge_funcs {
+        &Self::VTABLE
+    }
+}
+
+/// A registration of a bridge to the global bridge registry.
+pub struct Registration(ARef<Bridge>);
+
+impl Registration {
+    /// Registers the bridge with the global bridge registry, making it
+    /// discoverable by [`Bridge::from_of_node`].
+    pub fn register(bridge: ARef<Bridge>) -> Self {
+        // SAFETY: The type invariant guarantees the pointer is valid.
+        unsafe { bindings::drm_bridge_add(bridge.as_raw()) };
+        Self(bridge)
+    }
+
+    /// Returns a reference to the registered bridge.
+    pub fn bridge(&self) -> &Bridge {
+        &self.0
+    }
+}
+
+impl Drop for Registration {
+    fn drop(&mut self) {
+        // SAFETY: The type invariant guarantees the pointer is valid.
+        unsafe { bindings::drm_bridge_remove(self.0.as_raw()) };
+    }
+}
diff --git a/rust/kernel/drm/edid.rs b/rust/kernel/drm/edid.rs
index d536f9d6a504..6eb05f1fbb86 100644
--- a/rust/kernel/drm/edid.rs
+++ b/rust/kernel/drm/edid.rs
@@ -34,6 +34,17 @@ pub(crate) fn from_raw_owned(ptr: *const bindings::drm_edid) -> Option<Self> {
         NonNull::new(ptr.cast_mut()).map(Self)
     }
 
+    /// Returns the raw pointer to the inner `struct drm_edid`, giving up
+    /// ownership of the EDID.
+    ///
+    /// The caller is responsible for freeing the returned EDID, e.g. via
+    /// `drm_edid_free()`.
+    pub(crate) fn into_raw(self) -> *const bindings::drm_edid {
+        let ptr = self.0.as_ptr();
+        core::mem::forget(self);
+        ptr
+    }
+
     /// Read EDID using the given I2C adapter.
     ///
     /// The EDID may be overridden using debugfs override_edid or firmware EDID,

-- 
2.55.0

