Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339AC606A6A3
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nwubL66r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94D7510EAC6;
	Thu, 17 Dec 2026 08:39:40 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B17A112E1B
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:39:34 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so4538515e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797496772; x=1798101572; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
 b=nwubL66r58BPr0kQsjCRQ+SnR7tZQSa9vIciAAep9zMpKb8U5yggp1skxVezpCIYgU
 uxo3cvWCum73WUuti5DkzQJopyEDo9Wi4/j6B3fExMTTgzHMpQyOqsZI8roLfMoFWc+r
 48tPMj1f+CaGKiMb7grFkyldTE8HN6E+OX/rSYVcbESk0eHDX44sTiEel7H1nX/Ai0VI
 eexV4O0kRrOp5iTgJzG1YHcP2p7eECGKvdjr2dJsWUU1pqjYdmK/YscBA7kfUq8QSFFo
 SMJuyEpWWxQwVDg4uEYgWeb4FCD8X3r0ZTTY7hemLO2xkHBHQqNUWjGVSS9eHMlW7J1S
 9vFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797496773; x=1798101573;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=H/R0vr4z5Xjw71ixMuj33kBb06XNKkq4o1fXVQSx9Cw=;
 b=QQ1iVp+7reSPbeVXgT7QqMiOxtZvEbeazvLSZ3UuXg+2Qva8DZnKP17HxvN9QKZSeh
 ldHQwblLLmUUoLKvVTCdQGWA1U8lNKi3UyC1URgblJrXpvMWOy5xeK4H6VyWZOvKoZ8B
 kHXZEF9jqTu0Ys62Gp8Q+ULbXDB4ffNIVMMLm+x3FRCMMzvOLghKzHKKKT+3MnJFs6LJ
 pSXHP4wIYLuhAzEBOD+LYaGsYv1XPtYLiz1y//FDHXYkFotRi83YeW5vNKLsaEwxP068
 9pU+IsPYA1jZfFwaqh6ylMUsEWUyOJuHcbMWxtdhmdlS/xZOQU99Q6uf1tKokwMYDuuH
 BUqA==
X-Gm-Message-State: AB4q+uGZBMN2dSU7G0gPWWkadWjq5KSxyqKdeppL/qBdTYj+Gk3UQ0el
 +xl6gsjSrFEV/jT5Az/TUdP2OrvAeZ5/NarD0sSk63V0WgcXbKJkpIUeIRWn2s5aEQM=
X-Gm-Gg: AZFdTZcKjkwdc/o5yVJtRn/xX0ZG6LRMHKI0M/UHtFgEc10dkFIWc01SaYZz9trwRqb
 +0+lJkURNJ5f4zCwXuTQ4Fkp73FKw4TCSR4UTMx+euJFbYjWLtBs2W42j0MutVNBFDjr9003HNW
 tdrCLTgghsXbDhKAD/5eBOFTVIf4o5SbXOvZ/a3tW6jFu2BMF+omtdo+SYeYQ5KCHP+T3bfGFz1
 DeqANr5cVVr9PA3QWR2gi2s2ftOvXvBgkaxL0w3bqdj5BRzGqs65KjrPYYZEX2PXrcSwd/Hockr
 SUoHLKshzYgJ+COWNkLnFo7Ox3hunpGYzlv5oQowbsSyf02JRAuPv8vyaTcPkb6sb876S9E2Qz4
 Xi3HFQmU4KjD8DWIeky9hkFJCja3CGdMVdO5AMSEaYGtiXORDFEfCoLpvqdaTAiElepm+hGYncc
 Rwxhzg+b59Axdn/xBl7P0bt3H8x89PJZrYd84IA6Q3f+TsGPOQUiEZMdfGSwjjwi3BGY7ItSAdS
 C9IBHHL2hhOPODHuvBw04m3MTQ5j5BEd4OywGtur2O/ChQO6qp/+73wCFzuWqazpTENR7jdYYyT
 YwrwML+Ykbu7/S03VL+GzTv6JJi12LwgDO7xwFIOAnptKR9TsBuUBSTXxrknGstoxlhnSjW2I3S
 KVTZyr7cDHJxyob0SvjmNHparpXLaRA==
X-Received: by 2002:a05:600c:c173:b0:4a7:9006:b176 with SMTP id
 5b1f17b1804b1-4bd9e0b40c4mr16058135e9.7.1797496771905; 
 Thu, 17 Dec 2026 00:39:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3?
 ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm246423715e9.2.2026.12.17.00.39.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:39:31 -0800 (PST)
Message-ID: <13530f6d-3f91-4ba5-be77-a64ac7d18957@linaro.org>
Date: Thu, 17 Dec 2026 09:39:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 11/11] drm/panel: remove the get_orientation() callback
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
 <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-11-10f900a0d5c8@oss.qualcomm.com>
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
> All implementations were copies of the code that lives in the panel core
> now, and none is left.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/drm_connector.c | 9 +++------
>   include/drm/drm_panel.h         | 9 ---------
>   2 files changed, 3 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
> index 91a0d4ad409f..39655dc4a4ba 100644
> --- a/drivers/gpu/drm/drm_connector.c
> +++ b/drivers/gpu/drm/drm_connector.c
> @@ -3387,13 +3387,12 @@ EXPORT_SYMBOL(drm_connector_set_panel_orientation_with_quirk);
>   
>   /**
>    * drm_connector_set_orientation_from_panel -
> - *	set the connector's panel_orientation from panel's callback.
> + *	set the connector's panel_orientation from the panel.
>    * @connector: connector for which to init the panel-orientation property.
>    * @panel: panel that can provide orientation information.
>    *
>    * Drm drivers should call this function before drm_dev_register().
> - * Orientation is obtained from panel's .get_orientation() callback, falling
> - * back to &drm_panel.orientation if the panel doesn't implement it.
> + * Orientation is obtained from &drm_panel.orientation.
>    *
>    * Returns:
>    * Zero on success, negative errno on failure.
> @@ -3404,9 +3403,7 @@ int drm_connector_set_orientation_from_panel(
>   {
>   	enum drm_panel_orientation orientation;
>   
> -	if (panel && panel->funcs && panel->funcs->get_orientation)
> -		orientation = panel->funcs->get_orientation(panel);
> -	else if (panel)
> +	if (panel)
>   		orientation = panel->orientation;
>   	else
>   		orientation = DRM_MODE_PANEL_ORIENTATION_UNKNOWN;
> diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
> index 23170f806ded..0e208a68d056 100644
> --- a/include/drm/drm_panel.h
> +++ b/include/drm/drm_panel.h
> @@ -121,15 +121,6 @@ struct drm_panel_funcs {
>   	int (*get_modes)(struct drm_panel *panel,
>   			 struct drm_connector *connector);
>   
> -	/**
> -	 * @get_orientation:
> -	 *
> -	 * Return the panel orientation set by device tree or EDID.
> -	 *
> -	 * This function is optional.
> -	 */
> -	enum drm_panel_orientation (*get_orientation)(struct drm_panel *panel);
> -
>   	/**
>   	 * @debugfs_init:
>   	 *
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
