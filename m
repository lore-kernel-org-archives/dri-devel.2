Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA31606A322
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm+fpliE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3150710EA12;
	Mon,  7 Dec 2026 05:31:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 413CF10EA12
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:31:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E57E444D52;
 Mon,  7 Dec 2026 05:31:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644A41F0093B;
 Mon,  7 Dec 2026 05:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796621481;
 bh=aEsEcl9EH5L3Wqxec/mZxGD0u/bsja8972el8YTXvXA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Nm+fpliEsnV4+VzWOQY3Dqop/oLUiX4yodIcSMzMgxV99/4j8D8LBz2sXqN4QVgas
 zNdpUaHh9BzAbP0r3781GPWLRJHlmPr3mAFKnX+tQwbdTNYbTiI2mVeuNRQM0Ys3Fs
 VgF8a/4Ql2OiZzjwtaUcr4k91ZmmAfClSRiAi+BZoSJHo0TB4/8IzWCNrg5l3Z241H
 ctlmZoApu7DapekNRayCmfQEIhX03KWZLybQR2FnQ2Z4e/oZUoY+N/YeegLb6EEAHk
 N9M8TXM/28tKDrkiXI06BzNt9rPYNz0U12j3vampPDs21vz+KQQfyTowsx4ixPgztZ
 jJdVbFhu6khew==
Message-ID: <sashiko-outbox-253364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] drm/msm/hdmi_phy_eliza: Add support for
 Synopsys-based HDMI phy on Eliza
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-6-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-6-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:31:21 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] drm/msm/hdmi: premature platform_set_drvdata() in
  msm_hdmi_phy_probe()
- [High] drm/msm/hdmi: PLL registers not reprogrammed on re-enable at
  same pixclock
- [High] drm/msm/hdmi: negative s64 values passed to unsigned
  DIV_ROUND_DOWN_ULL()
- [High] drm/msm/hdmi: 64-bit divisors truncated to 32 bits in do_div()
  and gcd()
- [High] drm/msm/hdmi: wrong tx_clk_div and rxvcosel rounding in PLL
  calculator
- [High] drm/msm/hdmi: off-by-one multiplier overflows 16-bit quotient
  register
- [High] drm/msm/hdmi: inverted vco_freq band values in
  hdmi_eliza_pll_calculator()
- [Medium] drm/msm/hdmi: premature division truncates REF_CLK_HZ 38.4
  MHz to 38 MHz
- [Medium] drm/msm/hdmi: wrong tx_clk_div above 500 MHz in
  hdmi_eliza_pll_calculator()
- [Medium] drm/msm/hdmi: wrong mpll_lut entries for 27.027 MHz and 25.2
  MHz
- [Medium] drm/msm/hdmi: missing tx_clk_div read in
  hdmi_eliza_pll_recalc_rate()
- [Medium] drm/msm/hdmi: hdmi_eliza_phy_init() ignores SRAM and TX poll
  timeouts
- [Low] drm/msm/hdmi: commit message mismatches actual core PHY changes
- [Low] drm/msm/hdmi: 32-bit overflow in pixclock * bpp in TX lane
  configuration
- [Low] drm/msm/hdmi: 32-bit overflow in hdmi_eliza_phy_tx_lane_config()
--

commit c3166c4b531d46a7ecee8df248d6db62fb922863
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

> drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
>
> Add driver for HDMI phy block from Synopsys used on Eliza SoC.  There is
> no similarity regarding older HDMI phys.
>
> Core parts for handling HDMI phy needs some adjustments as well, because
> according to programming sequence:
> 1. The HDMI PHY should be initialized before preparing its PLL.
> 2. Final power up - enabling the TX lanes - should be performed after
>    PLL is prepared.
>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

[Severity: Low]
Does the commit message match the core PHY changes in this patch?  The
init/PLL/powerup sequencing described here was already done in commit
"drm/msm/hdmi: Split PHY init from power up", whereas this patch adds
num_mmio across the PHY configs and moves platform_set_drvdata() in
msm_hdmi_phy_probe() without mentioning either change.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hd=
mi/hdmi_phy.c
> index 9a91151d7e4e6..450433ad09cfa 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c

[ ... ]

> @@ -178,13 +181,17 @@ static int msm_hdmi_phy_probe(struct platform_devic=
e *pdev)
>  	if (!phy->cfg)
>  		return -ENODEV;
> =20
> -	phy->mmio =3D msm_ioremap(pdev, "hdmi_phy");
> +	if (phy->cfg->num_mmio > 1)
> +		phy->mmio =3D msm_ioremap(pdev, "hdmi_phy");
> +	else
> +		phy->mmio =3D msm_ioremap(pdev, NULL);
>  	if (IS_ERR(phy->mmio)) {
>  		DRM_DEV_ERROR(dev, "%s: failed to map phy base\n", __func__);
>  		return -ENOMEM;
>  	}
> =20
>  	phy->pdev =3D pdev;
> +	platform_set_drvdata(pdev, phy);
> =20
>  	ret =3D msm_hdmi_phy_resource_init(phy);
>  	if (ret)

[Severity: High]
Can moving platform_set_drvdata() ahead of msm_hdmi_phy_resource_init()
expose a half-initialized or freed struct hdmi_phy to msm_hdmi_get_phy()?

msm_hdmi_get_phy() reads platform_get_drvdata() locklessly and treats any
non-NULL pointer as proof that PHY probe completed.  While probe is still
running, a concurrent caller can observe uninitialized phy->regs, phy->clks,
or runtime PM state, and if msm_hdmi_phy_resource_init() returns
-EPROBE_DEFER, device_unbind_cleanup() frees the devm-allocated phy before
clearing drvdata:

CPU0                                CPU1
msm_hdmi_phy_probe()
  platform_set_drvdata(pdev, phy)
  msm_hdmi_phy_resource_init(phy)
                                    msm_hdmi_get_phy()
                                      hdmi->phy =3D platform_get_drvdata(..=
.)
  returns -EPROBE_DEFER
device_unbind_cleanup()
  devres_release_all(dev)
  dev_set_drvdata(dev, NULL)
                                    ...
                                      msm_hdmi_phy_init(hdmi->phy, ...)
                                        <-- use-after-free

Passing phy directly into msm_hdmi_phy_pll_init() and storing it in
struct hdmi_pll_eliza would allow keeping platform_set_drvdata() at the end
of msm_hdmi_phy_probe().

[ ... ]

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c b/drivers/gpu/drm/=
msm/hdmi/hdmi_phy_eliza.c
> new file mode 100644
> index 0000000000000..a28b9df82d01c
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c

[ ... ]

> +static const struct hdmi_pll_eliza_mpll mpll_lut[] =3D {
> +	{ 25200000, { MPLL(0xb0, 0xe525, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
> +	{ 27000000, { MPLL(0xc0, 0x8000, 0, 1, 5, 2, 0, 3, 0xc, 0x11) }, },
> +	{ 27027000, { MPLL(0xc0, 0x9ccc, 4, 1, 5, 2, 0, 3, 0xb, 0x12) }, },

[Severity: Medium]
Are the mpll_lut[] entries for 27.027 MHz and 25.2 MHz programmed with the
wrong divider parameters?

The 27027000 Hz entry sets remainder =3D 4 with denominator =3D 1 (remainde=
r >=3D
denominator); denominator should be 5 for exact 27.027 MHz, otherwise
hdmi_eliza_pll_recalc_rate() reports 27027011 Hz, outside the +/- 1 Hz
tolerance in msm_hdmi_bridge_tmds_char_rate_valid().  The 25200000 Hz entry
encodes 25174822 Hz (25.2 MHz / 1.001) instead of 25200000 Hz (which is
exact at multiplier =3D 0xb2, quotient =3D 0).

[ ... ]

> +	/* expon =3D floor(log2(4.999999e9/base_rate)) */
> +	utemp =3D 4.999999e9;
> +
> +	do_div(utemp, base_rate);
> +	expon =3D fls64(utemp) - 1;

[Severity: High]
Can do_div() and DIV_ROUND_UP_ULL() silently truncate 64-bit divisors to 32
bits here and later in hdmi_eliza_pll_calculator()?

Even on 64-bit architectures, do_div() casts its divisor to uint32_t.  For
any non-LUT pixel clock >=3D 429.497 MHz, base_rate and bit_rate exceed
U32_MAX, so do_div(utemp, base_rate) and the later DIV_ROUND_UP_ULL() calls
dividing by bit_rate and base_rate truncate the divisor and cause the
calculation to fail with -EINVAL or overflow.

In addition, aux1 is 38400000000 (> U32_MAX), so gcd(aux1, aux2) exceeds
U32_MAX for common non-LUT modes such as 25.175 MHz or 40 MHz and is
truncated by DIV_ROUND_UP_ULL() (and on 32-bit builds, gcd() itself
truncates 36-bit aux1 and aux2 to unsigned long).  Using div64_u64() /
DIV64_U64_ROUND_UP() and avoiding the redundant 1000x scaling of aux1 and
aux2 avoids the truncation.

[ ... ]

> +	/* multiplier =3D 2*(floor(bit_rate) * 2**expon / ref_clk_int) -16) */
> +	multiplier =3D DIV_ROUND_UP_ULL(vco_freq, ref_clk_int);
> +	multiplier =3D 2 * (multiplier - 16 - 1);
> +	cfg->multiplier =3D multiplier;

[Severity: High]
Does computing multiplier with ceil - 1 undercount by one integer step when
vco_freq is an exact multiple of ref_clk_int?

For a non-LUT rate like 144 MHz (vco_freq =3D 2.88 GHz =3D 75 * 38.4 MHz),
DIV_ROUND_UP_ULL() returns 75 and subtracting 1 yields multiplier =3D 0x74
instead of 0x76.  That produces cfg->quotient =3D 0x10000, which
hdmi_eliza_pll_configure_pll() silently truncates to 0x0000 across the two
8-bit registers, leaving the PLL output off by ~1.3%.  Floor division via
div_u64(vco_freq, ref_clk_int) without subtracting 1 avoids this.

> +	/* f_rx_vco =3D bit_rate * 2**floor(log2(6e9/bit_rate)); */
> +	utemp =3D 6e9;
> +	f_rx_vco =3D DIV_ROUND_UP_ULL(utemp, bit_rate);
> +	f_rx_vco =3D ilog2(f_rx_vco);
> +	f_rx_vco =3D bit_rate * (1UL << f_rx_vco);

[Severity: High]
Does ceiling division in the f_rx_vco calculation misprogram cfg->rxvcosel
for non-LUT rates in [400 MHz, 500 MHz]?

For rates in (300 MHz, 600 MHz), 6e9 / bit_rate is in (1, 2), so
DIV_ROUND_UP_ULL() rounds it up to 2 instead of flooring to 1 as the comment
specifies.  Between 400 MHz and 500 MHz this doubles f_rx_vco above 5 GHz
and selects rxvcosel =3D 4 instead of 3 (compare 495 MHz in mpll_lut[], whi=
ch
uses rxvcosel =3D 3).

[ ... ]

> +	/* tx_clk_div =3D log2(round(vco_freq/base_rate) * 2) */
> +	utemp =3D DIV_ROUND_UP_ULL(vco_freq, base_rate);
> +	cfg->tx_clk_div =3D ilog2(utemp * 2);

[Severity: Medium]
Does DIV_ROUND_UP_ULL(vco_freq, base_rate) compute the wrong tx_clk_div for
non-LUT pixel clocks above 500 MHz?

When rate > 499.9999 MHz, expon is -1 and vco_freq / base_rate is 0.5, which
DIV_ROUND_UP_ULL() rounds up to 1, giving tx_clk_div =3D 1 instead of 0
(compare 594 MHz in mpll_lut[]) and halving the output pixel clock.  Setting
cfg->tx_clk_div =3D expon + 1 directly avoids this.

> +	/*
> +	 * FIXME: For rate 198000000, LUT has vco_freq 2 but calculator gives 3
> +	 * FIXME: For rate 198000000 and many others, LUT has cp_prop_holder 11,
> +	 * but calculator gives 12
> +	 */
> +	utemp =3D 3.389e9;
> +	utemp2 =3D 5e9;
> +	if (vco_freq <=3D utemp) {
> +		cfg->vco_freq =3D 2;
> +	} else if (vco_freq < utemp2) {
> +		cfg->vco_freq =3D 3;

[Severity: High]
Are the cfg->vco_freq band values inverted here?

Across all 21 entries of mpll_lut[], VCO frequencies <=3D 3.389 GHz use
vco_freq =3D 3 and VCO frequencies between 3.389 GHz and 5 GHz use
vco_freq =3D 2, the opposite of what hdmi_eliza_pll_calculator() assigns.
This also explains the FIXME above for 198 MHz.

[ ... ]

> +	/* stemp =3D (REF_CLK_MHZ/2**ref_ana_mpll_div) */
> +	stemp =3D (REF_CLK_HZ / 1000000) * precision3;

[Severity: Medium]
Does dividing REF_CLK_HZ by 1000000 before scaling by precision3 drop the
0.4 MHz fractional part of 38.4 MHz?

Integer division turns 38400000 into 38, giving stemp =3D 38000 instead of
38400 (REF_CLK_HZ / 1000) and shifting the computed cp_int_holder by 1 on
the fallback calculator path.

[ ... ]

> +	/* stemp3 =3D cp_int_param[1] * stemp; */
> +	stemp3 =3D DIV_ROUND_DOWN_ULL(stemp * cp_int_param[1], precision3);

[ ... ]

> +	/* stemp3 =3D cp_prop_param[1] * stemp; */
> +	stemp3 =3D DIV_ROUND_DOWN_ULL(stemp * cp_prop_param[1], precision3);

[Severity: High]
Can passing negative s64 products to DIV_ROUND_DOWN_ULL() corrupt
cp_int_holder and cp_prop_holder?

Both cp_int_param[1] (-679588) and cp_prop_param[1] (-1160252) are negative,
while DIV_ROUND_DOWN_ULL() casts its dividend to unsigned long long before
dividing.  That wraps the products near U64_MAX and writes bogus charge-pump
register values (0x15 and 0x1c) on every calculator invocation; div_s64() is
needed instead.

[ ... ]

> +static int hdmi_eliza_pll_prepare(struct clk_hw *hw)
> +{
> +	struct hdmi_pll_eliza *pll =3D hw_clk_to_pll(hw);
> +	struct hdmi_phy *phy =3D pll_get_phy(pll);
> +
> +	hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_CLOCK_PATTERN_CONFIG_0, BI=
T(1), BIT(1));

[Severity: High]
Are the PLL registers left unprogrammed when HDMI is re-enabled at the same
pixel clock?

On disable, hdmi_eliza_phy_deinit() asserts software reset, and on the next
enable hdmi_eliza_phy_init() resets the PHY again and overwrites
MPLLB_CONTROL_12, MISC_CONTROL_2, and MISC_CONTROL_0 (leaving MISC_CONTROL_0
at 0x7 instead of 0).  Because neither hdmipll nor
disp_cc_mdss_hdmi_pclk_clk_src bypasses CCF rate caching,
clk_core_set_rate_nolock() skips hdmi_eliza_pll_set_clk_rate() when the
requested rate matches the cached rate, so hdmi_eliza_pll_prepare() starts
the PLL with reset and overwritten registers on DPMS off/on or hotplug.

[ ... ]

> +static unsigned long hdmi_eliza_pll_recalc_rate(struct clk_hw *hw,
> +					       unsigned long parent_rate)
> +{
> +	struct hdmi_pll_eliza *pll =3D hw_clk_to_pll(hw);
> +	struct hdmi_phy *phy =3D pll_get_phy(pll);
> +	u64 rate;
> +
> +	pll->cfg.multiplier =3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CON=
TROL_3) << 8;
> +	pll->cfg.multiplier +=3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CO=
NTROL_2);
> +
> +	pll->cfg.quotient =3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONTR=
OL_7) << 8;
> +	pll->cfg.quotient +=3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONT=
ROL_6);
> +
> +	pll->cfg.remainder =3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CONT=
ROL_9) << 8;
> +	pll->cfg.remainder +=3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CON=
TROL_8);
> +
> +	pll->cfg.denominator =3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_CO=
NTROL_5) << 8;
> +	pll->cfg.denominator +=3D hdmi_phy_read(phy, REG_HDMI_ELIZA_PHY_MPLLB_C=
ONTROL_4);
> +
> +	if (!pll->cfg.denominator)
> +		return 0;
> +
> +	rate =3D hdmi_eliza_pll_vco_freq(REF_CLK_HZ, pll->cfg.multiplier,
> +				       pll->cfg.quotient, pll->cfg.remainder,
> +				       pll->cfg.denominator);
> +
> +	/* rate =3D vco_freq * 2 / (10 * 2^tx_clk_div) */
> +	rate *=3D 2;
> +	do_div(rate, 10);
> +	rate >>=3D pll->cfg.tx_clk_div;

[Severity: Medium]
Should hdmi_eliza_pll_recalc_rate() read REG_HDMI_ELIZA_PHY_MPLLB_CONTROL_1
instead of shifting by the cached pll->cfg.tx_clk_div?

When devm_clk_hw_register() calls recalc_rate() during probe,
pll->cfg.tx_clk_div is still 0, so a bootloader-initialized PLL with
tx_clk_div > 0 is reported at 2x to 32x its actual frequency.  The 8-bit
reads from MPLLB_CONTROL_2..9 also omit & 0xff masking, so any non-zero
upper bits would corrupt the reconstructed values.

[ ... ]

> +	if (pixclock * bpp >=3D HDMI_PHY_MAX_BIT_RATE)
> +		hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_TX_COMMON_CONTROL_0, BIT(=
2), 0);
> +	else
> +		hdmi_phy_update_bits(phy, REG_HDMI_ELIZA_PHY_TX_COMMON_CONTROL_0, BIT(=
2), BIT(2));

[Severity: Low]
Can pixclock * bpp overflow 32-bit unsigned long on 32-bit kernels?

For pixel clocks >=3D 178.96 MHz (such as 594 MHz 4K60), unsigned long *
unsigned int wraps below HDMI_PHY_MAX_BIT_RATE on 32-bit builds and sets
the wrong BIT(2) polarity in TX_COMMON_CONTROL_0.  Evaluating the product
in u64 arithmetic avoids the overflow.

[ ... ]

> +	if (hdmi_eliza_phy_sram_init(phy))
> +		return;
> +
> +	if (hdmi_eliza_phy_tx_ready_poll(phy))
> +		return;
> +};

[Severity: Medium]
Should hdmi_eliza_phy_init() propagate -ETIMEDOUT from SRAM and TX ready
polling instead of discarding it?

Because struct hdmi_phy_cfg::init and msm_hdmi_phy_init() return void,
msm_hdmi_bridge_atomic_pre_enable() cannot detect a PHY initialization
timeout and proceeds to prepare clocks, power up TX lanes, and enable HDMI
mode instead of unwinding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D6
