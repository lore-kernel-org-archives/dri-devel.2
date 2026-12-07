Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBDF606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SL3Nmq9+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBD2710F4B2;
	Mon,  7 Dec 2026 16:44:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3C0110F4B2
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:44:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 182E9622D5;
 Mon,  7 Dec 2026 16:44:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18EB1F0093B;
 Mon,  7 Dec 2026 16:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796661851;
 bh=ZNdn0sv7UqqyW3OFzJ+VYCyeBSRUYGdoqsLOOWoDahE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SL3Nmq9+y4qC517aDCHi1zR7J788sBiWZT/0Gz1cM2oHaKtrIhRi8LItijGs9bDkO
 g6pO21Y0F9RDW0wpUh4u4szrq9BcGu2EKX9HkeCpeNJ01udR6kLSYgmfvWpzmdV8PN
 qThq/OsWA1zjk1sfEJ+8YwofKNOqBuq8IWOHa9dhR/EACJxh1jjJowr3LmVIZo0MY9
 3qLTKBX2S80dRfTQj14238qplRqfCDGRYccSSpisPX4wiChqhiarxvJYovQaLaQSq9
 RdymL6NJy0D3L/vjg06V0+ynaKFsNpseSMYWB8W486lxHhOb3J+Sc0WPlqEs/p7uGG
 ME4IStgBxUrLA==
Message-ID: <sashiko-outbox-254505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/stm: ltdc: disable the LTDC left enabled by the
 bootloader
To: "Dario Binacchi" <dario.binacchi@amarulasolutions.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207153223.1582744-1-dario.binacchi@amarulasolutions.com>
References: <20261207153223.1582744-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:44:11 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/stm: ltdc_stop() prematurely blanks display before probe
  deferral
- [Medium] drm/stm: ltdc_stop() uses arbitrary 5-6 ms delay without HW
  sync
- [Medium] drm/stm: ltdc_stop() uses clk_get_optional() for mandatory
  STM32MP25 bus clock
- [Low] drm/stm: missing Fixes trailer for boot-hang fix in
  stm_drm_platform_probe()
--

commit 7d48717cf607191ca4f4be043c8a1fa3f40f63bd
Author: Dario Binacchi <dario.binacchi@amarulasolutions.com>

> drm/stm: ltdc: disable the LTDC left enabled by the bootloader
>
> Removing the firmware framebuffer releases the LTDC clocks. If the
> bootloader left the LTDC enabled, they are gated while it is still
> fetching the framebuffer, which may hang the system, as seen on the
> Engicam MicroGEA-STM32MP257D-RMM.
>
> Disable the LTDC before removing the firmware framebuffer and give
> it time to stop, as gating the clocks right after disabling it is
> not safe either.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

[Severity: Low]
This fixes a boot hang introduced when stm_drm_platform_probe() started
removing conflicting firmware framebuffers before stopping the LTDC.
Should this include:

  Fixes: 77177c934c9a ("drm/stm: remove conflicting framebuffers")

> diff --git a/drivers/gpu/drm/stm/drv.c b/drivers/gpu/drm/stm/drv.c
> index 0967b9b3451db..97a65e978a9b9 100644
> --- a/drivers/gpu/drm/stm/drv.c
> +++ b/drivers/gpu/drm/stm/drv.c
> @@ -190,6 +190,10 @@ static int stm_drm_platform_probe(struct platform_de=
vice *pdev)
> =20
>  	DRM_DEBUG("%s\n", __func__);
> =20
> +	ret =3D ltdc_stop(pdev);
> +	if (ret)
> +		return ret;
> +
>  	ret =3D aperture_remove_all_conflicting_devices(drv_driver.name);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Does calling ltdc_stop() here prematurely blank the bootloader display on
deferred or failed probes?

drv_load() -> ltdc_load() resolves panels and bridges via
drm_of_find_panel_or_bridge() and ltdc_encoder_init(), which routinely
return -EPROBE_DEFER.  Stopping LTDC and removing simplefb beforehand
blanks the screen on deferral and loses display output if probe fails.

ltdc_stop() also duplicates MMIO mapping and clock setup that ltdc_load()
repeats with devm_* APIs.  Moving LTDC shutdown and
aperture_remove_all_conflicting_devices() into ltdc_load() after endpoint
lookup succeeds, before asserting rstc, would avoid both issues.

> diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
> index 5311e0b3e8dcd..c6b1c59a7c5e9 100644
> --- a/drivers/gpu/drm/stm/ltdc.c
> +++ b/drivers/gpu/drm/stm/ltdc.c

[ ... ]

> @@ -1921,6 +1922,67 @@ int ltdc_resume(struct drm_device *ddev)
>  	return ret;
>  }
> =20
> +/*
> + * The clocks of an LTDC left enabled by the bootloader must not be gate=
d while
> + * it is fetching the framebuffer, so disable it before they are release=
d.
> + */
> +int ltdc_stop(struct platform_device *pdev)
> +{

[ ... ]

> +	bus_clk =3D clk_get_optional(dev, "bus");
> +	if (IS_ERR(bus_clk)) {
> +		ret =3D PTR_ERR(bus_clk);
> +		goto put_pixel_clk;
> +	}

[Severity: Medium]
Can clk_get_optional() allow an unclocked register access on STM32MP25?

On st,stm32mp251-ltdc and st,stm32mp255-ltdc the bus clock is mandatory,
as ltdc_load() enforces with devm_clk_get(dev, "bus").  If CK_BUS_LTDC
returns -ENOENT (for example when filtered by RIFSC security in
stm32_rcc_clock_init()), clk_get_optional() silently turns it into NULL.

clk_prepare_enable(NULL) then succeeds as a no-op, leaving
readl(regs + LTDC_GCR) to run with the bus clock disabled, which can
trigger an external abort or bus hang during probe.

[ ... ]

> +	gcr =3D readl(regs + LTDC_GCR);
> +	if (gcr & GCR_LTDCEN) {
> +		writel(gcr & ~GCR_LTDCEN, regs + LTDC_GCR);
> +		/* Let the LTDC stop before its clocks can be gated */
> +		usleep_range(5000, 6000);
> +	}

[Severity: Medium]
Is an arbitrary 5-6 ms delay enough to guarantee the LTDC has stopped
fetching before its clocks are gated?

This clears GCR_LTDCEN without flushing the posted write, disabling active
layers, or polling hardware status to confirm scanout and bus transfers
have quiesced.  5-6 ms is less than a third of a 60 Hz frame period, so
with slower pixel clocks or bus contention the hang can still occur.

Note also that ltdc_encoder_disable() -> ltdc_crtc_atomic_disable() ->
ltdc_suspend() gates all LTDC clocks immediately with no delay after
clearing GCR_LTDCEN, so either runtime suspend shares the same hazard or
the difference in teardown (such as disabling layers) needs to be handled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153223.1582=
744-1-dario.binacchi@amarulasolutions.com?part=3D1
