Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6D4606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKg/BLc3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D29210E173;
	Tue, 29 Dec 2026 11:58:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F115910E173
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 11:58:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E532E60E60;
 Tue, 29 Dec 2026 11:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625441F000DA;
 Tue, 29 Dec 2026 11:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798545494;
 bh=NrspO3SxtByl8tMGfz3fSSKEtpq3jnLY9JB2OGfnivk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VKg/BLc3frSWl4RyzFDu55ObqBh+RhqEw4BX2xho2lVhe6AoGpM6mj4Vgl2nDKD4j
 9z5pFP6Caf+w1aX0zCNrVe6A56ZglmCbhOInhPWdBQ01Szog+0CDqlojS8EF3bgXO2
 i+V89OYqf6cJcv+Js1f/hH++RNAglruCU83Q3RUe5Jb84usl+np0P9IWiYvrvt1UDv
 PN2xGf5pHBc5OiYIdCml4qzRqeE/4AmDKyl0C3sgyLLmG3+GuS3IQcOTN2JtxctnmD
 lEHKh6uoFtU3SeyrKtzTRkvaNr9OZBL8JOjLACZYT+EJNZobK9N7CFSimbyEWbVzu4
 NpTKdZPHdcWow==
Message-ID: <sashiko-outbox-291473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/12] drm/msm/dsi: Handle divider_get_val() errors
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 wsa+renesas@sang-engineering.com
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-12-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-12-7a2384e5ab56@amlogic.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 11:58:14 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dsi: unreachable divider_get_val() error check and wrong
  Fixes tag
--

commit 0fa57b5f2190c26517854015fc68be44a21c2ccc
Author: Jian Hu <jian.hu@amlogic.com>

drm/msm/dsi: Handle divider_get_val() errors

This commit stores the return value of divider_get_val() in an int in
dsi_pll_14nm_postdiv_set_rate() and returns early if it is negative.

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c b/drivers/gpu/drm=
/msm/dsi/phy/dsi_phy_14nm.c
> index a156c7e7cea83..264efd80c1b14 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_14nm.c

[ ... ]

> @@ -649,13 +649,15 @@ static int dsi_pll_14nm_postdiv_set_rate(struct clk=
_hw *hw, unsigned long rate,
> =20
>  	value =3D divider_get_val(rate, parent_rate, NULL, postdiv->width,
>  				postdiv->flags);
> +	if (value < 0)
> +		return value;

[Severity: Low]
Can divider_get_val() ever return a negative value here?

pll_14nm_postdiv_register() sets width to 4 and flags to
CLK_DIVIDER_ONE_BASED, and table is NULL.  In drivers/clk/clk-divider.c,
_is_valid_div() always returns true without a table or
CLK_DIVIDER_POWER_OF_TWO, so divider_get_val() clamps the result to [0, 15].

That makes the value < 0 check unreachable dead code, so an invalid rate
cannot corrupt REG_DSI_14nm_PHY_CMN_CLK_CFG0 as the commit message claims.

If this is kept as defensive cleanup, the commit message should say so and
drop the Fixes tag for f079f6d999cb ("drm/msm/dsi: Add PHY/PLL for 8x96")
to avoid unnecessary stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-clk-divide=
r-get-val-checks-v1-0-7a2384e5ab56@amlogic.com?part=3D12
