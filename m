Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48940606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jf9qlf+O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A601A10E22D;
	Fri, 11 Dec 2026 14:22:04 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE2CD10E22D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:21:58 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bc20334795so8784325e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796998917; x=1797603717; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CsS7nIfVf2qcVq4yx1VjoA4dIhJdNk8OsCFGRD2qyls=;
 b=jf9qlf+OB+vsZED1NjMS8mGhnczTamP3flmfKoZhylmBhVNzuT3lAREvdFUC6d/KcV
 92yqN606jPBZpm8/bXz/NflQRFwU2qXjOSWoc6ITjgFTnt+ZqQiWsF6SsTQQe1zEQuFB
 EDu1VhOCmxx0cK1zQAWpGkl/smVh4hvgM4dc7HZtTZXqgutzR3AsFeyWVPuOFmye3r23
 RjzP3mMPjQNZMvZWrgGlys4u8+029WHC12LjBrCchmrVqPsvM03p+9soo5AvsKR2CEzz
 anzpC8UiKUhLmbXZviSL+G2dZpnDzZZHqfQJMbZMMdOCJTilYj/4yrJ0JvBQ4g/rkdxY
 tUFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796998917; x=1797603717;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CsS7nIfVf2qcVq4yx1VjoA4dIhJdNk8OsCFGRD2qyls=;
 b=mIK5e4tQDH06yNJA4gqQHioTXYexHSuemrSRrsc3dH2m8YbdeKzY/+EeL80ZKHjTIk
 l1NfO0nNlvV0y79KrVhD++QFgpYLtCaaiMaS+OnacJUg+TfM/GswtZ9q6Kt+ipzBR/ne
 A5MZSOP45DiPS2dvR4CoW/zp7LGf3Dui5R2Kx8DnuPPQ4QOr4Y1k40VtxlvM27Vxbi3Q
 CXPHdY25HaaKQud9gtTdvOcAHgVeSKg691J6ZlclplinuMqseutpfmZ35gF/FJ6+Wt8U
 GhJWuGkUthRIcR9Rs50HwbOA7aofN8OIpabMj/I0xVGnuoEWrQ0MVMFBG6unW9WBVBRH
 VJ3g==
X-Forwarded-Encrypted: i=1;
 AL+hErGVYqs5/pmngKvWcO9X77wKz/0TOrghTshC1GmsjRcnj8cKzILKEx8vx46t0SPCl4gaCQSNWaWY+fU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+UnRLxLY84P9Fjsmn4fdzRFz4pCo2UkHTHDog6szSg8vqFs1Ry
 dO7h0L2L7Es9SnJ9Ys7y9/3PgT+HSgAbmggAkaCUqal8PoYi70oBao+xzsUUqhTQCXE=
X-Gm-Gg: AZFdTZdcYjIl10ICL0coEHg368JowHbomVD7kCFa+1YP75+WzQzBcIKEpGdrugWHtvC
 BVjn9j7ZlsFGFrfusXwD0Ovv5VSCvuFq5fpgDeEdRrFq66kU/erckTF3598zKvZevxUfvuGYQbA
 zhv/KzaGyLfl0q5KX9ByWeEx3NMPcL+xsCWnadaBiKFxMF97jI+TKyzTpvuDs4uU5l4+K/8e00e
 eDQqdigy3sUIOL3xTkXHJ1/UWu8UwvUo1DyARul5q4FsFltHAAopCxR07TVBvnIxNaoCMxftsfK
 B9rf+/sOlYQYZ79mq2QyGrxtu7Roy0rbIm0JVIPH5s66O866+FsFTfkUx2kc2bYXI1+0SrYLcPf
 Rbn0N6vN8uAfrZQPqWOjt6xz+0FVE/LlxARJGjmNHzDr1WjWVu1UOGK0L3+yrzlx6pVPHnvK0x5
 Mwj0eYz62wqLs1e1+CJ6jzO69T5umbAqhIQZma3mzC5jtzrTM0/TNVZEbM8BSQvRzUKteOEQjkW
 pgWKSjrniCFQR7RuEmdx12WT7Ql/Vb2bnl3KY842rbZ3TyU6e5ewLzIyUZJrDvoRoUebmWlnZDX
 GseYVRuJ+yA6Z/uGfND/bJOWgMVLubvLTTjmcTCl5jbRgc4OgsB0QqpQP5ONq4NBsDIbOZMB6Mw
 XvubviQWfoabe1yDN63RWHO2xKix+Xo96q9Sm9xxW6ufbtn+ltQ==
X-Received: by 2002:a05:600c:c178:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bc27a450c2mr54511015e9.9.1796998916748; 
 Fri, 11 Dec 2026 06:21:56 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2?
 ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4d8dacsm49830035e9.15.2026.12.11.06.21.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:21:56 -0800 (PST)
Message-ID: <9c5acdc9-c721-48f9-a713-2cfd7b8d0d1f@linaro.org>
Date: Fri, 11 Dec 2026 15:21:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO
 polarity
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 simon.holesch@bshg.com, Bartosz Golaszewski <brgl@kernel.org>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Linus Walleij <linusw@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
 <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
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
In-Reply-To: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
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

On 12/11/26 14:56, Dario Binacchi wrote:
> The reset line of the panel is active low, but the driver sets the
> GPIO to 0 to hold the panel in reset and to 1 to release it, so it
> only works with a device tree that declares the line as active high.
> 
> Invert the values, so that 1 asserts the reset, and add a polarity
> quirk to gpiolib-of for the existing device trees.
> 
> Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
> Reported-by: Maxime Ripard <mripard@kernel.org>
> Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> ---
> 
> Changes in v2:
> - Add the polarity quirk for the existing device trees
> 
>   drivers/gpio/gpiolib-of.c                      | 8 ++++++++
>   drivers/gpu/drm/panel/panel-synaptics-r63353.c | 8 ++++----
>   2 files changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
> index f36e4b171fa7..77d0bb08ddea 100644
> --- a/drivers/gpio/gpiolib-of.c
> +++ b/drivers/gpio/gpiolib-of.c
> @@ -248,6 +248,14 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
>   		 * compatible.
>   		 */
>   		{ "sdw10217201000",	"powerdown-gpios", false },
> +#endif
> +#if IS_ENABLED(CONFIG_DRM_PANEL_SYNAPTICS_R63353)
> +		/*
> +		 * The reset line of the Sharp LS068B3SX02 panel is active
> +		 * low, but the DTS of the BSH SMM S2 boards incorrectly
> +		 * specified it as active high.
> +		 */
> +		{ "sharp,ls068b3sx02",	"reset-gpios",	false },
>   #endif
>   	};
>   	unsigned int i;
> diff --git a/drivers/gpu/drm/panel/panel-synaptics-r63353.c b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
> index d7f2499c961e..4992bffb923c 100644
> --- a/drivers/gpu/drm/panel/panel-synaptics-r63353.c
> +++ b/drivers/gpu/drm/panel/panel-synaptics-r63353.c
> @@ -88,7 +88,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
>   	}
>   
>   	usleep_range(300000, 350000);
> -	gpiod_set_value(rpanel->reset_gpio, 1);
> +	gpiod_set_value(rpanel->reset_gpio, 0);
>   	usleep_range(15000, 25000);
>   
>   	return 0;
> @@ -96,7 +96,7 @@ static int r63353_panel_power_on(struct r63353_panel *rpanel)
>   
>   static int r63353_panel_power_off(struct r63353_panel *rpanel)
>   {
> -	gpiod_set_value(rpanel->reset_gpio, 0);
> +	gpiod_set_value(rpanel->reset_gpio, 1);
>   
>   	/*
>   	 * Sharp requires 300 ms after the reset and 300 ms more
> @@ -138,7 +138,7 @@ static int r63353_panel_activate(struct r63353_panel *rpanel)
>   	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
>   
>   	if (dsi_ctx.accum_err)
> -		gpiod_set_value(rpanel->reset_gpio, 0);
> +		gpiod_set_value(rpanel->reset_gpio, 1);
>   
>   	return dsi_ctx.accum_err;
>   }
> @@ -261,7 +261,7 @@ static int r63353_panel_probe(struct mipi_dsi_device *dsi)
>   	if (IS_ERR(panel->avdd))
>   		return PTR_ERR(panel->avdd);
>   
> -	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	panel->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(panel->reset_gpio)) {
>   		dev_err(dev, "failed to get RESET GPIO\n");
>   		return PTR_ERR(panel->reset_gpio);

Acked-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
