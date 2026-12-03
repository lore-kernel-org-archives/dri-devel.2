Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11F0606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gWBDKag5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E7191125AC;
	Thu,  3 Dec 2026 10:23:15 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6483010E623
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:23:09 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so9997334f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293388; x=1796898188; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ShRHAUwPjgZsV1wBTOajZObj8KChfMQpDoVPVXAc3Kw=;
 b=gWBDKag5LvgdkDJzoqV1uio40k8/0IRjdAe1kVebA0wpIzb0XQFlCzrMBOlFxLHPGj
 GC65+I19nz9Mw1LXVuy5f/K2XVD9wyBbRvTVCc0b0bbKhDYQKJvImJqqsd4PH3cQdke2
 V/Ca8Gi/Y3kLeIY5YIgXX0S2Uqe8pNk0phhzabip16KFySW4yBPcurFm/TGguTFTPCu7
 uA8TP2Pl5ALx3p4eYQibKg3w6/NctZExWK9EC9W4vUGryfPcn2oABLcM4XfONtjcVlIr
 nXuNhJs0HtQaSRw0kAcRR5+eDFKlxuGH9cpcYxZsc0j4oc6Ir+FNHqBoB7bTefdIFLR3
 MvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293388; x=1796898188;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ShRHAUwPjgZsV1wBTOajZObj8KChfMQpDoVPVXAc3Kw=;
 b=ick1clyB1sAYbkhu2XiUnx/5+gGyrlL6l5U9mGifHjyt0IDZk6aD2nyfIqG0PRtjgU
 o+1zjKuqr2fn8YV/DdmK13mgwTKLX6ggFAsYOBdWII32WKQ1JsxvyAQ22ELDjUIIEIZm
 +EdVOhKBYZo7WvlGfzFH++iTGfifQMXPJZjs06Um/pEIInp8c1Aj1xnun6QWWhQ3NfXv
 RrIx8b2R2DGXZ00IJ9jdyd1oXNQzWCQVypHvRgnoh7dhbGHYou5OFDZb204ipmUiTqUZ
 5UObYRl1U93lT238uPYNlZxHh1WgjDFgoNhELsZQNJ0JYEnh5DoGRj7yf/A/kHSbwCKv
 eN4g==
X-Forwarded-Encrypted: i=1;
 AL+hErEjjYuEoX3yKNzSeBFA9pndOWYzfBUYwzl9Iy1fg/4/kTmnJD6sUzswkK1p7Spf92w8/C+cDlwwpgQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9R6paqaERVYwdRcu5R3M9/+suJdnMxil1Ze4RGSxSeoE+QH2bd
 XLcedFaK5Eq3FUU5P+A7FBMw6pz7KRkDhr+GBU3KQ7tXU8Sb04vKGui9/rfIhovI+Bk=
X-Gm-Gg: AZFdTZf7iEV/FEWzCnvJJZwfHgUKi2zrnSaz6myjgKyNZBftaxE4hSLkB8W5/nlzcCq
 zIQwaZEDSMulHJlM9x1T8gzmsVy4rErG9a/SpL9bM26U3nWEeLR53Spk2tHdsxfJrsm1KKibS9t
 Aj1ghbQju5rxv2OI0ywWRwwAlGslq/lImZTnIVC3ICx862andr6MjOw20QHfIE+JqETE1phsu9U
 rlIHWz3N7H8u3xBXP5FTepUBurSYQ5Md5z+CjM9Hjj41XCf47+koXq3D0Mmklyg8YBnAfB0d36z
 qDw3vrYBIKPrjurB3my3rmXQ/jeFM7QIproB0fxCCwn4GYlvlMCTcF/anadSJAq8MQidjsN3FTC
 9j3eEtAZDx43x+xHhb8ifZi9iU8JASsmr4hPvXoyJy185KVxgb2DeP6RufTKRjtQRHiOFoUMhSz
 EHWV6/AZqFA8GmvCt3scFU2uPzyrX6FCGEOG+mST+rAxQ1uueW6DSBRjDRwjRj6pNSDtl+NycQ7
 +bIfjNZSTl899pBO73FXXsCvZNKmIivWoOQNqDwPN/13ZI48uDbm98IZFo/+riDW28z4OKlzZWU
 uNnO5ZYSWmlCrsO6Fa7NddtbsutXezy6o/kLyLv6HjCnXPHHYntXe34JVwsZCF/+lP3ki0XbiIO
 aChPVlHagA05BJa8Q0zxERlDRjJZy9g==
X-Received: by 2002:a05:6000:29d3:b0:4a2:6542:989a with SMTP id
 ffacd0b85a97d-4abb4b85a5cmr52094722f8f.52.1796293387509; 
 Thu, 03 Dec 2026 02:23:07 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989b3sm82826650f8f.51.2026.12.03.02.23.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:23:07 -0800 (PST)
Message-ID: <5dbcc670-d9c5-4feb-b16f-c242d036eb97@linaro.org>
Date: Thu, 3 Dec 2026 11:23:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 3/3] drm/panel: Add driver for Anapass ANA38407 DDIC
To: nacht@dxdmail.cc, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
 <20261119-b4-ana38407-v2-3-bddc251bd43f@dxdmail.cc>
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
In-Reply-To: <20261119-b4-ana38407-v2-3-bddc251bd43f@dxdmail.cc>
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

On 11/19/26 20:01, Nizat Mikayilli via B4 Relay wrote:
> From: Nizat Mikayilli <nacht@dxdmail.cc>
> 
> Add a driver for the Samsung AMSA10FA01 2560x1600 AMOLED panel of the
> Samsung Galaxy Tab S9 Wi-Fi, which uses an Anapass ANA38407 DDIC in
> command mode with DSC.
> 
> The init sequence is taken from the vendor panel data for revision D
> of the panel. Only the 120 Hz mode is supported.
> 
> Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
> ---
>   MAINTAINERS                                    |   1 +
>   drivers/gpu/drm/panel/Kconfig                  |  15 ++
>   drivers/gpu/drm/panel/Makefile                 |   1 +
>   drivers/gpu/drm/panel/panel-anapass-ana38407.c | 320 +++++++++++++++++++++++++
>   4 files changed, 337 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e282fbb04e6e..5229bc5f0b94 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8232,6 +8232,7 @@ DRM DRIVER FOR ANAPASS ANA38407 PANELS
>   M:	Nizat Mikayilli <nacht@dxdmail.cc>
>   S:	Maintained
>   F:	Documentation/devicetree/bindings/display/panel/anapass,ana38407.yaml
> +F:	drivers/gpu/drm/panel/panel-anapass-ana38407.c
>   
>   DRM DRIVER FOR APPLE TOUCH BARS
>   M:	Aun-Ali Zaidi <admin@kodeit.net>
> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 7a520b4d60fe..9585c50ee315 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -18,6 +18,21 @@ config DRM_PANEL_ABT_Y030XX067A
>   	  Y030XX067A 320x480 3.0" panel as found in the YLM RG-280M, RG-300
>   	  and RG-99 handheld gaming consoles.
>   
> +config DRM_PANEL_ANAPASS_ANA38407
> +	tristate "Anapass ANA38407-based DSI panel"
> +	depends on OF
> +	depends on DRM_MIPI_DSI
> +	depends on BACKLIGHT_CLASS_DEVICE
> +	select DRM_DISPLAY_DSC_HELPER
> +	select DRM_DISPLAY_HELPER
> +	help
> +	  Say Y here if you want to enable support for Anapass ANA38407-based
> +	  display panels, such as the Samsung AMSA10FA01 which can be found in
> +	  the Samsung Galaxy Tab S9 Wi-Fi.
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called panel-anapass-ana38407.
> +
>   config DRM_PANEL_ANBERNIC_TD4310
>   	tristate "Anbernic TD4310 LCD panel"
>   	depends on GPIOLIB && OF
> diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makefile
> index da5175909d54..d931461dfaa4 100644
> --- a/drivers/gpu/drm/panel/Makefile
> +++ b/drivers/gpu/drm/panel/Makefile
> @@ -1,5 +1,6 @@
>   # SPDX-License-Identifier: GPL-2.0
>   obj-$(CONFIG_DRM_PANEL_ABT_Y030XX067A) += panel-abt-y030xx067a.o
> +obj-$(CONFIG_DRM_PANEL_ANAPASS_ANA38407) += panel-anapass-ana38407.o
>   obj-$(CONFIG_DRM_PANEL_ANBERNIC_TD4310) += panel-anbernic-td4310.o
>   obj-$(CONFIG_DRM_PANEL_ARM_VERSATILE) += panel-arm-versatile.o
>   obj-$(CONFIG_DRM_PANEL_ASUS_Z00T_TM5P5_NT35596) += panel-asus-z00t-tm5p5-n35596.o
> diff --git a/drivers/gpu/drm/panel/panel-anapass-ana38407.c b/drivers/gpu/drm/panel/panel-anapass-ana38407.c
> new file mode 100644
> index 000000000000..dbacdc658495
> --- /dev/null
> +++ b/drivers/gpu/drm/panel/panel-anapass-ana38407.c
> @@ -0,0 +1,320 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026, Nizat Mikayilli <nacht@dxdmail.cc>
> + */
> +
> +#include <linux/backlight.h>
> +#include <linux/delay.h>
> +#include <linux/device-id/of.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/module.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <video/mipi_display.h>
> +
> +#include <drm/display/drm_dsc.h>
> +#include <drm/display/drm_dsc_helper.h>
> +#include <drm/drm_mipi_dsi.h>
> +#include <drm/drm_modes.h>
> +#include <drm/drm_panel.h>
> +#include <drm/drm_probe_helper.h>
> +
> +struct ana38407 {
> +	struct drm_panel panel;
> +	struct mipi_dsi_device *dsi;
> +	struct drm_dsc_config dsc;
> +	struct regulator_bulk_data *supplies;
> +	struct gpio_desc *reset_gpio;
> +};
> +
> +static const struct regulator_bulk_data ana38407_supplies[] = {
> +	{ .supply = "vddio" },
> +	{ .supply = "vci" },
> +};
> +
> +static inline struct ana38407 *to_ana38407(struct drm_panel *panel)
> +{
> +	return container_of(panel, struct ana38407, panel);
> +}
> +
> +static void ana38407_unlock(struct mipi_dsi_multi_context *dsi_ctx)
> +{
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf0, 0x5a, 0x5a);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf1, 0x5a, 0x5a);
> +}
> +
> +static void ana38407_lock(struct mipi_dsi_multi_context *dsi_ctx)
> +{
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf0, 0xa5, 0xa5);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xf1, 0xa5, 0xa5);
> +}
> +
> +/* C1 carries the value, C0 (after B0 03) the 16-bit register address */
> +static void ana38407_write_indirect(struct mipi_dsi_multi_context *dsi_ctx,
> +				    u16 addr, u8 val)
> +{
> +	mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, 0xc1, val);
> +	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb0, 0x03);
> +	mipi_dsi_dcs_write_var_seq_multi(dsi_ctx, 0xc0, 0x0f, 0x00, 0x00, 0x00,
> +					 addr >> 8, addr & 0xff, 0x81);
> +}
> +
> +static void ana38407_slew_boost(struct mipi_dsi_multi_context *dsi_ctx, u8 val)
> +{
> +	ana38407_write_indirect(dsi_ctx, 0x134f, val);
> +	ana38407_write_indirect(dsi_ctx, 0x1362, val);
> +	ana38407_write_indirect(dsi_ctx, 0x1375, val);
> +	ana38407_write_indirect(dsi_ctx, 0x1388, val);
> +}
> +
> +static int ana38407_on(struct ana38407 *ctx)
> +{
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +	struct drm_dsc_picture_parameter_set pps;
> +
> +	ana38407_unlock(&dsi_ctx);
> +	/* SLEW_BOOSTING_OFF */
> +	ana38407_slew_boost(&dsi_ctx, 0x2a);
> +	/* PM_EN_DISP_ON_DELAY */
> +	ana38407_write_indirect(&dsi_ctx, 0x1435, 0x00);
> +	ana38407_write_indirect(&dsi_ctx, 0x0104, 0x23);
> +	ana38407_lock(&dsi_ctx);
> +
> +	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 50);
> +
> +	ana38407_unlock(&dsi_ctx);
> +	/* MX_IP_ENABLE */
> +	ana38407_write_indirect(&dsi_ctx, 0x09b2, 0x23);
> +	/* TCON_INTR_SETTING */
> +	ana38407_write_indirect(&dsi_ctx, 0x1446, 0x02);
> +	ana38407_write_indirect(&dsi_ctx, 0x08cf, 0x13);
> +	ana38407_write_indirect(&dsi_ctx, 0x09cd, 0x05);
> +	ana38407_lock(&dsi_ctx);
> +
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0x5a, 0x5a);
> +	/* TE_ON */
> +	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
> +	/* TSP_SYNC_SETTING */
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x0b, 0xb9);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb9, 0xcc);
> +	/* DSC_SETTING */
> +	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
> +	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
> +	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0xa5, 0xa5);
> +
> +	/* DIA_SETTING */
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x91, 0x02);
> +
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0x5a, 0x5a);
> +	/* ACL */
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 0x01);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x5f, 0xc9);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc9, 0x00, 0x05);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x51, 0xc9);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc9, 0x40, 0xff, 0x26);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x62, 0xc9);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc9, 0x3e, 0x42);
> +	/* BRIGHTNESS_DIMMING_SETTING */
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY, 0x28);
> +	/* SP_SETTING */
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xc3, 0x02);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0xa5, 0xa5);
> +	mipi_dsi_msleep(&dsi_ctx, 20);
> +
> +	ana38407_unlock(&dsi_ctx);
> +	/* SLEW_BOOSTING_ON */
> +	ana38407_slew_boost(&dsi_ctx, 0x2e);
> +	/* VRR_SETTING */
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0x60, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x13, 0xdd);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xdd, 0x00);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb0, 0x10, 0xb9);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xb9, 0x80, 0x00, 0x00, 0x00);
> +	ana38407_lock(&dsi_ctx);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
> +static int ana38407_prepare(struct drm_panel *panel)
> +{
> +	struct ana38407 *ctx = to_ana38407(panel);
> +	int ret;
> +
> +	ret = regulator_bulk_enable(ARRAY_SIZE(ana38407_supplies), ctx->supplies);
> +	if (ret < 0)
> +		return ret;
> +
> +	usleep_range(11000, 12000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	usleep_range(10000, 11000);
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 0);
> +	/* The vendor kernel waits for TCON_RDY here, measured at 125 ms */
> +	msleep(200);
> +
> +	ret = ana38407_on(ctx);
> +	if (ret < 0) {
> +		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +		usleep_range(15000, 16000);
> +		regulator_bulk_disable(ARRAY_SIZE(ana38407_supplies), ctx->supplies);
> +	}
> +
> +	return ret;
> +}
> +
> +static int ana38407_enable(struct drm_panel *panel)
> +{
> +	struct ana38407 *ctx = to_ana38407(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0x5a, 0x5a);
> +	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0xa5, 0xa5);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
> +static int ana38407_unprepare(struct drm_panel *panel)
> +{
> +	struct ana38407 *ctx = to_ana38407(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> +	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 100);
> +
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	usleep_range(15000, 16000);
> +	regulator_bulk_disable(ARRAY_SIZE(ana38407_supplies), ctx->supplies);
> +
> +	return 0;
> +}
> +
> +static const struct drm_display_mode ana38407_mode = {
> +	.clock = (2560 + 34 + 64 + 34) * (1600 + 42 + 64 + 32) * 120 / 1000,
> +	.hdisplay = 2560,
> +	.hsync_start = 2560 + 34,
> +	.hsync_end = 2560 + 34 + 64,
> +	.htotal = 2560 + 34 + 64 + 34,
> +	.vdisplay = 1600,
> +	.vsync_start = 1600 + 42,
> +	.vsync_end = 1600 + 42 + 64,
> +	.vtotal = 1600 + 42 + 64 + 32,
> +	.width_mm = 236,
> +	.height_mm = 148,
> +	.type = DRM_MODE_TYPE_DRIVER,
> +};
> +
> +static int ana38407_get_modes(struct drm_panel *panel,
> +			      struct drm_connector *connector)
> +{
> +	return drm_connector_helper_get_modes_fixed(connector, &ana38407_mode);
> +}
> +
> +static const struct drm_panel_funcs ana38407_panel_funcs = {
> +	.prepare = ana38407_prepare,
> +	.enable = ana38407_enable,
> +	.unprepare = ana38407_unprepare,
> +	.get_modes = ana38407_get_modes,
> +};
> +
> +static int ana38407_bl_update_status(struct backlight_device *bl)
> +{
> +	struct ana38407 *ctx = bl_get_data(bl);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +	u16 brightness = backlight_get_brightness(bl);
> +
> +	if (!ctx->panel.enabled)
> +		return 0;
> +
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0x5a, 0x5a);
> +	mipi_dsi_dcs_write_var_seq_multi(&dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS,
> +					 brightness >> 8, brightness & 0xff);
> +	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, 0xf0, 0xa5, 0xa5);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
> +static const struct backlight_ops ana38407_bl_ops = {
> +	.update_status = ana38407_bl_update_status,
> +};
> +
> +static int ana38407_probe(struct mipi_dsi_device *dsi)
> +{
> +	const struct backlight_properties props = {
> +		.type = BACKLIGHT_RAW,
> +		.brightness = 2047,
> +		.max_brightness = 2047,
> +	};
> +	struct device *dev = &dsi->dev;
> +	struct ana38407 *ctx;
> +	int ret;
> +
> +	ctx = devm_drm_panel_alloc(dev, struct ana38407, panel,
> +				   &ana38407_panel_funcs,
> +				   DRM_MODE_CONNECTOR_DSI);
> +	if (IS_ERR(ctx))
> +		return PTR_ERR(ctx);
> +
> +	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(ana38407_supplies),
> +					    ana38407_supplies, &ctx->supplies);
> +	if (ret < 0)
> +		return ret;
> +
> +	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(ctx->reset_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio),
> +				     "Failed to get reset-gpios\n");
> +
> +	ctx->dsi = dsi;
> +
> +	ctx->dsc.dsc_version_major = 1;
> +	ctx->dsc.dsc_version_minor = 1;
> +	ctx->dsc.slice_height = 100;
> +	ctx->dsc.slice_width = 1280;
> +	ctx->dsc.slice_count = 2;
> +	ctx->dsc.bits_per_component = 8;
> +	ctx->dsc.bits_per_pixel = 8 << 4;
> +	ctx->dsc.block_pred_enable = true;
> +
> +	dsi->dsc = &ctx->dsc;
> +	dsi->lanes = 4;
> +	dsi->format = MIPI_DSI_FMT_RGB888;
> +	dsi->mode_flags = MIPI_DSI_CLOCK_NON_CONTINUOUS | MIPI_DSI_MODE_LPM;
> +
> +	ctx->panel.prepare_prev_first = true;
> +
> +	ctx->panel.backlight = devm_backlight_device_register(dev, dev_name(dev),
> +							      dev, ctx,
> +							      &ana38407_bl_ops,
> +							      &props);
> +	if (IS_ERR(ctx->panel.backlight))
> +		return dev_err_probe(dev, PTR_ERR(ctx->panel.backlight),
> +				     "Failed to register backlight\n");
> +
> +	ret = devm_drm_panel_add(dev, &ctx->panel);
> +	if (ret)
> +		return ret;
> +
> +	return devm_mipi_dsi_attach(dev, dsi);
> +}
> +
> +static const struct of_device_id ana38407_of_match[] = {
> +	{ .compatible = "samsung,amsa10fa01" },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, ana38407_of_match);
> +
> +static struct mipi_dsi_driver ana38407_driver = {
> +	.probe = ana38407_probe,
> +	.driver = {
> +		.name = "panel-anapass-ana38407",
> +		.of_match_table = ana38407_of_match,
> +	},
> +};
> +module_mipi_dsi_driver(ana38407_driver);
> +
> +MODULE_AUTHOR("Nizat Mikayilli <nacht@dxdmail.cc>");
> +MODULE_DESCRIPTION("DRM driver for ANA38407-equipped DSI panels");
> +MODULE_LICENSE("GPL");
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
