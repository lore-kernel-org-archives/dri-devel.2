Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2695F606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 11:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+VK7jkO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9051B10E45C;
	Sat,  2 Jan 2027 11:40:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21DE410E45C
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 11:40:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4FD6A60F4A;
 Sat,  2 Jan 2027 11:40:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B48921F000C4;
 Sat,  2 Jan 2027 11:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798890003;
 bh=MSl78Ztu7Z6BpfiPYzcHwnjw/hxfRRjQCoKZoHdCs1M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O+VK7jkOdqQkt82grS9uUCyfsGfRJq6fB7CGyeFw3ANQTWn0Gt1hgPe1NzyEZkQ9f
 mWMPX6cqj93r8ceM+aYIgFQtRiDKcbHo5at4C3q1PpTzXtZooPRiNCqOmtLR9RdWpp
 Nm//Ee2Q2zgBvV0w3HbMa/+ObXvIE2SbsHasZM0tu+UC432LBCZw7GrB7bTu7YgLm1
 bq+PyfGK0O4POfO9aCsMLHGiqtpZWE3VU/FRzqoi2oTdhiD27LWOQsjpotgY67R4D7
 TVNWk9EQ4BSzU7BEnhT+gi/vsl1wRZ8T+s7o05pGyJUxLTcWCDcCa9eeaHqyb2hmUF
 vwffkTGsigM3A==
Message-ID: <sashiko-outbox-295356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/panel: novatek-nt36532: Add support for Xiaomi
 Pad 6 panel
To: "Illia Novikov" <illania22@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20270102112221.5509-3-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
 <20270102112221.5509-3-illania22@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 11:40:02 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/panel: novatek-nt36532: non-constant static initializer for
  csot_modes[]
- [High] drm/panel: novatek-nt36532: contradictory reset GPIO polarity
  in pipa_reset()
- [Medium] drm/panel: novatek-nt36532: dangling ctx->connector in
  nt36532_get_refresh()
- [Medium] drm/panel: novatek-nt36532: data race on ctx->connector in
  nt36532_get_refresh()
- [Medium] drm/panel: novatek-nt36532: pipa_enable() resends LPM DCS/PPS
  during video mode
- [Low] drm/panel: novatek-nt36532: MIPI_DCS macros misused for
  vendor-page registers
- [Low] drm/panel: novatek-nt36532: partial OOM in nt36532_get_modes()
  skips display_info
--

commit 1fe91991ae2377067bb458b470e26fcfad658eed
Author: Illia Novikov <illania22@gmail.com>

drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel

This commit adds support for the Xiaomi Pad 6 dual-DSI NT36532 panel with
120 Hz, 90 Hz, and 60 Hz modes, and extends struct panel_info with
per-panel supplies, reset GPIO flags, and power callbacks.

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36532.c b/drivers/gpu/=
drm/panel/panel-novatek-nt36532.c
> index 41d2721e0513f..e7b36ef628ad1 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36532.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36532.c

[ ... ]

> @@ -113,28 +125,71 @@ static int nt36532_unprepare(struct drm_panel *pane=
l)
[ ... ]
> +static unsigned int nt36532_get_refresh(struct nt36532 *ctx)
> +{
> +	if (ctx->connector && ctx->connector->state &&
> +	    ctx->connector->state->crtc && ctx->connector->state->crtc->state)
> +		return drm_mode_vrefresh(&ctx->connector->state->crtc->state->mode);
> +
> +	return 120;
> +}

[Severity: Medium]
Can ctx->connector become a dangling pointer here?

nt36532_get_modes() caches the raw drm_connector pointer in ctx->connector
with no reference and no detach callback to clear it.  On drm/msm,
drm_bridge_connector_init() allocates the connector with drmm_kzalloc(),
tying its lifetime to struct drm_device, while struct nt36532 lives with
the child mipi_dsi_device.

If the DRM component master unbinds and rebinds (via msm_drm_unbind() ->
drm_dev_put()), the old drm_bridge_connector is freed while the panel
remains bound.  If nt36532_enable() runs on the new DRM device before
nt36532_get_modes() refreshes ctx->connector, nt36532_get_refresh()
triggers a use-after-free.

Additionally, on initial bringup before nt36532_get_modes() has run,
ctx->connector is NULL and this silently falls back to 120 Hz even when a
90 Hz mode is enabled, misprogramming the 0xb2/0xb3 scan-sync registers.

>  static int nt36532_get_modes(struct drm_panel *panel,
>  			     struct drm_connector *connector)
>  {
>  	struct nt36532 *ctx =3D to_nt36532(panel);
>  	const struct panel_info *panel_info =3D ctx->panel_info;
> +	unsigned int i;
> +	int count =3D 0;
> +
> +	ctx->connector =3D connector;

[Severity: Medium]
Is there a data race on ctx->connector between nt36532_get_modes() and
nt36532_get_refresh()?

nt36532_get_modes() writes ctx->connector under mode_config.mutex and
connection_mutex, while a non-blocking atomic commit runs
nt36532_enable() asynchronously from commit_work holding only
panel->follower_lock:

CPU0                              CPU1 (commit_work)
drm_helper_probe_single_connector_modes()
  nt36532_get_modes()             panel_bridge_atomic_enable()
    ctx->connector =3D connector;     drm_panel_enable()
                                      nt36532_enable()
                                        nt36532_get_refresh()
                                          if (ctx->connector && ...)
                                            <-- data race

With no shared lock or READ_ONCE()/WRITE_ONCE(), concurrent connector
probing and DRM_MODE_ATOMIC_NONBLOCK commits race on ctx->connector, and
if enable runs ahead of the initial store, nt36532_get_refresh() observes
NULL and programs 120 Hz scan-sync registers instead of 90 Hz.

> +	for (i =3D 0; i < panel_info->num_modes; i++) {
> +		struct drm_display_mode *mode;
> +
> +		mode =3D drm_mode_duplicate(connector->dev,
> +					  &panel_info->modes[i]);
> +		if (!mode)
> +			return count ? count : -ENOMEM;
> +
> +		if (!i)
> +			mode->type |=3D DRM_MODE_TYPE_PREFERRED;
> +		drm_mode_set_name(mode);
> +		drm_mode_probed_add(connector, mode);
> +		count++;
> +	}
> +
> +	if (panel_info->modes[0].width_mm)
> +		connector->display_info.width_mm =3D panel_info->modes[0].width_mm;
> +	if (panel_info->modes[0].height_mm)
> +		connector->display_info.height_mm =3D panel_info->modes[0].height_mm;

[Severity: Low]
If drm_mode_duplicate() fails after adding the first mode, does this early
return skip setting connector->display_info.width_mm and height_mm?

Breaking out of the loop on allocation failure (and returning -ENOMEM only
when !count) would still populate the physical display dimensions whenever
at least one mode is returned.

[ ... ]

> @@ -302,6 +357,10 @@ static const struct drm_display_mode csot_display_mo=
de =3D {
>  	.height_mm =3D 177,
>  };
> =20
> +static const struct drm_display_mode csot_modes[] =3D {
> +	csot_display_mode,
> +};

[Severity: High]
Does this fail to compile under -std=3Dgnu11?

csot_display_mode is a file-scope const struct variable, which is not a
compile-time constant expression in C, so both GCC and Clang reject it as
an initializer for the static array csot_modes[].  Folding the mode
initializer directly into csot_modes[] (matching pipa_modes[]) fixes the
build failure.

[ ... ]

> @@ -400,19 +460,389 @@ static int nt36532_probe(struct mipi_dsi_device *d=
si)
[ ... ]
> +static int pipa_init_sequence(struct nt36532 *ctx)
> +{
[ ... ]
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x23);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_NOP, 0x80);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SOFT_RESET, 0x84);
[ ... ]
> +	mipi_dsi_dcs_set_pixel_format_multi(&dsi_ctx, 0xef);

[Severity: Low]
Should these vendor-page writes use raw hex register addresses instead of
MIPI_DCS_* macros and mipi_dsi_dcs_set_pixel_format_multi()?

On the NT36532, standard MIPI DCS opcodes only apply on user page
0xff=3D0x10; pages 0x23, 0x25, and 0x26 are vendor register banks.  Calling
mipi_dsi_dcs_set_pixel_format_multi() on page 0x23 also logs a misleading
"Failed to set pixel format" error if the transfer fails, and
csot_init_sequence() already uses raw hex addresses for vendor pages.

[ ... ]

> +static int pipa_enable(struct nt36532 *ctx)
> +{
> +	struct mipi_dsi_device *dsi =3D to_primary_dsi(ctx);
> +	struct drm_dsc_picture_parameter_set pps;
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D dsi };
> +	unsigned int refresh =3D nt36532_get_refresh(ctx);
> +
> +	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
> +	mipi_dsi_usleep_range(&dsi_ctx, 10000, 10100);
> +
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xff, 0x10);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xfb, 0x01);
> +	if (refresh =3D=3D 90) {
> +		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x80);
> +		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x00);
> +	} else {
> +		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb3, 0x40);
> +		mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb2, 0x91);
> +	}
> +	if (dsi_ctx.accum_err)
> +		return dsi_ctx.accum_err;
> +
> +	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
> +	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +	mipi_dsi_msleep(&dsi_ctx, 28);
> +
> +	return dsi_ctx.accum_err;
> +}

[Severity: Medium]
Is it safe for pipa_enable() to resend SET_DISPLAY_ON, scan-sync
registers, and a 128-byte LPM DSC PPS packet after video streaming has
already started?

pipa_init_sequence() already sends SET_DISPLAY_ON, the DSC PPS packet, and
hardcoded 120/60 Hz 0xb3/0xb2 values during prepare().  By the time
drm_panel_enable() calls pipa_enable(), encoder->atomic_enable() has
started active HS video mode; on MSM DSI, LPM commands only transmit
during BLLP at half the escape clock rate, where a 128-byte PPS packet
risks command DMA timeouts (causing drm_panel_enable() to skip
backlight_enable() and leave the display dark) or video glitches.

Additionally, if nt36532_prepare() fails and powers the panel down,
drm_panel_enable() does not check panel->prepared and still calls
pipa_enable(), sending DSI commands to an unpowered panel.  Programming
the refresh-dependent 0xb3/0xb2 registers in pipa_init_sequence() during
prepare() avoids both problems.

> +static void pipa_reset(struct nt36532 *ctx)
> +{
> +	msleep(120);
> +
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
> +	usleep_range(12000, 13000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	usleep_range(12000, 13000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
> +	usleep_range(12000, 13000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	usleep_range(12000, 13000);
> +	msleep(120);
> +}

[Severity: High]
Does pipa_reset() contradict the reset GPIO polarity used by the rest of
the driver?

Documentation/devicetree/bindings/display/panel/novatek,nt36532.yaml
defines reset-gpios as GPIO_ACTIVE_LOW, where logical 1 asserts reset and
logical 0 deasserts it.  Both nt36532_unprepare() and the error path in
nt36532_prepare() write logical 1 to assert reset before disabling the
supplies, while nt36532_reset() ends with logical 0.

Because pipa_reset() ends with logical 1 (and pipa_panel_info sets
reset_gpio_flags =3D GPIOD_OUT_HIGH), one path is always inverted: under
GPIO_ACTIVE_LOW the panel stays held in reset during pipa_init_sequence(),
while under GPIO_ACTIVE_HIGH the power-off paths deassert reset right
before cutting power.  Pulsing 1 -> 0 -> 1 -> 0 with GPIO_ACTIVE_LOW keeps
prepare and unprepare consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102112221.5509=
-1-illania22@gmail.com?part=3D2
