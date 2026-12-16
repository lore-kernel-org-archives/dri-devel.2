Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C7E606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBCgSpOn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A61C111260B;
	Wed, 16 Dec 2026 09:17:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F4F810E0DD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:17:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4081844130;
 Wed, 16 Dec 2026 09:17:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 967721F01562;
 Wed, 16 Dec 2026 09:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797412631;
 bh=YAw/kMPQQucZ+27U0FMfoPGC2ypdx0PWaxqs5/tv6ig=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bBCgSpOndcpo9nlOhmr3ZGp5bOjq+bmjbvnLF4CWgEQnWuH2zxGWROXSqP8EGBYY/
 7gwg3BtNZpufF60DlwbtstBrc1UxIihDM1MCkSNsGN9LaEqkp4mnOi5MbK7xvIVfIm
 yXeRvummfIQwoRO3NoS3+p9WBDXmazaLYx2v1ci/Ynyt0fZ+h72SrL4pbVZ2hEQUfZ
 4Lvbe1MbFqHgVcMvL1idNhFpgoKw3bK5GVOcA9b4s+I4l89JoBxlO2JoEZRH6/m/53
 hIzl4QPmXVFox1fp+FFDmb+S5stReO6AfJYBgyslamrxHaoLbXchZmsGEWynCO/3UQ
 E0Y+OeQElY1Aw==
Date: Wed, 16 Dec 2026 10:17:08 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>,
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, 
 rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Subject: Re: [PATCH 2/7] rust: drm: add connector abstraction
Message-ID: <ayJVeOpTX4WHNHdR@houat>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="tlggrr2ndgqj7fxw"
Content-Disposition: inline
In-Reply-To: <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--tlggrr2ndgqj7fxw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/7] rust: drm: add connector abstraction
MIME-Version: 1.0

Hi,

On Wed, Dec 16, 2026 at 09:44:20AM +0100, Albert Esteve wrote:
> Add a Rust abstraction for DRM Connector wrapping `struct drm_connector`.
> Used by the DRM bridge abstractions added in the following patches.
> Since it is merely used as a raw pointer and managed internally by
> the DRM bridge core functions, the Connector does not need to expose
> anything else for now.
>=20
> Signed-off-by: Albert Esteve <aesteve@redhat.com>
> ---
>  rust/bindings/bindings_helper.h |   1 +
>  rust/kernel/drm/connector.rs    | 149 ++++++++++++++++++++++++++++++++++=
++++++
>  rust/kernel/drm/mod.rs          |   1 +
>  3 files changed, 151 insertions(+)
>=20
> diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_hel=
per.h
> index 3791af0aadc7..96f00809f32c 100644
> --- a/rust/bindings/bindings_helper.h
> +++ b/rust/bindings/bindings_helper.h
> @@ -30,6 +30,7 @@
> =20
>  #include <linux/acpi.h>
>  #include <linux/gpu_buddy.h>
> +#include <drm/drm_connector.h>
>  #include <drm/drm_device.h>
>  #include <drm/drm_drv.h>
>  #include <drm/drm_file.h>
> diff --git a/rust/kernel/drm/connector.rs b/rust/kernel/drm/connector.rs
> new file mode 100644
> index 000000000000..03b862553fa9
> --- /dev/null
> +++ b/rust/kernel/drm/connector.rs
> @@ -0,0 +1,149 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +//! DRM connector abstractions.
> +//!
> +//! C header: [`include/drm/drm_connector.h`](srctree/include/drm/drm_co=
nnector.h)
> +
> +use crate::{bindings, prelude::*, types::Opaque};
> +
> +/// A DRM connector (`struct drm_connector`).
> +///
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
> +
> +    /// Returns the raw pointer to the underlying `struct drm_connector`.
> +    pub fn as_raw(&self) -> *mut bindings::drm_connector {
> +        self.0.get()
> +    }
> +}

Connectors are refcounted through drm_connector_get / drm_connector_put,
so it should probably implement AlwaysRefCounted?

> +/// This enum is used to track the connector status.
> +///
> +/// C header: [`include/drm/drm_connector.h`](srctree/include/drm/drm_co=
nnector.h)
> +#[repr(u32)]
> +pub enum ConnectorStatus {
> +    /// The connector is definitely connected to a sink device, and can =
be enabled.
> +    Connected =3D 1,
> +    /// The connector isn't connected to a sink device which can be auto=
detect.
> +    /// For digital outputs like DP or HDMI (which can be realiable prob=
ed) this
> +    /// means there's really nothing there. It is driver-dependent wheth=
er a
> +    /// connector with this status can be lit up or not.
> +    Disconnected =3D 2,
> +    /// The connector's status could not be reliably detected. This happ=
ens when
> +    /// probing would either cause flicker (like load-detection when the=
 connector
> +    /// is in use), or when a hardware resource isn't available (like wh=
en
> +    /// load-detection needs a free CRTC). It should be possible to ligh=
t up the
> +    /// connector with one of the listed fallback modes. For default con=
figuration
> +    /// userspace should only try to light up connectors with unknown st=
atus when
> +    /// there's no connector with [Connected].
> +    Unknown =3D 3,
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
> +
> +/// The type of a DRM connector.
> +///
> +/// Mirrors the `DRM_MODE_CONNECTOR_*` defines in
> +/// [`include/uapi/drm/drm_mode.h`](srctree/include/uapi/drm/drm_mode.h).
> +#[repr(u32)]
> +pub enum ConnectorType {
> +    /// Unknown connector type (`DRM_MODE_CONNECTOR_Unknown`).
> +    Unknown =3D 0,
> +    /// VGA connector (`DRM_MODE_CONNECTOR_VGA`).
> +    VGA =3D 1,
> +    /// DVI-I connector (`DRM_MODE_CONNECTOR_DVII`).
> +    DVII =3D 2,
> +    /// DVI-D connector (`DRM_MODE_CONNECTOR_DVID`).
> +    DVID =3D 3,
> +    /// DVI-A connector (`DRM_MODE_CONNECTOR_DVIA`).
> +    DVIA =3D 4,
> +    /// Composite connector (`DRM_MODE_CONNECTOR_Composite`).
> +    Composite =3D 5,
> +    /// S-Video connector (`DRM_MODE_CONNECTOR_SVIDEO`).
> +    SVIDEO =3D 6,
> +    /// LVDS connector (`DRM_MODE_CONNECTOR_LVDS`).
> +    LVDS =3D 7,
> +    /// Component connector (`DRM_MODE_CONNECTOR_Component`).
> +    Component =3D 8,
> +    /// 9-pin DIN connector (`DRM_MODE_CONNECTOR_9PinDIN`).
> +    NinePinDin =3D 9,
> +    /// DisplayPort connector (`DRM_MODE_CONNECTOR_DisplayPort`).
> +    DisplayPort =3D 10,
> +    /// HDMI type A connector (`DRM_MODE_CONNECTOR_HDMIA`).
> +    HDMIA =3D 11,
> +    /// HDMI type B connector (`DRM_MODE_CONNECTOR_HDMIB`).
> +    HDMIB =3D 12,
> +    /// TV connector (`DRM_MODE_CONNECTOR_TV`).
> +    TV =3D 13,
> +    /// Embedded DisplayPort connector (`DRM_MODE_CONNECTOR_eDP`).
> +    #[allow(non_camel_case_types)]
> +    eDP =3D 14,
> +    /// Virtual connector (`DRM_MODE_CONNECTOR_VIRTUAL`).
> +    Virtual =3D 15,
> +    /// MIPI DSI connector (`DRM_MODE_CONNECTOR_DSI`).
> +    DSI =3D 16,
> +    /// DPI connector (`DRM_MODE_CONNECTOR_DPI`).
> +    DPI =3D 17,
> +    /// Writeback connector (`DRM_MODE_CONNECTOR_WRITEBACK`).
> +    Writeback =3D 18,
> +    /// SPI connector (`DRM_MODE_CONNECTOR_SPI`).
> +    SPI =3D 19,
> +    /// USB connector (`DRM_MODE_CONNECTOR_USB`).
> +    USB =3D 20,
> +}
> +
> +impl TryFrom<u32> for ConnectorType {
> +    type Error =3D Error;
> +
> +    fn try_from(v: u32) -> Result<Self> {
> +        match v {
> +            0 =3D> Ok(Self::Unknown),
> +            1 =3D> Ok(Self::VGA),
> +            2 =3D> Ok(Self::DVII),
> +            3 =3D> Ok(Self::DVID),
> +            4 =3D> Ok(Self::DVIA),
> +            5 =3D> Ok(Self::Composite),
> +            6 =3D> Ok(Self::SVIDEO),
> +            7 =3D> Ok(Self::LVDS),
> +            8 =3D> Ok(Self::Component),
> +            9 =3D> Ok(Self::NinePinDin),
> +            10 =3D> Ok(Self::DisplayPort),
> +            11 =3D> Ok(Self::HDMIA),
> +            12 =3D> Ok(Self::HDMIB),
> +            13 =3D> Ok(Self::TV),
> +            14 =3D> Ok(Self::eDP),
> +            15 =3D> Ok(Self::Virtual),
> +            16 =3D> Ok(Self::DSI),
> +            17 =3D> Ok(Self::DPI),
> +            18 =3D> Ok(Self::Writeback),
> +            19 =3D> Ok(Self::SPI),
> +            20 =3D> Ok(Self::USB),
> +            _ =3D> Err(EINVAL),
> +        }
> +    }
> +}

I'm a bit uneasy with duplicating these two enums. It's not a big deal
because both are uapis and won't change, but they might be extended in
the C code, and we forget to update them in Rust.

Is it something bindgen can deal with?

Maxime

--tlggrr2ndgqj7fxw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJXEwAKCRAnX84Zoj2+
dlEVAYCmij5/8bRwAZBLd3R169xRyCIMdu8JgdWYV9hbrT+E6HtINrEJoLVHVUZc
yY2Hh4ABf11mb22Oe1wzhE9EcflsLJQteRQOfBdUoa6CI+yMTsnFLNro1zIDd3Ou
SoKsLMZ+Cw==
=9Em5
-----END PGP SIGNATURE-----

--tlggrr2ndgqj7fxw--
