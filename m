Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D18D606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iO25czWk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E86BF112655;
	Thu,  3 Dec 2026 10:25:37 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C049112666
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:25:31 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so12055850f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293530; x=1796898330; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jxnu/0JQQ5KFVNEga1f8CmP/78itcNvO1Ps/MzeJ8FY=;
 b=iO25czWkMMEfb+vmzzvSJrM7JgQlDcoMPYcDtbnBWIr1ZUYZmrd233dpxosh7plUez
 Bqt8eXtkW7j8PIpPFpGBUX3wWKn85nNHy8oylX8HpdlccaydbjrbhZ90hU0HDLc37aJH
 nLESJtd7p7fkt7t0sgs1Ny5sfzrA4cJozJpRZtgUlyYNq5722wAqL7IXtjxnV/odaZDb
 ln8SPoOrYrnVJS5w/5GVCBMVbhqxo0p6+vkCr8QqKVrhKZffqG43dpbdLr/U7naVuRp8
 nLHjyLCmhyOIJD5nqMzYqzJE+7+aOYo7ehrz33KlSOsxpb/H3ml/4bQR77ULTmrNCkbF
 oBZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293530; x=1796898330;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jxnu/0JQQ5KFVNEga1f8CmP/78itcNvO1Ps/MzeJ8FY=;
 b=EY8WmzVduc6VUDv9yw1m6p2O5YTnehdLFcmd+TwBMIQL0o0QD2ZWXzH30UEKwKo2/4
 orQrCvrl6nAz/Zeg9Yp+GopWVENYkEG4pT+9bX3CXEH4agto/4OKNt+aIA52nUOejyup
 O1LHYOlP8Ep+FWOHTeooDGWKihC2D0APTwPrldNpCTL92JJak9HRSfoc804k68Kd+TYC
 or32JtC8BvuMvoanKeB1iV+b6MSAwDJyMS4D0Kcw+6Xtq1jYAybEQzOG20vj314Y0ciO
 D3pkMvzne6LNfeSUc5qHgnmPTnXnrkTihW2EHP5aei807X5PiuE9Xp8anNF5/vw4VK07
 xkPw==
X-Gm-Message-State: APuU4Z9G2sNcz3yFoDGG2YGsyFUlYwcu9fIAE+3GPPMdf8n0OmDBhx5Z
 wriWlNyawc5eJePFNO8deGMvgBfkwyoOrqiwjQa+gMzlx0HHem3nJOAo61i2B65HvrQ=
X-Gm-Gg: AZFdTZdQggH8734rVXZw6ZYxHFKviPo3vWb1SeinDOMF4CtytPgvrWEuWQP4tCQGF6k
 szRCQLKUozolbj0sKDfF2EKVXJhmJo9MWjdzmhkYmtmElUdzDBDcTTAgEj4lw1omGm/agrgsUzT
 P086KUoMLHnY9sy24Nscgu3rL+H9+EpHEmV8Kw1wgL5kncAxWX5nc24w3GYIiV2WWh/C9ERBLvV
 HflqXKDHdnfjCT7kc6s8Hy92BGXqqWEe9XqTC1p9SBYUF6dxhLwcfs/MISCijYSdTL1jTa/oSyQ
 2o5wScsHDWWwFfdGlhU3dkVD2oNoZRWAHhKNB9BMoJJk17tUjJfT56Yn+b+dFoVpQDdui/gN2bn
 6yuMAIKYNf+8548H/K7KyBJIMdLzkP2k2ikKZF5RGE2V7yeRqUtWlTj5Q31NYwqSXWevTn5xsbv
 t5a3RoXxXx0xlwVuLPySTPMHIyD5r9P5109kiMBoh27M3ipXgLpSmAY4Hsk1m0aJWbN1WwNEHE2
 g02pCij0Y9cGHN5aNjjcQGvXKvaNHr+eQ/6BSHobJDANlODYCyVlT2USn7gTDWLJiCj+khU0b3E
 i8RVNImGWevOv0PxjKK4529EWXYXfpaHedx2U1xyyHYlmBmpNYnuf4Gw+M+8mLTR01lt4bwx2Ss
 eZWBVWlqc
X-Received: by 2002:a5d:64c8:0:b0:4a6:c5f4:cdf7 with SMTP id
 ffacd0b85a97d-4abaa976b7fmr77658734f8f.5.1796293529739; 
 Thu, 03 Dec 2026 02:25:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm83812432f8f.3.2026.12.03.02.25.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:25:29 -0800 (PST)
Message-ID: <530c271c-1854-42b2-8149-751a885a73b9@linaro.org>
Date: Thu, 3 Dec 2026 11:25:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v9 04/13] drm/panel: panel-lg-lh400wv3: Convert to use
 MIPI DBI bus
To: Svyatoslav Ryhel <clamor95@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130114155.72920-1-clamor95@gmail.com>
 <20261130114155.72920-5-clamor95@gmail.com>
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
In-Reply-To: <20261130114155.72920-5-clamor95@gmail.com>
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

On 11/30/26 12:41, Svyatoslav Ryhel wrote:
> Switch from a generic platform driver to a dedicated MIPI DBI Type B
> driver.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-lg-lh400wv3.c | 34 ++++++++++-------------
>   1 file changed, 15 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> index 557bcb6f2ca70..6fe9654a7c3e8 100644
> --- a/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> +++ b/drivers/gpu/drm/panel/panel-lg-lh400wv3.c
> @@ -6,16 +6,14 @@
>   #include <linux/gpio/consumer.h>
>   #include <linux/media-bus-format.h>
>   #include <linux/module.h>
> -#include <linux/of_platform.h>
> -#include <linux/platform_device.h>
> -#include <linux/property.h>
> +#include <linux/of.h>
>   #include <linux/regulator/consumer.h>
>   
>   #include <video/mipi_display.h>
>   
>   #include <drm/drm_mipi_dbi.h>
> +#include <drm/drm_mipi_dbi_bus.h>
>   #include <drm/drm_modes.h>
> -#include <drm/drm_of.h>
>   #include <drm/drm_panel.h>
>   #include <drm/drm_probe_helper.h>
>   
> @@ -25,7 +23,7 @@ static const struct regulator_bulk_data lg_lh400wv3_supplies[] = {
>   
>   struct lg_lh400wv3 {
>   	struct drm_panel panel;
> -	struct mipi_dbi *dbi;
> +	struct mipi_dbi_device *dbidev;
>   
>   	struct regulator_bulk_data *supplies;
>   	struct gpio_desc *reset_gpio;
> @@ -40,9 +38,10 @@ static inline struct lg_lh400wv3 *to_lg_lh400wv3(struct drm_panel *panel)
>   ({ \
>   	const u8 d[] = { seq }; \
>   	struct drm_panel *panel = &(priv)->panel; \
> +	struct mipi_dbi_device *dbidev = (priv)->dbidev; \
>   	struct device *dev = panel->dev; \
>   	int ret; \
> -	ret = mipi_dbi_command_stackbuf((priv)->dbi, cmd, d, ARRAY_SIZE(d)); \
> +	ret = mipi_dbi_command_stackbuf((dbidev)->dbi, cmd, d, ARRAY_SIZE(d)); \
>   	if (ret) \
>   		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
>   	ret; \
> @@ -54,10 +53,6 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
>   	struct device *dev = panel->dev;
>   	int ret;
>   
> -	priv->dbi = dev_get_drvdata(dev->parent);
> -	if (!priv->dbi)
> -		return -ENODEV;
> -
>   	gpiod_set_value_cansleep(priv->reset_gpio, 1);
>   
>   	ret = regulator_bulk_enable(ARRAY_SIZE(lg_lh400wv3_supplies), priv->supplies);
> @@ -73,7 +68,7 @@ static int lg_lh400wv3_prepare(struct drm_panel *panel)
>   	usleep_range(10000, 11000);
>   
>   	return 0;
> -};
> +}
>   
>   static int lg_lh400wv3_enable(struct drm_panel *panel)
>   {
> @@ -129,7 +124,7 @@ static int lg_lh400wv3_disable(struct drm_panel *panel)
>   	usleep_range(10000, 11000);
>   
>   	return 0;
> -};
> +}
>   
>   static int lg_lh400wv3_unprepare(struct drm_panel *panel)
>   {
> @@ -182,9 +177,9 @@ static const struct drm_panel_funcs lg_lh400wv3_panel_funcs = {
>   	.get_modes = lg_lh400wv3_get_modes,
>   };
>   
> -static int lg_lh400wv3_probe(struct platform_device *pdev)
> +static int lg_lh400wv3_probe(struct mipi_dbi_device *dbidev)
>   {
> -	struct device *dev = &pdev->dev;
> +	struct device *dev = &dbidev->dev;
>   	struct lg_lh400wv3 *priv;
>   	int ret;
>   
> @@ -203,6 +198,9 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
>   		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
>   				     "Failed to get reset gpio\n");
>   
> +	priv->dbidev = dbidev;
> +	mipi_dbi_set_drvdata(dbidev, priv);
> +
>   	ret = drm_panel_of_backlight(&priv->panel);
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get backlight\n");
> @@ -211,9 +209,7 @@ static int lg_lh400wv3_probe(struct platform_device *pdev)
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to add panel\n");
>   
> -	platform_set_drvdata(pdev, priv);
> -
> -	return 0;
> +	return devm_mipi_dbi_attach(dev, dbidev);
>   }
>   
>   static const struct of_device_id lg_lh400wv3_of_match[] = {
> @@ -222,14 +218,14 @@ static const struct of_device_id lg_lh400wv3_of_match[] = {
>   };
>   MODULE_DEVICE_TABLE(of, lg_lh400wv3_of_match);
>   
> -static struct platform_driver lg_lh400wv3_driver = {
> +static struct mipi_dbi_driver lg_lh400wv3_driver = {
>   	.driver = {
>   		.name = "panel-lg-lh400wv3",
>   		.of_match_table = lg_lh400wv3_of_match,
>   	},
>   	.probe = lg_lh400wv3_probe,
>   };
> -module_platform_driver(lg_lh400wv3_driver);
> +module_mipi_dbi_driver(lg_lh400wv3_driver);
>   
>   MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
>   MODULE_DESCRIPTION("LG LH400WV3-SD04 MIPI DBI Type B panel driver");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
