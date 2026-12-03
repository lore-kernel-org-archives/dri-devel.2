Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB13606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N2AmAS1Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E72F310E5DD;
	Thu,  3 Dec 2026 10:26:07 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9E9D112666
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:26:01 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7579078f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293560; x=1796898360; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6J0SjAErLNlpqc35ipC9n6hhYVBpuygEHSX7KVdn0bc=;
 b=N2AmAS1QtABhFRz6q28ddIVJX5rjYcs+VuQoo0x67OgcIACwiXWD8u1I9M7dO3g076
 NDpNSUO2H2hPX9GWF1xx9loyEX0f8DXdi6xviXzdJ3FrE19E1KF8bhh/oAZbr5g9c2rv
 BP5LX7q8go9ZmPmnTk+ZUGwq9sw9J0qqLj7UiMzkaUm51yzpX2cqbDBV4hHDyxUE1F04
 YimqESqpL2wkpLkLnb4M511L0dYMu/qOni0iXcPnKqIRYxoz8YEwIJwl3KyBlf65GnGa
 ykWV3pyCTaE3ytREvDHpNONcmRqL6Blg5+/PmHzqHJonzT1vrPwpE1WNveQDQt33feae
 ozoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293560; x=1796898360;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6J0SjAErLNlpqc35ipC9n6hhYVBpuygEHSX7KVdn0bc=;
 b=vy/fqbGRdWBQ4wyjqhAfHvzRpnowmhPDE2JUwBB3czqmt5Ocr7+cWIYibsBTlOPX7r
 gcCsSVs7DLo8aO7EhPdeYkQ/jFHt2ppmrCWhHWis4xXJOhg9K7iKCpsO25cc8xyVHomS
 bZQ6YSTagaPI+QlVhkyd7P46YjvnbnihUdqmhUOOnYLoiQHHeyOobIMNePRbng/4D3y1
 ZfisgTozqG78sf+e4VfuYXDF+IOSGh+zn5lKFZvmHoiJed6eY9p+IwXHKH050p2ds8Xe
 x1uKlcgDQ/HnHg3LCSvz/fd9F77tWgz3mxoeQPsbqprDEqOBd3zCWZcmYYCEjS3J8XZ6
 rC6w==
X-Gm-Message-State: APuU4Z9lVwA6Xz3VdpziwX4SoNBWJVRUVQX5JsY4mCCh6/fL4wSocIL9
 L0HBY4iC4w6ACbpo3RNIVduKFPXxe2W0M63hWDEWkzFSWgwMBWUc9MTbk6BMB5DVCFc=
X-Gm-Gg: AZFdTZe9hZf8nsRL/6qevvgb1lyUyiNzzGlDcNcl9E+uQMNUtEihP7vK/3GUqMubZSo
 n52L5MNNqBz4zGWcw4rnQJohcGhYCJPRzoKxKOttACVCXcI/V9KVhx9BUZnnwl1cmdsTNR+v2GK
 2eoWemmanx89oAbgLQySygyV08uHyR3tBEjmlqUUChul9sGWKkRhn3i1k6HoQC/N/IyNX2hRvht
 CnAS8vHNbLg5UBL4H7tFAJPvyhkk6DOKgLUOwdjRXFgauk3GuLtuA/g7TKzR1pmlL6j/MJPVRCx
 qez/dBfsUPS4zhujPhrp7JhT8AW1Tdzitg/dHbaf8eXSudGxNgrMX5zthoHM0isic8VPRHuiI3w
 KXNoNivTmhpRk5AWJml10KnY9Xyq2Z+VBCDAD7fkO96ZE8cqYZpShL9e1W1tloUBoVXVPe9Px8S
 ke29QnZe0pZBylxy8EJTgr7cJIX/VF5akyc/gUbZZFLf9K/I1hOrvBHdY4OTxjFobxiA/4eY9Fl
 vDKeESyV358oq+KVk1iN61VPbULohP4Cs+QyGi4ukG2PiieUmYpxK84Iz8aAmFTmZmJ3OsRKiry
 K024nmXgQbzJMeYdQ8FKBH0cS7CnE/22L4tm3mnCHbUX/KGyb+isIvCmi5vWLGW6YbgrWGRIQs8
 XMBkwx10=
X-Received: by 2002:a05:600c:6290:b0:4a3:59c9:a743 with SMTP id
 5b1f17b1804b1-4bb8882a21amr790935275e9.27.1796293560089; 
 Thu, 03 Dec 2026 02:26:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm641111735e9.4.2026.12.03.02.25.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:25:59 -0800 (PST)
Message-ID: <326ae872-ca1f-4f81-82a9-2a6a8e09b282@linaro.org>
Date: Thu, 3 Dec 2026 11:25:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v9 02/13] drm/panel: panel-hitachi-tx10d07vm0baa: Convert
 to use MIPI DBI bus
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
 <20261130114155.72920-3-clamor95@gmail.com>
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
In-Reply-To: <20261130114155.72920-3-clamor95@gmail.com>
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
>   .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 32 ++++++++-----------
>   1 file changed, 14 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> index 83c2af1be9755..8c17132728807 100644
> --- a/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
> +++ b/drivers/gpu/drm/panel/panel-hitachi-tx10d07vm0baa.c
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
> @@ -25,7 +23,7 @@ static const struct regulator_bulk_data hitachi_tx10d07vm0baa_supplies[] = {
>   
>   struct hitachi_tx10d07vm0baa {
>   	struct drm_panel panel;
> -	struct mipi_dbi *dbi;
> +	struct mipi_dbi_device *dbidev;
>   
>   	struct regulator_bulk_data *supplies;
>   	struct gpio_desc *reset_gpio;
> @@ -40,9 +38,10 @@ static inline struct hitachi_tx10d07vm0baa *to_hitachi_tx10d07vm0baa(struct drm_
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
> @@ -54,10 +53,6 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
>   	struct device *dev = panel->dev;
>   	int ret;
>   
> -	priv->dbi = dev_get_drvdata(dev->parent);
> -	if (!priv->dbi)
> -		return -ENODEV;
> -
>   	gpiod_set_value_cansleep(priv->reset_gpio, 1);
>   
>   	ret = regulator_bulk_enable(ARRAY_SIZE(hitachi_tx10d07vm0baa_supplies), priv->supplies);
> @@ -73,7 +68,7 @@ static int hitachi_tx10d07vm0baa_prepare(struct drm_panel *panel)
>   	usleep_range(10000, 11000);
>   
>   	return 0;
> -};
> +}
>   
>   static int hitachi_tx10d07vm0baa_enable(struct drm_panel *panel)
>   {
> @@ -243,9 +238,9 @@ static const struct drm_panel_funcs hitachi_tx10d07vm0baa_panel_funcs = {
>   	.get_modes = hitachi_tx10d07vm0baa_get_modes,
>   };
>   
> -static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
> +static int hitachi_tx10d07vm0baa_probe(struct mipi_dbi_device *dbidev)
>   {
> -	struct device *dev = &pdev->dev;
> +	struct device *dev = &dbidev->dev;
>   	struct hitachi_tx10d07vm0baa *priv;
>   	int ret;
>   
> @@ -264,6 +259,9 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
>   		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
>   				     "Failed to get reset gpio\n");
>   
> +	priv->dbidev = dbidev;
> +	mipi_dbi_set_drvdata(dbidev, priv);
> +
>   	ret = drm_panel_of_backlight(&priv->panel);
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to get backlight\n");
> @@ -272,9 +270,7 @@ static int hitachi_tx10d07vm0baa_probe(struct platform_device *pdev)
>   	if (ret)
>   		return dev_err_probe(dev, ret, "Failed to add panel\n");
>   
> -	platform_set_drvdata(pdev, priv);
> -
> -	return 0;
> +	return devm_mipi_dbi_attach(dev, dbidev);
>   }
>   
>   static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
> @@ -283,14 +279,14 @@ static const struct of_device_id hitachi_tx10d07vm0baa_of_match[] = {
>   };
>   MODULE_DEVICE_TABLE(of, hitachi_tx10d07vm0baa_of_match);
>   
> -static struct platform_driver hitachi_tx10d07vm0baa_driver = {
> +static struct mipi_dbi_driver hitachi_tx10d07vm0baa_driver = {
>   	.driver = {
>   		.name = "panel-hitachi-tx10d07vm0baa",
>   		.of_match_table = hitachi_tx10d07vm0baa_of_match,
>   	},
>   	.probe = hitachi_tx10d07vm0baa_probe,
>   };
> -module_platform_driver(hitachi_tx10d07vm0baa_driver);
> +module_mipi_dbi_driver(hitachi_tx10d07vm0baa_driver);
>   
>   MODULE_AUTHOR("Svyatoslav Ryhel <clamor95@gmail.com>");
>   MODULE_DESCRIPTION("HITACHI TX10D07VM0BAA MIPI DBI Type B panel driver");

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
