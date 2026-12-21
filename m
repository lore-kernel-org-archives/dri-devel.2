Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FB1606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNSCt4xP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCAFF10F6B5;
	Mon, 21 Dec 2026 14:30:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D52DD10F6BA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:29:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F1A7161EF8;
 Mon, 21 Dec 2026 14:29:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46E731F000DA;
 Mon, 21 Dec 2026 14:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797863397;
 bh=jb5UXe3dI+EmSNTloR4E6O1/v9JBNz6pdmsHXE5EJRc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gNSCt4xPeiH3fPINihCgZWyTv9IvnR/Nipjd4TJZMJ9XCgXjsMKuZJarHwYujiwtX
 //PdiAgdBWySNKJl5wOtXObJGgJOxC6e71howyIuJ54C580HbLGUKNAhPCd1PiBrdn
 +mRxqC9CZFn44CI7ridf26i8guvQqOF7qNScr+j8Homhm7ZkHny8CxrbC2n7K+tdUc
 DbKdHD3RDYgwUvuQz5AU4w9niiSXzHuu7rOa136G6y5J8vEdW4RMxPeyjRG2r7kYUD
 PbLo23XH1PQpNlJ8bEJVmhCGE9P3CXLmDPaKv25Y+NpuByr3X2RY30CAPejikbZFFx
 HKBgNOsS71XrA==
Message-ID: <sashiko-outbox-281806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/9] drm/msm/hdmi_phy_eliza: Add support for
 Synopsys-based HDMI phy on Eliza
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-7-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-7-cc003c7f5175@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:29:56 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/msm/hdmi: premature platform_set_drvdata() in
  msm_hdmi_phy_probe()
- [High] drm/msm/hdmi: 64-bit truncation in DIV_ROUND_UP_ULL() and gcd()
- [High] drm/msm/hdmi: wrong tx_clk_div and rxvcosel in
  hdmi_eliza_pll_calculator()
- [High] drm/msm/hdmi: unclocked PHY MMIO access in Eliza PLL clk_ops
  callbacks
- [High] drm/msm/hdmi: unconfigured PLL enabled during clk_set_parent()
  on Eliza
- [Medium] drm/msm/hdmi: inverted vco_freq band in
  hdmi_eliza_pll_calculator()
- [Medium] drm/msm/hdmi: erroneous mpll_lut[] entries for 25.2 MHz and
  27.027 MHz
- [Medium] drm/msm/hdmi: hdmi_eliza_phy_init() discards SRAM and TX poll
  timeouts
- [Medium] drm/msm/hdmi: hdmi_eliza_phy_init() resets PHY without
  clearing pll->rate
- [Low] drm/msm/hdmi: duplicate platform_set_drvdata() call in
  msm_hdmi_phy_probe()
- [Low] drm/msm/hdmi: parent Eliza hdmipll to 19.2 MHz xo instead of
  38.4 MHz ref
--

commit bb8ae97e9fb3cb64274aaf0d3f208440ad1ca43a
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza

This commit adds the Synopsys-based HDMI PHY and PLL driver for the Qualcomm
Eliza SoC, along with its register definitions and probe-time MMIO and
drvdata plumbing.

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hd=
mi/hdmi_phy.c
> index 416df0c11f0b4..fc46f958c98ba 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c

[ ... ]

> @@ -197,6 +203,9 @@ static int msm_hdmi_phy_probe(struct platform_device =
*pdev)
>  	if (ret)
>  		goto err_pm_disable;
> =20
> +	/* PLL clock ops need drvdata, including during clock registration */
> +	platform_set_drvdata(pdev, phy);
> +
>  	ret =3D msm_hdmi_phy_pll_init(pdev, phy->cfg->type);
>  	if (ret) {
>  		DRM_DEV_ERROR(dev, "couldn't init PLL\n");

[Severity: Low]
This is a duplicate call: commit "drm/msm/hdmi: Add HDMI for Eliza SoC"
already added platform_set_drvdata(pdev, phy) right after
pm_runtime_enable(&pdev->dev) in msm_hdmi_phy_probe().

> @@ -206,8 +215,6 @@ static int msm_hdmi_phy_probe(struct platform_device =
*pdev)
> =20
>  	msm_hdmi_phy_resource_disable(phy);
> =20
> -	platform_set_drvdata(pdev, phy);
> -
>  	return 0;

[Severity: High]
Does publishing phy via platform_set_drvdata() before msm_hdmi_phy_pll_init=
()
and msm_hdmi_phy_resource_disable() complete introduce a use-after-free race
with msm_hdmi_get_phy()?

msm_hdmi_get_phy() reads platform_get_drvdata(phy_pdev) without holding
device_lock() and treats any non-NULL pointer as a fully probed PHY.  If
msm_hdmi_phy_pll_init() fails, device_unbind_cleanup() frees the
devm-allocated phy before clearing drvdata:

CPU0                              CPU1
msm_hdmi_phy_probe()
  platform_set_drvdata(pdev, phy)
  msm_hdmi_phy_pll_init() fails
  return ret
  device_unbind_cleanup()
                                  msm_hdmi_get_phy()
                                    hdmi->phy =3D platform_get_drvdata(...)
    devres_release_all(dev)
      kfree(phy) / iounmap(mmio)
    dev_set_drvdata(dev, NULL)
                                  ...
                                  hdmi_eliza_phy_init(hdmi->phy, ...)
                                    <-- use-after-free

Even when probe succeeds, a concurrent msm_hdmi_get_phy() can observe phy
before msm_hdmi_pll_eliza_init() initializes phy->pll_hw, causing a NULL
pointer dereference in hdmi_eliza_phy_deinit().  Passing struct hdmi_phy *
into msm_hdmi_phy_pll_init() and storing it in struct hdmi_pll_eliza would
allow keeping a single platform_set_drvdata() at the end of probe.

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c b/drivers/gpu/drm/=
msm/hdmi/hdmi_phy_eliza.c
> new file mode 100644
> index 0000000000000..17a94d990d79c
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c

[ ... ]

> +static const struct hdmi_pll_eliza_mpll mpll_lut[] =3D {
> +	{ 25200000, { MPLL(0xb0, 0xe525, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
> +	{ 27000000, { MPLL(0xc0, 0x8000, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
> +	{ 27027000, { MPLL(0xc0, 0x9ccc, 4, 1, 5, 2, 0, 3, 0xb, 0x12) }, },

[Severity: Medium]
Are the mpll_lut[] divider parameters for 25200000 Hz and 27027000 Hz
correct?

For 27027000 Hz, remainder is 4 with denominator 1 (violating remainder <
denominator); exact 27.027 MHz requires denominator 5 (0x9ccc + 4/5),
otherwise hdmi_eliza_pll_vco_freq() evaluates to 27027011 Hz.  For 25200000
Hz, multiplier 0xb0 and quotient 0xe525 produce 25174822 Hz (640x480@59.94H=
z,
roughly 1000 ppm off and outside HDMI +/-500 ppm tolerance) instead of
25200000 Hz (multiplier 0xb2, quotient 0).

[ ... ]

> +	/* expon =3D floor(log2(4.999999e9/base_rate)) */
> +	utemp =3D 4.999999e9;
> +
> +	utemp =3D div64_u64(utemp, base_rate);
> +	expon =3D fls64(utemp) - 1;
> +	if (expon >=3D 0)
> +		vco_freq =3D base_rate * (1UL << expon);
> +	else
> +		vco_freq =3D base_rate >> 1;

[ ... ]

> +	/* f_rx_vco =3D bit_rate * 2**floor(log2(6e9/bit_rate)); */
> +	utemp =3D 6e9;
> +	f_rx_vco =3D DIV64_U64_ROUND_UP(utemp, bit_rate);
> +	f_rx_vco =3D ilog2(f_rx_vco);
> +	f_rx_vco =3D bit_rate * (1UL << f_rx_vco);
> +
> +	utemp =3D 4e9;
> +	if (f_rx_vco < utemp)
> +		f_rx_vco *=3D 2;
> +
> +	utemp =3D 5e9;
> +	if (f_rx_vco > utemp)
> +		cfg->rxvcosel =3D 4;
> +	else
> +		cfg->rxvcosel =3D 3;

[ ... ]

> +	/* aux1 =3D ref_clk_int * bit_rate_divider */
> +	aux1 =3D ref_clk_int * bit_rate_divider;

[ ... ]

> +	if (aux2 =3D=3D 0) {
> +		cfg->remainder =3D 0;
> +		cfg->denominator =3D 1;
> +	} else {
> +		cfg->remainder =3D DIV_ROUND_UP_ULL(aux2, gcd(aux1, aux2));
> +		cfg->denominator =3D DIV_ROUND_UP_ULL(aux1, gcd(aux1, aux2));
> +	}

[Severity: High]
Can DIV_ROUND_UP_ULL() truncate gcd(aux1, aux2) to 32 bits here?

aux1 is 38400000000ULL (> U32_MAX), and DIV_ROUND_UP_ULL() expands to
do_div(), which casts its divisor to uint32_t even on 64-bit arm64.  For
non-LUT modes whose reduced fractional denominator is 3 or 5 (such as
25.175 MHz VGA, where gcd(aux1, aux2) is 12800000000), the divisor is
silently truncated to 32 bits, programming remainder/denominator as 6/12
instead of 1/3.

On 32-bit builds, gcd() also takes unsigned long and truncates 36-bit aux1
and aux2 for all fractional rates, and DIV_ROUND_UP_ULL() evaluates
gcd(aux1, aux2) four times.  Dropping the redundant bit_rate_divider =3D 10=
00
scaling from aux1 and aux2 (or storing a 64-bit GCD once and using
div64_u64()) avoids both truncations and the repeated calls.

> +	/* tx_clk_div =3D log2(round(vco_freq/base_rate) * 2) */
> +	utemp =3D DIV64_U64_ROUND_UP(vco_freq, base_rate);
> +	cfg->tx_clk_div =3D ilog2(utemp * 2);

[Severity: High]
Does DIV64_U64_ROUND_UP() miscompute cfg->tx_clk_div for non-LUT rates at or
above 500 MHz?

For rates in [500 MHz, 600 MHz] (such as 593.407 MHz for 4K@59.94Hz), expon
is -1 and vco_freq is base_rate >> 1, so DIV64_U64_ROUND_UP(vco_freq,
base_rate) rounds 0.5 up to 1 and sets cfg->tx_clk_div to 1 instead of 0 (as
used by the 594 MHz mpll_lut[] entry), halving the output pixel clock.
Setting cfg->tx_clk_div =3D expon + 1 handles all bands.

Earlier in this function, f_rx_vco also uses DIV64_U64_ROUND_UP(utemp,
bit_rate) instead of floor division (div64_u64()).  For non-LUT rates in
[400 MHz, 500 MHz], 6e9 / bit_rate lies in [1.2, 1.5] and rounds up to 2,
doubling f_rx_vco and selecting cfg->rxvcosel =3D 4 instead of 3 (contradic=
ting
the 495 MHz mpll_lut[] entry).

> +	utemp =3D 3.389e9;
> +	utemp2 =3D 5e9;
> +	if (vco_freq <=3D utemp) {
> +		cfg->vco_freq =3D 2;
> +	} else if (vco_freq < utemp2) {
> +		cfg->vco_freq =3D 3;
> +	} else {

[Severity: Medium]
Is the cfg->vco_freq band selection inverted here?

Every entry in mpll_lut[] with VCO <=3D 3.389 GHz (72 MHz, 74.25 MHz, 82.5 =
MHz,
etc.) uses vco_freq =3D 3, and every entry above 3.389 GHz (90 MHz, 198 MHz,
etc.) uses vco_freq =3D 2.  This inversion writes the wrong band into
REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_0 on every non-LUT rate and accounts for
the FIXME comment above it.

[ ... ]

> +static int hdmi_eliza_pll_prepare(struct clk_hw *hw)
> +{
> +	struct hdmi_pll_eliza *pll =3D hw_clk_to_pll(hw);
> +	struct hdmi_phy *phy =3D pll_get_phy(pll);
> +	unsigned long rate;
> +	int ret;
> +
> +	/* PHY deinit/init resets the PLL registers and invalidates pll->rate */
> +	if (!pll->rate) {
> +		rate =3D clk_hw_get_rate(hw);
> +		if (rate) {
> +			ret =3D hdmi_eliza_pll_configure_pll(pll, rate,
> +							   clk_hw_get_rate(clk_hw_get_parent(hw)));
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_CLOCK_PATTERN_CONFIG_0, BI=
T(1), BIT(1));

[Severity: High]
Does hdmi_eliza_pll_prepare() enable an unconfigured PLL during
clk_set_parent() on the first HDMI enable from cold reset?

msm_hdmi_clk_prepare() calls msm_hdmi_clk_reparent() before clk_set_rate().
Because disp_cc_mdss_hdmi_pclk_clk_src sets CLK_OPS_PARENT_ENABLE, CCF calls
hdmi_eliza_pll_prepare() during clk_set_parent() while both pll->rate and
clk_hw_get_rate(hw) are 0, so hdmi_eliza_pll_configure_pll() is skipped and
the unconfigured PLL is enabled anyway.  clk_rcg2_set_parent() ->
update_config() then warns and returns -EBUSY because the PLL is not
oscillating, rolling pixel_src_clk back to bi_tcxo and breaking HDMI enable.

[ ... ]

> +static unsigned long hdmi_eliza_pll_recalc_rate(struct clk_hw *hw,
> +					       unsigned long parent_rate)
> +{
> +	struct hdmi_pll_eliza *pll =3D hw_clk_to_pll(hw);
> +	struct hdmi_phy *phy =3D pll_get_phy(pll);
> +	u32 multiplier, quotient, remainder, denominator, tx_clk_div;
> +	u64 rate;
> +
> +	multiplier =3D hdmi_eliza_pll_read_u16(phy, REG_HDMI_ELIZA_PHY_MPLLB_CO=
NTROL_2,
> +					     REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_3);

[Severity: High]
Can the Eliza PLL clk_ops callbacks (recalc_rate, set_rate, prepare, and
unprepare) access phy->mmio while the PHY iface clock (DISP_CC_MDSS_AHB_CLK)
is disabled?

msm_hdmi_phy_probe() calls msm_hdmi_phy_resource_disable() right after
registering the PLL, and msm_hdmi_phy_platform_driver has no runtime PM
callbacks to re-enable the PHY clocks.  At late_initcall_sync,
clk_disable_unused_subtree() calls clk_core_prepare_enable() and
clk_core_disable_unprepare() on hdmipll because disp_cc_mdss_hdmi_pclk_clk_=
src
sets CLK_OPS_PARENT_ENABLE, performing unclocked MMIO accesses that can
trigger an asynchronous SError or AHB bus hang.

[ ... ]

> +static const struct clk_init_data pll_init =3D {
> +	.name =3D "hdmipll",
> +	.ops =3D &hdmi_eliza_pll_ops,
> +	.parent_data =3D (const struct clk_parent_data[]) {
> +		{ .fw_name =3D "xo", .name =3D "xo_board" },
> +	},
> +	.num_parents =3D 1,
> +};

[Severity: Low]
Should hdmipll be parented to .fw_name =3D "ref" instead of "xo" / "xo_boar=
d"?

In eliza.dtsi, "xo" is the 19.2 MHz bi_tcxo_div2 clock (and "xo_board" is
76.8 MHz), while "ref" is the gated 38.4 MHz TCSR_HDMI_CLKREF_EN clock that
matches REF_CLK_HZ.  Parenting to "xo" reports the wrong clock tree and
parent_rate in CCF and does not enable TCSR_HDMI_CLKREF_EN when hdmipll is
prepared through CCF.

[ ... ]

> +static void hdmi_eliza_phy_init(struct hdmi_phy *phy,
> +				   unsigned long pixclock)
> +{
> +
> +	/* pa_iso_disable() */
> +	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_MISC_CONTROL_3,
> +			     BIT(1) | BIT(2) | BIT(3), 0);
> +
> +	/* sw_reset() */
> +	hdmi_phy_write(phy, REG_HDMI_ELIZA_PHY_RESET_CONTROL_0, 0x1);
> +
> +	/* assert_tx_lane_reset() */
> +	hdmi_eliza_phy_txn_update(phy, REG_HDMI_ELIZA_PHY_TX0_CONTROL_9, BIT(5)=
, BIT(5));
> +
> +	/* phy_init_config() */
> +	hdmi_eliza_phy_configure(phy);

[Severity: Medium]
Should hdmi_eliza_phy_init() clear pll->rate =3D 0 just like
hdmi_eliza_phy_deinit() does?

This function asserts PHY software reset and overwrites MPLLB_CONTROL_12 and
MISC_CONTROL_2 in hdmi_eliza_phy_configure().  If pll->rate and CCF's cached
rate were already populated beforehand (for example, after
clk_disable_unused_subtree() prepared and unprepared a bootloader-configured
hdmipll), clk_set_rate() for the same rate bails early in
clk_core_set_rate_nolock() and hdmi_eliza_pll_prepare() skips reprogramming
because pll->rate is non-zero, enabling an unconfigured PLL.

[ ... ]

> +	if (hdmi_eliza_phy_sram_init(phy))
> +		return;
> +
> +	if (hdmi_eliza_phy_tx_ready_poll(phy))
> +		return;
> +};

[Severity: Medium]
Should struct hdmi_phy_cfg::init and hdmi_eliza_phy_init() return an int
error code instead of void?

Both hdmi_eliza_phy_sram_init() and hdmi_eliza_phy_tx_ready_poll() return
-ETIMEDOUT on hardware timeout, which is silently discarded here.  As a
result, msm_hdmi_bridge_atomic_pre_enable() cannot detect init failure and
proceeds to prepare clocks, set hdmi->power_on =3D true, and enable TX lanes
on an uninitialized PHY instead of unwinding power resources.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-drm-msm-hd=
mi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com?part=3D7
