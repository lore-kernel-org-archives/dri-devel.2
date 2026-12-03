Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810EB606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nLvsE347
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D67D911273B;
	Thu,  3 Dec 2026 10:33:43 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AE5311273B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:33:38 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso134637805e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796294017; x=1796898817; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gVtcGVh2k/IE3vo3/445s3T+3X7eWJ+Pp/L/nOKqgnA=;
 b=nLvsE34711MKE6R5z5TSjVcI4PIywcNM7n0+yO5R2Iw+h5B1xmFsOAqz1Vhm78SVwn
 ZyFcdScblPo3S1l1k95bzgsEtHNqPVL33XdFqhnqkSlXD2AuW3tayQOp8yay7CNxfL4h
 Q14qaaIPBIyFeaUsRrhaoCoN+/jvyNZWtpR4HjmI8KDdVvaYCqHOAJzQT4SOjg46y3Yj
 thRMh9Z+JJcyQgm1bpFEr9n5lSuI26zBVooavYduJHEiMdQJVG+VuFsvfXX2OppmL0Ww
 ZWqSuXYDNFL4Mp5D9F0u4Y4125FMqi3EpM0GwoAWArp/cua+D/SDCaO3YtgtScxOo3SA
 j/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294017; x=1796898817;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gVtcGVh2k/IE3vo3/445s3T+3X7eWJ+Pp/L/nOKqgnA=;
 b=0cQzabEU9DABr8KDbAmdXyoCNowfycts7ssfBSlflEehJE0mi5WDOuDWfraP5oSllR
 3uqRsIrKS8zYNv+xTO1Ao/NUR1xF5vEPqHbDc8Gd58DVpTyUi39+gQfqZGPwzAFHEA4S
 pjEj7oKR8urcf1yYoIjB4bqOBYSVB0B5fWFxENL+2+Rb6t0fdRi2bo2th5zQWjKBvMzU
 oPtq+j/5WGPROZ1bBRn79HKcVh8Zetxo9vO6ai1+ggAh41/x/YzbgduzFJ8heHEuJLys
 RLJj4TEBYRAq1yAT8+THKmXpoJNkzI0PeW8lWDG3S0TSu4Vr7cjoHm7zIb2gUa8lFgTd
 iFIg==
X-Forwarded-Encrypted: i=1;
 AL+hErHfexuQ1U+VUwSZf2LzBkuv/m272+Dbva2Dd1pgS9a6L0gpQhvpg2c8IEplaPdOt9PgyxM7rM7VnW0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+NW187aS7JWsG54b48S3JKyplHWolznaK/vWHG54B3RSwq6KEQ
 BzQwl0rnAtWEXk5OqU6/qQYRHYK/G947x9efwfST4cKSc1gTSy0c6tL2IOzXIywExkk9qGQZ4ed
 R6Y+Ku0wRYA==
X-Gm-Gg: AZFdTZfnHBEatpphVVhuwSwcNcucR8DfToiFZUmQrxlmcpNqdj81Jxg2H7Nhaz5WtIT
 ojQtS2Iqqy8H6ZJPZY/sEbJg2Bkidj0anyskrZJFWIGuFaBVxPaE086cEKGBdy3SbenmK8/Aj4W
 Ybv+PnTK0JeKA3T8s88nOsabkMwIX1q9EhR6Bns14EYOszOnKu89vBbWOMw1uo3TXMmuKjEBCH1
 ykRqGB5HRLcOO7tz5iCUhnw3vKY3V/xHkgCJJ6vNpu2270qNkmtE3jy4Fqw4MpZM9al+W6EayJr
 O2cyhNYiQBHE+19oj/40wMNWeyJh1wHdxvqsglTHRQlP8+L1ZsHmPy9v6+zMDV9kpRaibYOj3Wc
 mjWayr9h627QKXl8CgqpQYcDbjLnAF0etllRrucC+bEj3/r0kcw9JQ3QMzEZviQfU6w1/oboGMS
 HebWAb9nYEwkpnxTNV4qqgxn2TNWl9n4mlsdr3tcEci1RiGYTuRHJE8sXRyCNISL0xwZnELWLIU
 TqEUg5QqlTcCPaYv7cr8DH3ZdMLxHgwAqnLqy8TDYgT+h1pe2u3mwqf07+5zdnT3FPIEuW2R27O
 poy1yhKlS31P/pTtp1fcrLL43jE+r/6KzySdRmQ6S42Qp0baim6SHtOOx7PY9w7RyRROfcSxR0Y
 FzwpPiDh28L4n/cqulAOfpFTbjnsp
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id
 5b1f17b1804b1-4bb88812b1cmr837173915e9.24.1796294016655; 
 Thu, 03 Dec 2026 02:33:36 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm66309905e9.3.2026.12.03.02.33.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:33:36 -0800 (PST)
Message-ID: <c9de620d-128e-4b42-8d79-905d8840cd02@linaro.org>
Date: Thu, 3 Dec 2026 11:33:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 05/10] drm/panel: novatek-nt36672e: Support the bias
 enable GPIO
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
 <20261126134508.320700-6-vz@kernel.org>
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
In-Reply-To: <20261126134508.320700-6-vz@kernel.org>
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
> Some NT36672E panel modules generate their positive and negative bias
> supplies on the module, and expose only a bias enable signal instead of
> the AVDD and AVEE supply inputs, add support of such bias enable GPIO.
> 
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt36672e.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> index de070637c208..4836751b7d5d 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt36672e.c
> @@ -37,6 +37,7 @@ struct nt36672e_panel {
>   	struct drm_panel panel;
>   	struct mipi_dsi_device *dsi;
>   	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *enable_gpio;
>   	struct regulator_bulk_data *supplies;
>   	struct regulator_bulk_data *bias_supplies;
>   	const struct panel_desc *desc;
> @@ -377,6 +378,8 @@ static int nt36672e_power_on(struct nt36672e_panel *ctx)
>   		}
>   	}
>   
> +	gpiod_set_value_cansleep(ctx->enable_gpio, 1);
> +
>   	/*
>   	 * Reset sequence of nt36672e panel requires the panel to be out of reset
>   	 * for 10ms, followed by being held in reset for 10ms and then out again.
> @@ -397,6 +400,7 @@ static int nt36672e_power_off(struct nt36672e_panel *ctx)
>   	int ret = 0;
>   
>   	gpiod_set_value(ctx->reset_gpio, 1);
> +	gpiod_set_value_cansleep(ctx->enable_gpio, 0);
>   
>   	if (ctx->bias_supplies) {
>   		ret = regulator_bulk_disable(ARRAY_SIZE(nt36672e_bias_supplies),
> @@ -577,6 +581,16 @@ static int nt36672e_panel_probe(struct mipi_dsi_device *dsi)
>   	if (IS_ERR(ctx->reset_gpio))
>   		return dev_err_probe(dev, PTR_ERR(ctx->reset_gpio), "Failed to get reset-gpios\n");
>   
> +	ctx->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW);
> +	if (IS_ERR(ctx->enable_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ctx->enable_gpio),
> +				     "Failed to get enable-gpios\n");
> +
> +	/* The bias is either supplied to or generated on the panel module */
> +	if (ctx->enable_gpio && ctx->bias_supplies)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "enable-gpios and bias supplies are mutually exclusive\n");
> +
>   	ctx->dsi = dsi;
>   	mipi_dsi_set_drvdata(dsi, ctx);
>   

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
