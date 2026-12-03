Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9A2606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wiq2j3gU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2CC010E63D;
	Thu,  3 Dec 2026 10:32:04 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0189610E63D
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:31:59 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso12387208f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293917; x=1796898717; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9v1XkTIuFp2TJkCN2Rf+OrJ+dVtihIjclU/atyEsvRU=;
 b=Wiq2j3gUPQl/qrzK9VUcbJGb0ACUQDXgmPFTMvjjEIEWMTvpUqEJeA0tHwk/EL4b3D
 hNLBkPRIVXyDSPUX+i5C4ZDVTyw4dcEehV67JwyZ35S12Pj6Jr9VrNwwuGCEiBK4bskC
 6I+5BtRITRRhE4SRovyL6GkVMI/WKK22neEF5pn/yLxp9HHWyjRB/sLFk9izHyOpVsyg
 SXjbGIWlJwmUx8MKulb0OumUeD6qhZ8q5gqvDx3MyJJjBkJnSUTkFwpYyMkOA4NA7l6w
 IH8g7/WwuwgM3fqzOeKVg7QREb4W2EoI1EqNPg+Rd5c2q4d9+AQ96W7YsXRau1v3B0ix
 3CsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293917; x=1796898717;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9v1XkTIuFp2TJkCN2Rf+OrJ+dVtihIjclU/atyEsvRU=;
 b=F7wdaIkK3zdHZO36OylvyIFzkRDlceSIOlZv3hrnkSsRy5BTxXD1sWhA5iNx7eyk/6
 EHTBrw/6rfAaN9iGV2iz+eYb2Ai43bSV94/FD2XwOIx9sVe0yKHnxDAOQBznVPH3f7CF
 spI37ax9Nvj9+eC+29B7OO529JYkmFgHipcIWxLOwjQN7YQKYuD4neqYN6aWOj+MSppu
 oCU1gD1adzbt2BkgLbJLHZ4m4ZvvEFikTZtlkabssH2m8XL0VgfSI1kJFbbYYi5a1FGT
 KObrStUIws02zElVxP5BW650GRthpcWruMb7/u0ezqMbwTzpKgFzzYIoXcJNKH9JUPC1
 92YQ==
X-Gm-Message-State: APuU4Z+eAxnPVAwVLbFIKHkN4cI1kkfroQuyaNHBT1NK57yvbQIppRk6
 5GBlN+XB1knV1nFgRQt2B8g2Glpnzdwj2OqW8MJxCifS+lNZ9tcBGgy1G3H5kns9KnI=
X-Gm-Gg: AZFdTZcPHWsWo6Ma+C4piEpmY00F6ntXL8fAUNcGv37SikogQbbUFMqyXNj1QlRpTPj
 eldyIL5+I1obQQXjpKEDZWi9nGIjI6vExbYZ5ftBngDDkA4pZkkc7R+n1utu4EjnTj59xOHY4AG
 NieHZG+rPF4BIe29j622mBodmckELqQeyyKcWACHX6bo0hEGYeQE0z/9GM5r3zW9JosNN0i0KSY
 30UvHiUhfDJt4Gj1TS1SrbO2mxMyvr//yluaBC3FuO03BB9Kb0gmFZrKESJMzEd66ypitNhQi7h
 0MDLH3cMbRbr/kIb30IQOcYjYQRgF9CD5AIKiCp3oP63T41OtqeWM/Mhb0rGcfvTXN56Wtt6aRx
 cekOPxxGy7LxVwn/niUKHsm08qc0dEZ+DXKTUGCAcWhmv60Cvh89aqFtsknQP7eWEkth6ynbJ4b
 /LPpPqU56FePoJ68jyG3TneC7r+9BgshMv7U2S0dwLfwKjZS+ihbMrk7NWsIOcdgN/ZHNF4PkBM
 rOjevNlrOlnhpfQoZBsvpCUPrGoU0NjQkMc3ozch1B4uJDruasdnbFdtIwskgbePYoG6czZunIr
 7aUPSbn24zzbjBCtK27swP2woAvA+1a5SCYESufTk0HyFLaD70UR/6mQ7JWKmtCbL0r3U9kzY7d
 57+eFnq1U
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bbe40234eamr21305095e9.16.1796293917323; 
 Thu, 03 Dec 2026 02:31:57 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba3d3679bsm308225225e9.2.2026.12.03.02.31.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:31:56 -0800 (PST)
Message-ID: <7fb2fe74-bcc7-45f6-9457-bf440b91ad19@linaro.org>
Date: Thu, 3 Dec 2026 11:31:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] drm/panel: summit: Reject out-of-range max brightness
 values
To: Thorsten Blum <blum@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Janne Grunau <j@jannau.net>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <lumag@kernel.org>, Neal Gompa <neal@gompa.dev>,
 Nick Chan <towinchenmi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, asahi@lists.linux.dev
References: <20261127131258.682952-2-blum@kernel.org>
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
In-Reply-To: <20261127131258.682952-2-blum@kernel.org>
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

On 11/27/26 14:12, Thorsten Blum wrote:
> device_property_read_u32() reads the "max-brightness" property directly
> into the signed int max_brightness field. Therefore, values above
> INT_MAX are interpreted as negative.
> 
> Read the property into a temporary u32 and validate it before assigning
> it to the signed max_brightness field.
> 
> Values above INT_MAX now cause probe to fail with -EINVAL instead of
> registering a backlight with a negative maximum brightness.
> 
> Fixes: 40115947b59f ("drm: panel: Add a panel driver for the Summit display")
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
> Found by code inspection and compile-tested only.
> 
>   drivers/gpu/drm/panel/panel-summit.c | 9 ++++++++-
>   1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-summit.c b/drivers/gpu/drm/panel/panel-summit.c
> index 84435be52424..2d6fb9e08ddb 100644
> --- a/drivers/gpu/drm/panel/panel-summit.c
> +++ b/drivers/gpu/drm/panel/panel-summit.c
> @@ -1,6 +1,7 @@
>   // SPDX-License-Identifier: GPL-2.0-only
>   
>   #include <linux/backlight.h>
> +#include <linux/limits.h>
>   #include <linux/property.h>
>   #include <drm/drm_device.h>
>   #include <drm/drm_mipi_dsi.h>
> @@ -67,6 +68,7 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>   	struct backlight_properties props = { 0 };
>   	struct device *dev = &dsi->dev;
>   	struct summit_data *s_data;
> +	u32 max_brightness;
>   	int ret;
>   
>   	s_data = devm_drm_panel_alloc(dev, struct summit_data, panel,
> @@ -78,9 +80,14 @@ static int summit_probe(struct mipi_dsi_device *dsi)
>   	mipi_dsi_set_drvdata(dsi, s_data);
>   	s_data->dsi = dsi;
>   
> -	ret = device_property_read_u32(dev, "max-brightness", &props.max_brightness);
> +	ret = device_property_read_u32(dev, "max-brightness", &max_brightness);
>   	if (ret)
>   		return ret;
> +
> +	if (max_brightness > INT_MAX)
> +		return dev_err_probe(dev, -EINVAL, "Invalid maximum brightness: %u\n",
> +				     max_brightness);
> +	props.max_brightness = max_brightness;

>   	props.type = BACKLIGHT_RAW;
>   
>   	s_data->bl = devm_backlight_device_register(dev, dev_name(dev),

It's pity the property bindings doesn't provide a maximum value...


Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
