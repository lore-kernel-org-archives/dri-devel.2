Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41307606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrEz092p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6DFB10E13E;
	Wed, 16 Dec 2026 08:53:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F023E10E13E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:53:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D3284438BC;
 Wed, 16 Dec 2026 08:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC1A1F00936;
 Wed, 16 Dec 2026 08:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411231;
 bh=gNdRe8D4yLubX9jPNXZECHgeQeJBp9cOOCcyNlP7csQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LrEz092pLuDv20+KFz3j1PrTqKlIU/qg20s4Sw9peGd5Kh0iMd/2wsUYCaJXoiRhY
 6vKExLZ5jPe2116Q87BPeU1RD+6OQmLdLZHJJ/Cq8AWxyv0evvS/99cS296V4bv/14
 rpN2VO0+PJaozgAjWUuQsk4uXnZx5O0gyApqn8CIRGJd2OZZDJvNa4OqB6sEQkey2A
 ZhtkwNBrSEvFw1s5m2Jkl1GPv1KB/srtSKod10MtGChcDqucXVNrP15r3zbLX7x3mR
 +IJ5NtVLOtWKY+ImeeHZiX/EwJGcItLceMj8E0dzszNj7FdMwo3QA7w6kUQoxiR9yP
 jXcs+cOocbS8A==
Message-ID: <sashiko-outbox-272573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] rust: drm: add connector abstraction
To: "Albert Esteve" <aesteve@redhat.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:53:51 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] rust: drm: missing kCFI cfi_encoding for enum
  drm_connector_status
- [Low] rust: drm: broken rustdoc intra-doc link in
  ConnectorStatus::Unknown
- [Low] rust: drm: hardcoded discriminants in ConnectorStatus and
  ConnectorType
- [Low] rust: drm: missing standard derives on ConnectorStatus and
  ConnectorType
- [Low] rust: drm: inaccurate Connector invariant and missing INVARIANT
  comment
- [Low] rust: drm: missing #[inline] on small abstraction helpers in
  connector.rs
- [Low] rust: drm: horizontal import statement violates vertical import
  style
--

commit cdb13839e32cd11d56fbf8e929b8b6cd5c21bb74
Author: Albert Esteve <aesteve@redhat.com>

rust: drm: add connector abstraction

This commit adds a Rust abstraction for struct drm_connector along with
ConnectorStatus and ConnectorType enums for use by DRM bridge
abstractions.

> diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_hel=
per.h
> index 3791af0aadc73..96f00809f32c0 100644
> --- a/rust/bindings/bindings_helper.h
> +++ b/rust/bindings/bindings_helper.h
> @@ -30,6 +30,7 @@
> =20
>  #include <linux/acpi.h>
>  #include <linux/gpu_buddy.h>
> +#include <drm/drm_connector.h>
>  #include <drm/drm_device.h>

[Severity: Medium]
Does enum drm_connector_status need a kCFI encoding entry in
rust/bindgen_parameters?

By default bindgen generates bindings::drm_connector_status as a plain
integer, whereas kCFI encodes C enum types by name.  Under
CONFIG_CFI_CLANG=3Dy, indirect C-to-Rust callbacks taking or returning enum
drm_connector_status (such as drm_bridge_funcs::detect and
drm_bridge_funcs::hpd_notify added later in this series) will fail the
kCFI check and trap.

Adding --newtype-enum and a cfi_encoding attribute for
drm_connector_status in rust/bindgen_parameters, and converting
ConnectorStatus to and from bindings::drm_connector_status, would match
the other callback enums there.

> diff --git a/rust/kernel/drm/connector.rs b/rust/kernel/drm/connector.rs
> new file mode 100644
> index 0000000000000..03b862553fa9c
> --- /dev/null
> +++ b/rust/kernel/drm/connector.rs
> @@ -0,0 +1,149 @@

[ ... ]

> +use crate::{bindings, prelude::*, types::Opaque};

[Severity: Low]
Should these imports use the vertical import layout from
Documentation/rust/coding-guidelines.rst (one item per line with a
trailing empty comment) instead of grouping them on a single line?

[ ... ]

> +/// # Invariants
> +///
> +/// The inner pointer is always a valid, non-null pointer to a `struct d=
rm_connector`.
> +#[repr(transparent)]
> +pub struct Connector(Opaque<bindings::drm_connector>);
> +
> +impl Connector {
> +    /// Creates a reference to a [`Connector`] from a raw pointer.
> +    ///
> +    /// # Safety
> +    ///
> +    /// `ptr` must be a valid, non-null pointer to a `struct drm_connect=
or` that
> +    /// remains valid for at least the lifetime `'a`.
> +    pub unsafe fn from_raw<'a>(ptr: *mut bindings::drm_connector) -> &'a=
 Self {
> +        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
> +        unsafe { &*ptr.cast() }
> +    }

[Severity: Low]
Connector wraps Opaque<bindings::drm_connector> by value rather than
holding an inner pointer, so the invariant comment does not match the
struct definition.  Connector::from_raw() is also missing an INVARIANT
comment explaining why the type invariants hold.

> +    /// Returns the raw pointer to the underlying `struct drm_connector`.
> +    pub fn as_raw(&self) -> *mut bindings::drm_connector {
> +        self.0.get()
> +    }
> +}

[Severity: Low]
Should Connector::from_raw(), Connector::as_raw(),
ConnectorStatus::try_from(), and ConnectorType::try_from() be marked
#[inline], matching the convention for small abstraction helpers in the
kernel crate?

[ ... ]

> +#[repr(u32)]
> +pub enum ConnectorStatus {

[Severity: Low]
Should ConnectorStatus and ConnectorType derive Copy, Clone, Debug,
PartialEq, and Eq?  Without those derives callers cannot copy them
without moving, compare them with =3D=3D, or format them with Debug.

[ ... ]

> +    /// userspace should only try to light up connectors with unknown st=
atus when
> +    /// there's no connector with [Connected].
> +    Unknown =3D 3,

[Severity: Low]
Will [Connected] fail rustdoc intra-doc link resolution under
CONFIG_DRM=3Dy?  Enum variants are not in unqualified scope in doc
comments, so this needs to be [Self::Connected] or
[ConnectorStatus::Connected] to avoid breaking rustdoc builds with
warnings-as-errors.

> +}
> +
> +impl TryFrom<u32> for ConnectorStatus {
> +    type Error =3D Error;
> +    fn try_from(v: u32) -> Result<Self> {
> +        match v {
> +            1 =3D> Ok(Self::Connected),
> +            2 =3D> Ok(Self::Disconnected),
> +            3 =3D> Ok(Self::Unknown),
> +            _ =3D> Err(EINVAL),
> +        }
> +    }
> +}

[Severity: Low]
Can ConnectorStatus and ConnectorType assign their discriminants from the
bindgen constants (bindings::drm_connector_status and
bindings::DRM_MODE_CONNECTOR_*) instead of hardcoding raw integers, and
match against those constants or Self::Variant as u32 in TryFrom<u32>?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-drm_bridge=
_bindings-v1-0-6d6239c260c0@redhat.com?part=3D2
