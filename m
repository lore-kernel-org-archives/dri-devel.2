Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C299B606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5kbR+c3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2758410E540;
	Fri, 18 Dec 2026 10:46:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B9BA10E540
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:46:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 22EB94489A;
 Fri, 18 Dec 2026 10:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C301F000D9;
 Fri, 18 Dec 2026 10:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797590774;
 bh=xHpK0k/+25FxVI1d99DwP2IQ4lB1YfyeG4aHLnrsvn4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=R5kbR+c36GE7seBQaLMQW5sg322gK/9hzauxEBzGsvXOvmLi1iTVMU4ki2B9lQDFD
 KutLk2Gp1Tn3BtIkrE4ABnxyggs+PUXyzZ+XehPc1ErLy9z8ZtdKvYeVA366DHn16/
 PEoBm7aCMFqRVW6Ry4GEJ4KcLf325MC3PMLHxwprXPP/RAmkdax6PNHH2hsFdxGWIE
 o5qDRDgnYC3C+wbQcamuCzSL1HFk3akhLUYm4HanR0O09hc9/gw+w7oRSK/N0gcgGK
 7okODoABfggcXeBCHcmeYDWX3Ag6IpGw7Q4wgv8lOj3G1JIu1u4f5C5uhV7ronAPnh
 lU9yqWWbsUcxw==
Date: Fri, 18 Dec 2026 11:46:11 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Albert Esteve <aesteve@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>, 
 rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
Subject: Re: [PATCH 6/7] rust: drm: add bridge producer abstractions
Message-ID: <ayUMyhqLgQRsNnEu@houat>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-6-6d6239c260c0@redhat.com>
 <ayJZZTkXJJR-2kD1@houat> <DNM8W4HR1LD5.2ZMJL2C7XTJGH@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="hlxwaesiqnugskwx"
Content-Disposition: inline
In-Reply-To: <DNM8W4HR1LD5.2ZMJL2C7XTJGH@kernel.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--hlxwaesiqnugskwx
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 6/7] rust: drm: add bridge producer abstractions
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 03:59:59PM +0100, Danilo Krummrich wrote:
> On Wed Dec 16, 2026 at 10:55 AM CET, Maxime Ripard wrote:
> >>  impl Bridge {
> >> +    /// Allocates and initialises a new bridge, together with its dri=
ver
> >> +    /// data.
> >> +    ///
> >> +    /// The bridge is allocated with `devm_drm_bridge_alloc()` semant=
ics: the
> >> +    /// initial reference count is dropped when `dev` is unbound, and=
 `T` is
> >> +    /// dropped at that point too. Use [`Registration::register`] to =
add the
> >> +    /// bridge to the global bridge registry.
> >> +    pub fn new<T: BridgeFuncs>(dev: &Device, data: T, type_: Connecto=
rType) -> Result<ARef<Self>> {
> >> +        // SAFETY: `dev` is valid by its type invariants;
> >> +        // `BridgeFuncsVTable::build()` returns a valid, static
> >> +        // `drm_bridge_funcs` pointer.
> >> +        let container =3D from_err_ptr(unsafe {
> >> +            bindings::__devm_drm_bridge_alloc(
> >> +                dev.as_raw(),
> >> +                core::mem::size_of::<BridgeContainer<T>>(),
> >> +                offset_of!(BridgeContainer<T>, bridge),
> >> +                BridgeFuncsVTable::<T>::build(),
> >> +            )
> >> +        })? as *mut BridgeContainer<T>;
> >> +
> >> +        // SAFETY: `container` is a valid pointer to the block alloca=
ted by
> >> +        // `__devm_drm_bridge_alloc`, whose `data` field has not been
> >> +        // initialised yet.
> >> +        unsafe {
> >> +            core::ptr::write(
> >> +                core::ptr::addr_of_mut!((*container).data),
> >> +                ManuallyDrop::new(data),
> >> +            );
> >> +        };
> >> +
> >> +        // SAFETY:
> >> +        // - `dev.as_raw()` is a pointer to a valid and bound device.
> >> +        // - `container.cast()` is a valid pointer to the initialised
> >> +        //   `BridgeContainer<T>`.
> >> +        to_result(unsafe {
> >> +            // `devm_add_action_or_reset` calls `drop_bridge_data` on=
 failure,
> >> +            // so `data` is dropped even if this registration fails.
> >> +            // Registering after `__devm_drm_bridge_alloc` ensures de=
vres LIFO
> >> +            // order: `drop_bridge_data` runs before the initial brid=
ge
> >> +            // reference is dropped, and thus before the container is=
 freed.
> >> +            bindings::devm_add_action_or_reset(
> >> +                dev.as_raw(),
> >> +                Some(drop_bridge_data::<T>),
> >> +                container.cast(),
> >> +            )
> >> +        })?;
> >
> > I don't think that's correct. In their data, bridges might have two
> > different types of data: the ones used related to their underlying
> > device (clock, interrupts, etc.), and the ones to make the DRM driver
> > work (things like mutexes, workqueues, timers, connectors possibly,
> > etc.)
> >
> > The two kinds have different lifetimes. The device ones indeed need to
> > be dropped when the device goes away and their access gated by
> > drm_bridge_enter()/_exit(). But all the "framework" ones need to remain
> > there and be dropped only when the last refcount to the bridge is
> > dropped.
>=20
> Yes, there's two lifetimes that need to be decoupled. The lifetime of the=
 core
> data structure and the lifetime of the associated private data of the dri=
ver.
>=20
> The core code should take care of this by synchronizing core callbacks th=
at
> provide access to the associated driver's private data, such that they ca=
n't
> reach the driver anymore after the bridge is removed.

I know we discussed it a couple of times already, but still not really
sure how it could work in practice. Let's assume the worst (I think?)
case where the bridge is removed while a commit is happening.

You're after the ioctl has been made, so gating any driver access there
wouldn't prevent it. And yet, since the commit is in flight we might
still do some things at the driver level that are important, like
sending the vblank event.

drm_bridge_enter is pretty new, so I don't think its usage reflects what
drivers need for now, but if we consider drm_dev_enter/_exit instead we
have things like:
https://elixir.bootlin.com/linux/v7.3.6/source/drivers/gpu/drm/amd/amdgpu/a=
mdgpu_gem.c#L130

However, that's true that the vast majority of drivers just don't bother
and abort everything when drm_dev_enter() fails, so maybe it will be
good enough for now.

Maxime

--hlxwaesiqnugskwx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayUO7gAKCRAnX84Zoj2+
dj0BAYCT9QgNB4v21YsK9astcftCLhuPDQuRbm5bJbI6xYzZXXVQHaMt0gkvVVxK
8Pnenh8BgPxrAUL4vuoHve+3gYAbozwfdNOcBap8tYTMjziItgf11L5Ei1fzZq4a
Hnd+3HZ2sQ==
=CUjn
-----END PGP SIGNATURE-----

--hlxwaesiqnugskwx--
