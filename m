Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3973606A698
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wRTEsnKO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49223112DED;
	Thu, 17 Dec 2026 08:39:51 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AFA2112E0E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:39:45 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so3088345e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797496784; x=1798101584; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
 b=wRTEsnKOQ9DCQpKxI7ST97ZgOxqJdy4Hn9V5HSB9cKrK00HkqVxuUZ/MReqmePv1yt
 BYt8ALTe8rqs6wqbtpCedf8NQuA3LJPIhkZvOddr+ldCAbVT7rjXYsVClJ8shKS4TFNa
 eZIYSUU4hQKqUPnh6pAuvb81dEakxA24r/A7o3qJS3m+ThQytBxRB1/HZm1bPG9Xbk8O
 +httUrVDbYCFA1FFjukR3nk8+KlgD/A+AwlQtmoHdDfEq/FQii+2Q8bJeTVynwTKc34m
 v4ihn2UaN0X6RcieFv3Q0nikMfVa92ppqSYE5hDPh/deVs9L/FXh/IgbgHtVRqqXqbxf
 +0PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797496784; x=1798101584;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
 b=dYru1cBo+KfrprV4DgIc3QJHyWT1CERJZ61b7DB3u0HhC8rCfCD9t62s06tpHBrsOu
 BSeWY6rwstOMcacq7ShLKBxTBc+B4M23paGuxKawwMW9Rg8XREYdtZYqmjpKFmhGqw0A
 mJGNZ0f8Ss006ESfIyrauENMfSr0h2Y33vtrfHDnARlMFf769Xf68yi5y06CdNWzt4YS
 9wqruHg2NhpTpctr8g517ELM8UbNVje75Bk85XInLkSLx87JmeQNG/OxR2duDKduXe64
 qDfnNB5osboVXUw1NCrZJ1rno5yN8ujVFF5I5A2Er0ttKk1q89zT3ElDKmecXDQNKM0C
 LfsA==
X-Gm-Message-State: AB4q+uHypTUiqFxTmRFmf9mSMnjN+bv2WZttqfRNNO6SJVAO4IAD7seo
 N08K5sWUEwCnDYfM4sLtmdZr3xf/TWlKxKP4rH3ckeY87U4OyDBgkWX+S2ttmiWmyNc=
X-Gm-Gg: AZFdTZcbgkWkJtKqTbhDAESR6IzJKZGCodKp7Nunv+1oPyc3stfWyiScQAqWyVAmRi2
 IUQ6iYXvTSFVo8XTy9Xj08dJVzCUAQ+ZymbXSZ8AOzi377g+s3efnX32s/YL7zap5TdmzaDhXzy
 ujhVlPP9OcPCzqXeIlnTZ3syApB6dvg5o5eWCetNKGXbTcs/eAkqzGPZtkZUxB3UG4udDeNYu36
 0j9UpyKFwKaPcYRGieWd1/spTh3Y1xSaEtzqW79EB0JUGofs+6W6rCs3OjWZRSIkVFi8+ErdGbY
 9zvVLkrtPZz96g/6Kvl4WQkWwNeWiu1BiyKZMM1bbnVQ+us5v9rsZiWkVHh5YERwRxP7ptlDS4g
 3YTLE2/iSrk5RECJWpsTaLkMc0PiSfC/HydmUrMPwFTUzoYERxA3yPiTcroH2Sb9o438SSBZVp3
 TyM5QpZkkti8Ls63y+Hp5mwRFVBPBDO6zSfxTaP22qCJ9Ydny50jQWci+kmeSfYJsKGH2XFrII1
 O+ibPSoyHg8uhfaO91DiHSAcCLfTnBajd55oq+8rQtp2QmrSnqvKwTvCxOoEax3yZ3w2YzNaQ3w
 oBY/1xR8ePBCYXpKRDTTVDIz97c5LivcWU+0ZJBjZxnGSsjpOwnJAoUwCLQA2u/7GG2ylNeWv+T
 JpmGl7VWPqMinjaT1hN1ApnNNevh5Mg==
X-Received: by 2002:a05:600c:4e54:b0:4bc:23ab:9b84 with SMTP id
 5b1f17b1804b1-4bd9e0bbae2mr18213825e9.16.1797496783385; 
 Thu, 17 Dec 2026 00:39:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3?
 ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93496beasm73472345e9.5.2026.12.17.00.39.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:39:42 -0800 (PST)
Message-ID: <4a019e11-3a72-4af7-b94e-9569b87afc90@linaro.org>
Date: Thu, 17 Dec 2026 09:39:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 01/11] drm/bridge: anx6345: set the panel orientation
 on the connector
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
 <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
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
> The panel is used directly, without the panel bridge, so nothing sets
> its orientation on the connector apart from the workaround in the
> get_modes() of some panel drivers, which runs too late.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> index 0cff9ff0265a..9baa1c446f59 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> @@ -525,6 +525,13 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
>   
>   	anx6345->connector.polled = DRM_CONNECTOR_POLL_HPD;
>   
> +	err = drm_connector_set_orientation_from_panel(&anx6345->connector,
> +						       anx6345->panel);
> +	if (err) {
> +		DRM_ERROR("Failed to set panel orientation: %d\n", err);
> +		goto connector_cleanup;
> +	}
> +
>   	err = drm_connector_attach_encoder(&anx6345->connector,
>   					   encoder);
>   	if (err) {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
