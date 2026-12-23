Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA5E606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAJb6SOg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B765F10E1EF;
	Wed, 23 Dec 2026 02:39:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 417D510E1EF
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:39:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 647A160E6D;
 Wed, 23 Dec 2026 02:39:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D654C1F000D9;
 Wed, 23 Dec 2026 02:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797993580;
 bh=zQbCsIefYcX79nVyEoJpFvibKZpbNfeKfcvkbaBQmXE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KAJb6SOgCCDCPYrANhGTSIrd4WsQNbAXikO/Gl7CqhlAu3wYFMUUS3pFi3WwR3Ovj
 S4CHqkKXIoHSYyXKKuncilm6yyCaYxfqh2xDhVoVjUUllb143ZD5ujaNT1ja4q7JZU
 Carr28+2Uh8fEPVTnZdxMhSew8zohioo+XqaXu8iEKlEn4kxdWiEI9c5GQqxNXFp1k
 LwrQ+FmDWt5sUpSp8rCIqjI3Qt2yraZ0mO03rZz6zWgm2NELDg9ezp4TFkJavTDnjB
 kle4zkvlSEzr8quxq8QSQAvxKYGoI207EFkZtyHVT0yxptj8a3K20nVzuwPpgzaujP
 DqxZt23lW+kQw==
Message-ID: <sashiko-outbox-285281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] gpio: waveshare-dsi: Add support for the Freenove
 panel MCU
To: "Zhentao Lin" <173039613@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_8F2CEF9EBFDB0D3D0CF46DDEF0310ACBE709@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_8F2CEF9EBFDB0D3D0CF46DDEF0310ACBE709@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:39:39 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: device_get_match_data() in waveshare_gpio_probe()
  breaks non-DT I2C
- [Low] gpio: unrestricted regmap_config allows unsupported reads on
  Freenove MCU
--

commit 75aae646c4c4406389562a521f6473a3bfdad2de
Author: Zhentao Lin <173039613@qq.com>

gpio: waveshare-dsi: Add support for the Freenove panel MCU

This commit adds per-compatible match data for the Freenove FNK0118C
panel MCU, serializing register writes with an inter-transfer delay and
skipping identification register reads when unsupported.

> diff --git a/drivers/gpio/gpio-waveshare-dsi.c b/drivers/gpio/gpio-wavesh=
are-dsi.c
> index bf7fbcc95d411..fe082c155df4f 100644
> --- a/drivers/gpio/gpio-waveshare-dsi.c
> +++ b/drivers/gpio/gpio-waveshare-dsi.c

[ ... ]

> @@ -118,13 +167,16 @@ static int waveshare_gpio_probe(struct i2c_client *=
i2c)
>  	struct device *dev =3D &i2c->dev;
>  	struct backlight_device *bl;
>  	struct regmap *regmap;
> -	unsigned int data;
>  	int ret;
> =20
>  	state =3D devm_kzalloc_obj(dev, *state);
>  	if (!state)
>  		return -ENOMEM;
> =20
> +	state->info =3D device_get_match_data(dev);
> +	if (!state->info)
> +		return -ENODEV;

[Severity: Medium]
Does device_get_match_data() break non-DT I2C instantiation?

Because waveshare_gpio_regulator_driver has no id_table, I2C clients
instantiated without a firmware node (for example via sysfs new_device)
still match via i2c_of_match_device() -> i2c_of_match_device_sysfs().

Previously, waveshare,dsi-touch-gpio probed without match data.  Because
device_get_match_data() returns NULL when dev_fwnode(dev) is NULL, this
is a regression that causes probe to fail with -ENODEV for those clients.

Adding a const struct i2c_device_id table and using
i2c_get_match_data(i2c) would keep non-DT instantiation working.

> @@ -133,6 +185,10 @@ static int waveshare_gpio_probe(struct i2c_client *i=
2c)
>  	if (ret)
>  		return ret;
> =20
> +	ret =3D devm_mutex_init(dev, &state->xfer_lock);
> +	if (ret)
> +		return ret;
> +
>  	regmap =3D devm_regmap_init_i2c(i2c, &waveshare_gpio_regmap_config);
>  	if (IS_ERR(regmap))
>  		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to allocate registe=
r map\n");

[Severity: Low]
Can regmap debugfs still issue unsupported repeated-start reads to the
Freenove MCU?

waveshare_gpio_regmap_config sets max_register =3D REG_VERSION without
readable_reg or rd_table, so regmap_readable() returns true for all
registers 0x00..0x99.

With CONFIG_DEBUG_FS enabled, reading the regmap registers file runs
regmap_read_debugfs(), issuing back-to-back repeated-start reads without
holding state->xfer_lock or waiting xfer_delay_us, which can disrupt
concurrent GPIO or backlight writes.

Setting readable_reg (or using a separate regmap_config) to mark
registers unreadable when !state->info->read_id would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_3C94F3588A3=
C2BB563790CEA93BC85631C0A@qq.com?part=3D3
