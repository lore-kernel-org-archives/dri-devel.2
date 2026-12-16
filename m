Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978B8606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtspNb02
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04A4010E7CD;
	Wed, 16 Dec 2026 08:54:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C88F710E7CD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:54:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C92FE625FF;
 Wed, 16 Dec 2026 08:54:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4781F01566;
 Wed, 16 Dec 2026 08:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411268;
 bh=jJ9jcJgorglsBAHwIH684iGo9RJCP8TbOEOdzplDafo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FtspNb02ratLzKsv0vfBswmqJE5jUH4H189vpKlglcYal9nI1rG/ePOp+xjc7Ocji
 1D3s/Aqq3I+wmZOWhXmhurp+SlcvJYmcwOfa9seFEY5ZWgLskIOZvwu3kGWNebswJS
 5qmaC49tMrIN6R2Hd7gPFPQrw9ASchCmf6uHtefRBkxpY4Y28GmSqerQkmZ1ptPMuK
 qSl5Z6oxDZsqzwY8mAOWDmVxfIpN81T3SkH4n7Ug5HXEVjQVf/fruxMjo84pgSgMuU
 r6+w4Xa5juQsOOaPdjSe2lAzuoAcFywB4h+JyBoqGkc2ZqSyZFPOEKr+zCyNNtAFDz
 1vkhdu84BK1Fg==
Message-ID: <sashiko-outbox-272577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] rust: drm: add KUnit tests for bridge
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-7-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-7-6d6239c260c0@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:54:27 +0000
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
- [High] rust: drm: missing refcount increment before ARef::from_raw()
  in Bridge::new()
- [High] rust: drm: driver data T dropped on unbind instead of
  drm_bridge_funcs.destroy
- [Medium] rust: drm: Bridge::new() accepts Device<Normal> instead of
  Device<Bound>
- [Medium] rust: drm: missing 'static, Send, and Sync bounds on
  Bridge::new() driver data
- [Low] rust: drm: missing DRM=3Dy dependency for
  RUST_DRM_BRIDGE_KUNIT_TEST
- [Low] rust: drm: non-vertical and redundant core::mem import in bridge
  tests
--

commit faafcc5065df577919fc8c7c5a602590d23a551e
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add KUnit tests for bridge

This commit adds a KUnit test module for the Rust DRM bridge API covering
type conversions, BridgeContainer layout invariants, and bridge ops flag
derivation, gated on CONFIG_RUST_DRM_BRIDGE_KUNIT_TEST.

> diff --git a/rust/kernel/Kconfig.test b/rust/kernel/Kconfig.test
> index 3bf4194f28c7c..70a26ec44e564 100644
> --- a/rust/kernel/Kconfig.test
> +++ b/rust/kernel/Kconfig.test
> @@ -104,4 +104,14 @@ config RUST_TIME_KUNIT_TEST
> =20
>  	  If unsure, say N.
> =20
> +config RUST_DRM_BRIDGE_KUNIT_TEST
> +	bool "KUnit tests for Rust bridge API" if !KUNIT_ALL_TESTS
> +	default KUNIT_ALL_TESTS

[Severity: Low]
Should RUST_DRM_BRIDGE_KUNIT_TEST depend on DRM=3Dy?

rust/kernel/lib.rs gates the drm module on CONFIG_DRM =3D "y" and DRM is
tristate, so enabling this option (including via KUNIT_ALL_TESTS=3Dy) when
CONFIG_DRM is n or m silently omits the rust_kernel_drm_bridge test suite.

> diff --git a/rust/kernel/drm/bridge.rs b/rust/kernel/drm/bridge.rs
> index 00b7e54b55bd4..864c9319ba723 100644
> --- a/rust/kernel/drm/bridge.rs
> +++ b/rust/kernel/drm/bridge.rs
> @@ -1118,3 +1118,147 @@ fn drop(&mut self) {
>          unsafe { bindings::drm_bridge_remove(self.0.as_raw()) };
>      }
>  }
> +
> +#[cfg(CONFIG_RUST_DRM_BRIDGE_KUNIT_TEST)]
> +#[macros::kunit_tests(rust_kernel_drm_bridge)]
> +mod tests {
> +    use super::*;
> +    use core::mem::{align_of, offset_of, size_of, ManuallyDrop, MaybeUni=
nit};

[Severity: Low]
Should this follow the kernel Rust vertical import style (one item per
line with a trailing empty comment)?  offset_of, ManuallyDrop, and
MaybeUninit are also already imported in the parent module and brought in
by use super::*, so only align_of and size_of are needed here.

[ ... ]

> +    #[test]
> +    fn bridge_container_layout() {
> +        assert_eq!(offset_of!(BridgeContainer<TestData>, data), 0);

[Severity: High]
In Bridge::new() from commit "rust: drm: add bridge producer abstractions",
does ARef::from_raw() claim the same single reference already owned by
devres?

__devm_drm_bridge_alloc() initializes bridge->refcount to 1 and registers
drm_bridge_put_void as a devres action on dev, and Bridge::new() wraps the
pointer with ARef::from_raw() without calling drm_bridge_get().

If a caller drops the returned ARef<Bridge> while dev is still bound (such
as on a probe error path), drm_bridge_put() frees bridge->container early.
Devres teardown then runs drop_bridge_data() and drm_bridge_put_void() on
freed memory, causing a use-after-free and refcount underflow.

Bridge::new() should acquire an additional bridge reference before
returning ARef<Bridge>.

[Severity: High]
In Bridge::new() from commit "rust: drm: add bridge producer abstractions",
can drop_bridge_data() destroy driver data T while DRM bridge callbacks
still access it?

Bridge::new() ties drop_bridge_data::<T> to device unbind via
devm_add_action_or_reset() and leaves drm_bridge_funcs.destroy unset.  If
an encoder or consumer still holds a reference when dev unbinds, devres
drops T in place while struct drm_bridge remains live.

Any later DRM callback (such as detach or atomic_disable) then calls
BridgeFuncsVTable::data_from_bridge() on the destroyed T, causing a
use-after-free.  Dropping T in drm_bridge_funcs.destroy ties its lifetime
to the final bridge reference in __drm_bridge_free().

[Severity: Medium]
In Bridge::new() from commit "rust: drm: add bridge producer abstractions",
should the dev parameter be &Device<Bound> instead of &Device?

Unparameterized Device defaults to Device<Normal>, which does not
guarantee a bound device.  Because Bridge::new() attaches devres actions
via __devm_drm_bridge_alloc() and devm_add_action_or_reset(), safe callers
can register devres resources on an unbound device, risking leaks or races.

[Severity: Medium]
In Bridge::new() and BridgeFuncs from commit "rust: drm: add bridge
producer abstractions", is driver data T missing 'static, Send, and Sync
bounds?

Bridge::new() moves T into a heap-allocated BridgeContainer<T> whose &T is
recovered concurrently across threads in C vtable callbacks via
BridgeFuncsVTable::data_from_bridge(), and whose destructor runs on an
arbitrary teardown thread.

Without T: 'static + Send + Sync, safe Rust code can pass a T borrowing
stack data (causing a stack use-after-free after Bridge::new() returns), a
!Sync type such as Cell or RefCell (causing data races across callbacks),
or a !Send type dropped on another thread.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D7
