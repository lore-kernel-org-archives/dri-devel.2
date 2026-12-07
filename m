Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E370F606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QODAKbKl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50D4710EA8F;
	Mon,  7 Dec 2026 01:18:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4038B10EA8F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:18:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 291E842E48;
 Mon,  7 Dec 2026 01:18:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C2E1F00936;
 Mon,  7 Dec 2026 01:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796606323;
 bh=p0cq1IOJDTTPAAFhkJr7M0N0E72DRbRtYLvsjewlu9I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QODAKbKlJ1VSh5OSEWtZEthTI3N6C2DDKg8ReDZwMmkFq+vQZGLMC64DVKPCgLn1y
 js81om6irE2TQAu/851pe5O3fTnRZiTIo13IoRDsR+rOADnUUDzVpmsO9h3CrrlQaL
 azf5veidQwMmKM8zoOhuLSkEOhLghmnTglCBGE7OHnfDbMyVDMXb33YghNetO/EEij
 bWWFvXUM/Em9tf20OwzNV5BZnMXlpxMLqFL/ydVq5REZNGz8OmOcJVsLolpjYSTLCi
 TkhhvcXtCU+QnlnnyEfGYmmXC1MegNN8NEkPgMopu5kWZee8I+seK6TWezERSOXMOu
 q8CbOiT1FFKbQ==
Message-ID: <sashiko-outbox-253086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] drm/nouveau: leave GSP-capable GPUs to nova-core
 when requested
To: "Dave Airlie" <airlied@redhat.com>, "Lyude Paul" <lyude@redhat.com>,
 "Danilo
 Krummrich" <dakr@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev
In-Reply-To: <20261207-nova-nouveau-gsp-v5-2-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-2-44e7c28a72a5@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:18:42 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/nouveau: unbalanced vga_switcheroo_unregister_handler()
  when no GPUs bind
- [Low] drm/nouveau: Kconfig single-boot override omits
  nova-core.bind_gsp=3D0
- [Low] drm/nouveau: nvkm_device_ctor() may leave BAR0 big-endian on
  bind_gsp=3D0
--

commit c29fbe7c4e0214ae6a35ac0258c8c93147a6f06a
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau: leave GSP-capable GPUs to nova-core when requested

This commit adds the DRM_NOUVEAU_BIND_GSP Kconfig option and bind_gsp
module parameter so nouveau can reject GSP-capable (Turing and later)
PCI GPUs during nvkm_device_ctor() and clean up partially constructed
device state for handoff to another driver.

> diff --git a/drivers/gpu/drm/nouveau/Kconfig b/drivers/gpu/drm/nouveau/Kc=
onfig
> index 3b5757aed9c84..e47587b68871f 100644
> --- a/drivers/gpu/drm/nouveau/Kconfig
> +++ b/drivers/gpu/drm/nouveau/Kconfig
> @@ -120,3 +120,23 @@ config DRM_NOUVEAU_SIL164
>  	help
>  	  Support for sil164 and similar single-link (or dual-link
>  	  when used in pairs) TMDS transmitters.
> +
> +config DRM_NOUVEAU_BIND_GSP
> +	bool "Make nouveau the default driver for GSP-capable GPUs"
> +	depends on DRM_NOUVEAU && NOVA_CORE
> +	default y
> +	help
> +	  Make nouveau bind to all NVIDIA GPUs by default, as it always
> +	  has.
> +
> +	  If another NVIDIA driver, such as nova-core, should claim the
> +	  GSP-capable (Turing and later) GPUs instead, say N here; nouveau
> +	  then leaves those GPUs alone and continues to bind to pre-Turing
> +	  GPUs itself. For a single boot, nouveau.bind_gsp=3D1 makes nouveau
> +	  claim them again.

[Severity: Low]
Is nouveau.bind_gsp=3D1 alone enough to make nouveau claim GSP-capable GPUs
for a single boot when CONFIG_DRM_NOUVEAU_BIND_GSP=3Dn?

With commit "nova-core: only bind to GPUs when explicitly requested",
nova-core's bind_gsp defaults to true when CONFIG_DRM_NOUVEAU_BIND_GSP=3Dn.
Passing only nouveau.bind_gsp=3D1 leaves both drivers trying to bind, racing
as modules or letting built-in nova-core win when DRM_NOUVEAU=3Dm.

Should the help text also mention passing nova-core.bind_gsp=3D0?

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouv=
eau/nouveau_drm.c
> index 14fe9b00ecca5..14e9c32234c10 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c

[ ... ]

> @@ -882,7 +889,8 @@ static int nouveau_drm_probe(struct pci_dev *pdev,
>  	/* We need to check that the chipset is supported before booting
>  	 * fbdev off the hardware, as there's no way to put it back.
>  	 */
> -	ret =3D nvkm_device_pci_new(pdev, nouveau_config, nouveau_debug, &devic=
e);
> +	ret =3D nvkm_device_pci_new(pdev, nouveau_config, nouveau_debug,
> +				  nouveau_bind_gsp, &device);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can returning early here with bind_gsp=3D0 cause an unbalanced
vga_switcheroo_unregister_handler() when the nouveau module is unloaded?

nouveau_drm_init() calls nouveau_dsm_detect(), which scans all NVIDIA PCI
display devices and sets nouveau_dsm_priv.optimus_detected or
dsm_detected.  When bind_gsp=3D0 rejects every GPU before
nouveau_register_dsm_handler() runs, nouveau_drm_exit() still calls
nouveau_unregister_dsm_handler(), which only checks those detection flags.

Because vga_switcheroo_unregister_handler() clears the global handler
without checking ownership, unloading nouveau disables vga_switcheroo
for another driver (such as amdgpu ATPX or apple-gmux).  Tracking
registration success in nouveau_dsm_priv would avoid the unpaired call.

Separately, because nouveau_dsm_detect() populates global nouveau_dsm_priv
across all NVIDIA display devices, a mixed system with a rejected Turing+
Optimus GPU and a bound pre-Turing GPU can retain the rejected GPU's
dhandle and evaluate its _DSM powerdown during runtime suspend.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/=
gpu/drm/nouveau/nvkm/engine/device/base.c
> index a2ed8c4fe52a0..9d8e82781a257 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c

[ ... ]

> @@ -3381,6 +3404,21 @@ nvkm_device_ctor(const struct nvkm_device_func *fu=
nc,
>  		goto done;
>  	}
> =20
> +	/* Unless nouveau is the default NVIDIA driver, leave GSP-capable
> +	 * (Turing and later) PCI GPUs to other drivers, such as nova-core.
> +	 * Older GPUs are always bound.
> +	 *
> +	 * Reject before subdevs are constructed, as that would already load
> +	 * GSP firmware for GPUs that are not going to be used.
> +	 */
> +	if (device->func->pci && device->card_type >=3D TU100 &&
> +	    !device->func->pci(device)->bind_gsp) {
> +		nvdev_info(device, "leaving GSP-capable GPU to other drivers "
> +			   "(bind_gsp=3D0)\n");
> +		ret =3D -ENODEV;
> +		goto done;
> +	}

[Severity: Low]
Can rejecting a GPU here on a big-endian host leave its BAR0 MMIO in
big-endian mode for the next driver?

Earlier in nvkm_device_ctor(), nvkm_device_endianness() writes 0x01000001
to NV_PMC_BOOT_1 on CONFIG_CPU_BIG_ENDIAN hosts, and nvkm_device_dtor()
unmaps device->pri without restoring little-endian mode.  Although
NOVA_CORE needs !CPU_BIG_ENDIAN, bind_gsp=3D0 is still usable for vfio-pci.

If Turing+ hardware honors the NV_PMC_BOOT_1 switch, a subsequent driver
or passthrough guest that does not reset the GPU or check NV_PMC_BOOT_1
would read byte-swapped registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nova-nouve=
au-gsp-v5-0-44e7c28a72a5@redhat.com?part=3D2
