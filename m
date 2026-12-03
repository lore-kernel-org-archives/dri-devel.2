Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBE1606A680
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O2MyDWdu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A41A410E0C8;
	Thu,  3 Dec 2026 09:32:10 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0492810E0C8
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 09:32:05 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso131450885e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 01:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796290323; x=1796895123; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zb+9a3qREEKVP43Qe67OgeGnwtaSL3JaAoCBkc7q9Sk=;
 b=O2MyDWduVWeU4Ga/VY3138af6MqVqm7LoyJREqVZi1G9k7MAjVOuNI+ZRueeOrl0wZ
 g+5dX3YgnPCZPpegOQvkd048PdC+U/DQxL23LqEF+Q+8tTrOrEhcqeRoTxfEeBaLUqYC
 1ku3gSkhK98ngulHPeLK07hq8NSQG58TVKrsNxu6hzSYUpN4GmFQ3vkUQcshT8LxIjfh
 9vVhU+ziqLDXuf2yG5+VbM84Cc9gxGKqCye4ik8S8cvXcz/RrjY2oyva3Fuqy3h4flEG
 ScLpMSEqqA/9Qd2n1hzf99SDiYQSdNOHKLmzCK4oKvO64nisZCHraHBcMZ38tojrIEjp
 SMQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290323; x=1796895123;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zb+9a3qREEKVP43Qe67OgeGnwtaSL3JaAoCBkc7q9Sk=;
 b=kNkqpz4BGjdqrFdl1nN9sq9YM1vCdcU1+Su7PcMmBsb7kODceklwK5t9WRz1iujM+d
 uVZb5eQJcdywcEzGKE0+aUtB1Knwi7ejSBize/DVHEQRY7KrZxsK+5MAzBc3d5Eq/9ur
 z+XU/0dEPpnXq1Qi6n5JhmMZLMfZ2zn7zeT648IyK72kuALEkS+iaO7jebyHxV2VQo6T
 eaz+1WWsGeUG23dXJlZs5SEakXa3IPY1QxYGt1+yUYxaa0dbwiTFmFXWHnP+0Gt8XeJj
 Jej1EywotesfpD2fnaLsvA+1X1VCMKDyNYqtEg2gdWAjISAOiuxaMbtYJG5gv+RVHl3B
 tOmA==
X-Forwarded-Encrypted: i=1;
 AL+hErEKyrKRtg8G3U5Txp81sD9nd5nfgMAWAHmTY44iet55xuSK/t2skQsw2ACBZDX/Q+1EcMXN6p1TA7s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/T5zJqZ8Dm7qZkx2X6pMPvpdUf2tDvZRXWAdfye2W79f1au7SS
 KjWZ7VIKhtszUPwpzv2PjsHvzsR0XSEpazo7npCPAUXwJMhLAfNfBbXdtf5LLJof/0E=
X-Gm-Gg: AZFdTZcb/2jtpXbN2wGApSRx1Ih4HPahF7FVAWB/gywjlEeZEpLGMq9GERXIzzSFrQU
 cI/ECjzwmZ1BG/Gzdo9mYhusYQPqbihlPuXwSSXZOIX3bih8TE/wuhQUQ7+ENWjaODEtEE9ltIt
 nkYzu5zK/KeV+kEWpInrlEX5E64IjiT4hady3lyu5S/x5sDmilQCGQsLtCbe4k9wJkrZ+ws5ltH
 gOLJ1kW5nG/9oKv91ZQ9N7EOxyvI9UtG+S+BVSJAEFIAy90KTF0EJhx2RMc6h+9GA1aaI0mgU/O
 oH6aRnD4DTABgDiVzgZeFLE48FcAieshIZYqTdFSPZmco1wOtjAK6t94ZkDgiF7wWVIV68/CRer
 wF7pDm7s4mupV85UvvR62783VIynF1EIR9ChjjZCtTSq64RxWK/UOoWqEszP5eya/oMm+XJ+Xom
 50R5ru6XPkRj92pJpHiCWhxbSv9OQpfc9UXybilNI+YrKNVrNr4mi6klhxHFbewUBEIXjkj1TBx
 Y9Xca3bMGBAqMHo0DQolJmaJ5iXSBBhhybpwCg9CEVwpw8zwfZ/2AjisvEePtUOxO7uX3zTRW89
 oKyFTkDbaHiaVHpcJ5cwK743bSWtTUmWIcTxjEb5hL4M2UPuMV6ScQWP7O2s2w8upAruc84VtVw
 q2U4VatmS
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id
 5b1f17b1804b1-4bb88822642mr974432365e9.31.1796290322895; 
 Thu, 03 Dec 2026 01:32:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff50723sm91248695e9.0.2026.12.03.01.32.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 01:32:02 -0800 (PST)
Message-ID: <e331d5ec-35df-4df4-8126-64164e96cb31@linaro.org>
Date: Thu, 3 Dec 2026 10:32:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH 1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
To: Hsieh Hung-En <hungen3108@gmail.com>, jesszhan0024@gmail.com,
 dianders@chromium.org, akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261203051011.447841-1-hungen3108@gmail.com>
 <20261203051011.447841-2-hungen3108@gmail.com>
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
In-Reply-To: <20261203051011.447841-2-hungen3108@gmail.com>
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

On 12/3/26 06:10, Hsieh Hung-En wrote:
> If mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode() fails
> in nt37705_prepare(), the error is returned directly without asserting
> reset_gpio or disabling the regulators. Because drm_panel_prepare() does
> not mark the panel as prepared on failure, nt37705_unprepare() will not
> be called, leaving reset deasserted and leaking the enable count on all
> three supplies (vddio, dvdd, vci) so they can no longer be powered off.
> 
> Route all failure paths after nt37705_reset() through a shared error
> cleanup path that asserts reset_gpio and disables the supplies.
> 
> Fixes: 9ffe0df0262b ("drm/panel: Add driver for Novatek NT37705 panel")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-165407@kernel.org
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt37705.c | 13 ++++++++-----
>   1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> index 342e58591bab..a37bbd569ee5 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> @@ -209,9 +209,7 @@ static int nt37705_prepare(struct drm_panel *panel)
>   	ret = nt37705_on(ctx);
>   	if (ret < 0) {
>   		dev_err(dev, "Failed to initialize panel: %d\n", ret);
> -		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> -		regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
> -		return ret;
> +		goto err;
>   	}
>   
>   	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
> @@ -219,18 +217,23 @@ static int nt37705_prepare(struct drm_panel *panel)
>   	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
>   	if (ret < 0) {
>   		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
> -		return ret;
> +		goto err;
>   	}
>   
>   	ret = mipi_dsi_compression_mode(ctx->dsi, true);
>   	if (ret < 0) {
>   		dev_err(dev, "failed to enable compression mode: %d\n", ret);
> -		return ret;
> +		goto err;
>   	}
>   
>   	msleep(28); /* TODO: Is this panel-dependent? */
>   
>   	return 0;
> +
> +err:
> +	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
> +	regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
> +	return ret;
>   }
>   
>   static int nt37705_unprepare(struct drm_panel *panel)

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
