Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDE0606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXhaST+P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49AD410E8D8;
	Wed, 16 Dec 2026 09:02:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE3D010E8D8
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:02:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B3B6F4395B;
 Wed, 16 Dec 2026 09:02:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45CE61F01568;
 Wed, 16 Dec 2026 09:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411759;
 bh=nGkUmp9ppKHvFvsUMXYIZ8tEpO5PHc2a6bbn15Ry7qM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kXhaST+P0jjm6mbml92ldI80gGWLLMsNAkmwekgPynxZ/NkNrApoxmiqNBBt5X1Es
 +gruJliHxueeT1pfypWIefkboO/k+xiR9Z3L27uXRG+UPWko/jph0e/jIYdpBVL45c
 2SYVMyuF5MLnGeHVSjuo5G2V4zll1eVo6uYeVNMZ0a3IeHk8slhAyrVngB6J4yc81f
 WxCHPsvZyc0UDuvnAy+mlv9uZ8/lhix8dvqdBkNZW1Uiphtcu5HPZ81WEhXM48lzIp
 xzJJ2BTAhsecKLpKkkgabLZQmQgLermpyZSE7ECCKCScXpMdG3OqDV9VQ2QH3LfMBo
 WskIJc1XeAOzQ==
Message-ID: <sashiko-outbox-272606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] rust: drm: add bridge producer abstractions
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-6-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-6-6d6239c260c0@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 09:02:38 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/rust: Bridge::hpd_notify() and attach() can lock invalid
  HPD mutexes
- [High] drm/rust: Bridge::new() omits drm_bridge_get(), causing UAF and
  double free
- [High] drm/rust: drop_bridge_data() drops T at unbind instead of
  funcs->destroy()
- [High] drm/rust: Bridge::new() and BridgeFuncs lack Send, Sync, and
  static bounds
- [Medium] rust: drm: bridge uses DRM_KMS_HELPER symbols without Kconfig
  guard
- [Medium] rust: drm: BridgeFuncs::mode_fixup() passes immutable
  adjusted_mode
- [Medium] drm/rust: BridgeFuncs::get_modes() allows negative errno
  returns
- [Medium] drm/rust: Registration::register() allows duplicate bridge
  registration
- [Medium] drm/rust: Bridge::new() accepts unbound Device instead of
  Device<Bound>
- [Medium] drm/rust: Bridge and Registration lack Send/Sync for bus
  driver Data
- [Low] rust: drm: bridge docs and commit message have factual
  mismatches
- [Low] rust: drm: bridge.rs touched imports do not follow vertical
  import style
- [Low] rust: drm: small bridge.rs and edid.rs kernel helpers miss
  inline attribute
- [Low] drm/rust: AttachFlags lacks inspection methods for
  BridgeFuncs::attach()
--

commit bc0f4653df1497440527bdea0aed3e0ed8e8540f
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add bridge producer abstractions

This commit adds the producer side of the Rust DRM bridge abstraction,
including the BridgeFuncs vtable trait, Bridge::new() allocation, and
Registration for adding bridges to the global registry.

> The atomic callbacks (`atomic_pre_enable`, `atomic_enable`,
> `atomic_disable` and `atomic_post_disable`) do not expose the
> `struct drm_atomic_state` parameter yet. Bridges that need to
> inspect the atomic commit state cannot be implemented until
> bridge state support is added.
>
> [ ... ]
>
> `Bridge::new` wraps `__devm_drm_bridge_alloc`, fills `of_node`, `ops`
> and `type_`, and returns an `ARef<Bridge>`; `Registration::register`
> adds the bridge to the global registry, following the pattern
> established by the panel abstraction.

[Severity: Low]
Are these two descriptions in the commit message accurate?

The four atomic bridge callbacks in include/drm/drm_bridge.h and in
BridgeFuncsVTable take struct drm_atomic_commit *state rather than
struct drm_atomic_state (the BridgeFuncs doc comment repeats the same
struct name).  Also, there is no panel abstraction under rust/kernel/
for Registration::register() to follow.

> diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
> index 0cbf9492c30e0..00b7e54b55bd4 100644
> --- a/rust/kernel/drm/bridge.rs
> +++ b/rust/kernel/drm/bridge.rs
> @@ -6,19 +6,23 @@
> =20
>  use crate::{
>      bindings,
> +    device::Device,
>      drm::{
> -        connector::{Connector, ConnectorStatus},
> +        connector::{Connector, ConnectorStatus, ConnectorType},
>          edid::Edid,
>          encoder::Encoder,
>      },
> -    error::to_result,
> +    error::{from_err_ptr, to_result},
>      of,
>      prelude::*,
>      sync::aref::{ARef, AlwaysRefCounted},
>      types::Opaque,
>  };
> +use core::marker::PhantomData;
> +use core::mem::{offset_of, ManuallyDrop, MaybeUninit};
>  use core::ops::BitOr;
> -use core::ptr::{null_mut, NonNull};
> +use core::ptr::{null, null_mut, NonNull};
> +use pin_init::zeroed;

[Severity: Low]
These touched imports do not follow the kernel Rust vertical import style
in Documentation/rust/coding-guidelines.rst (one item per line with a
trailing // comment, and the core:: imports grouped into one block).

[ ... ]

> +    /// Returns the dot clock frequency in kHz.
> +    pub fn clock(&self) -> i32 {
> +        // SAFETY: The inner pointer is valid per the type invariants.
> +        unsafe { (*self.0.get()).clock }
> +    }

[Severity: Low]
Should small kernel-crate helpers and direct C forwarders added here be
marked #[inline]?  This applies to DisplayInfo::from_raw(),
DisplayMode::from_raw(), all nine DisplayMode getters,
Registration::{register, bridge, drop}(), and Edid::into_raw() in
rust/kernel/drm/edid.rs.

[ ... ]

> +    pub fn new<T: BridgeFuncs>(dev: &Device, data: T, type_: ConnectorTy=
pe) -> Result<ARef<Self>> {

[Severity: High]
Can Bridge::new() and BridgeFuncs be called with a type T that is not
Send + Sync + 'static?

Bridge::new() moves data into heap-allocated BridgeContainer<T> and erases
T into ARef<Bridge>, so a non-'static T holding stack borrows causes a
use-after-free once the creating frame returns.

Missing Sync allows !Sync types to be accessed concurrently via &T in
BridgeFuncsVTable::data_from_bridge() across DRM callbacks (for example,
drm_bridge_connector_hpd_notify() invokes hpd_notify() after unlocking
mode_config.mutex), causing data races.  Missing Send allows !Send types
to be dropped on an arbitrary unbind thread in drop_bridge_data().

[ ... ]

> +        // SAFETY:
> +        // - `dev.as_raw()` is a pointer to a valid and bound device.
> +        // - `container.cast()` is a valid pointer to the initialised
> +        //   `BridgeContainer<T>`.
> +        to_result(unsafe {
> +            // `devm_add_action_or_reset` calls `drop_bridge_data` on fa=
ilure,
> +            // so `data` is dropped even if this registration fails.
> +            // Registering after `__devm_drm_bridge_alloc` ensures devre=
s LIFO
> +            // order: `drop_bridge_data` runs before the initial bridge
> +            // reference is dropped, and thus before the container is fr=
eed.
> +            bindings::devm_add_action_or_reset(
> +                dev.as_raw(),
> +                Some(drop_bridge_data::<T>),
> +                container.cast(),
> +            )
> +        })?;

[Severity: Medium]
Should Bridge::new() take &Device<device::Bound> instead of &Device?

Unqualified Device defaults to Device<Normal>, which does not guarantee
the device is bound as assumed by the SAFETY comment.  Passing an unbound
device leaks BridgeContainer<T>, and a concurrently unbinding device can
run devres_release_all() -> drm_bridge_put_void() right after
__devm_drm_bridge_alloc() returns, freeing container before Bridge::new()
finishes initializing data, of_node, ops, and type_.

[ ... ]

> +        // SAFETY: `__devm_drm_bridge_alloc` was successful, hence `raw`=
 is
> +        // valid and the refcount is non-zero.
> +        Ok(unsafe { ARef::from_raw(NonNull::new_unchecked(raw.cast())) })
> +    }

[Severity: High]
Does Bridge::new() miss a drm_bridge_get() before constructing ARef?

__devm_drm_bridge_alloc() initializes bridge->refcount to 1 and registers
drm_bridge_put_void as a devres action owning that single reference.
ARef::from_raw() takes ownership without incrementing the refcount, so
both devres and the returned ARef<Bridge> own the same kref of 1.

When Registration::drop() (or a probe error path) drops the ARef<Bridge>,
drm_bridge_put() frees bridge->container; subsequent devres teardown then
runs drop_bridge_data() and drm_bridge_put_void() on freed memory, causing
a use-after-free, refcount underflow, and double free.

[ ... ]

> +    fn attach(&self, _bridge: &Bridge, _encoder: &Encoder, _flags: Attac=
hFlags) -> Result {
> +        Ok(())
> +    }

[Severity: Low]
How can a BridgeFuncs::attach() implementation inspect _flags?
AttachFlags wraps a private bindings::drm_bridge_attach_flags field and
only implements BitOr, with no contains(), BitAnd, or equality method to
check AttachFlags::NO_CONNECTOR.

[ ... ]

> +    fn mode_fixup(
> +        &self,
> +        _bridge: &Bridge,
> +        _mode: &DisplayMode,
> +        _adjusted_mode: &DisplayMode,
> +    ) -> Result {
> +        Ok(())
> +    }

[Severity: Medium]
Can a bridge driver actually modify adjusted_mode in mode_fixup()?

The doc comment and drm_bridge_funcs.mode_fixup both expect the callback
to adjust adjusted_mode, but this signature takes an immutable
&DisplayMode, mode_fixup_callback() downgrades the *mut drm_display_mode
pointer to &DisplayMode, and DisplayMode only exposes read-only getters.

[ ... ]

> +unsafe extern "C" fn drop_bridge_data<T>(ptr: *mut core::ffi::c_void) {
> +    // SAFETY: Caller guarantees `ptr` is the base of a live
> +    // `BridgeContainer<T>` with an initialised `data` field. `data` is =
at
> +    // offset 0, so `ptr as *mut T` is valid.
> +    unsafe { core::ptr::drop_in_place(ptr as *mut T) };
> +}

[Severity: High]
Can drop_bridge_data() destroy T while C DRM callbacks are still running
or can still be invoked?

Devres LIFO order only guarantees drop_bridge_data() runs before the
initial devres reference is dropped, not that bridge->refcount reaches
zero.  If the bridge is still attached to an encoder (which holds its own
reference until drm_bridge_detach()), unbinding the bridge device drops T
early:

CPU0                              CPU1
device_unbind()
  drop_bridge_data()
    drop_in_place(data)
                                  drm_bridge_detach()
                                    detach_callback()
                                      data_from_bridge()  <-- use-after-free

Dropping T in drm_bridge_funcs.destroy (called from __drm_bridge_free()
once bridge->refcount hits zero) would tie T's lifetime to the container.

[ ... ]

> +    unsafe extern "C" fn get_modes_callback(
> +        bridge: *mut bindings::drm_bridge,
> +        connector: *mut bindings::drm_connector,
> +    ) -> i32 {
> +        // SAFETY: The C DRM core only invokes callbacks on a live,
> +        // initialised bridge allocated by `Bridge::new` (see
> +        // `data_from_bridge`).
> +        let data =3D unsafe { Self::data_from_bridge(bridge) };
> +        // SAFETY: `bridge` is a valid `drm_bridge` pointer per the call=
back
> +        // contract.
> +        let bridge_ref =3D unsafe { Bridge::from_raw(bridge) };
> +        // SAFETY: `connector` is a valid `drm_connector` pointer suppli=
ed by
> +        // the DRM core for the duration of the callback.
> +        let connector_ref =3D unsafe { Connector::from_raw(connector) };
> +        match T::get_modes(data, bridge_ref, connector_ref) {
> +            Ok(count) =3D> count,
> +            Err(e) =3D> e.to_errno(),
> +        }
> +    }

[Severity: Medium]
Should BridgeFuncs::get_modes() and get_modes_callback() allow negative
return values?

drm_bridge_funcs.get_modes() is expected to return a non-negative mode
count (0 on failure).  Returning Err(e) here forwards a negative errno
through drm_bridge_connector_get_modes() to drm_helper_probe_get_modes(),
which treats negative values as a driver bug, logs drm_err(), and resets
the count to 0.

[ ... ]

> +        atomic_create_state: Some(bindings::drm_atomic_helper_bridge_cre=
ate_state),
> +        atomic_duplicate_state: Some(bindings::drm_atomic_helper_bridge_=
duplicate_state),
> +        atomic_destroy_state: Some(bindings::drm_atomic_helper_bridge_de=
stroy_state),

[Severity: Medium]
Will this fail to link when CONFIG_DRM=3Dy and CONFIG_DRM_KMS_HELPER is
disabled or built as a module?

These three helpers live in drm_atomic_state_helper.o, which is compiled
into drm_kms_helper.o under CONFIG_DRM_KMS_HELPER (an optional tristate
not selected by CONFIG_DRM).  rust/kernel/drm/mod.rs exposes pub mod
bridge unconditionally whenever CONFIG_DRM=3Dy, so instantiating
Bridge::new() in such a config fails linking or modpost.

[ ... ]

> +/// A registration of a bridge to the global bridge registry.
> +pub struct Registration(ARef<Bridge>);

[Severity: Medium]
Can a platform::Driver or i2c::Driver store Registration in its driver
Data?

Bridge wraps Opaque<bindings::drm_bridge> (!Send, !Sync), which makes
ARef<Bridge> and Registration both !Send and !Sync.  Since both
platform::Driver::Data and i2c::Driver::Data require Send, bus drivers
cannot store Registration to keep a bridge registered for the lifetime of
the bound device.

[ ... ]

> +    pub fn register(bridge: ARef<Bridge>) -> Self {
> +        // SAFETY: The type invariant guarantees the pointer is valid.
> +        unsafe { bindings::drm_bridge_add(bridge.as_raw()) };
> +        Self(bridge)
> +    }

[Severity: Medium]
Can safe code call Registration::register() more than once on the same
bridge?

Because ARef<Bridge> is Clone and Bridge::from_of_node() returns an
ARef<Bridge> for already-registered bridges, safe callers can pass the
same bridge to Registration::register() twice.  drm_bridge_add() then
re-initializes live hpd_state_mutex and hpd_mutex while HPD users may hold
them, and each Registration::drop() calls drm_bridge_remove(),
unregistering the bridge early and double-destroying both mutexes.

[ ... ]

> +impl Drop for Registration {
> +    fn drop(&mut self) {
> +        // SAFETY: The type invariant guarantees the pointer is valid.
> +        unsafe { bindings::drm_bridge_remove(self.0.as_raw()) };
> +    }
> +}

[Severity: High]
Can safe calls to Bridge::hpd_notify() or Bridge::attach() lock an
uninitialized or already-destroyed HPD mutex?

__devm_drm_bridge_alloc() leaves hpd_mutex and hpd_state_mutex
zero-initialized; drm_bridge_add() initializes them and
drm_bridge_remove() destroys them.  Calling Bridge::hpd_notify() on the
unregistered ARef<Bridge> returned by Bridge::new(), or on a cloned
ARef<Bridge> concurrently with or after Registration::drop(), calls
mutex_lock(&bridge->hpd_mutex) on an invalid mutex.  Similarly, calling
Bridge::attach() before Registration::register() hits DRM_WARN and
attaches the bridge with uninitialized HPD mutexes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D6
