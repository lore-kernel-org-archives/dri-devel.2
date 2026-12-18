Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F419606A6A4
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2zPqlrR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1AFD10E75C;
	Fri, 18 Dec 2026 15:18:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47D4310E75C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:18:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9FE145944;
 Fri, 18 Dec 2026 15:18:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4121F000DB;
 Fri, 18 Dec 2026 15:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797607112;
 bh=ao/IvJoxRS2ptsj8SPGjgxmi6sOelNgt67CxOBgIrk0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=I2zPqlrRGZwrAoYsYmWvgpRE5VXHB6AcG5/ha3aFacLwzDetbAFeJlucxOfY57015
 9QIvNXyvJiGLgufmFbFZG0DPS+D9p39CWXjVyD3jTGZ+vzFoKHQmR52G1QfgnKU4hb
 keVcDIH/OnZ9LnUY2r9AvwuoAnoAXrl54OQhqGctRNILFKLKN7BetZ+X9ttBsfyd2q
 LVn6UdCQX69FtdGPhDfIZNj4d4Fz78kNJb0LZF6vri3LOjaWPopAqIKBJqkxHQHE8P
 Q8h3xWtxhXK39MDTKRtIqiKyxXmLu+TmumxthM/HoiuBnw+xZ8vXZ8jjOrXMsw6yYp
 ppHiX68ZBT6Jw==
Message-ID: <sashiko-outbox-277997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] drm/msm/dsi_phy_10nm: power up the digital top
 before starting the PLL
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-10nm-phy-fixes-v1-8-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
 <20261218-10nm-phy-fixes-v1-8-d1cf48dbd918@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:18:32 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/msm/dsi_phy_10nm: probe powers down active bootloader
  display
- [Medium] drm/msm/dsi_phy_10nm: pll_enable_cnt underflow poisons bias
  enables
- [Medium] drm/msm/dsi: dsi_10nm_phy_enable() clobbers bias count and
  races CMN_CTRL_0
- [Medium] drm/msm/dsi: dsi_10nm_phy_disable() resets bias count and
  races CMN_CTRL_0
- [Medium] drm/msm/dsi_phy_10nm: lazy slave setup causes asymmetric bias
  disable
- [Low] drm/msm/dsi_phy_10nm: missing Fixes trailer for commit
  28e4309ab9c2
- [Low] drm/msm/dsi: bias helpers run ndelay(250) and WARN_ON outside
  pll_enable_lock
--

commit 7688568ea776317f876424ebd951595deddea6d0
Author: Luca Weiss <luca.weiss@fairphone.com>

> drm/msm/dsi_phy_10nm: power up the digital top before starting the PLL
>
> dsi_pll_10nm_vco_prepare() de-asserts PLL_SHUTDOWNB and starts the PLL,
> but leaves the PHY digital top powered down; only dsi_10nm_phy_enable()
> sets DIGTOP_PWRDN_B. The PLL cannot lock in that state.
>
> [    0.507234] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *E=
RROR* DSI PLL(0) lock failed, status=3D0x00000000
> [    0.507320] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *E=
RROR* PLL(0) lock failed
> [    0.507375] ------------[ cut here ]------------
> [    0.507400] dsi0_phy_pll_out_dsiclk already disabled
>
> Inspired by a change for dsi_phy_7nm by Dmitry Baryshkov.
>
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

[Severity: Low]
This fixes a PLL lock failure present since the 10nm PLL clock ops were
added.  Should this include:

  Fixes: 28e4309ab9c2 ("drm/msm/dsi: Populate PLL 10nm clock ops")

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm=
/msm/dsi/phy/dsi_phy_10nm.c
> index 686f3a02199f9..4b4ceceb473e7 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
> @@ -332,7 +332,8 @@ static void dsi_pll_disable_pll_bias(struct dsi_pll_1=
0nm *pll)
>  	} /* else: =3D=3D 0 */
> =20
>  	data =3D readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
> -	data &=3D ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
> +	data &=3D ~(DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
> +		  DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB);
> =20
>  	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
>  	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);

[Severity: Medium]
Can this power down an active bootloader display during probe?

dsi_pll_10nm_init() allocates pll_10nm with pll_enable_cnt set to 0
without checking whether the PHY is already running.  pll_10nm_register()
then calls devm_clk_hw_register() -> __clk_core_init() ->
dsi_pll_10nm_vco_recalc_rate(), which bumps pll_enable_cnt from 0 to 1
and back to 0.

Clearing DIGTOP_PWRDN_B, PLL_SHUTDOWNB, and PLL_SYSTEM_MUXES blanks a
continuous splash or simple-framebuffer display before DRM handover and
can trigger display controller underruns.

[Severity: Medium]
Does an underflow of pll_enable_cnt poison every subsequent bias enable?

If dsi_10nm_phy_disable() forces pll_enable_cnt to 0 while a consumer
still holds the VCO clock prepared, the later dsi_pll_disable_pll_bias()
decrements it to -1 and returns without clamping it back to 0.

The next dsi_pll_enable_pll_bias() sees -1 as non-zero in
if (pll->pll_enable_cnt++), bumps it to 0, and skips asserting
DIGTOP_PWRDN_B and PLL_SHUTDOWNB.  Every later balanced pair then cycles
between -1 and 0, breaking PLL reads and lock; clamping to 0 avoids this.

[Severity: Medium]
Can dsi_10nm_phy_enable() lose a bias reference and let a later
vco_unprepare() power down the active PHY digital top?

dsi_10nm_phy_enable() overwrites pll->pll_enable_cnt =3D 1 instead of
incrementing it.  If dsi0vco_clk was already prepared beforehand (such as
when __clk_set_parent_before() migrates prepare_count on a reparent),
both the PHY and the prepared clock share a count of 1.

When dsi_pll_10nm_vco_unprepare() later runs before PHY disable,
dsi_pll_disable_pll_bias() drops pll_enable_cnt to 0 and clears
DIGTOP_PWRDN_B and PLL_SHUTDOWNB while the PHY is active, breaking
display output.

dsi_10nm_phy_enable() also writes 0x7f and read-modify-writes lane bits
(0x1F) in REG_DSI_10nm_PHY_CMN_CTRL_0 without holding pll_enable_lock,
racing with the bias helpers.

[Severity: Medium]
Can dsi_10nm_phy_disable() race with concurrent clock callbacks on
REG_DSI_10nm_PHY_CMN_CTRL_0 and pll_enable_cnt?

DRM bridge teardown calls dsi_10nm_phy_disable() without clk_prepare_lock,
while CCF callbacks run under clk_prepare_lock:

CPU0 (CCF callback)               CPU1 (DRM bridge teardown)
dsi_pll_enable_pll_bias()
  pll_enable_cnt: 1 -> 2
                                  dsi_10nm_phy_disable()
                                    lock(&pll->pll_enable_lock)
                                    pll->pll_enable_cnt =3D 0
                                    writel(0x00, ...CMN_CTRL_0)
                                    unlock(&pll->pll_enable_lock)
  <accesses PLL regs>             <-- DIGTOP_PWRDN_B / PLL_SHUTDOWNB off
dsi_pll_disable_pll_bias()
  pll_enable_cnt: 0 -> -1         <-- underflows refcount

Forcing pll_enable_cnt to 0 and writing 0x00 instead of calling
dsi_pll_disable_pll_bias() powers down the PHY under an active clock
caller and drives pll_enable_cnt negative.

Earlier in dsi_10nm_phy_disable(), the read-modify-write clearing lane
bits (~0x1F) in REG_DSI_10nm_PHY_CMN_CTRL_0 also runs without
pll_enable_lock and can clobber bits set by a concurrent bias enable.

> @@ -353,7 +354,8 @@ static void dsi_pll_enable_pll_bias(struct dsi_pll_10=
nm *pll)
>  	}
> =20
>  	data =3D readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
> -	data |=3D DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
> +	data |=3D DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
> +		DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
>  	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
> =20
>  	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);

[Severity: Medium]
In bonded DSI mode, can lazy initialization of pll_10nm->slave cause an
unmatched bias disable on the active slave PHY?

Setting DIGTOP_PWRDN_B here lets dsi_pll_10nm_vco_prepare() lock before
the first dsi_10nm_phy_enable(), such as during clk_disable_unused() on
SDM845 CLK_OPS_PARENT_ENABLE clocks.  Because pll_10nm->slave is only set
in dsi_10nm_phy_enable() -> dsi_10nm_set_usecase(), bringup can race:

CPU0 (clk_disable_unused)         CPU1 (dsi_mgr_phy_enable)
dsi_pll_10nm_vco_prepare(pll0)
  dsi_pll_enable_pll_bias(pll0)
  if (pll0->slave) /* NULL */
                                  dsi_10nm_phy_enable(mdsi->phy)
                                    pll0->pll_enable_cnt =3D 1
                                    pll0->slave =3D pll1
                                  dsi_10nm_phy_enable(sdsi->phy)
                                    pll1->pll_enable_cnt =3D 1
dsi_pll_10nm_vco_unprepare(pll0)
  if (pll0->slave) /* pll1 */
    dsi_pll_disable_sub(pll1)
      dsi_pll_disable_pll_bias()  <-- pll1 cnt 1 -> 0, powers down slave

Because vco_prepare() never incremented pll1->pll_enable_cnt, the
unmatched disable clears DIGTOP_PWRDN_B and PLL_SHUTDOWNB on the active
slave PHY (or underflows to -1).  Populating pll_10nm->slave when
msm_dsi_phy_set_usecase() runs would avoid this asymmetry.

[Severity: Low]
Should ndelay(250) and the INT_MAX check stay inside pll_enable_lock?

Both dsi_pll_enable_pll_bias() and dsi_pll_disable_pll_bias() unlock
pll_enable_lock before ndelay(250).  A concurrent caller (for example
dsi_10nm_pll_save_state() racing with a CCF callback) can see
pll_enable_cnt non-zero and touch PLL registers before settling finishes.

On the fast path of dsi_pll_enable_pll_bias(),
WARN_ON(pll->pll_enable_cnt =3D=3D INT_MAX) also reads pll->pll_enable_cnt
after unlocking pll_enable_lock, which is a data race on a
spinlock-protected field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-10nm-phy-f=
ixes-v1-0-d1cf48dbd918@fairphone.com?part=3D8
