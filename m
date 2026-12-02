Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FB1606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpjxjhJ4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C71211229E;
	Wed,  2 Dec 2026 15:39:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51B2E10E61F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 15:38:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1D42843358;
 Wed,  2 Dec 2026 15:38:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 506C21F00893;
 Wed,  2 Dec 2026 15:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796225933;
 bh=JYIR9fB+N1gP+Kfte93qGqhsFtdcWeoXLWXYQ6fDwFM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fpjxjhJ43bLcrS3O7byT0TZaGBan+iLEnFLMuF0/WjMQw1FigbgSKuiPO8UUESd9X
 /cGbK4XgH41XRozB0VLx7aAP4Au9XfMIjvcGmb8fxxRIGAVf06thHQonPAWAq011uR
 3xE6fjpBoXpOk7XRMEuh3dCOy73/cAZXYQtL8JR7FKgd10Xh+5YxNYLzOMMe8HGawv
 ZP8i+WoKJ4tFS+pOr9p/ur0+2/kNzPZamzl5sBqKjPUJBbtAPOIqvSSKnEl/3E2NQ9
 yr1DbKwqucbroydI70T2V98Ko3s4Md5CqD5npKo6QK815ECkpioA07/dchremNn+U2
 Ed/6vmHmVB41w==
Message-ID: <sashiko-outbox-246119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/22] phy: cadence-torrent: rewrite Torrent PHY driver
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-21-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-21-0b493387347b@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:38:52 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] phy: cadence-torrent: broken QSGMII mode check in
  tp_add_phy_from_of_subnode()
- [High] phy: cadence-torrent: divide-by-zero in tp_dp_update_pll_freq()
- [High] phy: cadence-torrent: NULL dereference of base in
  tp_dp_find_used_lanes()
- [High] phy: cadence-torrent: A3 timeout on unused DP lanes and partial
  lane config
- [High] phy: cadence-torrent: NULL deref, div-by-zero, and reset bug if
  preconfigured
- [Medium] phy: cadence-torrent: wrong std1 initialization in
  tp_calc_pll_fb_div_modes()
- [Medium] phy: cadence-torrent: broken dual-refclk validation in
  tp_ref_clk_init()
- [Medium] phy: cadence-torrent: rejected standard swap with clk1 in
  tp_find_link_cfg()
--

commit 107a7c6a980951f00c775c6427a095f0f4912099
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rewrite Torrent PHY driver

This commit rewrites the Cadence Torrent PHY driver to compute reference
clock and PLL register values at run time and select protocol, revision,
and process-node settings from compact configuration tables instead of
hard-coded register arrays.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 7c4c20b005a95..21ad6c30a3f20 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> +static void tp_calc_pll_fb_div_modes(struct tp_data *tp_data)
> +{
> +	enum tp_pll_fb_div_mode div_mode;
> +	const struct tp_standard *std0 =3D &tp_data->standards[0];
> +	const struct tp_standard *std1 =3D &tp_data->standards[0];
> =20
> -	/* Assumes 19.2 MHz refclock */
> -	switch (rate) {
> -	/* Setting VCO for 10.8GHz */
> -	case 2700:
> -	case 5400:
> -		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x0119);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x4000);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x00BC);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0012);
> -		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x0119);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x4000);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x00BC);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0012);
> -		if (ssc)
> -			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x033A, 0x006A);
> -		break;
> -	/* Setting VCO for 9.72GHz */
> -	case 1620:
> -	case 2430:
> -	case 3240:
> -		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01FA);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x4000);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x0152);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01FA);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x4000);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x0152);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
> -		if (ssc)
> -			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x05DD, 0x0069);
> -		break;
> -	/* Setting VCO for 8.64GHz */
> -	case 2160:
> -	case 4320:
> -		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01C2);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0x0000);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x012C);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01C2);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0x0000);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x012C);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
> -		if (ssc)
> -			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x0536, 0x0069);
> -		break;
> -	/* Setting VCO for 8.1GHz */
> -	case 8100:
> -		tp_reg_write(reg_base, CMN_PLL0_INTDIV_M0, 0x01A5);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVL_M0, 0xE000);
> -		tp_reg_write(reg_base, CMN_PLL0_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL0_HIGH_THR_M0, 0x011A);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL0_CTRL_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL1_INTDIV_M0, 0x01A5);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVL_M0, 0xE000);
> -		tp_reg_write(reg_base, CMN_PLL1_FRACDIVH_M0, 0x0002);
> -		tp_reg_write(reg_base, CMN_PLL1_HIGH_THR_M0, 0x011A);
> -		tp_reg_write(reg_base, CMN_PDIAG_PLL1_CTRL_M0, 0x0002);
> -		if (ssc)
> -			cdns_torrent_dp_enable_ssc_19_2mhz(tp_data, 0x04D7, 0x006A);
> -		break;
> -	}
> +	if (std0->type =3D=3D STD_TYPE_PCIE) {
> +		div_mode =3D tp_calc_pcie_pll_fb_div_mode(tp_data);
> +
> +		tp_data->plls[PLL0_MODE0].fb_div_mode =3D div_mode;
> +		tp_data->plls[PLL0_MODE1].fb_div_mode =3D div_mode;
> =20
> -	if (ssc) {
> -		tp_reg_write(reg_base, CMN_PLL0_VCOCAL_PLLCNT_START, 0x025E);
> -		tp_reg_write(reg_base, CMN_PLL0_LOCK_PLLCNT_THR, 0x0005);
> -		tp_reg_write(reg_base, CMN_PLL1_VCOCAL_PLLCNT_START, 0x025E);
> -		tp_reg_write(reg_base, CMN_PLL1_LOCK_PLLCNT_THR, 0x0005);
> +		if ((std0->flags & STD_FLAG_PCIE_ML) || std1->type =3D=3D STD_TYPE_NON=
E)
> +			tp_data->plls[PLL1_MODE0].fb_div_mode =3D div_mode;
> +		else
> +			tp_data->plls[PLL1_MODE0].fb_div_mode =3D PLL_FB_DIV_MODE_FBR;

[Severity: Medium]
Should std1 be initialized to &tp_data->standards[1] instead of
&tp_data->standards[0]?

Because std1 points to standards[0], std1->type =3D=3D STD_TYPE_NONE is alw=
ays
false inside the std0->type =3D=3D STD_TYPE_PCIE branch, so single-link PCIe
configurations set plls[PLL1_MODE0].fb_div_mode to PLL_FB_DIV_MODE_FBR
instead of div_mode.

[ ... ]

> +static int tp_dp_update_pll_freq(struct tp_data *tp_data, const struct t=
p_link *link,
> +				 enum tp_pll_id pll_id, u32 bit_rate, bool ssc)
>  {
> -	struct tp_refclk_driver *refclk =3D tp_refclk_driver_to_clk_data(hw);
> -
> -	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_6], 0);
> -	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_5], 1);
> -	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1], 0);
> +	const struct tp_link_cfg *link_cfg =3D tp_data->link_cfg;
> +	struct tp_pll_data *pll =3D &tp_data->plls[pll_id];
> +	u32 pll_freq_khz =3D 0;
> +	u16 val;
> =20
> -	return 0;
> -}
> +	if (link_cfg->pll_freq[pll_id] !=3D PLL_DP)
> +		return -EINVAL;
> =20
> -static void tp_refclk_driver_disable(struct clk_hw *hw)
> -{
> -	struct tp_refclk_driver *refclk =3D tp_refclk_driver_to_clk_data(hw);
> +	pll_freq_khz =3D tp_dp_pll_freq_from_bit_rate(bit_rate);
> +	if (pll_freq_khz =3D=3D 0)
> +		return -EINVAL;
> =20
> -	tp_reg_field_write(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1], 1);
> -}
> +	pll->freq_khz =3D pll_freq_khz;
> +	pll->ssc =3D ssc;
> +	pll->fractional_mode =3D tp_is_pll_fractional_mode_required(pll);
> =20
> -static int tp_refclk_driver_is_enabled(struct clk_hw *hw)
> -{
> -	struct tp_refclk_driver *refclk =3D tp_refclk_driver_to_clk_data(hw);
> -	u16 val;
> +	val =3D tp_dp_pll_clk_sel_from_bit_rate(bit_rate);
> +	tp_reg_write(&tp_data->reg_common_cdb, CMN_PDIAG_PLLx_CLK_SEL_Mx(pll_id=
), val);
> =20
> -	val =3D tp_reg_field_read(&refclk->fields[CMN_CDIAG_REFCLK_DRV0_CTRL_1]=
);
> -	return !val;
> -}
> +	val =3D tp_dp_xcvr_diag_hsclk_div_from_bit_rate(bit_rate);
> +	tp_write_lanes_reg(tp_data->reg_tx_lane_cdb, link->mlane, link->max_lan=
es,
> +			   XCVR_DIAG_HSCLK_DIV, val);
> =20
> -static u8 tp_refclk_driver_get_parent(struct clk_hw *hw)
> -{
> -	struct tp_refclk_driver *refclk =3D tp_refclk_driver_to_clk_data(hw);
> -	u16 val;
> +	tp_write_pll_lock_tmr(tp_data, pll_id);
> +	tp_write_pll_regs(tp_data, pll_id);

[Severity: High]
Can tp_dp_update_pll_freq() divide by zero when tp_data->already_configured
was true at probe time?

When tp_data->already_configured is true, cdns_torrent_phy_probe() skips
both tp_ref_clks_init() and tp_configure_links() (and tp_resume_noirq()
also skips tp_configure_links() -> tp_init_plls_data() if nb_phy_on > 0 and
the PHY remained configured), leaving tp_data->ref_clk_khz and
pll->ref_clk_khz at 0.  Calling phy_configure() with opts->dp.set_rate set
then reaches tp_dp_update_pll_freq(), where
tp_is_pll_fractional_mode_required() and tp_write_pll_regs() divide by
pll->ref_clk_khz.

[ ... ]

> +/* Configure link rate as required. */
> +static int tp_dp_set_rate(struct tp_data *tp_data, struct tp_link *link,
> +			  const struct phy_configure_opts_dp *dp)
> +{
> +	int ret;
> =20
> -static const struct cdns_torrent_vals usb_sgmii_xcvr_diag_ln_vals =3D {
> -	.reg_pairs =3D usb_sgmii_xcvr_diag_ln_regs,
> -	.num_regs =3D ARRAY_SIZE(usb_sgmii_xcvr_diag_ln_regs),
> -};
> +	ret =3D tp_dptx_set_power_state(tp_data, link->mlane, link->max_lanes, =
POWERSTATE_A3);
> +	if (ret)
> +		return ret;

[Severity: High]
Does tp_dptx_set_power_state() time out here when reconfiguring the link
rate while link->num_lanes < link->max_lanes?

When fewer than link->max_lanes lanes are active (for example 1 or 2 lanes
on a 4-lane DP link) and phy_configure() updates the link rate without
changing the lane count, the active lanes are in POWERSTATE_A0 while unused
lanes are held in reset with PHY_PMA_XCVR_PLLCLK_EN cleared.  Passing
link->max_lanes to tp_dptx_set_power_state() causes (read_val & mask) to be
non-zero, and readl_poll_timeout() then waits for the reset lanes to
acknowledge POWERSTATE_A3 in PHY_PMA_XCVR_POWER_STATE_ACK and fails with
-ETIMEDOUT.

In addition, tp_configure_links() programs per-lane CDB registers only up
to link->num_lanes instead of link->max_lanes, which leaves upper lanes
unconfigured after a suspend/resume cycle if the lane count is later
increased.

[ ... ]

> +static int tp_phy_on(struct phy *phy)
> +{
> +	struct tp_link *link =3D phy_get_drvdata(phy);
> +	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
> +	u16 val;
> +	int ret;
> =20
> -static const struct cdns_torrent_vals pcie_sgmii_xcvr_diag_ln_vals =3D {
> -	.reg_pairs =3D pcie_sgmii_xcvr_diag_ln_regs,
> -	.num_regs =3D ARRAY_SIZE(pcie_sgmii_xcvr_diag_ln_regs),
> -};
> +	guard(mutex)(&tp_data->lock);
> =20
> -static const struct cdns_torrent_vals sgmii_pcie_xcvr_diag_ln_vals =3D {
> -	.reg_pairs =3D sgmii_pcie_xcvr_diag_ln_regs,
> -	.num_regs =3D ARRAY_SIZE(sgmii_pcie_xcvr_diag_ln_regs),
> -};
> +	if (tp_data->already_configured) {
> +		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
> +		usleep_range(5000, 10000);
> +		tp_data->nb_phy_on++;
> +		return 0;
> +	}

[ ... ]

> +static int tp_phy_off(struct phy *phy)
> +{
> +	struct tp_link *link =3D phy_get_drvdata(phy);
> +	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
> +	int ret;
> =20
> -static const struct cdns_torrent_vals qsgmii_100_no_ssc_cmn_vals =3D {
> -	.reg_pairs =3D qsgmii_100_no_ssc_cmn_regs,
> -	.num_regs =3D ARRAY_SIZE(qsgmii_100_no_ssc_cmn_regs),
> -};
> +	guard(mutex)(&tp_data->lock);
> =20
> -static const struct cdns_torrent_vals qsgmii_100_no_ssc_tx_ln_vals =3D {
> -	.reg_pairs =3D qsgmii_100_no_ssc_tx_ln_regs,
> -	.num_regs =3D ARRAY_SIZE(qsgmii_100_no_ssc_tx_ln_regs),
> -};
> +	ret =3D tp_control_link_reset(link, true);
> +	if (ret)
> +		return ret;
> =20
> -static const struct cdns_torrent_vals ti_qsgmii_100_no_ssc_tx_ln_vals =
=3D {
> -	.reg_pairs =3D ti_qsgmii_100_no_ssc_tx_ln_regs,
> -	.num_regs =3D ARRAY_SIZE(ti_qsgmii_100_no_ssc_tx_ln_regs),
> -};
> +	if (tp_data->nb_phy_on =3D=3D 1) {
> +		ret =3D reset_control_assert(tp_data->phy_rst);
> +		if (ret)
> +			return ret;
> +	}
> =20
> -static const struct cdns_torrent_vals qsgmii_100_no_ssc_rx_ln_vals =3D {
> -	.reg_pairs =3D qsgmii_100_no_ssc_rx_ln_regs,
> -	.num_regs =3D ARRAY_SIZE(qsgmii_100_no_ssc_rx_ln_regs),
> -};
> +	tp_data->nb_phy_on--;
> +	return 0;
> +}

[Severity: High]
What happens if a pre-configured PHY (tp_data->already_configured =3D=3D tr=
ue)
is powered off and then powered back on?

tp_phy_off() asserts link->lnk_rst and tp_data->phy_rst without clearing
tp_data->already_configured, so a subsequent tp_phy_on() takes the early
already_configured return and leaves both resets asserted and the PHY
unconfigured.  In addition, when tp_data->already_configured is true at
probe time, tp_dp_find_used_lanes() dereferences tp_data->base while it is
still NULL and tp_dp_update_pll_freq() divides by zero because
ref_clk_khz is never initialized.

[ ... ]

> +static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *cl=
k, const char *name,
> +			   u32 *p_ref_clk_khz)
> +{
> +	struct device *dev =3D tp_data->dev;
> +	u32 ref_clk_rate;
> +	int ret;
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_SGMII, NO=
_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
> +	ret =3D clk_prepare_enable(clk);
> +	if (ret) {
> +		dev_err(dev, "Failed to prepare %s ref clock: %d\n", name, ret);
> +		return ret;
> +	}
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, NO_S=
SC), &qsgmii_100_no_ssc_rx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, EXTE=
RNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_QSGMII, TYPE_USB, INTE=
RNAL_SSC), &qsgmii_100_no_ssc_rx_ln_vals},
> +	ref_clk_rate =3D clk_get_rate(clk);
> +	if (!ref_clk_rate) {
> +		dev_err(dev, "Failed to get %s ref clock rate\n", name);
> +		ret =3D -EINVAL;
> +		goto disable_clk;
> +	}
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, NO_SSC=
), &usb_100_no_ssc_rx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, EXTERN=
AL_SSC), &usb_100_no_ssc_rx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_NONE, INTERN=
AL_SSC), &usb_100_no_ssc_rx_ln_vals},
> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +		if (!tp_is_ref_freq_supported(tp_data->links[i].type, ref_clk_rate)) {
> +			dev_err(dev, "Invalid ref clock rate: %u Hz\n", ref_clk_rate);
> +			ret =3D -EINVAL;
> +			goto disable_clk;
> +		}
> +	}

[Severity: Medium]
Does validating ref_clk_rate against all links in tp_data->links[] reject
valid dual-reference-clock configurations?

When both refclk (PLL0) and pll1_refclk (PLL1) are provided,
tp_ref_clks_init() calls tp_ref_clk_init() for each clock, and this loop
requires both frequencies to be supported by every link's standard.  A
setup such as SATA at 100 MHz on PLL0 with USXGMII at 156.25 MHz on PLL1
fails probe with -EINVAL because 156.25 MHz is not in SATA's supported
frequency list (freq_set4).

[ ... ]

> +	switch (phy_type) {
> +	case PHY_TYPE_PCIE:
> +		std_type =3D STD_TYPE_PCIE;
> +		break;
> +	case PHY_TYPE_USB3:
> +		std_type =3D STD_TYPE_USB_TXRX;
> +		supported_flags =3D CDNS_TORRENT_MODE_USB_G1 | CDNS_TORRENT_MODE_USB_I=
O_11V;
> +		break;
> +	case PHY_TYPE_DP:
> +		std_type =3D STD_TYPE_DP;
> +		break;
> +	case PHY_TYPE_XAUI:
> +		std_type =3D STD_TYPE_XAUI;
> +		supported_flags =3D CDNS_TORRENT_MODE_XAUI_LP;
> +		break;
> +	case PHY_TYPE_SGMII:
> +		std_type =3D STD_TYPE_SGMII;
> +		supported_flags =3D CDNS_TORRENT_MODE_2500_BASEX;
> +		break;
> +	case PHY_TYPE_QSGMII:
> +		std_type =3D STD_TYPE_SGMII;
> +		link_flags |=3D STD_FLAG_QSGMII;
> +		break;
> +	case PHY_TYPE_SATA:
> +		std_type =3D STD_TYPE_SATA;
> +		supported_flags =3D CDNS_TORRENT_MODE_SATA_LP;
> +		break;
> +	case PHY_TYPE_USXGMII:
> +		std_type =3D STD_TYPE_USXGMII;
> +		break;
> +	default:
> +		dev_err(dev, "Unsupported protocol: %u\n", phy_type);
> +		return -EINVAL;
> +	}
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, NO_SSC=
), &usb_100_no_ssc_tx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, EXTERN=
AL_SSC), &usb_100_no_ssc_tx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE, INTERN=
AL_SSC), &usb_100_no_ssc_tx_ln_vals},
> +	if (link_flags & ~supported_flags) {
> +		dev_err(dev, "Unsupported modes 0x%X for this PHY type %u\n",
> +			link_flags, std_type);
> +		return -EINVAL;
> +	}

[Severity: High]
Does PHY_TYPE_QSGMII always fail this check with -EINVAL?

The PHY_TYPE_QSGMII case sets STD_FLAG_QSGMII in link_flags while leaving
supported_flags at 0, so (link_flags & ~supported_flags) is always
non-zero.

[ ... ]

> +	link_cfg =3D tp_find_link_cfg_from_standards(std0, std1);
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, NO_=
SSC), &usb_100_no_ssc_cmn_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, EXT=
ERNAL_SSC), &usb_100_no_ssc_cmn_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_PCIE_ML, INT=
ERNAL_SSC), &usb_100_no_ssc_cmn_vals},
> +	/* Only swap the two standards if PLL1 has no dedicated reference clock=
. If
> +	 * there are two DTS PHY nodes and the `pll1_refclk` reference clock is
> +	 * specified, the user assumes the PLL1 reference clock will be used fo=
r the
> +	 * second DTS PHY node. If the standards are swapped, this clock would =
be used
> +	 * for the first DTS PHY node instead, which could be a problem, for ex=
ample
> +	 * with USXGMII, which prefers a 156.25 MHz reference clock.
> +	 */
> +	if (!link_cfg && !tp_data->clk1) {
> +		link_cfg =3D tp_find_link_cfg_from_standards(std1, std0);
> +		if (link_cfg) {
> +			/* Swap the 2 standards */
> +			swap(tp_data->standards[0], tp_data->standards[1]);
> +
> +			for (u8 i =3D 0; i < tp_data->nb_links; ++i)
> +				tp_data->links[i].std_idx ^=3D 1;
> +		}
> +	}

[Severity: Medium]
Does gating the (std1, std0) fallback lookup on !tp_data->clk1 break dual
reference clock setups where the first DT subnode uses the protocol routed
to PLL1?

tp_add_phy_from_of_subnode() populates standards[0] and standards[1] in DT
subnode order (typically ascending lane address, such as phy@0 then phy@2),
whereas in tp_link_cfgs[] std0 is always clocked by PLL0 (refclk) and std1
by PLL1 (pll1_refclk), and most protocol pairs only exist in one PLL
assignment order (for example, PCIe must be std0 on PLL0).  If phy@0 is
USXGMII (clocked by pll1_refclk on PLL1) and phy@2 is PCIe (clocked by
refclk on PLL0), tp_find_link_cfg_from_standards(std0, std1) returns NULL
and !tp_data->clk1 prevents swapping them to match their required PLL0 and
PLL1 assignment, failing probe with -EINVAL.

[ ... ]

> +	tp_data->already_configured =3D tp_is_already_configured(tp_data);
> +	if (!tp_data->already_configured) {
> +		ret =3D tp_ref_clks_init(tp_data);
> +		if (ret)
> +			goto cleanup;
> +	} else {
> +		tp_init_already_configured_links_opts(tp_data);
> +	}
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, NO_S=
SC), &usb_100_no_ssc_tx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, EXTE=
RNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_QSGMII, INTE=
RNAL_SSC), &usb_100_no_ssc_tx_ln_vals},
> +	ret =3D tp_read_techno_revision(tp_data);
> +	if (ret)
> +		goto cleanup;
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_USB, TYPE_DP, NO_SSC),=
 &usb_100_no_ssc_tx_ln_vals},
> +	tp_check_multiple_pcie_links(tp_data);
> =20
> -	{CDNS_TORRENT_KEY(CLK_100_MHZ, CLK_100_MHZ, TYPE_XAUI, TYPE_PCIE, NO_SS=
C), &ti_xaui_100_no_ssc_tx_ln_vals},
> +	ret =3D tp_find_link_cfg(tp_data);
> +	if (ret)
> +		goto cleanup;
> =20
> -	{CDNS_TORRENT_KEY(CLK_156_25_MHZ, CLK_156_25_MHZ, TYPE_USXGMII, TYPE_NO=
NE, NO_SSC), &usxgmii_156_25_no_ssc_tx_ln_vals},
> +	ret =3D tp_dp_reg_base_init(pdev, tp_data);
> +	if (ret)
> +		goto cleanup;

[Severity: High]
Does tp_init_already_configured_links_opts() dereference a NULL
tp_data->base when a DisplayPort link is present?

For DisplayPort links, tp_init_already_configured_links_opts() calls
tp_dp_find_used_lanes() -> tp_reg_dptx_read(tp_data, PHY_RESET), which
reads from tp_data->base before tp_dp_reg_base_init() maps the DPTX
registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-phy-cadenc=
e-torrent-ng-v2-0-0b493387347b@bootlin.com?part=3D21
