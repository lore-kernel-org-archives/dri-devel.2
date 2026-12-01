Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B66E606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nHT06JlX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC7E110E2DB;
	Tue,  1 Dec 2026 08:28:45 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B339F10E2DB
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:28:39 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so53473235e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 00:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796113718; x=1796718518; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A6l9+/3otAYukGRUDWR5QKHXK54S2Hf6P++jsETTVKQ=;
 b=nHT06JlXbJtv6IcaMqAzXC9FFoSohIRQ32/GDaME0Rp6+YtTo09ekfMF5mTLwn9o+o
 HgYWzFlVYy6IplubEiisJlhZUbrYZ8lskR4S1hJZJmvMK0Rwg/1BPjSsSZxcyRwPsN4U
 Yzl+48sZq6pYu/q42WuJ3SahPRuzCyjk0VEuCdMuPQsziKIC+coEL0darPHoe3pTl1/P
 bBczAz+iRzIiLA0PQLDt+wy8xO8uO/z64MuH33msCgcuQuNCmqlCO9K1CJNQGsKjlqXg
 Zp+nuHyXvTYITxxAZIBfy8LFqKyOMklNapUrYhBA0/IcjYGQGFA1u1WziIiSYMPlc0fg
 osCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796113718; x=1796718518;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=A6l9+/3otAYukGRUDWR5QKHXK54S2Hf6P++jsETTVKQ=;
 b=xT5l23pIz4lnjLAQP8QdKIRPnMt+nLQ5Ud8EjYGTNN6UwR5cNE5JslgMKCVFUJmUmx
 HJ/K+WeFn5EgRne/xtSEz9D+bdFnJbSRYqQag6CO3PMXCV6Rut1/34R8F47rEiQGLb/T
 haLQe5YXtXs6cLdRQaBJDsiBmzqok8WVJj5hNr8qq8vSjAGkNQTIhELqWC/eYKu01vGe
 +qliZeVjmENdd6HnXiauxp46iPGU2hrw0/2mqcAMTVNkIFx7L4wDxZOqnOwAcxT95EOH
 BYIl7p4fFLbSBsA60Z0scDqmvT9vqYk7ARN959yDnbCxTQ+nCpFXy3ZHhTVgirV6iGT8
 4ENg==
X-Gm-Message-State: APuU4Z8C1hsIP6LtV3MYzg4YaI90Qv0qYgtJQlD7ki51NOcjZmY6gPxQ
 mPkFRNisEbZTr1XuzP92F8NHm4S8rS/GsyUozE7xWQQrbykXp23FoPSY1Xu63rrzDu8=
X-Gm-Gg: AZFdTZfNyVmCOMuPbf/vuJr+E+oZOYjl9+DKUk2fJ/EZBfAl8togdOs0Tgev6Ye4D6r
 ZH2lhgVTkfHkVnBXN3igey4x+yV4pHhhtghJrxyWUbVjVm2NNcxABpV/bMGtrmbEf5PG3qUYui5
 FA7R8n/g3ow3gMu6FW9S1PleRqvb76Mz+5fuH7OiTL70RJ04wyS1uISBRciOaLGlLwW/CgeOtRL
 blt9mj14HCzhvg4nK3C1GX0SXlkAfpZjUWC99Fb3pKkoM+/Wq+44C0LL9YhxwBde1eRtu6L78Ay
 CyPeBioaK6URcmnS1z0lU/XnLAdDgTy6pA2B63HS9TrCMBijdfds0g4VSNb86sv3RnjaJu8q5JL
 QfNHV/d8SI6ydUOpTaSC7yrtpr+3A25s1WWy1KnztaMyFp0hhoGx6ZrbJ/oMI6FlTXpF03WWimN
 FndI2tKy+7BZCmIRPC7dgZNL2pEx3e9Ex3kRSvYc0T5765pUj5BajWy9lQq1g40k00Rnf/NV+On
 XkIx6VW4MmmXMEYnOpruen7J9JyR3k350nWmiCZSCCd22E0KWZQ2U4FMFXuwHkduXyP6v4enctN
 2WjjrTOL3ctXzrukieTz4vPJHMDoNoyTy9gaQSh+pxEHfSJjBLykaNt+vzWKpM3J34daFFmpok4
 TX9qfim7M
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id
 5b1f17b1804b1-4bb8893a89bmr728686575e9.28.1796113717984; 
 Tue, 01 Dec 2026 00:28:37 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8?
 ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9065744esm572016165e9.1.2026.12.01.00.28.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 00:28:37 -0800 (PST)
Message-ID: <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Date: Tue, 1 Dec 2026 09:28:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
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
> The OSD wrap matrices have the same register layout at different bases.
> Select the base by OSD index so both RGB planes can share the CSC setup.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
>   1 file changed, 16 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
> index 2716d970fe8c..eb6a6f44cb2d 100644
> --- a/drivers/gpu/drm/meson/meson_viu.c
> +++ b/drivers/gpu/drm/meson/meson_viu.c
> @@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
>   	EOTF_COEFF_RIGHTSHIFT /* right shift */
>   };
>   
> -static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
> -					   int *m, bool csc_on)
> +static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
> +					  unsigned int index, int *m)
>   {
> -	/* VPP WRAP OSD1 matrix */
> +	u32 offset = index * (VPP_WRAP_OSD2_MATRIX_COEF00_01 -
> +			      VPP_WRAP_OSD1_MATRIX_COEF00_01);

You can simplify as:

offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 - VPP_WRAP_OSD2_MATRIX_COEF00_01 : 0;

Or define:
#define VPP_WRAP_OSD2_MATRIX_OFFSET (VPP_WRAP_OSD2_MATRIX_COEF00_01 - VPP_WRAP_OSD2_MATRIX_COEF00_01)

and:
offset = index ? VPP_WRAP_OSD2_MATRIX_OFFSET : 0;

>   	writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + offset));
>   	writel(m[2] & 0xfff,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + offset));
>   	writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
>   	writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
>   	writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
>   	writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
>   	writel((m[11] & 0x1fff),
> -		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22));
> +		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
>   
>   	writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
>   	writel(m[20] & 0xfff,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
>   
> -	writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
> +	writel_bits_relaxed(BIT(0), BIT(0),
> +			    priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + offset));
>   }
>   
>   static void meson_viu_set_osd_matrix(struct meson_drm *priv,
> @@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
>   	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
>   		meson_viu_load_matrix(priv);
>   	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> -		meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
> -					       true);
> +		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
>   		/* fix green/pink color distortion from vendor u-boot */
>   		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
>   				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,
> 

Otherwise:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
