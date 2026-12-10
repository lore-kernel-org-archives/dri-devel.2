Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE034606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5MsQWmY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1963010ED98;
	Thu, 10 Dec 2026 19:13:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2F13112DCF
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:13:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A99134578F;
 Thu, 10 Dec 2026 19:13:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382B41F0092B;
 Thu, 10 Dec 2026 19:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796929987;
 bh=md76p2rFK4dwoB4fhuDWSAAvQavmKL2TJQtEtAjyOAQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=e5MsQWmY05JLmhhEspKxq4ep/QptVjFrgMnqYpW68OeDiSMjUunjE59roR9g+3pnk
 caVhZ1nnd0ygz6sfyaBfjSPH/bs2rC+Auww3sLCpFf/DFypdNQiHjGkUWP7K+9K10m
 e5FdwkbZLoVItF0Znw5gnb8LkIiqy1kk2yZxWYo6b3UGJUHZIbZV/VS8I7r7Knursw
 6rnOfw3MNdDQerYUo24KrcJZk/m5PFqsLKgAaFpNJ+SXVH7iaU3J+WLiYjPfr/Ieln
 v1Gw8z+Vs8qBNc+p9wDLRuaA9z2zBimliPLrviQ3yBTVa2bOsxxbcqUkBEp6cE1I3D
 dgXX4XDQWcCsA==
Message-ID: <sashiko-outbox-261897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/21] phy: cadence-torrent: rewrite Torrent PHY driver
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-19-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-19-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:13:06 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] phy: cadence-torrent: wrong PLL for QSGMII rate 1 in
  tp_link_cfgs
- [High] phy: cadence-torrent: wrong DR VCO cal count written to PLL1
- [Medium] phy: cadence-torrent: DP runtime SSC state lost across
  suspend/resume
- [Medium] phy: cadence-torrent: tp_ref_clk_init() checks each clock
  against all links
- [Medium] phy: cadence-torrent: tp_find_link_cfg() skips std swap when
  clk1 is set
- [Low] phy: cadence-torrent: original Cadence copyright and
  MODULE_AUTHOR removed
- [Low] phy: cadence-torrent: stale fractional_mode on unused PLL0_MODE1
--

commit 35a4b197539e0860b64ed473cfd6b427b7ced93b
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rewrite Torrent PHY driver

This commit rewrites the Cadence Torrent PHY driver to compute PLL,
reference clock, and lane register values at run time instead of looking
them up in static per-configuration tables. It also detects the PHY
revision and process technology from the identification registers.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 5b159aa156337..eecdc4b49c473 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> @@ -2,7 +2,7 @@
>  /*
>   * Cadence Torrent SD0801 PHY driver.
>   *
> - * Copyright 2018 Cadence Design Systems, Inc.
> + * Copyright 2026 Mobileye Vision Technologies Ltd.
>   *
>   */

[Severity: Low]
Should the original Cadence copyright notice (and
MODULE_AUTHOR("Cadence Design Systems, Inc.") at the bottom of the file)
be preserved alongside the new ones? Substantial original Cadence code
remains in this file, including register definitions,
tp_dp_vltg_coeff_table, DPTX helpers, and refclk provider callbacks.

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
Should nibble 1 (bits [7:4]) of xcvr_diag_plldrc_ctrl[1] and
xcvr_diag_hsclk_sel[1] select PLL1 here (0x099B and 0x0111 instead of
0x091B and 0x0101)?

For PHY_TYPE_QSGMII, wiz_mode_select() selects LANE_MODE_GEN2 (rate
index 1), and the previous sgmii_pcie_xcvr_diag_ln_regs table routed
nibble 1 to PLL1 (0x009B and 0x0011, matching the STD0_USXGMII +
STD1_SGMII_1G_5G entry). Routing QSGMII to PLL0 instead of PLL1 is a
regression on boards pairing single-link PCIe with QSGMII (such as
k3-j7200-common-proc-board.dts), breaking QSGMII when PCIe transitions
to Gen3 or runs independent SSC on PLL0.

[ ... ]

> +	/* Configure SSC for PLLs */
> +	std0_ssc =3D (std0->ssc_mode =3D=3D CDNS_SERDES_INTERNAL_SSC);
> +	std1_ssc =3D (std1->ssc_mode =3D=3D CDNS_SERDES_INTERNAL_SSC);
> +	tp_data->plls[PLL0_MODE0].ssc =3D std0_ssc;
> +	tp_data->plls[PLL0_MODE1].ssc =3D std0_ssc;
> +	tp_data->plls[PLL1_MODE0].ssc =3D has_std1 ? std1_ssc : std0_ssc;
> +
> +	tp_calc_pll_fb_div_modes(tp_data);
> +
> +	for (u32 i =3D 0; i < TP_NB_PLLS; ++i) {
> +		struct tp_pll_data *pll =3D &tp_data->plls[i];
> +
> +		pll->fractional_mode =3D tp_is_pll_fractional_mode_required(pll);
> +	}

[Severity: Low]
Can this leave fractional_mode set to true on an unused PLL0_MODE1?

For STD0_DP, PLL0_MODE1 is PLL_UNUSED (freq_khz =3D=3D 0), yet when DT sets
CDNS_SERDES_INTERNAL_SSC on std0, tp_init_plls_data() still sets
plls[PLL0_MODE1].ssc and fractional_mode to true. If DisplayPort later
disables SSC and switches to an integer-mode rate via
tp_dp_update_pll_freq(), tp_calc_pll_lock_tmr() checks both PLL0_MODE0
and PLL0_MODE1 and programs the 10000 ns fractional lock delay timer
instead of the 1500 ns integer-mode timer on 7nm/5nm nodes. Skipping
PLLs with freq_khz =3D=3D 0 here avoids the stale flag.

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
Does this write the 500 MHz DR-mode counter value 0x3DDA to
CMN_PLL1_VCOCAL_PLLCNT_START even when PLL1 is in 100 MHz FBR mode?

When single-link PCIe is paired with a second protocol,
tp_calc_pll_fb_div_modes() puts PLL0 in PLL_FB_DIV_MODE_DR (500 MHz)
but PLL1_MODE0 in PLL_FB_DIV_MODE_FBR (100 MHz). Because
pcie_sl_with_100mhz does not check pll_id =3D=3D PLL0_MODE0 or
pll->fb_div_mode =3D=3D PLL_FB_DIV_MODE_DR, programming PLL1_MODE0 at
100 MHz without SSC on TSMC-5, SS-5, SS-7, or TSMC-7 (rev R200+)
writes 0x3DDA instead of 0x0C5F. That 5x mismatch breaks PLL1 VCO
calibration and prevents PLL1 from locking for the secondary protocol.

[ ... ]

> +	/* Reconfigure registers associated with link rate */
> +	ret =3D tp_dp_update_pll_freq(tp_data, link,
> +				    (link->std_idx =3D=3D 0) ? PLL0_MODE0 : PLL1_MODE0,
> +				    dp->link_rate, dp->ssc);
> +	if (ret)
> +		return ret;
> +
> +	link->bit_rate =3D dp->link_rate;

[Severity: Medium]
Is the runtime DisplayPort SSC setting lost across suspend/resume?

tp_dp_configure_rate() saves link->bit_rate, and tp_dp_update_pll_freq()
updates plls[pll_id].ssc, but standards[link->std_idx].ssc_mode is never
updated. When a consumer such as cdns_mhdp_link_training_init() toggles
dp.ssc via phy_configure(), tp_resume_noirq() -> tp_configure_links() ->
tp_init_plls_data() overwrites plls[].ssc from the static DT
standards[].ssc_mode, causing an SSC mismatch between the PHY PLL and
the DisplayPort link after resume.

[ ... ]

> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +		if (!tp_is_ref_freq_supported(tp_data->links[i].type, ref_clk_rate)) {
> +			dev_err(dev, "Invalid ref clock rate: %u Hz\n", ref_clk_rate);
> +			ret =3D -EINVAL;
> +			goto disable_clk;
> +		}
> +	}

[Severity: Medium]
Does this loop reject valid dual-refclk multi-protocol configurations by
validating each PLL's reference clock against every link?

tp_ref_clks_init() calls tp_ref_clk_init() separately for refclk (PLL0)
and pll1_refclk (PLL1), but the loop checks ref_clk_rate against all
entries in tp_data->links[] regardless of which PLL clocks each link.
For example, in a supported STD0_SATA + STD1_USXGMII configuration with
a 100 MHz refclk and a 156.25 MHz pll1_refclk, tp_is_ref_freq_supported()
rejects 156.25 MHz for SATA, causing probe and resume to fail with
-EINVAL. When pll1_refclk is present, each clock should be validated only
against the standard(s) driven by its PLL.

[ ... ]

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
Does gating this fallback swap on !tp_data->clk1 reject valid
dual-refclk Device Trees when the lower-lane subnode uses the protocol
assigned to PLL1?

The DT binding associates refclk with PLL0 and pll1_refclk with PLL1,
not with child subnode order, while tp_add_phy_from_of_subnode() fills
standards[] in ascending lane order. In tp_link_cfgs[], the only
bidirectional pair (SGMII and USXGMII) already matches on the first
lookup, so this fallback is only reached when (std1, std0) is the
unique valid PLL0/PLL1 assignment. With the !tp_data->clk1 guard, a
lane-ordered dual-refclk DT such as phy@0 USXGMII on PLL1 (156.25 MHz
pll1_refclk) and phy@2 PCIe on PLL0 (100 MHz refclk) fails probe with
-EINVAL, which is also a regression for 3-subnode lane-ordered
dual-refclk configurations that worked previously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D19
