Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E3D606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9ELIueN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F72310E009;
	Wed, 16 Dec 2026 08:56:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 985CF1125C6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:56:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 394A54480D;
 Wed, 16 Dec 2026 08:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5231F00936;
 Wed, 16 Dec 2026 08:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411412;
 bh=ae/eNkx9Y2KgSygKmwS98693Lja5LQ2toVM/mRr2Zw8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=K9ELIueNpf8HHlCU5nE/16TQ1q4BSA7w0E8iyZR2v3p3EVhqYFLmQiRAULnMCehtn
 hP038QGFm5RlVaN1w1VfI0xqnxpOK/U1hLuyGzAiQC7latr//SFlbjiBv0H4e7p+wX
 YfIijcS4edlP1Dc2M8dYEdvO74OSJAoJN2YMQxI0eAZFwj9EcC+AvM78xN/OtVU8zO
 kU7+I81qEGVkAMaf5H8beMy7xcvES3uT66wyzRzoK9b+R981NbcLBUJkFHHssJn+7V
 VIVzSrns4KE3tYz4bh0kFnOe4uC04jD3BuGZP83A17bFZQHGlavXvmJk1v0wSz8AZJ
 1AyAMKCY0go+w==
Message-ID: <sashiko-outbox-272587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] rust: drm: add bridge consumer abstractions
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-5-6d6239c260c0@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:56:51 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] rust: drm: safe Bridge::hpd_notify() can lock destroyed or
  uninit hpd_mutex
- [Medium] rust: drm: AttachFlags cannot represent empty flags for
  Bridge::attach()
- [Medium] rust: drm: Bridge::from_raw() omits refcount and alloc safety
  contract
- [Medium] rust: drm: Bridge::get_modes() misses mode_config.mutex lock
  requirement
- [Medium] rust: drm: Bridge::attach() allows concurrent attach and
  privobj_list race
- [Low] rust: drm: Bridge::hpd_notify() docs and commit misstate C
  behavior
- [Low] rust: drm: missing inline attributes on kernel::drm::bridge
  functions
- [Low] rust: drm: bridge.rs imports deviate from kernel vertical import
  style
--

commit b8bc420eb89fc39d4f2103bb91756a4d7f8a7445
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add bridge consumer abstractions

This commit adds the Rust DRM bridge consumer abstraction in
rust/kernel/drm/bridge.rs, wrapping struct drm_bridge with
AlwaysRefCounted and exposing attach(), get_modes(), hpd_notify(),
edid_read(), and from_of_node().  It also adds AttachFlags and a C helper
for of_drm_find_and_get_bridge().

> diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
> new file mode 100644
> index 0000000000000..0cbf9492c30e0
> --- /dev/null
> +++ b/rust/kernel/drm/bridge.rs
> @@ -0,0 +1,176 @@

[ ... ]

> +use crate::{
> +    bindings,
> +    drm::{
> +        connector::{Connector, ConnectorStatus},
> +        edid::Edid,
> +        encoder::Encoder,
> +    },
> +    error::to_result,
> +    of,
> +    prelude::*,
> +    sync::aref::{ARef, AlwaysRefCounted},
> +    types::Opaque,
> +};
> +use core::ops::BitOr;
> +use core::ptr::{null_mut, NonNull};

[Severity: Low]
These imports deviate from the kernel vertical import style in
Documentation/rust/coding-guidelines.rst: connector::{Connector,
ConnectorStatus}, sync::aref::{ARef, AlwaysRefCounted}, and
core::ptr::{null_mut, NonNull} group multiple items on one line, and the
core imports are split across two use statements.

> +/// Flags for [`Bridge::attach`].
> +#[derive(Clone, Copy)]
> +pub struct AttachFlags(bindings::drm_bridge_attach_flags);
> +
> +impl AttachFlags {
> +    /// When this flag is set the bridge shall not create a drm_connecto=
r.
> +    pub const NO_CONNECTOR: Self =3D
> +        Self(bindings::drm_bridge_attach_flags_DRM_BRIDGE_ATTACH_NO_CONN=
ECTOR);
> +}
> +
> +impl BitOr for AttachFlags {
> +    type Output =3D Self;
> +
> +    fn bitor(self, rhs: Self) -> Self::Output {
> +        Self(self.0 | rhs.0)
> +    }
> +}

[Severity: Medium]
Can callers of Bridge::attach() pass zero flags?

AttachFlags has a private inner field and only exposes NO_CONNECTOR, with
no empty() constructor or Default implementation, so callers cannot invoke
drm_bridge_attach() with flags =3D=3D 0 when a bridge is expected to create
its own drm_connector.  Using the existing impl_flags! macro from
rust/kernel/impl_flags.rs would provide empty() and standard bitwise
operations without hand-rolling a partial wrapper.

[ ... ]

> +    /// Creates a reference from a raw pointer.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must be a valid, non-null `struct drm_bridge` pointer that=
 remains
> +    /// valid for the lifetime `'a`.
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::drm_bridge) -> &'a Se=
lf {
> +        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
> +        unsafe { &*ptr.cast() }
> +    }

[Severity: Medium]
Are the Safety preconditions on Bridge::from_raw() sufficient for
AlwaysRefCounted?

Because Bridge implements AlwaysRefCounted, safe code can upgrade any
&Bridge to ARef<Bridge> via drm_bridge_get() and later drop it via
drm_bridge_put(), which runs __drm_bridge_free() to dereference
bridge->funcs and kfree(bridge->container).  If a caller passes a
struct drm_bridge with a zero refcount, one not allocated via
devm_drm_bridge_alloc(), or one with a NULL funcs pointer, safe code can
trigger kref_get() on zero, an invalid kfree(), or a NULL pointer
dereference.

The Safety section should require that ptr has a non-zero refcount that
cannot drop to zero during 'a, was allocated via devm_drm_bridge_alloc(),
and has a valid non-NULL funcs pointer.

[ ... ]

> +    pub fn attach(
> +        &self,
> +        encoder: &Encoder,
> +        previous: Option<&Bridge>,
> +        flags: AttachFlags,
> +    ) -> Result {
> +        // SAFETY: `encoder.as_raw()`, `self.as_raw()` and the `previous=
` bridge
> +        // (if any) are valid pointers by their type invariants. On succ=
ess,
> +        // `drm_bridge_attach()` takes its own reference on the attached=
 bridge.
> +        to_result(unsafe {
> +            bindings::drm_bridge_attach(
> +                encoder.as_raw(),
> +                self.as_raw(),
> +                previous.map_or(null_mut(), |p| p.as_raw()),
> +                flags.0,
> +            )
> +        })
> +    }

[Severity: Medium]
Can safe Bridge::attach() race on bridge->dev and
dev->mode_config.privobj_list?

Two threads sharing a Sync &device::Device can each call
of::Node::from_device() and Bridge::from_of_node() to get separate
ARef<Bridge> handles to the same struct drm_bridge and call
Bridge::attach() concurrently.  In drm_bridge_attach(), the bridge->dev
check and assignment are unlocked, so both threads can pass the check,
double-add bridge->chain_node to encoder->bridge_chain, and call
drm_atomic_private_obj_init() twice, which memsets the live bridge->base
and corrupts dev->mode_config.privobj_list.

In addition, Bridge::attach() accepts any &Encoder without requiring the
owning drm_device to be unregistered.  Calling it after device
registration mutates dev->mode_config.privobj_list without locking while
concurrent DRM_IOCTL_MODE_ATOMIC ioctls traverse that list.

[ ... ]

> +    pub fn get_modes(&self, connector: &Connector) -> Result<i32> {
> +        // SAFETY: `self.as_raw()` and `connector.as_raw()` are valid po=
inters
> +        // by their type invariants. The C function returns the number o=
f modes
> +        // added, or a negative errno on failure.
> +        let ret =3D unsafe { bindings::drm_bridge_get_modes(self.as_raw(=
), connector.as_raw()) };
> +        if ret < 0 {
> +            Err(Error::from_errno(ret))
> +        } else {
> +            Ok(ret)
> +        }
> +    }

[Severity: Medium]
Can safe Bridge::get_modes() be called without holding
connector->dev->mode_config.mutex?

drm_bridge_get_modes() invokes bridge->funcs->get_modes(), which populates
connector->probed_modes via drm_mode_probed_add().  drm_mode_probed_add()
asserts WARN_ON(!mutex_is_locked(&connector->dev->mode_config.mutex)) and
appends to connector->probed_modes assuming that lock is held.  Because
Connector's invariants do not guarantee mode_config.mutex is held, calling
Bridge::get_modes() from a context without that lock triggers the warning
and races with concurrent mode probing such as DRM_IOCTL_MODE_GETCONNECTOR.

> +    /// Notify the bridge of a hot plug detection status change.
> +    ///
> +    /// Call &drm_bridge_funcs.hpd_notify with the given status, and the
> +    /// previously registered hot plug detection callback, if any. This =
function
> +    /// is meant to be called by bridge drivers, in case of a change in =
the
> +    /// output status, and should only be used in combination with
> +    /// DRM_BRIDGE_OP_HPD.

[Severity: Low]
Does drm_bridge_hpd_notify() actually call drm_bridge_funcs.hpd_notify?

In drivers/gpu/drm/drm_bridge.c, drm_bridge_hpd_notify() locks
bridge->hpd_mutex and invokes bridge->hpd_cb(bridge->hpd_data, status); it
never calls bridge->funcs->hpd_notify (which is a separate callback invoked
by drm_bridge_connector_hpd_notify()).  The doc comment also omits that
drm_bridge_hpd_notify() acquires a mutex and therefore requires a sleepable
context, and the commit message describes it as a consumer-side operation
even though it is a producer-side bridge driver API.

> +    pub fn hpd_notify(&self, status: ConnectorStatus) {
> +        // SAFETY: `self.as_raw()` is a valid pointer by the type invari=
ants,
> +        // and `status` maps to a valid `enum drm_connector_status` valu=
e.
> +        unsafe { bindings::drm_bridge_hpd_notify(self.as_raw(), status a=
s _) }
> +    }

[Severity: High]
Can safe Bridge::hpd_notify() lock a destroyed or uninitialized
bridge->hpd_mutex?

bridge->hpd_mutex is initialized in drm_bridge_add() rather than at
allocation time, and drm_bridge_remove() destroys it via
mutex_destroy(&bridge->hpd_mutex) while moving the bridge onto
bridge_lingering_list so existing ARef<Bridge> holders can keep
struct drm_bridge alive.  Exposing hpd_notify() on any &Bridge lets a
consumer holding an ARef<Bridge> from Bridge::from_of_node() race with or
run after provider unbind:

CPU0                              CPU1
----                              ----
drm_bridge_remove()
  list_move_tail(...,
    &bridge_lingering_list)
                                  Bridge::hpd_notify()
                                    drm_bridge_hpd_notify()
  mutex_destroy(&bridge->hpd_mutex)
                                      mutex_lock(&bridge->hpd_mutex)
                                        <-- use of destroyed mutex

Similarly, calling hpd_notify() on a bridge obtained before
drm_bridge_add() locks an uninitialized mutex.  Under CONFIG_DEBUG_MUTEXES,
mutex_destroy() asserts the mutex is unlocked and poisons lock->magic, so
this triggers debug splats, deadlock, or memory corruption.  Restricting
hpd_notify() to a registered producer handle whose lifetime ends before
drm_bridge_remove() would prevent this.

[ ... ]

> +// SAFETY: By the type invariants, this type is always refcounted.
> +unsafe impl AlwaysRefCounted for Bridge {
> +    fn inc_ref(&self) {
> +        // SAFETY: The type invariant guarantees the pointer is valid.
> +        unsafe { bindings::drm_bridge_get(self.as_raw()) };
> +    }
> +
> +    unsafe fn dec_ref(obj: NonNull<Self>) {
> +        // SAFETY: The existence of `obj` guarantees the refcount is pos=
itive.
> +        unsafe { bindings::drm_bridge_put(obj.cast().as_ptr()) };
> +    }
> +}

[Severity: Low]
Should the small helpers and C-binding forwarders in
rust/kernel/drm/bridge.rs be marked #[inline]?

AttachFlags::bitor(), Bridge::from_raw(), Bridge::as_raw(),
Bridge::attach(), Bridge::get_modes(), Bridge::hpd_notify(),
Bridge::edid_read(), Bridge::from_of_node(), and the AlwaysRefCounted
methods inc_ref() and dec_ref() all omit #[inline], preventing inlining
across crate boundaries in non-LTO builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D5
