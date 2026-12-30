Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE5D606A689
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWC30+uq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FC7B10EE76;
	Wed, 30 Dec 2026 20:03:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D92C10EE76
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:03:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DD4E260CA9;
 Wed, 30 Dec 2026 20:02:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583D01F000DA;
 Wed, 30 Dec 2026 20:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798660979;
 bh=pbU+Ui8I1UPnfMmc5CIL6zA92tV32QfxDxuk5N/sCqM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WWC30+uqxL0otjgvbtGrGngg50t4gC1Lfcy2DrWHBeOg5f1aZWLr/wF7BygMKnDGV
 qVror+eI+WDjskIKe2bDjxFS4OgwoJUY92g09fG3DP3Q0UvkhCVBmGDHQhHCbXbEhI
 iDY4Z9llKsi1esLsHVYog6dk5a6pbq66e0AFiuFdTKgiiD0R1nFUzmT+dBVag6IpWO
 SaCYAHtYZs1Wp9n8dYmOojFCyiX5kM+EfF7qQfb40Rqm56FoIANFauVgIBGdAReloG
 JE+u/PCwa45EsYnpc9H5HbbXwBddejI2ckKKLscfYXCTfv4HwRK7OKjWmNS8fX7CeM
 IUHQVl0OzUakg==
Message-ID: <sashiko-outbox-293264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/panel: Add Samsung S6E3FA3/S6E3FA5 panel driver
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-op3t-panel-v1-2-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-2-86800fa5ea80@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:02:58 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/panel: s6e3fa5_bl_update_status() misuses
  backlight_is_blank()
- [Medium] drm/panel: s6e3fa5_probe() backlight sysfs races with DSI
  attach/detach
- [Medium] drm/panel: s6e3fa5_probe() drives enable_gpio high before
  power-on
- [Medium] drm/panel: unsynchronized dsi->mode_flags and transfers in
  s6e3fa5
- [Low] drm/panel: s6e3fa5_bl_update_status() skips LPM restore on error
- [Low] drm/panel: s6e3fa5_probe() sets video-mode DSI flags in command
  mode
--

commit c5bdb22ce29f8910e9a2ddb1833d549de7755171
Author: Vladlen Grachev <webholt@gmail.com>

drm/panel: Add Samsung S6E3FA3/S6E3FA5 panel driver

This commit adds a MIPI DSI panel driver for the Samsung S6E3FA3 and
S6E3FA5 1080x1920 AMOLED command-mode panels used in the OnePlus 3 and
OnePlus 3T, along with its Kconfig, Makefile, and MAINTAINERS entries.

Link: https://github.com/msm8916-mainline/linux-mdss-dsi-panel-driver-gener=
ator
Link: https://github.com/OnePlusOSS/android_kernel_oneplus_msm8996/blob/3a7=
c7509843471485bb2585d7bc555cec5bf9770/arch/arm64/boot/dts/15811_PVT2/dsi-pa=
nel-samsung_s6e3fa3_1080p_cmd.dtsi
Link: https://github.com/OnePlusOSS/android_kernel_oneplus_msm8996/blob/3a7=
c7509843471485bb2585d7bc555cec5bf9770/arch/arm64/boot/dts/15811_PVT2/dsi-pa=
nel-samsung_s6e3fa5_1080p_cmd.dtsi

> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e3fa5.c b/drivers/gpu/=
drm/panel/panel-samsung-s6e3fa5.c
> new file mode 100644
> index 0000000000000..6f0029bb94d5a
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e3fa5.c
> @@ -0,0 +1,325 @@

[ ... ]

> +static int s6e3fa5_on(struct s6e3fa5 *ctx)
> +{
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> +
> +	ctx->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
> +
> +	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 20);
> +	ctx->desc->init(&dsi_ctx);
> +	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 96);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
> +static int s6e3fa5_off(struct s6e3fa5 *ctx)
> +{
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> +
> +	ctx->dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
> +
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 40);
> +	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 160);
> +
> +	return dsi_ctx.accum_err;
> +}

[Severity: Medium]
Can concurrent backlight updates race with s6e3fa5_on() and s6e3fa5_off()
on dsi->mode_flags and DSI transfers?

drm_panel_prepare() and drm_panel_unprepare() hold panel->follower_lock,
whereas sysfs brightness writes enter s6e3fa5_bl_update_status() under
bd->ops_lock and bd->update_lock.  Because s6e3fa5_create_backlight()
leaves props.power at BACKLIGHT_POWER_ON, backlight_is_blank() is false
during the initial prepare:

CPU0                             CPU1
drm_panel_prepare()
  s6e3fa5_on()
    dsi->mode_flags |=3D LPM
    mipi_dsi_msleep(..., 20)
                                 brightness_store()
                                   s6e3fa5_bl_update_status()
                                     dsi->mode_flags &=3D ~LPM  <-- data ra=
ce
                                     mipi_dsi_dcs_set_display_brightness()
    ctx->desc->init()  <-- sent in HS mode, interleaved with brightness

mipi_dsi_device_transfer() reads dsi->mode_flags locklessly on every
transfer, so this can send init or shutdown commands in the wrong LP/HS
mode or interleave brightness writes with test-key sequences and power-off.
Serializing prepare, unprepare, and backlight updates with a shared mutex
(and checking panel prepared state) would prevent the race.

[ ... ]

> +static int s6e3fa5_bl_update_status(struct backlight_device *bl)
> +{
> +	struct mipi_dsi_device *dsi =3D bl_get_data(bl);
> +	u16 brightness =3D backlight_get_brightness(bl);
> +	int ret;
> +
> +	/*
> +	 * The DSI link may be off while the backlight is blanked. The
> +	 * brightness is sent again when the panel is enabled.
> +	 */
> +	if (backlight_is_blank(bl))
> +		return 0;

[Severity: Medium]
Is backlight_is_blank() the right check here?

When userspace blanks the backlight via sysfs bl_power or
drm_panel_disable() calls backlight_disable(), returning early drops the
brightness 0 write; because s6e3fa5_panel_funcs has no .disable callback,
drm_panel_disable() leaves the panel lit.

Conversely, s6e3fa5_create_backlight() leaves props.power at
BACKLIGHT_POWER_ON (0) and props.state at 0, so backlight_is_blank() is
false before the first enable (or after a failed prepare when
drm_panel_enable() still runs), allowing brightness writes to send DSI
transfers to a powered-off panel.  Checking !ctx->panel.prepared instead
(as sofef00_panel_bl_update_status() does in panel-samsung-sofef00.c)
handles both cases.

> +	dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
> +
> +	ret =3D mipi_dsi_dcs_set_display_brightness(dsi, brightness);
> +	if (ret < 0)
> +		return ret;
> +
> +	dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
> +
> +	return 0;
> +}

[Severity: Low]
Should MIPI_DSI_MODE_LPM still be restored in dsi->mode_flags when
mipi_dsi_dcs_set_display_brightness() fails?  Also,
mipi_dsi_dcs_set_display_brightness() is deprecated in favor of
mipi_dsi_dcs_set_display_brightness_multi().

[ ... ]

> +	ctx->enable_gpio =3D devm_gpiod_get(dev, "enable", GPIOD_OUT_HIGH);
> +	if (IS_ERR(ctx->enable_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ctx->enable_gpio),
> +				     "Failed to get enable-gpios\n");
> +
> +	ctx->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
> +	if (IS_ERR(ctx->reset_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
> +				     "Failed to get reset-gpios\n");

[Severity: Medium]
Should enable_gpio be requested with GPIOD_OUT_LOW instead of
GPIOD_OUT_HIGH?

The binding defines enable-gpios as active-high, and probe asserts
reset_gpio right below while vddio and vdda are still off.  Requesting
enable_gpio high drives it before regulators are enabled and leaves it
asserted if probe defers or fails, or while the panel sits unprepared.

Also, s6e3fa5_power_off() calls regulator_bulk_disable() before
deasserting enable_gpio instead of reversing s6e3fa5_prepare()'s power-on
order.

[ ... ]

> +	dsi->lanes =3D 4;
> +	dsi->format =3D MIPI_DSI_FMT_RGB888;
> +	dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO_BURST | MIPI_DSI_MODE_VIDEO_HSE=
 |
> +			  MIPI_DSI_MODE_NO_EOT_PACKET |
> +			  MIPI_DSI_CLOCK_NON_CONTINUOUS;

[Severity: Low]
Should MIPI_DSI_MODE_VIDEO_BURST and MIPI_DSI_MODE_VIDEO_HSE be dropped
here?  This is a command-mode panel with MIPI_DSI_MODE_VIDEO unset, and
DSI host drivers that check MIPI_DSI_MODE_VIDEO_BURST without gating on
MIPI_DSI_MODE_VIDEO (such as dsi_phy_init() in
drivers/gpu/drm/stm/dw_mipi_dsi-stm.c) will miscalculate the lane PLL
clock.

[ ... ]

> +	ctx->panel.backlight =3D s6e3fa5_create_backlight(dsi);
> +	if (IS_ERR(ctx->panel.backlight))
> +		return dev_err_probe(dev, PTR_ERR(ctx->panel.backlight),
> +				     "Failed to create backlight\n");
> +
> +	ret =3D devm_drm_panel_add(dev, &ctx->panel);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_mipi_dsi_attach(dev, dsi);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "Failed to attach to DSI host\n");

[Severity: Medium]
Can backlight sysfs writes race with devm_mipi_dsi_attach() during probe
and devm_mipi_dsi_detach() during teardown?

s6e3fa5_create_backlight() publishes the backlight sysfs attributes with
props.power set to BACKLIGHT_POWER_ON before devm_mipi_dsi_attach() runs,
and mipi_dsi_device_transfer() does not check dsi->attached:

CPU0                             CPU1
s6e3fa5_probe()
  s6e3fa5_create_backlight()
                                 brightness_store()
                                   s6e3fa5_bl_update_status()
                                     dsi->mode_flags &=3D ~LPM  <-- data ra=
ce
                                     ops->transfer()  <-- before attach
  devm_mipi_dsi_attach()
    dsi_host_attach()
      ... =3D dsi->mode_flags

On unbind or probe failure, devres also runs devm_mipi_dsi_detach() before
unregistering the backlight, allowing sysfs writes to call ops->transfer()
on an already-detached DSI device.  Guarding s6e3fa5_bl_update_status() on
!ctx->panel.prepared avoids both windows while keeping backlight
registration before devm_drm_panel_add().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-op3t-panel=
-v1-0-86800fa5ea80@gmail.com?part=3D2
