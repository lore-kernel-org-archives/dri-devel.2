Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C639606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBx8F4NJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6C3010E00D;
	Sun, 20 Dec 2026 05:06:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04F5910E22C
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:06:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D2F3C60A59;
 Sun, 20 Dec 2026 05:06:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594771F000D9;
 Sun, 20 Dec 2026 05:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797743208;
 bh=QDn3IDXmTIyf8ODJiO+jGa5Z3wH0G20I0+VnGHkcSG0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SBx8F4NJ41IVT8QV/4GGGykgS5em8BmYNxWQ8cXd4MpE019vDPWPvFgarxv9b3yoL
 URVbGMXRkwJYacJPCFxoQJXWukXlD6uM7sGJiQCiQIhwNiKq8k2N7hcvLrDLJ9xPt2
 rl46Q58j0lro9uLdNwdZrA9AJYrbIHnnOZhE33ppfXnUeIdHxJm1O1Mv2dBRH9Qle8
 IsFkx3mZb+MfWjjv9ROusEwU0Ri/84kSTYPKPqQ7tdzBq5gvq0hem22HnRCofcMnNC
 C8AP1eylPGlaCd/Nd4p76SHD37TLyDrfRv3diRjEZwfcPmZZLIzNDKf23PMStTckM2
 +JFKA8M/UyNzQ==
Message-ID: <sashiko-outbox-280111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-2-e4a5719727f0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 05:06:47 +0000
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
- [Medium] drm/panel: lg_lh500wx1_probe() breaks existing DTBs using
  power-supply
- [Medium] drm/panel: lg-lh500wx1-sd03: missing MIPI_DSI_MODE_LPM in
  dsi->mode_flags
- [Low] drm/panel: moving lg,lh500wx1-sd03 out of DRM_PANEL_SIMPLE drops
  defconfig support
- [Low] drm/panel: lg-lh500wx1-sd03: unchecked gpiod_direction_output()
  in prepare
--

commit fefe0269825aaa5325d0080e84c98392a88c75ef
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

drm/panel: Add LG LH500WX1-SD03 panel driver

This commit adds a dedicated MIPI-DSI driver for the LG LH500WX1-SD03
panel with its initialization sequence, power supplies, and reset GPIO,
and removes the panel from panel-simple.

> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 40d186d41eae7..30e62f70ff159 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -598,6 +598,18 @@ config DRM_PANEL_LG_LH400WV3
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called panel-lg-lh400wv3.
> =20
> +config DRM_PANEL_LG_LH500WX1_SD03
> +	tristate "LG LH500WX1-SD03 DSI panel"
> +	depends on OF
> +	depends on DRM_MIPI_DSI
> +	depends on BACKLIGHT_CLASS_DEVICE

[Severity: Low]
Does moving lg,lh500wx1-sd03 out of DRM_PANEL_SIMPLE into a new
default-disabled option drop SHIELD Portable panel support from
tegra_defconfig and multi_v7_defconfig?

Both defconfigs enable CONFIG_DRM_TEGRA and CONFIG_DRM_PANEL_SIMPLE, so
kernels built from them will no longer bind a driver to this panel until
CONFIG_DRM_PANEL_LG_LH500WX1_SD03 is enabled there.

[ ... ]

> diff --git a/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c b/drivers/gpu=
/drm/panel/panel-lg-lh500wx1-sd03.c
> new file mode 100644
> index 0000000000000..cd889b344180e
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c

[ ... ]

> +static int lg_lh500wx1_prepare(struct drm_panel *panel)
> +{
> +	struct lg_lh500wx1 *priv =3D to_lg_lh500wx1(panel);
> +	int ret;
> +	struct device *dev =3D panel->dev;
> +
> +	ret =3D regulator_bulk_enable(ARRAY_SIZE(lg_lh500wx1_supplies), priv->s=
upplies);
> +	if (ret < 0) {
> +		dev_err(dev, "failed to enable power supplies: %d\n", ret);
> +		return ret;
> +	}
> +
> +	msleep(20);
> +
> +	gpiod_direction_output(priv->reset_gpio, 1);
> +	msleep(20);
> +
> +	gpiod_set_value_cansleep(priv->reset_gpio, 0);

[Severity: Low]
Should the return value of gpiod_direction_output() be checked here?

Because priv->reset_gpio is requested with GPIOD_ASIS in probe, output
direction errors are deferred to prepare().  If configuring the pin fails,
priv->supplies stay enabled and lg_lh500wx1_init() runs on an unreset
panel.

Note that without depends on GPIOLIB in Kconfig, the !CONFIG_GPIOLIB stub
for gpiod_direction_output() returns -ENOSYS even for a NULL desc, so any
check needs an if (priv->reset_gpio) guard or a GPIOLIB dependency.

[ ... ]

> +static int lg_lh500wx1_probe(struct mipi_dsi_device *dsi)
> +{
> +	struct device *dev =3D &dsi->dev;
> +	struct lg_lh500wx1 *priv;
> +	int ret;
> +
> +	priv =3D devm_drm_panel_alloc(dev, struct lg_lh500wx1, panel,
> +				    &lg_lh500wx1_panel_funcs,
> +				    DRM_MODE_CONNECTOR_DSI);
> +	if (IS_ERR(priv))
> +		return PTR_ERR(priv);
> +
> +	ret =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(lg_lh500wx1_suppl=
ies),
> +					    lg_lh500wx1_supplies, &priv->supplies);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "failed to get supplies\n");

[Severity: Medium]
Does requesting only vdd and vcc supplies break existing DTBs that specify
power-supply?

Existing tegra114-roth DTBs provide power-supply =3D <&vdd_lcd>, where
vdd_lcd has regulator-boot-on without regulator-always-on.  With
lg,lh500wx1-sd03 removed from panel-simple, vdd and vcc resolve to dummy
regulators and vdd_lcd is left unclaimed, so regulator_late_cleanup() cuts
the 1.8 V panel logic rail at late init.

Commit "ARM: tegra: roth: Hook up both panel supplies" updates the in-tree
DTS later in the series, but pre-existing DTBs and intermediate commits
remain broken.  Falling back to power-supply when vcc-supply is absent
would preserve DT backwards compatibility.

[ ... ]

> +	dsi->lanes =3D 4;
> +	dsi->format =3D MIPI_DSI_FMT_RGB888;
> +	dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO;

[Severity: Medium]
Should dsi->mode_flags include MIPI_DSI_MODE_LPM?

Without MIPI_DSI_MODE_LPM, mipi_dsi_device_transfer() omits
MIPI_DSI_MSG_USE_LPM, so tegra_dsi_host_transfer() sets
DSI_HOST_CONTROL_HS and sends all post-reset init and unprepare commands
in High-Speed mode instead of Low-Power mode.

If the panel does not accept HS commands immediately after reset before
its DSI interface and clock registers are configured, initialization or
sleep entry will fail.  Other Tegra DSI panel drivers, including sibling
panel-lg-ld070wx3.c, set MIPI_DSI_MODE_LPM here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-lg-lh500wx=
1-panel-v1-0-e4a5719727f0@gmail.com?part=3D2
