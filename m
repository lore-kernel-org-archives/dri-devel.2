Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66DA606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZpmuIzr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 344F710E2A5;
	Mon,  7 Dec 2026 03:56:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 124D610E2A5
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:55:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C0F8644392;
 Mon,  7 Dec 2026 03:55:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FBBB1F00936;
 Mon,  7 Dec 2026 03:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796615752;
 bh=RUwmPxa8qf43nK08wfZ2suFIhGYGCrS7l9ew8+1DOc4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cZpmuIzr6J6qHupbolOxfvPLF1u3rnT74KEhLw81Yq2zgip75SUWuypucwZnsr5a6
 EcoWLwWrz9NjmCZGgyjTykf2OYhendT6KVpllXAbIDLYErLxgkFLIgRqSNg/pWCbcB
 eFH8YCU2X07kX6MuI9tUc8gx+OZE61khiyEX3UkE/ia3ltbvNIJhPjxLRXiXe8hYAa
 uAonv45ml7sL4xXw+3Opxkl9N5WS/9jlg7fiZNoDTksxgC1UO7f5uhGWM4E8TWHmax
 Rdr904guNMYO/DHwmaVXp0wAjCmL78ZyhC3BSYMjQRFeO6ILHzxAT52bwJ3+Sbbu1s
 DAuFEHufQwaRQ==
Message-ID: <sashiko-outbox-253246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] drm/fl2000: Add ITE IT66121 HDMI transmitter
 support
To: "Angel Gabriel Crispin Valdivia" <angelcrispinvaldivia@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206-fl2000-upstream-v3-2-b5988e9788c7@gmail.com>
References: <20261206-fl2000-upstream-v3-0-b5988e9788c7@gmail.com>
 <20261206-fl2000-upstream-v3-2-b5988e9788c7@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] drm/fl2000: duplicate IT66121 driver and unbound devres in
  it66121_create()
- [Medium] drm/fl2000: clear priv->ddc_held unconditionally in
  it66121_bridge_edid_read()
- [Medium] drm/fl2000: bad DVI InfoFrames and AV unmute on
  it66121_set_mode() error
- [Medium] drm/fl2000: ignore regmap errors in it66121_init_chip() and
  bridge attach
- [Medium] drm/fl2000: expose I2C adapter before reset in fl2000_probe()
- [Medium] drm/fl2000: ignored regmap errors in it66121_bridge_attach()
  init helpers
- [Medium] drm/fl2000: missing mutex in it66121_priv allows concurrent
  chip accesses
- [Medium] drm/fl2000: it66121_set_mode() fires AFE before clearing
  SW_RST
- [Medium] drm/fl2000: it66121_ack_interrupts() leaves stale clear bits
  in 0x0C..0x0F
- [Medium] drm/fl2000: it66121_start_interrupts() leaves unhandled IRQs
  unmasked
- [Low] drm/fl2000: 8-bit register overflow for 0x100-0x12F in
  it66121_regmap_banks
- [Low] drm/fl2000: missing includes and static const defs in
  fl2000_it66121_regs.h
--

commit beab81fa62397a53a6ff7e02f87982dfa973ad53
Author: Angel Gabriel Crispin Valdivia <angelcrispinvaldivia@gmail.com>

drm/fl2000: Add ITE IT66121 HDMI transmitter support

This commit adds a DRM bridge driver for the ITE IT66121 HDMI transmitter
on the FL2000 I2C bus, handling hot plug detection, EDID reads via the
FL2000 I2C engine, and mode programming during atomic enable.  It also
updates fl2000_probe() and fl2000_disconnect() to reset the FL2000 and
manage the bridge lifetime.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_drv.c b/drivers/gpu/drm/fl2000=
/fl2000_drv.c
> index 8e41de8f573ac..0f70f8aec335c 100644
> --- a/drivers/gpu/drm/fl2000/fl2000_drv.c
> +++ b/drivers/gpu/drm/fl2000/fl2000_drv.c

[ ... ]

> @@ -102,13 +104,31 @@ static int fl2000_probe(struct usb_interface *inter=
face, const struct usb_device
>  		return PTR_ERR(devs->adapter);
>  	}
> =20
> +	/* The IT66121 is looked for with the I2C engine, ready as for reading =
the EDID */
> +	ret =3D fl2000_reset(devs->regmap);
> +	if (!ret)
> +		ret =3D fl2000_usb_magic(devs->regmap);
> +	if (ret) {
> +		dev_err(&interface->dev, "Cannot set the FL2000 up (%d)\n", ret);
> +		return ret;
> +	}

[Severity: Medium]
Can concurrent I2C transfers race with fl2000_reset() and
fl2000_usb_magic() here?

fl2000_i2c_init() already published the adapter via
devm_i2c_add_adapter(), so a bus consumer can run fl2000_i2c_dword()
while fl2000_reset() resets the chip and fl2000_usb_magic() writes
FL2000_VGA_I2C_SC_REG without holding adapter->bus_lock.  Since neither
call uses devs->adapter, running them before fl2000_i2c_init() would
avoid exposing the bus before the hardware is initialized.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_it66121.c b/drivers/gpu/drm/fl=
2000/fl2000_it66121.c
> new file mode 100644
> index 0000000000000..42d66f6ec2126
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_it66121.c

[ ... ]

> +struct it66121_priv {
> +	struct i2c_adapter *adapter;
> +	struct i2c_client *client;
> +	struct regmap *regmap;
> +	struct drm_bridge bridge;
> +
> +	/* The chip was reset and its HDCP engine may be holding the DDC bus */
> +	bool ddc_held;
> +
> +	struct regmap_field *irq_pending;
> +	struct regmap_field *hpd;
> +	struct regmap_field *clr_irq;
> +};

[Severity: Medium]
Does struct it66121_priv need a mutex to serialize multi-register
sequences and access to priv->ddc_held?

priv->regmap only serializes individual register transfers, and the
bridge callbacks do not share a common DRM lock.  Nonblocking atomic
commits run it66121_bridge_atomic_enable() on a worker without DRM locks,
while connector probing runs it66121_bridge_edid_read() under
mode_config.mutex:

CPU0 (connector probe)            CPU1 (commit_work)
it66121_bridge_edid_read()        it66121_bridge_atomic_enable()
  if (priv->ddc_held)               it66121_set_mode()
    it66121_release_ddc()             SW_RST =3D REF_RST | VID_RST
      SW_RST |=3D HDCP_RST              SYS_CONTROL |=3D TXCLK_OFF
      DDC_COMMAND =3D ABORT             ...
      poll DDC_STATUS  <-- races with SW_RST and TXCLK_OFF
    priv->ddc_held =3D false

The same lack of serialization lets interrupt work in
it66121_ack_interrupts() interleave with it66121_set_mode() and lets
it66121_resume() reset the chip concurrently with output polling if
suspend failed.  Adding a bridge mutex (as drivers/gpu/drm/bridge/
ite-it66121.c does) would serialize these sequences and priv->ddc_held.

> +static const struct regmap_range_cfg it66121_regmap_banks[] =3D {
> +	/*
> +	 * Do not put common registers to any range, this will lead to skipping=
 "bank" configuration
> +	 * when accessing those at addresses 0x00-0x2F.
> +	 */
> +	{
> +		.name =3D "Banks",
> +		.range_min =3D IT66121_BANK_START,
> +		.range_max =3D IT66121_BANK_END,
> +		.selector_reg =3D IT66121_SYS_CONTROL,
> +		.selector_mask =3D IT66121_SYS_BANK_MASK,
> +		.selector_shift =3D 0,
> +		.window_start =3D IT66121_BANK_START,
> +		.window_len =3D IT66121_BANK_SIZE,
> +	},
> +};
> +
> +static bool it66121_reg_volatile(struct device *dev, unsigned int reg)
> +{
> +	return IT66121_REG_VOLATILE(reg);
> +}
> +
> +static const struct regmap_config it66121_regmap_config =3D {
> +	.val_bits =3D 8, /* 8-bit register size */
> +	.reg_bits =3D 8, /* 8-bit register address space */
> +	.reg_stride =3D 1,
> +	.max_register =3D 2 * IT66121_BANK_SIZE - 1, /* 2 banks of registers */

[Severity: Low]
Do virtual addresses 0x100..0x12F overflow the 8-bit register address
width in this regmap configuration?

With range_min and window_start at 0x30 and window_len at 0x100,
_regmap_select_page() maps virtual addresses 0x100..0x12F to bank 0 with
physical addresses 0x100..0x12F, which regmap_format_8() truncates to
0x00..0x2F.  When debugfs dumps the regmap, it reads physical 0x00..0x2F
(including side-effecting IT66121_DDC_RD_FIFO) and caches them as
non-volatile entries under 0x100..0x12F.  Setting range_min and
window_start to 0, or rejecting 0x100..0x12F in readable_reg and
writeable_reg, would avoid the aliasing.

[ ... ]

> +	/* The only two sources with the same bit in both registers, and the on=
ly ones unmasked */
> +	val &=3D IT66121_INT_STATUS_1_HPD | IT66121_INT_STATUS_1_RX_SENSE;
> +	if (val) {
> +		ret =3D regmap_write(priv->regmap, IT66121_INT_CLEAR_1, val);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	/* Forced: when the bit happens to read as set, a plain update would no=
t write it */
> +	return regmap_field_force_write(priv->clr_irq, 1);
> +}

[Severity: Medium]
Can leaving IT66121_INT_CLEAR_1 and clr_irq set here cause later writes
to IT66121_SYS_CONTROL to spuriously clear pending interrupts?

IT66121_INT_CLEAR_1 (0x0C), IT66121_SYS_STATUS (0x0E), and
IT66121_SYS_CONTROL (0x0F) lie in the same 4-byte aligned dword.  Because
fl2000_i2c_xfer() implements a single-byte write by reading and writing
back the full aligned dword, every bank switch or TXCLK toggle on 0x0F in
it66121_set_mode() writes back the stale non-zero mask in 0x0C together
with clr_irq set in 0x0E, re-triggering the clear strobe and dropping
concurrent HPD or RX_SENSE interrupts.  Clearing clr_irq and
IT66121_INT_CLEAR_1 back to 0 after acknowledging would prevent that.

[ ... ]

> +	if (priv->ddc_held) {
> +		/* Not fatal: the read tells whether the bus is free */
> +		ret =3D it66121_release_ddc(priv);
> +		if (ret)
> +			dev_dbg(&priv->client->dev, "Cannot release the DDC bus (%d)\n", ret);
> +		priv->ddc_held =3D false;
> +	}
> +
> +	drm_edid =3D drm_edid_read_custom(connector, it66121_get_edid_block, pr=
iv);

[Severity: Medium]
Should priv->ddc_held stay set when both it66121_release_ddc() and the
EDID read fail?

Clearing priv->ddc_held unconditionally means that if a transient I2C
error or timeout fails the first release while the HDCP engine is still
holding the bus, later connector probes will never retry
it66121_release_ddc() and EDID reads will keep failing until replug or
resume.  Clearing priv->ddc_held only when !ret || drm_edid would allow
a retry.

[ ... ]

> +static void it66121_init_chip(struct it66121_priv *priv)
> +{
> +	/* Reset according to IT66121 manual */
> +	regmap_write_bits(priv->regmap, IT66121_SW_RST, IT66121_SW_REF_RST_HDMI=
TX,
> +			  IT66121_SW_REF_RST_HDMITX);
> +	msleep(50);

[Severity: Medium]
Should it66121_init_chip() check and propagate regmap errors instead of
returning void?

All 17 regmap writes and both 50 ms sleeps run unconditionally even if an
I2C or USB transfer fails early during attach or resume, leaving the
transmitter uninitialized with no error reported to callers.

[ ... ]

> +static void it66121_start_interrupts(struct it66121_priv *priv)
> +{
> +	regmap_write_bits(priv->regmap, IT66121_INT_MASK_1, IT66121_MASK_DDC | =
IT66121_MASK_HPD,
> +			  IT66121_MASK_DDC);
> +	it66121_ack_interrupts(&priv->bridge);
> +}

[Severity: Medium]
Can unhandled IT66121 interrupt sources remain unmasked here and lock the
interrupt line asserted?

This function only updates bits 5:2 and 0 of IT66121_INT_MASK_1, leaving
bits 7:6 and 1 of IT66121_INT_MASK_1 as well as IT66121_INT_MASK_2 and
IT66121_INT_MASK_3 untouched, and the FL2000 has no hardware reset line
for the IT66121.  Because it66121_ack_interrupts() only clears HPD and
RX_SENSE in IT66121_INT_CLEAR_1, any other unmasked source (such as
PKTGEN after it66121_set_mode() enables IT66121_HDMI_GEN_CTRL_PKT) cannot
be cleared and keeps the interrupt line asserted.  Masking all unhandled
bits in IT66121_INT_MASK_1..3 and clearing stale bits in
IT66121_INT_CLEAR_1..2 would enforce the assumption in
it66121_ack_interrupts().

> +static int it66121_bridge_attach(struct drm_bridge *bridge, struct drm_e=
ncoder *encoder,
> +				 enum drm_bridge_attach_flags flags)
> +{
> +	struct it66121_priv *priv =3D container_of(bridge, struct it66121_priv,=
 bridge);
> +
> +	/* The connector is the display driver's (drm_bridge_connector_init()) =
*/
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)) {
> +		drm_err(bridge->dev, "The IT66121 bridge does not create a connector\n=
");
> +		return -EINVAL;
> +	}
> +
> +	if (!bridge->encoder) {
> +		drm_err(bridge->dev, "Parent encoder object not found\n");
> +		return -ENODEV;
> +	}
> +
> +	it66121_init_chip(priv);
> +
> +	it66121_start_interrupts(priv);
> +
> +	drm_dbg(bridge->dev, "Bridge attached\n");
> +
> +	return 0;
> +}

[Severity: Medium]
Does it66121_bridge_attach() silently succeed when chip or interrupt
setup fails?

Both it66121_init_chip() and it66121_start_interrupts() discard their
regmap and it66121_ack_interrupts() return values, so
it66121_bridge_attach() always returns 0 to drm_bridge_attach().  If USB
or I2C communication fails during attach, the DRM device continues
registering with an uninitialized bridge and an unconfigured HPD
interrupt.

[ ... ]

> +	/* Configure AFE */
> +	ret =3D it66121_configure_afe(priv, mode->clock);
> +	if (ret) {
> +		drm_err(bridge->dev, "Cannot configure AFE (%d)\n", ret);
> +		return;
> +	}
> +
> +	/* Clear reset flags */
> +	ret =3D regmap_write_bits(priv->regmap, IT66121_SW_RST,
> +				IT66121_SW_REF_RST_HDMITX | IT66121_SW_HDMI_VID_RST, 0);

[Severity: Medium]
Is it safe to fire the AFE before clearing IT66121_SW_REF_RST_HDMITX and
IT66121_SW_HDMI_VID_RST?

it66121_configure_afe() writes 0 to IT66121_AFE_DRV_CONTROL (releasing
IT66121_AFE_RST) before returning here, while the digital TX reference
and video domains are still held in software reset.  Both
drivers/gpu/drm/bridge/ite-it66121.c and ite-it6263.c clear the software
reset bits before firing the AFE to avoid TMDS startup glitches or sink
sync failures.

[ ... ]

> +	it66121_set_mode(priv, connector, &crtc_state->mode);
> +
> +	/* Unmute AV */
> +	regmap_write(priv->regmap, IT66121_HDMI_AV_MUTE, 0);

[Severity: Medium]
Does it66121_set_mode() mishandle DVI mode and errors, and should
atomic_enable pass crtc_state->adjusted_mode instead of mode?

In DVI mode, it66121_set_mode() still builds and enables HDMI AVI
InfoFrames and general control packets instead of disabling them, and
aborts all DVI setup if drm_hdmi_avi_infoframe_from_display_mode()
returns -EINVAL (for example on a non-CEA mode with an aspect ratio above
16:9).

Because it66121_set_mode() returns void on every error (including after
asserting SW_RST and turning off TXCLK), it66121_bridge_atomic_enable()
always unmutes AV even when mode programming failed.  Finally, passing
crtc_state->mode instead of crtc_state->adjusted_mode ignores the actual
PLL clock when selecting the 80 MHz AFE threshold.

[ ... ]

> +	/*
> +	 * Not "it66121": that name would make the ite-it66121 driver, if built,
> +	 * try to bind this client and release our devres when its probe fails.
> +	 */
> +	struct i2c_board_info board_info =3D { I2C_BOARD_INFO("fl2000-it66121",=
 0) };

[ ... ]

> +	priv =3D devm_drm_bridge_alloc(&client->dev, struct it66121_priv, bridg=
e,
> +				     &it66121_bridge_funcs);

[Severity: Medium]
Why does this driver duplicate drivers/gpu/drm/bridge/ite-it66121.c and
attach devm resources to an unbound i2c_client?

The mainline ite-it66121 bridge driver already supports this chip with
DRM_BRIDGE_OP_HDMI, TMDS clock validation, and HDMI infoframe helpers,
and the commit message does not explain why it cannot be extended or
shared.

In addition, it66121_create() and it66121_regs_init() attach
devm_drm_bridge_alloc(), devm_regmap_init_i2c(), and
devm_regmap_field_alloc() to &client->dev while no driver is bound to
client->dev.  This violates the driver core devres rule in
drivers/base/dd.c:really_probe(), which logs "Resources present before
probing" and fails with -EBUSY if a driver ever tries to bind to that
device.

> diff --git a/drivers/gpu/drm/fl2000/fl2000_it66121_regs.h b/drivers/gpu/d=
rm/fl2000/fl2000_it66121_regs.h
> new file mode 100644
> index 0000000000000..de784cd71903a
> --- /dev/null
> +++ b/drivers/gpu/drm/fl2000/fl2000_it66121_regs.h

[ ... ]

> +static const struct reg_field IT66121_SYS_STATUS_irq_pending =3D REG_FIE=
LD(IT66121_SYS_STATUS, 7, 7);
> +static const struct reg_field IT66121_SYS_STATUS_hpd =3D REG_FIELD(IT661=
21_SYS_STATUS, 6, 6);
> +static const struct reg_field IT66121_SYS_STATUS_clr_irq =3D REG_FIELD(I=
T66121_SYS_STATUS, 0, 0);

[Severity: Low]
This isn't a bug, but fl2000_it66121_regs.h uses BIT(), GENMASK(), u32,
bool, and REG_FIELD() without including <linux/bits.h>, <linux/types.h>,
or <linux/regmap.h>, so it cannot be compiled standalone.  Defining
static const struct reg_field objects in a header will also trigger
-Wunused-const-variable warnings under W=3D1 if another file includes it
without using all three; moving them to fl2000_it66121.c or using
REG_FIELD() macros would avoid that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fl2000-ups=
tream-v3-0-b5988e9788c7@gmail.com?part=3D2
