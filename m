Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87CF606A324
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIGYKPEG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4543910E96D;
	Mon,  7 Dec 2026 05:26:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6FFD10EA51
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:26:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5D46A60E46;
 Mon,  7 Dec 2026 05:26:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50AC1F00936;
 Mon,  7 Dec 2026 05:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796621172;
 bh=zAFWt3ejxsvxFTSVZkGukvUYIZeOELtMKXVBubr0Hn0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HIGYKPEGnxl4ka24hv6GQMF3sil/hJK4Q/8NJC/p774L6ssq5uQH35hKjRlofXCp9
 YCQBQEykKgBs+A2OGh0PE1oGZw4Hf2AF0N8jCDFKMqXp0Z9TdATrbnk11BxFOBLn0g
 1WX5kx1uiAc0m9D64jVhurq0OL7rhZq0M+nd1E2EU6qtEHPKdxpMkoS1V+xzqm2Fcp
 B2KPXoq61agZk3x6tYRbB8kPehMfVX6mKb5QURW1XStV+4xl8/1Ys+YFACI/MrnLDQ
 NVZL0U4ZZVVZllul9omjXgrJgqso1WK9psSGD4FqL1c1bztFq3eflg050ZHE0XMifk
 lDstNoFONBj7w==
Message-ID: <sashiko-outbox-253356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] drm/msm/hdmi: Add HDMI for Eliza SoC
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-5-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:26:11 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/msm/hdmi: phy_iface_clk rate conflicts with read-only Eliza
  divider
- [Medium] drm/msm/hdmi: mishandled negative dev_pm_opp_get_opp_count()
  return
- [Medium] drm/msm/hdmi: unlocked hdmi->power_on read and PHY/clk race
  in mode check
- [Medium] drm/msm/hdmi: clk_round_rate() skipped when hdmi->power_on is
  false
- [Medium] drm/msm/hdmi: OPP vote leaked on clk_prepare_enable() failure
- [Medium] drm/msm/hdmi: unbalanced clk_disable_unprepare() in
  atomic_post_disable()
- [Low] drm/msm/hdmi: incomplete commit message and mixed DPU1/HDMI
  changes
- [Low] drm/msm/hdmi: unused pll field added to struct hdmi_phy
--

commit 7886b0a3eb76d2c7e6a5e1e06ef1bf4a45eae667
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

> drm/msm/hdmi: Add HDMI for Eliza SoC
>
> Qualcomm Eliza SoC with DPU v12.4 comes with HDMI on INTF_11 with
> additional INTR registers.  The device clocks look different comparing
> to last variant of HDMI from MSM8998.
>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

[Severity: Low]
This commit message doesn't mention the rework of
msm_hdmi_bridge_tmds_char_rate_valid() (adding OPP ceiling checks, a
600 MHz pixel clock cap, power_on gating around clk_round_rate(), and
+/-1 Hz rate tolerance) or the new pll field in struct hdmi_phy.  It
also mixes DPU1 catalog/interrupt changes with HDMI TX driver changes,
which makes the patch harder to bisect and review; splitting the DPU1
and HDMI parts and documenting the mode-validation changes would help.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/h=
dmi.h
> index 306b988bca727..2fa9bec455b42 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.h
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.h

[ ... ]

> @@ -171,6 +174,7 @@ struct hdmi_phy {
>  	struct platform_device *pdev;
>  	void __iomem *mmio;
>  	struct hdmi_phy_cfg *cfg;
> +	void *pll;
>  	const struct hdmi_phy_funcs *funcs;
>  	struct regulator_bulk_data *regs;
>  	struct clk **clks;

[Severity: Low]
Is this pll field needed?  Nothing uses it in this commit, and across
the rest of the series commit "drm/msm/hdmi_phy_eliza: Add support for
Synopsys-based HDMI phy on Eliza" only assigns phy->pll =3D pll in
msm_hdmi_pll_eliza_init() without ever reading it.

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm=
/hdmi/hdmi_bridge.c
> index 655ca0598eea9..e3dae928b9555 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c

[ ... ]

> @@ -29,18 +41,39 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *br=
idge)
>  	struct hdmi *hdmi =3D hdmi_bridge->hdmi;
>  	int ret;
> =20
> +	msm_hdmi_clk_reparent(hdmi);
>  	if (hdmi->extp_clk) {
> +		/*
> +		 * Set rate to hdmi->pixclock: PCLK_CLK_SRC and PCLK_CLK
> +		 * Set rate to hdmi->pixclock/2: INTF_CLK and PCLK_DIV_CLK_SRC
> +		 * Set rate to hdmi->pixclock: HDMI PHY PLL
> +		 */
>  		DBG("pixclock: %lu", hdmi->pixclock);
> =20
>  		ret =3D dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>  		if (ret)
>  			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);
> =20
> +		ret =3D clk_set_rate(hdmi->pixel_src_clk, hdmi->pixclock);
> +		if (ret)
> +			DRM_DEV_ERROR(dev->dev, "failed to set pixel src clk rate: %d\n", ret=
);
> +
> +		ret =3D clk_set_rate(hdmi->phy_iface_clk, hdmi->pixclock / 2);
> +		if (ret)
> +			DRM_DEV_ERROR(dev->dev, "failed to set pixel iface clk rate: %d\n", r=
et);

[Severity: High]
Can clk_set_rate(hdmi->phy_iface_clk, hdmi->pixclock / 2) actually
program the divide-by-2 divider on Eliza without clobbering
pixel_src_clk and the HDMI PHY PLL?

On Eliza, phy_iface is DISP_CC_MDSS_HDMI_INTF_CLK, whose parent
disp_cc_mdss_hdmi_pclk_div_clk_src is registered read-only with
CLK_SET_RATE_PARENT:

drivers/clk/qcom/dispcc-eliza.c:disp_cc_mdss_hdmi_pclk_div_clk_src {
	...
	.clkr.hw.init =3D &(const struct clk_init_data) {
		.name =3D "disp_cc_mdss_hdmi_pclk_div_clk_src",
		.parent_hws =3D (const struct clk_hw*[]) {
			&disp_cc_mdss_hdmi_pclk_clk_src.clkr.hw,
		},
		.num_parents =3D 1,
		.flags =3D CLK_SET_RATE_PARENT,
		.ops =3D &clk_regmap_div_ro_ops,
	},
};

Because clk_regmap_div_ro_ops has no .set_rate callback,
divider_ro_determine_rate() propagates (pixclock / 2) * current_div up
to disp_cc_mdss_hdmi_pclk_clk_src and mdss_hdmi_phy instead of updating
the divider.  If the divider register is at its reset value of 0
(div =3D 1), this halves pixel_src_clk, extp_clk, and the PLL rate on
every modeset; even if pre-set to div =3D 2, odd pixel clock rates are
truncated and re-program the parent RCG and PLL.

>  		ret =3D clk_prepare_enable(hdmi->extp_clk);
>  		if (ret) {
>  			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
>  			return ret;
>  		}
> +
> +		ret =3D clk_prepare_enable(hdmi->phy_iface_clk);
> +		if (ret) {
> +			DRM_DEV_ERROR(dev->dev, "failed to enable phy iface clk: %d\n", ret);
> +			clk_disable_unprepare(hdmi->extp_clk);
> +			return ret;
> +		}
>  	}

[Severity: Medium]
Do these error paths leak the OPP vote acquired by dev_pm_opp_set_rate()
above?

If clk_prepare_enable() fails for extp_clk or phy_iface_clk,
msm_hdmi_clk_prepare() returns without calling
dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL), and its caller
msm_hdmi_bridge_atomic_pre_enable() unwinds via err_clk_prepare without
clearing the OPP vote either, leaving the performance-state vote pinned.

> @@ -65,6 +98,7 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *b=
ridge)
>  	struct hdmi *hdmi =3D hdmi_bridge->hdmi;
> =20
>  	if (hdmi->extp_clk) {
> +		clk_disable_unprepare(hdmi->phy_iface_clk);
>  		clk_disable_unprepare(hdmi->extp_clk);
>  		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
>  	}

[Severity: Medium]
Can msm_hdmi_bridge_atomic_post_disable() call clk_disable_unprepare()
on clocks that were never enabled?

Because atomic_pre_enable returns void, if
msm_hdmi_bridge_atomic_pre_enable() fails early in
msm_hdmi_phy_resource_enable(), msm_hdmi_power_on(), or
msm_hdmi_clk_prepare(), DRM still calls
msm_hdmi_bridge_atomic_post_disable() on disable.  There,
msm_hdmi_phy_powerdown(), msm_hdmi_clk_unprepare(), and
msm_hdmi_phy_deinit() run before the if (hdmi->power_on) guard, causing
CCF enable/prepare count underflow warnings on phy_iface_clk and
extp_clk and running PHY teardown while PHY resources are off.

> @@ -467,21 +501,60 @@ static enum drm_mode_status msm_hdmi_bridge_tmds_ch=
ar_rate_valid(const struct dr
>  	 * mdp4/dtv stuff where pixel clk is assigned to mdp/encoder
>  	 * instead):
>  	 */
> -	if (kms->funcs->round_pixclk)
> +	if (kms->funcs->round_pixclk) {
>  		actual =3D kms->funcs->round_pixclk(kms,
>  						  tmds_rate,
>  						  hdmi_bridge->hdmi->encoder);
> -	else if (hdmi->extp_clk)
> -		actual =3D clk_round_rate(hdmi->extp_clk, tmds_rate);
> -	else
> -		actual =3D tmds_rate;
> +		DBG("requested=3D%lld, actual=3D%ld", tmds_rate, actual);
> +
> +		if (actual !=3D tmds_rate)
> +			return MODE_CLOCK_RANGE;
> +		return MODE_OK;
> +	} else if (!dev_pm_opp_get_opp_count(&hdmi->pdev->dev)) {
> +		if (hdmi->extp_clk)
> +			actual =3D clk_round_rate(hdmi->extp_clk, tmds_rate);
> +		else
> +			actual =3D tmds_rate;
> +
> +		if (actual !=3D tmds_rate)
> +			return MODE_CLOCK_RANGE;
> +		return MODE_OK;
> +	} else {
> +		struct dev_pm_opp *opp;
> +		unsigned long pclk_rate =3D tmds_rate;
> +
> +		if (mode->clock > 600000)
> +			return MODE_CLOCK_HIGH;
> +
> +		opp =3D dev_pm_opp_find_freq_ceil(&hdmi->pdev->dev, &pclk_rate);
> +		if (!IS_ERR(opp)) {
> +			dev_pm_opp_put(opp);
> +		} else if (PTR_ERR(opp) =3D=3D -ERANGE) {
> +			/*
> +			 * An empty table is created by devm_pm_opp_set_clkname() even
> +			 * if there is none. Thus find_freq_ceil will still return
> +			 * -ERANGE in such case.
> +			 */
> +			return MODE_CLOCK_RANGE;
> +		} else {
> +			return MODE_ERROR;
> +		}

[Severity: Medium]
Should this check dev_pm_opp_get_opp_count(&hdmi->pdev->dev) <=3D 0
instead of !dev_pm_opp_get_opp_count(&hdmi->pdev->dev)?

When no OPP table is attached to &hdmi->pdev->dev (for example when
optional extp_clk is absent and DT has no OPP table),
dev_pm_opp_get_opp_count() returns -ENODEV.  Negating -ENODEV is false,
so execution skips the fallback branch and enters the OPP lookup else
branch, where dev_pm_opp_find_freq_ceil() returns ERR_PTR(-ENODEV) and
rejects every display mode with MODE_ERROR.  The comment about an empty
table returning -ERANGE in the else branch is also stale, since a zero
count is already handled above.

> -	DBG("requested=3D%lld, actual=3D%ld", tmds_rate, actual);
> +		/*
> +		 * Don't round rate when pixclock is not properly parented or
> +		 * PHY block is off, because it would return useless rate.
> +		 */
> +		if (hdmi->power_on && hdmi->extp_clk)
> +			actual =3D clk_round_rate(hdmi->extp_clk, tmds_rate);
> +		else
> +			actual =3D tmds_rate;
> =20
> -	if (actual !=3D tmds_rate)
> -		return MODE_CLOCK_RANGE;
> +		/* 174499999 Hz for 174500000 Hz is fine */
> +		if ((actual >=3D tmds_rate - 1) && (actual <=3D tmds_rate + 1))
> +			return MODE_OK;
> =20
> -	return 0;
> +		return MODE_CLOCK_RANGE;
> +	}

[Severity: Medium]
Can reading hdmi->power_on without hdmi->state_mutex race with bridge
enable and disable?

struct hdmi documents hdmi->state_mutex as protecting hdmi->power_on,
and non-blocking commit workers run atomic_pre_enable/post_disable
concurrently with connector mode probing or atomic check:

CPU0 (mode probe / atomic check)      CPU1 (commit work)
msm_hdmi_bridge_tmds_char_rate_valid  msm_hdmi_bridge_atomic_pre_enable()
                                        mutex_lock(&hdmi->state_mutex)
                                        hdmi->power_on =3D true
                                        mutex_unlock(&hdmi->state_mutex)
  if (hdmi->power_on && extp_clk)
    clk_round_rate(extp_clk, ...)     <-- PHY uninit, clk unparented
                                        msm_hdmi_phy_init()
                                        msm_hdmi_clk_prepare()
                                          msm_hdmi_clk_reparent()

Similarly, msm_hdmi_bridge_atomic_post_disable() powers down and
deinitializes the PHY and unprepares clocks before clearing
hdmi->power_on, so an unlocked reader can still call clk_round_rate()
after teardown and spuriously reject valid modes with MODE_CLOCK_RANGE.

[Severity: Medium]
Does gating clk_round_rate() on hdmi->power_on skip pixel clock
validation on initial mode probing and initial modesets?

During initial connector probing and initial modeset atomic_check()
(before atomic_pre_enable() runs), hdmi->power_on is false, so this
branch forces actual =3D tmds_rate and returns MODE_OK for any rate up to
the ceiling OPP frequency.  On Eliza, hdmi_eliza_pll_determine_rate()
enforces a 25 MHz minimum purely in software and
disp_cc_mdss_hdmi_pclk_clk_src has fractional divider constraints, so
unsynthesizable modes are accepted while HDMI is off and then fail clock
setup or get rejected once HDMI is powered on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D5
