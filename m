Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621C5606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H33S+7ak
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7B1210EEB6;
	Mon, 21 Dec 2026 20:34:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 680C110EEB6
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 20:34:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8681F61354;
 Mon, 21 Dec 2026 20:34:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064D21F000D9;
 Mon, 21 Dec 2026 20:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797885270;
 bh=PFepSEYhGfjG70JER8wpGd0WcdsCJRXbhjckp522ZrU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H33S+7akMUoQF083hZZ/9slkbsgYms4xEb36Zc5rPUcxyt/xUHxexPcT2CBSxV/Dz
 dtRwPqR91ojppIoYGSHJSr35cmpOg6fVVLXtLwLnjexqgF1KISnT+5tymwze2KpDOb
 cT9uel5XWzRm3CL4jUmXTdBOFHNPsLigXuT6Ykb48H13aNtqHhNNG/wtb/w0uZxIek
 PCVRqAf91bSdgbmHujtyhXhCPtFEYzBNzVJOSTa4FpY/ODVhL33slKGFDav7TJLT0+
 X/Xmw9y85O9I4d8Ep60zmnZf1K1HsRlP/IKWQSZSpsFrXzbqWhLoLsUplrbe7iUbi+
 oeDA15c73/YfA==
Message-ID: <sashiko-outbox-283271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] drm/panel: Add LG LH500WX1-SD03 panel driver
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-2-6d3c57df97a5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:34:29 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/panel: lg_lh500wx1_probe() drops power-supply breaking
  existing DTBs
- [Medium] drm/panel: lh500wx1 clock change triggers Tegra DSI clkpre
  underflow
- [Low] drm/panel: migrating lg,lh500wx1-sd03 drops ARM defconfig
  support
--

commit a1e2ea6e43b4a20a281c79748dd924ae4f017016
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

drm/panel: Add LG LH500WX1-SD03 panel driver

This commit adds a dedicated MIPI-DSI driver for the LG LH500WX1-SD03
panel with its initialization sequence, power supplies, and reset GPIO,
and removes its entry from panel-simple.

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
> +	help
> +	  Say Y here if you want to enable support for the LG LH500WX1-SD03
> +	  5.0" 720x1280 MIPI DSI panel found in the NVIDIA SHIELD Portable.
> +
> +	  To compile this driver as a module, choose M here: the module will
> +	  be called panel-lg-lh500wx1-sd03.
> +
>  config DRM_PANEL_LG_SW43408

[Severity: Low]
Should CONFIG_DRM_PANEL_LG_LH500WX1_SD03 be enabled in
arch/arm/configs/tegra_defconfig and arch/arm/configs/multi_v7_defconfig?

Both defconfigs enable CONFIG_DRM_TEGRA=3Dy and CONFIG_DRM_PANEL_SIMPLE=3Dy,
which previously covered lg,lh500wx1-sd03.  Because this commit removes
the panel-simple entry and leaves the new Kconfig option disabled by
default, kernels built from those defconfigs or updated with olddefconfig
will no longer bind a panel driver, leaving output->panel NULL in
tegra_dsi_host_attach().

[ ... ]

> diff --git a/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c b/drivers/gpu=
/drm/panel/panel-lg-lh500wx1-sd03.c
> new file mode 100644
> index 0000000000000..fbe5cef784076
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-lg-lh500wx1-sd03.c
> @@ -0,0 +1,223 @@

[ ... ]

> +static const struct drm_display_mode lg_lh500wx1_mode =3D {
> +	.clock =3D (720 + 12 + 4 + 112) * (1280 + 8 + 4 + 12) * 60 / 1000,
> +	.hdisplay =3D 720,

[Severity: Medium]
Does lowering .clock from 67000 kHz to 66347 kHz trigger an underflow
in Tegra's DSI D-PHY timing programming on tegra114-roth?

At 66347 kHz with 4 lanes and RGB888, tegra_dsi_encoder_atomic_check()
computes plld as 399 MHz instead of 402 MHz.  That rounds state->period
from 2 ns to 3 ns and raises the byte-clock period passed to
tegra_dsi_set_phy_timing() from 16 ns to 24 ns.

Because mipi_dphy_timing_get_default() fixes timing->clkpre at 8 ns,
DSI_TIMING_FIELD(8, 24, 1) evaluates (DIV_ROUND_CLOSEST(8, 24) - 1) &
0xff.  That programs 0xff (256 byte-clock cycles, about 6.14 us) into
the T_CLK_PRE field of DSI_PHY_TIMING_2 instead of 0.

Keeping .clock at 67000 kHz, or fixing the clkpre/DSI_TIMING_FIELD
calculation in drivers/gpu/drm/tegra/ first, avoids this regression.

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
Does dropping power-supply break existing NVIDIA SHIELD Portable DTBs?

Existing DTBs and arch/arm/boot/dts/nvidia/tegra114-roth.dts at this
commit bind vdd_lcd through power-supply, where vdd_lcd has
regulator-boot-on without regulator-always-on.  Because this probe only
requests vdd and vcc, the regulator core substitutes dummy regulators.

With vdd_lcd left unclaimed, regulator_late_cleanup() disables
vdd_lcd_1v8 at late init, cutting 1.8 V logic power to the panel and
breaking display output.

Note that commit "ARM: tegra: roth: Add panel reset GPIO and power
supplies" later in this series updates the in-tree DTS to provide
vcc-supply and vdd-supply, but that does not preserve backwards
compatibility with existing DTBs or bisectability at this commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-lg-lh500wx=
1-panel-v2-0-6d3c57df97a5@gmail.com?part=3D2
