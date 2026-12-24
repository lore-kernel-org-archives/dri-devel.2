Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7361A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 11:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdfEBlw6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D93B910E236;
	Thu, 24 Dec 2026 11:02:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CD4A10E236
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 11:02:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 627926061E;
 Thu, 24 Dec 2026 11:02:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0171F000D9;
 Thu, 24 Dec 2026 11:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798110157;
 bh=sqFyxJbBpvZru1ACxZaGki0KqOVZ9OAgfww3bMtLGCU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DdfEBlw6hvGwTr+vOAIJ7ydDnP55w8uNKQGNt1mQsR1uUa2zN7meaTj985TbZzogj
 94GXSmgwnCdcfQrLDC3GN9GCg9uXj3iybHN648R9F81nXZmzOS9+PmimYGGfEVuA6N
 U4eD/7tZFtyXZ1oU47dKvRz/MBw/IG+JCiJC7EBoBi2vK3UQDHQTW8C1ZypprhQm/V
 QpjkSBkfepDEEcmDE50nnX7BQMhZYYH+0iml1R2xyLmOUeioHi+9Qu4ikeAOEriqU6
 p2WKe6E2JjRwD6JNakSypf9sTCFC5l4xPmp15QU9q5Nawqf8imYsQTwvPc9OZgQxLy
 9UUpT4tBd1XYQ==
Message-ID: <sashiko-outbox-287215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] drm/panel: ili7807s: Add WLED supply
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-wled-supply-series-v3-2-4ba7851bb5b0@oss.qualcomm.com>
References: <20261224-wled-supply-series-v3-0-4ba7851bb5b0@oss.qualcomm.com>
 <20261224-wled-supply-series-v3-2-4ba7851bb5b0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 11:02:36 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/panel: ili7807s: missing panel state guard in
  ili7807s_bl_update_status()
- [Medium] drm/panel: ili7807s: wled regulator leaked on DSI error in
  update_status()
- [Medium] drm/panel: ili7807s: wled regulator left enabled on unbind or
  probe failure
- [Medium] drm/panel: ili7807s: wled enabled before clearing
  init-sequence brightness
- [Low] drm/panel: ili7807s: bl_power desync on DSI error during wled
  disable
--

commit ee10a783a4f897318a474cee985cc0a4463685e6
Author: Arpit Saini <arpit.saini@oss.qualcomm.com>

drm/panel: ili7807s: Add WLED supply

This commit adds an optional wled regulator supply for the panel's internal
DCS backlight, enabling it before a non-zero brightness write and disabling
it after a zero brightness write. It also initializes the backlight powered
off.

> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/=
drm/panel/panel-ilitek-ili7807s.c
> index 12b491b0bca4c..7882290616dab 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c

[ ... ]

> @@ -156,16 +158,34 @@ static const struct drm_panel_funcs ili7807s_panel_=
funcs =3D {
> =20
>  static int ili7807s_bl_update_status(struct backlight_device *bl)
>  {
> -	struct mipi_dsi_device *dsi =3D bl_get_data(bl);
> +	struct ili7807s *ctx =3D bl_get_data(bl);
> +	struct mipi_dsi_device *dsi =3D ctx->dsi;
>  	u16 brightness =3D backlight_get_brightness(bl);
>  	int ret;
> =20
> +	if (brightness && ctx->wled && !ctx->wled_enabled) {
> +		ret =3D regulator_enable(ctx->wled);
> +		if (ret)
> +			return ret;
> +
> +		ctx->wled_enabled =3D true;
> +	}

[Severity: Medium]
Does enabling ctx->wled here power the backlight while the controller is
still driving the brightness left by dlc0697_init_sequence()?

During drm_panel_prepare(), ili7807s_on() runs dlc0697_init_sequence():

drivers/gpu/drm/panel/panel-ilitek-ili7807s.c:dlc0697_init_sequence() {
	...
	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x24=
);
	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 0x01);
	mipi_dsi_dcs_set_display_brightness_multi(dsi_ctx, 0x1fff);
	...
}

Because mipi_dsi_dcs_set_display_brightness_multi() encodes little-endian
(0xff, 0x1f), the controller is already driving a saturated brightness befo=
re
drm_panel_enable() calls backlight_enable(). Enabling ctx->wled before
overwriting that brightness causes a bright flash when a dim level is set.

> =20
>  	dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
> =20
>  	ret =3D mipi_dsi_dcs_set_display_brightness_large(dsi, brightness);
> =20
>  	dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;

[Severity: Medium]
If mipi_dsi_dcs_set_display_brightness_large() fails after
regulator_enable(ctx->wled) succeeded, is ctx->wled left enabled?

When called from bl_power_store(), returning an error reverts bd->props.pow=
er
to BACKLIGHT_POWER_OFF, so later power-off writes are ignored while ctx->wl=
ed
stays enabled and hits WARN_ON(regulator->enable_count) on unbind.

Disabling ctx->wled and clearing ctx->wled_enabled on DSI failure when it w=
as
just enabled would keep the regulator state balanced.

> =20
> +	if (!brightness && ctx->wled_enabled) {
> +		int err =3D regulator_disable(ctx->wled);
> +
> +		if (err)
> +			return err;
> +
> +		ctx->wled_enabled =3D false;
> +	}
> +
>  	return ret;
>  }

[Severity: Low]
When brightness is zero and the DSI write fails, does disabling ctx->wled
while still returning ret leave bl_power out of sync with the hardware?

bl_power_store() reverts bd->props.power to BACKLIGHT_POWER_ON on a non-zero
return even though ctx->wled is now off, causing later BACKLIGHT_POWER_ON
writes to be skipped as no-ops. Also, if both the DSI write and
regulator_disable() fail, returning err drops ret.

> @@ -173,16 +193,17 @@ static const struct backlight_ops ili7807s_bl_ops =
=3D {
>  	.update_status =3D ili7807s_bl_update_status,
>  };
> =20
> -static struct backlight_device *ili7807s_create_backlight(struct mipi_ds=
i_device *dsi)
> +static struct backlight_device *ili7807s_create_backlight(struct ili7807=
s *ctx)
>  {
> -	struct device *dev =3D &dsi->dev;
> +	struct device *dev =3D &ctx->dsi->dev;
>  	const struct backlight_properties props =3D {
>  		.type           =3D BACKLIGHT_RAW,
>  		.brightness     =3D 0x3fff,
>  		.max_brightness =3D 0x3fff,
> +		.power          =3D BACKLIGHT_POWER_OFF,
>  	};

[Severity: Medium]
Is setting .power to BACKLIGHT_POWER_OFF enough to prevent powering ctx->wl=
ed
or issuing DSI transfers before the panel is enabled?

Without BL_CORE_FBBLANK in props.state, writing 0 to sysfs bl_power before
drm_panel_enable() clears backlight_is_blank(). Because
ili7807s_bl_update_status() does not check ctx->panel.enabled or
ctx->panel.prepared, it enables ctx->wled while the panel is off and in res=
et.

Sysfs brightness writes while off also still send high-speed DSI writes to =
an
unprepared panel, and drm_panel_enable() still enables the backlight if
ili7807s_prepare() failed. Checking panel prepared/enabled state in
ili7807s_bl_update_status() (and setting BL_CORE_FBBLANK) would prevent thi=
s.

[ ... ]

> @@ -252,7 +273,15 @@ static int ili7807s_probe(struct mipi_dsi_device *ds=
i)
>  		return ret;
> =20
>  	if (!ctx->panel.backlight) {
> -		ctx->panel.backlight =3D ili7807s_create_backlight(dsi);
> +		ctx->wled =3D devm_regulator_get_optional(dev, "wled");
> +		if (IS_ERR(ctx->wled)) {
> +			if (PTR_ERR(ctx->wled) !=3D -ENODEV)
> +				return dev_err_probe(dev, PTR_ERR(ctx->wled),
> +						     "failed to get wled supply\n");
> +			ctx->wled =3D NULL;
> +		}
> +
> +		ctx->panel.backlight =3D ili7807s_create_backlight(ctx);

[Severity: Medium]
What disables ctx->wled if the driver is unbound or probe fails while the
backlight is on?

Neither drm_panel_remove() nor backlight_device_unregister() invokes
update_status(), so devm teardown calls regulator_put(ctx->wled) with
enable_count still non-zero, hitting WARN_ON(regulator->enable_count) in
_regulator_put() and leaving the WLED rail enabled.

Registering a devm_add_action_or_reset() callback right after
devm_regulator_get_optional() to disable ctx->wled when ctx->wled_enabled is
true ensures teardown unregisters the backlight first and disables ctx->wled
before regulator_put().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-wled-suppl=
y-series-v3-0-4ba7851bb5b0@oss.qualcomm.com?part=3D2
