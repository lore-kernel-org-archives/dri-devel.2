Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC34C606A337
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2IRvKET
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B00110E9F6;
	Thu, 17 Dec 2026 08:39:06 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AC3010E9F6
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:38:59 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so3929155e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797496738; x=1798101538; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
 b=x2IRvKET696kTdCbPZLJqsPpMxWJQ3Gxyszswt5DTrqK8NPkNFGOIwDSJYJ5l7CWlU
 n269UoridsgTzZ/xD83nFDfsugrhyC8q58w7yBU2+EH32rEDcsOXRKfaEhALf5U1aLJb
 m6A5TjqDw3yLcYsvAY/2GlFe7CeAfN5OHTKNlgi31DXS4U3IH0rT5o3QeODsKCtSJ+b7
 sS+sQ8rIPuyDsVIt40/GW3+e9kWMO18AR9Bz5pnKSkstPyW/3N268Bv26uCRyJnKrV1X
 uPA/CeLf1IFzJ/iXugc4Oy6gKFVkKMpR4n2hKsPfyWbzFD3jp2pgX8Kzv4kpmJ53Qj5q
 YkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797496738; x=1798101538;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q/SeuF6/kNaTHqR0ZjJ5Ad5yG4zLVcnrplaSgkMMPGQ=;
 b=V7lwLTKQtJBVPCh5rkTzkuOrq6MCCDYpL2NZVlmZhZhpDNrmdx5m+qnbgtzaN8tHNb
 ru0EaHZdWz4aqGHsu2TpehivLd2SkEQqwZP+B+PlkR6Xuqq865EtKsUrt5hqPnV3DcNz
 FQ2H/Plt2ImRubSXEUPc66+4AQcmKcDIAQKQzKh/NfQhz8luueu52R7zeemCcECyJNsw
 5mscIcVzEevnZtTiM09DwkFgXqjlXiYcaJJKCjajy0UPt/aZXetuYWRlXiXkRSns4jue
 ub2Rd06AQFLdTW3CwUxsDWncg15EiGbfyXHrHY6kBX0XwU+STHrW7CdV8hSk6xtmridd
 ysmQ==
X-Gm-Message-State: AB4q+uHmHq1Jl7IhLGaX2FTj6hK3TN44jSLdkkj+npZupcPFbXIMFP9r
 yJcc4yl63K7JKsxFYx2BTVG3NCvcUC11+TIt4Vr21ILLlNkLV7pD377b/X8JmLnkmBM=
X-Gm-Gg: AZFdTZeCowpmhVrubQ9T+A/fPID5eG4rkwtLQwwfH5muknsyVuZcuFMKZDKHau3ozBd
 7lqXyKjOam6L9g388RN7c39v98OEPb3tn9FUZEgzZkKDS8dSgrrTztt1q5K4vSDCCpy5WUgSoiI
 4aPeV4m05ZP9TxPwh9299KyBxavnp014njLex35PyCVZREgtsgSR60hmNuUt2tw75Gq/n9ci9ft
 IYWD4y/TrN5v5CyV24z8ZnXQ6IbLVCtraY34//sDG7GYSq7GApCknSMeKBa+JP8rGQ+fT9+zH2U
 3sA8eeVW0IKiGrxLP1hK+g4TQAZsVFFrSg2zfTJ+CBihResfjq5jRtSOn7qr6sXP1d1I2NPd5YD
 iK9UuctJYmGlNuaIg6adqjmfCREeAJX+/ONy2lXDnua7fy4Xr/O2nmbOnPblKGI/OTUswTeXakq
 qOCyJXkyLipTzKr6WvugC971vj45z0p7D/G6lhKqLnmshBhFRfaiHdKwEzoON5CWDDjJcjxQ4Me
 JvwmplBp4MGUSjM1o47VZJUWjTIdMvXRLgHd3Dxahe4Rq3MF2SpshleZay8uL4pnKjsFbbsEX59
 HsZTYDsFJ4UF58nC+ng+jQiiiCyrpO8iyHf3fR+fZoGFjH3oe8T0o03GveZpYnchZ5HvLCt+ofJ
 kW2IWaKvTPoOg7EjWdy+sALgmpLWU2g==
X-Received: by 2002:a05:600c:4283:b0:4bd:8206:e828 with SMTP id
 5b1f17b1804b1-4bd9900e4d2mr37124915e9.12.1797496737499; 
 Thu, 17 Dec 2026 00:38:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3?
 ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec9c60c76asm239253f8f.6.2026.12.17.00.38.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:38:57 -0800 (PST)
Message-ID: <a7540851-bff2-4982-bf7b-203585d65711@linaro.org>
Date: Thu, 17 Dec 2026 09:38:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 09/11] drm/panel: read the panel orientation in the core
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261216-drm-panel-orientation-v2-9-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Panel orientation describes how the panel is mounted and comes from the
> common "rotation" DT property, yet each driver has to parse it and hand
> it back through get_orientation(). 24 drivers carry an identical copy of
> that code and the rest silently ignore the property.
> 
> Parse it once in devm_drm_panel_alloc(). The callback still takes
> precedence until the drivers are converted. An invalid value fails the
> allocation, just as it fails probe in those drivers today.
> 
> As a side effect all panels honour "rotation" now. Among the in-tree DTs
> this only changes the Motorola Mapphone panel (panel-dsi-cm,
> rotation = <90>).
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/drm_connector.c |  5 ++++-
>   drivers/gpu/drm/drm_panel.c     |  9 +++++++++
>   include/drm/drm_panel.h         | 10 ++++++++++
>   3 files changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
> index da0b16f25ac4..91a0d4ad409f 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c
> @@ -3392,7 +3392,8 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
>    * @panel: panel that can provide orientation information.
>    *
>    * Drm drivers should call this function before drm_dev_register().
> - * Orientation is obtained from panel's .get_orientation() callback.
> + * Orientation is obtained from panel's .get_orientation() callback, falling
> + * back to &drm_panel.orientation if the panel doesn't implement it.
>    *
>    * Returns:
>    * Zero on success, negative errno on failure.
> @@ -3405,6 +3406,8 @@ int drm_connector_set_orientation_from_panel(
>   
>   	if (panel && panel->funcs && panel->funcs->get_orientation)
>   		orientation = panel->funcs->get_orientation(panel);
> +	else if (panel)
> +		orientation = panel->orientation;
>   	else
>   		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
>   
> diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
> index 26d9378563f5..a858c77ab03d 100644
> --- a/drivers/gpu/drm/drm_panel.c
> +++ b/drivers/gpu/drm/drm_panel.c
> @@ -895,6 +895,15 @@ void *__devm_drm_panel_alloc(struct device *dev, size_t size, size_t offset,
>   
>   	drm_panel_init(panel, dev, funcs, connector_type);
>   
> +	panel->orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
> +	if (dev->of_node) {
> +		err = drm_of_get_panel_orientation(dev->of_node,
> +						   &panel->orientation);
> +		if (err)
> +			return ERR_PTR(dev_err_probe(dev, err,
> +						     "failed to get orientation\n"));
> +	}
> +
>   	return container;
>   }
>   EXPORT_SYMBOL(__devm_drm_panel_alloc);
> diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> index d9059a9606fc..23170f806ded 100644
> --- a/include/drm/drm_panel.h
> +++ b/include/drm/drm_panel.h
> @@ -236,6 +236,16 @@ struct drm_panel {
>   	 */
>   	struct drm_connector connector;
>   
> +	/**
> +	 * @orientation:
> +	 *
> +	 * Orientation of the panel, used to set the panel orientation property
> +	 * of the connector. It is read from the "rotation" property of the
> +	 * panel's device tree node by devm_drm_panel_alloc(). Drivers can
> +	 * override it before calling drm_panel_add().
> +	 */
> +	enum drm_panel_orientation orientation;
> +
>   	/**
>   	 * @list:
>   	 *
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
