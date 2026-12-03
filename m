Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2C7606A32D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BRHGk/7k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B6DB112744;
	Thu,  3 Dec 2026 10:34:14 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7155311273E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:34:07 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so130075555e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796294046; x=1796898846; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
 b=BRHGk/7kDOyLCGtJYu0/Bbwq19D9hDkY2PZhUwyhBXsqUE13g7VGxuqTX6hXS2MEu7
 72dFbQ8tMU3cg5nKHQsoiZ8FT0N52PpXTpcryB/ECoy5qoTBZkmUYjBjFTzExPabWGay
 Eh18KU/6xETr/wk0fIQnEgE/xt8Do+anahD9RlfDMioNEVnXtrDfOFd9Dj4jUlF6Il7D
 Bu3Ol5rduE+ZrRnZs+YjxyKCZQTNYGmM+D+TKSgGc8uvBtRp8KqIXr8qvtk3PmORnrnN
 uxk0Ub61IZR01gd1QFybnZ7+HJfSr2zxSYbqziWFISozKAz6p0iW5jDqQYc41EmZDtnK
 7fZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294046; x=1796898846;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GxDH7MXX+KRLNIwOG0JZuNH0wT1jsHCOnJzUAad9+mE=;
 b=2sePrDnQT1gkLl/gl7D9M4Ns/17FDN/ezxeMe4zWvJKkFvyQYuxqtlFEu4McJ25beZ
 cPcNgO2gADbrVUuY/7YgUwa3KbKcmr6RHO1RdYgkT0HTNGnoqfI58H8pOtKAi8fr8oNZ
 HJ1lrVhCNoCYq+IhXRGYUMSCo253aczRwVv8gGcHqu71luKfpFHFJOiSyz5S8zgw3Yie
 oRAcVFkC00sPiiRXoMJ7MxWhDD655FdCXMVL68RUFE9EeDOs4s4JVgdgkuUEeiZP2Ltm
 g+icsptVFcAWubNoJxvpIV9QsxipN8pfVDLNwZ/CgbRQ1EaIYTYCSkUIUujr0OPD8cH8
 ClCA==
X-Forwarded-Encrypted: i=1;
 AL+hErE+xNewP0CZxslvZHnUVrkLn0Bm6O1Ut/aAEeM6tOSD97hQ9IBqSG2CrhrK33cmJmKOEpXzCJP7U/k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8aXr/HL7Mnre6KWYckEXW0FAy1JkAlDzLKF5iIUz/n/5io+yvF
 mUJkh3koN0T/C5u6bdD5VM0O91dbsIuhk+C/e6chandxfFrnLULL3fJVsD9WDoBh7o0=
X-Gm-Gg: AZFdTZch2a0mO3Mg193+6tsvOv0KMdSYXby4Fc0EEfxP/5XpkW5C5BGfnni9LMggRWK
 AINtC4K441NMSZK4YX3L9g6RtJLoWwMjdPkEI/uKBpNTv1TRoNZUHNPUZzGewlwPmHrZmnvpZPC
 ZCy0NKxzBGzfBndBiZzVnpdUA4wHxNBK7raduBBzb9sd0o5h7kBkuvlTSigRT08UiyaNvTBzvMv
 RsSqwHe80Hj8tApuYcroAseXz6CjxlS003SiMLv3oMqLhRtx7ITB3TJCKpSMrqCayVRq3pJGlFe
 IlzLDiYGfdwPkRavBptgAJuK5tqJO0YYIcaEtTrq9UeJrA/vqE+Qay9zBbMLeC9hprVv9zE5u9R
 OGPNlp484n4EvzyDeW9n5iek684uXzfRcehi+qvAck+IpJktrbD6yBbX7+dcai3k4BhNzUe5hBf
 MkyHi5x+bpjhify4EjK7HCcUxJN/JDrX5A6oPyWTVMc2It7Nxq9nGEZIyqz8ohUMF2jXhzN8yDD
 X2biZI11UHvLt8FAdFTnkIMTdfxV5B2FaRRjKOYJDXwxkpmEN9hWTkMHd2H0lMN1NqhM+p3CQxs
 KCu6NcxxwP2eU1iuEQ/szVpRxV5jo6Lf3Ve7Sw0qHMcDRFCX/zJkD1jgY0Tkf1VjeXvIet2Ocb4
 epUVfh9cf
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id
 5b1f17b1804b1-4bb88922c6amr778931035e9.15.1796294045663; 
 Thu, 03 Dec 2026 02:34:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0055020sm125726725e9.4.2026.12.03.02.34.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:34:05 -0800 (PST)
Message-ID: <7c12c08c-da1f-4467-957c-24389d093966@linaro.org>
Date: Thu, 3 Dec 2026 11:34:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 06/10] drm/panel: novatek-nt36672e: Verify the number
 of D-PHY data lanes
To: Vladimir Zapolskiy <vz@kernel.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, Ritesh Kumar <quic_riteshk@quicinc.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-7-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-7-vz@kernel.org>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> The NT36672E panel in the MIPI D-PHY mode is connected over 4 data lanes,
> a mismatching device tree description results in a panel, which won't work.
> 
> Get the PHY type of the DSI link from the PHY of the DSI host, and get
> the number of data lanes from the DSI host endpoint to check the match.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 4836751b7d5d..cc3f4d251f55 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -5,14 +5,18 @@
>   #include <linux/gpio/consumer.h>
>   #include <linux/module.h>
>   #include <linux/of.h>
> +#include <linux/of_graph.h>
>   #include <linux/regulator/consumer.h>
>   
>   #include <drm/drm_mipi_dsi.h>
>   #include <drm/drm_modes.h>
> +#include <drm/drm_of.h>
>   #include <drm/drm_panel.h>
>   
>   #include <video/mipi_display.h>
>   
> +#include <dt-bindings/phy/phy.h>
> +
>   static const struct regulator_bulk_data nt36672e_supplies[] = {
>   	{ .supply = "vddi", .init_load_uA = 62000 },
>   };
> @@ -536,6 +540,30 @@ static const struct drm_panel_funcs nt36672e_drm_funcs = {
>   	.get_modes = nt36672e_panel_get_modes,
>   };
>   
> +/*
> + * Get the PHY type of the DSI link from the PHY of the DSI host, MIPI D-PHY
> + * is the default, if the PHY type is not specified.
> + */
> +static u32 nt36672e_get_dsi_phy_type(struct device *dev)
> +{
> +	struct device_node *host, *phy;
> +	u32 phy_type = PHY_TYPE_DPHY;
> +
> +	host = of_graph_get_remote_node(dev->of_node, 0, 0);
> +	if (!host)
> +		return phy_type;
> +
> +	phy = of_parse_phandle(host, "phys", 0);
> +	of_node_put(host);
> +	if (!phy)
> +		return phy_type;
> +
> +	of_property_read_u32(phy, "phy-type", &phy_type);
> +	of_node_put(phy);
> +
> +	return phy_type;
> +}
> +
>   static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   {
>   	struct device *dev = &dsi->dev;
> @@ -598,6 +626,15 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	dsi->format = ctx->desc->format;
>   	dsi->mode_flags = ctx->desc->mode_flags;
>   
> +	/* A MIPI D-PHY link to the panel shall have exactly 4 data lanes */
> +	if (nt36672e_get_dsi_phy_type(dev) == PHY_TYPE_DPHY) {
> +		ret = drm_of_get_data_lanes_count_remote(dev->of_node, 0, -1, 1, 4);
> +		if (ret > 0 && ret != 4)
> +			return dev_err_probe(dev, -EINVAL,
> +					     "%d D-PHY data lanes described, 4 required\n",
> +					     ret);
> +	}
> +
>   	ret = drm_panel_of_backlight(&ctx->panel);
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get backlight\n");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
