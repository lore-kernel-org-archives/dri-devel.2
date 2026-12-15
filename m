Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B1C606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IoKDmZAz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5362010E486;
	Tue, 15 Dec 2026 06:30:23 +0000 (UTC)
Received: from mail-m128145.netease.com (mail-m128145.netease.com
 [103.209.128.145])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54CF910F58E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:30:16 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70f5c617a;
 Tue, 15 Dec 2026 14:30:12 +0800 (GMT+08:00)
Message-ID: <a6e2b934-02bd-4591-9dfb-5c1387b73fbd@rock-chips.com>
Date: Tue, 15 Dec 2026 14:30:12 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Heiko Stuebner <heiko@sntech.de>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
 <20261214183334.133780-3-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261214183334.133780-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27864f70503a7kunm58be42b57cf5dc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkoaVhgYGB1ISkJITh8aTVYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
 b=IoKDmZAzfqWAkiYo8VQ7WiwDD2AYCUNyBjHTlIDA9aqjHNELZ4u5pZ+ObLKz33+dptttP8XVBqWxGC9Dc8wyU18kXyx4e4DsbRMV0rWqU6K4/Vz4zAgFCOekUZfvSGTIAdiMEVO1JsB3bXNNqa1LqrO/NsAzP9tbR2b/jWsUgyU=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=P8kIDm3zbCsbnC30rxLYasjos8fcB8+IwaKBeqndQ2A=;
 h=date:mime-version:subject:message-id:from;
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/15/2026 2:33 AM, Gianfranco Mariotti wrote:
> Add an atomic DRM bridge driver for the Rockchip RK628 (RK628D and
> RK628F) video interface bridge. While the RK628 hardware integrates
> multiple input/output blocks, this initial driver implements the HDMI RX
> (port@0) to single- or dual-link LVDS TX (port@1, port@2) pipeline and
> explicitly rejects unsupported port configurations during DT parsing.
> 
> Note that the RK628 HDMI receiver requires true HDMI TMDS framing
> (preambles and guard bands) to lock symbol alignment and color depth;
> raw DVI signalling from the upstream transmitter is not supported.
> 
> The driver supports:
> - Atomic DRM bridge chain integration (DRM_BRIDGE_ATTACH_NO_CONNECTOR)
> - Single-link and dual-link LVDS output (odd/even or even/odd pixel
>   ordering via drm_of_lvds_get_dual_link_pixel_order()) with bus format
>   negotiation for VESA 24-bit, JEIDA 24-bit, and JEIDA/SPWG 18-bit panels
> - HDMI 1.4/2.0 RX PHY adaptive equalization and CDR lock (COMBRXPHY on
>   RK628D and Synopsys HDMI 2.0 RX PHY on RK628F), including automatic
>   horizontal-blanking expansion in .atomic_check when the panel pixel
>   clock is not in RK628D's fixed auto-CDR table
> - Internal CRU fractional clock generation, post-processor timing
>   retiming/scaling, YCbCr-to-RGB BT.709 CSC, and COMBTXPHY LVDS link
>   bring-up
> 
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
> Changes in v2:
> - Drop redundant <linux/mod_devicetable.h> include (Uwe Kleine-Koenig).
> - Document the RK628D GPLL/CPLL/pclk_logic bring-up sequence in
>   rk628_cru_init() (Chaoyi Chen).
> - Check regmap_read_poll_timeout() return value and log an error on CPLL
>   lock timeout in rk628_cru_set_cpll_rate() (Chaoyi Chen).
> - Clarify RK628F 13-bit signed Q3.10 CSC coefficients comment in
>   rk628_post_process_csc() (Chaoyi Chen).
> - Switch rk628_parse_dt() to scoped __free(device_node) cleanup (Chaoyi
>   Chen).
> - Add missing 1 ms settle delay after switching CPLL to normal mode in
>   rk628_cru_init() and align RK628F y2r_bt709_dc[] rounding with
>   rockchip_calc_post_csc(), spotted while cross-checking Rockchip's
>   reference driver.
> - Add clarifying comments for RK628F CRU_MODE_CON00 reset defaults,
>   COMBRXPHY channel alignment, Q2.14 bilinear downscale mode 0, and
>   unhalved sclk_vop COMBTXPHY PLL reference scaling in dual-link LVDS
>   mode.
> 
>  MAINTAINERS                             |    1 +
>  drivers/gpu/drm/bridge/Kconfig          |   16 +
>  drivers/gpu/drm/bridge/Makefile         |    1 +
>  drivers/gpu/drm/bridge/rockchip-rk628.c | 1938 +++++++++++++++++++++++
>  4 files changed, 1956 insertions(+)
>  create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c
> 

[...]

> +
> +static int rk628_power_on(struct rk628 *rk628)
> +{
> +	int ret;
> +
> +	if (rk628->powered)
> +		return 0;
> +
> +	ret = clk_prepare_enable(rk628->ref_clk);
> +	if (ret) {
> +		dev_err(rk628->dev, "failed to enable reference clock: %d\n",
> +			ret);
> +		return ret;
> +	}
> +
> +	ret = regulator_bulk_enable(ARRAY_SIZE(rk628->supplies),
> +				    rk628->supplies);
> +	if (ret) {
> +		dev_err(rk628->dev, "failed to enable power supplies: %d\n",
> +			ret);
> +		clk_disable_unprepare(rk628->ref_clk);
> +		return ret;
> +	}
> +
> +	usleep_range(10000, 11000);
> +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> +	usleep_range(10000, 11000);
> +	gpiod_set_value_cansleep(rk628->reset_gpio, 1);
> +	usleep_range(10000, 11000);
> +	gpiod_set_value_cansleep(rk628->reset_gpio, 0);
> +	usleep_range(10000, 11000);
> +

Wrap this code with if (r628->reset_gpio) {}

> +	rk628->powered = true;
> +
> +	return 0;
> +}
> +
> +static void rk628_power_off(struct rk628 *rk628)
> +{
> +	if (!rk628->powered)
> +		return;
> +
> +	gpiod_set_value_cansleep(rk628->reset_gpio, 1);
> +	regulator_bulk_disable(ARRAY_SIZE(rk628->supplies), rk628->supplies);
> +	clk_disable_unprepare(rk628->ref_clk);
> +
> +	rk628->powered = false;
> +}
> +
> +static void rk628_power_off_action(void *data)
> +{
> +	rk628_power_off(data);
> +}
> +
> +static void rk628_hdmirx_hpd_ctrl(struct rk628 *rk628, bool assert_hpd)
> +{
> +	/* Configure GPIO1_B0 (offset 8) as output and drive HPD level */
> +	regmap_write(rk628->regmap, GRF_GPIO1AB_SEL_CON,
> +		     RK628_HIWORD_UPDATE(0, 8, 8));
> +	regmap_write(rk628->regmap, RK628_GPIO1_BASE + GPIO_SWPORT_DR_L,
> +		     RK628_HIWORD_UPDATE(assert_hpd ? 1 : 0, 8, 8));
> +	regmap_write(rk628->regmap, RK628_GPIO1_BASE + GPIO_SWPORT_DDR_L,
> +		     RK628_HIWORD_UPDATE(1, 8, 8));
> +}
> +
> +static void rk628_pwr_consumption_init(struct rk628 *rk628)
> +{
> +	u32 mask, val;
> +
> +	/* Set unused RGB/BT.1120 pins to GPIO input with pull-down */
> +	regmap_write(rk628->regmap, GRF_GPIO2AB_SEL_CON, 0xffff0000);
> +	regmap_write(rk628->regmap, GRF_GPIO2C_SEL_CON, 0xffff0000);
> +	regmap_write(rk628->regmap, GRF_GPIO3AB_SEL_CON, 0x010b0000);
> +	regmap_write(rk628->regmap, GRF_GPIO2C_P_CON, 0x003f0015);
> +	regmap_write(rk628->regmap, GRF_GPIO3A_P_CON, 0x00cc0044);
> +
> +	if (rk628->version == RK628F_VERSION) {
> +		mask = SW_HDMITX_EN_MASK;
> +		val = SW_HDMITX_EN(1);
> +	} else {
> +		mask = SW_OUTPUT_MODE_MASK;
> +		val = SW_OUTPUT_MODE(OUTPUT_MODE_HDMI);
> +	}
> +
> +	/* Power down unused HDMI TX PHY clock/data channels and bandgap */
> +	regmap_update_bits(rk628->regmap, GRF_SYSTEM_CON0, mask, val);
> +	regmap_write(rk628->regmap, HDMI_PHY_SYS_CTL, 0x17);
> +	regmap_write(rk628->regmap, HDMI_PHY_CHG_PWR, 0x00);
> +	regmap_update_bits(rk628->regmap, GRF_SYSTEM_CON0, mask, 0);
> +}
> +
> +static void rk628_cru_init(struct rk628 *rk628)
> +{
> +	unsigned int val = 0;
> +	bool mcu_mode;
> +
> +	regmap_read(rk628->regmap, GRF_SYSTEM_STATUS0, &val);
> +	mcu_mode = !(val & I2C_ONLY_FLAG);

The mcu_mode is very likely 0? In this case, no additional read is needed.

> +	/*
> +	 * Unlike RK628D (which resets with CPLL and GPLL in 24 MHz slow mode),
> +	 * RK628F resets with CLK_CPLL_MODE (bit 0) and CLK_GPLL_MODE (bit 2)
> +	 * already in normal PLL mode (1), while only APLL (bit 4) resets to
> +	 * slow mode (0). RK628_HIWORD_UPDATE(1, 4, 4) switches bit 4 via its
> +	 * high-word write mask (BIT(20)) without clearing bits 0 and 2.
> +	 */
> +	if (mcu_mode || rk628->version >= RK628F_VERSION) {
> +		regmap_write(rk628->regmap, CRU_MODE_CON00,
> +			     RK628_HIWORD_UPDATE(1, 4, 4));
> +		return;
> +	}
> +
> +	/*
> +	 * On RK628D in I2C-only mode, ping-pong pclk_logic between GPLL and
> +	 * CPLL while ramping both PLLs from slow mode so I2C register access
> +	 * remains clocked without glitching:
> +	 * 1. Stage GPLL at ~99 MHz, switch GPLL to normal mode, and move
> +	 *    pclk_logic onto GPLL / 4.
> +	 * 2. Stage CPLL at ~400 MHz, switch CPLL to normal mode, and move
> +	 *    pclk_logic onto CPLL / 12.
> +	 * 3. Program GPLL to 983.04 MHz, move pclk_logic onto GPLL / 12,
> +	 *    program CPLL to 1188 MHz, and park pclk_logic on CPLL / 12
> +	 *    (99 MHz).
> +	 */
> +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff701d);
> +	usleep_range(1000, 1500);
> +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0004);
> +	usleep_range(1000, 1500);
> +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0080);
> +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0083);
> +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff3063);
> +	usleep_range(1000, 1500);
> +	regmap_write(rk628->regmap, CRU_MODE_CON00, 0xffff0005);
> +	usleep_range(1000, 1500);
> +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff0003);
> +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> +	regmap_write(rk628->regmap, CRU_GPLL_CON0, 0xffff1028);
> +	usleep_range(1000, 1500);
> +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff008b);
> +	regmap_write(rk628->regmap, CRU_CPLL_CON0, 0xffff1063);
> +	usleep_range(1000, 1500);
> +	regmap_write(rk628->regmap, CRU_CLKSEL_CON00, 0x00ff000b);
> +}
> +
> +

[...]


> +}
> +
> +/* --- LVDS TX & COMBTXPHY --- */
> +
> +static void rk628_lvds_enable(struct rk628 *rk628,
> +			      const struct drm_bridge_state *bridge_state)
> +{
> +	bool data_mirror = !!(bridge_state->output_bus_cfg.flags &
> +			      DRM_BUS_FLAG_DATA_LSB_TO_MSB);
> +	u32 rate_khz = rk628->dst_mode.clock * 7U;
> +	enum rk628_lvds_format lvds_fmt;
> +	u32 rate_div, mask, val, phy_mod;
> +	unsigned int status = 0;
> +	int ret;
> +
> +	switch (bridge_state->output_bus_cfg.format) {
> +	case MEDIA_BUS_FMT_RGB888_1X7X4_JEIDA:
> +		lvds_fmt = LVDS_FORMAT_JEIDA_24BIT;
> +		break;
> +	case MEDIA_BUS_FMT_RGB666_1X7X3_SPWG:
> +		lvds_fmt = LVDS_FORMAT_JEIDA_18BIT;
> +		break;
> +	case MEDIA_BUS_FMT_RGB888_1X7X4_SPWG:
> +	default:
> +		lvds_fmt = LVDS_FORMAT_VESA_24BIT;
> +		break;
> +	}
> +
> +	if (rk628->version == RK628F_VERSION) {
> +		mask = SW_OUTPUT_COMBTX_MODE_MASK;
> +		val = SW_OUTPUT_COMBTX_MODE(OUTPUT_MODE_LVDS);
> +	} else {
> +		mask = SW_OUTPUT_MODE_MASK;
> +		val = SW_OUTPUT_MODE(OUTPUT_MODE_LVDS);
> +	}
> +	regmap_update_bits(rk628->regmap, GRF_SYSTEM_CON0, mask, val);
> +
> +	switch (rk628->lvds_link_type) {
> +	case LVDS_DUAL_LINK_ODD_EVEN_PIXELS:
> +		val = SW_LVDS_CON_CHASEL(1) | SW_LVDS_CON_STARTSEL(0) |
> +		      SW_LVDS_CON_DUAL_SEL(0);
> +		phy_mod = SW_MODULEA_EN | SW_MODULEB_EN;
> +		break;
> +	case LVDS_DUAL_LINK_EVEN_ODD_PIXELS:
> +		val = SW_LVDS_CON_CHASEL(1) | SW_LVDS_CON_STARTSEL(1) |
> +		      SW_LVDS_CON_DUAL_SEL(0);
> +		phy_mod = SW_MODULEA_EN | SW_MODULEB_EN;
> +		break;
> +	case LVDS_SINGLE_LINK:
> +	default:
> +		val = SW_LVDS_CON_CHASEL(0) | SW_LVDS_CON_STARTSEL(0) |
> +		      SW_LVDS_CON_DUAL_SEL(0);
> +		phy_mod = SW_MODULEA_EN;
> +		break;
> +	}
> +
> +	val |= SW_LVDS_CON_SELECT(lvds_fmt) |
> +	       SW_LVDS_CON_MSBSEL(data_mirror ? 1 : 0) |
> +	       SW_LVDS_CON_CLKINV(0);
> +	regmap_write(rk628->regmap, GRF_LVDS_TX_CON, val);
> +
> +	/* Power down TX PHY while configuring PLL */
> +	regmap_update_bits(rk628->regmap, COMBTXPHY_CON0,
> +			   SW_TX_IDLE_MASK | SW_TX_PD_MASK | SW_PD_PLL_MASK,
> +			   SW_TX_IDLE(0x3ff) | SW_TX_PD(0x3ff) | SW_PD_PLL);
> +
> +	regmap_update_bits(rk628->regmap, GRF_POST_PROC_CON,
> +			   SW_TXPHY_REFCLK_SEL_MASK, SW_TXPHY_REFCLK_SEL(1));
> +
> +	val = (rk628->version == RK628F_VERSION) ?
> +	      TX_COM_VOLT_ADJ(3) : TX_COM_VOLT_ADJ(0);
> +	regmap_update_bits(rk628->regmap, COMBTXPHY_CON7,
> +			   SW_TX_RTERM_MASK | SW_TX_MODE_MASK |
> +			   BYPASS_095V_LDO_MASK | TX_COM_VOLT_ADJ_MASK,
> +			   SW_TX_RTERM(6) | SW_TX_MODE(3) |
> +			   BYPASS_095V_LDO(1) | val);
> +
> +	regmap_write(rk628->regmap, COMBTXPHY_CON10, TX7_CKDRV_EN | TX2_CKDRV_EN);
> +	regmap_update_bits(rk628->regmap, COMBTXPHY_CON0,
> +			   SW_BUS_WIDTH_MASK | SW_GVI_LVDS_EN_MASK |
> +			   SW_MIPI_DSI_EN_MASK | SW_MODULEA_EN_MASK |
> +			   SW_MODULEB_EN_MASK,
> +			   SW_BUS_WIDTH_7BIT | SW_GVI_LVDS_EN | phy_mod);
> +
> +	/*
> +	 * SW_TXPHY_REFCLK_SEL(1) feeds the unhalved pixel clock (sclk_vop =
> +	 * dst_mode.clock) to COMBTXPHY with fixed SW_REF_DIV(0) (ref_div = 1)
> +	 * and SW_PLL_FB_DIV(14) (fb_div = 14). Even in dual-link LVDS mode
> +	 * (where the PHY splits odd/even pixels across Module A and Module B),
> +	 * the PLL VCO locks against the full sclk_vop reference, so rate_div
> +	 * must be selected from dst_mode.clock * 7 rather than halved.
> +	 */
> +	if (rate_khz < 500000U)
> +		rate_div = 4;
> +	else if (rate_khz < 1000000U)
> +		rate_div = 2;
> +	else
> +		rate_div = 1;
> +
> +	regmap_write(rk628->regmap, COMBTXPHY_CON5,
> +		     SW_REF_DIV(0) | SW_PLL_FB_DIV(14) |
> +		     SW_PLL_FRAC_DIV(0) | SW_RATE(rate_div / 2));
> +
> +	regmap_update_bits(rk628->regmap, COMBTXPHY_CON0, SW_PD_PLL_MASK, 0);
> +
> +	ret = regmap_read_poll_timeout(rk628->regmap, GRF_DPHY0_STATUS, status,
> +				       status & DPHY_PHYLOCK, 50, 2000);
> +	if (ret)
> +		dev_err(rk628->dev, "COMBTXPHY LVDS PLL failed to lock\n");
> +
> +	usleep_range(100, 200);
> +	regmap_update_bits(rk628->regmap, COMBTXPHY_CON0,
> +			   SW_TX_IDLE_MASK | SW_TX_PD_MASK, 0);
> +}
> +
> +static void rk628_lvds_disable(struct rk628 *rk628)
> +{
> +	regmap_update_bits(rk628->regmap, COMBTXPHY_CON0,
> +			   SW_TX_IDLE_MASK | SW_TX_PD_MASK | SW_PD_PLL_MASK |
> +			   SW_MODULEB_EN_MASK | SW_MODULEA_EN_MASK,
> +			   SW_TX_IDLE(0x3ff) | SW_TX_PD(0x3ff) | SW_PD_PLL);
> +}
> +
> +/* --- DRM Bridge Callbacks --- */
> +
> +static int rk628_bridge_attach(struct drm_bridge *bridge,
> +			       struct drm_encoder *encoder,
> +			       enum drm_bridge_attach_flags flags)
> +{
> +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> +
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR)) {
> +		dev_err(rk628->dev, "connector creation is not supported\n");
> +		return -EINVAL;
> +	}
> +
> +	return drm_bridge_attach(encoder, rk628->bridge.next_bridge,
> +				 bridge, flags);
> +}
> +
> +static enum drm_mode_status
> +rk628_bridge_mode_valid(struct drm_bridge *bridge,
> +			const struct drm_display_info *info,
> +			const struct drm_display_mode *mode)
> +{
> +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> +	unsigned int max_lvds_clk = (rk628->lvds_link_type == LVDS_SINGLE_LINK) ?
> +				    RK628_MAX_LVDS_LINK_CLK_KHZ :
> +				    2 * RK628_MAX_LVDS_LINK_CLK_KHZ;
> +
> +	if (mode->flags & (DRM_MODE_FLAG_INTERLACE | DRM_MODE_FLAG_DBLCLK))
> +		return MODE_BAD;
> +
> +	if (mode->hdisplay < 2 || mode->vdisplay < 2)
> +		return MODE_BAD;
> +
> +	if (mode->clock < RK628_MIN_HDMI_CLK_KHZ)
> +		return MODE_CLOCK_LOW;
> +
> +	if (mode->clock > min(RK628_MAX_HDMI_CLK_KHZ, max_lvds_clk))
> +		return MODE_CLOCK_HIGH;
> +
> +	return MODE_OK;
> +}
> +
> +static u32 *
> +rk628_bridge_atomic_get_input_bus_fmts(struct drm_bridge *bridge,
> +				       struct drm_bridge_state *bridge_state,
> +				       struct drm_crtc_state *crtc_state,
> +				       struct drm_connector_state *conn_state,
> +				       u32 output_fmt,
> +				       unsigned int *num_input_fmts)
> +{
> +	u32 *input_fmts;
> +
> +	*num_input_fmts = 0;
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
> +	input_fmts = kmalloc_objs(*input_fmts, 2);
> +	if (!input_fmts)
> +		return NULL;
> +
> +	input_fmts[0] = MEDIA_BUS_FMT_RGB888_1X24;
> +	input_fmts[1] = MEDIA_BUS_FMT_YUV8_1X24;
> +	*num_input_fmts = 2;
> +
> +	return input_fmts;
> +}
> +
> +static int rk628_bridge_atomic_check(struct drm_bridge *bridge,
> +				     struct drm_bridge_state *bridge_state,
> +				     struct drm_crtc_state *crtc_state,
> +				     struct drm_connector_state *conn_state)
> +{
> +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> +	struct drm_display_mode *adj = &crtc_state->adjusted_mode;
> +	unsigned int i;
> +
> +	if (rk628->version != RK628D_VERSION)
> +		return 0;
> +
> +	if (adj->clock <= 0)
> +		return -EINVAL;
> +

Do we really need this check? It seems no one does that.

> +	/*
> +	 * RK628D COMBRXPHY auto-CDR only locks to the discrete TMDS frequencies
> +	 * in rk628d_cdr_rates_khz[]. Match an exact CDR rate when within 0.5%;
> +	 * otherwise expand horizontal blanking to reach the next supported CDR
> +	 * rate while preserving the vertical refresh rate.
> +	 */
> +	for (i = 0; i < ARRAY_SIZE(rk628d_cdr_rates_khz); i++) {
> +		u32 r = rk628d_cdr_rates_khz[i];
> +
> +		if (abs((long)adj->clock - (long)r) <= adj->clock * 5 / 1000) {
> +			adj->clock = r;
> +			return 0;
> +		}
> +	}
> +
> +	for (i = 0; i < ARRAY_SIZE(rk628d_cdr_rates_khz); i++) {
> +		u32 r = rk628d_cdr_rates_khz[i];
> +		u32 new_htotal, extra_hblank;
> +
> +		if (r < (u32)adj->clock)
> +			continue;
> +
> +		new_htotal = ALIGN(DIV_ROUND_CLOSEST_ULL((u64)r * adj->htotal,
> +							 adj->clock), 2);
> +		if (new_htotal > 4094 || new_htotal < adj->htotal)
> +			continue;
> +
> +		extra_hblank = new_htotal - adj->htotal;
> +		adj->clock = r;
> +		adj->hsync_start += extra_hblank / 2;
> +		adj->hsync_end += extra_hblank / 2;
> +		adj->htotal = new_htotal;
> +		adj->flags &= ~(DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC);
> +		adj->flags |= DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC;
> +		return 0;
> +	}
> +
> +	return -EINVAL;
> +}
> +
> +static const struct drm_crtc_state *
> +rk628_get_crtc_state(struct drm_bridge *bridge,
> +		     const struct drm_atomic_commit *state)
> +{
> +	const struct drm_connector_state *conn_state;
> +	struct drm_connector *connector;
> +
> +	connector = drm_atomic_get_new_connector_for_encoder(state,
> +							     bridge->encoder);
> +	if (!connector)
> +		return NULL;
> +
> +	conn_state = drm_atomic_get_new_connector_state(state, connector);
> +	if (!conn_state || !conn_state->crtc)
> +		return NULL;
> +
> +	return drm_atomic_get_new_crtc_state(state, conn_state->crtc);
> +}
> +
> +static void rk628_bridge_atomic_pre_enable(struct drm_bridge *bridge,
> +					   struct drm_atomic_commit *state)
> +{
> +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> +
> +	if (rk628_power_on(rk628))
> +		return;
> +
> +	rk628_pwr_consumption_init(rk628);
> +	rk628_cru_init(rk628);
> +	rk628_hdmirx_pre_init(rk628);
> +}
> +
> +static void rk628_bridge_atomic_enable(struct drm_bridge *bridge,
> +				       struct drm_atomic_commit *state)
> +{
> +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> +	const struct drm_bridge_state *bridge_state;
> +	const struct drm_crtc_state *crtc_state;
> +	int ret;
> +
> +	if (!rk628->powered)
> +		return;
> +
> +	bridge_state = drm_atomic_get_new_bridge_state(state, bridge);
> +	crtc_state = rk628_get_crtc_state(bridge, state);
> +	if (!bridge_state || !crtc_state)
> +		return;
> +
> +	drm_mode_copy(&rk628->dst_mode, &crtc_state->mode);
> +	drm_mode_copy(&rk628->src_mode, &crtc_state->adjusted_mode);
> +
> +	ret = rk628_hdmirx_enable(rk628);
> +	if (ret)
> +		return;
> +
> +	rk628_post_process_enable(rk628);
> +	rk628_lvds_enable(rk628, bridge_state);
> +}
> +
> +static void rk628_bridge_atomic_disable(struct drm_bridge *bridge,
> +					struct drm_atomic_commit *state)
> +{
> +	struct rk628 *rk628 = bridge_to_rk628(bridge);
> +
> +	if (!rk628->powered)
> +		return;
> +
> +	rk628_lvds_disable(rk628);
> +	regmap_write(rk628->regmap, GRF_SCALER_CON0, SCL_EN(0));

I think it's rk628_post_process_disable()? Add a simple helper inline
function for it? 

> +	regmap_update_bits(rk628->regmap, HDMI_RX_DMI_DISABLE_IF,
> +			   VID_ENABLE_MASK, VID_ENABLE(0));

And rk628_hdmirx_disable()?

> +	rk628_hdmirx_hpd_ctrl(rk628, false);
> +}
> +


-- 
Best, 
Chaoyi
