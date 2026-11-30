Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DE7606A336
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=HXv5YWAx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 369F510E4D4;
	Mon, 30 Nov 2026 12:28:37 +0000 (UTC)
Received: from mail-m158239.netease.com (mail-m158239.netease.com
 [47.251.158.239])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BF4B10E4D4
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:28:30 +0000 (UTC)
Received: from [172.16.12.74] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 56851a5d3;
 Mon, 30 Nov 2026 20:28:25 +0800 (GMT+08:00)
Message-ID: <ef8e2289-4118-4437-9822-d5d141021cc9@rock-chips.com>
Date: Mon, 30 Nov 2026 20:28:25 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/bridge: analogix_dp: Propagate errors from
 runtime resume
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
References: <20261125153958.1349811-1-n.zhandarovich@fintech.ru>
 <20261125153958.1349811-4-n.zhandarovich@fintech.ru>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261125153958.1349811-4-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22c6d886903a8kunm2f490392a553c9
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGUxOVk4aGklCTU1JQx9PQ1YVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
 b=HXv5YWAx45OwiJgOQ5rjw0Forizd5WSY1AQ9cCa/VzhLrlmqrF4Of5LfaNFCtqIbbXgeHHvbeXg9qEiENsatPmZqfbeqfYPMwfszGezEYb2r9an+46YiVPOmCPI3njLHm6eqN5iUo4h3adYTNtNWCuqutRoxQ6ACjlupjMZ71XY=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=a9ZjXZbUul9i9AqH4xJLy3+X/znvn/VZjXb7ScW496c=;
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nikita,

On 11/25/2026 11:39 PM, Nikita Zhandarovich wrote:
> Stop controller initialization when platform or PHY power-on fails and
> return the original error to the resume caller. Unwind the platform
> power callback only after it has completed successfully, then release
> the controller clock. Do not call phy_power_off() after a failed
> phy_power_on(), since no successful PHY power reference was acquired.
> 
> Also stop and unwind platform power if setting the PHY mode fails.
> 
> Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY power handling into runtime PM")
> Fixes: 2c0883459ed6 ("drm/bridge: analogix_dp: Add support for phy configuration.")
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> v1 -> v2: Improve on chosen Fixes: tag to mitigate Sashiko's concerns.
> 
> Depends on patches 1 and 2 of this series, also on Alexandre Marquet's
> Exynos pipe-clock conversion [1], or Marek Szyprowski's equivalent [2].
> Without [1] or [2], propagating errors from old Exynos power_on() step
> may break AUX access. Neither [1] or [2] is a part of this series on
> purpose - therefore, these 3 patches must only be applied after
> improvement [1] or [2] is committed.
> 
> This is an updated version of the patch suggested by "Pengpeng Hou"
> <pengpeng@iscas.ac.cn> in [3]. It takes into account issues brought
> up by Sashiko, specifically, an issue of possible unbalanced clock
> disables. This patch was prepared using dependency [1].
> 
> [1] https://lore.kernel.org/all/20261027-drm-misc-next-manta-auxbus-v1-2-3a45c3cf531d@a-marquet.fr/
> [2] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/
> [3] https://lore.kernel.org/all/20260828091334.5793-1-pengpeng@iscas.ac.cn/
> 
>   .../drm/bridge/analogix/analogix_dp_core.c    | 23 +++++++++++++++----
>   1 file changed, 19 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> index 9d77c1d54a6d..3326b51aaeb5 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -1538,15 +1538,30 @@ int analogix_dp_resume(struct analogix_dp_device *dp)
>   		return ret;
>   	}
>   
> -	if (dp->plat_data->power_on)
> -		dp->plat_data->power_on(dp->plat_data);
> +	if (dp->plat_data->power_on) {
> +		ret = dp->plat_data->power_on(dp->plat_data);
> +		if (ret)
> +			goto err_disable_clk;
> +	}
>   
> -	phy_set_mode(dp->phy, PHY_MODE_DP);
> -	phy_power_on(dp->phy);
> +	ret = phy_set_mode(dp->phy, PHY_MODE_DP);
> +	if (ret)
> +		goto err_power_off;
> +
> +	ret = phy_power_on(dp->phy);
> +	if (ret)
> +		goto err_power_off;
>   
>   	analogix_dp_init_dp(dp);
>   
>   	return 0;
> +
> +err_power_off:
> +	if (dp->plat_data->power_on && dp->plat_data->power_off)
> +		dp->plat_data->power_off(dp->plat_data);
> +err_disable_clk:
> +	clk_disable_unprepare(dp->clock);
> +	return ret;
>   }
>   EXPORT_SYMBOL_GPL(analogix_dp_resume);
>   

I think we would rather not see power_off fail, as that makes the
error handling more complicated. Now that Marek has removed the
power_off callback from the Exynos DP driver in [2], I think it is
time to make power_off return void. I am quite sure the Rockchip
side can accept that as well.

Note that your err_power_off path already ignores the return value
of power_off, which also suggests it is not expected to fail.

Could you add this as a separate patch in your series too?

Best regards,
Damon

