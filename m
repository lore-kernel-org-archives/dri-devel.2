Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40867606A33E
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Wk9C2+TD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC44410EAA9;
	Mon,  7 Dec 2026 01:20:17 +0000 (UTC)
Received: from mail-m10195.netease.com (mail-m10195.netease.com
 [154.81.10.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6FA310EAA9
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:20:11 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 6fe948dd1;
 Mon, 7 Dec 2026 09:20:07 +0800 (GMT+08:00)
Message-ID: <2e9ed775-293e-4b65-98ee-5b7b1634cc95@rock-chips.com>
Date: Mon, 7 Dec 2026 09:20:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/5] drm/rockchip: lvds: Add RK3128 support
To: matemolnar88@gmail.com
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Albert Esteve <aesteve@redhat.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-rk3128-lvds-v1-4-09543f8e1e9f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24e1633dc03a7kunm4690fa0b41a389
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSU1OVktDHktLSx5MHRgdSlYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=Wk9C2+TDDrQAHBHeWCi46DhtPF6VYwnWNToUFxI9ML3jenlxTnGE0AL04jLIXRXuOYK9eo44oKSelYgTrYMrGeqwv00ibl7yeeq7Nh070nRzKbomaPcDT0IkmTuYsuTB2zaBxq/cIO9f0RsUu/H3HXB+gBCh4NI2/0BpuxQ9shQ=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=38ZYj8Wyja/UFHgtJeD1C9Od7iFMPlWeyVfq2J5vX9I=;
 h=date:mime-version:subject:message-id:from;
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, 

On 12/6/2026 11:08 AM, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The RK3126/RK3128 LVDS transmitter works like the PX30 one: the
> serializer is part of the shared MIPI/LVDS Inno D-PHY, and the LVDS
> mode, P2S, MSB select and data format bits live in GRF_LVDS_CON0. There
> is only one VOP, so there is no source select. The register layout comes
> from the Rockchip 4.4 BSP rk3126_lvds_enable().
> 
> Move the D-PHY setup out of px30_lvds_probe() into a helper and use it
> as the RK3128 probe function.
> 
> Tested on a Denver TAQ-10162 tablet (RK3126, 1024x600 LVDS panel).
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_lvds.c | 73 +++++++++++++++++++++++++++-----
>  drivers/gpu/drm/rockchip/rockchip_lvds.h |  6 +++
>  2 files changed, 69 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> index 231258974..a187e1caf 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> @@ -422,6 +422,43 @@ struct drm_encoder_helper_funcs px30_lvds_encoder_helper_funcs = {
>  	.atomic_check = rockchip_lvds_encoder_atomic_check,
>  };
>  
> +/*
> + * RK3126/RK3128: the LVDS serializer sits in the shared MIPI/LVDS Inno D-PHY
> + * and its mode bits are in GRF_LVDS_CON0. There is a single VOP, so there is
> + * no source select.
> + */

Drop this comment.

> +static void rk3128_lvds_encoder_enable(struct drm_encoder *encoder)
> +{
> +	struct rockchip_lvds *lvds = encoder_to_lvds(encoder);
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(lvds->dev);
> +	if (ret < 0) {
> +		DRM_DEV_ERROR(lvds->dev, "failed to get pm runtime: %d\n", ret);
> +		return;
> +	}
> +
> +	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
> +		     RK3128_LVDS_P2S_EN(1) | RK3128_LVDS_MODE_EN(1) |
> +		     RK3128_LVDS_MSBSEL(1) | RK3128_LVDS_FORMAT(lvds->format));
> +}
> +
> +static void rk3128_lvds_encoder_disable(struct drm_encoder *encoder)
> +{
> +	struct rockchip_lvds *lvds = encoder_to_lvds(encoder);
> +
> +	regmap_write(lvds->grf, RK3128_GRF_LVDS_CON0,
> +		     RK3128_LVDS_P2S_EN(0) | RK3128_LVDS_MODE_EN(0));
> +	pm_runtime_put(lvds->dev);
> +}
> +
> +static const
> +struct drm_encoder_helper_funcs rk3128_lvds_encoder_helper_funcs = {
> +	.enable = rk3128_lvds_encoder_enable,
> +	.disable = rk3128_lvds_encoder_disable,
> +	.atomic_check = rockchip_lvds_encoder_atomic_check,
> +};
> +
>  static int rk3288_lvds_probe(struct platform_device *pdev,
>  			     struct rockchip_lvds *lvds)
>  {
> @@ -456,19 +493,11 @@ static int rk3288_lvds_probe(struct platform_device *pdev,
>  	return 0;
>  }
>  
> -static int px30_lvds_probe(struct platform_device *pdev,
> -			   struct rockchip_lvds *lvds)
> +static int rockchip_lvds_dphy_init(struct platform_device *pdev,
> +				   struct rockchip_lvds *lvds)
>  {
>  	int ret;
>  
> -	/* MSB */
> -	ret =  regmap_update_bits(lvds->grf, PX30_LVDS_GRF_PD_VO_CON1,
> -				  PX30_LVDS_MSBSEL(1),
> -				  PX30_LVDS_MSBSEL(1));
> -	if (ret)
> -		return ret;
> -
> -	/* PHY */
>  	lvds->dphy = devm_phy_get(&pdev->dev, "dphy");
>  	if (IS_ERR(lvds->dphy))
>  		return PTR_ERR(lvds->dphy);
> @@ -484,6 +513,26 @@ static int px30_lvds_probe(struct platform_device *pdev,
>  	return phy_power_on(lvds->dphy);
>  }
>  
> +static int px30_lvds_probe(struct platform_device *pdev,
> +			   struct rockchip_lvds *lvds)
> +{
> +	int ret;
> +
> +	/* MSB */
> +	ret =  regmap_update_bits(lvds->grf, PX30_LVDS_GRF_PD_VO_CON1,
> +				  PX30_LVDS_MSBSEL(1),
> +				  PX30_LVDS_MSBSEL(1));
> +	if (ret)
> +		return ret;
> +
> +	return rockchip_lvds_dphy_init(pdev, lvds);
> +}
> +
> +static const struct rockchip_lvds_soc_data rk3128_lvds_data = {
> +	.probe = rockchip_lvds_dphy_init,
> +	.helper_funcs = &rk3128_lvds_encoder_helper_funcs,
> +};
> +
>  static const struct rockchip_lvds_soc_data rk3288_lvds_data = {
>  	.probe = rk3288_lvds_probe,
>  	.helper_funcs = &rk3288_lvds_encoder_helper_funcs,
> @@ -495,6 +544,10 @@ static const struct rockchip_lvds_soc_data px30_lvds_data = {
>  };
>  
>  static const struct of_device_id rockchip_lvds_dt_ids[] = {
> +	{
> +		.compatible = "rockchip,rk3128-lvds",
> +		.data = &rk3128_lvds_data
> +	},
>  	{
>  		.compatible = "rockchip,rk3288-lvds",
>  		.data = &rk3288_lvds_data
> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.h b/drivers/gpu/drm/rockchip/rockchip_lvds.h
> index 2d92447d8..1a2d639cb 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.h
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.h
> @@ -109,6 +109,12 @@
>  #define LVDS_VESA_18				2
>  #define LVDS_JEIDA_18				3
>  
> +#define RK3128_GRF_LVDS_CON0			0x150
> +#define   RK3128_LVDS_P2S_EN(val)		FIELD_PREP_WM16(BIT(9), (val))
> +#define   RK3128_LVDS_MODE_EN(val)		FIELD_PREP_WM16(BIT(6), (val))
> +#define   RK3128_LVDS_MSBSEL(val)		FIELD_PREP_WM16(BIT(3), (val))
> +#define   RK3128_LVDS_FORMAT(val)		FIELD_PREP_WM16(GENMASK(2, 1), (val))
> +
>  #define PX30_LVDS_GRF_PD_VO_CON0		0x434
>  #define   PX30_LVDS_TIE_CLKS(val)		FIELD_PREP_WM16(BIT(8), (val))
>  #define   PX30_LVDS_INVERT_CLKS(val)		FIELD_PREP_WM16(BIT(9), (val))
> 

-- 
Best, 
Chaoyi

