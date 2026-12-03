Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45228606A682
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mE1x2by/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95FDF112AFC;
	Thu,  3 Dec 2026 19:22:14 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 152A8112B33
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:22:06 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so1283105e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796325724; x=1796930524; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
 b=mE1x2by/+jfuAkvNBSzmpl9iJmYK6MdsJ6+EzPOAziJWYWihnWklXb2I+BOVsul227
 XjOZ+UnDU/HjhyuZeUJDbwZHi3GRIILAR7LPUyl68YSsGocpvOOq/kFyErNaXzj4LrLn
 WbM95oJ8+g9uhMz/Du0cg1ICGgTCCD3A83R0c3mAbvEho/WCvkmVPnZmq+1EWTGdA4nt
 rwGiLcTdO/ajyXNrZ2v1vMmIRz6cvU1ygYOgmnNrif1D3aAE+dvoq0GJBD4FpQsoVy3B
 skg4UXsAgKTHCtYF8oDmaYhqIVjvGeG0yXBT1zGqAgy7/TXWfZvoME4vaGZSkADKsIHn
 GtQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796325724; x=1796930524;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VdxcZG4OM8ECPb/h/0+QO11S7Z0pWnqAD3HuWbsha2k=;
 b=UVV8F0UyMcBP2zOM3WLlONEHpeCQYElVrtymNtMRQXo4KW/+BWZpTIHch6DtLcRb5w
 eP8OWPG6NprROr1e/+wUGNYlFnsOSOgSLjAtPDmrmHI7gaqpB3ksd8Z35jhX7ihSBN1Y
 TeViPvFORgdmFluuArSegp3Izu0GM+8gblpwaPYqY1h9bNQ2bGw7Wa5/3yN/3lCuOXEi
 rVt/jMCKM4Lnx/IK6J5vJ0C1Eo3Qi/CepZ8Ytkl/LcZZGf5bgZ6zRkinAbl4QRbFlVe3
 ltsHTnsFTJ1CU3gKvM7nOKZ9jG0c9Dp8GPQCY+o1BCKsUalAzINIHAfRvuIiVYls+q0k
 XFrQ==
X-Gm-Message-State: APuU4Z8o52kuFG8rkFjYvcIH9bwdyi8txm1iPEFFKhq/Tqj5t3R/SvZO
 Q5u+EvrKQKbe9YklPLt5MyyEO5/p2m46vsAHi3o7ncMXl8BwlyDv6XzaMbbPnZz2Wig=
X-Gm-Gg: AZFdTZepGvDRQ5bsO9pdrnQzEx2qKZmAYYCxKxHAYRJWmSh9d56SfyWPb32xCm48Wc7
 pgF+wAxqXe0iwhgUt0sIQ+XtrZDcr8jgyGR0JB6T0C8K6V1FXBTobXzSyIOLcmHeX/2lAH9NBh5
 XgXjTpVQs2zPXUkD7KLQ4CRcVf8S7plq579KqbP9TFZ1SOfo0FU6axdzqSFJ/emEWOgf0PuLpMB
 eec0QHDOTeKW2A4+Em6bnXxOJ3FsgzB2t5U8TcriQPvpEpJ0glGGFO/8bf7faxDerqQiWS8RtnK
 8kRYkl7oZ3rs8C1D1liBOK7Teh4yi2BMOpcD/OSA6E9eynX1xiEonTlb2UOxkYcQo+hS8xryofq
 WDriQLlHDKmMa361mLnXqdH7curr1oAj7vVEcLa2jH99uD+WrvvRg+IRyxj73MhRle8DMF5Azw+
 VCx3n/+PqBtu6DKczvl1Ba4zastDeoKoqTTg5N2gICtCNr9MRVLDeWEccxJ+Lpy08kUWwxST03b
 v/oCfRG3+JY9+dHnbrKSJPzQN7iixJKpWl79SxfCQwaGl+N+ZnzR0bt/lN74xf0YLT3dm+GQssG
 859UfByw6gfj1Q6DUNS2MLzk22/L41rifg7jxG4hcWLVc5jQ79SKErfeuMv4he3b40DLGYPZcvm
 zzVL11UGQK5Tms23+BnP05ia3LF+ytXE=
X-Received: by 2002:a05:600c:83ca:b0:4a1:9661:14b5 with SMTP id
 5b1f17b1804b1-4bb888176eamr933399475e9.29.1796325724197; 
 Thu, 03 Dec 2026 11:22:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9066f6e6sm632898625e9.3.2026.12.03.11.22.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:22:03 -0800 (PST)
Message-ID: <6c4e3c7b-ee1e-4769-a4d7-6ea534728f9a@linaro.org>
Date: Thu, 3 Dec 2026 20:22:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] drm/panel: boe-bf060y8m-aj0: Correct display pixel clock
To: Dang Huynh <dang.huynh@mainlining.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sam Ravnborg <sam@ravnborg.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org>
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
In-Reply-To: <20261109-pro1x-display-pixelclock-v1-1-c81453fab5e4@mainlining.org>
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

On 11/8/26 22:32, Dang Huynh wrote:
> The driver has been using the wrong pixel clock ever since it's
> submission.
> 
> The panel is 60Hz, but the mainline driver ran at 165268 Hz
> which is 61Hz and the following formula can confirm this:
> (1080 + 36 + 24 + 96) * (2160 + 16 + 1 + 15) * 61 / 1000
> 
> This causes the panel to show heavy signs of ghost touches, making
> the display unusable for anything practical.
> 
> After the pixel clock is corrected, the display no longer show any
> sign of ghost touches.
> 
> Fixes: a19125a28112 ("drm/panel: Add BOE BF060Y8M-AJ0 5.99" AMOLED panel driver")
> Signed-off-by: Dang Huynh <dang.huynh@mainlining.org>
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
