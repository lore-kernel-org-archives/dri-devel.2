Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5E1606A339
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eZ4KLZ43
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44F401126DA;
	Thu,  3 Dec 2026 10:33:25 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E0F01126DA
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:33:19 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so3019941f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293997; x=1796898797; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
 b=eZ4KLZ431bvswyKwUPHAqFa08L2oMH+gdwkv6vHB6oFo9GO/zBJdvY88OwX5/dXzsV
 BZ9/5cN0csz75v5i1W442NtRCrqATtQAMuN6M3ZsfXzwrZBFf848YuXFIaJBzcNkACyI
 DQ7Hf9o68d0XchZDb6bfEO6WgfW+ZQlocZ5bvirWb4/L42xnrK21B1nmGYgftMKNemK+
 RGLbBQaFR3G2Q840xGEdWH3Y+ATG0SS1jGc1xEwccg6CdkLDu3d9l4EAXjmZyhPn8xyR
 mi1iJo9pPO+YJpQD9DBSbw+G5b4nYbEAD6l8HCAYaiZTFLSL7CoSX10YPg1DbSuAxxXD
 0/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293997; x=1796898797;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QR3/BPkLJANVqOBcsrqRlLyJ2F6sI2auBXHAC2B6ScY=;
 b=yBncat6yHZPhdCx3L3aXnxAr65lXLDCGpGynus0EwMe73yimPnu0Y/1MDeTCbqTwZr
 gllSurx3BqFfE2GDjuW69jLU7tt94IOqbKkv0nP/Nl2BBr4faeSIp4CAYP9P7J0ljHqQ
 BhCKA581VrMK18PCp0R3IuydpHcHcEtcFohyl9c0yWeIEOb/iLaDjsOBxrx9CZXdaDhl
 qWmyRa2z417Hc9R8I+Bpjwi2I0/32LP74T+3ZD0xuMpLS9tHrOzFprUDn0yi82DWdNfh
 tLvE7xYnMWv+QXvJ1Tn2iv1eymtYDmbfEmOuoS/PH9XZ3KV4m67x1sXBhrbSXlIkUaG+
 NiRg==
X-Forwarded-Encrypted: i=1;
 AL+hErFvD2emd/ZkSo7drVWQIItVxyb073yLAv2ZrIGuV5bEwgKfvhek80MeQvnU8and21mXVABU7Lr30XI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+eZj+Sh24RLwLgkF5FzkhD3F2guEMCPO0m1PrNuc6oMtv+Rzhu
 VZLpzLcSL9TNywMEghDOKbc1MRapZz1vzTONvZjmTtHMAxhUaztSA9rR83QPKnNwkdQ=
X-Gm-Gg: AZFdTZeMoWhZJBlxLjkjFkfcjQJhmDNR8XzWmXUfSpdFKr61NLmqrav4PMjYuoTO2Mv
 Apa+zsy1C5QGpLO5GsYNQrSvhskrTsoEX5+eEEP5PW5h21G6uc3aI3JE7wcTQw7dVdjQ44fC4Mq
 st7IEi+8yF/rBhxHKr/09DKjkoTfkB7XrYou/S5htn01eC5OqigDFki6jPZUXzYHcaW4qbfKEY5
 Ndtr1AJeOPH8OvL+swOpIjc2LC8jNYgQnDICPHbgofPxVu1bu4zwI3t0mxWCSeQC8aTKDDjaNEP
 vlfb8EHZDmlJLNUI+4KH3uu82yThnO0tNEcXAKJfvdatV4kpXDYfZ+6jUx9u+Z39hBFZTpFX0Ao
 uZCeSwOCi9faxt/UDjFFQHBoEHwO/CIaDYXlHo99/NlAjJtQs04rqsz6xaA4J4ZBvV6TINMvhZX
 RNw8SzqRP+pyKpdzY5jCv0D1dNe+T7L9/8+larRF1TB4KO9xpcR/PFrRTpEjgbwm9UBvwu2Y/IX
 METFkM/ISBanZl0uvG+MorVli9XqmZZSXlDTBGH6ATsDpqnkPTSnxSYE3xNECMDd7gXCwGrQKFF
 YiSXdSxSG/yZl8VbN1K5E7Suk9LpjCd0G9hNVegnEbCxZdlRilokZ0Mv7gpSUWB+dqcufWgihDH
 auGoyUy4=
X-Received: by 2002:a05:6000:2c13:b0:4a5:b0ea:3f5c with SMTP id
 ffacd0b85a97d-4abaac57beamr83755742f8f.2.1796293997344; 
 Thu, 03 Dec 2026 02:33:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm59604478f8f.54.2026.12.03.02.33.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:33:17 -0800 (PST)
Message-ID: <10bf2e61-2486-4fcf-935c-d0143d0ac858@linaro.org>
Date: Thu, 3 Dec 2026 11:33:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 04/10] drm/panel: novatek-nt36672e: Make the AVDD and
 AVEE supplies optional
To: Vladimir Zapolskiy <vz@kernel.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, Ritesh Kumar <quic_riteshk@quicinc.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>,
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-5-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-5-vz@kernel.org>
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

On 11/26/26 14:45, Vladimir Zapolskiy wrote:
> The positive and negative bias supplies of NT36672E panel may generate
> the bias on the module itself, and be not exposed by the panel modules.
> 
> Split the supplies into the required VDDI supply and the pair of AVDD
> and AVEE bias supplies, which are either both described or both absent,
> and get the bias supplies only if they are described.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   .../gpu/drm/panel/panel-novatek-nt36672e.c    | 69 +++++++++++++------
>   1 file changed, 49 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index 364e0855280f..de070637c208 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -13,16 +13,13 @@
>   
>   #include <video/mipi_display.h>
>   
> -static const char * const regulator_names[] = {
> -	"vddi",
> -	"avdd",
> -	"avee",
> +static const struct regulator_bulk_data nt36672e_supplies[] = {
> +	{ .supply = "vddi", .init_load_uA = 62000 },
>   };
>   
> -static const unsigned long regulator_enable_loads[] = {
> -	62000,
> -	100000,
> -	100000,
> +static const struct regulator_bulk_data nt36672e_bias_supplies[] = {
> +	{ .supply = "avdd", .init_load_uA = 100000 },
> +	{ .supply = "avee", .init_load_uA = 100000 },
>   };
>   
>   struct panel_desc {
> @@ -40,7 +37,8 @@ struct nt36672e_panel {
>   	struct drm_panel panel;
>   	struct mipi_dsi_device *dsi;
>   	struct gpio_desc *reset_gpio;
> -	struct regulator_bulk_data supplies[3];
> +	struct regulator_bulk_data *supplies;
> +	struct regulator_bulk_data *bias_supplies;
>   	const struct panel_desc *desc;
>   };
>   
> @@ -362,12 +360,23 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   	struct mipi_dsi_device *dsi = ctx->dsi;
>   	int ret;
>   
> -	ret = regulator_bulk_enable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> +	ret = regulator_bulk_enable(ARRAY_SIZE(nt36672e_supplies), ctx->supplies);
>   	if (ret < 0) {
>   		dev_err(&dsi->dev, "regulator bulk enable failed: %d\n", ret);
>   		return ret;
>   	}
>   
> +	if (ctx->bias_supplies) {
> +		ret = regulator_bulk_enable(ARRAY_SIZE(nt36672e_bias_supplies),
> +					    ctx->bias_supplies);
> +		if (ret < 0) {
> +			dev_err(&dsi->dev, "bias regulator enable failed: %d\n", ret);
> +			regulator_bulk_disable(ARRAY_SIZE(nt36672e_supplies),
> +					       ctx->supplies);
> +			return ret;
> +		}
> +	}
> +
>   	/*
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
> @@ -389,7 +398,14 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   
> -	ret = regulator_bulk_disable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
> +	if (ctx->bias_supplies) {
> +		ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_bias_supplies),
> +					     ctx->bias_supplies);
> +		if (ret)
> +			dev_err(&dsi->dev, "bias regulator disable failed: %d\n", ret);
> +	}
> +
> +	ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_supplies), ctx->supplies);
>   	if (ret)
>   		dev_err(&dsi->dev, "regulator bulk disable failed: %d\n", ret);
>   
> @@ -520,7 +536,8 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   {
>   	struct device *dev = &dsi->dev;
>   	struct nt36672e_panel *ctx;
> -	int i, ret = 0;
> +	bool avdd, avee;
> +	int ret = 0;
>   
>   	ctx = devm_drm_panel_alloc(dev, struct nt36672e_panel, panel,
>   				   &nt36672e_drm_funcs,
> @@ -534,15 +551,27 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   		return -ENODEV;
>   	}
>   
> -	for (i = 0; i < ARRAY_SIZE(ctx->supplies); i++) {
> -		ctx->supplies[i].supply = regulator_names[i];
> -		ctx->supplies[i].init_load_uA = regulator_enable_loads[i];
> -	}
> -
> -	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ctx->supplies),
> -			ctx->supplies);
> +	ret = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(nt36672e_supplies),
> +					    nt36672e_supplies, &ctx->supplies);
>   	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(dev, ret, "Failed to get regulators\n");
> +
> +	/* The bias supplies are either both described or generated on the module */
> +	avdd = of_property_present(dev->of_node, "avdd-supply");
> +	avee = of_property_present(dev->of_node, "avee-supply");
> +	if (avdd != avee)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "avdd and avee supplies must be described together\n");
> +
> +	if (avdd) {
> +		ret = devm_regulator_bulk_get_const(dev,
> +						    ARRAY_SIZE(nt36672e_bias_supplies),
> +						    nt36672e_bias_supplies,
> +						    &ctx->bias_supplies);
> +		if (ret < 0)
> +			return dev_err_probe(dev, ret,
> +					     "Failed to get bias regulators\n");
> +	}
>   
>   	ctx->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
>   	if (IS_ERR(ctx->reset_gpio))

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
