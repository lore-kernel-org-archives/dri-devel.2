Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280F3606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W3efACZ+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AF1611263C;
	Thu,  3 Dec 2026 10:20:47 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC14111265B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:20:40 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso78221475e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293239; x=1796898039; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S7kuhXbLfS211m9kD4sJ08RJoIcPr5QygyQKUFWBxe0=;
 b=W3efACZ+sOs5TC/dmd1WCsIWc1Gjqx9VVxprhowlCYgdPsgQbCZ/nHCieObHJuTPs2
 JEEDo2UPowYYrPVtBHLo/se/Ov9GVnBVQJ2srQ8b0AH6g+LA9f2arGB/xsHiGbNp0hzn
 MKZDLv3CYL39K2t1u4BlDkDqASwPT9vNRd/DglNgbeV0w3is2cO8bSZeuU3SgjF6e96D
 eYaEiDa45CV5BHa3GPGp9EGRpW2ioadFcqrq0bIHGLnpDifyRCAModd3fpvg9loeDSWo
 S7vop6UACresSppOHPCdv4tPBlDVMgiRaeb/OuQlm0fyqBmVKt2ZbrK0runzE+gVzUSK
 7+Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293239; x=1796898039;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=S7kuhXbLfS211m9kD4sJ08RJoIcPr5QygyQKUFWBxe0=;
 b=OmMita3tyoWCQqvCJXe87IzrmiJvoxvZMGztRwXOR3QBwqg5UJ4GIjhtmKr1fr7lLf
 Vcqy+auEdiaLTnbRR7KrLQ2jJtw2BfK7YJ2CY56zyYUm0SiRJb0E78kvEJfgpxR4x4hR
 LzYYjYt8xHh4LQkfg5JNBZHtNeEZyIOqkb0JQzo+eOvGmgL8KQDKtlWtG7d+UbkmgEGu
 TZ5y1oORWhYW6893BghM1s0NJby6z9hi80KWEth9xwcgKzmItH95i98CiHiNWjf1D8Ng
 XSRBET/SFWO/bdXUTUz805NXxO4kylzm4D69DdOOsWrDiqhLUIUE/6TymobAftWEHbgq
 OZXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF+BUvsGq9ftkmqw/ooE7t/M9y3LZKuS/BHkIMCV7uRUXMBJTXt2kjmUhAtufiuncutIwfe+BNhQFg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+9lW/TGE9zIpBw/+64fnEC1egaWVDCadBzrT4z7e60enaWxaTY
 Ttd0Dkm3KL0YWBkChWeF2uahzk1QqyvaZ8ZiE2GVZhonbN/hGwdfnXyKVOMIR+tLl5I=
X-Gm-Gg: AZFdTZd4JCEz7Kw+0yxvGz4Lca2nrgzFM/31Y8tG/VYouuuU6o3OXvPe8G/rWE6rJJZ
 z7cse6Bs+8x07i0gXXo2odTyapAA9H0PaMrXZy3lqt2IePBw20J+oSeK6+Z0u1ndNfGTj7lODt6
 aQU0tp7Zh/oZuwpFybW8iaKsviRPdb8owD+HnG4AQ0pkpWixPTbUW8EjHQOL4kOHl+bOV+JPjo8
 ZkCSjP7p+V8pzkFUebakKE+sMmg7BY9vE+i2qLRaUMUjkqXbwJDEBlEfUZlvN3jn+UtTkiaNMfO
 Zs9R3LYw2Mqz/jnRh3P+5ZB6LjAhQTfSye6hpW1zS6ttmAfmg+hPATtVtzUU59niX/dzINUjC+4
 YYKrMVJd2qjDzBBgwoDy2hm54LTT7cY1F7kRAGApPCKxEx/lvvw7DDDK7QN2kzHW1jPOCflifqJ
 VOUI59eQ305Avj7jHVQjZ9n45TV1h8DkFeS2/Rcb1BF7DJOQaGUyfnW8lvZOkm5FdRFlxaI8a/4
 ExCKv/l/kU0yTHRnALOlDwv4dyQ1QMv4JX4nCiBOE3oElEjl6wnJ1X2niz5Z6CSHRfYEkf6QIDf
 iwAvmtRwrt5uYrpE53E6wdLJZt4IV6qqYjwdYqivu7nJCBqbTZQC6gwO8pRfROvEcMjMkyh1KqD
 Fx5s9nZ4=
X-Received: by 2002:a05:600c:3b16:b0:4bb:e287:f4f3 with SMTP id
 5b1f17b1804b1-4bbe287f78cmr24979195e9.15.1796293239038; 
 Thu, 03 Dec 2026 02:20:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm77187021f8f.25.2026.12.03.02.20.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:20:38 -0800 (PST)
Message-ID: <9dd703d1-af65-444f-adc1-e07fc281a5d7@linaro.org>
Date: Thu, 3 Dec 2026 11:20:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 4/4] drm/panel: novatek-nt36536: reject enable when
 prepare failed
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
 Jessica Zhang <jesszhan0024@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090911.3987891-5-xiaqinghuan@mail.ustc.edu.cn>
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
In-Reply-To: <20261202090911.3987891-5-xiaqinghuan@mail.ustc.edu.cn>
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
> drm_panel_prepare() cannot report a failure to its caller, so the enable
> part of the bridge chain still runs with panel->prepared unset. Provide
> an enable() callback that returns -EIO in that case, so the panel is not
> marked as enabled and the backlight stays off.
> 
> Checking this in drm_panel_enable() instead was considered: the state
> lives in the core, but drm_panel_enable() is void and there is no way to
> tell "prepare was never called" from "prepare failed". Panels that never
> implement prepare(), or whose bridge ops skip drm_panel_prepare(), would
> then be skipped as well, so the guard stays local to the driver that can
> actually fail.
> 
> Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36536.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> index e372e346d8b77..d38ddf271b0cd 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
> @@ -123,6 +123,12 @@ static int novatek_prepare(struct drm_panel *panel)
>   	return ret;
>   }
>   
> +static int novatek_enable(struct drm_panel *panel)
> +{
> +	/* The bridge enable chain can continue after a failed prepare callback. */
> +	return panel->prepared ? 0 : -EIO;
> +}
> +
>   static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)
>   {
>   	mipi_dsi_dcs_set_display_off_multi(dsi_ctx);
> @@ -186,6 +192,7 @@ static int novatek_get_modes(struct drm_panel *panel,
>   
>   static const struct drm_panel_funcs novatek_panel_funcs = {
>   	.prepare = novatek_prepare,
> +	.enable = novatek_enable,
>   	.unprepare = novatek_unprepare,
>   	.get_modes = novatek_get_modes,
>   };

This is a hack, fix it in the core instead

Neil
