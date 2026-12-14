Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1564E606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLJLjSvk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8329710E1CA;
	Mon, 14 Dec 2026 18:54:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB70A10E1CA
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:54:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4CBCA43DF9;
 Mon, 14 Dec 2026 18:54:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91351F01566;
 Mon, 14 Dec 2026 18:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797274489;
 bh=+jPlo0cJV/e+cY9HYHfnHSPmuMvbUrECF0r780aAytk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bLJLjSvkOaWgaUFAZvqP1RxVY0YMU6ECyOyMyOvlxwPBPv0Oo3dlcEd+Jm4hzV07+
 AhEYR6kT91/njwEGFFYgzY2Tcc7whp152iONfyNzErEUt5V1FINaytN12lysxrHMUK
 uECudmGlnYVVMOpbNYYquHg8n1uRbGPE4WWrt2TwqxTJPZtEEFm8f4Z1y9K726YBEe
 QBLHRa3WY2iNJZxa7GgdJDH5qqszbklKMTmPnnuE+9OtfpDGAps58nTAERtnOEGq1e
 mI5TKF/ygT8abp0XWcHjkB29y+qMg/zvoxBBYrgGJP5h80HO3bky30enSEYnuf4YQ5
 IRs/5sVHRXWzQ==
Message-ID: <sashiko-outbox-269313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS
 bridge driver
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214183334.133780-3-gianfranco.mariotti94@gmail.com>
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
 <20261214183334.133780-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:54:48 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] drm/bridge: rk628: UAF and powered race on unbind without
  drm_bridge_unplug()
- [Medium] drm/bridge: rk628: missing RK628D CDR check in
  rk628_bridge_mode_valid()
- [Medium] drm/bridge: rk628: dual-link check tests port@2 node instead
  of endpoint
- [Medium] drm/bridge: rk628: missing timing upper-bound checks in
  mode_valid()
- [Medium] drm/bridge: rk628: missing drm_mode_set_crtcinfo() in
  atomic_check()
- [Medium] drm/bridge: rk628: uninitialized data[] read on regmap_read()
  failure
- [Medium] drm/bridge: rk628: unsafe CPLL reprogramming in
  rk628_cru_set_cpll_rate()
- [Medium] drm/bridge: rk628: missing SW_Y2R_EN on RK628F in
  rk628_post_process_csc()
- [Medium] drm/bridge: rk628: missing I2CM wait in
  rk628f_hdmirx_phy_write()
- [Low] drm/bridge: rk628: OOM misreported as -ENOTSUPP in bus format
  selection
- [Low] drm/bridge: rk628: signed int overflow in
  rk628d_combrxphy_power_on()
- [Low] drm/bridge: rk628: signed left-shift UB in
  rk628_post_process_csc()
--

commit b5a3900d461e00e55f80e8f9cea0235209493cb4
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

This commit adds an atomic DRM bridge driver for the Rockchip RK628
(RK628D and RK628F) HDMI to single- or dual-link LVDS bridge, along with
its Kconfig, Makefile, and MAINTAINERS entries.

> diff --git a/drivers/gpu/drm/bridge/rockchip-rk628.c b/drivers/gpu/drm/br=
idge/rockchip-rk628.c
> new file mode 100644
> index 0000000000000..65d0cb340279c
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/rockchip-rk628.c

[ ... ]

> +static void rk628_cru_set_cpll_rate(struct rk628 *rk628, unsigned long r=
ate)
> +{

[ ... ]

> +	regmap_write(rk628->regmap, CRU_CPLL_CON1, PLL_PD(1));

[ ... ]

> +	regmap_write(rk628->regmap, CRU_CPLL_CON0,
> +		     PLL_BYPASS(0) | PLL_POSTDIV1(postdiv1) | PLL_FBDIV(fbdiv));
> +	regmap_write(rk628->regmap, CRU_CPLL_CON1,
> +		     PLL_DSMPD(dsmpd) | PLL_POSTDIV2(postdiv2) |
> +		     PLL_REFDIV(refdiv));
> +	regmap_write(rk628->regmap, CRU_CPLL_CON2, frac);
> +	regmap_write(rk628->regmap, CRU_CPLL_CON1, PLL_PD(0));

[Severity: Medium]
Is it safe to power down and reprogram CPLL while CLK_CPLL_MODE in
CRU_MODE_CON00 is still in normal PLL mode?

On RK628F, CLK_CPLL_MODE resets to 1 and rk628_cru_init() leaves it in
normal mode, so powering down CPLL here can glitch or halt CPLL-sourced
clocks (and stall I2C/APB access if pclk_logic runs on CPLL).  For the
same Rockchip PLL layout, rockchip_rk3036_pll_set_params() switches the
PLL to slow mode before changing parameters and restores normal mode only
after PLL_LOCK asserts.

In addition, regmap_write() to the non-hiword-masked CRU_CPLL_CON2
overwrites bits 31:24 instead of updating only PLL_FRAC_MASK with
regmap_update_bits().  Also, PLL_PD(1) is written before the divider
search loop, so if no divider matches, the function still programs
fbdiv =3D 0 and clears PLL_PD instead of aborting before touching hardware.

[ ... ]

> +static void rk628_combrxphy_sample_edge(struct rk628 *rk628, u32 cdr_mod=
e,
> +					u32 frame_pixels)
> +{
> +	u32 round_max_zero[COMBRX_MAX_CHANNEL][COMBRX_MAX_ROUND] =3D { };
> +	u32 round_max_val[COMBRX_MAX_CHANNEL][COMBRX_MAX_ROUND] =3D { };
> +	u32 data[COMBRX_MAX_DATA_NUM], data_in[COMBRX_MAX_DATA_NUM];

[ ... ]

> +			for (i =3D 0; i < COMBRX_MAX_DATA_NUM; i++)
> +				regmap_read(rk628->regmap,
> +					    COMBRX_REG(0x6740 + i * 4),
> +					    &data[i]);
> +
> +			rk628_combrxphy_reorder_round(data, data_in);

[Severity: Medium]
Can this read uninitialized stack memory from data[] if regmap_read()
fails?

regmap_read() leaves its output untouched on an I2C transfer error, and
unlike other regmap_read() outputs in this driver, data[] is not
zero-initialized.  An unchecked failure feeds uninitialized stack bytes
into rk628_combrxphy_reorder_round() and equalizer gain selection.

[ ... ]

> +static int rk628d_combrxphy_power_on(struct rk628 *rk628)
> +{
> +	u32 cdr_mode, cdr_data, cdr_min, cdr_max, pll_man, tmds_kbps;
> +	unsigned int val =3D 0, data_a =3D 0, data_b =3D 0;
> +	u32 frame_pixels =3D rk628->src_mode.htotal * rk628->src_mode.vtotal;

[Severity: Low]
Can rk628->src_mode.htotal * rk628->src_mode.vtotal overflow a signed int?

Both fields are u16, so C integer promotion widens them to signed 32-bit
int before multiplication.  Because rk628_bridge_mode_valid() does not cap
htotal or vtotal and rk628_bridge_atomic_check() returns early on an exact
CDR clock match, a custom userspace mode with htotal * vtotal > INT_MAX
causes signed integer overflow (which traps under
CONFIG_UBSAN_INTEGER_WRAP).  Casting one operand to u32 avoids the signed
overflow.

[ ... ]

> +static void rk628f_hdmirx_phy_write(struct rk628 *rk628, u32 offset, u32=
 val)
> +{
> +	regmap_write(rk628->regmap, HDMI_RX_I2CM_PHYG3_ADDRESS, offset);
> +	regmap_write(rk628->regmap, HDMI_RX_I2CM_PHYG3_DATAO, val);
> +	regmap_write(rk628->regmap, HDMI_RX_I2CM_PHYG3_OPERATION, 1);
> +}

[ ... ]

> +	rk628f_hdmirx_phy_write(rk628, 0x0e, 0x0008);
> +
> +	regmap_write(rk628->regmap, GRF_SW_HDMIRXPHY_CRTL, 0x14);
> +}

[Severity: Medium]
Does rk628f_hdmirx_phy_write() need to wait for the internal I2CM transfer
to complete before returning?

Writing 1 to HDMI_RX_I2CM_PHYG3_OPERATION starts an asynchronous I2C
master transaction to the Gen3 PHY.  Without polling for completion (as
dw_hdmi_phy_i2c_write() does), back-to-back calls or the immediate
GRF_SW_HDMIRXPHY_CRTL write in rk628f_hdmirx_phy_power_on() can overtake
an in-flight transfer on a fast host I2C bus and leave the HDMI RX PHY
misconfigured.

[ ... ]

> +static void rk628_post_process_csc(struct rk628 *rk628)
> +{

[ ... ]

> +	static const s16 y2r_bt709[3][3] =3D {
> +		{ 1196,    0, 1841 },
> +		{ 1196, -219, -547 },
> +		{ 1196, 2169,    0 },
> +	};

[ ... ]

> +	regmap_write(rk628->regmap, GRF_CSC_MATRIX_COE12_COE11,
> +		     ((u16)y2r_bt709[1][2] << 16) | (u16)y2r_bt709[1][1]);

[Severity: Low]
Does ((u16)y2r_bt709[1][2] << 16) cause signed left-shift undefined
behavior?

y2r_bt709[1][2] is -547, so (u16)y2r_bt709[1][2] is 0xfddd with bit 15
set.  It promotes to signed int before shifting left by 16, shifting a 1
into bit 31 and triggering CONFIG_UBSAN_SHIFT on RK628F whenever YCbCr
input is enabled.  Casting to (u32)(u16)... before shifting fixes this.

[ ... ]

> +	regmap_write(rk628->regmap, GRF_CSC_CTRL_CON,
> +		     SW_Y2R_MODE(0) | SW_FROM_CSC_MATRIX_EN(1));
> +}

[Severity: Medium]
Should the RK628F YCbCr path also set SW_Y2R_EN(1) and clear SW_R2Y_EN(0)
in GRF_CSC_CTRL_CON?

GRF_CSC_CTRL_CON is hiword-masked, and the RGB path in this function
explicitly clears SW_R2Y_EN(0), SW_Y2R_EN(0), and SW_FROM_CSC_MATRIX_EN(0).
Because this write omits bits 0 and 4, SW_Y2R_EN remains 0 after reset or
after an RGB mode, which can leave YCbCr-to-RGB conversion bypassed and
produce wrong colors on LVDS output.

[ ... ]

> +static enum drm_mode_status
> +rk628_bridge_mode_valid(struct drm_bridge *bridge,
> +			const struct drm_display_info *info,
> +			const struct drm_display_mode *mode)
> +{
> +	struct rk628 *rk628 =3D bridge_to_rk628(bridge);
> +	unsigned int max_lvds_clk =3D (rk628->lvds_link_type =3D=3D LVDS_SINGLE=
_LINK) ?
> +				    RK628_MAX_LVDS_LINK_CLK_KHZ :
> +				    2 * RK628_MAX_LVDS_LINK_CLK_KHZ;
> +
> +	if (mode->flags & (DRM_MODE_FLAG_INTERLACE | DRM_MODE_FLAG_DBLCLK))
> +		return MODE_BAD;
> +
> +	if (mode->hdisplay < 2 || mode->vdisplay < 2)
> +		return MODE_BAD;

[Severity: Medium]
Should rk628_bridge_mode_valid() reject modes whose sync widths or totals
exceed the scaler timing register field widths?

In rk628_post_process_enable(), DSP_HS_END and DSP_VS_END are 8-bit fields
(max 255) and DSP_HTOTAL, DSP_VTOTAL, active coordinates, and SW_HRES are
13-bit fields (max 8191).  Without upper-bound checks here, a custom mode
or panel timing with wider sync pulses or totals passes validation and
FIELD_PREP() silently truncates the upper bits, programming broken
timings.

> +	if (mode->clock < RK628_MIN_HDMI_CLK_KHZ)
> +		return MODE_CLOCK_LOW;
> +
> +	if (mode->clock > min(RK628_MAX_HDMI_CLK_KHZ, max_lvds_clk))
> +		return MODE_CLOCK_HIGH;
> +
> +	return MODE_OK;
> +}

[Severity: Medium]
Can rk628_bridge_mode_valid() advertise modes on RK628D that
rk628_bridge_atomic_check() will always reject?

On RK628D, rk628_bridge_atomic_check() rejects any mode whose clock is not
within 0.5% of an entry in rk628d_cdr_rates_khz[] and cannot reach a
higher CDR rate with new_htotal <=3D 4094.  For example, a dual-link mode at
165000 kHz with htotal =3D 2300 passes mode_valid() as MODE_OK, then fails
atomic_check() with -EINVAL because scaling to 297000 kHz requires
htotal =3D 4140.  Checking the RK628D CDR constraint in mode_valid() keeps
mode probing and atomic commit consistent.

[ ... ]

> +	*num_input_fmts =3D 0;
> +
> +	switch (output_fmt) {
> +	case MEDIA_BUS_FMT_RGB888_1X7X4_SPWG:
> +	case MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA:
> +	case MEDIA_BUS_FMT_RGB666_1X7X3_SPWG:
> +	case MEDIA_BUS_FMT_FIXED:
> +		break;
> +	default:
> +		return NULL;
> +	}
> +
> +	input_fmts =3D kmalloc_objs(*input_fmts, 2);
> +	if (!input_fmts)
> +		return NULL;
> +
> +	input_fmts[0] =3D MEDIA_BUS_FMT_RGB888_1X24;
> +	input_fmts[1] =3D MEDIA_BUS_FMT_YUV8_1X24;
> +	*num_input_fmts =3D 2;

[Severity: Low]
Will a kmalloc_objs() failure here be misreported as -ENOTSUPP instead of
-ENOMEM?

In drivers/gpu/drm/drm_bridge.c:select_bus_fmt_recursive(), the core
checks !num_in_bus_fmts before !in_bus_fmts:

drivers/gpu/drm/drm_bridge.c:select_bus_fmt_recursive() {
	...
	if (!num_in_bus_fmts)
		return -ENOTSUPP;
	else if (!in_bus_fmts)
		return -ENOMEM;
	...
}

Returning NULL while *num_input_fmts is still 0 causes format negotiation
to keep trying fallback formats instead of aborting with -ENOMEM.
Setting *num_input_fmts =3D 2 before calling kmalloc_objs() avoids this.

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(rk628d_cdr_rates_khz); i++) {
> +		u32 r =3D rk628d_cdr_rates_khz[i];
> +
> +		if (abs((long)adj->clock - (long)r) <=3D adj->clock * 5 / 1000) {
> +			adj->clock =3D r;
> +			return 0;
> +		}
> +	}
> +
> +	for (i =3D 0; i < ARRAY_SIZE(rk628d_cdr_rates_khz); i++) {
> +		u32 r =3D rk628d_cdr_rates_khz[i];
> +		u32 new_htotal, extra_hblank;
> +
> +		if (r < (u32)adj->clock)
> +			continue;
> +
> +		new_htotal =3D ALIGN(DIV_ROUND_CLOSEST_ULL((u64)r * adj->htotal,
> +							 adj->clock), 2);
> +		if (new_htotal > 4094 || new_htotal < adj->htotal)
> +			continue;
> +
> +		extra_hblank =3D new_htotal - adj->htotal;
> +		adj->clock =3D r;
> +		adj->hsync_start +=3D extra_hblank / 2;
> +		adj->hsync_end +=3D extra_hblank / 2;
> +		adj->htotal =3D new_htotal;
> +		adj->flags &=3D ~(DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC);
> +		adj->flags |=3D DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC;
> +		return 0;
> +	}

[Severity: Medium]
Should rk628_bridge_atomic_check() call drm_mode_set_crtcinfo(adj, 0)
after modifying adj->clock and the horizontal timings?

drm_atomic_helper.c:mode_fixup() copies mode (including its pre-populated
crtc_* fields) into adjusted_mode before calling the bridge chain and
never recalculates crtc_* afterward.  Leaving adj->crtc_clock and
adj->crtc_htotal stale corrupts vblank timestamping in
drm_calc_timestamping_constants() and breaks upstream CRTC drivers that
program hardware from adjusted_mode.crtc_* (for example
dcss_crtc_atomic_enable(), which pairs the new htotal with the stale
crtc_clock).

[ ... ]

> +	struct device_node *port2 __free(device_node) =3D
> +		of_graph_get_port_by_id(dev->of_node, 2);
> +	if (port2) {
> +		dual_order =3D drm_of_lvds_get_dual_link_pixel_order(port1, port2);
> +		if (dual_order < 0)
> +			return dev_err_probe(dev, dual_order,
> +					     "invalid dual-link LVDS port configuration\n");

[Severity: Medium]
Can this fail probe with -EPIPE on a single-link LVDS board whose DT
contains an empty port@2 node (for example inherited from a shared .dtsi)?

Ports 0, 3, and 4 are checked via of_graph_get_endpoint_by_regs(), and ep2
is already looked up just above, but here if (port2) triggers even when
port@2 has no child endpoint.  drm_of_lvds_get_remote_pixels_type() then
returns -EPIPE instead of letting the driver select LVDS_SINGLE_LINK.

[ ... ]

> +	ret =3D rk628_power_on(rk628);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_add_action_or_reset(dev, rk628_power_off_action, rk628);
> +	if (ret)
> +		return ret;

[ ... ]

> +	return devm_drm_bridge_add(dev, &rk628->bridge);
> +}

[Severity: High]
Can unbinding the I2C device while the bridge is attached cause a
use-after-free of regmap and the other devm-managed resources?

struct rk628 is allocated via devm_drm_bridge_alloc(), so it stays alive
while attached to an encoder after I2C unbind.  However, regmap, supplies,
ref_clk, reset_gpio, and rk628_power_off_action() are tied to the I2C
device devres.  devm_drm_bridge_add() only calls drm_bridge_remove() on
unbind rather than drm_bridge_unplug(), and the atomic bridge callbacks do
not guard hardware access with drm_bridge_enter()/drm_bridge_exit():

CPU0                                    CPU1
rk628_bridge_atomic_enable()
  rk628_hdmirx_enable()
    msleep(30)
                                        i2c unbind
                                          devres_release_all()
                                            drm_bridge_remove()
                                            rk628_power_off_action()
                                            devm_regmap_release()
    regmap_read(rk628->regmap, ...)
      <-- use-after-free

Any subsequent atomic_pre_enable(), atomic_disable(), or
atomic_post_disable() after unbind will also dereference freed devm
pointers.  In addition, rk628->powered is read and updated across sleeping
calls in rk628_power_on()/rk628_power_off() without synchronization
against rk628_power_off_action(), which can double-disable or leave
enabled regulators and ref_clk when devres frees them.

Wrapping hardware-accessing bridge callbacks in
drm_bridge_enter()/drm_bridge_exit(), registering with drm_bridge_add(),
and calling drm_bridge_unplug() in an i2c_driver.remove() callback would
drain active callbacks before devres releases the device resources.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214183334.1337=
80-1-gianfranco.mariotti94@gmail.com?part=3D2
