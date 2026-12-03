Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3934C606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fAL0OvDg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9495911263F;
	Thu,  3 Dec 2026 10:19:11 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3756F11263C
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:19:05 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so147111335e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293143; x=1796897943; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r4zuR14JLMhW/qV9AVaWwvdtBXyx6XX/HuG5h/u1ba4=;
 b=fAL0OvDgvmI/ky8KZH6nrXnw2xeTevp0TWC0hz+mOwmlcaab9a4ahTgtMN7/mubw3S
 kfIkuOv/UWeX7KyPfsacOKaX+jN3JMSR5hHZsf+55QJRnbAyb+KjJbRl7M6FdN44w8/b
 6FWas5IC37JohoEhSxqRRfAg3cY296tWl0Xe/uqfHq3+PiVOfn95O9+5ae8yJBh1uVpF
 hiU0CH/gKMMAWKoEQ0mAWKMpTShi/SCCdhurF/WauoKeMucwKGOKkuc9UXUn0e43aFgk
 NqoYUjYPTfNwK+YxqWUNc6rWQtx46KNdLZxUYgKGzEIxILDYkHZWgS0tXr7lqbs+iNPh
 /mug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293143; x=1796897943;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=r4zuR14JLMhW/qV9AVaWwvdtBXyx6XX/HuG5h/u1ba4=;
 b=0DB38ZKto+RBHgUXiwPX6MdjxvLhZHX3cN5lBF4f6WQHD6syIVKKkmj5jWzeDg/HgO
 c1A4Mk0G+MdxErr+y/T0y0UGahRNIlHYSNwfDq+dSAGYNMojGnaARZaG/qUJH+46127r
 976f6OlaO5jM7f7S5YUlMlMobxY9PdFoTJgwSlWgybZFll13GRSubGxhmKPBXqVe0hwv
 ynm/TwhH4djPwUEwWj0z58g40D+DKLTYDew99vaoric95ZlDa0LQEyyxH9kW2IkWtr5L
 cMQ/x0Ip+VY0dlaBkDH/CNJHu1SBiB/ib/lwxz9vmUERmisK3vb/HKnwpD2fup/GKilL
 2IDg==
X-Forwarded-Encrypted: i=1;
 AL+hErH03Wb8Gwm3IwJAiI4tsbL2snujLOdSzZdh0TuyywyVPsBEAt27n6boajwuvC9yboL6GfDQ3Jrf8RA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+o5wePuzSpVkl6j2r3YWaRVNJiuKFu3rgSikiN+PwG1FrqMBA1
 l+McktfI2Gl02x83dajsOjF8z1fD1hQj97Enzu0bEohx/rRECRafaP1L6ZJgLz+fbHY=
X-Gm-Gg: AZFdTZeH+iu2UGDU5Sb4OymXIidGeXDF2MAoOXpAIIAFUvObBGuE63y9lq0gFyce2Ub
 UvPauiy+ASpN1eZ9PCqoVRRv6/XxybvnUb2asGmciTEx1hJV9FHz3UQ9W1No2lc3JeD3hPiBDqf
 S9ST+k5RWrK4cXj9S6YWbOJyglSwADBu6gwOE0MbcBtSGPtWSdSb94usZtN3bXIX/takQ3nTaXj
 TLkVHIpPz2jreKaYeXjKS39Y+bd3sUdi5PP+QKoZG75QOSv9ZHR7qs888KGMTA1aJgaHE83xnFu
 30XpG6fKvZ5cWWj7wFVhQ5TT+LOKDR30NKh6aaLhncpEbMDVh8s1ZCC4NHpTP1teNWVNuNeUtFq
 ca1cp+cp471wWJ0KdSGzIcRKV4bcCQzmkw3heVzI4wqCFSGMozrDNwKVQeTcikKSKZXRFOU0vWC
 7JTpFKd/bXV08fg38kgzby6zjCbw/F/WE+65EHB3ZbMf3KIyQgxS+L38upUVWsm6c6FBiCH7DuD
 y48BlRqOlHukO+oZ4son3ActWDBNV+6SCAd83AqtELoSl7yf+r8KsN2FDLzy3DyU40KiO1hC4V3
 Li8SadCXCGT6o41aEjyblcmK3jSDUmQrt3IbrNxyOPpOGlC8zHpVxg6xvkZNna21jXkj8Pcsy7x
 g/icmCppRgoN0pPQYRaNFIcm32SPfFA==
X-Received: by 2002:a05:600c:674b:b0:4bb:6847:791f with SMTP id
 5b1f17b1804b1-4bb8880f267mr774853405e9.7.1796293143425; 
 Thu, 03 Dec 2026 02:19:03 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc184d8dcsm283153805e9.1.2026.12.03.02.19.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:19:03 -0800 (PST)
Message-ID: <7b327751-9f4a-442d-a398-79c736f57461@linaro.org>
Date: Thu, 3 Dec 2026 11:19:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 3/4] drm/panel: novatek-nt36536: power off on any
 prepare failure
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090911.3987891-4-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261202090911.3987891-4-xiaqinghuan@mail.ustc.edu.cn>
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
> prepare() only undid the power-up when the initialisation sequence
> failed. Failures of the picture parameter set, the compression mode
> commands or the backlight enable were ignored, leaving the panel powered
> with a wrong state and -- for the backlight -- with the error swallowed.
> Use a single power_off label for all error paths and also check
> dsi_ctx.accum_err after the batched MIPI writes, as those helpers only
> record their error there.
> 
> Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36536.c | 19 ++++++++++++++-----
>   1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> index 7aa26796e2a90..e372e346d8b77 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> @@ -100,18 +100,27 @@ static int novatek_prepare(struct drm_panel *panel)
>   	ret = ctx->desc->init_sequence(&dsi_ctx);
>   	if (ret < 0) {
>   		dev_err(dev, "Failed to initialize panel: %d\n", ret);
> -		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> -		regulator_bulk_disable(ARRAY_SIZE(novatek_supplies),
> -				       ctx->supplies);
> -		return ret;
> +		goto power_off;
>   	}
>   
>   	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
>   	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
>   	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
>   	mipi_dsi_msleep(&dsi_ctx, 28);
> +	ret = dsi_ctx.accum_err;
> +	if (ret)
> +		goto power_off;
> +
> +	ret = backlight_enable(ctx->backlight);
> +	if (ret)
> +		goto power_off;
> +
> +	return 0;
>   
> -	return backlight_enable(ctx->backlight);
> +power_off:
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	regulator_bulk_disable(ARRAY_SIZE(novatek_supplies), ctx->supplies);
> +	return ret;
>   }
>   
>   static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
