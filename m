Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70893606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 07:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UErcbmUA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD9A610E158;
	Wed, 30 Dec 2026 07:01:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5D1D10E214
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 07:01:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 04A7061369;
 Wed, 30 Dec 2026 07:01:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0BC1F000DA;
 Wed, 30 Dec 2026 07:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798614062;
 bh=lHfiZ+3wgMFddOhcQ4DMMwof6hc9zIvbWonaff+gyx4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UErcbmUAt3EwWrtKsJI9w3XRAzEah50g+/jUX6W5S3ZLmcFiP4xAQMg+dkOmDC4Uz
 cE4HBOSP0Jh7arJ0SjCSiJxNMUU0G/gXr3maEL+uIKptFTlY5/o6K3QiEWaEsJ3IkL
 ASMPwHiwcSeIcMl2kRTi0r7O51ptbj1chYX759CBYk7L5ig/92ZdLxdu4kkMLbxBLw
 2iquAJ0D4O7mHieavmwDWzLj4EzQ7I+CPMOh9gs/DUYciO57FhEGeTYGeuAmD075U9
 XuxpxprfAtuT3vXNz0SoI/0C/or+JRCyKDgmbZkBDDI0M1kOlfWE3cGyrtuwgSdN22
 7L4MgcE0quD8w==
Message-ID: <sashiko-outbox-292403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/panel: Add driver for Novatek NT37802
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-jshekhar-nt37802-v3-2-4dd8e67520a8@oss.qualcomm.com>
References: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
 <20261230-jshekhar-nt37802-v3-2-4dd8e67520a8@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 07:01:02 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/panel: nt37802: DSC bpc mismatch between init cmd 0x91
  and init_dsc()
- [Medium] drm/panel: nt37802: NULL ctx->supplies deref when
  CONFIG_REGULATOR=3Dn
- [Medium] drm/panel: nt37802: asymmetric display-on/off in prepare()
  and disable()
- [Medium] drm/panel: nt37802: state desync on DSI errors in disable()
  and unprepare()
- [Medium] drm/panel: nt37802: unsynchronized mode_flags and DSI xfer in
  backlight ops
- [Medium] drm/panel: nt37802: request reset GPIO with GPIOD_OUT_HIGH in
  probe
- [Medium] drm/panel: nt37802: clear MIPI_DSI_MODE_LPM after
  novatek_nt37802_prepare()
- [Low] drm/panel: nt37802: use mipi_dsi_dcs_write_seq_multi() for init
  commands
--

commit c48a5052c257ed9e61fe468dbf23f3c7de4b80d7
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/panel: Add driver for Novatek NT37802

This commit adds a DRM panel driver for the Novatek NT37802 1440x3200@120Hz
AMOLED DSI command-mode panel with DSC 1.2 compression, reset GPIO handling,
and DCS brightness control.

> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 40d186d41eae7..c140cbf3fc5b2 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -826,6 +826,21 @@ config DRM_PANEL_NOVATEK_NT37801
>  	  NT37810) AMOLED DSI Video Mode LCD panel module with 1440x3200
>  	  resolution.
> =20
> +config DRM_PANEL_NOVATEK_NT37802
> +	tristate "Novatek NT37802 AMOLED DSI command-mode panel"
> +	depends on OF
> +	depends on DRM_MIPI_DSI
> +	depends on GPIOLIB
> +	depends on BACKLIGHT_CLASS_DEVICE

[Severity: Medium]
Can this trigger a NULL pointer dereference when CONFIG_REGULATOR is
disabled?

Without depends on REGULATOR here, devm_regulator_bulk_get_const() in
novatek_nt37802_probe() compiles to a stub that returns 0 without setting
ctx->supplies, leaving it NULL.  novatek_nt37802_set_supply_voltages()
then immediately indexes ctx->supplies[NT37802_SUPPLY_VDDIO].consumer, and
novatek_nt37802_enable_supplies() and novatek_nt37802_disable_supplies()
do the same.  Adding depends on REGULATOR (or embedding the
regulator_bulk_data array inline) avoids this.

> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37802.c b/drivers/gpu/=
drm/panel/panel-novatek-nt37802.c
> new file mode 100644
> index 0000000000000..632520f04ffad
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt37802.c
> @@ -0,0 +1,544 @@

[ ... ]

> +struct nt37802_cmd {
> +	u8 len;
> +	u8 data[32];
> +};
> +
> +#define NT37802_CMD(...) \
> +	{ .len =3D sizeof((u8[]){ __VA_ARGS__ }), .data =3D { __VA_ARGS__ } }

[Severity: Low]
Can nt37802_init_cmds[] and novatek_nt37802_write_init() use
mipi_dsi_dcs_write_seq_multi() instead of a custom fixed-width command
table?

Padding every entry of struct nt37802_cmd to 33 bytes uses over 4 KB of
.rodata for mostly short commands, and novatek_nt37802_write_init() sets
up a separate mipi_dsi_multi_context instead of sharing the caller's
dsi_ctx in novatek_nt37802_prepare().  Standard helpers such as
mipi_dsi_dcs_set_column_address_multi(),
mipi_dsi_dcs_set_page_address_multi(), and
mipi_dsi_dcs_set_tear_on_multi() can also replace the raw 0x2a, 0x2b, and
0x35 commands, matching panel-novatek-nt37801.c.

[ ... ]

> +	NT37802_CMD(0x90, 0x03, 0x43),
> +	NT37802_CMD(0x91, 0xab, 0xa8, 0x00, 0x14, 0xc2, 0x00, 0x02,
> +		    0x68, 0x02, 0x2e, 0x00, 0x0a, 0x05, 0x0e, 0x03, 0xd1, 0x10, 0xf0),

[Severity: Medium]
Does command 0x91 mismatch dsc->bits_per_component =3D 8 in
novatek_nt37802_init_dsc()?

In sibling Novatek DSC drivers, the first byte of 0x91 encodes
(bits_per_component << 4) | line_buf_depth: 8-bpc panels such as
panel-novatek-nt37801.c write 0x89, 0x28, while 10-bpc DSC 1.2
panel-novatek-nt36536.c writes 0xab, 0xa8 with bits_per_component =3D 10.
Here 0x91 programs 10 bpc and line_buf_depth 11, while the DSI host
derives line_buf_depth 9 and 8-bpc RC/QP tables from
dsc->bits_per_component =3D 8 when packing the PPS packet, which can cause
DSC decode corruption or garbled output.

[ ... ]

> +static int novatek_nt37802_prepare(struct drm_panel *panel)
> +{
> +	struct novatek_nt37802 *ctx =3D to_novatek_nt37802(panel);
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> +	struct drm_dsc_picture_parameter_set pps;
> +	int ret;
> +
> +	if (ctx->prepared)
> +		return 0;
> +
> +	ret =3D novatek_nt37802_enable_supplies(ctx);
> +	if (ret)
> +		return ret;
> +
> +	novatek_nt37802_reset(ctx);
> +	ctx->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;

[Severity: Medium]
Should MIPI_DSI_MODE_LPM be cleared before novatek_nt37802_prepare()
returns?

Neither novatek_nt37802_prepare() nor novatek_nt37802_bl_update_status()
clears MIPI_DSI_MODE_LPM, so mipi_dsi_device_transfer() keeps tagging
runtime DCS brightness updates with MIPI_DSI_MSG_USE_LPM while the panel
is active.  Other Novatek command-mode panel drivers (such as
panel-novatek-nt37801.c) send DCS brightness updates in HS mode; sending
them in LP mode can fail or stall backlight updates.

[ ... ]

> +	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 120);
> +	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 120);

[ ... ]

> +static int novatek_nt37802_enable(struct drm_panel *panel)
> +{
> +	struct novatek_nt37802 *ctx =3D to_novatek_nt37802(panel);
> +
> +	if (!ctx->prepared)
> +		return -EPERM;
> +
> +	if (ctx->enabled)
> +		return 0;
> +
> +	ctx->enabled =3D true;
> +	return 0;
> +}
> +
> +static int novatek_nt37802_disable(struct drm_panel *panel)
> +{
> +	struct novatek_nt37802 *ctx =3D to_novatek_nt37802(panel);
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> +
> +	if (!ctx->enabled)
> +		return 0;
> +
> +	/* The off sequence sends display-off in HS mode, then waits 10 ms. */
> +	ctx->dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 10);
> +
> +	ctx->enabled =3D false;
> +	return dsi_ctx.accum_err;
> +}

[Severity: Medium]
What happens if drm_panel_disable() is followed by drm_panel_enable()
without an intervening unprepare()/prepare() cycle?

novatek_nt37802_prepare() sends MIPI_DCS_SET_DISPLAY_ON, while
novatek_nt37802_disable() sends MIPI_DCS_SET_DISPLAY_OFF and
novatek_nt37802_enable() sends no DSI commands at all, leaving the panel
blank on re-enable.  Conversely, calling unprepare() directly after
prepare() enters sleep mode without sending SET_DISPLAY_OFF.  Either pair
SET_DISPLAY_ON with SET_DISPLAY_OFF in enable()/disable(), or omit
enable()/disable() and send both SET_DISPLAY_OFF and ENTER_SLEEP_MODE in
unprepare().

> +
> +static int novatek_nt37802_unprepare(struct drm_panel *panel)
> +{
> +	struct novatek_nt37802 *ctx =3D to_novatek_nt37802(panel);
> +	struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
> +
> +	if (!ctx->prepared)
> +		return 0;
> +
> +	ctx->dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
> +	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 120);
> +
> +	/* Assert the active-low reset after the downstream sleep delay. */
> +	novatek_nt37802_set_reset(ctx, 1);
> +	ctx->prepared =3D false;
> +	novatek_nt37802_disable_supplies(ctx);
> +
> +	return dsi_ctx.accum_err;
> +}

[Severity: Medium]
Can returning dsi_ctx.accum_err after tearing down the panel permanently
wedge the display?

If mipi_dsi_dcs_enter_sleep_mode_multi() fails, novatek_nt37802_unprepare()
still asserts reset, disables all supplies, and clears ctx->prepared, but
returning a negative error causes drm_panel_unprepare() to leave
panel->prepared true.  The next drm_panel_prepare() then returns early
without re-enabling the panel, and novatek_nt37802_enable() fails with
-EPERM.

novatek_nt37802_disable() has the same mismatch when it clears
ctx->enabled and returns a negative error after drm_panel_disable() has
already disabled the backlight, leaving panel->enabled true so later
drm_panel_enable() calls are skipped.  Since drm_panel already tracks
prepared and enabled state, ctx->prepared and ctx->enabled can be removed
and unprepare()/disable() can return 0 after teardown.

[ ... ]

> +static int novatek_nt37802_bl_update_status(struct backlight_device *bl)
> +{
> +	struct mipi_dsi_device *dsi =3D bl_get_data(bl);
> +
> +	return mipi_dsi_dcs_set_display_brightness_large(dsi,
> +							backlight_get_brightness(bl));
> +}

[Severity: Medium]
Can sysfs brightness writes race with panel lifecycle callbacks and send
DSI transfers while the panel is unprepared or initializing?

backlight_device_set_brightness() holds bd->ops_lock rather than
panel->follower_lock, while prepare(), disable(), and unprepare() modify
ctx->dsi->mode_flags and run multi-command sequences under
panel->follower_lock:

CPU0 (modeset)                    CPU1 (sysfs backlight)
novatek_nt37802_prepare()         backlight_device_set_brightness()
  dsi->mode_flags |=3D LPM            novatek_nt37802_bl_update_status()
  novatek_nt37802_write_init()        ...
    send 0x6f, 0x20                     mipi_dsi_device_transfer()
                                          read dsi->mode_flags  <-- data ra=
ce
                                          send 0x51  <-- splits 0x6f prefix
    send 0xc1, 0x3f, 0xfd, 0xff

Because prepare_prev_first is true, the DSI host is already powered during
prepare() and unprepare(), so a concurrent brightness write can race on
dsi->mode_flags and inject a 0x51 command between a 0x6f offset prefix and
its target register write.

In addition, novatek_nt37802_bl_update_status() does not check whether the
panel is prepared/enabled before transferring, so sysfs writes while the
panel is unprepared (or between devm_backlight_device_register() and
mipi_dsi_attach(), or after mipi_dsi_detach()) can fail with -EINVAL or
access an unpowered DSI host.

[ ... ]

> +	ctx->reset_gpio =3D devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);

[Severity: Medium]
Should the reset GPIO be requested with GPIOD_OUT_HIGH instead of
GPIOD_OUT_LOW?

The reset line is active-low (asserted with logical 1 in
novatek_nt37802_unprepare() and on prepare() errors), so GPIOD_OUT_LOW
deasserts reset (physically HIGH) while all four supplies are still off
and throughout the initial supply ramp, risking back-powering the IO ring
through ESD diodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-n=
t37802-v3-0-4dd8e67520a8@oss.qualcomm.com?part=3D2
