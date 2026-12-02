Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95F7606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAH0VxlF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D867B10E4EE;
	Wed,  2 Dec 2026 23:11:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE9B310E4EE
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:11:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C5BEB60E7F;
 Wed,  2 Dec 2026 23:10:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257D41F000C1;
 Wed,  2 Dec 2026 23:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796253059;
 bh=QX4JEuBPJX7tr72OVE/eKPkOPowppPZZwCsifOGJV0M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EAH0VxlFbM3HJ5hlxhJ3PNvSkNjB0TzwCn1bBIz3+7kEwVoLWB0Qs+0aspL4mvEWr
 CLjx1A8UBBWyR1Wf2Dom4IbjXSMpGsddRSlJ20XOERAvQ/i7R17vzUxRSDRuUlDuft
 mYkimPiazvYiEuDM0qsBbKamTwk3GYOKhtiy5KZx/MRT1qfOHYlwFZHlmBqsdMlRX+
 WByM9BTEj7MnTdLsTiFAUK8YMr+YPkwMpGIgHlt2Bx7VdP/PecSwOtWr59AceMEwCh
 mna3rytk07IVPC4/X5zJ68JIJO8MZJPwAQFAq63mYW28dcjzLuwyiydzyidDGsy4+Q
 i25yV1TIRYwpQ==
Message-ID: <sashiko-outbox-246704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
 <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 23:10:58 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] backlight: aw99703: default-brightness DT property ignored in
  aw99703_probe()
- [Medium] backlight: aw99703: regulator leak and state desync in
  aw99703_set_brightness()
- [Low] backlight: aw99703: unused struct aw99703_data fields and
  TURNCFG macros
--

commit 95c9396e9149f789acacb52aefc88017d878d71c
Author: Andreas Kemnade <andreas@kemnade.info>

video: backlight: Add Awinic AW99703

This commit adds a backlight driver for the Awinic AW99703 supporting
brightness control over I2C.

> diff --git a/drivers/video/backlight/aw99703.c b/drivers/video/backlight/=
aw99703.c
> new file mode 100644
> index 0000000000000..ef310bda74513
> --- /dev/null
> +++ b/drivers/video/backlight/aw99703.c

[ ... ]

> +#define AW99703_REG_LEDLSB			0x06
> +#define AW99703_REG_LEDMSB			0x07
> +#define AW99703_REG_TURNCFG			0x09

[ ... ]

> +/* TURNCFG:0x09 */
> +#define AW99703_TURNCFG_ON_TIM_MASK		GENMASK(7, 4)
> +#define AW99703_TURNCFG_OFF_TIM_MASK		GENMASK(3, 0)
> +
> +#define MAX_BRIGHTNESS		(2047)
> +
> +struct aw99703_data {
> +	struct device *dev;
> +	struct regmap *regmap;
> +	struct regulator *vin;
> +	unsigned int brightness;
> +	bool enable;
> +	u8 pwm_cfg;
> +	u8 full_scale_current;
> +	struct gpio_desc *hwen_gpio;
> +	const char *label;
> +	u8 ovp_level;
> +	u8 ocp_level;
> +	u8 channel_mask;
> +	u8 map_type;
> +	u8 inductor;
> +
> +	struct backlight_device *bl_dev;
> +};

[Severity: Low]
This isn't a bug, but pwm_cfg, bl_dev, and the AW99703_REG_TURNCFG
definitions are unused, and drvdata->brightness is only written in
aw99703_set_brightness() to check whether brt_val is zero on the next
line.

[ ... ]

> +static int aw99703_powerdown(struct aw99703_data *drvdata)
> +{
> +	int ret;
> +
> +	ret =3D gpiod_set_value_cansleep(drvdata->hwen_gpio, 0);
> +	if (ret < 0)
> +		return ret;
> +
> +	ret =3D regulator_disable(drvdata->vin);
> +	if (ret < 0) {
> +		gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
> +		return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +
> +static int aw99703_set_brightness(struct aw99703_data *drvdata, int brt_=
val)
> +{
> +	int ret;
> +
> +	if (!drvdata->enable && brt_val > 0) {
> +		ret =3D aw99703_powerup(drvdata);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D aw99703_backlight_init(drvdata);
> +		if (ret < 0) {
> +			aw99703_powerdown(drvdata);
> +			return ret;
> +		}
> +
> +		drvdata->enable =3D true;
> +	}
> +
> +	if (brt_val > 0) {
> +		ret =3D regmap_write(drvdata->regmap,
> +				   AW99703_REG_LEDLSB,
> +				   brt_val & 0x07);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D regmap_write(drvdata->regmap,
> +				   AW99703_REG_LEDMSB,
> +				   (brt_val >> 3) & 0xff);
> +		if (ret < 0)
> +			return ret;
> +
> +		ret =3D aw99703_set_work_mode(drvdata, AW99703_MODE_WORKMODE_BACKLIGHT=
);
> +		if (ret < 0)
> +			return ret;
> +	} else if (drvdata->enable) {
> +		ret =3D aw99703_set_work_mode(drvdata, AW99703_MODE_WORKMODE_STANDBY);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	drvdata->brightness =3D brt_val;
> +
> +	if (drvdata->brightness =3D=3D 0) {
> +		if (drvdata->enable) {
> +			/*
> +			 * do not report error, the backlight is off with a bit
> +			 * more power consumption, turning it back on together
> +			 * with an error is probably even worse.
> +			 */
> +			ret =3D aw99703_powerdown(drvdata);
> +			if (ret < 0)
> +				return 0;
> +		}
> +		drvdata->enable =3D false;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can error paths in aw99703_set_brightness() and aw99703_powerdown() leak
the vin regulator enable count or leave drvdata->enable out of sync with
the hardware?

When brt_val is 0 and aw99703_set_work_mode() fails over I2C,
aw99703_set_brightness() returns before calling aw99703_powerdown().  If
this happens during the devm cleanup callback aw99703_disable() on driver
unbind, drvdata->vin is never disabled before devm releases it.

Similarly, during power-up, drvdata->enable is set to true before writing
AW99703_REG_LEDLSB, AW99703_REG_LEDMSB, and AW99703_MODE_WORKMODE_BACKLIGHT;
if any of those writes fails, the function returns with drvdata->vin
enabled, hwen_gpio asserted, and drvdata->enable set to true.

In aw99703_powerdown(), pulling hwen_gpio low resets the chip's internal
registers.  If gpiod_set_value_cansleep() fails, regulator_disable() is
skipped; if regulator_disable() fails, hwen_gpio is re-asserted high and
aw99703_set_brightness() returns early before clearing drvdata->enable,
so later brightness updates will skip aw99703_backlight_init() and drive
an unconfigured chip.

[ ... ]

> +static int aw99703_probe(struct i2c_client *client)
> +{

[ ... ]

> +	props.type =3D BACKLIGHT_RAW;
> +	props.scale =3D drvdata->map_type ? BACKLIGHT_SCALE_LINEAR :
> +					  BACKLIGHT_SCALE_NON_LINEAR;
> +	props.max_brightness =3D MAX_BRIGHTNESS;
> +
> +	ret =3D devm_add_action_or_reset(&client->dev, aw99703_disable, drvdata=
);
> +	if (ret)
> +		return ret;
> +
> +	bl_dev =3D devm_backlight_device_register(&client->dev,
> +						drvdata->label,
> +						&client->dev, drvdata,
> +						&aw99703_bl_ops, &props);
> +	if (IS_ERR(bl_dev))
> +		return dev_err_probe(&client->dev, PTR_ERR(bl_dev),
> +				     "Failed to register backlight!\n");
> +
> +	return 0;
> +}

[Severity: Medium]
Should aw99703_get_dt_data() and aw99703_probe() apply the
default-brightness and max-brightness properties from the DT binding and
call backlight_update_status(bl_dev)?

The binding in Documentation/devicetree/bindings/leds/backlight/awinic,aw99=
703.yaml
inherits common.yaml and uses default-brightness =3D <100> in its example,
but the driver never parses default-brightness or max-brightness, leaves
props.brightness at 0, and does not update the backlight status at probe
time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-bl-aw99703=
-upstr-v2-0-cc41570c0404@kemnade.info?part=3D2
