Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42628606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3VcR54A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B22BB10E7B8;
	Wed, 16 Dec 2026 08:54:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD2DF10E7B8
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:53:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9572F45233;
 Wed, 16 Dec 2026 08:53:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39E981F00936;
 Wed, 16 Dec 2026 08:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411236;
 bh=So/vgctFbP/0FvavtjoPS68gw4EGIp+ubR1UfZUJ2mQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=k3VcR54AJ/rUNwD7U0ZNYIkW3UR3eVqZs7Nazr8YzzvNnrII1Co5We66Zq+oXsNUR
 28OTnKEphfwyzLwpT9KNP9q4unF7rAVbO8hEYBUUGJRy16pdY1ShYZkgPOIr9/vBXl
 y7Axbh2vj04rKGA5NgXixzzNGRqo1fh1GVDNKlxksjEG6K4ZJDTr6Imj5yUQ8ZzDXC
 SOKWyMyYfIpBnAqeCC407yqqgm59HILi26AlJU43le4Q1LXrK6fC7BDcZJ+3Dmim8p
 5mmsBqenCPHfD5ql3aW8ma2GgD2jmCI2KDZY541iHcs6F5LFXgYmSV8uUpVrdsRtor
 TugFMJSrUNjzQ==
Message-ID: <sashiko-outbox-272574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/6] backlight: add VIEWE 7KF82 I2C backlight driver
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com,
 lee@kernel.org
In-Reply-To: <tencent_DD1F84AD4F79BF76A81DE34D1FDE5657DF08@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_DD1F84AD4F79BF76A81DE34D1FDE5657DF08@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:53:51 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] backlight: viewe_bl_i2c does not disable backlight on driver
  unbind
- [Low] backlight: viewe_bl_probe() registers device before initial I2C
  write
- [Low] backlight: viewe_bl_probe() omits i2c_check_functionality()
  check
--

commit dfd2939fd56a39bce154cdaa40037889a1e07002
Author: Hefei <3066883572@qq.com>

backlight: add VIEWE 7KF82 I2C backlight driver

This commit adds an I2C backlight driver for the VIEWE 7KF82 DSI module,
writing brightness values 0..255 to register 0x86 of the panel MCU at
address 0x45.

> diff --git a/drivers/video/backlight/viewe_bl_i2c.c b/drivers/video/backl=
ight/viewe_bl_i2c.c
> new file mode 100644
> index 0000000000000..bef7ab3e0415d
> --- /dev/null
> +++ b/drivers/video/backlight/viewe_bl_i2c.c
> @@ -0,0 +1,83 @@

[ ... ]

> +static int viewe_bl_probe(struct i2c_client *client)
> +{
> +	struct backlight_properties props =3D {
> +		.type =3D BACKLIGHT_RAW,
> +		.max_brightness =3D VIEWE_BL_MAX,
> +	};
> +	struct backlight_device *bd;
> +	u32 brightness =3D VIEWE_BL_DEFAULT;
> +	int error;

[Severity: Low]
Should viewe_bl_probe() check i2c_check_functionality(client->adapter,
I2C_FUNC_SMBUS_WRITE_BYTE_DATA) and return -EOPNOTSUPP before registering
the backlight?

__i2c_smbus_xfer() does not check adapter->algo->functionality(), so on an
adapter without SMBus write-byte-data support this registers the backlight
device and sends an unsupported transfer (such as a block-data write on
i2c-amd-asf-plat) instead of failing early.

[ ... ]

> +	bd =3D devm_backlight_device_register(&client->dev,
> +					    dev_name(&client->dev),
> +					    &client->dev, client,
> +					    &viewe_bl_ops, &props);
> +	if (IS_ERR(bd))
> +		return PTR_ERR(bd);
> +
> +	error =3D backlight_update_status(bd);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}

[Severity: Low]
Can registering the backlight device before the initial I2C write leave a
consumer holding a dead backlight_device?

devm_backlight_device_register() publishes bd on backlight_class and sysfs
before backlight_update_status() tests the MCU.  If a consumer looks up bd
while the I2C write is in flight and that write fails, devm unregisters bd
and clears bd->ops to NULL, so later updates fail with -ENOENT.

Writing the initial brightness via i2c_smbus_write_byte_data() before
devm_backlight_device_register() would avoid both this window and sysfs
churn on probe failure.

[ ... ]

> +static struct i2c_driver viewe_bl_driver =3D {
> +	.driver =3D {
> +		.name =3D "viewe_bl_i2c",
> +		.of_match_table =3D viewe_bl_of_match,
> +	},
> +	.probe =3D viewe_bl_probe,
> +	.id_table =3D viewe_bl_id,
> +};

[Severity: Medium]
Does unbinding or unloading viewe_bl_i2c leave the panel backlight stuck on?

viewe_bl_probe() turns the backlight on via backlight_update_status(), but
viewe_bl_driver has no .remove callback or devm cleanup action.  On unbind,
backlight_device_unregister() clears bd->ops without disabling the hardware,
leaving the panel illuminated at its last brightness level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D6
