Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CE9606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCv3lMFP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D9BD10EAB6;
	Mon, 28 Dec 2026 11:37:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 654E110EAB6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:37:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8189861210;
 Mon, 28 Dec 2026 11:37:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012DA1F000DA;
 Mon, 28 Dec 2026 11:37:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798457870;
 bh=TvUaGTjjByzpP+Ilcn9Bf7ug4iGICxq1NvXPftz4vbQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fCv3lMFP1fwfxrLMF8gPEqGemnqttQQiqUD4sek6KyqdsHYs1oKRDg42H8rWKng4g
 n/UJp8A/FM50pnZXaluzDQBcLcIdJq0FTuX+g8VmGZ61wSkK/ulLz8ZL4LmuDndOmY
 2haSvhGYXK+jfqMXIg4/kMXcBMNAiBEPJvXCI9S4rlxY0QYoSpcj2ShWqX6j+hdT+Q
 pUTS7SoQQaFlaM/q7PWKU9hYnkT/1+AV+4fzw0ljYpfZjVxI6hHI96HLqI3m5xOLMe
 dcTUIEZrrhxcLabXLsA29vZ1ltAHMeEnOjmA7LVWMqgNYi5r6LcbkeLL9dbfYkFx4m
 UkViJRVkmdXXw==
Message-ID: <sashiko-outbox-290316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/11] drm/bridge: tc358762: Basic support for 2 lanes
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-8-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-8-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:37:49 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/bridge: tc358762: positive tc358762_read() return treated
  as PLL error
- [High] drm/bridge: tc358762: pre_enable() early returns leak regulator
  and state
- [Medium] drm/bridge: tc358762: tc358762_pre_enable() never restores
  MIPI_DSI_MODE_LPM
- [Medium] drm/bridge: tc358762: unchecked SYSPLL3 read uses
  uninitialized syspll
- [Medium] drm/bridge: tc358762: tc358762_parse_dt() accepts zero
  dsi-lanes
- [Medium] drm/bridge: tc358762: tc358762_calc_syspll3() allows ICO
  above MAX_ICO
- [Medium] drm/bridge: tc358762: unchecked devm_spi_alloc_host() and
  leaked spi_node
- [Medium] drm/bridge: tc358762: race on dsi->mode_flags in
  tc358762_post_disable()
- [Medium] drm/bridge: tc358762: DSI detached before SPI unregister in
  devm teardown
- [Low] drm/bridge: tc358762: unlocked mode_flags write in
  tc358762_post_disable()
- [Low] drm/bridge: tc358762: %d format specifier for ssize_t in
  tc358762_read()
- [Low] drm/bridge: tc358762: uninitialized stack buffer on short
  tc358762_read()
--

commit 57c3fd23f5f7e40b6b0beeb618c355bba8c60f28
Author: Andreas Kemnade <andreas@kemnade.info>

drm/bridge: tc358762: Basic support for 2 lanes

This commit adds 2-lane MIPI DSI support to the tc358762 bridge driver by
parsing the dsi-lanes property, acquiring a reference clock, adjusting the
DSI mode flags and rates, and programming the SYSPLL3 register during
pre-enable.

> diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/t=
c358762.c
> index 26278729a4823..283aab0e0ee8b 100644
> --- a/drivers/gpu/drm/bridge/tc358762.c
> +++ b/drivers/gpu/drm/bridge/tc358762.c

[ ... ]

> @@ -118,6 +131,46 @@ struct tc358762 {
>  	bool use_vtg;
>  };
> =20
> +static u32 tc358762_calc_syspll3(unsigned long refclk, u32 pclk)
> +{
> +	u32 sclk =3D pclk * 2;
> +	u32 best_freq;
> +	u32 syspll3 =3D INVALID_SYSPLL3;
> +
> +	/* lets use khz */
> +	refclk /=3D 1000;
> +	/* add some max margin */
> +	best_freq =3D refclk * 4 / 5;
> +
> +	for (u8 outdiv =3D 1 ; outdiv < 32; outdiv++) {
> +		u32 ico =3D sclk * outdiv;
> +
> +		if (ico < MIN_ICO)
> +			continue;
> +
> +		if (ico > MAX_ICO)
> +			break;
> +
> +		for (u8 refdiv =3D 1; refdiv < 32; refdiv++)
> +			for (u8 inte =3D 1 ; inte < 64; inte++) {
> +				u32 f =3D ico * refdiv / inte;
> +
> +				if (f > refclk)
> +					continue;
> +
> +				if (f < best_freq)
> +					continue;
> +
> +				best_freq =3D f;
> +				syspll3 =3D FIELD_PREP(SYSPLL3_INTE_MASK, inte) |
> +					  FIELD_PREP(SYSPLL3_REFDIV_MASK, refdiv) |
> +					  FIELD_PREP(SYSPLL3_OUTDIV_MASK, outdiv);
> +			}
> +	}
> +
> +	return syspll3;
> +}

[Severity: Medium]
Can tc358762_calc_syspll3() program an actual ICO frequency above MAX_ICO?

The loop checks MAX_ICO against the target sclk * outdiv, not the actual
PLL ICO frequency refclk * inte / refdiv.  Because f <=3D refclk starts from
refclk * 4 / 5, the actual ICO can exceed MAX_ICO by up to 25 percent
(500 MHz).  On top of that, using f < best_freq instead of f <=3D best_freq
lets a larger outdiv overwrite an earlier valid solution on a tie: for
refclk =3D 19.2 MHz and pclk =3D 100 MHz, outdiv =3D 2 overwrites outdiv =
=3D 1 and
programs an actual ICO of 403.2 MHz, which can prevent PLL lock.

[ ... ]

> @@ -186,6 +239,7 @@ static void tc358762_post_disable(struct drm_bridge *=
bridge,
>  	if (!ctx->pre_enabled)
>  		return;
> =20
> +	to_mipi_dsi_device(ctx->dev)->mode_flags |=3D MIPI_DSI_MODE_LPM;
>  	guard(mutex)(&ctx->spi_lock);
>  	ctx->pre_enabled =3D false;

[Severity: Low]
Can updating mode_flags before taking ctx->spi_lock flip MIPI_DSI_MODE_LPM
mid-transfer for an active SPI write?

Since ctx->pre_enabled is still true here, an asynchronous SPI client in
tc358762_spi_transfer_one() holding ctx->spi_lock can execute
mipi_dsi_generic_write() concurrently with this unlocked update.

[Severity: Medium]
Is there a data race on dsi->mode_flags between tc358762_post_disable() and
tc358762_spi_transfer_one()?

CPU0                              CPU1
tc358762_post_disable()           tc358762_spi_transfer_one()
                                    lock(&ctx->spi_lock)
                                    if (!ctx->pre_enabled) ...
  dsi->mode_flags |=3D ...            mipi_dsi_generic_write()
    <-- unlocked RMW                  mipi_dsi_device_transfer()
                                        read dsi->mode_flags  <-- data race
  lock(&ctx->spi_lock)
  ctx->pre_enabled =3D false

Moving the mode_flags update inside the ctx->spi_lock section after
clearing ctx->pre_enabled (or restoring MIPI_DSI_MODE_LPM in
tc358762_pre_enable()) avoids the race.

[ ... ]

> @@ -327,6 +395,52 @@ static void tc358762_pre_enable(struct drm_bridge *b=
ridge,
>  	else if (id !=3D 0x6200)
>  		dev_info(ctx->dev, "unknown chip with id %x\n", id);
> =20
> +	if (dsi->lanes =3D=3D 2) {
> +		u32 syspll_wanted =3D tc358762_calc_syspll3(clk_get_rate(ctx->refclk),=
 mode->clock);
> +		u32 syspll;
> +
> +		dev_dbg(ctx->dev,
> +			"clk rates: refclk: %lu mode clk: %d mode crtc_clk %d, syspll: %x\n",
> +			clk_get_rate(ctx->refclk), mode->clock, mode->crtc_clock, syspll_want=
ed);
> +
> +		if (syspll_wanted =3D=3D INVALID_SYSPLL3) {
> +			dev_err(ctx->dev, "cannot find valid PLL setting\n");
> +			return;
> +		}

[Severity: High]
Do the early returns on PLL failure in tc358762_pre_enable() leak the
regulator enable count and leave the bridge half-enabled?

By this point regulator_enable(ctx->regulator), reset_gpio deassertion, and
PPI_STARTPPI/DSI_STARTDSI have already run.  Returning early here (or on
the SYSPLL3 write/readback failures below) skips setting ctx->pre_enabled =
=3D
true without rolling back power or reset, so tc358762_enable() still turns
on DPI output while tc358762_post_disable() later bails out on
!ctx->pre_enabled and never calls regulator_disable().  Implementing
.mode_valid or .atomic_check would also reject unsupported 2-lane pixel
clocks before reaching pre_enable.

> +
> +		ret =3D tc358762_read(ctx, SYSPLL3, &syspll);
> +		dev_dbg(ctx->dev, "syspll reg: %x\n", syspll);
> +		/*
> +		 * as handling of these registers is bound to certain
> +		 * conditions, avoid write if already set
> +		 */
> +		if (syspll !=3D syspll_wanted) {

[Severity: Medium]
Can this use uninitialized stack memory in syspll if tc358762_read() fails?

tc358762_read() returns early without writing *val when
mipi_dsi_generic_read() fails, and ret is not checked before dev_dbg() and
the syspll !=3D syspll_wanted comparison.

[Severity: Low]
Does tc358762_read() (added in commit "drm/bridge: tc358762: read back ID
register") cause a -Wformat warning on 64-bit builds?

ret is declared as ssize_t in tc358762_read(), but dev_err() formats it
with %d instead of %zd.

[Severity: Low]
Can a short DSI read in tc358762_read() (added in commit "drm/bridge:
tc358762: read back ID register") leave uninitialized stack bytes in buf?

buf[4] is uninitialized on the stack and tc358762_read() only checks
ret < 0.  DSI hosts such as omapdrm's dsi_vc_read_rx_fifo() can write fewer
than 4 bytes on a short response and return non-negative, leaking the
unwritten stack bytes into dev_dbg() and *val.

> +			dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
> +			/*
> +			 * SYSPLL3 seems to get set to 0x47000000 without it.
> +			 * Also trigger some stop mode transitions
> +			 */
> +			tc358762_write(ctx, SYSPLL3, syspll_wanted);
> +			ret =3D tc358762_clear_error(ctx);
> +			if (ret) {
> +				dev_err(ctx->dev, "error writing to SYSPLL3: %d\n", ret);
> +				return;
> +			}
> +
> +			msleep(20);
> +			/*
> +			 * control read to see if this worked, probably also includes
> +			 * stop mode transitions
> +			 */
> +			ret =3D tc358762_read(ctx, SYSPLL3, &syspll);
> +
> +			if (ret || (syspll !=3D syspll_wanted)) {
> +				dev_err(ctx->dev, "failed to configure PLL %d\n", ret);
> +				return;
> +			}
> +		}
> +	}
> +
>  	guard(mutex)(&ctx->spi_lock);
>  	ctx->pre_enabled =3D true;

[Severity: High]
Will checking non-zero ret after tc358762_read() fail on every
spec-compliant MIPI DSI host?

tc358762_read() returns the value from mipi_dsi_generic_read() directly,
which is the positive byte count (4) on success on hosts such as
dw-mipi-dsi.  Unlike the IDREG read above that checks ret < 0,
if (ret || ...) treats ret =3D=3D 4 as a PLL configuration failure and abor=
ts
tc358762_pre_enable() before setting ctx->pre_enabled =3D true.

[Severity: Medium]
Should MIPI_DSI_MODE_LPM be restored after writing SYSPLL3?

The commit message says LPM is temporarily disabled to write SYSPLL3, but
MIPI_DSI_MODE_LPM is never set again before tc358762_pre_enable() returns.
As a result, tc358762_enable() and all later SPI transfers in
tc358762_spi_transfer_one() run in HS mode on a cold enable, whereas a warm
re-enable where syspll =3D=3D syspll_wanted runs those same transfers in LP=
M.

[ ... ]

> @@ -380,6 +495,13 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
>  	if (IS_ERR(ctx->reset_gpio))
>  		return PTR_ERR(ctx->reset_gpio);
> =20
> +	if (!device_property_read_u32(dev, "dsi-lanes", &lanes)) {
> +		if (lanes > 2)
> +			return -EINVAL;
> +
> +		to_mipi_dsi_device(ctx->dev)->lanes =3D lanes;
> +	}

[Severity: Medium]
Should tc358762_parse_dt() also reject lanes =3D=3D 0?

The DT binding only allows 1 or 2 lanes, and passing dsi->lanes =3D=3D 0 to
devm_mipi_dsi_attach() causes a divide-by-zero in DSI hosts such as
vc4_dsi_host_attach() (24 / dsi->lanes) or an out-of-bounds read in
dw_mipi_dsi_get_minimum_lbcc().

[ ... ]

> @@ -476,13 +598,30 @@ static int tc358762_probe(struct mipi_dsi_device *d=
si)
>  	 */
>  	dsi->lanes =3D 1;
>  	dsi->format =3D MIPI_DSI_FMT_RGB888;
> -	dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULS=
E |
> -			  MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_VIDEO_HSE;
> -
>  	ret =3D tc358762_parse_dt(ctx);
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (dsi->lanes =3D=3D 2) {
> +		dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
> +				  MIPI_DSI_CLOCK_NON_CONTINUOUS |
> +				  MIPI_DSI_MODE_LPM;
> +		/*
> +		 * should be kept enabled as long as the PLL is enabled, procedure to
> +		 * disable it is not known, in case of shared resets no guarantee
> +		 * can be given that the chip gets reset, so keep it enabled for
> +		 * simplicy.
> +		 */
> +		ctx->refclk =3D devm_clk_get_enabled(dev, NULL);
> +		if (IS_ERR(ctx->refclk))
> +			return dev_err_probe(dev, PTR_ERR(ctx->refclk), "failed to get clock\=
n");
> +
> +		dsi->hs_rate =3D 800000000;
> +		dsi->lp_rate =3D 9200000;
> +	} else
> +		dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PUL=
SE |
> +				  MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_VIDEO_HSE;

[Severity: Medium]
Does the SPI setup earlier in tc358762_probe() (from commit "drm/bridge:
tc358762: add SPI master support to control panels") dereference a NULL
ctx->spi on allocation failure and leak spi_node on later probe errors or
unbind?

devm_spi_alloc_host() returns NULL on allocation failure, which is passed
unchecked to spi_controller_set_devdata().  Also, once
devm_spi_register_controller() succeeds, spi_controller_release() never
drops dev.of_node, so spi_node is leaked if devm_clk_get_enabled() or any
later step fails (such as -EPROBE_DEFER) or when the driver unbinds.

[Severity: Medium]
Can devm teardown detach the DSI device and disable ctx->refclk before the
SPI controller is unregistered?

devm_spi_register_controller() runs before devm_clk_get_enabled(),
devm_drm_bridge_add(), and devm_mipi_dsi_attach(), so LIFO devm cleanup
detaches DSI first while ctx->pre_enabled can still be true:

CPU0                              CPU1
devres_release_all()
  devm_mipi_dsi_detach()
    omap_dsi_host_detach()
      dsi->dsidev =3D NULL
                                  tc358762_spi_transfer_one()
                                    lock(&ctx->spi_lock)
                                    if (!ctx->pre_enabled) // still true
                                    mipi_dsi_generic_write()
                                      omap_dsi_host_transfer()
                                        dsi_cio_init()
                                          dsi->dsidev->mode_flags
                                            <-- NULL pointer dereference
  devm_spi_unregister_controller()

Registering the SPI controller after devm_mipi_dsi_attach() (or clearing
ctx->pre_enabled under ctx->spi_lock before detach) prevents transfers from
reaching a detached DSI host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D8
