Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29C6606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvkOE8JB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34A1510F0E1;
	Tue, 22 Dec 2026 22:50:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D2F910F0E1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:50:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F2F84365A;
 Tue, 22 Dec 2026 22:50:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360301F000D9;
 Tue, 22 Dec 2026 22:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797979839;
 bh=wQLPQZNZ9SBQs7fH+N9TWP/wemMw03Lo+dCRSZXb/U4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dvkOE8JBJqzJjXvpyWq6GB3pqsfa1Px678W4MGwGpxValZDeDIyb2lw6s02aQEtZP
 z/37eMjyVdu8NoGkkOKmnEZHR7Rc1R+UcHkKQ9QAcwN31SF0uRtzXZ+/6GzHthxR8i
 WaKNHsspFAhizLh0+w+rfUCJcHAKs33BhMR5UmO0e8AAVc4Z17VWHBxrb9fmTrgC0P
 RSb4DBCpfHhK1HQG2OcHnuMp75oQW6lKHBJh1wxKv+wxdR39hnsTrcdsBv6JpBfi/7
 /Z42Pkm86Ydi//2CDD2WUXvT/e3ILVae4xrWYK8wGwjr5Kdg2T2ngrJzjeNF7yIJt4
 JAhh6SVrOICvA==
Message-ID: <sashiko-outbox-285121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT 4/7] drm/meson: vclk: convert to CCF
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr>
 <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 22:50:38 +0000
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

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] drm/meson: meson_vclk_set() ignores venc_div for HDMI ENCI
  modes
- [High] drm/meson: dropped VCLK/VCLK2/VDAC mux parenting breaks CVBS
  and resume
- [High] drm/meson: dropped VCLK2 divider and soft resets break
  GXBB/GXL/GXM CVBS
- [High] drm/meson: dropping PLL init breaks GXBB/GXL/GXM handover and
  CVBS/HDMI
- [High] drm/meson: CCF conversion omits HDMI PLL CNTL0 init and G12A
  lock retry
- [High] drm/meson: sleeping clk calls in atomic vblank enable/disable
  paths
- [High] drm/meson: missing VCLK2 reset handling on GXBB/GXL/GXM CVBS
  clock setup
- [High] drm/meson: vid_pll_div reconfigured while hdmi_pll is off or
  output ungated
- [Medium] drm/meson: VPU_INTR clock refcount leaked when vsync_forced
  skips disable
- [Medium] drm/meson: uninitialized stack read of pll_params in
  meson_vclk_set()
- [Medium] drm/meson: missing return on zero HDMI_PLL rate in
  meson_vid_pll_set()
- [Medium] drm/meson: unbalanced clk enable/disable in
  meson_vclk_setup() and disable
- [Medium] drm/meson: HDMI PLL busy-wait under global CCF enable_lock
  with IRQs off
--

commit 037931e80a534e86013d21c2cdd594d2b29b1802
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: vclk: convert to CCF

This commit replaces raw HHI register writes in meson_vclk.c with Common
Clock Framework calls for the HDMI and CVBS clock paths, adds
meson_vclk_disable() for bridge teardown, and converts VPU_INTR vsync
gating in meson_venc.c to clk_prepare_enable()/clk_disable_unprepare().

[ ... ]

> diff --git a/drivers/gpu/drm/meson/meson_vclk.c b/drivers/gpu/drm/meson/m=
eson_vclk.c
> index c0be0b7655bf0..a9a9a51d6063f 100644
> --- a/drivers/gpu/drm/meson/meson_vclk.c
> +++ b/drivers/gpu/drm/meson/meson_vclk.c

[ ... ]

> @@ -133,103 +79,79 @@ enum {
> =20
>  static void meson_vid_pll_set(struct meson_drm *priv, unsigned int div)
>  {
> -	unsigned int shift_val =3D 0;
> -	unsigned int shift_sel =3D 0;
> +	unsigned long parent, rate;
> +	unsigned int mult =3D 1, divider;
> +	int ret;
> =20
> -	/* Disable vid_pll output clock */
> -	regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV, VID_PLL_EN, 0);
> -	regmap_update_bits(priv->hhi, HHI_VID_PLL_CLK_DIV, VID_PLL_PRESET, 0);
> +	parent =3D clk_get_rate(MESON_CLK(priv, HDMI_PLL));
> +	if (!parent)
> +		dev_err(priv->dev, "Error get clk HDMI_PLL\n");

[Severity: Medium]
Should this return early when parent is zero?  Falling through passes a
0 Hz rate into clk_set_rate(MESON_CLK(priv, VID_PLL_DIV), 0), where
meson_vid_pll_div_get_div(0, 0) silently matches vid_pll_div_table[0] (/2)
and misprograms the divider.  Below, a failing clk_set_rate() on
VID_PLL_DIV also falls through to clk_set_rate() on VID_PLL instead of
returning.

[ ... ]

> +	ret =3D clk_set_rate(MESON_CLK(priv, VID_PLL_DIV), rate);
> +	if (ret)
> +		dev_err(priv->dev, "Set rate vid_pll_div error: %d\n", ret);
> +	ret =3D clk_set_rate(MESON_CLK(priv, VID_PLL), rate);
> +	if (ret)
> +		dev_err(priv->dev, "Set rate vid_pll error: %d\n", ret);
>  }

[Severity: High]
Can meson_vid_pll_div_set_rate() pulse VID_PLL_PRESET here while hdmi_pll
is still disabled?  meson_vclk_set() calls meson_vid_pll_set() before
clk_prepare_enable(HDMI_TX), and __meson_clk_pll_set_rate() returns early
when the PLL is stopped (such as on cold boot or after
meson_vclk_disable()).  Neither g12a_vid_pll_div nor gxbb_vid_pll_div sets
CLK_OPS_PARENT_ENABLE (despite commit "clk: meson: g12a: enable rate
setting for vid_pll_div" intending to add it), so the cyclic shift
register is loaded without an active parent clock.

On bootloader-enabled first boot, vid_pll also has enable_count =3D=3D 0 in
CCF with VID_PLL_EN still set in hardware, so CLK_SET_RATE_GATE passes
without gating VID_PLL_EN off before reprogramming shift_sel and
shift_val.

[ ... ]

> @@ -239,104 +161,35 @@ static void meson_vid_pll_set(struct meson_drm *pr=
iv, unsigned int div)
>   */
>  static void meson_venci_cvbs_clock_config(struct meson_drm *priv)
>  {
> -	unsigned int val;
> +	unsigned long long rate;
> =20
>  	/* Setup PLL to output 1.485GHz */

[ ... ]

> +	clk_set_rate(MESON_CLK(priv, HDMI_PLL_DCO), 2970000000);

[Severity: High]
Does dropping the open-coded HHI_HDMI_PLL_CNTL2..6 setup break bootloader
display handover and CVBS/HDMI switching on GXBB, GXL, and GXM?
gxbb_hdmi_pll_dco and gxl_hdmi_pll_dco set CLK_MESON_PLL_NOINIT_ENABLED,
so meson_clk_pll_init() skips writing init_regs whenever the bootloader
left the HDMI PLL enabled, and __meson_clk_pll_set_rate() never applies
init_regs on later rate changes.

In addition, GXL/GXM previously programmed different HHI_HDMI_PLL_CNTL3
and HHI_HDMI_PLL_CNTL4 values for CVBS than for HDMI, which the single
static gxl_hdmi_pll_init_regs table cannot differentiate.

[ ... ]

>  	/* Setup the VCLK2 divider value to achieve 27MHz */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_DIV,
> -				VCLK2_DIV_MASK, (55 - 1));
> -
> -	/* select vid_pll for vclk2 */
> -	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A))
> -		regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -					VCLK2_SEL_MASK, (0 << VCLK2_SEL_SHIFT));
> -	else
> -		regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -					VCLK2_SEL_MASK, (4 << VCLK2_SEL_SHIFT));
> -
> -	/* enable vclk2 gate */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL, VCLK2_EN, VCLK2_EN);
> +	clk_set_rate(MESON_CLK(priv, VCLK2_DIV), 27000000);

[Severity: High]
Does dropping explicit VCLK_SEL, VCLK2_SEL, and CTS_VDAC_SEL parenting
break CVBS on G12A/G12B/SM1 and across suspend/resume?  In
meson-g12-common.dtsi, the mipi_dsi node assigns CLKID_VCLK2_SEL to
CLKID_GP0_PLL, so if mipi_dsi probes after vpu, VCLK2_DIV will divide
GP0_PLL instead of the 1.485 GHz VID_PLL.

meson_drm_get_clks() also skips reparenting these muxes whenever DT
provides clock-names (even though assigned-clock-parents is not required
by the binding), and meson_drv_pm_resume() never re-applies the mux
parents if HHI state is lost during suspend.

[ ... ]

> -	/* release vclk2_div_reset and enable vclk2_div */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_DIV,
> -				VCLK2_DIV_EN | VCLK2_DIV_RESET, VCLK2_DIV_EN);
> -
> -	/* enable vclk2_div1 gate */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -				VCLK2_DIV1_EN, VCLK2_DIV1_EN);
> -
> -	/* reset vclk2 */
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -				VCLK2_SOFT_RESET, VCLK2_SOFT_RESET);
> -	regmap_update_bits(priv->hhi, HHI_VIID_CLK_CNTL,
> -				VCLK2_SOFT_RESET, 0);

[Severity: High]
On GXBB, GXL, and GXM, does removing these HHI_VIID_CLK_DIV and
HHI_VIID_CLK_CNTL reset writes break CVBS clock bring-up?  Unlike
g12a_vclk2_div and g12a_vclk2, which use meson_vclk_div_ops and
meson_vclk_gate_ops to handle those bits, gxbb_vclk2_div uses
clk_regmap_divider_ops and gxbb_vclk2 uses clk_regmap_gate_ops, so
neither VCLK2_DIV_RESET nor VCLK2_SOFT_RESET is touched by CCF.

[ ... ]

>  	/* enable enci_clk */
> -	regmap_update_bits(priv->hhi, HHI_VID_CLK_CNTL2,
> -				CTS_ENCI_EN, CTS_ENCI_EN);
> +	clk_prepare_enable(MESON_CLK(priv, CTS_ENCI));
>  	/* enable vdac_clk */
> -	regmap_update_bits(priv->hhi, HHI_VID_CLK_CNTL2,
> -				CTS_VDAC_EN, CTS_VDAC_EN);
> +	clk_prepare_enable(MESON_CLK(priv, CTS_VDAC));
>  }

[Severity: High]
When CTS_ENCI and CTS_VDAC are enabled on GXBB, GXL, and GXM from a cold
boot, is anything left in the clock driver to clear VCLK2_DIV_RESET
(HHI_VIID_CLK_DIV bit 17) or pulse VCLK2_SOFT_RESET (HHI_VIID_CLK_CNTL
bit 15)?  Nothing in drivers/clk/meson/gxbb.c touches either bit, so
VCLK2_DIV_RESET can stay asserted and prevent CVBS output from clocking.

[ ... ]

> @@ -832,217 +538,68 @@ static void meson_vclk_set(struct meson_drm *priv,
>  			   unsigned int hdmi_tx_div, unsigned int venc_div,
>  			   bool hdmi_use_enci, bool vic_alternate_clock)
>  {

[ ... ]

> +	struct clk *cts_enc;
> +	struct meson_hdmi_pll_params pll_params;
> +	unsigned long long rate;
> +	int ret;
> =20
>  	/* Set HDMI PLL rate */
>  	if (!od1 && !od2 && !od3) {

[ ... ]

> +		pll_params.freq =3D pll_base_freq;
> +		meson_hdmi_pll_generic_set(priv, &pll_params);
> +		pll_base_freq =3D pll_params.freq;
> +		od1 =3D pll_params.od1 ? pll_params.od1 : 1;
> +		od2 =3D pll_params.od2 ? pll_params.od2 : 1;
> +		od3 =3D pll_params.od3 ? pll_params.od3 : 1;
> +	}

[Severity: Medium]
Can this read uninitialized stack values from pll_params.od1, od2, and
od3?  If meson_hdmi_pll_find_params() fails in
meson_hdmi_pll_generic_set(), it returns without setting those fields, so
garbage divisors and the unscaled pll_base_freq are passed into
DIV_ROUND_UP_ULL() and clk_set_rate().  Returning an error from
meson_hdmi_pll_generic_set() (or zero-initializing pll_params and bailing
out on failure) would avoid this.

[ ... ]

> +	clk_set_rate(MESON_CLK(priv, HDMI_PLL_DCO), pll_base_freq);
> +	rate =3D clk_get_rate(MESON_CLK(priv, HDMI_PLL_DCO));

[Severity: High]
On a cold boot without prior bootloader HDMI setup, does delegating to
CCF leave HHI_HDMI_PLL_CNTL/CNTL0 analog control bits and pre-divider N=3D1
unprogrammed?  The init_regs tables in gxbb.c and g12a.c omit
HHI_HDMI_PLL_CNTL/CNTL0, and gxbb_hdmi_prediv, gxl_hdmi_prediv, and
g12a_hdmi_prediv all use clk_regmap_divider_ro_ops.

On G12A, g12a_hdmi_pll_dco.l also checks only lock bit 30 with a single
reset attempt instead of polling both bits 31:30 and retrying the reset
pulse as the removed code did, risking premature lock detection or lock
failure.

[ ... ]

> +	rate =3D clk_get_rate(MESON_CLK(priv, VCLK_DIV));
> +	ret =3D clk_set_rate(MESON_CLK(priv, HDMI_TX), DIV_ROUND_CLOSEST_ULL(ra=
te, hdmi_tx_div));
> +	if (ret)
> +		dev_err(priv->dev, "Set rate hdmi_tx error: %d\n", ret);
> +	clk_prepare_enable(MESON_CLK(priv, HDMI_TX));

[Severity: Medium]
Does enabling the HDMI PLL via clk_prepare_enable() introduce a long
IRQ-off busy-wait regression?  Because meson_clk_pll_ops hooks
meson_clk_pll_enable() on .enable rather than .prepare,
clk_core_enable_lock() holds the global CCF enable_lock spinlock with
local IRQs disabled while meson_clk_pll_wait_lock() spins in udelay(20)
for up to 100 ms (and up to 200 ms under prepare_lock on clk_set_rate()
rollback), whereas the previous code used sleeping
regmap_read_poll_timeout() with IRQs enabled.

[ ... ]

> +	if (hdmi_use_enci) {
> +		clk_set_parent(MESON_CLK(priv, CTS_ENCI_SEL), MESON_CLK(priv, VCLK_DIV=
1));
> +		cts_enc =3D MESON_CLK(priv, CTS_ENCI);
> +	} else {
> +		cts_enc =3D MESON_CLK(priv, CTS_ENCP);
> +		ret =3D clk_set_rate(cts_enc, DIV_ROUND_CLOSEST_ULL(rate, venc_div));
> +		if (ret)
> +			dev_err(priv->dev, "Set rate cts_encp error: %d\n", ret);
> +	}

[Severity: High]
Does this break interlaced 480i and 576i HDMI ENCI modes by ignoring
venc_div?  For DRM_MODE_FLAG_DBLCLK modes, meson_encoder_hdmi_set_vclk()
passes vclk_freq =3D 54 MHz and venc_freq =3D 27 MHz (venc_div =3D 2), so
unconditionally reparenting CTS_ENCI_SEL to VCLK_DIV1 clocks CTS_ENCI at
54 MHz instead of 27 MHz.  Both gxbb_cts_enci_sel and g12a_cts_enci_sel
also set CLK_SET_RATE_NO_REPARENT and vclk_div2 is not in the VPU clock
list, so CCF cannot select vclk_div2.

[ ... ]

> @@ -1129,3 +686,20 @@ void meson_vclk_setup(struct meson_drm *priv, unsig=
ned int target,
>  		       hdmi_use_enci, vic_alternate_clock);
>  }
>  EXPORT_SYMBOL_GPL(meson_vclk_setup);
> +
> +void meson_vclk_disable(struct meson_drm *priv, unsigned int target, boo=
l hdmi_use_enci)
> +{
> +	if (target =3D=3D MESON_VCLK_TARGET_CVBS) {
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_VDAC));
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_ENCI));
> +		return;
> +	}
> +
> +	if (hdmi_use_enci)
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_ENCI));
> +	else
> +		clk_disable_unprepare(MESON_CLK(priv, CTS_ENCP));
> +
> +	clk_disable_unprepare(MESON_CLK(priv, HDMI_TX));
> +}
> +EXPORT_SYMBOL_GPL(meson_vclk_disable);

[Severity: Medium]
Can meson_vclk_disable() underflow the clock prepare/enable refcounts?
The clk_prepare_enable() calls in meson_vclk_set() and
meson_venci_cvbs_clock_config() ignore return values (and
meson_clk_pll_enable() can fail with -EIO on lock timeout), and
meson_vclk_setup() and the bridge atomic_enable() callbacks have early
error returns that skip enabling the clocks, yet atomic_disable()
unconditionally calls meson_vclk_disable().  Tracking enabled state and
rolling back on failure would keep enable/disable balanced.

[ ... ]

> diff --git a/drivers/gpu/drm/meson/meson_venc.c b/drivers/gpu/drm/meson/m=
eson_venc.c
> index 4abd0c09b442e..d090ad30fe0e2 100644
> --- a/drivers/gpu/drm/meson/meson_venc.c
> +++ b/drivers/gpu/drm/meson/meson_venc.c
> @@ -1957,12 +1959,29 @@ void meson_venc_enable_vsync(struct meson_drm *pr=
iv)
>  		writel_relaxed(VENC_INTCTRL_ENCI_LNRST_INT_EN,
>  			       priv->io_base + _REG(VENC_INTCTRL));
>  	}
> -	regmap_update_bits(priv->hhi, HHI_GCLK_MPEG2, BIT(25), BIT(25));
> +
> +	if (priv->venc.vsync_clk_enabled)
> +		return 0;
> +
> +	ret =3D clk_prepare_enable(priv->clks[MESON_CLK_VPU_INTR].clk);

[Severity: High]
Can clk_prepare_enable() and clk_disable_unprepare() be called here in
atomic context?  DRM invokes enable_vblank() via drm_vblank_enable() with
dev->vbl_lock and dev->vblank_time_lock spinlocks held, and invokes
disable_vblank() via drm_vblank_disable_and_save() with those spinlocks
held and IRQs disabled (including from the vblank_disable_fn() timer
softirq and meson_crtc_irq() hardirq).

Both helpers acquire the sleeping global CCF prepare_lock mutex, which
triggers sleep-in-atomic warnings and can deadlock if prepare_lock is
contended.  Preparing MESON_CLK_VPU_INTR once at bind time and using only
clk_enable()/clk_disable() in the vblank callbacks would avoid sleeping.

[ ... ]

>  void meson_venc_disable_vsync(struct meson_drm *priv)
>  {
> -	regmap_update_bits(priv->hhi, HHI_GCLK_MPEG2, BIT(25), 0);
> +	if (priv->venc.vsync_clk_enabled) {
> +		clk_disable_unprepare(priv->clks[MESON_CLK_VPU_INTR].clk);
> +		priv->venc.vsync_clk_enabled =3D false;
> +	}
>  	writel_relaxed(0, priv->io_base + _REG(VENC_INTCTRL));
>  }

[Severity: Medium]
Does this leak a clock enable reference on MESON_CLK_VPU_INTR when OSD1
AFBC is active?  meson_crtc_irq() sets meson_crtc->vsync_forced =3D true
for AFBC, and neither meson_g12a_crtc_atomic_disable() nor
meson_crtc_atomic_disable() clears it before calling
drm_crtc_vblank_off().

Because meson_crtc_disable_vblank() skips meson_venc_disable_vsync() when
vsync_forced is true, the clock stays enabled across suspend and leaks a
prepare/enable reference on meson_drv_unbind() and meson_drv_shutdown().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-aml-drm-to=
-ccf-v1-0-da0a6effd5ab@aliel.fr?part=3D4
