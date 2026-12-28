Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297BE606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCyKghZX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B10C10EE07;
	Mon, 28 Dec 2026 11:37:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E94410E5FD
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:37:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 139FA60A82;
 Mon, 28 Dec 2026 11:36:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9E21F000D9;
 Mon, 28 Dec 2026 11:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457818;
 bh=CxZdMCszH4o6y2J+KpQPitcUPgpprz2UOtHIXHCYTbE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PCyKghZXWPw3A539ZKs3+tMkSBSelH5TnV0G+wobq4pCPWOxx2jq5mlMLrWkc7WPX
 L2lB8UoteFi/oVzJQ3q9wi/PK9t+zDEbqNlSOFzTXuAJH+swSwAbBiFOLM9aWu1j86
 T1s3tn3CCtrUNNkmK/A3ywG5dS9uQG6QqUV76b6wdrSH+K5V5U4rvdU4KrlDxQMWKT
 jjDZI0rtoaSrJiEMxhxhMQte5ooN/jhVSQn9wLPLIW4QmtGuPDt2vuFMfOiU97r8eG
 pqecEfydEBWibhNJRScb/yLxiIcq48e/Cx0y+w5Mfhamy1cyhyX+Lo5IIPRyx/LfnA
 i2DG+eEHvi+2g==
Message-ID: <sashiko-outbox-290314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:36:58 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/bridge: tc358762: format mismatch logging ssize_t ret in
  tc358762_read()
- [Medium] drm/bridge: tc358762: uninitialized stack read on short DSI
  read
- [Medium] drm/bridge: tc358762: unlocked DSI write in tc358762_enable()
  races with SPI
- [Medium] drm/bridge: tc358762: unchecked devm_spi_alloc_host() NULL in
  tc358762_probe()
- [Low] drm/bridge: tc358762: spurious and duplicate dev_err() in
  tc358762_read()
- [Low] drm/bridge: tc358762: IDREG reads and pre_enabled set after init
  failure
--

commit 148ad01e53a1b74080943137b78cb0944030d2d3
Author: Andreas Kemnade <andreas@kemnade.info>

drm/bridge: tc358762: read back ID register

This commit adds a tc358762_read() helper, configures RDPKTLN, and reads
back the IDREG register at the end of tc358762_pre_enable() to verify
communication with the bridge.

> diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/t=
c358762.c
> index 929d330a86188..26278729a4823 100644
> --- a/drivers/gpu/drm/bridge/tc358762.c
> +++ b/drivers/gpu/drm/bridge/tc358762.c

[ ... ]

> @@ -122,6 +126,27 @@ static int tc358762_clear_error(struct tc358762 *ctx)
>  	return ret;
>  }
> =20
> +static int tc358762_read(struct tc358762 *ctx, u16 addr, u32 *val)
> +{
> +	struct mipi_dsi_device *dsi =3D to_mipi_dsi_device(ctx->dev);
> +	ssize_t ret;
> +	u8 addr_buf[2];
> +	u8 buf[4];
> +
> +	put_unaligned_le16(addr, addr_buf);
> +
> +	ret =3D mipi_dsi_generic_read(dsi, addr_buf, 2, buf, sizeof(buf));
> +	if (ret < 0) {
> +		dev_err(ctx->dev, "gen read failed: %d\n", ret);
> +		return ret;
> +	}

[Severity: Medium]
Should %zd be used instead of %d when logging ret?  ret has type ssize_t,
so %d triggers a -Wformat warning and fails the build under CONFIG_WERROR=
=3Dy
on 64-bit architectures such as arm64.

> +	dev_dbg(ctx->dev, "read return %02x %02x %02x %02x\n",
> +		buf[0], buf[1], buf[2], buf[3]);
> +
> +	*val =3D get_unaligned_le32(buf);
> +	return ret;
> +}

[Severity: Medium]
Can tc358762_read() return uninitialized stack bytes in *val on a short or
0-byte DSI read?

buf is uninitialized on the stack and only ret < 0 is rejected.  DSI hosts
used with this bridge, such as samsung_dsim_read_from_fifo(), return 0
without filling rx_buf on an acknowledge-and-error report (and
vc4_dsi_host_transfer() writes at most 2 bytes on short packets), causing
uninitialized stack memory to be stored in *val and printed via dev_dbg()
and dev_info().

Separately, returning the raw positive byte count from
mipi_dsi_generic_read() instead of 0 on success will break callers that
check for non-zero return values.  Zero-initializing buf, rejecting short
reads where hosts report byte counts, and returning 0 on success would
avoid both problems.

[ ... ]

> @@ -287,6 +315,18 @@ static void tc358762_pre_enable(struct drm_bridge *b=
ridge,
>  	if (ret < 0)
>  		dev_err(ctx->dev, "error initializing bridge (%d)\n", ret);
> =20
> +	/*
> +	 * This generates an ack with error if the device is reinitialized
> +	 * without reset, ignore the error here, the second read should be
> +	 * successful.
> +	 */
> +	tc358762_read(ctx, IDREG, &id);
> +	ret =3D tc358762_read(ctx, IDREG, &id);
> +	if (ret < 0)
> +		dev_err(ctx->dev, "read id  failed (%d)\n", ret);
> +	else if (id !=3D 0x6200)
> +		dev_info(ctx->dev, "unknown chip with id %x\n", id);

[Severity: Low]
Will the first tc358762_read(ctx, IDREG, &id) still log a dev_err() even
though the comment says to ignore its error?

Because tc358762_read() unconditionally calls dev_err() on negative
returns, reinitializing without a reset emits a spurious error log, and a
real failure on the second read logs two error messages for the same read.
Also, "read id  failed" has a doubled space.

> +
>  	guard(mutex)(&ctx->spi_lock);
>  	ctx->pre_enabled =3D true;
>  }

[Severity: Low]
Should tc358762_pre_enable() skip the IDREG reads when earlier init writes
failed, and avoid setting ctx->pre_enabled =3D true if reading IDREG fails?

Proceeding after a write failure incurs up to two DSI read timeouts against
an unconfigured bridge, and setting ctx->pre_enabled when the bridge is
disconnected lets tc358762_spi_transfer_one() keep issuing WCMDQUE writes
instead of returning -ENODEV.  Any early exit would need to keep regulator
and reset state balanced with tc358762_post_disable().

[Severity: Medium]
Can tc358762_enable() race with tc358762_spi_transfer_one() on the DSI
host?  This was introduced earlier in this series by commit "drm/bridge:
tc358762: add SPI master support to control panels".

CPU0                            CPU1
tc358762_pre_enable()
  ctx->pre_enabled =3D true
  unlock(&ctx->spi_lock)
                                tc358762_spi_transfer_one()
                                  lock(&ctx->spi_lock)
tc358762_enable()
  tc358762_write(ctx, LCDCTRL, ...)
    mipi_dsi_generic_write()      mipi_dsi_generic_write()  <-- race

Unlike tc358762_post_disable(), tc358762_enable() writes LCDCTRL without
holding ctx->spi_lock.  Because DSI hosts such as dw_mipi_dsi_host_transfer=
()
do not serialize transfers internally, concurrent DSI writes can corrupt
packets or time out.  Holding ctx->spi_lock around the write in
tc358762_enable() would prevent the race.

[Severity: Medium]
Can tc358762_probe() dereference a NULL pointer if devm_spi_alloc_host()
fails?  This was introduced earlier in this series by commit "drm/bridge:
tc358762: add SPI master support to control panels":

drivers/gpu/drm/bridge/tc358762.c:tc358762_probe() {
    ...
			ctx->spi =3D devm_spi_alloc_host(dev, 0);
			spi_controller_set_devdata(ctx->spi, ctx);
			ctx->spi->transfer_one =3D tc358762_spi_transfer_one;
    ...
}

devm_spi_alloc_host() returns NULL on allocation failure, so missing a NULL
check causes an immediate NULL pointer dereference and leaks spi_node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D7
