Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CA8606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVFoBxan
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3454210E2DF;
	Mon,  7 Dec 2026 03:56:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5773910E2DF
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:55:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 40E0F40777;
 Mon,  7 Dec 2026 03:55:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C761F00936;
 Mon,  7 Dec 2026 03:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796615753;
 bh=O+q+SkZ9Gsu6ny+1sT+7Q2s3ZXL29A+brd3HoYmwE/Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SVFoBxanPJCg/5YSrOagkr/cyI8XlG3FPTIsfNkHC+IcGjvn3gprMls5YVJx6iZlY
 ID98yaolbUNQI6vFrCEEOZ73pnPF6SeI2QbC6L24ZiLj6irIOvmkhVvOs1Ed5ufZ0L
 eTE4ljpsa9qf3btg+NBvz7fHUw8Sgnjvz7jHfdGDNPrXkL4l+UBTTc3SaNsLTYTwx/
 S8GnalnC2RNopM8Tv2aMnXGLVbsqXwM314upB+Zu8+CTWNfnmG0MaIcKtx+9tSPzg5
 TBYdrYEN3YweSbw7q31RKA15IiFQv/B58R4NNgNDMz+DCSkaNI6ujCXV9H/Eri3OUa
 rYcWG3fzOgjBg==
Message-ID: <sashiko-outbox-253247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] drm/fl2000: Add USB driver with register and I2C
 access
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fl2000-upstream-v3-1-b5988e9788c7@gmail.com>
References: <20261206-fl2000-upstream-v3-0-b5988e9788c7@gmail.com>
 <20261206-fl2000-upstream-v3-1-b5988e9788c7@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:55:52 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/fl2000: fl2000_ddc_read_block() fails entire EDID read for
  block > 1
- [Medium] drm/fl2000: fl2000_reset() does not invalidate the regmap
  cache
- [Medium] drm/fl2000: fl2000_probe() leaves interface 0 in altsetting 1
  on error
- [Medium] drm/fl2000: fl2000_i2c_xfer() silently truncates 10-bit or
  >0x7f addresses
- [Medium] drm/fl2000: fl2000_probe() misses interface number check for
  dynamic USB IDs
- [Low] drm/fl2000: fl2000_ddc_read_block() signature disagrees with its
  kernel-doc
- [Low] drm/fl2000: misleading REGMAP_ENDIAN_BIG in fl2000_regmap_config
- [Low] drm/fl2000: missing readable_reg with 0xFFFF max_register in
  regmap config
--

commit fda742885347dac60a70ec02ce290e164c55f2eb
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add USB driver with register and I2C access

This commit adds the USB driver for Fresco Logic FL2000 display adapters,
claiming its three interfaces, selecting the bulk altsetting, and setting
up a vendor-control regmap and an I2C adapter.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_drv.c b/drivers/gpu/drm/fl2000=
/fl2000_drv.c
> new file mode 100644
> index 0000000000000..8e41de8f573ac
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_drv.c
> @@ -0,0 +1,163 @@

[ ... ]

> +static int fl2000_probe(struct usb_interface *interface, const struct us=
b_device_id *usb_dev_id)
> +{
> +	int ret;
> +	struct usb_device *usb_dev =3D interface_to_usbdev(interface);
> +	struct fl2000_devs *devs;
> +
> +	if (usb_dev->speed < USB_SPEED_HIGH) {
> +		dev_err(&interface->dev, "USB 1.1 is not supported\n");
> +		return -ENODEV;
> +	}
> +
> +	/* Frames go to the bulk endpoint of altsetting 1, and the chip has alw=
ays been used so */
> +	ret =3D usb_set_interface(usb_dev, FL2000_USBIF_AVCONTROL, 1);
> +	if (ret) {
> +		dev_err(&interface->dev, "Cannot set streaming interface for bulk tran=
sfers\n");
> +		return ret;
> +	}

[Severity: Medium]
Can fl2000_probe() be invoked on a non-zero interface through sysfs
new_id?

fl2000_driver does not set no_dynamic_id, and dynamic USB IDs omit
USB_DEVICE_ID_MATCH_INT_NUMBER.  If another interface is probed, this
switches interface 0 to altsetting 1 even when another driver owns it,
and fl2000_disconnect() later wipes interface 0's intfdata to NULL.

Checking interface->cur_altsetting->desc.bInterfaceNumber against
FL2000_USBIF_AVCONTROL at the start of fl2000_probe(), or setting
no_dynamic_id =3D true, would prevent this.

> +
> +	devs =3D devm_kzalloc(&interface->dev, sizeof(*devs), GFP_KERNEL);
> +	if (!devs)
> +		return -ENOMEM;
> +
> +	devs->regmap =3D fl2000_regmap_init(&interface->dev, usb_dev);
> +	if (IS_ERR(devs->regmap)) {
> +		dev_err(&interface->dev, "Cannot initialize regmap (%pe)\n", devs->reg=
map);
> +		return PTR_ERR(devs->regmap);
> +	}
> +
> +	devs->adapter =3D fl2000_i2c_init(interface, devs->regmap);
> +	if (IS_ERR(devs->adapter)) {
> +		dev_err(&interface->dev, "Cannot initialize I2C adapter (%pe)\n", devs=
->adapter);
> +		return PTR_ERR(devs->adapter);
> +	}
> +
> +	ret =3D fl2000_claim_interfaces(usb_dev, devs);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does fl2000_probe() leave interface 0 in altsetting 1 if any of these
steps fail?

usb_probe_interface() does not restore altsetting 0 on probe failure, so
the unbound interface stays active with its bulk endpoint enabled and
host controller bandwidth allocated.  Switching to altsetting 1 after
setup and interface claiming succeed, or reverting to altsetting 0 on
error, would avoid leaking that state.

[ ... ]

> diff --git a/drivers/gpu/drm/fl2000/fl2000_i2c.c b/drivers/gpu/drm/fl2000=
/fl2000_i2c.c
> new file mode 100644
> index 0000000000000..97c8cf5733d14
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_i2c.c
> @@ -0,0 +1,179 @@

[ ... ]

> +	addr =3D msgs[0].addr;
> +	offset =3D msgs[0].buf[0] & I2C_XFER_ADDR_MASK;
> +	idx =3D msgs[0].buf[0] - offset;

[Severity: Medium]
Should fl2000_i2c_xfer() reject I2C_M_TEN or addresses above 0x7f?

i2c-dev and the I2C core do not filter those out before calling xfer,
and fl2000_i2c_dword() packs addr with FIELD_PREP(FL2000_VGA_I2C_SC_ADDR,
addr) where the mask is GENMASK(6, 0).  Any 10-bit or >0x7f address from
/dev/i2c-N is silently truncated and sent to the wrong 7-bit target.

[ ... ]

> + * The signature matches what drm_edid_read_custom() expects, with the a=
dapter as context.
> + *
> + * Return: 0 on success, a negative error code otherwise
> + */
> +int fl2000_ddc_read_block(struct i2c_adapter *adapter, u8 *buf, unsigned=
 int block, size_t len)

[Severity: Low]
Does fl2000_ddc_read_block()'s signature actually match
drm_edid_read_custom()?

drm_edid_read_custom() expects a callback taking void *context as its
first argument, not struct i2c_adapter *.  Changing the first parameter
(and its declaration in fl2000.h) to void *context, or updating the
kernel-doc, would keep them consistent.

> +{
> +	struct regmap *regmap =3D adapter->algo_data;
> +	unsigned int start =3D block * EDID_LENGTH;
> +	int ret =3D 0;
> +
> +	if (block > 1 || len > EDID_LENGTH)
> +		return -EOPNOTSUPP;

[Severity: High]
Will returning -EOPNOTSUPP for block > 1 discard valid blocks 0 and 1 on
monitors with three or more EDID blocks?

In _drm_do_get_edid(), any non-zero return from read_block becomes
EDID_BLOCK_READ_FAIL and frees the whole EDID, breaking mode detection.
Zero-filling buf and returning 0 for block > 1 (as
ast_astdp_read_edid_block() does) lets the core preserve blocks 0 and 1.

[ ... ]

> diff --git a/drivers/gpu/drm/fl2000/fl2000_registers.c b/drivers/gpu/drm/=
fl2000/fl2000_registers.c
> new file mode 100644
> index 0000000000000..661ab24ea2ac3
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_registers.c
> @@ -0,0 +1,334 @@

[ ... ]

> +static const struct regmap_config fl2000_regmap_config =3D {
> +	.val_bits =3D 32,
> +	.reg_bits =3D 16,
> +	.reg_stride =3D 4,
> +	.max_register =3D 0xFFFF,
> +
> +	.cache_type =3D REGCACHE_MAPLE,
> +
> +	.precious_reg =3D fl2000_reg_precious,
> +	.volatile_reg =3D fl2000_reg_volatile,

[Severity: Low]
With max_register set to 0xFFFF and no readable_reg callback or rd_table,
does reading the regmap debugfs registers file probe undefined offsets?

Only 34 registers are defined up to 0x8088, yet a debugfs dump issues
16,383 USB control reads across 0x0000..0xFFFC and populates
REGCACHE_MAPLE with unmerged single-element allocations (since reg_stride
is 4).

Lowering max_register to FL2000_VGA_CTRL_REG_3 and adding readable_reg
or rd_table would limit debugfs reads and caching to real registers.

> +
> +	.reg_format_endian =3D REGMAP_ENDIAN_BIG,
> +	.val_format_endian =3D REGMAP_ENDIAN_BIG,

[Severity: Low]
Are these REGMAP_ENDIAN_BIG settings dead and inverted?

fl2000_regmap_init() passes a NULL bus, so __regmap_init() ignores both
fields, while fl2000_reg_read() and fl2000_reg_write() actually transfer
32-bit values in little-endian.  Dropping them avoids misleading readers
or causing byte-swap bugs if a regmap_bus is added later.

[ ... ]

> +int fl2000_reset(struct regmap *regmap)
> +{
> +	int ret;
> +
> +	ret =3D regmap_write_bits(regmap, FL2000_RST_CTRL_REG, FL2000_RST_CTRL_=
SW_RESET,
> +				FL2000_RST_CTRL_SW_RESET);
> +	if (ret)
> +		return ret;
> +
> +	msleep(FL2000_HW_RST_MDELAY);
> +
> +	return 0;
> +}

[Severity: Medium]
Should fl2000_reset() call fl2000_regmap_drop_cache(regmap) after the
reset delay?

A software reset clears a subset of cached non-volatile registers behind
regmap's back, leaving REGCACHE_MAPLE stale.  Later regmap_test_bits()
calls return stale pre-reset state, and regmap_write_bits() merges stale
cached bits outside mask back into hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fl2000-ups=
tream-v3-0-b5988e9788c7@gmail.com?part=3D1
