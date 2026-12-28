Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62D3606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc2h3o+0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F1B310E38A;
	Mon, 28 Dec 2026 17:02:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C6BA10E38A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:02:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 954B760EF2;
 Mon, 28 Dec 2026 17:02:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 378E41F000DA;
 Mon, 28 Dec 2026 17:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798477351;
 bh=IAlo0WKDocp3nbAF9oTXyTr6D92CUEBwjUsOtK2k8g0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nc2h3o+0vt2bV3rCvPddJFgZun96pHx3V4RdYxWZ0f2H+68kwblQgkfQSgPEP7X9e
 SgNtYQwmnfXAwJS6t0EnrMWBED7Ot9TRStBvW/eRcF2Zr0gLyiVIWZzZdv0UwkCzwn
 OEavUB0M/6Lvg6VUklVr8uT+xd+5l3LGYLSDYZyDCw18U9DTIDyvKdmC81DayYoLYP
 IMhva+bhKxs6nuRLI+odFnYEwjjhQZJmFlhYoH9DxXS/qQ3XzJpKv5rIOohyziV+j+
 3NMbO+dqVq9WWdneByx5Kt/M1IPxbjc/mwqgmCLqJUTyelLMrJ9XiBAscRlpnm5j2F
 uOd10bV7hlEQg==
Message-ID: <sashiko-outbox-290644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] drm/fl2000: Add USB driver with register and I2C
 access
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-fl2000-upstream-v4-1-57ea7be1f93f@gmail.com>
References: <20261228-fl2000-upstream-v4-0-57ea7be1f93f@gmail.com>
 <20261228-fl2000-upstream-v4-1-57ea7be1f93f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:02:30 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/fl2000: zero-filled EDID blocks > 1 in
  fl2000_ddc_read_block() stay valid
- [Low] drm/fl2000: missing I2C_M_TEN check on msgs[1] in
  fl2000_i2c_xfer()
- [Low] drm/fl2000: zero-margin timeout and missing DONE check in
  fl2000_i2c_dword()
- [Low] drm/fl2000: fl2000_reg_valid() exposes undefined offsets to
  regmap
--

commit 8be9a4ff5cdbb5965f38c56077f9aa1276804289
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add USB driver with register and I2C access

This commit adds the USB driver, regmap-based register access, and I2C
adapter support for Fresco Logic FL2000 USB display adapters.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_i2c.c b/drivers/gpu/drm/fl2000=
/fl2000_i2c.c
> new file mode 100644
> index 0000000000000..f50efcb738f11
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_i2c.c

[ ... ]

> +static int fl2000_i2c_xfer(struct i2c_adapter *adapter, struct i2c_msg *=
msgs, int num)
> +{

[ ... ]

> +	if (num =3D=3D 2)
> +		read =3D true;
> +	else if (msgs[0].len =3D=3D 2 && !(msgs[0].flags & I2C_M_RD))
> +		read =3D false;
> +	else
> +		return -EOPNOTSUPP;
> +
> +	/* The engine has a 7-bit address field: nothing else may be truncated =
into it */
> +	if ((msgs[0].flags & I2C_M_TEN) || msgs[0].addr > 0x7f)
> +		return -EINVAL;

[Severity: Low]
Should this also reject I2C_M_TEN on msgs[1] when num =3D=3D 2?

i2c_check_for_quirks() enforces msgs[0].addr =3D=3D msgs[1].addr for combin=
ed
transfers, but does not check msgs[1].flags for I2C_M_TEN.  A userspace
I2C_RDWR transfer with I2C_M_TEN set only on msgs[1] will therefore run as
a 7-bit read instead of returning -EINVAL.

[ ... ]

> +int fl2000_ddc_read_block(struct i2c_adapter *adapter, u8 *buf, unsigned=
 int block, size_t len)
> +{
> +	struct regmap *regmap =3D adapter->algo_data;
> +	unsigned int start =3D block * EDID_LENGTH;
> +	int ret =3D 0;
> +
> +	if (len > EDID_LENGTH)
> +		return -EOPNOTSUPP;
> +
> +	if (block > 1) {
> +		memset(buf, 0, len);
> +		return 0;
> +	}

[Severity: Medium]
Will DRM core actually drop these all-zero extension blocks?

For non-base blocks, edid_block_check() only calls edid_block_is_zero()
when the checksum does not match, and an all-zero block has a valid
checksum of 0:

drivers/gpu/drm/drm_edid.c:edid_block_check() {
	...
	if (edid_block_compute_checksum(block) !=3D edid_block_get_checksum(block)=
) {
		if (edid_block_is_zero(block))
			return EDID_BLOCK_ZERO;
		else
			return EDID_BLOCK_CHECKSUM;
	}

	if (is_base_block) {
		if (block->version !=3D 1)
			return EDID_BLOCK_VERSION;
	}

	return EDID_BLOCK_OK;
}

As a result, _drm_do_get_edid() treats the fabricated zero blocks as valid
and skips edid_filter_invalid_blocks(), leaving invalid tag-0x00 extension
blocks in the EDID on any monitor with more than two EDID blocks.

Filling unreadable blocks with a non-CEA_EXT byte that fails the checksum
(such as memset(buf, 0xff, len)) lets edid_filter_invalid_blocks() strip
them and update edid->extensions and the base checksum.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_registers.c b/drivers/gpu/drm/=
fl2000/fl2000_registers.c
> new file mode 100644
> index 0000000000000..2edb2f7a5a484
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_registers.c

[ ... ]

> +/* The USB control block and the VGA control block are all the driver to=
uches */
> +static bool fl2000_reg_valid(struct device *dev, unsigned int reg)
> +{
> +	return reg =3D=3D FL2000_USB_LPM_REG || reg =3D=3D FL2000_USB_CTRL_REG =
||
> +	       (reg >=3D FL2000_VGA_STATUS_REG && reg <=3D FL2000_VGA_CTRL_REG_=
3);
> +}

[Severity: Low]
Does fl2000_reg_valid() expose undefined register offsets to regmap?

fl2000_registers.h marks offsets 0x8058, 0x8068, and 0x806C as undefined,
but because fl2000_reg_valid() accepts the entire VGA range, reading the
regmap debugfs registers file will issue vendor USB control reads to those
offsets.

Also, FL2000_REG_VOLATILE() in fl2000_registers.h omits
FL2000_TEST_CNTL_REG3 even though it lists FL2000_TEST_CNTL_REG1,
FL2000_TEST_CNTL_REG2, and FL2000_TEST_STAT1..3.

[ ... ]

> +int fl2000_i2c_dword(struct regmap *regmap, bool read, u16 addr, u8 offs=
et, u32 *data)
> +{
> +	int ret;
> +	unsigned int val;
> +	u32 mask;
> +
> +	if (!read) {
> +		ret =3D regmap_write(regmap, FL2000_VGA_I2C_WR_REG, *data);
> +		if (ret)
> +			return -EIO;
> +	}

[ ... ]

> +	ret =3D regmap_write_bits(regmap, FL2000_VGA_I2C_SC_REG, mask, val);
> +	if (ret)
> +		return -EIO;
> +
> +	ret =3D regmap_read_poll_timeout(regmap, FL2000_VGA_I2C_SC_REG, val,
> +				       val & FL2000_VGA_I2C_SC_DONE, I2C_RDWR_INTERVAL,
> +				       I2C_RDWR_TIMEOUT);
> +	/*
> +	 * This shouldn't normally happen: there's internal 256ms HW timeout on=
 I2C operations and
> +	 * USB must be always available so no I/O errors. But if it happens we =
are probably facing
> +	 * an irreversible HW issue.
> +	 */
> +	if (ret || FIELD_GET(FL2000_VGA_I2C_SC_STATUS, val))
> +		return -EIO;

[Severity: Low]
Can a stalled I2C transfer race with the next fl2000_i2c_dword() call?

I2C_RDWR_TIMEOUT is 256 ms, leaving no margin above the documented 256 ms
hardware timeout.  If the hardware timer expires slightly after the host
poll deadline, regmap_read_poll_timeout() returns -ETIMEDOUT while
FL2000_VGA_I2C_SC_DONE is still clear.

Because fl2000_i2c_dword() never checks DONE before writing
FL2000_VGA_I2C_WR_REG and FL2000_VGA_I2C_SC_REG, the next transfer (such
as an EDID retry) can collide with the in-flight operation.  Adding
headroom to I2C_RDWR_TIMEOUT or checking DONE first would avoid that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-fl2000-ups=
tream-v4-0-57ea7be1f93f@gmail.com?part=3D1
