Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5556606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTUxVjo4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B6E910E509;
	Mon, 28 Dec 2026 11:45:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FE0710E509
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:45:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 41B7D43B70;
 Mon, 28 Dec 2026 11:45:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45691F000D9;
 Mon, 28 Dec 2026 11:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798458333;
 bh=AEn3SNfqSdmo7AM5YsYFhz+46O/9Z1n/VxUkyp9Pbqg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZTUxVjo4QKJ8EykAkSkDrjju5LXBdyr7wtKvA8yvTeTiOI6axI5C5Lb+bkPbdsyQr
 cnyL9wIswvTkL2rxfmWz3LJe6N6IMBNBh13nmNXAUge7IyA65F6k2pvAxh+wEO1BVl
 fWiq94R70l0qRGiQxo5AthpmUNc6m9a7HRf+DG/Uu4w25dkb6j1UwFQHLGWCDQid5W
 rGofsv/cbDJvlm71aPeFwvSqh1wOsnTq50udv7G6BmsGIOEhGV4pugbs5DdWl3vs2n
 OyKoynlnl6xR+dZpxRLyny3fXuEN+1pMzPwuQpP1siOl4i1DrWpmTulz/iIF6ZmN7S
 bIhM8ZsXFNBjA==
Message-ID: <sashiko-outbox-290331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/11] ARM: dts: ti/omap: omap4-embt2ws: Add displays
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 11:45:32 +0000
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] ARM: dts: omap4-embt2ws: inverted GPIO_ACTIVE_LOW on tc358762
  reset-gpios
- [High] drm/bridge: tc358762: devm SPI teardown breaks modular panel
  autoload
- [Medium] ARM: dts: omap4-embt2ws: commit message contradicts clock and
  reset-gpios diff
- [Medium] ARM: dts: omap4-embt2ws: missing required vdd-supply on dsi1
  and dsi2
- [Medium] drm/bridge: tc358762: leak regulator/GPIO on error in
  tc358762_pre_enable()
- [Medium] drm/bridge: tc358762: bad SYSPLL3 read checks in
  tc358762_pre_enable()
- [Medium] drm/bridge: tc358762: NULL deref on devm_spi_alloc_host() in
  tc358762_probe()
- [Medium] drm/bridge: tc358762: OF node refcount leak of spi_node in
  tc358762_probe()
- [Medium] drm/bridge: tc358762: leaked spi_node OF reference in
  tc358762_probe()
- [Medium] drm/panel: bt200: uninitialized found_data in
  get_nvmem_data()
- [Medium] drm/panel: bt200: ignored devm_add_action_or_reset() UAF in
  get_nvmem_data()
--

commit 02dc66873452ec2119c40dd1c7cabc4022948f2a
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: dts: ti/omap: omap4-embt2ws: Add displays

This commit enables the OMAP4 DSS and both DSI interfaces on the Epson
Moverio BT-200, adding the two TC358762 DSI-to-DPI bridges, their
reference clock, shared reset GPIO, and SPI-attached BT-200 display panels.

> Specifying the
> required clock needs some more thought to find a sane rate, so leave it
> out for now. Also do not enable the shared reset line yet, to have some
> more recovery chances in case of possible display initialisation problems.

[Severity: Medium]
Does the commit message still match the diff?

The diff defines tc358762_refclk at 19.2 MHz, wires both clocks and
reset-gpios =3D <&gpio1 15 GPIO_ACTIVE_LOW> into &dsi1/bridge@0 and
&dsi2/bridge@0, and removes pin 15 from &gpio1/high-hog.

> diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm=
/boot/dts/ti/omap/omap4-epson-embt2ws.dts
> index 8137792dfdf41..ca9cf716be761 100644
> --- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
> +++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts

[ ... ]

> @@ -140,6 +157,126 @@ wl12xx_vmmc: wl12xx-vmmc {
>  	};
>  };
> =20
> +&dss {
> +	status =3D "okay";
> +};
> +
> +&dsi1 {
> +	status =3D "okay";

[Severity: Medium]
Should &dsi1 and &dsi2 specify vdd-supply?

Documentation/devicetree/bindings/display/ti/ti,omap4-dss.txt lists
vdd-supply as required for ti,omap4-dsi, and neither omap4.dtsi nor
omap4460.dtsi sets it.  Without it, omap_dsi_probe() falls back to a dummy
regulator instead of managing the physical PMIC supply rail.

> +	bridge@0 {
> +		compatible =3D "toshiba,tc358762";
> +		reg =3D <0>;
> +		vddc-supply =3D <&unknown_reg>;
> +		reset-gpios =3D <&gpio1 15 GPIO_ACTIVE_LOW>;

[Severity: High]
Is GPIO_ACTIVE_LOW inverted for reset-gpios on both &dsi1/bridge@0 and
&dsi2/bridge@0?

gpio1 pin 15 was previously hogged output-high to keep the bridges out of
reset.  In drivers/gpu/drm/bridge/tc358762.c, tc358762_parse_dt() requests
reset-gpios with GPIOD_OUT_LOW, tc358762_pre_enable() drives logical 1
while the bridge is active, and tc358762_post_disable() drives logical 0.

With GPIO_ACTIVE_LOW, tc358762_pre_enable() drives gpio1 pin 15 physically
low, holding both TC358762 bridges in hardware reset whenever either
display is enabled.  The other in-tree toshiba,tc358762 user specifies
GPIO_ACTIVE_HIGH.

> +		clocks =3D <&tc358762_refclk>;
> +		dsi-lanes =3D <2>;

[Severity: Medium]
Can the 2-lane PLL error path in tc358762_pre_enable() leak ctx->regulator
and leave ctx->reset_gpio asserted?

Setting dsi-lanes =3D <2> exercises the 2-lane path added in commit
"drm/bridge: tc358762: Basic support for 2 lanes".  tc358762_pre_enable()
enables ctx->regulator and drives ctx->reset_gpio high before the
dsi->lanes =3D=3D 2 block, whose early error returns skip setting
ctx->pre_enabled =3D true.

When the pipeline is later disabled, tc358762_post_disable() returns early
on !ctx->pre_enabled without disabling the regulator or deasserting the
shared reset GPIO.

[Severity: Medium]
Are the SYSPLL3 readback checks in tc358762_pre_enable() broken for 2-lane
bridges?

The first tc358762_read(ctx, SYSPLL3, &syspll) call ignores ret < 0,
leaving the uninitialized stack variable syspll to be logged and compared
against syspll_wanted on a read error.

The verification read then checks if (ret || (syspll !=3D syspll_wanted)),
but tc358762_read() returns mipi_dsi_generic_read()'s positive byte count
on success, which treats any normal 4-byte read as a fatal PLL failure on
DSI hosts that follow the mipi_dsi_generic_read() contract.

[ ... ]

> +		spi {
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;

[Severity: Medium]
Can adding the spi child node trigger a NULL pointer dereference in
tc358762_probe()?

In the SPI host setup added by commit "drm/bridge: tc358762: add SPI master
support to control panels", tc358762_probe() calls
devm_spi_alloc_host(dev, 0) and passes ctx->spi directly to
spi_controller_set_devdata() without checking for NULL, which also leaks
the spi_node reference on failure.

[Severity: Medium]
Does tc358762_probe() leak the spi_node OF reference once
devm_spi_register_controller() succeeds?

of_get_child_by_name(dev->of_node, "spi") takes a reference on spi_node
and assigns it to ctx->spi->dev.of_node, but of_node_put(spi_node) is only
called if devm_spi_register_controller() fails.  Neither
spi_unregister_controller(), spi_controller_release(), nor device_release()
puts dev->of_node, so the reference leaks on driver unbind and on every
later deferred probe.

> +
> +			display@0 {
> +				compatible =3D "epson,panel-bt200";
> +				reg =3D <0>;

[Severity: High]
Does placing display@0 under bridge@0/spi while bridge@0 port@1 depends on
it break modular panel autoloading?

tc358762_probe() registers the SPI controller with
devm_spi_register_controller() (creating child display@0) and immediately
calls tc358762_parse_dt() -> devm_drm_of_get_bridge().  If
panel-epson-bt200.ko is not yet loaded, devm_drm_of_get_bridge() returns
-EPROBE_DEFER.

That triggers devres cleanup -> spi_unregister_controller(), which
immediately unregisters and deletes display@0 before udev can read its
modalias to autoload panel-epson-bt200.ko, leaving both displays unprobed.

> +				backlight =3D <&bl_right>;
> +				nvmem-cells =3D <&panel_right_config>;

[Severity: Medium]
Is found_data uninitialized in get_nvmem_data() when an EEPROM cell is
blank?

Wiring up nvmem-cells exercises get_nvmem_data() in
drivers/gpu/drm/panel/panel-epson-bt200.c (added in commit "drm: panel:
Add panel for Epson Moverio BT200"), which declares bool found_data
without initializing it to false.  If every byte in the cell is 0xff,
if (!found_data) reads an uninitialized stack variable and can return the
all-0xff buffer instead of NULL, causing init_lcd() to skip all panel
initialization writes instead of using the hardcoded defaults.

[Severity: Medium]
Can get_nvmem_data() return a freed pointer to init_lcd()?

get_nvmem_data() ignores the return value of
devm_add_action_or_reset(dev, bt200_free_nvmem, data) and returns data
unconditionally.  If devres registration fails, devm_add_action_or_reset()
immediately frees data via bt200_free_nvmem(), causing a use-after-free
when init_lcd() later reads ctx->nvmem_display_init.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D11
