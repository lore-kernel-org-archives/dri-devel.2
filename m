Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074CC606A336
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AexT0Lzj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 704AC1125BB;
	Wed, 16 Dec 2026 08:55:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B31EF1125BB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:55:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 37E6D62670;
 Wed, 16 Dec 2026 08:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5981F0156D;
 Wed, 16 Dec 2026 08:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411317;
 bh=BfKZbKGP/+R0+5Q3/iSpFoUeMBJCxeG95wwnMaSwDeo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AexT0Lzj3ytdSB0sKlY63sQ6dV5ZYhB2VlKGsKZ560r8SwALYf2MM2sPTXG/Dj+qy
 BgxvZEhTeleQit6pqweWJ5Fe6LBkfSOQXTu+sVLJzihwoPYySLzVQRAajyeTUUGA6z
 poJ4WC9D8Fj9UXCeCN4KlhNO8hZ5g43mZLkuR1xIQkONUQnAGXjERHx4wHAXIPmvGH
 yFY1JCJAHnxjbfMPPGNAUaprRNletcpGfWgV5BG/LCZ+RJpAsiXycwWMZdeYTcU2cu
 K9a5lj5Vre/u+rMGOH2YJ8v7SYCgsUxtc8Cnj+5DHuAt5rSD/KScIYoyN7NwYrG8mD
 h4EDT91l7iTlA==
Message-ID: <sashiko-outbox-272580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] rust: of: add Node type
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:55:17 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] rust: of: Node::from_device() races with node removal causing
  use-after-free
- [Medium] rust: of: Node::from_raw() omits refcount preconditions and
  takes const ptr
- [Low] rust: of: rust_helper_device_of_node() duplicates dev_of_node()
- [Low] rust: of: Node invariants doc and commit message misdescribe
  inline wrapper
- [Low] rust: of: missing inline attributes on small Node abstraction
  methods
- [Low] rust: of: modified import block violates kernel vertical import
  style
--

commit f174c40be912556765823309a556a6130fe1129f
Author: Albert Esteve <aesteve@redhat.com>

rust: of: add Node type

This commit adds a Rust Node abstraction wrapping struct device_node with
AlwaysRefCounted support, along with C helper wrappers for accessing a
device's OF node and managing its reference count.

> diff --git a/rust/helpers/device.c b/rust/helpers/device.c
> index 3be4ee5907841..d6087ac862c6a 100644
> --- a/rust/helpers/device.c
> +++ b/rust/helpers/device.c
> @@ -30,3 +30,8 @@ __rust_helper const char *rust_helper_dev_name(const st=
ruct device *dev)
>  {
>  	return dev_name(dev);
>  }
> +
> +__rust_helper struct device_node *rust_helper_device_of_node(const struc=
t device *dev)
> +{
> +	return dev->of_node;
> +}

[Severity: Low]
Should this wrap dev_of_node() instead of reading dev->of_node directly?

include/linux/device.h already provides dev_of_node(struct device *dev),
which folds to NULL when !IS_ENABLED(CONFIG_OF).  Wrapping it as
rust_helper_dev_of_node() matches the other helpers in this file and
works directly with Device::as_raw() returning *mut bindings::device.

> diff --git a/rust/kernel/of.rs b/rust/kernel/of.rs
> index d0318f62afd7c..5a146100ae020 100644
> --- a/rust/kernel/of.rs
> +++ b/rust/kernel/of.rs
> @@ -4,9 +4,13 @@
> =20
>  use crate::{
>      bindings,
> +    device::Device,
>      device_id::{RawDeviceId, RawDeviceIdIndex},
>      prelude::*,
> +    sync::aref::AlwaysRefCounted,
> +    types::Opaque,
>  };

[Severity: Low]
Since this patch touches the import block, should it follow the kernel
vertical import style from Documentation/rust/coding-guidelines.rst (one
item per line in device_id::{ ... } and a trailing // comment on braced
lists)?

[ ... ]

> @@ -53,3 +57,59 @@ macro_rules! of_device_table {
>          $crate::module_device_table!("of", $crate::of::DeviceId, $($tt)*=
);
>      };
>  }
> +
> +/// A device tree node (`struct device_node`).
> +///
> +/// # Invariants
> +///
> +/// The inner pointer is always a valid, non-null pointer to a `struct d=
evice_node`
> +/// with a positive reference count.
> +#[repr(transparent)]
> +pub struct Node(Opaque<bindings::device_node>);

[Severity: Low]
Node wraps struct device_node inline via Opaque<bindings::device_node>,
not a pointer to it.  Both the # Invariants comment here and the commit
message describe a nonexistent inner pointer and should instead describe
instances of Node as valid, reference-counted struct device_node objects.

> +impl Node {
> +    /// Creates a reference from a raw pointer.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must be a valid, non-null `struct device_node` pointer tha=
t remains
> +    /// valid for the lifetime `'a`.
> +    pub unsafe fn from_raw<'a>(ptr: *const bindings::device_node) -> &'a=
 Self {
> +        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
> +        unsafe { &*ptr.cast() }
> +    }
> +
> +    /// Returns the raw pointer to the underlying `struct device_node`.
> +    pub(crate) fn as_raw(&self) -> *const bindings::device_node {
> +        self.0.get() as _
> +    }

[Severity: Medium]
Does Node::from_raw()'s safety contract allow callers to violate
AlwaysRefCounted and trigger refcount corruption or use-after-free?

Because Node implements AlwaysRefCounted, safe code can upgrade &'a Node
via ARef::from() -> of_node_get() and outlive 'a.  Under CONFIG_OF_DYNAMIC,
of_node_get() calls kobject_get(&node->kobj), so from_raw() must require
an initialized device_node with a non-zero refcount for all of 'a.

Also, from_raw() takes *const bindings::device_node and as_raw() returns
*const even though inc_ref() casts it to *mut to mutate kobj via
of_node_get(); using *mut bindings::device_node avoids accepting pointers
with read-only provenance.

> +    /// Returns the device tree node of `dev`, if it has one.
> +    ///
> +    /// The returned reference is borrowed from `dev`: the device keeps =
its
> +    /// node for as long as it exists.
> +    pub fn from_device<'a>(dev: &'a Device) -> Option<&'a Self> {
> +        // SAFETY: By the type invariants, `dev.as_raw()` is a valid poi=
nter to a
> +        // `struct device`.
> +        let ptr =3D unsafe { bindings::device_of_node(dev.as_raw()) };
> +        if ptr.is_null() {
> +            return None;
> +        }
> +        // SAFETY: `ptr` is non-null, as checked above, and lives for as=
 long as
> +        // `dev`.
> +        Some(unsafe { Self::from_raw(ptr) })
> +    }
> +}

[Severity: High]
Can Node::from_device() race with device_remove_of_node() and return a
dangling &Node, causing a use-after-free?

Holding &Device (or ARef<Device>) only keeps struct device alive; it does
not keep dev->of_node alive or serialize against detachment.  Under
CONFIG_PCI_DYNAMIC_OF_NODES, pci_stop_dev() calls of_pci_remove_node()
before put_device(), which frees the node while ARef<Device> is held:

CPU0 (hot-unplug)                 CPU1 (holds ARef<Device>)
pci_stop_dev()
  ...
  of_pci_remove_node()
    device_remove_of_node()
      of_node_put(dev->of_node)
                                  Node::from_device(&dev)
                                    read dev->of_node =3D=3D np
      dev->of_node =3D NULL
    of_changeset_revert/destroy
    of_node_put(np) -> kfree(np)
                                  ARef::from(node)
                                    of_node_get(np)  <-- use-after-free

Even without the concurrent read race on dev->of_node, a &'a Node
borrowed from ARef<Device> before hot-unplug becomes dangling once
of_pci_remove_node() frees np.

> +// SAFETY: By the type invariants, this type is always refcounted.
> +unsafe impl AlwaysRefCounted for Node {
> +    fn inc_ref(&self) {
> +        // SAFETY: The type invariant guarantees the pointer is valid.
> +        unsafe { bindings::of_node_get(self.as_raw().cast_mut()) };
> +    }
> +
> +    unsafe fn dec_ref(obj: NonNull<Self>) {
> +        // SAFETY: The safety requirements guarantee that the refcount i=
s non-zero.
> +        unsafe { bindings::of_node_put(obj.cast().as_ptr()) };
> +    }
> +}

[Severity: Low]
Should the five new thin wrapper methods in rust/kernel/of.rs
(Node::from_raw(), Node::as_raw(), Node::from_device(), inc_ref(), and
dec_ref()) be marked #[inline] so they can be inlined across crates?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D1
