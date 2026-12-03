Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59179606A69C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lKt8Lgyr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6588112B07;
	Thu,  3 Dec 2026 19:22:26 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F0C010EAE0
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:22:21 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so1331625e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796325739; x=1796930539; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0Xm/zgML7SNZTqjxAHnxmKa2jvmgWOyQBkGeWEenanQ=;
 b=lKt8Lgyr5/lUm/Su5v11jlw74BFe35vYRwurMON8g1VMzEMA9JFmnzLSGX0iRr+C7c
 P4ORHGku5I5QVlGck/xv/HseGcDaAJyranSA5u+keiFhY7MBz9N97X7gjr9jSdeN8p38
 0JInaYlDeQo5ZSOj7ug5zOItOpiZnpWlGOgkj8eV3Kh4ZZZg1rgMVCmg/HarNpALKvL2
 yLZyHOb5cXHo563j1yqx/tnC1tuLZcZbwXz1Rp5rCxGDAY2zwY5lMebj4LZHvcQWY/oH
 uH6eYcCT8IAV5ycEi8qFxr7XdX5kC7RF7BeiDXy0h1eqLV3UT9BXKP6unqurYbHv7Wl2
 wB7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325739; x=1796930539;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0Xm/zgML7SNZTqjxAHnxmKa2jvmgWOyQBkGeWEenanQ=;
 b=jduyz9K0PoBDOMJM39VTHItM53PRXs9v+rfo6Ok7cGmJBTivBMChiSmdnN7tqyqf5n
 nbg4WENWR2EVZE+I8PwQgLHKDjcksXqAhAOElWcb9I5jMD+4Lfm4wr8k0l1GS/XWJ0Jj
 wrzLvGVbmhpdDLWYt+dvmZGLoj9imSIqY8YUigrS24ubYqEvBgLp+jdXdUuD8aUwHm1w
 tLtmMpsjVfxhVWWTrtcmgbpq7jgEP5jiYAw+PeIr0TRJQx2PpN3CwvB8qeQvNZ2zJKvi
 L78eU8ff2AYHFsg1m6MSQ77rzjYXPpSA1P4AqSSMSF21R15dXH0O5VhWde3Eo7pAaBjQ
 AUDA==
X-Gm-Message-State: APuU4Z8euDQxSGPGG7ICWPJTgZa/qjnlLjmzAuog6JXoNxmztT69Ld2B
 YI0Lvckn8+ea9usSHDIkDkTHHto5AvAu+YfcMB9TzeQ7aX09ZuFV29VPkM0LT1udcew=
X-Gm-Gg: AZFdTZc28lwsHUud90nd/+xMoXnCuZsmQGTie1AMVHi6NxIxTj09q3g2grA6zdFOX/B
 G5pzL/9EIkT1Am4YrGDtjz6M44b2VmzSpWBA0xNNif2ikeiC4Xlk61s8Ku9iQTerRgbD9Kk/GSZ
 gOHRY/j1ECxsodlRy/9jvGP0Xly3HYOnMmzGDo5omFSOen/BU/hyeduCfvalI0nK6mST7GGoOpA
 4aw8r9DUy5ous699Y9aEmEBjNuAQT5fqorNSom7SS9C6lVb7sVTcW57io/4wTlZSTEoLSvMQ+XA
 Eq/PqTaTqjFE53kl6JsyDf3DlvnAZboeu00j1/OMP6XqxyL6v7ZCNgx8qOSb8knBSiUmyeobcpn
 XVLuCysEsCgZcSRGqP7oOhwUdNSFsFzuHqICvyzfa0Kua4IU3JH+FZiHFxHcbwPc8MU6qQFMlb5
 q/QMbed0Cf+b0S3NG2E1GMYV33vjkhgDEpfXCkpN5kQ1++jE/nd/giw6o7quy5+5dGuq82xxakQ
 sQa67YpYdlpDdmtbP1zKlAIByvhNnoCcQMlJZvDzP9F/jqq2zpw6EkYwU7ICmwf3nYpBLPBWmqY
 4OVFC4bfC4cmqHvT1hSJHpi2341OHkIUUX382bR2zj1SP4PdVT7pH6+Q/xHdUB5MJo3/n6ttiRV
 hz3gGKfYooeHwDndlpM6HAAJCZ/rcDA==
X-Received: by 2002:a05:600c:530f:b0:4a2:677:ad8e with SMTP id
 5b1f17b1804b1-4bb8892a21amr803224065e9.34.1796325739525; 
 Thu, 03 Dec 2026 11:22:19 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff53b41sm113370555e9.0.2026.12.03.11.22.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:22:18 -0800 (PST)
Message-ID: <53498b87-cdbf-4e60-bcc7-20f7e0b2f66c@linaro.org>
Date: Thu, 3 Dec 2026 20:22:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2] drm/panel: boe-bf060y8m-aj0: Correct display pixel
 clock
To: Dang Huynh <dang.huynh@mainlining.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sam Ravnborg <sam@ravnborg.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261109-pro1x-display-pixelclock-v2-1-670b1eeed6a9@mainlining.org>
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
In-Reply-To: <20261109-pro1x-display-pixelclock-v2-1-670b1eeed6a9@mainlining.org>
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

On 11/8/26 22:51, Dang Huynh wrote:
> The driver has been using the wrong pixel clock ever since it's
> submission.
> 
> The panel is 60Hz, but the mainline driver ran at 165268 Hz
> which is 61Hz and the following formula can confirm this:
> (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 61 / 1000
> 
> This causes the touchscreen on the F(x)tec Pro1x to show heavy
> signs of ghost touches, making the touchscreen unusable for
> anything practical.
> 
> After the pixel clock is corrected, the touchscreen no longer show
> any sign of ghost touches.
> 
> Fixes: a19125a28112 ("drm/panel: Add BOE BF060Y8M-AJ0 5.99" AMOLED panel driver")
> Signed-off-by: Dang Huynh <dang.huynh@mainlining.org>
> ---
> Changes in v2:
> - The mentioned "panel" and "ghost touch" is the display unit on the F(x)tec Pro1x. Whoops!
> - Link to v1: https://patch.msgid.link/20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org
> ---
>   drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c b/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> index 84c21c62a43e..b1f428e0808d 100644
> --- a/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> +++ b/drivers/gpu/drm/panel/panel-boe-bf060y8m-aj0.c
> @@ -168,7 +168,7 @@ static int boe_bf060y8m_aj0_unprepare(struct drm_panel *panel)
>   }
>   
>   static const struct drm_display_mode boe_bf060y8m_aj0_mode = {
> -	.clock = 165268,
> +	.clock = (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 60 / 1000,
>   	.hdisplay = 1080,
>   	.hsync_start = 1080 + 36,
>   	.hsync_end = 1080 + 36 + 24,
> 
> ---
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> change-id: 20261109-pro1x-display-pixelclock-8b00f09972fd
> 
> Best regards,
> --
> Dang Huynh <dang.huynh@mainlining.org>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
