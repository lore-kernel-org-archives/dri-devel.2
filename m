Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BCA606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAdZ7l5X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C27871137A1;
	Fri, 18 Dec 2026 15:05:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86CB41137A1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:05:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4DA5F410C8;
 Fri, 18 Dec 2026 15:05:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9831F000DB;
 Fri, 18 Dec 2026 15:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797606318;
 bh=FAO0Fx36ZyzCtT9KSR9kQuAiRe8ob95S/1R7SpE2U+E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XAdZ7l5XdYm9pZUqsksWBiq+kDMOSKtEEnC7c+CEgWHMHzb9wyLBfTSbJirPWsC7h
 JZuGANvGlzvl2I0mF7muOGQ307bPsD7aotcEfigf1mbd3Y2N/GjjmwkdAOaKnLUhny
 icsMjHkTRlNCwhbEY/0u9TS0ETxjv+1Er1BSk9K0g356SbI2TeQIS95lUqhCJyF8K1
 3pOCZGbwznX2FVn3i/R7NYIGn90gL8ZaimPpb+3nwP29uiIlkRN4xHwiz4+Z/l0uhx
 WWKbFvCweI71d6VktZC7fKc4R++6yHvs7qWOwXx5oAvoBm+LfUD4hbkVt+P2tQHjBC
 ila6wPBILKa5A==
Message-ID: <sashiko-outbox-277980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] drm/msm/dsi_phy_10nm: Fix reading zero as PLL rates
 when unprepared
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-10nm-phy-fixes-v1-7-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
 <20261218-10nm-phy-fixes-v1-7-d1cf48dbd918@fairphone.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:05:17 +0000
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] drm/msm: phy enable/disable overwrites pll_enable_cnt, racing
  with CCF
- [Medium] drm/msm: unclamped pll_enable_cnt underflow breaks
  dsi_pll_enable_pll_bias()
- [Medium] drm/msm: dsi_pll_10nm_init() tears down active bootloader PLL
  bias
- [Medium] drm/msm: dsi_pll_10nm_vco_prepare() leaks pll_enable_cnt on
  lock error
- [Medium] drm/msm: PLL bias 250ns delay unlocked or missing in
  dsi_phy_10nm
- [Medium] drm/msm: unlocked PHY_CMN_CTRL_0 writes in 10nm PHY enable
  and disable
- [Low] drm/msm: unlocked read of pll_enable_cnt in
  dsi_pll_enable_pll_bias()
- [Low] drm/msm: dsi_10nm_phy_disable() omits clearing PLL_SYSTEM_MUXES
- [Low] drm/msm: missing Fixes trailer for 28e4309ab9c2 on bug-fix
  commit
--

commit 913f54046d62054e08eb8af8544f2661293f6b72
Author: Luca Weiss <luca.weiss@fairphone.com>

> drm/msm/dsi_phy_10nm: Fix reading zero as PLL rates when unprepared
>
> Hardware Programming Guide for DSI PHY says that PLL_SHUTDOWNB and
> DIGTOP_PWRDN_B have to be asserted for any PLL register access.
> Whenever dsi_pll_10nm_vco_recalc_rate() or dsi_pll_10nm_vco_set_rate()
> were called on unprepared PLL, driver read values of zero leading to all
> sort of further troubles, like failing to set pixel and byte clock
> rates.
>
> Asserting the PLL shutdown bit is done by dsi_pll_enable_pll_bias() (and
> corresponding dsi_pll_disable_pll_bias()) which are called through the
> code, including from PLL .prepare() and .unprepare() callbacks.
>
> The .set_rate() and .recalc_rate() can be called almost anytime from
> external users including times when PLL is or is not prepared, thus
> driver should not interfere with the prepare status.
>
> Implement simple reference counting for the PLL bias, so
> set_rate/recalc_rate will not change the status of prepared PLL.
>
> And program PLL_SYSTEM_MUXES on the first PHY enable then as well.
>
> Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski, with Xu
> Qianhui's "program PLL_SYSTEM_MUXES on the first PHY enable" squashed
> in.
>
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

[Severity: Low]
This fixes unprepared PLL register accesses going back to when the 10nm
PLL clock ops were introduced.  Should this include:

  Fixes: 28e4309ab9c2 ("drm/msm/dsi: Populate PLL 10nm clock ops")

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm=
/msm/dsi/phy/dsi_phy_10nm.c
> index d82da58bb644b..686f3a02199f9 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c

[ ... ]

> @@ -304,25 +316,48 @@ static int dsi_pll_10nm_lock_status(struct dsi_pll_=
10nm *pll)
> =20
>  static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
>  {
> +	unsigned long flags;
>  	u32 data;
> =20
> +	spin_lock_irqsave(&pll->pll_enable_lock, flags);
> +	--pll->pll_enable_cnt;
> +	if (pll->pll_enable_cnt < 0) {
> +		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
> +		DRM_DEV_ERROR_RATELIMITED(&pll->phy->pdev->dev,
> +					  "bug: imbalance in disabling PLL bias\n");
> +		return;
> +	} else if (pll->pll_enable_cnt > 0) {
> +		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
> +		return;
> +	} /* else: =3D=3D 0 */

[Severity: Medium]
Does leaving pll_enable_cnt at -1 on underflow break subsequent
dsi_pll_enable_pll_bias() calls?

In dsi_pll_enable_pll_bias(), if (pll->pll_enable_cnt++) treats -1 as
non-zero, increments it to 0, and returns early without enabling PLL bias.
Every later balanced enable/disable pair then oscillates between -1 and 0
with bias off, leaving PLL reads returning zero until dsi_10nm_phy_enable()
resets the counter.  Clamping pll_enable_cnt back to 0 on underflow (or
checking for 0 before decrementing) avoids the stuck state.

>  	data =3D readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
>  	data &=3D ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
> =20
>  	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
>  	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
> +	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
>  	ndelay(250);
>  }
> =20
>  static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
>  {
> +	unsigned long flags;
>  	u32 data;
> =20
> +	spin_lock_irqsave(&pll->pll_enable_lock, flags);
> +	if (pll->pll_enable_cnt++) {
> +		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
> +		WARN_ON(pll->pll_enable_cnt =3D=3D INT_MAX);
> +		return;
> +	}

[Severity: Low]
Does WARN_ON(pll->pll_enable_cnt =3D=3D INT_MAX) cause a data race now that
pll->pll_enable_lock has already been released?

It also checks for INT_MAX only after incrementing, so it cannot prevent
signed integer overflow.  Checking or capturing the counter into a local
variable before unlocking avoids both.

>  	data =3D readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
>  	data |=3D DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
>  	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
> =20
>  	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
> +	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
>  	ndelay(250);
>  }

[Severity: Medium]
Can a concurrent caller access PLL registers before the 250ns bias
settling delay completes?

Releasing pll->pll_enable_lock before ndelay(250) lets another thread take
the fast path and read or write pll_base registers immediately:

CPU0                              CPU1
dsi_pll_enable_pll_bias()
  lock(&pll_enable_lock)
  pll_enable_cnt++ (0 -> 1)
  writel(..., CMN_CTRL_0)
  writel(0xc0, PLL_SYSTEM_MUXES)
  unlock(&pll_enable_lock)
                                  dsi_pll_enable_pll_bias()
                                    lock(&pll_enable_lock)
                                    pll_enable_cnt++ (1 -> 2)
                                    unlock(&pll_enable_lock)
                                    return
                                  readl(pll_base + ...) <-- before 250ns
  ndelay(250)

The same applies to dsi_pll_disable_pll_bias(), where a concurrent enable
can run before the 250ns power-down delay finishes, and to
dsi_10nm_phy_enable(), which sets pll_enable_cnt =3D 1 without any
ndelay(250).  Running ndelay(250) inside pll->pll_enable_lock in all three
places keeps callers from racing the settling window.

[Severity: Medium]
Now that dsi_pll_enable_pll_bias() is reference-counted, does
dsi_pll_10nm_vco_prepare() leak pll_enable_cnt on PLL lock failure?

After incrementing pll_enable_cnt on pll_10nm and pll_10nm->slave,
dsi_pll_10nm_vco_prepare() returns on error without disabling PLL bias or
clearing REG_DSI_10nm_PHY_CMN_PLL_CNTRL:

drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c:dsi_pll_10nm_vco_prepare() {
    ...
	dsi_pll_enable_pll_bias(pll_10nm);
	if (pll_10nm->slave)
		dsi_pll_enable_pll_bias(pll_10nm->slave);
    ...
	rc =3D dsi_pll_10nm_lock_status(pll_10nm);
	if (rc) {
		DRM_DEV_ERROR(dev, "PLL(%d) lock failed\n", pll_10nm->phy->id);
		goto error;
	}
    ...
error:
	return rc;
}

Because the clock framework does not invoke .unprepare() when .prepare()
fails, the leaked reference keeps PLL bias enabled until a subsequent
dsi_10nm_phy_disable() zeroes pll_enable_cnt.

[ ... ]

> @@ -717,8 +757,10 @@ static int dsi_pll_10nm_init(struct msm_dsi_phy *phy)
> =20
>  	spin_lock_init(&pll_10nm->postdiv_lock);
>  	spin_lock_init(&pll_10nm->pclk_mux_lock);
> +	spin_lock_init(&pll_10nm->pll_enable_lock);
> =20
>  	pll_10nm->phy =3D phy;
> +	phy->pll_data =3D pll_10nm;
> =20
>  	ret =3D pll_10nm_register(pll_10nm, phy->provided_clocks->hws);

[Severity: Medium]
Does this tear down an active bootloader PLL during probe?

pll_10nm->pll_enable_cnt starts at 0 without checking whether hardware PLL
bias is already active.  During pll_10nm_register(), devm_clk_hw_register()
calls dsi_pll_10nm_vco_recalc_rate() (and dsi_pll_10nm_init() later calls
msm_dsi_phy_pll_save_state() and dsi_pll_10nm_vco_recalc_rate()), each
transitioning pll_enable_cnt 0 -> 1 -> 0.

That clears PLL_SHUTDOWNB and zeroes PLL_SYSTEM_MUXES on a running
bootloader display before handover, and leaves PLL bias disabled right
before pll_10nm_register() registers dsiX_pll_out_div_clk.

[ ... ]

> @@ -848,10 +892,14 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *=
phy,
>  		return -EINVAL;
>  	}
> =20
> +	spin_lock_irqsave(&pll->pll_enable_lock, flags);
> +	pll->pll_enable_cnt =3D 1;
>  	/* de-assert digital and pll power down */
>  	data =3D DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
>  	       DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
>  	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
> +	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
> +	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);

[Severity: Medium]
Does unconditionally assigning pll->pll_enable_cnt =3D 1 here (and =3D 0 in
dsi_10nm_phy_disable()) race with concurrent clock callbacks?

Because dsi_10nm_phy_enable() and dsi_10nm_phy_disable() run without the
clock framework's prepare_lock, a concurrent dsi_pll_10nm_vco_recalc_rate()
or dsi_pll_10nm_vco_set_rate() can hold a bias reference across them:

CPU0 (CCF)                        CPU1 (DRM bridge)
dsi_pll_10nm_vco_recalc_rate()
  dsi_pll_enable_pll_bias()
    pll_enable_cnt++ (0 -> 1)
                                  dsi_10nm_phy_enable()
                                    pll_enable_cnt =3D 1  <-- drops CPU0 ref
  readl(pll_base + ...)
  dsi_pll_disable_pll_bias()
    --pll_enable_cnt (1 -> 0)
    clears PLL_SHUTDOWNB          <-- bias off while PHY is active

Similarly, dsi_10nm_phy_disable() setting pll_enable_cnt =3D 0 and clearing
CMN_CTRL_0 powers down bias mid-access for a concurrent clock callback and
causes its matching disable to underflow pll_enable_cnt to -1.  In
addition, if dsi_10nm_set_usecase() fails later in dsi_10nm_phy_enable(),
the early return leaves pll_enable_cnt stuck at 1 because
msm_dsi_phy_enable() skips ops.disable() on error.

[Severity: Medium]
Are the remaining REG_DSI_10nm_PHY_CMN_CTRL_0 writes in
dsi_10nm_phy_enable() and dsi_10nm_phy_disable() missing
pll->pll_enable_lock?

Later in dsi_10nm_phy_enable(), writel(0x7f, ...) and the read-modify-write
setting the 0x1F lane bits touch REG_DSI_10nm_PHY_CMN_CTRL_0 without
holding pll->pll_enable_lock, as does the read-modify-write clearing 0x1F
in dsi_10nm_phy_disable().  A concurrent dsi_pll_enable_pll_bias() or
dsi_pll_disable_pll_bias() read-modify-write on the same register can
clobber the lane power-up bits or PLL_SHUTDOWNB.

[ ... ]

> @@ -930,8 +980,12 @@ static void dsi_10nm_phy_disable(struct msm_dsi_phy =
*phy)
>  	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
>  	writel(0, base + REG_DSI_10nm_PHY_CMN_LANE_CTRL0);
> =20
> +	spin_lock_irqsave(&pll->pll_enable_lock, flags);
> +	pll->pll_enable_cnt =3D 0;
>  	/* Turn off all PHY blocks */
>  	writel(0x00, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
> +	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);

[Severity: Low]
Should dsi_10nm_phy_disable() clear REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES to 0
before zeroing REG_DSI_10nm_PHY_CMN_CTRL_0?

Because dsi_10nm_phy_enable() now seeds pll_enable_cnt =3D 1 and writes 0xc0
to PLL_SYSTEM_MUXES, dsi_pll_10nm_vco_unprepare() drops pll_enable_cnt from
2 to 1 and returns early without clearing PLL_SYSTEM_MUXES.  Zeroing
CMN_CTRL_0 here without first clearing PLL_SYSTEM_MUXES drops the symmetric
teardown step that previously ran on every display disable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-10nm-phy-f=
ixes-v1-0-d1cf48dbd918@fairphone.com?part=3D7
