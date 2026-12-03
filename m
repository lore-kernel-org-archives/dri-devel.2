Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD865606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H4A4xELN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DC3810EB5A;
	Thu,  3 Dec 2026 19:31:58 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBB7010EB5A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:31:51 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso940435e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326310; x=1796931110; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sH383W4Shbud6xvOmoiKQJyYBZhylJGzwQWAHnGkbQY=;
 b=H4A4xELNAGjeDW2gUE0AMBznVvcrOtP5izcvnOToJd0LezqrwRmsuYeQGbqsaxRpCe
 ruafFDI39Jrm2uIvwrMTiFtjNndNogJVp1DvMcZ5/Dn4aABYzVkq2FSwxyiLTy9o4Rka
 FhM7YJjm6CcBRbEwZ83ofvC0T2FttCzx3JOVGmBHuaNqT/m4KaHtjD8NV52USgsJ9s1L
 g3Kw9AFtwtX9jrq1H0z81HmojN3wmI7aK96Z9Sit4ImfSwW/d72n+3VOZrE4IP+GqPU5
 rEw0onh2kWHuhTP0qYNEUAnWZ8+Ser/TrYSsuhEa9i1NInoydOyFn6l1W53qnnn0Z7Mg
 VnTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326310; x=1796931110;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sH383W4Shbud6xvOmoiKQJyYBZhylJGzwQWAHnGkbQY=;
 b=eeSP8SjeZGxFSBtwCW5fsncHsqz+wSU2EdMWzxa/MuIhTBBzikFXgBlIyCBlYbjUVz
 njxh5UHoIBuAvywQ8My+HFbl0GRVKmahRjqRaK8GgRHP+B+2Pdh8VmvxfvEMDhh4ZshL
 g0GueDqXnMRHOOwv5MTDQpkMdcFjNc9wMKaeZJmeRB6gcsGMxtMyibttKPu5KuZOVN93
 IZw592r1JcSP2Q6M1P/Tgfc58sd/ZomJeVt3AGuXz6Jzs317cVPjZ2VOPeweqkgk5QLZ
 z/K3H8Pw1m98Qo4CL8Z19UwC5JSUN/VLP1WHDdh926HBcP2HbBm0LcJmFkezIJamVID3
 j7Xw==
X-Gm-Message-State: APuU4Z+2D+aDjVgPCAhZCPEMQn+VAof+bcv8Q3zOLqNQXR8f/DN/9yb6
 jst7HTLVD9NPa/Sl6i9MH4FFV1Yd5DinT8PfT+D3E1BwN9sd2AyDzuYjvZTwQbQkJjE=
X-Gm-Gg: AZFdTZct3tzaoNZAqRbLIrWeXNTByRBEgdJl3FIB6jLnNAjuJ7mLvSjtVHO70EiBikz
 gYjeAvrSC9zT/oY93v4bQkEfphfAJTzUm155S4BvARE8Hvrhoi7jpCDewBQXfm8CQnFjcCKOqtI
 EjKijepXI8JvGIuO/HHNlRUEAuMRvF7Cx+PY9TwxnCBHBfxDuynBCQoKuJR+xLJH55ZA4KdWe+V
 Pr5fzzac97hqpdFCD+1Fqhz9GzU1WOSMCvBLAEeD6kgmY1lhjrgvYsyJkEtkT9L92x+hAnli0AU
 lack1TcdXgZlmDvkwugul4OFL+zBKsdPmaRVydviKpIE2bA7HOrCjIc10euFF2OBAe4bWWEsoLJ
 O8z9UJKTEkoRJ6fHAuiWcMS+VdK3i/Gp+5mdYZdowSVW+lRid+80lmmMTwYW06tXT0+NqCWIu5S
 5OPbMdbK6lezAA6xkrg/2sTuGLiZrH41IODjLe0xY9jsKreFx9Dd7t7o63hA8UUWSZirJMbWtXe
 Jl66tkHPiHcei+2/IqyJfTpMMOiEPKMmk4GFYkzcZe/wnIpTOIcKtO1atyqV+ThFmXKO44sC807
 +8yjLUsay+LhYKz0fdnjiSgRquDNBKunJRcxD4UcSxrlj5SAX1AUEwC/OB+Yq2dNZUQ0xschWNT
 +b96LNA0=
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id
 5b1f17b1804b1-4bb88812200mr956012055e9.17.1796326310205; 
 Thu, 03 Dec 2026 11:31:50 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00704ebsm102022195e9.13.2026.12.03.11.31.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:31:49 -0800 (PST)
Message-ID: <adbb15db-23fa-41e6-bbe6-3080b435363a@linaro.org>
Date: Thu, 3 Dec 2026 20:31:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:21, Guillaume La Roque wrote:
> The canvas and AFBC decoder use the GEM object address directly. Include
> the framebuffer plane offset so scanout starts at the requested offset
> within the object.
> 
> Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_plane.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 76eb8b80ad8a..639234d2f9d4 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	/* Update Canvas with buffer address */
>   	gem = drm_fb_dma_get_gem_obj(fb, 0);
>   
> -	priv->viu.osd1_addr = gem->dma_addr;
> +	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
>   	priv->viu.osd1_stride = fb->pitches[0];
>   	priv->viu.osd1_height = fb->height;
>   	priv->viu.osd1_width = fb->width;
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
