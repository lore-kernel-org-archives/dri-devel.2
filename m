Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA129606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpfPbsli
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD51510FC00;
	Tue, 22 Dec 2026 18:36:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EC9F10FC00
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:36:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE31760CC4;
 Tue, 22 Dec 2026 18:36:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B101F000D9;
 Tue, 22 Dec 2026 18:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797964570;
 bh=daQg058g+UjQfQ+YmlCQJY7CMGVimVoMVl41eGTI8fY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WpfPbsli1mJ0UV7OK0W8WsMm2R9WizWc2KARJSNm4B2kQ+xAeVdk1Ki9nDNiwHaYO
 7tOwOablN3KX7k/Fo37P5HNtgWwVsPxXqfIfEJ9C0idVI1KMSCCpBTRB4itqc0uMce
 7rgONFqAQJn16oRe8DQ1icyO4QiO70MIjUNeUPJrT18vrINinbrvehb8x0/ZxTa4Jj
 Gu1p4lF83aRWKc9+fLCdLCs4b7nIlJJAjF1Fj5DiCKBXYglnQ7r+kn0Ja61vQzly+2
 tddvRPcoFi1BIdmZd4ivkWtDnVQTiyMnZlVoOp68bXbi6exzX9pC+51JpwFn3g/je/
 khNx06FybxiUw==
Message-ID: <sashiko-outbox-284816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 21/22] phy: cadence-torrent: rewrite Torrent PHY driver
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-21-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-21-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:36:09 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] phy: cadence-torrent: wrong PLL for QSGMII rate 1 in
  tp_link_cfgs
- [High] phy: cadence-torrent: tp_phy_on() resets already-configured DP
  link
- [High] phy: cadence-torrent: tp_write_pll_vco_regs() writes 0x3DDA to
  FBR PLL1
- [Medium] phy: cadence-torrent: tp_ref_clk_init() validates each refclk
  against all links
- [Medium] phy: cadence-torrent: tp_phy_on() error path resets active
  preconfigured links
- [Medium] phy: cadence-torrent: divide-by-zero in
  tp_dp_update_pll_freq() after resume err
--

commit 4f60e161d4e068454d53bb866307a2dae086040f
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rewrite Torrent PHY driver

This commit replaces the static per-configuration register tables in the
Cadence Torrent PHY driver with runtime PLL and reference clock register
calculations and per-register lookup tables keyed by standard, revision,
and process node.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 915fdca3be7b0..70bc6952e7acf 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -401,57 +519,462 @@ enum phy_powerstate {

[ ... ]

> +static const struct tp_link_cfg tp_link_cfgs[] =3D {

[ ... ]

> +	{
> +		/* PLL 0 M0: PCIe (No SSC), PLL 0 M1: PCIe (No SSC), PLL 1: SGMII */
> +		.std0 =3D STD0_PCIE_SL,	.std1 =3D STD1_SGMII_1G_5G_US,
> +		.pll_freq =3D { PLL_10_00_GHZ, PLL_8_00_GHZ, PLL_10_00_GHZ },
> +		.phy_pll_cfg =3D 0x0003,
> +		.pll_clk_sel =3D { 0x0601, 0x0400, 0x0601 },
> +		.xcvr_diag_plldrc_ctrl =3D { 0x0012, 0x091B },
> +		.xcvr_diag_hsclk_sel =3D { 0x0000, 0x0101 },
> +		.xcvr_diag_hsclk_div =3D { 0x0001, 0x0003 },
> +	},

[Severity: High]
Does nibble 1 of xcvr_diag_plldrc_ctrl[1] and xcvr_diag_hsclk_sel[1]
route QSGMII to PLL0 instead of PLL1 here?

In drivers/phy/ti/phy-j721e-wiz.c:wiz_mode_select(), PHY_TYPE_QSGMII
uses LANE_MODE_GEN2 (rate index 1), which is controlled by bits [7:4]
of these registers.  Setting xcvr_diag_plldrc_ctrl[1] to 0x091B (bit 7
clear) and xcvr_diag_hsclk_sel[1] to 0x0101 (bits [5:4] clear) selects
PLL0 for rate 1 instead of PLL1 (unlike 0x0A9B / 0x0111 in the
STD0_USXGMII + STD1_SGMII_1G_5G entry, or 0x009B / 0x0011 in the
previous driver).

On boards pairing single-link PCIe Gen3 with QSGMII such as J7200
(k3-j7200-common-proc-board.dts), this corrupts the QSGMII lane clock
as soon as PCIe switches PLL0 to 8 GHz for Gen3 or enables independent
SSC.

[ ... ]

> @@ -606,5125 +1129,4308 @@ static void tp_dptx_deassert_phy_reset(const s=
truct tp_data *tp_data)

[ ... ]

> +static void tp_write_pll_vco_regs(const struct tp_data *tp_data, enum tp=
_pll_id pll_id)
> +{

[ ... ]

> +	/* Check if PCIE_SL is used with a reference clock of 100 MHz */
> +	bool pcie_sl_with_100mhz =3D (ref_clk_hz =3D=3D 100000000U) && (std0->t=
ype =3D=3D STD_TYPE_PCIE) &&
> +				   ((std0->flags & STD_FLAG_PCIE_ML) =3D=3D 0);

[ ... ]

> +	/* VCO cal PLL clock counter start */
> +	if (!pll->ssc && pcie_sl_with_100mhz &&
> +	    ((tech_tag & (TECH_TSMC_5 | TECH_SS_5 | TECH_SS_7)) ||
> +	    ((tech_tag & TECH_TSMC_7) && (rev_msk & REV_MSK_R200P)))) {
> +		/* Special condition */
> +		val =3D 0x3DDA;

[Severity: High]
Can this write the 500 MHz DR-mode counter value 0x3DDA into
CMN_PLL1_VCOCAL_PLLCNT_START when PLL1_MODE0 is configured in 100 MHz
FBR mode?

When single-link PCIe is paired with a second standard (std1->type !=3D
STD_TYPE_NONE), tp_calc_pll_fb_div_modes() sets PLL1_MODE0 to
PLL_FB_DIV_MODE_FBR, and both tp_write_pll_ctrl_reg() and
tp_write_pll_lock_regs() program PLL1 for 100 MHz FBR mode.  Because
pcie_sl_with_100mhz only inspects std0, PLL1_MODE0 without SSC on
TSMC-5, SS-5, SS-7, or TSMC-7 (REV_R200+) still takes the 0x3DDA
branch instead of computing 0x0C5F, causing a 5x VCO calibration
mismatch that prevents PLL1 from locking.

Gating this special condition on pll->fb_div_mode =3D=3D PLL_FB_DIV_MODE_DR
would keep 0x3DDA for DR-mode PLLs while computing 0x0C5F for FBR-mode
PLL1.

[ ... ]

> +static int tp_dp_update_pll_freq(struct tp_data *tp_data, const struct t=
p_standard *std,
> +				 const struct tp_link *link, enum tp_pll_id pll_id)
> +{
> +	const struct tp_link_cfg *link_cfg =3D tp_data->link_cfg;
> +	struct tp_pll_data *pll =3D &tp_data->plls[pll_id];
> +	u16 bit_rate =3D link->bit_rate;
> +	u32 pll_freq_khz =3D 0;
> +	u16 val;
> +
> +	if (link_cfg->pll_freq[pll_id] !=3D PLL_DP)
> +		return -EINVAL;
> +
> +	pll_freq_khz =3D tp_dp_pll_freq_from_bit_rate(bit_rate);
> +	if (pll_freq_khz =3D=3D 0)
> +		return -EINVAL;
> +
> +	pll->freq_khz =3D pll_freq_khz;
> +	pll->ssc =3D (std->ssc_mode =3D=3D CDNS_SERDES_INTERNAL_SSC);
> +	pll->fractional_mode =3D tp_is_pll_fractional_mode_required(pll);

[Severity: Medium]
Can tp_dp_update_pll_freq() divide by zero if pll->ref_clk_khz has not
been populated yet?

When cdns_torrent_phy_probe() finds an already-configured PHY, it skips
tp_ref_clks_init() and tp_configure_links(), leaving
plls[].ref_clk_khz at 0.  On a later system resume, if
tp_resume_noirq() succeeds in tp_ref_clks_init() (setting
ref_clks_initialized =3D true) and then fails in reset_control_assert()
before tp_configure_links(), the failed: path returns without calling
tp_ref_clks_uninit() (also leaking the enabled reference clocks) and
leaves plls[].ref_clk_khz =3D=3D 0.

A subsequent DisplayPort phy_configure() with set_rate then reaches
tp_dp_update_pll_freq() and divides by zero in
tp_is_pll_fractional_mode_required() and tp_write_pll_regs().
Populating pll->ref_clk_khz from tp_data->ref_clk_khz / ref_clk1_khz
here and calling tp_ref_clks_uninit() on the resume error path would
prevent both issues.

[ ... ]

> +static int tp_phy_on(struct phy *phy)
> +{
> +	struct tp_link *link =3D phy_get_drvdata(phy);
> +	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
> +	int ret;
> +
> +	mutex_lock(&tp_data->lock);
> +
> +	/*
> +	 * Initialize the DPTX registers from phy_power_on() rather than phy_in=
it():
> +	 * their state may not survive suspend, and phy_init() only runs once a=
t probe time.
> +	 */
> +	if (link->type =3D=3D STD_TYPE_DP)
> +		tp_dp_phy_init(tp_data, link);

[Severity: High]
Does calling tp_dp_phy_init() unconditionally here break a
bootloader-preconfigured DisplayPort link on its first phy_power_on()?

tp_dp_phy_init() calls tp_dp_set_lanes(), which asserts master lane
reset and clears PHY_PMA_XCVR_PLLCLK_EN and
PHY_PMA_XCVR_POWER_STATE_REQ to 0.  Immediately after, tp_start_link()
skips tp_dp_run() because link->already_configured is still true until
tp_start_link() returns, leaving the DisplayPort lanes powered down
with their PLL clock disabled while tp_phy_on() returns 0.

[ ... ]

> +reset_link:
> +	tp_control_link_reset(link, true);
> +phy_reset:
> +	if (tp_data->nb_phy_on =3D=3D 0)
> +		tp_control_phy_reset(tp_data, true);

[Severity: Medium]
Should the phy_reset: error path check
!has_already_configured_link(tp_data) before asserting the shared
phy_rst, as tp_phy_off() does?

On a multi-link bootloader-preconfigured PHY, all links start with
already_configured set and nb_phy_on =3D=3D 0.  If powering on the first
link fails in tp_control_link_reset() or tp_start_link(), asserting the
global phy_rst here tears down sibling links that are still running
from bootloader configuration.

[ ... ]

> +static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *cl=
k, const char *name,
> +			   u32 *p_ref_clk_khz)
> +{

[ ... ]

> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +		if (!tp_is_ref_freq_supported(tp_data->links[i].type, ref_clk_rate)) {
> +			dev_err(dev, "Invalid %s ref clock rate: %lu Hz\n", name, ref_clk_rat=
e);
> +			ret =3D -EINVAL;
> +			goto disable_clk;
> +		}
> +	}

[Severity: Medium]
Does validating ref_clk_rate against every link break valid dual-refclk
multi-protocol configurations?

Because tp_is_ref_freq_supported() has non-overlapping frequency tables
across protocols (for example, STD_TYPE_SATA excludes 156.25 MHz while
STD_TYPE_USXGMII excludes 150 MHz), a valid setup such as STD0_SATA
(100 MHz or 150 MHz on refclk) paired with STD1_USXGMII (156.25 MHz on
pll1_refclk) fails probe and resume with -EINVAL.  When pll1_refclk is
present, each clock should only be checked against the standard driven
by its own PLL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D21
