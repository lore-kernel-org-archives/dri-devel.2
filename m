Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFB0606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXteMyWm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5560510E646;
	Sun, 13 Dec 2026 14:20:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A645D10E70D
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:20:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 50EAA413B8;
 Sun, 13 Dec 2026 14:20:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CDDA1F00936;
 Sun, 13 Dec 2026 14:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797171639;
 bh=KFdhLer6LFSqgaRksr5SHSzMm9CWTmaCwa+Flp/GgcA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hXteMyWmbCBY6IHkmp7ZO1ZMXKyJyi7Bti83O/leWtdxgqEeE+/qCY9pWDJd6sW9E
 5RQalSSf11Rg/X+xlnXfkS2CClEb+Os1mrd3pUX4Y0R6vKWntMZH6DYXQkN4lV3co/
 8jVhGc3pOTAgHR9OwwvmCEMdcQDHWCSOAiDhB0BlvxT1feV1zuOudLNUah9LgHGc0H
 oxZmuuqzATgVUJLYXpBXNc3MntSGZcN8UN/7fafiRW5B2HqUuSjxsjgpLQ44cP8NfR
 M/gOX/hL9b9VwqNSBYCkDKMJtNvX3IelCQFq1GQjHK5cZXrX/Tt1X8VxDMc3zyx7hM
 XgmI/njkiFGzw==
Message-ID: <sashiko-outbox-266860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dsi: keep the pixel clock on while the RCG changes
To: "Yong Zhang" <zy349931@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213140614.10280-1-zy349931@163.com>
References: <20261213140614.10280-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 14:20:38 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/msm/dsi: direct pixel_pll rate set glitches live non-1:1
  pixel clocks
- [High] drm/msm/dsi: enabling pixel_clk before VCO setup breaks 6G PHY
  PLL ordering
- [Medium] drm/msm/dsi: dsi_link_clk_set_rate_6g() hacks around
  dispcc-sm8550 clock flag
- [Medium] drm/msm/dsi: clk_set_rate(pixel_pll) runs before pixel_clk is
  enabled
- [Medium] drm/msm/dsi: ignored pixel clock errors leave PHY PLL state
  imbalanced
- [Medium] drm/msm/dsi: redundant PHY PLL power-cycle in
  dsi_link_clk_set_rate_6g()
--

commit 287f773d486149c16f7b99e84b6bc2ca96fcc006
Author: Yong Zhang <zy349931@163.com>

drm/msm/dsi: keep the pixel clock on while the RCG changes

This commit sets the pixel PLL output divider rate and enables the pixel
clock for the duration of dsi_link_clk_set_rate_6g() so that pixel RCG
updates during dev_pm_opp_set_rate() do not time out.

> diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi=
/dsi_host.c
> index 486cbc53223e4..5a9362c950e89 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi_host.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
> @@ -385,14 +385,38 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *m=
sm_host)
>  {
>  	unsigned long byte_intf_clk_rate;
>  	long rounded_byte_clk_rate;
> +	struct clk *pclk_src, *pixel_pll =3D NULL;
> +	bool pixel_enabled =3D false;
>  	int ret;
> =20
> +	/*
> +	 * The pixel RCG uses clk_pixel_ops, which always writes the hardware
> +	 * update bit.  That update only completes while the RCG is running, but
> +	 * the pixel clock is normally only enabled later, in
> +	 * dsi_link_clk_enable().  dev_pm_opp_set_rate() below changes the shar=
ed
> +	 * DSI PHY VCO and therefore re-rates the pixel RCG as a side effect, so
> +	 * set the pixel output divider to the requested rate and keep the pixel
> +	 * clock enabled for the whole function.
> +	 */
> +	pclk_src =3D clk_get_parent(msm_host->pixel_clk);
> +	if (pclk_src)
> +		pixel_pll =3D clk_get_parent(pclk_src);
> +	if (pixel_pll)
> +		clk_set_rate(pixel_pll, msm_host->pixel_clk_rate);

[Severity: High]
Can this direct clk_set_rate(pixel_pll, ...) glitch a live pixel clock on
panels using a non-1:1 M/N ratio?

clk_pixel_determine_rate() tries {3, 8}, {2, 9}, and {4, 9} before {1, 1},
so pixel_pll often runs at (den / num) times pixel_clk_rate.  On runtime
DSI command transfers such as DCS backlight updates,
msm_dsi_host_xfer_prepare() calls link_clk_set_rate() while the link is
actively transmitting.

Forcing pixel_pll to pixel_clk_rate bypasses CCF's no-op check and glitches
the active PHY pixel divider until clk_set_rate(msm_host->pixel_clk, ...)
restores it below.  Because pixel_pll lacks CLK_SET_RATE_PARENT, this also
computes the divider against the stale VCO rate before dev_pm_opp_set_rate(=
).

[Severity: Medium]
Does calling clk_set_rate(pixel_pll, ...) before clk_prepare_enable()
trigger the exact RCG update timeout this patch tries to prevent?

Whenever pixel_pll's target rate differs from its cached rate (such as on a
mode switch or cold boot), clk_core_set_rate_nolock() recurses into
pclk_src and runs clk_pixel_set_rate() -> clk_rcg2_configure() ->
update_config() while pixel_clk and the PHY PLL are still off.

> +
> +	if (!clk_prepare_enable(msm_host->pixel_clk))
> +		pixel_enabled =3D true;
> +	else
> +		dev_warn(&msm_host->pdev->dev,
> +			 "failed to enable pixel clk for the rate change\n");

[Severity: Medium]
Should this RCG timeout be fixed in drivers/clk/qcom/dispcc-sm8550.c by
adding CLK_OPS_PARENT_ENABLE instead of working around it here?

disp_cc_mdss_pclk0_clk_src, pclk1, byte0, and byte1 omit
CLK_OPS_PARENT_ENABLE, which clk_change_rate() uses to enable the parent
PLL around set_rate(), as in 0acf9e65a47d ("clk: qcom: dispcc-sm8750: Fix
setting rate byte and pixel clocks").

Walking two levels up with clk_get_parent() and enabling pixel_clk in the
shared 6G host driver breaks the link_clk_set_rate/link_clk_enable split
across all 6G PHY generations and leaves byte0/byte1 RCG updates and
clk_set_parent() in dsi_link_clk_set_rate_6g_v2_9() unfixed.

[Severity: Medium]
Does ignoring clk_prepare_enable(msm_host->pixel_clk) failures leave the
PHY PLL state out of sync with CCF?

If dsi_pll_7nm_vco_prepare() or dsi_pll_10nm_vco_prepare() fails to lock,
it returns an error after enabling PLL bias (and incrementing
pll_enable_cnt on 7nm) and asserting CMN_PLL_CNTRL, while CCF leaves
prepare_count at 0 and never calls vco_unprepare().

Swallowing the error without even logging the error code lets
dsi_link_clk_set_rate_6g() proceed with leaked PLL bias and CMN_PLL_CNTRL
asserted.  The return value of clk_set_rate(pixel_pll, ...) above is also
ignored.

[ ... ]

> @@ -404,13 +428,13 @@ int dsi_link_clk_set_rate_6g(struct msm_dsi_host *m=
sm_host)
>  				  msm_host->byte_clk_rate);
>  	if (ret) {
>  		pr_err("%s: dev_pm_opp_set_rate failed %d\n", __func__, ret);
> -		return ret;
> +		goto out_disable;
>  	}

[Severity: High]
Does enabling pixel_clk before dev_pm_opp_set_rate() break the DSI PHY PLL
programming sequence across all 6G PHY generations?

dsi_link_clk_set_rate_6g() is shared by 28nm, 14nm, 10nm, and 7nm PHYs.  On
28nm, dsi_pll_28nm_init() does not save initial PLL state, so after a PHY
reset on cold boot clk_prepare_enable(msm_host->pixel_clk) runs
vco_prepare() against unprogrammed registers and fails to lock.

When prepare succeeds, the VCO PLL is already running before
dev_pm_opp_set_rate() invokes dsi_pll_*_vco_set_rate().  None of the 6G
vco_set_rate() callbacks stop the PLL or poll lock status afterward, and
7nm does not re-run dsi_pll_phy_dig_reset().

[ ... ]

> +out_disable:
> +	if (pixel_enabled)
> +		clk_disable_unprepare(msm_host->pixel_clk);
> +
> +	return ret;
>  }

[Severity: Medium]
Won't disabling pixel_clk here cause a redundant PHY PLL power-cycle and
multi-millisecond busy-wait under the global CCF prepare_lock on every
msm_dsi_host_power_on()?

Neither byte_clk nor pixel_clk is prepared yet during
msm_dsi_host_power_on(), so clk_prepare_enable(msm_host->pixel_clk) powers
up and lock-polls the VCO PLL (up to 5 ms on 7nm/10nm, over 1.4 ms on 28nm,
and up to 30 ms on 14nm).

Disabling pixel_clk here drops the VCO prepare_count back to 0 and powers
the PLL down right before dsi_link_clk_enable_6g() enables byte_clk and
repeats the entire PLL power-up and lock sequence.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213140614.1028=
0-1-zy349931@163.com?part=3D1
