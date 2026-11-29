Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C06E606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 13:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXEAXQth
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B221C10E762;
	Sun, 29 Nov 2026 13:12:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8ECD210E762
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:12:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4BA0E41439;
 Sun, 29 Nov 2026 13:12:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198141F000C1;
 Sun, 29 Nov 2026 13:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795957945;
 bh=u4p25SxkpEZ5UnmBEna8eFmd8YQ6D26OQbP83SbnQxg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LXEAXQth1gZrXHUeil75XDd8z49UZ1x7ZLeGBail5VVYMYsx47YmmWujAvxniicVM
 PIKHqQpQlNaVpaB9UfcmlO4MmOCjw8FESJBdi1ez8fMBbx6il6DkFuP1ZwDMZsIO1f
 gK9dNzU3I8Eca1JNNt11EzpraydNvgi00ck2hmQC6OEpbUcI02YRhaLlJFMznxpiYS
 6Y9TKM0davdjOyIRt2gh3iYwGqLInqe5bpzG8mklMPomj/n/7rBO2f4kvcfEyQ6WzA
 s3/7k6m7/DIkodEUnODO79XL+E3Ge+qJPWwxFw+VHmTsSgQfcgtbBLzl53SUyTkJAW
 Z9Ze41S7fFuQA==
Message-ID: <sashiko-outbox-239624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/msm/dsi: phy_28nm: return exact PLL-achievable
 VCO rate in determine_rate
To: "Vladimir Bely" <vlwwwwww@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261129125821.568347-1-vlwwwwww@gmail.com>
References: <20261129125821.568347-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:12:24 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/msm/dsi: division by zero in _div_round_closest() via
  pll_28nm_register()
--

commit 52a15dbdf183d3a688367577bd32f85958b8b480
Author: Vladimir Bely <vlwwwwww@gmail.com>

drm/msm/dsi: phy_28nm: return exact PLL-achievable VCO rate in determine_ra=
te

This commit quantizes VCO rate calculations in the 28nm DSI PHY PLL to
the SDM fractional-N grid, propagates integer-division remainders through
the byte-clock divider path, and enables CLK_DIVIDER_ROUND_CLOSEST on
dsiNpll (POSTDIV3).

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c b/drivers/gpu/drm=
/msm/dsi/phy/dsi_phy_28nm.c
> index d00e415b9a991..abc30c76399dc 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_28nm.c

[ ... ]

> @@ -646,25 +846,25 @@ static int pll_28nm_register(struct dsi_pll_28nm *p=
ll_28nm, struct clk_hw **prov

[ ... ]

>  	snprintf(clk_name, sizeof(clk_name), "dsi%dpll", pll_28nm->phy->id);
>  	hw =3D devm_clk_hw_register_divider_parent_hw(dev, clk_name,
>  			&pll_28nm->clk_hw, 0, pll_28nm->phy->pll_base +
>  				REG_DSI_28nm_PHY_PLL_POSTDIV3_CFG,
> -			0, 8, 0, NULL);
> +			0, 8, CLK_DIVIDER_ROUND_CLOSEST, NULL);
>  	if (IS_ERR(hw))
>  		return PTR_ERR(hw);
>  	provided_clocks[DSI_PIXEL_PLL_CLK] =3D hw;

[Severity: High]
Can enabling CLK_DIVIDER_ROUND_CLOSEST on dsiNpll without
CLK_SET_RATE_PARENT or a divider table trigger a division by zero in
_div_round_closest()?

During clk_set_rate(msm_host->pixel_clk, ...), clk_pixel_determine_rate()
iterates through frac_table_pixel (such as { 2, 9 }) and calls
clk_hw_round_rate() on dsiNpll with request =3D 4.5 * pixel_clk_rate.  On
any mode where the VCO rate is below 4.5 * pixel_clk_rate (for example, a
4-lane RGB888 panel on the direct byte-mux path where VCO is 3 *
pixel_clk_rate), rate > parent_rate reaches _div_round_closest() with
down =3D=3D 0:

drivers/clk/clk-divider.c:_div_round_closest() {
	up =3D DIV_ROUND_UP_ULL((u64)parent_rate, rate);
	down =3D parent_rate / rate;

	if (flags & CLK_DIVIDER_POWER_OF_TWO) {
		up =3D __roundup_pow_of_two(up);
		down =3D __rounddown_pow_of_two(down);
	} else if (table) {
		up =3D _round_up_table(table, up);
		down =3D _round_down_table(table, down);
	}

	up_rate =3D DIV_ROUND_UP_ULL((u64)parent_rate, up);
	down_rate =3D DIV_ROUND_UP_ULL((u64)parent_rate, down);
}

DIV_ROUND_UP_ULL((u64)parent_rate, down) then divides by zero, invoking
__div0() on 32-bit ARM platforms or a UBSAN division-by-zero splat on
every modeset and runtime DSI transfer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129125821.5683=
47-1-vlwwwwww@gmail.com?part=3D1
