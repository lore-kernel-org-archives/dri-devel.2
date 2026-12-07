Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9141606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 01:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=CJxf+Oj8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F42B10E1A9;
	Mon,  7 Dec 2026 01:37:41 +0000 (UTC)
Received: from mail-m16023652143.xmail.ntesmail.com
 (mail-m16023652143.xmail.ntesmail.com [160.236.52.143])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1AF210EB2B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 01:37:34 +0000 (UTC)
Received: from [172.16.12.90] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 6fe9fa295;
 Mon, 7 Dec 2026 09:37:31 +0800 (GMT+08:00)
Message-ID: <8b64b7ae-71db-4df8-9f1d-16321e762ae7@rock-chips.com>
Date: Mon, 7 Dec 2026 09:37:28 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] drm/rockchip: lvds: Do not override the panel bridge
 funcs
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
 Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261206-rk3128-lvds-v1-0-09543f8e1e9f@gmail.com>
 <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261206-rk3128-lvds-v1-1-09543f8e1e9f@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24e26203f03a7kunm8563840b41ed97
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRkfVkgdQ0pDSh9CGBlIGFYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
 pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
 b=CJxf+Oj8DMqcG7x4IYBwJZk/BhS97XNeOn4GSDBFHZZuAN6koj72m+ilNFZsiGtGE4ePkINIPve4Z72D9x5UjjTwTl+Ad45l7YdNfkK4RWod0uF7GkNm8+sznrJmbpxQUXL3oDfpAgHjHAY28IsEcaq8HfelRLpb0y7/dLOfoZU=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=6lfgOQ0QhjD6TBri7qRxhaiAWv+H+tDYQL1LKF3dNYM=;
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

On 12/6/2026 11:08 AM, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> rockchip_lvds_bind() wraps the panel in a panel bridge and then replaces
> that bridge's funcs, ops and driver_private with its own, which only
> implement get_modes() through lvds->panel. Since commit b71a623598d3
> ("drm/panel: of_drm_find_panel() return a counted reference"), lvds->panel
> is cleared right after the panel bridge is created, so:
> 
>  - the panel bridge's own pre_enable/enable/disable/post_disable are
>    gone, and nothing calls the panel's prepare/enable any more;
>  - the drm_panel_prepare()/drm_panel_enable() calls left in the RK3288
>    and PX30 encoder hooks now get a NULL panel and do nothing.
> 
> The panel supply is never enabled and the panel stays dark. On an RK3126
> board with a panel-lvds panel, vcc_lcd is switched off by the regulator
> core's unused-regulator cleanup while the CRTC is active.
> 
> The panel bridge already provides modes, atomic state handling and the
> panel power sequence, so drop the override and the now unused
> rockchip_lvds_bridge_funcs.
> 
> Fixes: b71a623598d3 ("drm/panel: of_drm_find_panel() return a counted reference")
> Cc: stable@vger.kernel.org
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/gpu/drm/rockchip/rockchip_lvds.c | 26 --------------------------
>  1 file changed, 26 deletions(-)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_lvds.c b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> index 6b51fab44..231258974 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_lvds.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_lvds.c
> @@ -60,11 +60,6 @@ struct rockchip_lvds {
>  	struct dev_pin_info *pins;
>  };
>  
> -static inline struct rockchip_lvds *brige_to_lvds(struct drm_bridge *bridge)
> -{
> -	return (struct rockchip_lvds *)bridge->driver_private;
> -}
> -
>  static inline struct rockchip_lvds *encoder_to_lvds(struct drm_encoder *encoder)
>  {
>  	struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
> @@ -105,23 +100,6 @@ static inline int rockchip_lvds_name_to_output(const char *s)
>  	return -EINVAL;
>  }
>  
> -static int
> -rockchip_lvds_bridge_get_modes(struct drm_bridge *bridge, struct drm_connector *connector)
> -{
> -	struct rockchip_lvds *lvds = brige_to_lvds(bridge);
> -	struct drm_panel *panel = lvds->panel;
> -
> -	return drm_panel_get_modes(panel, connector);
> -}
> -
> -static const
> -struct drm_bridge_funcs rockchip_lvds_bridge_funcs = {
> -	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> -	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> -	.atomic_create_state = drm_atomic_helper_bridge_create_state,
> -	.get_modes = rockchip_lvds_bridge_get_modes,
> -};
> -
>  static int
>  rockchip_lvds_encoder_atomic_check(struct drm_encoder *encoder,
>  				   struct drm_crtc_state *crtc_state,
> @@ -618,10 +596,6 @@ static int rockchip_lvds_bind(struct device *dev, struct device *master,
>  	}
>  
>  	if (lvds->bridge) {
> -		lvds->bridge->driver_private = lvds;
> -		lvds->bridge->ops = DRM_BRIDGE_OP_MODES;
> -		lvds->bridge->funcs = &rockchip_lvds_bridge_funcs;
> -
>  		ret = drm_bridge_attach(encoder, lvds->bridge, NULL, DRM_BRIDGE_ATTACH_NO_CONNECTOR);
>  		if (ret)
>  			goto err_free_bridge;
> 

Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

-- 
Best, 
Chaoyi

