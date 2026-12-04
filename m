Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92026606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=Ke2n1ZTh;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=N4/j7vGB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC3A6112D3D;
	Fri,  4 Dec 2026 08:00:04 +0000 (UTC)
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 247BB10E156
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796350701;
 bh=QTphd/q2HLlMOipUmhF2/D924G+3sPwQngLarETUmXo=;
 b=Ke2n1ZTh88pUxiB6PGdh7ufz1bZfQMLdyXZ94Ngy183i4AAx4JZihyQpJQG9kxBFn4EO76s4Q
 9C5k0Xcb1OISPCNW3sdTjtzyqnmJy4oJGogZXWVtmBg+1qtyblN7G44seedYv5REaHBjcuB9b8M
 Pq5cM9sMeo5HR21Qe3fdqE4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796350701;
 bh=QTphd/q2HLlMOipUmhF2/D924G+3sPwQngLarETUmXo=;
 b=N4/j7vGBj4YSsT5VaIxDyw6WPTj/fWXLVJwcFOJGzWnzrxvL15aaf/wkdseHlKsuPSdZ56Y9p
 PKelFGLw6JpJKJKSriPqQktpcYX7kOBnq51OuXJooWULxZwo3v9UoulKJwpc0b9hLTuO6n28S4Y
 Y/de32kAgd59cUPXnLrOVfk=
CFBL-Feedback-ID: 6b1222e8fbac5e9026047166:b90c41b745a1ae8a409bfbbceae48841
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b1222e8fbac5e9026047166
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <a8c50e2de2f36cb4075329d17337d2035d2c4241.camel@maintainer.cc>
Subject: Re: [PATCH] drm/nouveau/dispnv04: Fix PCI device reference leaks on
 nForce
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Yuho Choi <oss.patchbox@gmail.com>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
Date: Thu, 03 Dec 2026 21:18:15 -0500
In-Reply-To: <20261129050056.953620-2-oss.patchbox@gmail.com>
References: <20261129050056.953620-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

Will push to drm-misc-next in a moment

On Sun, 2026-11-29 at 05:00 +0000, Yuho Choi wrote:
> nv04_update_arb() and nouveau_hw_get_clock() read memory settings
> from
> functions of the nForce/nForce2 host bridge. They look the device up
> with pci_get_domain_bus_and_slot(), which returns it with an elevated
> reference count, and pass it straight to pci_read_config_dword()
> without ever dropping that reference.
>=20
> Both are called from nv04_crtc_do_mode_set_base() through
> nouveau_calc_arb(), so every mode set on an nForce or nForce2 IGP
> leaks two references to host bridge functions.
>=20
> Keep the device in a local variable and call pci_dev_put() once its
> config space has been read, as nv1a_ram_new() does for the same host
> bridge.
>=20
> Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Compile-tested only (x86_64, DRM_NOUVEAU=3Dm, W=3D1, on drm-misc-fixes).
> I
> don't have an nForce or nForce2 board, and QEMU does not emulate
> these
> GPUs, so I could not run this path.
>=20
> The lookups could in theory return NULL; that is unchanged here,
> since
> these host bridge functions are always present on nForce chipsets.
>=20
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/arb.c |=C2=A0 6 ++++--
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/hw.c=C2=A0 | 13 +++++++++----
> =C2=A02 files changed, 13 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> index 1d3542d6006b..15859ec5a532 100644
> --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> @@ -209,11 +209,13 @@ nv04_update_arb(struct drm_device *dev, int
> VClk, int bpp,
> =C2=A0	sim_data.two_heads =3D nv_two_heads(dev);
> =C2=A0	if ((pdev->device & 0xffff) =3D=3D 0x01a0 /*CHIPSET_NFORCE*/ ||
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0xffff) =3D=3D 0x01f0 /*CHIPSET=
_NFORCE2*/) {
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t type;
> =C2=A0		int domain =3D pci_domain_nr(pdev->bus);
> =C2=A0
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 1),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x7c, &type);
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 1);
> +		pci_read_config_dword(bridge, 0x7c, &type);
> +		pci_dev_put(bridge);
> =C2=A0
> =C2=A0		sim_data.memory_type =3D (type >> 12) & 1;
> =C2=A0		sim_data.memory_width =3D 64;
> diff --git a/drivers/gpu/drm/nouveau/dispnv04/hw.c
> b/drivers/gpu/drm/nouveau/dispnv04/hw.c
> index 8b376f9c8746..4b29b77baaac 100644
> --- a/drivers/gpu/drm/nouveau/dispnv04/hw.c
> +++ b/drivers/gpu/drm/nouveau/dispnv04/hw.c
> @@ -223,9 +223,12 @@ nouveau_hw_get_clock(struct drm_device *dev,
> enum nvbios_pll_type plltype)
> =C2=A0
> =C2=A0	if (plltype =3D=3D PLL_MEMORY &&
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0x0ff0) =3D=3D CHIPSET_NFORCE) =
{
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t mpllP;
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 3),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x6c, &mpllP);
> +
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 3);
> +		pci_read_config_dword(bridge, 0x6c, &mpllP);
> +		pci_dev_put(bridge);
> =C2=A0		mpllP =3D (mpllP >> 8) & 0xf;
> =C2=A0		if (!mpllP)
> =C2=A0			mpllP =3D 4;
> @@ -234,10 +237,12 @@ nouveau_hw_get_clock(struct drm_device *dev,
> enum nvbios_pll_type plltype)
> =C2=A0	} else
> =C2=A0	if (plltype =3D=3D PLL_MEMORY &&
> =C2=A0	=C2=A0=C2=A0=C2=A0 (pdev->device & 0xff0) =3D=3D CHIPSET_NFORCE2) =
{
> +		struct pci_dev *bridge;
> =C2=A0		uint32_t clock;
> =C2=A0
> -
> 		pci_read_config_dword(pci_get_domain_bus_and_slot(domain, 0, 5),
> -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x4c, &clock);
> +		bridge =3D pci_get_domain_bus_and_slot(domain, 0, 5);
> +		pci_read_config_dword(bridge, 0x4c, &clock);
> +		pci_dev_put(bridge);
> =C2=A0		return clock / 1000;
> =C2=A0	}
> =C2=A0
>=20
> base-commit: e950f467b8adbfb2f460d9b9454280cdbf597885
