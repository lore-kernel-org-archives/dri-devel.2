Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458F5606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk7tJaeW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFC9B10EDE0;
	Mon, 28 Dec 2026 11:34:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71B7710EDEF
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:34:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E62686126C;
 Mon, 28 Dec 2026 11:34:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E26A1F000D9;
 Mon, 28 Dec 2026 11:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457675;
 bh=8bkB8Q6oSVDahkTuail633I9qD0N610UlvyRbic7NEE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hk7tJaeWdVPxeBKt9KsllPFZZrjoCoiIADU3bVp4h3dXYbk4RHv+00nMcsjgPHEKR
 aGVnjpKzWiEcFeLiK5i4P26Nni5zVWdNoyxH8p5U0vxO6SYRrywOSSBL+Nd4xy3aUG
 0Q3C/lNUSfWMnfoxe1Fef7Z5kbWj+fuTamebVJQVhEJIxIXJr1PwIXXcCNgpOff2Km
 2aLi3OJC3euR8bWkjkXRrTZqE4dnHGQgYqRtlvYSVuTEW3/wMoS4iOwd0mDnrQGmvu
 heMdhZj6oteShfE0qx8ic9vSqGabORHj2vENvPf5dTdBKBdJC91QazccWemHohyNH5
 e2CN/TtEbOksw==
Message-ID: <sashiko-outbox-290312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/11] drm/bridge: tc358762: make LPTXTIMECNT
 configurable
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-6-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-6-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:34:35 +0000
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
- [High] drm/bridge: tc358762: tc358762_spi_transfer_one() returns
  positive byte count
- [Medium] drm/bridge: tc358762: raw DT register ABI for clock-dependent
  PPI_LPTXTIMECNT
- [Medium] drm/bridge: tc358762: unchecked NULL from
  devm_spi_alloc_host() in probe
- [Medium] drm/bridge: tc358762: OF node reference leak for spi child in
  tc358762_probe()
--

commit 64795a96cc692cf0782815102b36dbf0418a7971
Author: Andreas Kemnade <andreas@kemnade.info>

drm/bridge: tc358762: make LPTXTIMECNT configurable

This commit replaces the hardcoded LPX_PERIOD constant with a per-device
lpx_period field read from the optional "toshiba,lptxtimecnt" device
property, defaulting to 3.

> diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/t=
c358762.c
> index c5ddfce549bfb..929d330a86188 100644
> --- a/drivers/gpu/drm/bridge/tc358762.c
> +++ b/drivers/gpu/drm/bridge/tc358762.c

[ ... ]

> @@ -225,7 +225,7 @@ static void tc358762_pre_enable(struct drm_bridge *br=
idge,
>  	tc358762_write(ctx, PPI_D1S_CLRSIPOCOUNT, 5);
>  	tc358762_write(ctx, PPI_D0S_ATMR, 0);
>  	tc358762_write(ctx, PPI_D1S_ATMR, 0);
> -	tc358762_write(ctx, PPI_LPTXTIMECNT, LPX_PERIOD);
> +	tc358762_write(ctx, PPI_LPTXTIMECNT, ctx->lpx_period);

[ ... ]

> @@ -340,6 +340,9 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
>  	if (IS_ERR(ctx->reset_gpio))
>  		return PTR_ERR(ctx->reset_gpio);
> =20
> +	ctx->lpx_period =3D 3;
> +	device_property_read_u32(dev, "toshiba,lptxtimecnt", &ctx->lpx_period);
> +
>  	return 0;
>  }

[Severity: Medium]
Should PPI_LPTXTIMECNT be computed from the DSI timing instead of adding a
raw register value property "toshiba,lptxtimecnt" to the DT ABI?

The commit message states that the real meaning of this value is not known
from public sources, but sibling Toshiba TC3587xx drivers compute
LPTXTIMECNT as the MIPI D-PHY T_LPX counter in HS byte-clock cycles minus
1 so that (LPTXTIMECNT + 1) * T_hsbyteclk >=3D 50 ns (see
tc358768_bridge_atomic_pre_enable() in drivers/gpu/drm/bridge/tc358768.c
and tc358746_apply_dphy_config() in drivers/media/i2c/tc358746.c).

On the Epson Moverio BT-200 at 36.8 MHz pixel clock, the hardcoded count
of 3 falls below the 50 ns T_LPX minimum, which explains why register
readback fails.  Hardcoding a static register count in DT locks in a
permanent ABI that breaks whenever the mode, lane count, or HS byte clock
changes; tc358762_pre_enable() already has mode->clock and the DSI lane
and format configuration to derive this value dynamically.

[Severity: High]
In commit "drm/bridge: tc358762: add SPI master support to control
panels", can tc358762_spi_transfer_one() cause every SPI transfer to time
out on standard MIPI DSI hosts?

drivers/gpu/drm/bridge/tc358762.c:tc358762_spi_transfer_one() {
	...
	return mipi_dsi_generic_write(dsi, data, t->len + 2);
}

mipi_dsi_generic_write() returns the positive number of bytes transmitted
on success (for example in dw_mipi_dsi_host_transfer()).  In
spi_transfer_one_message(), any positive return from transfer_one() tells
the SPI core to wait in spi_transfer_wait() for
spi_finalize_current_transfer(), which this driver never calls, so the
transfer blocks until it fails with -ETIMEDOUT.  Storing the ssize_t
result and returning ret < 0 ? ret : 0 would avoid this.

[Severity: Medium]
Also in commit "drm/bridge: tc358762: add SPI master support to control
panels", does tc358762_probe() dereference a NULL ctx->spi when
devm_spi_alloc_host() fails?

drivers/gpu/drm/bridge/tc358762.c:tc358762_probe() {
	...
	ctx->spi =3D devm_spi_alloc_host(dev, 0);
	spi_controller_set_devdata(ctx->spi, ctx);
	ctx->spi->transfer_one =3D tc358762_spi_transfer_one;
	...
}

devm_spi_alloc_host() returns NULL on allocation or devres registration
failure, so spi_controller_set_devdata() immediately dereferences
&ctlr->dev.  The !ctx->spi error path also needs to call
of_node_put(spi_node) before returning -ENOMEM.

[Severity: Medium]
Also in commit "drm/bridge: tc358762: add SPI master support to control
panels", does tc358762_probe() leak the spi_node OF reference after
devm_spi_register_controller() succeeds?

of_node_put(spi_node) is only called when devm_spi_register_controller()
returns an error, and neither spi_unregister_controller() nor
spi_controller_release() drops ctlr->dev.of_node.  This leaks a reference
on spi_node on every deferred probe (such as tc358762_parse_dt() returning
-EPROBE_DEFER) and on device unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D6
