Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B415606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ve4PiC1x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E342F10F618;
	Tue,  1 Dec 2026 08:21:50 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 078BE10F618
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:21:44 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so6778304f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 00:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796113302; x=1796718102; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qmX1nuDJpKtOEZe6dT2v1Dg6R+iv30OE8hu+LbGsOBk=;
 b=ve4PiC1xEAEvtN8sYgub1hH5y0/Uqag09kKiE6vs0vO2cTyvP/UvPhHMVPSx1NcTTZ
 zTtZTc/sII9hJ2EwEAKJ/Q/J1EkQbW5ayvXKy+Q0HwpkgE5heFDDuu1B2Gi2GrxRM7cT
 Uo4uk9w8IaSudCFXHk9OYCOn78dmqArG27hDzhg9UKKmxb4DNfnvJTlYGECUUfOqDqX8
 bm5K9FwMRfzcKAjw32/NFY2SSVT3GE7iswCGS5WwgiyX5Em+sXjZ7XxU+Eq2RVnPa9Cl
 nnPZ5aYysXPj6GSQTvSKMroJ+9eDQCCZMD90t8DcjDxqUIb6PBTaxIJ9kHQlxnZpTRTh
 00yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796113302; x=1796718102;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qmX1nuDJpKtOEZe6dT2v1Dg6R+iv30OE8hu+LbGsOBk=;
 b=OCASGB9azXFzcc5RfddeE+r1bQd/vjtLeZrH6dn+lcFnwnaxovU2zosdHJ5841nJqA
 plb/WOVi9saS8h2LE3rBb2r+hdwJLbOdMtm0P0Us7MBayWF4xqERHRdlAgEE+f0EOqgt
 tsraf6btJvv+xksiplcEA4hnK5PnRrp8riIAYbw4yR0i7V855Ho7XWE1JHpGomGhwI6U
 if1z9y0DmBj7jTlNB0RHicFORQNJjVEw9rvXs8iX/bSDXWT0dBG4ey2W63PugJa4Ou9F
 rsuK3ktPcbSWpLoIDUFh/mQ2zURigLB+ZLon210i9AJdOO60tTRTiETPp7FrD7BCFmDQ
 mOIw==
X-Gm-Message-State: APuU4Z9ZELCNJxVtVjkH72FGYKql8kVvG1uJ2FOAKUciCzhhC7lCLyhu
 jbz7fp6v8WsRy9VbbL87BtuBsunVLxxReUGoafEgys6enhoz80bfFMWExWjbsuJ6W0Q=
X-Gm-Gg: AZFdTZcAr2ra4EVAKcyKTJbFUsx4SfVqHMz7EaU449RFtBYxFA71wlSUs42h3nFs4/T
 2QMaP5yQRTqaHS2kfuSDDfbfihTLTzn2m6QwTakWPM5cI/DmYbyyqM7zjSiuO1v9PPXn4zFOuzv
 R0OOHJ33Gp6VB88nPl5tQXCASesSDNm9RxaybjHJ+bCUiR9LdNy5pzcAy2Xb0ZwIhq5oCUv0TF8
 yBEoCIzXtvM8aR5AyYJhbTCF5IPRYvxi7vQ+oGUdSQwQyFM17NGxZg22Z+mGR26vsMBDS3goed2
 LtutEyMrQ1vnpkLKg/3Z80hQHn8neObOKy89SeQ9R9iVWCKUcXA20Yp62QmtiV9o/UQXqVbffd0
 hQ+wAAsIU4+Y/cLY7Nkaq2LcWXvkezKV44Jo/WWHGijVI4FDxUR0P/5QWcr1poibKRl1EmWBv3B
 7jBMS6/f3oo5KMiQD7u2Q2xUqzOAKhvLwDF2lARuvpdL46lAgF/NJzv7JrmXlqy3mQHtLTVAu5Z
 dGkoPTETAW5CZQqqYnO0PHSCVkIQJVEm5W+q7D6tyOdO645X54bFnvHNJcYzHYSHj38ZXA4SZ9M
 rSDk/+IomkxI6w+YiHnqNJVUfNuSwkCsY9HO9ruC4x5Sxsxjj1DCe29DGYMbgFbDm6qYiETh4DT
 xKDh3d4c=
X-Received: by 2002:a05:6000:454f:b0:4a7:518f:bebc with SMTP id
 ffacd0b85a97d-4abb225e981mr48821935f8f.25.1796113301823; 
 Tue, 01 Dec 2026 00:21:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8?
 ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2050f1sm67490582f8f.38.2026.12.01.00.21.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 00:21:41 -0800 (PST)
Message-ID: <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
Date: Tue, 1 Dec 2026 09:21:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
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

On 11/30/26 22:57, Guillaume La Roque wrote:
> The canvas and AFBC decoder use the GEM object address directly. Include
> the framebuffer plane offset so scanout starts at the requested buffer
                                                                   offset ?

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

