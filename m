Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8424606A332
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dLzpoOfX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27BE0112768;
	Thu,  3 Dec 2026 10:35:51 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB609112768
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:35:44 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-491971ac844so12298692f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796294143; x=1796898943; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gfIDk4zqt5/xD5Fhi3fDGFyNOtWLQnZjWWo+OWQKz8g=;
 b=dLzpoOfXIKkiEmzclJYtxA4XbZDXHZArT50B08SVcPvpV4DqPT5auZWNt3S2J4SKs+
 Hgl28khqzbCu2fF+Cq4QsO2hhn5TXKbI4pjDaD5X9NUkj8DYjHIqHfF63+8DZAAKBw1t
 1YkG01XWreD21Af8kEe27MtyCbwUyohLLt0/M+x0lshSoIDkj4r2vUresnH6FbDAJMYU
 JgHzQK2uVvZZ9jRR1aJq13lRrNxqltAgTiRQ/7QnkCT0Pj85YXEU9BKjtUV7h99ybTtP
 xsvabLgFTSzoqb5IK5DnJ0y6ZhsGqHVznfVYCarwwhQCAlBpjiQC74XURzRDZx7GaXTj
 pqpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294143; x=1796898943;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gfIDk4zqt5/xD5Fhi3fDGFyNOtWLQnZjWWo+OWQKz8g=;
 b=H5a9pEUDuS8KD2IztdK5pu67rOI2H5KiWjh8iCIXz1RWCHcLxLJMAjxm2xz7EBZRAO
 fp9QgYSNCWNKb/1vLTfHMXuk6BrbyNK1S/TENcjauoyxSoe426JMC+meDUeipq4dNqcG
 A1QhIY9Q2Tszex8ufZ3UgeIz9EMkDDhgbxjB8hHHina6owl7NgnY7q5ldkdb/K4QWOUi
 BwadoR/ciT4fwplJejd+nhgoM9wmL88iZUwOaHmQVDZVdFjSy/YlgEeWp3eQKb996WWW
 /OXw3slHQcbkizQuybOhL0kMmVGkfm8QFGiaCfMT3Wf3VBqLObtlNHbm96X2ttNH0g8w
 cPpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGzGhegxeF9RSZfohD9v9OMrBusyQYMRCSlyunVHbALzs0ICiYhWL7YTIXE7zVZBQxbna9EOFHaS7U=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/AhYkQyImMIupIpTYnEd/vB+KbQq2+epoh4k/NA6O94gD9R4sg
 8nujfGCXCA/xO13zT8qpgrgntmREUzUn8fwQa/7zCWbYFC+YbmmGLrw8nSTT4/psMT4=
X-Gm-Gg: AZFdTZdWXnpn+Wd+V1frxbKlAmNg7v/Uqq52Tg6Ouw8P3eo3AkEeHuJGxlH/tB4u6FJ
 iR1TUxs20VDKEv/d3p5xvmfGhowtYTvKwJTS0tJtLC+Oe2IZ5m2W3Qz6uQxxlZiIdsqSi+X0YUm
 DsSJQdR2IScO9xx/iO6xaXVgU59KtUeEVXb/7IWqiTKaIc+JIXSGlHy1Bd5DH1J94Vamb1my5y4
 rYK7ZVdif6pKHSP5qap4UcNLq/vaBVQD1QnymG7Nv42clFh4lhTCvWY4vVOuMWilsRwvMwfnyCR
 ffCHb1pp42wTAnoYPtovNvBbAkr9iHnTQElxMLIgBVk6HNN0GY9vkeSTzYNmMDyn/lzKyi+JiUr
 BT04arfIZFpV5rg+70KB7uY6vOBjCl1maPAgnV96A2WGGSvxVUY6mcrzlhnYvOy94Tvu0E62kRN
 oP8CPNX//T6n074Ak/hdWKXvCKVvKgxHK66gDPagoXgSMJEgWuJK9CRYrVpngX+NjFaFPiEEqXO
 MQchKbHVBhTuOT0wyzTaQ4KX+DyHjlBdwp0JO4NmpVJDaVN5LmJNiMxlipdiwkC9/YjbveiGdRK
 SfXGfu1T5zk0lBIBerFfoj88HaddBDzO8rsdovz/v4al7BCrMKvKZzNHtsEoDYMWiyPIvO9Wty0
 /0b7pdqU=
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id
 5b1f17b1804b1-4bb887fe7f7mr726321265e9.5.1796294143080; 
 Thu, 03 Dec 2026 02:35:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0030c6fsm70252125e9.2.2026.12.03.02.35.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:35:42 -0800 (PST)
Message-ID: <13d4ebe3-6ccb-414d-8401-93411077b71a@linaro.org>
Date: Thu, 3 Dec 2026 11:35:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 3/5] drm/panel: lg-sw43408: split enable/disable from
 prepare/unprepare
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maxime Ripard <mripard@kernel.org>, Rob Herring <robh@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal <sumit.semwal@linaro.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Vinod Koul <vkoul@kernel.org>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 phone-devel@vger.kernel.org
References: <20261125-fix-blueline-panel-v3-0-914b4a30b73e@ixit.cz>
 <20261125-fix-blueline-panel-v3-3-914b4a30b73e@ixit.cz>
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
In-Reply-To: <20261125-fix-blueline-panel-v3-3-914b4a30b73e@ixit.cz>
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

On 11/25/26 14:08, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Separate display blanking (enable/disable) from panel power sequencing
> (prepare/unprepare), matching DRM panel conventions and other SDM845
> AMOLED panel drivers:
> 
> - Move MIPI_DCS_SET_DISPLAY_OFF, MIPI_DCS_ENTER_SLEEP_MODE, and the
>    100 ms sleep into sw43408_disable(), leaving sw43408_unprepare() to
>    handle panel power-down.
> - Move MIPI_DCS_SET_DISPLAY_ON and the 50 ms delay into sw43408_enable().
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>   drivers/gpu/drm/panel/panel-lg-sw43408.c | 32 +++++++++++++++++++++++---------
>   1 file changed, 23 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-lg-sw43408.c b/drivers/gpu/drm/panel/panel-lg-sw43408.c
> index 7f7d7b6b17f61..7123ad18744cf 100644
> --- a/drivers/gpu/drm/panel/panel-lg-sw43408.c
> +++ b/drivers/gpu/drm/panel/panel-lg-sw43408.c
> @@ -38,33 +38,38 @@ struct sw43408_panel {
>   	struct drm_dsc_config dsc;
>   };
>   
>   static inline struct sw43408_panel *to_panel_info(struct drm_panel *panel)
>   {
>   	return container_of(panel, struct sw43408_panel, base);
>   }
>   
> -static int sw43408_unprepare(struct drm_panel *panel)
> +static int sw43408_disable(struct drm_panel *panel)
>   {
>   	struct sw43408_panel *sw43408 = to_panel_info(panel);
>   	struct mipi_dsi_multi_context ctx = { .dsi = sw43408->link };
> -	int ret;
>   
>   	mipi_dsi_dcs_set_display_off_multi(&ctx);
>   
>   	mipi_dsi_dcs_enter_sleep_mode_multi(&ctx);
>   
>   	mipi_dsi_msleep(&ctx, 100);
>   
> -	gpiod_set_value(sw43408->reset_gpio, 1);
> +	return ctx.accum_err;
> +}
> +
> +static int sw43408_unprepare(struct drm_panel *panel)
> +{
> +	struct sw43408_panel *sw43408 = to_panel_info(panel);
>   
> -	ret = regulator_bulk_disable(ARRAY_SIZE(sw43408_supplies), sw43408->supplies);
> +	gpiod_set_value(sw43408->reset_gpio, 1);
>   
> -	return ret ? : ctx.accum_err;
> +	return regulator_bulk_disable(ARRAY_SIZE(sw43408_supplies),
> +				      sw43408->supplies);
>   }
>   
>   static int sw43408_program(struct drm_panel *panel)
>   {
>   	struct sw43408_panel *sw43408 = to_panel_info(panel);
>   	struct mipi_dsi_multi_context ctx = { .dsi = sw43408->link };
>   	struct drm_dsc_picture_parameter_set pps;
>   
> @@ -97,20 +102,16 @@ static int sw43408_program(struct drm_panel *panel)
>   			       0x00, 0x00, 0x00, 0x19, 0x19, 0x19, 0x19, 0x19,
>   			       0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19, 0x19,
>   			       0x16, 0x16);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0xcb, 0x80, 0x5c, 0x07, 0x03, 0x28);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0xc0, 0x02, 0x02, 0x0f);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0x55, 0x04, 0x61, 0xdb, 0x04, 0x70, 0xdb);
>   	mipi_dsi_dcs_write_seq_multi(&ctx, 0xb0, 0xca);
>   
> -	mipi_dsi_dcs_set_display_on_multi(&ctx);
> -
> -	mipi_dsi_msleep(&ctx, 50);
> -
>   	sw43408->link->mode_flags &= ~MIPI_DSI_MODE_LPM;
>   
>   	drm_dsc_pps_payload_pack(&pps, sw43408->link->dsc);
>   
>   	mipi_dsi_picture_parameter_set_multi(&ctx, &pps);
>   
>   	sw43408->link->mode_flags |= MIPI_DSI_MODE_LPM;
>   
> @@ -119,16 +120,27 @@ static int sw43408_program(struct drm_panel *panel)
>   	 * PPS 1 if pps_identifier is 0
>   	 * PPS 2 if pps_identifier is 1
>   	 */
>   	mipi_dsi_compression_mode_ext_multi(&ctx, true,
>   					    MIPI_DSI_COMPRESSION_DSC, 1);
>   	return ctx.accum_err;
>   }
>   
> +static int sw43408_enable(struct drm_panel *panel)
> +{
> +	struct sw43408_panel *sw43408 = to_panel_info(panel);
> +	struct mipi_dsi_multi_context ctx = { .dsi = sw43408->link };
> +
> +	mipi_dsi_dcs_set_display_on_multi(&ctx);
> +	mipi_dsi_msleep(&ctx, 50);
> +
> +	return ctx.accum_err;
> +}
> +
>   static void sw43408_reset(struct sw43408_panel *ctx)
>   {
>   	gpiod_set_value(ctx->reset_gpio, 0);
>   	usleep_range(9000, 10000);
>   	gpiod_set_value(ctx->reset_gpio, 1);
>   	usleep_range(1000, 2000);
>   	gpiod_set_value(ctx->reset_gpio, 0);
>   	usleep_range(9000, 10000);
> @@ -217,18 +229,20 @@ static int sw43408_backlight_init(struct sw43408_panel *ctx)
>   	if (IS_ERR(ctx->base.backlight))
>   		return dev_err_probe(dev, PTR_ERR(ctx->base.backlight),
>   				     "Failed to create backlight\n");
>   
>   	return 0;
>   }
>   
>   static const struct drm_panel_funcs sw43408_funcs = {
> +	.disable = sw43408_disable,
>   	.unprepare = sw43408_unprepare,
>   	.prepare = sw43408_prepare,
> +	.enable = sw43408_enable,
>   	.get_modes = sw43408_get_modes,
>   };
>   
>   static const struct of_device_id sw43408_of_match[] = {
>   	{ .compatible = "lg,sw43408", }, /* legacy */
>   	{ .compatible = "lg,sw43408-lh546wf1-ed01", },
>   	{ /* sentinel */ }
>   };
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
