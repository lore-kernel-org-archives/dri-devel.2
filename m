Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7073606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlE+qTdY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3722810E3F2;
	Mon, 30 Nov 2026 11:59:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1D8310E3F2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:59:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2563E60E2B;
 Mon, 30 Nov 2026 11:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9611F00899;
 Mon, 30 Nov 2026 11:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796039968;
 bh=k4Msu2K+ycNirTm2bqIYBv9AfyOxcfywmvN/Vbg3AaU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dlE+qTdYSdYKkraJ2/69LEvy8Xl0mXfON2fymIwTp4YizFlqtH5Bxh7p5fNDj9DiI
 S1RmcSEzjfyuMd0Sda+EmaDlrO9njHbz4RF86B/tBCmpdH+D2xo9/WkGgFlmJ4tRPE
 pNE13EUd+2EL5sc7MuQmmN6I6A/ZxCijs1We15iVsheM5BT8rUI2LT1LLaP8xbHAmi
 FEil/DkaEpQr9CQUxy1vc4fZmf5IsRy8mzrHI0Pibpw3Tf/QsEife+hZuEm1RRkGf/
 kYCdBQHCtNyrofbNeLBMoSs7mz30voA6JtDVCtraRlLBoWg4mxjP5Wn1ZirjgEzyRz
 MQ623Alv1TYaw==
Message-ID: <sashiko-outbox-241000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/13] drm/tegra: rgb: Parameterize configuration
 based on bus flags and DT property
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130114155.72920-12-clamor95@gmail.com>
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-12-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 11:59:28 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/tegra: rgb: inverted default pclk polarity in
  tegra_rgb_encoder_enable()
--

commit 4442e43504544159a06f87b67bae36bb5b0f8fcf
Author: Svyatoslav Ryhel <clamor95@gmail.com>

drm/tegra: rgb: Parameterize configuration based on bus flags and DT proper=
ty

This commit configures Tegra RGB pixel clock and display enable signal
polarities from the bridge input bus flags and adds support for the
"nvidia,contiguous-rgb-pins" device tree property.

> diff --git a/drivers/gpu/drm/tegra/rgb.c b/drivers/gpu/drm/tegra/rgb.c
> index d48d498068ac8..c311f4e2c44bb 100644
> --- a/drivers/gpu/drm/tegra/rgb.c
> +++ b/drivers/gpu/drm/tegra/rgb.c
[ ... ]
> @@ -106,6 +109,7 @@ static void tegra_rgb_encoder_enable(struct drm_encod=
er *encoder,
>  	struct tegra_output *output =3D encoder_to_output(encoder);
>  	struct tegra_rgb *rgb =3D to_rgb(output);
>  	struct drm_connector_state *conn_state;
> +	struct drm_bridge_state *bridge_state;
>  	struct drm_crtc_state *crtc_state;
>  	struct drm_connector *connector;
>  	struct drm_display_mode *mode;
> @@ -117,12 +121,20 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	crtc_state =3D drm_atomic_get_new_crtc_state(state, conn_state->crtc);
>  	mode =3D &crtc_state->adjusted_mode;
> =20
> +	/* Get but flags from the bridge state. */
> +	bridge_state =3D drm_atomic_get_new_bridge_state(state, output->bridge);
> +	if (bridge_state)
> +		bus_flags =3D bridge_state->input_bus_cfg.flags;
> +	else
> +		bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> +			    DRM_BUS_FLAG_DE_HIGH;
> +
>  	tegra_dc_write_regs(rgb->dc, rgb_enable, ARRAY_SIZE(rgb_enable));
> =20
>  	value =3D DE_SELECT_ACTIVE | DE_CONTROL_NORMAL;
>  	tegra_dc_writel(rgb->dc, value, DC_DISP_DATA_ENABLE_OPTIONS);
> =20
> -	/* configure H- and V-sync signal polarities */
> +	/* configure H- and V-sync and pixel clock signal polarities */
>  	value =3D tegra_dc_readl(rgb->dc, DC_COM_PIN_OUTPUT_POLARITY(1));
> =20
>  	if (mode->flags & DRM_MODE_FLAG_NHSYNC)
> @@ -135,11 +147,31 @@ static void tegra_rgb_encoder_enable(struct drm_enc=
oder *encoder,
>  	else
>  		value &=3D ~LVS_OUTPUT_POLARITY_LOW;
> =20
> +	if (bus_flags & DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE)
> +		value |=3D PIN_POS(PIN_LSC0);
> +	else
> +		value &=3D ~PIN_POS(PIN_LSC0);

[Severity: High]
As reported by Mikko Perttunen on v8 [1], does this invert the default
pixel clock polarity when bridge_state is present but neither
DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE nor
DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE is set in
bridge_state->input_bus_cfg.flags?

rgb_enable[] initializes DC_COM_PIN_OUTPUT_POLARITY(1) with
PIN_POS(PIN_LSC0) (0x01000000) set.  Because panel_bridge and bridge
drivers such as lvds-codec allocate atomic bridge state, bridge_state is
non-NULL, while existing Tegra panels (such as auo_b101aw03 in
panel-simple.c) only set DRM_BUS_FLAG_DE_HIGH and omit pixel clock
sampling flags.  Taking the else branch clears PIN_POS(PIN_LSC0) and
flips the pixel clock sampling edge on existing Tegra20 and Tegra30
boards.

Testing for DRM_BUS_FLAG_PIXDATA_SAMPLE_NEGEDGE to clear
PIN_POS(PIN_LSC0) and setting PIN_POS(PIN_LSC0) otherwise would preserve
positive-edge sampling as the default when no pixel clock sampling flag is
specified.

[1] https://lore.kernel.org/r/TYDAsh0fQ52x0yM4_wAp5A@nvidia.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130114155.7292=
0-1-clamor95@gmail.com?part=3D11
