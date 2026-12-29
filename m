Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44899606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=bnLFUY4p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6E1610E189;
	Tue, 29 Dec 2026 09:36:06 +0000 (UTC)
Received: from mail-m60231.netease.com (mail-m60231.netease.com
 [210.79.60.231])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0765310E189
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:35:59 +0000 (UTC)
Received: from [172.16.12.74] (unknown [58.22.7.114])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7299a9b31;
 Tue, 29 Dec 2026 17:35:56 +0800 (GMT+08:00)
Message-ID: <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
Date: Tue, 29 Dec 2026 17:35:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
To: Alexey Charkov <alchark@flipper.net>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 dri-devel@lists.freedesktop.org
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2c128080d03a8kunm9ef8ca4967d59d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGRlNH1ZKSUwZQkoeHh
 pNSBpWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
 tIVUpLSEtNT01VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=bnLFUY4p4ah1H5kmIN14ABee9Fp2xNJucLoNHY0SeC9JA1iRLdPaCRURJicx+BmBnRV9WbqHIjJ1iZXUhp/5rTD6rm+SgxsJZSzo2RhQ7xKuKIUgMZjJwq9+svzJ7iQ+txTzBnDkfGpdt3c4j6w7ZOkapSy9h10nwyVPjjNIo7c=;
 c=relaxed/relaxed; s=default; d=rock-chips.com; v=1; 
 bh=cF5ltIdq+wmhVisAmOp6Gdk2PHr1nda2V9EwC0ilayA=;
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

On 12/24/2026 9:06 PM, Alexey Charkov wrote:
> The PHY supplies have so far only stayed on because boards mark them as
> always-on or boot-on, or because the regulator driver failed to report
> them as enabled. Once a supply rail is reported correctly and nothing
> holds it, the unused regulator cleanup switches it off, even while the
> PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
> under an active HDMI link: the display loses its signal for good, and
> the system locks up once the display gets switched off.
> 
> Get the supplies at probe, and keep them enabled while the PHY is in
> use, i.e. runtime resumed along with its clocks. Besides the PHY core,
> the clock framework resumes the PHY around its callbacks, so this also
> covers the PLL being used as a clock regardless of the PHY ops,
> including rate changes on an unprepared clock.
> 
> Additionally keep the supplies enabled while the PHY is initialized, for
> consumers which depend on them even while the PHY sits idle, such as the
> HDMI controller, without keeping the PHY clocks running for them.
> 
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>   drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++++++++++++++-
>   1 file changed, 46 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> index 515646f9cb64..dbfa7e8e53c9 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> @@ -20,6 +20,7 @@
>   #include <linux/pm_runtime.h>
>   #include <linux/rational.h>
>   #include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
>   #include <linux/reset.h>
>   
>   #define GRF_HDPTX_CON0			0x00
> @@ -418,6 +419,7 @@ struct rk_hdptx_phy {
>   	struct clk_bulk_data *clks;
>   	int nr_clks;
>   	struct reset_control_bulk_data rsts[RST_MAX];
> +	struct regulator_bulk_data *supplies;
>   
>   	/* clk provider */
>   	struct clk_hw hw;
> @@ -430,6 +432,11 @@ struct rk_hdptx_phy {
>   	unsigned int lanes;
>   };
>   
> +static const struct regulator_bulk_data rk_hdptx_phy_supplies[] = {
> +	{ .supply = "avdd-0v75" },
> +	{ .supply = "vddio-1v8" },
> +};
> +
>   static const struct lcpll_config rk_hdptx_frl_lcpll_cfg[] = {
>   	/*                                |              pms             |      sdm       |      */
>   	/*         rate, lcen, pien, cken, mdiv, mdafc, pdiv, rdiv, sdiv, deno, nsig, num, sdcn, */
> @@ -2200,7 +2207,29 @@ static int rk_hdptx_phy_validate(struct phy *phy, enum phy_mode mode,
>   	return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
>   }
>   
> +/*
> + * Consumers may depend on the PHY supplies beyond the PHY being in use, so
> + * keep the supplies enabled while the PHY is initialized as well.
> + */
> +static int rk_hdptx_phy_init(struct phy *phy)
> +{
> +	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
> +
> +	return regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> +				     hdptx->supplies);
> +}
> +
> +static int rk_hdptx_phy_exit(struct phy *phy)
> +{
> +	struct rk_hdptx_phy *hdptx = phy_get_drvdata(phy);
> +
> +	return regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> +				      hdptx->supplies);
> +}
> +
>   static const struct phy_ops rk_hdptx_phy_ops = {
> +	.init      = rk_hdptx_phy_init,
> +	.exit      = rk_hdptx_phy_exit,
>   	.power_on  = rk_hdptx_phy_power_on,
>   	.power_off = rk_hdptx_phy_power_off,
>   	.set_mode = rk_hdptx_phy_set_mode,
> @@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct device *dev)
>   	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
>   
>   	clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
> +	regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->supplies);
>   
>   	return 0;
>   }
> @@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct device *dev)
>   	struct rk_hdptx_phy *hdptx = dev_get_drvdata(dev);
>   	int ret;
>   
> +	ret = regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> +				    hdptx->supplies);
> +	if (ret) {
> +		dev_err(hdptx->dev, "Failed to enable supplies: %d\n", ret);
> +		return ret;
> +	}
> +
>   	ret = clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
> -	if (ret)
> +	if (ret) {
>   		dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret);
> +		regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> +				       hdptx->supplies);
> +	}
>   
>   	return ret;
>   }
> @@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_device *pdev)
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get resets\n");
>   
> +	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_phy_supplies),
> +					    rk_hdptx_phy_supplies, &hdptx->supplies);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to get supplies\n");
> +

I'd prefer to enable the supplies at probe time, not in runtime ops or
phy_init/exit. The HDPTX PHY PLL can be used as a VOP clock source even
when HDMI is not enabled.

>   	hdptx->grf = syscon_regmap_lookup_by_phandle(dev->of_node,
>   						     "rockchip,grf");
>   	if (IS_ERR(hdptx->grf))
> 

Best regards,
Damon

