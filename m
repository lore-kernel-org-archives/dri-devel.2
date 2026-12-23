Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8C8606A337
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=AEXugoVu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 289E810F4EB;
	Wed, 23 Dec 2026 12:19:52 +0000 (UTC)
Received: from mail-m825.xmail.ntesmail.com (mail-m825.xmail.ntesmail.com
 [156.224.82.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9416110F4EB
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:19:44 +0000 (UTC)
Received: from [172.16.12.74] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 71fe4d2d5;
 Wed, 23 Dec 2026 20:19:40 +0800 (GMT+08:00)
Message-ID: <0732a306-a321-48da-b3ba-07fab4cc3604@rock-chips.com>
Date: Wed, 23 Dec 2026 20:19:39 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/4] drm/bridge: analogix_dp: Make the platform
 power_off callback return void
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Alexandre Marquet <tb@a-marquet.fr>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 lvc-project@linuxtesting.org
References: <20261207154227.574409-1-n.zhandarovich@fintech.ru>
 <20261207154227.574409-4-n.zhandarovich@fintech.ru>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261207154227.574409-4-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa2a2d7c81803a8kunme88ce2de3565b0
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTx4eVkJNGk5CGU9LSkseGlYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
 b=AEXugoVuABAvooyycDWG7yUcrSr5zG6iywjoRg8NWlXtU/tLZPXZOUsxarhC8ifOl3A/PuXB55lWJrLDsBG1qfRAMFgxi+PTIJgI2NVEVzMRTgTfsLyR4YwdReszKYeE1WtSdXfPPQJJtChyixxhLKLx70UlcvH71LH/OSb9dLc=;
 c=relaxed/relaxed; s=default; d=rock-chips.com; v=1; 
 bh=5T6s5bqu1kG1NjQvsvgzoeEKkjQaRyQRGUxygoZ8WE0=;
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

On 12/7/2026 11:42 PM, Nikita Zhandarovich wrote:
> The Analogix DP core ignores the platform power_off callback's return
> value, and the Rockchip implementation always returns zero.
> 
> Change the callback type and rockchip_dp_powerdown() to return void.
> Keep the existing register-write error logging and clock cleanup.
> 
> Suggested-by: Damon Ding <damon.ding@rock-chips.com>
> Link: https://lore.kernel.org/all/ef8e2289-4118-4437-9822-d5d141021cc9@rock-chips.com/
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> New in v3, added at Damon Ding's request.
> 
> Requires Alexandre Marquet's Exynos pipe-clock conversion [1] or
> Marek Szyprowski's alternative [2], which removes the Exynos platform
> power callbacks.
> 
> [1] https://lore.kernel.org/all/20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr/
> [2] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/
> 
>   drivers/gpu/drm/rockchip/analogix_dp-rockchip.c | 4 +---
>   include/drm/bridge/analogix_dp.h                | 2 +-
>   2 files changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> index 8b24918cea64..d02701f5be73 100644
> --- a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> +++ b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
> @@ -156,7 +156,7 @@ static int rockchip_dp_poweron(struct analogix_dp_plat_data *plat_data)
>   	return ret;
>   }
>   
> -static int rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
> +static void rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
>   {
>   	struct rockchip_dp_device *dp = pdata_encoder_to_dp(plat_data);
>   	int ret;
> @@ -166,8 +166,6 @@ static int rockchip_dp_powerdown(struct analogix_dp_plat_data *plat_data)
>   		DRM_DEV_ERROR(dp->dev, "failed to set edp mode %d\n", ret);
>   
>   	clk_disable_unprepare(dp->pclk);
> -
> -	return 0;
>   }
>   
>   static bool
> diff --git a/include/drm/bridge/analogix_dp.h b/include/drm/bridge/analogix_dp.h
> index 6033137b651e..1ddc51d76b16 100644
> --- a/include/drm/bridge/analogix_dp.h
> +++ b/include/drm/bridge/analogix_dp.h
> @@ -41,7 +41,7 @@ struct analogix_dp_plat_data {
>   	const struct component_ops *ops;
>   
>   	int (*power_on)(struct analogix_dp_plat_data *);
> -	int (*power_off)(struct analogix_dp_plat_data *);
> +	void (*power_off)(struct analogix_dp_plat_data *);
>   };
>   
>   int analogix_dp_resume(struct analogix_dp_device *dp);

Reviewed-by: Damon Ding <damon.ding@rock-chips.com>

