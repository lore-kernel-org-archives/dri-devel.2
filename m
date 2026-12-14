Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAF9606A6BA
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duKIeGYA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2060710E673;
	Mon, 14 Dec 2026 14:47:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD28710E673
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:47:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 032D661E50;
 Mon, 14 Dec 2026 14:47:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001EA1F01565;
 Mon, 14 Dec 2026 14:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259648;
 bh=mHG1DBeQmSsIpucToIAbjCUGQlA6JCzkCyiHOq2YQm8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=duKIeGYA0DdbZKdFbdXwZ7BbGXpeuW3s5OCPFXVcvC//aCjibECpeWE+Aso5KPafp
 aAYxC1P94sMDHEdLlbbLgXSIg3fFVQSgz5OuEdgt3jubxib/ukhn+RWKhmMEzgnsd/
 /pwWZ7ePeO+Ve248wz876SbCc6kY6O1oTBb/1mpLXhIUoJNV8og9ns+32q+w7usPDx
 U47YUYpC+539kBn6EBeDByavKkd1TXg8kQxXGtlkfohQD+7q22UfEuTYZgGHlUOM/M
 k7SEOnhuSkMFs5yTkczW0G79qZCV3K44W2Sny7BGAmgpDXgVNNQgB3RIUbeBpkJj8F
 ZDdkrVNy5SRlg==
Message-ID: <sashiko-outbox-268760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] video: aperture: hand off EFI earlycon on
 aperture acquisition
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>,
 "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Javier
 Martinez Canillas" <javierm@redhat.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>,
 "Helge Deller" <deller@gmx.de>, "Hans
 de Goede" <hansg@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-efi-earlycon-v4-4-b4b2bb62a6e4@yandex-team.ru>
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
 <20261214-efi-earlycon-v4-4-b4b2bb62a6e4@yandex-team.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:47:27 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] video: aperture: unconditional efi_earlycon_unregister()
  drops primary earlycon
- [Medium] video: devm_aperture_acquire_for_platform_device() drops
  earlycon on defer
- [Low] efi: earlycon: APERTURE_HELPERS select omits PCI resize and MFD
  callers
- [Low] efi: earlycon: TOCTOU race and repeated lock in
  efi_earlycon_unregister()
--

commit 52a01639d0eaaab59f5948c31c4728591d7e32de
Author: Mikhail Rudenko <xyzzy@yandex-team.ru>

video: aperture: hand off EFI earlycon on aperture acquisition

This commit adds an opt-in "handoff" option to earlycon=3Defifb and
unregisters the EFI earlycon when a graphics driver acquires a firmware
framebuffer aperture or removes conflicting devices.

> diff --git a/drivers/firmware/efi/Kconfig b/drivers/firmware/efi/Kconfig
> index 29e0729299f5b..3dcfcd64b1f32 100644
> --- a/drivers/firmware/efi/Kconfig
> +++ b/drivers/firmware/efi/Kconfig
> @@ -219,6 +219,7 @@ config EFI_DISABLE_PCI_DMA
>  config EFI_EARLYCON
>  	def_bool y
>  	depends on SERIAL_EARLYCON && !ARM
> +	select APERTURE_HELPERS if (DRM || FB || VFIO_PCI_CORE)
>  	select FONT_SUPPORT
>  	select ARCH_USE_MEMREMAP_PROT
> =20

[Severity: Low]
Does gating APERTURE_HELPERS on (DRM || FB || VFIO_PCI_CORE) miss other
callers of the aperture removal helpers?

When those options are disabled, CONFIG_APERTURE_HELPERS stays unset and
the aperture removal helpers compile to no-op stubs.  Resizing a VGA BAR
in __resource_resize_store() then skips efi_earlycon_unregister() before
clearing PCI_COMMAND_MEMORY, leaving earlycon writing to a relocated BAR.

ls2k_bmc_probe() in drivers/mfd/ls2k-bmc-core.c also calls
aperture_remove_conflicting_devices() without depending on DRM, FB, or
VFIO_PCI_CORE.

> diff --git a/drivers/firmware/efi/earlycon.c b/drivers/firmware/efi/early=
con.c
> index 4ff21ee4a0526..1ec2bfd42bf05 100644
> --- a/drivers/firmware/efi/earlycon.c
> +++ b/drivers/firmware/efi/earlycon.c
> @@ -14,15 +14,25 @@
> =20
>  #include <asm/early_ioremap.h>
> =20
> -static const struct console *earlycon_console __initdata;
> +static struct console *earlycon_console;
>  static const struct font_desc *font;
>  static u16 cur_line_y, max_line_y;
>  static u32 efi_x_array[1024];
>  static u32 efi_x, efi_y;
>  static u64 fb_base;
>  static bool fb_wb;
> +static bool fb_handoff;
>  static void *efi_fb;
> =20
> +void efi_earlycon_unregister(void)
> +{
> +	if (!earlycon_console || !fb_handoff)
> +		return;
> +
> +	if (console_is_registered(earlycon_console))
> +		unregister_console(earlycon_console);
> +}
> +

[Severity: Low]
Is there a TOCTOU race between console_is_registered() and
unregister_console() here?

Both functions acquire console_list_lock() separately, and the aperture
callers do not serialize efi_earlycon_unregister().  Two concurrent callers
can both call unregister_console(), causing the loser to log a duplicate
"disabled" message and clear CON_ENABLED before returning -ENODEV.

Because earlycon_console is never cleared after handoff, every later
aperture helper call still takes console_list_lock().  Serializing the
check and unregistration under console_list_lock() (or a local mutex with
a handoff-done flag) would avoid both issues.

[ ... ]

> diff --git a/drivers/video/aperture.c b/drivers/video/aperture.c
> index 2b5a1e666e9b2..249b037562103 100644
> --- a/drivers/video/aperture.c
> +++ b/drivers/video/aperture.c

[ ... ]

> @@ -240,7 +241,13 @@ int devm_aperture_acquire_for_platform_device(struct=
 platform_device *pdev,
>  					      resource_size_t base,
>  					      resource_size_t size)
>  {
> -	return devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_pl=
atform_device);
> +	int ret;
> +
> +	ret =3D devm_aperture_acquire(&pdev->dev, base, size, aperture_detach_p=
latform_device);
> +	if (!ret)
> +		efi_earlycon_unregister();
> +
> +	return ret;
>  }
>  EXPORT_SYMBOL(devm_aperture_acquire_for_platform_device);

[Severity: Medium]
Can calling efi_earlycon_unregister() here permanently drop EFI earlycon
if the platform driver defers or fails probe?

devm_aperture_acquire() registers a devres action so aperture ownership is
rolled back on failure, whereas unregister_console() runs
efi_earlycon_exit() and unmaps efi_fb with no way to restore it.

For example, simplefb_probe() calls this helper before
simplefb_clocks_get(), simplefb_regulators_get(), and
simplefb_attach_genpds(), which can return -EPROBE_DEFER.  If probe defers
or fails later, no driver owns the display while earlycon is already gone.

> @@ -284,6 +291,8 @@ static void aperture_detach_devices(resource_size_t b=
ase, resource_size_t size)
>  int aperture_remove_conflicting_devices(resource_size_t base, resource_s=
ize_t size,
>  					const char *name)
>  {
> +	efi_earlycon_unregister();
> +
>  	/*
>  	 * If a driver asked to unregister a platform device registered by
>  	 * sysfb, then can be assumed that this is a driver for a display
> @@ -349,6 +358,8 @@ int aperture_remove_conflicting_pci_devices(struct pc=
i_dev *pdev, const char *na
>  	resource_size_t base, size;
>  	int bar, ret =3D 0;
> =20
> +	efi_earlycon_unregister();
> +
>  	sysfb_disable(&pdev->dev);
> =20
>  	for (bar =3D 0; bar < PCI_STD_NUM_BARS; ++bar) {

[Severity: Medium]
Should efi_earlycon_unregister() check whether the device or address range
actually conflicts with the EFI framebuffer before dropping earlycon?

In aperture_remove_conflicting_pci_devices(), sysfb_disable(&pdev->dev)
only disables sysfb for the primary framebuffer parent and
aperture_detach_devices() checks BAR overlap, yet
efi_earlycon_unregister() runs unconditionally.

On a multi-GPU system, probing a secondary GPU or binding a secondary VGA
device to vfio-pci in vfio_pci_vga_init() then silently drops the primary
EFI earlycon with no replacement console.

aperture_remove_conflicting_devices() and
devm_aperture_acquire_for_platform_device() similarly ignore (base, size),
so acquiring a non-overlapping range such as VGA_FB_PHYS_BASE in
vga16fb_probe() also drops earlycon.

Passing the physical range to efi_earlycon_unregister() and checking
overlap against fb_base (per PCI memory BAR or against sysfb_parent_dev()
in the PCI path) would restrict handoff to conflicting apertures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-efi-earlyc=
on-v4-0-b4b2bb62a6e4@yandex-team.ru?part=3D4
