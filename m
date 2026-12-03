Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1000A606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S3iANH95
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 754FD11262A;
	Thu,  3 Dec 2026 10:18:57 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D96311262A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:18:51 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-491846221ffso12316737f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293130; x=1796897930; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
 b=S3iANH95fix74K1cGSYJmF/ZFiHQ54+UtTN96OA3ISCLK/+Lxt5ThAGmPVB0LJtqT8
 jQjRL5mYR9+o3PaMTtZcoy/GdIYi39MHcV6K/5cwbAT3mewbA5sfkBmTwvKjyomtb5uz
 CgTW30IHPYcKdmjJAW3/V9TpG6EYVilgtB+J+RQFmvi/rHv8lpft3KQ2wO1NOSKy/RVt
 gNgNSlieabYltCVkJsWg7otCTemBJzYDJDVweu9ADdfxhOIXu+igOLNLsgFMnq5p8M8o
 bFhlWZNfKo5v5iDPUDH4KdFeb/1xKJ/58sjplO3Lfe1VPv2FnlZrAEyF+hmZxs+D+6em
 NV/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293130; x=1796897930;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FZOF9P4Rwv6yU78CI3AEcI21pmdRGzsSKge2CH/Wby4=;
 b=XCgrvNWVffZYj0yII+4fo6CyQFmFBBmBLdDgFykUdpx8ZtqH2VotrH0/ht51n5vMUZ
 zLTi1QefZZcuXy6eUXAIcuP+hnKLwDhsFCwCJBqbxQjKS39EJU8WaY27aOLwhXzQjQ0z
 7uNyvNzwZciSQRtcep/UFkiMbIKfhPXN+YwhvaPB+MwI1XAEMoeW9rfVitgkh2Ki7eil
 iWRN8ZTgHP/Fctm9d9ye7uALTD0kEObJlsAYzdX1eJlshz+87N6VjoHbi4FhFNkhYBX6
 y9zxwoJtRwD15sL15mgnaoEEJQ9z0ERL90LY5EkI2iP/3/fGzwY0nvFH2OP40oGW5dHv
 PDrw==
X-Forwarded-Encrypted: i=1;
 AL+hErGKrBbxyBQbj9xYK6gU58JdGmMWgv99H3YpBQNj/uRZW6pAFsVlNYP9zLjjxc2ZhW+fTwMNHQSvTeg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Uym9Edv/jL/9GQXMCmR8FzBrsZ7t9MfpVN8krK0VsmK91r0Ia
 HGRlPPwcay7TrbXu+NbIiCxV+K15TtAF8GCFGqI9ZjiOs0yzxNltMzbo/GdyvmMfefk=
X-Gm-Gg: AZFdTZdvT5EJiiDFml7rsDTFgvdgg84oGSHQlLVh8VoLFLnKiCNQ3SJL0N9lzhznl0k
 a68Y3ic/LC5HBqBpNyWmNkBnoQvNCtuEH6V8Xn53utMAS5sBDwfDyPhxsf8NXDu/Xf4If8SClj7
 GsZCWuF8+RpSG63i5nFUadRZRDj7tDwMyIWr/VAlJzEEvYM8JmUgsHijxf2Y3aCinbJMK92Lfbw
 0Ras/4Rub1u7Ogia6DARXLRHRAkg7tazfmyaCY5Q1Canz7PB9y3oVd5A6fO6SprdkaZRzcr6sES
 mChvs/Db0cWBtheAeRCWTxIo/8lYK15NZzvZqMi7IldBMsGkuTaRU09wwOs6TfIk8Cv9MP5DrZY
 JBm6zomtI0h4XKw3aiLnpmr5Z//WPAm41qi56Qnr7SOrqHLkgl5ySHDNIByOAOXgUMOM4SM4yJu
 pQDZyIjXYW2anIoxDjSGKTkNjfE6GGjKY8wvZ5LNo8DDtcMMN4QM1BisjdLbiEdxXSLic+jdrTB
 iOjT9aP7TfHeD74D1lMIhcQKoQlV4I9mZJtgQXCyqFlVND9wqMM1Sq94C2KG8u5oRAuJMplIKOE
 OcfVcuNg+YA69FVSCdw6YqMbc3mcwzlv2Ag7Qy1+zmCeSWzPI7KdkMY/pUmI/ztJwG67lCAUSlI
 kZT5AvWtUKM7SKkAsRUd7TEmPqSIn
X-Received: by 2002:adf:e013:0:20b0:4aa:812f:4cc6 with SMTP id
 ffacd0b85a97d-4abb27274cfmr58442576f8f.22.1796293129626; 
 Thu, 03 Dec 2026 02:18:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm4512814f8f.41.2026.12.03.02.18.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:18:49 -0800 (PST)
Message-ID: <f3aebc5a-9834-4097-b87e-dc7cd16b0321@linaro.org>
Date: Thu, 3 Dec 2026 11:18:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 2/4] drm/panel: novatek-nt36536: finish setup before
 attaching DSI devices
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090911.3987891-3-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261202090911.3987891-3-xiaqinghuan@mail.ustc.edu.cn>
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

On 12/2/26 10:09, Qianhui Xu wrote:
> Attaching a DSI device can bind the DRM bridge and immediately prepare
> the panel. Two things must be ready by then: the backlight device, which
> prepare() enables, and the MIPI DSI format/mode flags of every DSI
> device of a dual-DSI panel. Resolve the backlight before
> drm_panel_add()/attach, and configure all DSI devices in a separate loop
> before attaching any of them.
> 
> Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36536.c | 26 +++++++++++--------
>   1 file changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> index 003e8561dc45b..7aa26796e2a90 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> @@ -439,6 +439,18 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
>   	ctx->dsi[0] = dsi;
>   	mipi_dsi_set_drvdata(dsi, ctx);
>   
> +	/* Resolve suppliers before attachment can bind DRM and prepare the panel. */
> +	if (desc->has_dcs_backlight) {
> +		ctx->backlight = novatek_create_backlight(ctx);
> +		if (IS_ERR(ctx->backlight))
> +			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
> +					     "Failed to create backlight\n");
> +	} else {
> +		ret = drm_panel_of_backlight(&ctx->panel);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "Failed to get backlight\n");
> +	}
> +
>   	ctx->panel.prepare_prev_first = true;
>   
>   	ret = devm_drm_panel_add(dev, &ctx->panel);
> @@ -450,23 +462,15 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
>   		ctx->dsi[i]->format = desc->format;
>   		ctx->dsi[i]->mode_flags = desc->mode_flags;
>   		ctx->dsi[i]->dsc = &ctx->dsc;
> +	}
> +
> +	for (i = 0; i < num_dsi; i++) {
>   		ret = devm_mipi_dsi_attach(dev, ctx->dsi[i]);
>   		if (ret < 0)
>   			return dev_err_probe(dev, ret,
>   					     "Failed to attach to DSI host\n");
>   	}
>   
> -	if (desc->has_dcs_backlight) {
> -		ctx->backlight = novatek_create_backlight(ctx);
> -		if (IS_ERR(ctx->backlight))
> -			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
> -					     "Failed to create backlight\n");
> -	} else {
> -		ret = drm_panel_of_backlight(&ctx->panel);
> -		if (ret)
> -			return dev_err_probe(dev, ret, "Failed to get backlight\n");
> -	}
> -
>   	return 0;
>   }
>   

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
