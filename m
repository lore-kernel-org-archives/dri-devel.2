Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC06606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTFdK9tJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA63210EDBC;
	Mon, 28 Dec 2026 11:33:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 973A210E509
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:33:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 796866126C;
 Mon, 28 Dec 2026 11:33:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F11731F000DB;
 Mon, 28 Dec 2026 11:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457624;
 bh=JIUagLArZFMIhoRSQ7S3dC+83P5TkGyBz6hg3M0PnQw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GTFdK9tJgBSx+rZP0lUpcRwE4fhY9g71Z4GjYpVyYkBpJ2LGbFYhZYf8gt0tjl81V
 7nQBkLFh3ttmR4X2r37AATTM7280YedFB4W7UgVsL/qkgQn48PvL32sA1ss4DKs2Mk
 yDQIHyuVRQFWGCk3KSV+VkK1aDuGQuZUUg8TOry1iRVruGcFtitFiYzHJWFfL1ID5n
 sntSR4d6lXgga3lfscBUkA0eVFfgZG/xy+I49SXdFmFxlPYSNGeN2fyqcjXgt4L42t
 RgqpmcclGyjCKUrQIaqBHma6WYoqB5PZCrbLBYWiSc1kxQK7SNJAQ0biDCGX25pZLe
 fe8XJY6g1rNFA==
Message-ID: <sashiko-outbox-290311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/11] drm: panel: Add panel for Epson Moverio BT200
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-2-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-2-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:33:43 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/panel: bt200: uninitialized found_data in
  get_nvmem_data()
- [Medium] drm/panel: bt200: UAF on ignored devm_add_action_or_reset()
  failure
- [Medium] drm/panel: bt200: UAF of nvmem_display_init after SPI unbind
- [Medium] drm/panel: bt200: dropped 0xE6 register write in lcddr_init
  fallback path
- [Low] drm/panel: bt200: DMA-unsafe stack buffer passed to spi_write()
--

commit a6244122bf1b075ac45435bea1bb2d4c7c02fc22
Author: Andreas Kemnade <andreas@kemnade.info>

drm: panel: Add panel for Epson Moverio BT200

This commit adds an SPI DRM panel driver for the 960x540 panel used in
the Epson Moverio BT200, supporting initialization from an NVMEM cell or
fallback register tables.

> diff --git a/drivers/gpu/drm/panel/panel-epson-bt200.c b/drivers/gpu/drm/=
panel/panel-epson-bt200.c
> new file mode 100644
> index 0000000000000..70c045b4187d5
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-epson-bt200.c

[ ... ]

> +static int bt200_panel_write(struct bt200_panel *ctx, u8 addr, u8 data)
> +{
> +	u8 val[2];
> +
> +	val[0] =3D addr;
> +	val[1] =3D data;
> +
> +	return spi_write(ctx->spi, val, sizeof(val));
> +}

[Severity: Low]
Is it safe to pass the stack-allocated val[] buffer to spi_write()?

spi_write() places val[] directly into spi_transfer.tx_buf, which must
be DMA-safe.  On a controller whose can_dma() allows 2-byte transfers,
__spi_map_msg() DMA-maps the stack buffer, tripping CONFIG_DMA_API_DEBUG
and risking cache-coherency issues.

Using spi_write_then_read() or a DMA-safe buffer in struct bt200_panel
satisfies the SPI API contract.

[ ... ]

> +	{0x69, 0x00}, {0x6A, 0x00}, {0x6B, 0x00}, {0x6C, 0x00},
> +	{0xF1, 0x00}, {0xF2, 0x00}, {0xF3, 0x00}
> +};

[Severity: Medium]
Was the {0xE6, 0x00} entry dropped from lcddr_init[] by mistake?

In v1, lcddr_init[] wrote 0x00 to register 0xE6 right after 0xE1.  After
splitting registers 0x70-0xE1 into calib70 through calibd0 (calibd0 ends
at 0xE1), register 0xE6 is no longer written on the fallback init path
when NVMEM calibration data is not used.

[ ... ]

> +static u8 *get_nvmem_data(struct device *dev, struct nvmem_cell *cell)
> +{
> +	u8 *data;
> +	size_t len;
> +	bool found_data;
> +
> +	data =3D nvmem_cell_read(cell, &len);
> +	if (IS_ERR(data))
> +		return NULL;
> +
> +	if (len !=3D NVMEM_DISPLAY_INIT_LEN) {
> +		kfree(data);
> +		return NULL;
> +	}
> +
> +	for (size_t i =3D 0; i < len; i++)
> +		if (data[i] !=3D 0xff)
> +			found_data =3D true;
> +
> +	if (!found_data) {
> +		kfree(data);
> +		return NULL;
> +	}

[Severity: Medium]
Can found_data be read uninitialized here when the NVMEM cell is all
0xff?

Because found_data is not initialized to false, an erased EEPROM cell
leaves it indeterminate.  If it evaluates to true, init_lcd() skips
every 0xff byte and leaves the panel uninitialized instead of falling
back to lcddr_init[].

> +	devm_add_action_or_reset(dev, bt200_free_nvmem, data);
> +	return data;
> +}

[Severity: Medium]
Does this return a freed pointer if devm_add_action_or_reset() fails?

When __devm_add_action() fails (for example on -ENOMEM),
devm_add_action_or_reset() calls bt200_free_nvmem(data) immediately.
Discarding its return value stores the dangling pointer in
ctx->nvmem_display_init, causing a use-after-free read in init_lcd().

> +static int bt200_probe(struct spi_device *spi)
> +{
> +	struct bt200_panel *ctx;
> +	struct nvmem_cell *cell;
> +	int ret;
> +
> +	ctx =3D devm_drm_panel_alloc(&spi->dev, struct bt200_panel, panel,
> +				   &bt200_panel_funcs, DRM_MODE_CONNECTOR_DPI);
> +	if (IS_ERR(ctx))
> +		return PTR_ERR(ctx);
> +
> +	cell =3D nvmem_cell_get(&spi->dev, NULL);
> +	if (IS_ERR(cell)) {
> +		if (PTR_ERR(cell) =3D=3D -EPROBE_DEFER)
> +			return -EPROBE_DEFER;
> +	} else {
> +		ctx->nvmem_display_init =3D get_nvmem_data(&spi->dev, cell);

[Severity: Medium]
Can init_lcd() hit a use-after-free on ctx->nvmem_display_init after
the SPI device is unbound?

devm_drm_panel_alloc() reference-counts struct bt200_panel, so it stays
alive after SPI unbind while a DRM consumer holds a reference.
bt200_free_nvmem() frees ctx->nvmem_display_init during SPI devres
teardown without clearing the pointer.

A later drm_panel_prepare() from that consumer then reads freed memory
in init_lcd().  Embedding u8 nvmem_display_init[NVMEM_DISPLAY_INIT_LEN]
(plus a valid flag) in struct bt200_panel ties its lifetime to the
panel and avoids needing a devm cleanup action.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D2
