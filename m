Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418B9606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RlvJ24rU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97B8E112794;
	Thu,  3 Dec 2026 10:40:11 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB849112791
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:40:05 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so7792257f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796294404; x=1796899204; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F1GzR4KYXSOfXmuMcPZ+apKa+pnbcf81X8y2PTihkKE=;
 b=RlvJ24rUMFKjtGXKWikoMBkTFbBXU929cX8Z6TnGjQENXJHPLzuntsZbZx/J92wCK0
 pivRuZ7URQnIM8/DDaRyP2xVdm7xVOqdeor0qxJdgLSimBK9OdY0bndBHzZO5fHqicqo
 uVaszIW5cRM8guHdRQU4USSBBM6j7uhgAM8hrf8J8h85X7xD95XHhoOYUlhwts8VTekn
 88AzuBR/N826WB7M6anC0e9nnMSUopCbbZdMvYvwnvjxzw3Pa+O1nVwSktxOj9Uu823H
 afaNfC+WMLXs3+vGMcyFRgExl+Wa70XBrdmYqzT/H130qxgYhLNwc7joFljobR+VYXED
 hXHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294404; x=1796899204;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=F1GzR4KYXSOfXmuMcPZ+apKa+pnbcf81X8y2PTihkKE=;
 b=HhUIOI+NH44QT9CR75OWmiTyDCB8IQLAa76AccfPqtcRMyf3iwYU9Xk/m96Dd84E1c
 e5KDOYDI8Dhh7g5yjvz/jPik3CNCDvIoNffVdUFpUFqOUctWWSfJZeoJeMOTiyN1aGWl
 nYElmlmTxzSOljalHCBKa8Utb9PjN07g4UEb5WgO1GTqfnd49vDjJ6BO5UkIy1SYaBX8
 QqzvsgQNi7SFSExgbWBpmu5CNrfJzNf44msrPIxysvcALYvYMh64halht98IK0SXn9qV
 QN0lBaLS8WBYyA5pczUhsw0dBSjuTdHL8R/2UzVwKFsuH6VxBHy7nD61G91Os7tNxQrP
 /gsQ==
X-Gm-Message-State: APuU4Z+KR0b2aguSOA7y423oO5/uesO1iznkTia6G1ZUuI4n5gihyK4e
 SdOpsJvGwUVwHT5pNsGCVVihndYaJhVe/kloqEOJGhURPdtBK3A/qeCFwKZB1FI5PE8=
X-Gm-Gg: AZFdTZd7Vls67zcSO1d3aylMHeh2gQEfkBiJ5LaOsYtMnBcmzye+laFjgYXgSrVxtEE
 RncvjOWRDTRnbjTKtVgQpjEXEkmu/Adb3hQWTkqJhcEhL1rlLnlhhtHcvAxvFbbsgmMCmV/oVXj
 GUcSojSbFw8Vaj6INtjt3UPdNuoroI40Y2DehZ21VGpdNzpR5aF2A40wBeh0S1pTypFLd59uHhp
 XnVgLTu4rVly3ohl/Klvt14mdAIGJFEToMU/lFQX/rKkBXoRNxsruixj8/69mr07qI6P8DBV+Q8
 RE1SPTE1xmGN1lJg6jlfxxoJaHr5JDmwNu89qrUIBhRAFvW6k3CG/eXziY62yNq0Ga+d7ISgtvL
 gXuB+Ug4graRr5BpHsHNdRTPE99u1JjMGdud5twJ2wJqIdF5YtPEDidPiudD9aR+00hCyqpJ/ae
 ym5XJIhDl5MIxv0dx2UB4H+Y4xc0fEKqHEqD+c+Svyd5hJCgseOBrfLZFp3tCt+CazHs0V8TX8D
 OnrUBDE9dTiKvxpUwSvLRzG+7G3lAE6ECe15GHIOClCT3yj/rUGsNe7rsl2k8qsJ7RznOS/ViK1
 Tx8ruY+VLa2ex0d8l0Hprk0i4iDtv1EfNqTHzBbXr6Z0IZUUaxhgbJpfduST/o18DQc1t+VipGL
 M9qR6UYo=
X-Received: by 2002:a05:6000:2501:b0:4ac:4592:19ab with SMTP id
 ffacd0b85a97d-4ac45921a1cmr79341784f8f.18.1796294403906; 
 Thu, 03 Dec 2026 02:40:03 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f281sm79892799f8f.22.2026.12.03.02.40.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:40:03 -0800 (PST)
Message-ID: <9c7a655a-a3fd-4767-a329-78793fc72e6a@linaro.org>
Date: Thu, 3 Dec 2026 11:40:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v4 2/2] drm/panel: Add Ilitek ILI97680A DSC command mode
 panel driver
To: venkat.yadlapati@yahoo.com, Jessica Zhang <jesszhan0024@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261123-vantage-panel-v4-0-e9c2f15b318d@yahoo.com>
 <20261123-vantage-panel-v4-2-e9c2f15b318d@yahoo.com>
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
In-Reply-To: <20261123-vantage-panel-v4-2-e9c2f15b318d@yahoo.com>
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

On 11/22/26 20:08, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add a driver for the 1264x2780 BOE AMOLED panel driven by an Ilitek
> ILI97680A, found in the Motorola Signature. The panel runs in DSI
> command mode on four lanes with DSC 1.2 at 10 bits per component and
> 8 bits per pixel, two 632x20 slices per line.
> 
> The picture parameter set is not taken from the standard DSC PPS packet
> but written to a vendor register on command page 7. Brightness is
> controlled through DCS with a range of 0 to 16180.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>   MAINTAINERS                                    |   1 +
>   drivers/gpu/drm/panel/Kconfig                  |  16 +
>   drivers/gpu/drm/panel/Makefile                 |   1 +
>   drivers/gpu/drm/panel/panel-ilitek-ili97680a.c | 495 +++++++++++++++++++++++++
>   4 files changed, 513 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e3d7b88a50e8..e2a8093c328a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13044,6 +13044,7 @@ ILITEK ILI97680A PANEL DRIVER
>   M:	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>   S:	Maintained
>   F:	Documentation/devicetree/bindings/display/panel/ilitek,ili97680a.yaml
> +F:	drivers/gpu/drm/panel/panel-ilitek-ili97680a.c
>   
>   IMAGIS TOUCHSCREEN DRIVER
>   M:	Markuss Broks <markuss.broks@gmail.com>
> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 26ffa2378f55..070f152f01e2 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -353,6 +353,22 @@ config DRM_PANEL_ILITEK_ILI9488
>   	  Say Y if you want to enable support for panels based on the
>   	  Ilitek ILI9488 controller.
>   
> +config DRM_PANEL_ILITEK_ILI97680A
> +	tristate "Ilitek ILI97680A-based DSC command mode panels"
> +	depends on OF
> +	depends on DRM_MIPI_DSI
> +	depends on BACKLIGHT_CLASS_DEVICE
> +	select DRM_DISPLAY_DSC_HELPER
> +	select DRM_DISPLAY_HELPER
> +	help
> +	  Say Y here if you want to enable support for Ilitek ILI97680A-based
> +	  DSI command mode panels with DSC, such as the 1264x2780 BOE panel in
> +	  the Motorola Signature. The panel is driven in command mode with
> +	  Display Stream Compression and its brightness is controlled over DCS.
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called panel-ilitek-ili97680a.
> +
>   config DRM_PANEL_ILITEK_ILI9805
>   	tristate "Ilitek ILI9805-based panels"
>   	depends on OF
> diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makefile
> index 365f2e73f6b4..3ac5685662e3 100644
> --- a/drivers/gpu/drm/panel/Makefile
> +++ b/drivers/gpu/drm/panel/Makefile
> @@ -34,6 +34,7 @@ obj-$(CONFIG_DRM_PANEL_ILITEK_ILI7836A) += panel-ilitek-ili7836a.o
>   obj-$(CONFIG_DRM_PANEL_ILITEK_IL9322) += panel-ilitek-ili9322.o
>   obj-$(CONFIG_DRM_PANEL_ILITEK_ILI9341) += panel-ilitek-ili9341.o
>   obj-$(CONFIG_DRM_PANEL_ILITEK_ILI9488) += panel-ilitek-ili9488.o
> +obj-$(CONFIG_DRM_PANEL_ILITEK_ILI97680A) += panel-ilitek-ili97680a.o
>   obj-$(CONFIG_DRM_PANEL_ILITEK_ILI9805) += panel-ilitek-ili9805.o
>   obj-$(CONFIG_DRM_PANEL_ILITEK_ILI9806E_CORE) += panel-ilitek-ili9806e-core.o
>   obj-$(CONFIG_DRM_PANEL_ILITEK_ILI9806E_DSI) += panel-ilitek-ili9806e-dsi.o
> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili97680a.c b/drivers/gpu/drm/panel/panel-ilitek-ili97680a.c
> new file mode 100644
> index 000000000000..ce2cf24bcf09
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili97680a.c
> @@ -0,0 +1,495 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Ilitek ILI97680A based DSI command mode panel with DSC, as found in the
> + * Motorola Signature (BOE 1264x2780).
> + *
> + * Copyright (c) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> + */
> +
> +#include <linux/backlight.h>
> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/module.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <drm/display/drm_dsc.h>
> +#include <drm/display/drm_dsc_helper.h>
> +#include <drm/drm_mipi_dsi.h>
> +#include <drm/drm_modes.h>
> +#include <drm/drm_panel.h>
> +#include <drm/drm_probe_helper.h>
> +
> +#define ILI97680A_SWITCH_PAGE		0xff
> +#define ILI97680A_PPS			0x81
> +/*
> + * The panel takes the PPS through a vendor register, as five zero bytes
> + * followed by the first 94 bytes of the PPS.
> + */
> +#define ILI97680A_PPS_LEN		94
> +
> +struct ili97680a {
> +	struct drm_panel panel;
> +	struct mipi_dsi_device *dsi;
> +	struct drm_dsc_config dsc;
> +	struct gpio_desc *reset_gpio;
> +	struct regulator_bulk_data *supplies;
> +};
> +
> +/* In power-on order */
> +static const struct regulator_bulk_data ili97680a_supplies[] = {
> +	{ .supply = "vddio", .init_load_uA = 300000 },
> +	{ .supply = "vdd", .init_load_uA = 300000 },
> +	{ .supply = "vci", .init_load_uA = 100000 },
> +};
> +
> +static inline struct ili97680a *to_ili97680a(struct drm_panel *panel)
> +{
> +	return container_of(panel, struct ili97680a, panel);
> +}
> +
> +#define ili97680a_switch_page(dsi_ctx, page) \
> +	mipi_dsi_dcs_write_seq_multi((dsi_ctx), ILI97680A_SWITCH_PAGE, \
> +				     0x5a, 0xa5, (page))
> +
> +static void ili97680a_reset(struct ili97680a *ctx)
> +{
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	usleep_range(3000, 4000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
> +	usleep_range(1000, 2000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	usleep_range(1000, 2000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
> +	msleep(20);
> +}
> +
> +static void ili97680a_send_pps(struct mipi_dsi_multi_context *dsi_ctx,
> +			       const struct drm_dsc_config *dsc)
> +{
> +	struct drm_dsc_picture_parameter_set pps;
> +	u8 buf[1 + 5 + ILI97680A_PPS_LEN] = { ILI97680A_PPS };
> +
> +	drm_dsc_pps_payload_pack(&pps, dsc);
> +	memcpy(&buf[6], &pps, ILI97680A_PPS_LEN);
> +	mipi_dsi_dcs_write_buffer_multi(dsi_ctx, buf, sizeof(buf));
> +}
> +
> +static void ili97680a_on(struct ili97680a *ctx,
> +			 struct mipi_dsi_multi_context *dsi_ctx)
> +{
> +	dsi_ctx->dsi->mode_flags |= MIPI_DSI_MODE_LPM;
> +
> +	ili97680a_switch_page(dsi_ctx, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4d, 0x01);
> +	ili97680a_switch_page(dsi_ctx, 0x4f);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa1, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa2, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa3, 0xa4);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa4, 0x0a);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa5, 0x48);
> +	ili97680a_switch_page(dsi_ctx, 0x71);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x85, 0x00, 0x80, 0x0a, 0xf3, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x86, 0x00, 0x66, 0x09, 0x8f, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x87, 0x00, 0x60, 0x09, 0x36, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x88, 0x00, 0x53, 0x08, 0x84, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x89, 0x00, 0x46, 0x07, 0xd2, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8a, 0x00, 0x80, 0x18, 0xb3, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8b, 0x00, 0x66, 0x17, 0xc2, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8c, 0x00, 0x60, 0x17, 0x86, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8d, 0x00, 0x53, 0x17, 0x0e, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8e, 0x00, 0x46, 0x16, 0x95, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8f, 0x00, 0x80, 0x26, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x90, 0x00, 0x66, 0x25, 0x99, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x91, 0x00, 0x60, 0x25, 0x80, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x92, 0x00, 0x53, 0x25, 0x4c, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x93, 0x00, 0x46, 0x25, 0x19, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x94, 0x00, 0x80, 0x04, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x95, 0x00, 0x66, 0x04, 0x00, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x96, 0x00, 0x60, 0x04, 0x00, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x97, 0x00, 0x53, 0x04, 0x00, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x98, 0x00, 0x46, 0x04, 0x00, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x99, 0x0c, 0x19, 0x00, 0x80, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9a, 0x0a, 0x7b, 0x00, 0x66, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9b, 0x0a, 0x13, 0x00, 0x60, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9c, 0x09, 0x43, 0x00, 0x53, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9d, 0x08, 0x74, 0x00, 0x46, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9e, 0x04, 0x00, 0x0a, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa3, 0x04, 0x00, 0x16, 0x80, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa4, 0x04, 0x00, 0x16, 0x00, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb2, 0x19, 0xec, 0x00, 0x80, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb3, 0x18, 0xbd, 0x00, 0x66, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb4, 0x18, 0x71, 0x00, 0x60, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb5, 0x17, 0xda, 0x00, 0x53, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb6, 0x17, 0x42, 0x00, 0x46, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcb, 0x25, 0xb9, 0x00, 0x80, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcc, 0x25, 0x61, 0x00, 0x66, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcd, 0x25, 0x4b, 0x00, 0x60, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xce, 0x25, 0x1f, 0x00, 0x53, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcf, 0x24, 0xf2, 0x00, 0x46, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe4, 0x04, 0x00, 0x00, 0x80, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe5, 0x04, 0x00, 0x00, 0x66, 0x04, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe6, 0x04, 0x00, 0x00, 0x60, 0x14, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe7, 0x04, 0x00, 0x00, 0x53, 0x24, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe8, 0x04, 0x00, 0x00, 0x46, 0x04, 0x00);
> +	ili97680a_switch_page(dsi_ctx, 0x49);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe0, 0x01);
> +	ili97680a_switch_page(dsi_ctx, 0x5b);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc8, 0x03, 0x06, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc9, 0x04, 0x07, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xca, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcb, 0x06, 0x07, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcc, 0x01, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcd, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xce, 0x09, 0x09, 0x07);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcf, 0x03, 0x02, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd0, 0x02, 0x01, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd1, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd2, 0x16, 0x12, 0x13);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd3, 0x09, 0x07, 0x07);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd4, 0x07, 0x06, 0x06);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd5, 0x03, 0x03, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd6, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd7, 0x19, 0x15, 0x16);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd8, 0x0b, 0x08, 0x08);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd9, 0x09, 0x07, 0x07);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xda, 0x04, 0x04, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xdb, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xdc, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xdd, 0x24, 0x21, 0x1f);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x13, 0x10, 0x0d);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xdf, 0x10, 0x0e, 0x0c);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe0, 0x09, 0x09, 0x06);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe1, 0x01, 0x02, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe2, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe3, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe4, 0x2e, 0x2b, 0x26);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe5, 0x1b, 0x17, 0x12);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe6, 0x18, 0x15, 0x10);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe7, 0x0e, 0x0f, 0x09);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe8, 0x04, 0x04, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe9, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xea, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xeb, 0x00, 0x00, 0x00);
> +	ili97680a_switch_page(dsi_ctx, 0x5c);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x80, 0x02, 0x02, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x81, 0x02, 0x02, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x82, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x83, 0x04, 0x04, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x84, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x85, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x86, 0x08, 0x07, 0x07);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x87, 0x02, 0x02, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x88, 0x01, 0x01, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x89, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8a, 0x13, 0x11, 0x10);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8b, 0x07, 0x07, 0x05);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8c, 0x06, 0x06, 0x04);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8d, 0x01, 0x02, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8e, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8f, 0x16, 0x14, 0x12);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x90, 0x09, 0x08, 0x06);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x91, 0x07, 0x07, 0x04);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x92, 0x02, 0x02, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x93, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x94, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x95, 0x30, 0x2c, 0x18);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x96, 0x0e, 0x0d, 0x08);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x97, 0x0b, 0x0b, 0x06);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x98, 0x05, 0x05, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x99, 0x01, 0x01, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9a, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9b, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9c, 0x45, 0x33, 0x1d);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9d, 0x12, 0x11, 0x09);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9e, 0x0f, 0x0f, 0x07);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x9f, 0x07, 0x08, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa0, 0x01, 0x01, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa1, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa2, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa3, 0x00, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xce, 0x10, 0x18, 0x10);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcf, 0x10, 0x18, 0x10);
> +	ili97680a_switch_page(dsi_ctx, 0x06);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc6, 0x01);
> +	ili97680a_switch_page(dsi_ctx, 0x08);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd2, 0x05);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xed, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x45, 0xff);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xee, 0xff, 0xfd, 0xff, 0xfd, 0xf9, 0xfa, 0xbe, 0x76);
> +	ili97680a_switch_page(dsi_ctx, 0x00);
> +	ili97680a_switch_page(dsi_ctx, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x90, 0x01, 0x80, 0x23);
> +	ili97680a_switch_page(dsi_ctx, 0x08);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe0, 0x22);
> +	ili97680a_switch_page(dsi_ctx, 0x09);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa1, 0x03);
> +	ili97680a_switch_page(dsi_ctx, 0x1e);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc1, 0x70);
> +	ili97680a_switch_page(dsi_ctx, 0x05);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x83, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x84, 0x01);
> +	ili97680a_switch_page(dsi_ctx, 0x1c);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe1,
> +				     0x10, 0x80, 0x9a, 0x65, 0x59, 0x54, 0x69, 0x95,
> +				     0x56, 0x6a, 0x55, 0x99, 0x9a, 0x55, 0x55, 0x25,
> +				     0x58, 0x55, 0x66, 0xa2);
> +	ili97680a_switch_page(dsi_ctx, 0x20);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd5, 0x10);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbc, 0x06);
> +	ili97680a_switch_page(dsi_ctx, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xab, 0xaf, 0x86);
> +	ili97680a_switch_page(dsi_ctx, 0x4b);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xee, 0x10);
> +	ili97680a_switch_page(dsi_ctx, 0x03);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbd, 0xd1);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb, 0x29);
> +	ili97680a_switch_page(dsi_ctx, 0x1c);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd3, 0x43);
> +	ili97680a_switch_page(dsi_ctx, 0x08);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xc8, 0x62);
> +	ili97680a_switch_page(dsi_ctx, 0x21);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa4, 0x38);
> +	ili97680a_switch_page(dsi_ctx, 0x23);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x85, 0x15);
> +	ili97680a_switch_page(dsi_ctx, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x08);
> +	ili97680a_switch_page(dsi_ctx, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5e, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x60, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x61, 0x08);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x35);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x53, 0x20);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x51, 0x00, 0x00);
> +	ili97680a_switch_page(dsi_ctx, 0x24);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x85, 0x31);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x89, 0x31);
> +	ili97680a_switch_page(dsi_ctx, 0x2d);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xce, 0x55);
> +	ili97680a_switch_page(dsi_ctx, 0x24);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x86, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8a, 0x00);
> +	ili97680a_switch_page(dsi_ctx, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x53, 0x20);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x60, 0x00);
> +	ili97680a_switch_page(dsi_ctx, 0x2d);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x98, 0x01, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xcd, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x83, 0x01, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf2, 0x01);
> +	ili97680a_switch_page(dsi_ctx, 0x07);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8a, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8b, 0x21, 0xe0);
> +	ili97680a_send_pps(dsi_ctx, &ctx->dsc);
> +	ili97680a_switch_page(dsi_ctx, 0x00);
> +	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
> +	mipi_dsi_msleep(dsi_ctx, 120);
> +	ili97680a_switch_page(dsi_ctx, 0x53);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x86, 0x3d);
> +	ili97680a_switch_page(dsi_ctx, 0x51);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa1, 0xac, 0xac, 0xac, 0xac, 0x22, 0x22);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa2, 0xac, 0xa5, 0xa5, 0xa5, 0x22, 0x22);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xa3, 0xa5, 0x98, 0x98, 0x98, 0x22, 0x22);
> +	ili97680a_switch_page(dsi_ctx, 0x52);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x81, 0xe2, 0x94, 0x77, 0x77, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x82, 0x77, 0x76, 0x76, 0x76, 0x00, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x83, 0x76, 0x6e, 0x6e, 0x6e, 0x00, 0x00);
> +	ili97680a_switch_page(dsi_ctx, 0x00);
> +	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
> +	mipi_dsi_msleep(dsi_ctx, 20);
> +}
> +
> +static int ili97680a_off(struct ili97680a *ctx)
> +{
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +
> +	ctx->dsi->mode_flags |= MIPI_DSI_MODE_LPM;
> +
> +	ili97680a_switch_page(&dsi_ctx, 0x00);
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 20);
> +	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 190);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
> +static int ili97680a_prepare(struct drm_panel *panel)
> +{
> +	struct ili97680a *ctx = to_ili97680a(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +	int ret;
> +
> +	ret = regulator_bulk_enable(ARRAY_SIZE(ili97680a_supplies), ctx->supplies);
> +	if (ret < 0)
> +		return ret;
> +
> +	ili97680a_reset(ctx);
> +	ili97680a_on(ctx, &dsi_ctx);
> +	if (dsi_ctx.accum_err) {
> +		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +		regulator_bulk_disable(ARRAY_SIZE(ili97680a_supplies), ctx->supplies);
> +		return dsi_ctx.accum_err;
> +	}
> +
> +	return 0;
> +}
> +
> +static int ili97680a_unprepare(struct drm_panel *panel)
> +{
> +	struct ili97680a *ctx = to_ili97680a(panel);
> +	int ret;
> +
> +	ret = ili97680a_off(ctx);
> +	if (ret < 0)
> +		dev_err(&ctx->dsi->dev, "Failed to un-initialize panel: %d\n", ret);
> +
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	regulator_bulk_disable(ARRAY_SIZE(ili97680a_supplies), ctx->supplies);
> +
> +	return 0;
> +}
> +
> +static const struct drm_display_mode ili97680a_mode = {
> +	.clock = (1264 + 31 + 16 + 32) * (2780 + 58 + 2 + 42) * 60 / 1000,
> +	.hdisplay = 1264,
> +	.hsync_start = 1264 + 31,
> +	.hsync_end = 1264 + 31 + 16,
> +	.htotal = 1264 + 31 + 16 + 32,
> +	.vdisplay = 2780,
> +	.vsync_start = 2780 + 58,
> +	.vsync_end = 2780 + 58 + 2,
> +	.vtotal = 2780 + 58 + 2 + 42,
> +	.width_mm = 72,
> +	.height_mm = 157,
> +	.type = DRM_MODE_TYPE_DRIVER,
> +};
> +
> +static int ili97680a_get_modes(struct drm_panel *panel,
> +			       struct drm_connector *connector)
> +{
> +	return drm_connector_helper_get_modes_fixed(connector, &ili97680a_mode);
> +}
> +
> +static const struct drm_panel_funcs ili97680a_panel_funcs = {
> +	.prepare = ili97680a_prepare,
> +	.unprepare = ili97680a_unprepare,
> +	.get_modes = ili97680a_get_modes,
> +};
> +
> +static int ili97680a_bl_update_status(struct backlight_device *bl)
> +{
> +	struct mipi_dsi_device *dsi = bl_get_data(bl);
> +	u16 brightness = backlight_get_brightness(bl);
> +	int ret;
> +
> +	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
> +
> +	ret = mipi_dsi_dcs_set_display_brightness_large(dsi, brightness);
> +
> +	dsi->mode_flags |= MIPI_DSI_MODE_LPM;
> +
> +	return ret;
> +}
> +
> +static const struct backlight_ops ili97680a_bl_ops = {
> +	.update_status = ili97680a_bl_update_status,
> +};
> +
> +static struct backlight_device *ili97680a_create_backlight(struct mipi_dsi_device *dsi)
> +{
> +	struct device *dev = &dsi->dev;
> +	const struct backlight_properties props = {
> +		.type = BACKLIGHT_RAW,
> +		.brightness = 7001,
> +		.max_brightness = 16180,
> +	};
> +
> +	return devm_backlight_device_register(dev, dev_name(dev), dev, dsi,
> +					      &ili97680a_bl_ops, &props);
> +}
> +
> +static int ili97680a_probe(struct mipi_dsi_device *dsi)
> +{
> +	struct device *dev = &dsi->dev;
> +	struct ili97680a *ctx;
> +	int ret;
> +
> +	ctx = devm_drm_panel_alloc(dev, struct ili97680a, panel,
> +				   &ili97680a_panel_funcs, DRM_MODE_CONNECTOR_DSI);
> +	if (IS_ERR(ctx))
> +		return PTR_ERR(ctx);
> +
> +	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(ili97680a_supplies),
> +					    ili97680a_supplies, &ctx->supplies);
> +	if (ret < 0)
> +		return ret;
> +
> +	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(ctx->reset_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
> +				     "Failed to get reset-gpios\n");
> +
> +	ctx->dsi = dsi;
> +	mipi_dsi_set_drvdata(dsi, ctx);
> +
> +	dsi->lanes = 4;
> +	dsi->format = MIPI_DSI_FMT_RGB101010;
> +	dsi->mode_flags = MIPI_DSI_CLOCK_NON_CONTINUOUS;
> +
> +	ctx->panel.prepare_prev_first = true;
> +	ctx->panel.backlight = ili97680a_create_backlight(dsi);
> +	if (IS_ERR(ctx->panel.backlight))
> +		return dev_err_probe(dev, PTR_ERR(ctx->panel.backlight),
> +				     "Failed to create backlight\n");
> +
> +	/* This panel only works with DSC */
> +	dsi->dsc = &ctx->dsc;
> +	ctx->dsc.dsc_version_major = 1;
> +	ctx->dsc.dsc_version_minor = 2;
> +	ctx->dsc.slice_height = 20;
> +	ctx->dsc.slice_width = 632;
> +	ctx->dsc.slice_count = 1264 / ctx->dsc.slice_width;
> +	ctx->dsc.bits_per_component = 10;
> +	ctx->dsc.bits_per_pixel = 8 << 4; /* 4 fractional bits */
> +	ctx->dsc.block_pred_enable = true;
> +
> +	drm_panel_add(&ctx->panel);
> +
> +	ret = mipi_dsi_attach(dsi);
> +	if (ret < 0) {
> +		drm_panel_remove(&ctx->panel);
> +		return dev_err_probe(dev, ret, "Failed to attach to DSI host\n");
> +	}
> +
> +	return 0;
> +}
> +
> +static void ili97680a_remove(struct mipi_dsi_device *dsi)
> +{
> +	struct ili97680a *ctx = mipi_dsi_get_drvdata(dsi);
> +	int ret;
> +
> +	ret = mipi_dsi_detach(dsi);
> +	if (ret < 0)
> +		dev_err(&dsi->dev, "Failed to detach from DSI host: %d\n", ret);
> +
> +	drm_panel_remove(&ctx->panel);
> +}
> +
> +static const struct of_device_id ili97680a_of_match[] = {
> +	{ .compatible = "motorola,vantage-boe-ili97680a" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, ili97680a_of_match);
> +
> +static struct mipi_dsi_driver ili97680a_driver = {
> +	.probe = ili97680a_probe,
> +	.remove = ili97680a_remove,
> +	.driver = {
> +		.name = "panel-ilitek-ili97680a",
> +		.of_match_table = ili97680a_of_match,
> +	},
> +};
> +module_mipi_dsi_driver(ili97680a_driver);
> +
> +MODULE_DESCRIPTION("DRM driver for Ilitek ILI97680A based DSC command mode panels");
> +MODULE_LICENSE("GPL");
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
