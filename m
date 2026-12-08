Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF06606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 01:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dru7NgI/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D247F10E6D3;
	Tue,  8 Dec 2026 01:48:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8A6E10E6D3
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 01:48:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84C36424B3;
 Tue,  8 Dec 2026 01:48:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5609D1F00936;
 Tue,  8 Dec 2026 01:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796694531;
 bh=BrAA9vgLODZkeg86Cc1l0uHjraOf44kSDdEDjnUBotk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dru7NgI/eTwTdQ9YcfDpbaGBDhMK875dBRHuVzzuiLe2U91CwubpBI8vFNFWMQ7nP
 lOe7ow2ht3L48jcKhJc7Q/FuFyEISqtY1w5eV8U6k47XmfCcRBZO/0+pdksEtge23u
 EyrQ5sY7is7Eh0cUV+J5y23w4gR9/6bdVwxWdDsUh/hzNfacXikeO+f7x48Jb9vB/S
 lSOd8UPgDKPbvv246GnouYWj0FCMf/9TQTsJ1GlIiZZXFuvu9Qk/2vhzq6NGijBj+5
 +mSqNcGxaZs/YDlpgdibfetMJaPss0nCkyZ3mM7xJic6NNQoAy1A/PbaXOQdCnumyh
 Cow7ma8mxTMhw==
Message-ID: <sashiko-outbox-255558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dsi: phy 7nm: derive the lane config from
 data-lanes
To: "Jiekai He" <i@seaslug.moe>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <010601a2532611b4-0cff4d13-d346-4ae5-951c-80d5b98ae680-000000@ap-northeast-1.amazonses.com>
References: <010601a2532611b4-0cff4d13-d346-4ae5-951c-80d5b98ae680-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:48:50 +0000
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm/dsi: 7nm lane_cfg packing in clk_req and redundant phy
  fields
- [Low] drm/msm/dsi: redundant lane_cfg0/lane_cfg1 copy in struct
  msm_dsi_phy
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] drm/msm/dsi: data race in dsi_7nm_phy_enable() and
  dsi_7nm_phy_disable() [1]
--

commit a8ce47ac76f538ea622e5f9b2c1a2f450c030a62
Author: Jiekai He <i@seaslug.moe>

drm/msm/dsi: phy 7nm: derive the lane config from data-lanes

This commit computes the 7nm DSI PHY LANE_CFG0/LANE_CFG1 register values
from the DT data-lanes property in the DSI host and writes them during
7nm PHY enable instead of hardcoded constants.

Link: https://lists.freedesktop.org/archives/dri-devel/2026-November/616987=
.html
Link: https://github.com/LineageOS/android_kernel_samsung_sm8250/blob/linea=
ge-24.0/techpack/display/msm/dsi/dsi_phy_hw_v4_0.c#L146-L154

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi=
/dsi_host.c
> index 78f0fd2594216..12bc7529957e7 100644
> --- a/drivers/gpu/drm/msm/dsi/dsi_host.c
> +++ b/drivers/gpu/drm/msm/dsi/dsi_host.c

[ ... ]

> @@ -2405,6 +2413,19 @@ void msm_dsi_host_get_phy_clk_req(struct mipi_dsi_=
host *host,
>  	const struct msm_dsi_cfg_handler *cfg_hnd =3D msm_host->cfg_hnd;
>  	int ret;
> =20
> +	/*
> +	 * LANE_CFG0/1: one nibble per logical lane, nibble =3D BIT(physical
> +	 * lane) from data-lanes; a lane that is not routed reads 0.
> +	 */
> +	clk_req->lane_cfg0 =3D BIT(msm_host->data_lane_map[0]);
> +	clk_req->lane_cfg1 =3D 0;
> +	if (msm_host->num_data_lanes > 1)
> +		clk_req->lane_cfg0 |=3D BIT(msm_host->data_lane_map[1]) << 4;
> +	if (msm_host->num_data_lanes > 2)
> +		clk_req->lane_cfg1 |=3D BIT(msm_host->data_lane_map[2]);
> +	if (msm_host->num_data_lanes > 3)
> +		clk_req->lane_cfg1 |=3D BIT(msm_host->data_lane_map[3]) << 4;
> +
>  	ret =3D cfg_hnd->ops->calc_clk_rate(msm_host, is_bonded_dsi);
>  	if (ret) {
>  		pr_err("%s: unable to calc clk rate, %d\n", __func__, ret);

[Severity: Low]
Should 7nm/10nm register packing live in msm_dsi_host_get_phy_clk_req()
and struct msm_dsi_phy_clk_request?

dsi_host.c is shared across all MSM DSI PHY generations, while the
nibble-packed CMN_LANE_CFG0/1 layout is specific to 10nm and 7nm PHYs.

Passing the lane map and count once in dsi_mgr_setup_components(), like
msm_dsi_phy_set_usecase() does, would keep register encoding in the PHY
drivers and let 10nm and dsi_phy_hw_v4_0_config_lpcdrx() use it directly.

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/=
dsi/phy/dsi_phy.c
> index a14e71d8c8a4a..09b7e0c79c139 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> @@ -743,6 +743,9 @@ int msm_dsi_phy_enable(struct msm_dsi_phy *phy,
>  	if (!phy || !phy->cfg->ops.enable)
>  		return -EINVAL;
> =20
> +	phy->lane_cfg0 =3D clk_req->lane_cfg0;
> +	phy->lane_cfg1 =3D clk_req->lane_cfg1;
> +
>  	dev =3D &phy->pdev->dev;
> =20
>  	ret =3D pm_runtime_resume_and_get(dev);

[Severity: Low]
Are phy->lane_cfg0 and phy->lane_cfg1 needed on struct msm_dsi_phy?

msm_dsi_phy_enable() passes clk_req directly to phy->cfg->ops.enable(),
and dsi_7nm_phy_enable() is the only reader.  Reading clk_req->lane_cfg0
and clk_req->lane_cfg1 directly there, as done for clk_req->bitclk_rate,
would avoid the extra fields in struct msm_dsi_phy and the copy here.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c b/drivers/gpu/drm/=
msm/dsi/phy/dsi_phy_7nm.c
> index ce86dbf618893..7d7502acd18a5 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
> @@ -1110,9 +1110,9 @@ static int dsi_7nm_phy_enable(struct msm_dsi_phy *p=
hy,
>  	    (readl(base + REG_DSI_7nm_PHY_CMN_REVISION_ID0) & (0xf0)) =3D=3D 0x=
20)
>  		writel(0x04, base + REG_DSI_7nm_PHY_CMN_CTRL_4);
> =20
> -	/* Configure PHY lane swap (TODO: we need to calculate this) */
> -	writel(0x21, base + REG_DSI_7nm_PHY_CMN_LANE_CFG0);
> -	writel(0x84, base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
> +	/* lane map computed from data-lanes by the DSI host */
> +	writel(phy->lane_cfg0, base + REG_DSI_7nm_PHY_CMN_LANE_CFG0);
> +	writel(phy->lane_cfg1, base + REG_DSI_7nm_PHY_CMN_LANE_CFG1);
> =20
>  	if (phy->cphy_mode)
>  		writel(BIT(6), base + REG_DSI_7nm_PHY_CMN_GLBL_CTRL);

[Severity: High]
This problem wasn't introduced by this patch, but nothing serializes
[1] writes to REG_DSI_7nm_PHY_CMN_CTRL_0 in dsi_7nm_phy_enable()
and dsi_7nm_phy_disable() against PLL clock operations holding
pll->pll_enable_lock.

REG_DSI_7nm_PHY_CMN_CTRL_0 controls both the PHY lanes and the PLL
power-down state.  dsi_pll_enable_pll_bias() updates it under
pll->pll_enable_lock, while dsi_7nm_phy_disable() performs an unlocked
read-modify-write and dsi_7nm_phy_enable() later writes 0x7f unlocked:

CPU0                              CPU1
dsi_7nm_phy_disable()
  data =3D readl(CMN_CTRL_0)
                                  dsi_pll_7nm_vco_recalc_rate()
                                    dsi_pll_enable_pll_bias()
                                      spin_lock_irqsave(&pll_enable_lock)
                                      data =3D readl(CMN_CTRL_0)
                                      data |=3D PLL_SHUTDOWNB
                                      writel(data, CMN_CTRL_0)
                                      spin_unlock_irqrestore(...)
  data &=3D ~0x1F
  writel(data, CMN_CTRL_0)        <-- clobbers PLL_SHUTDOWNB

Silently clearing the PLL shutdown bit can shut down the PLL or keep PHY
lanes from powering up, causing display initialization failures, clock
lockups, or a black screen.  Should these REG_DSI_7nm_PHY_CMN_CTRL_0
accesses also take pll->pll_enable_lock?

[1] https://sashiko.dev/#/bug/linux-74de109b-99ca-48e4-a479-f8d87bbccf4d

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a2532611b4-0c=
ff4d13-d346-4ae5-951c-80d5b98ae680-000000@ap-northeast-1.amazonses.com?part=
=3D1
