Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67424606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kCzL10gN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7F5310E41B;
	Thu,  3 Dec 2026 09:34:00 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 360BD10E41B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 09:33:55 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso3355421f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 01:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796290433; x=1796895233; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Px/eQ5xSCAYkI6G0jbtM0sUdp4Ix7v1vtkiPyjjsir0=;
 b=kCzL10gNTtToh8cF9yXb4vc5CbQBeu5F39atlkB1Ryh5+Et+K4rBrgTRCWV2zLELTh
 rcYpA7TqTry2lx5D4wb4vcvpVUsMInMLPEI7MGhlSzZ2pdfUp+VKCfNl+BVvLnWe88M3
 oCVxf0Qx7RB4/T30wibiL5IGqsDW4H4zdBm65ky/Phb1MCkqiFh1COXJGynfQaM2VVCA
 yOTS4Y+UIeI34z8BGuhAykoa3W1SESHrWJ8AHC50fh5gVDpijcpkBmx3b/jUM4AwzrVS
 t43QsOhO77Q9h2n+eNf4StnESsnHFHGD6X1nvB7yAvx6ENopSiV9i7DuzmjKDop4yb2b
 zOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290433; x=1796895233;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Px/eQ5xSCAYkI6G0jbtM0sUdp4Ix7v1vtkiPyjjsir0=;
 b=tAA550s2edZwC4kiA9LH3uESGrFTh8W2e6lyiYvEF5sSG9AhaXyxF4kKcGj7lNB8Gk
 EoydnJKxmU/+YT3sep/kE4Q8t3cF0kyWb8BXT5uSlv+M1MaLkS9gtPsugtF3DqPQCzj7
 wuhU7Psn7Vjv9c3QB9YrT1BJNfPSpKaJCrrcIvvQRI76Q6vY/t840kXGWfT7ZicZo99C
 mSeKVxUZ6ZbsgYTqI+YQK65+s6istaL9CaiGK9bXCZGLADG8zuHh3m8GGMaZvaiOaJVg
 e3ZDd0fginN1zeeO7valtvCjLMBiTGjHc+q1HPSwXFSD+YYpTLC0QMnxlZN61eJL7qQi
 iAXw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQEYYm9of5Q7NkNKRR2i4bgWsGEWXv8yRxVx/wyGEJXSUnZZOQoQU8664kAfKUIah3TwAlHiObyR8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8SKcVe2tRjvAEO1Him/0WwgaY1/PNvP6FIlt9Pvn2+namweQG7
 b1LYQYr08L8N4HPR+mi7EU7JmfmWcVNkb+J2fl+gTFWy7CNQRfhiuh5bN6DqAj1Ewlg=
X-Gm-Gg: AZFdTZcwN1g/1NpFNkwd4npFcHlrU/tYREHuM5rTTajsYwONzV3zQ1VU7biksIdyS1J
 5/u2HcvzSzs9/eI41VZSFpgVmE4nXEXKu3oC61YBs27B7tAEoqyXazDyzTZUnR1/JYTZlWqBEiu
 ZDY6fnMWjwyd2Ipr56/MzElhDmSBIxwAs6yvggEMTZjYt5Vka5gSURedh62DRG1IkApnwkwNL2V
 V8rnb4grFFfu5TF119fodosqSYySyG4kDd22zPCZemQIlkz2A3zWwutmfB1JSTGvdtu+h3mPeDD
 53xZ/Pp7PlMTXrTSCRr7SFUvcQCMGFGSJv95L+krfzyQLqcExA/nCMYBaMIxxgxhoZfGUUySxGw
 nDVtf3HXVDMTu6xVP6Reof44TPoJYSLpVejtsLTHDLRHqh8tezQYTAU1sg3yZkONMGgyCG4VaYZ
 M6IVvXgr9fIo8QEARcSmFr08q4Uh606T4GRp1wtazOI7xiOU1Ia2tqnMJ2vMph+lLQ7LROCFxuK
 5UQyTScINcrUk9bW/U93IfEqqA8cC2k6KTUZCO6v4UM9AMgPFnzCwaPPocdY5fff9MshqbTT97W
 S3W4hd8LKi7okh/9xbbC+w75lJrrS2RiEzv1cxAv+xU0U3DwnlPLV4HIZFVZHcook/oCUHOgH06
 yagXD2Us=
X-Received: by 2002:a05:6000:184b:b0:4a7:1fca:e548 with SMTP id
 ffacd0b85a97d-4abb7d46559mr84237591f8f.39.1796290433351; 
 Thu, 03 Dec 2026 01:33:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm76943225f8f.25.2026.12.03.01.33.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 01:33:53 -0800 (PST)
Message-ID: <53b5f355-1cf6-4bc8-b4bf-cc184e2233ed@linaro.org>
Date: Thu, 3 Dec 2026 10:33:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH 2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in
 prepare()
To: Hsieh Hung-En <hungen3108@gmail.com>, jesszhan0024@gmail.com,
 dianders@chromium.org, akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261203051011.447841-1-hungen3108@gmail.com>
 <20261203051011.447841-3-hungen3108@gmail.com>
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
In-Reply-To: <20261203051011.447841-3-hungen3108@gmail.com>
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
> Replace the deprecated mipi_dsi_picture_parameter_set() call in
> nt37705_prepare() with mipi_dsi_picture_parameter_set_multi(), as
> suggested in Documentation/gpu/todo.rst. Also convert the subsequent
> mipi_dsi_compression_mode() and msleep(28) calls to
> mipi_dsi_compression_mode_multi() and mipi_dsi_msleep() so the whole
> DSC setup sequence shares one mipi_dsi_multi_context and a single
> error check.
> 
> The _multi() helpers log transfer errors automatically, removing the
> need for the manual dev_err() calls. As before, the 28ms delay is
> skipped on failure. The command sequence and error cleanup path are
> unchanged.
> 
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-novatek-nt37705.c | 18 ++++++------------
>   1 file changed, 6 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> index a37bbd569ee5..55abc4034823 100644
> --- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> +++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
> @@ -194,6 +194,7 @@ static int nt37705_off(struct nt37705_panel *ctx)
>   static int nt37705_prepare(struct drm_panel *panel)
>   {
>   	struct nt37705_panel *ctx = to_nt37705_panel(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
>   	struct device *dev = &ctx->dsi->dev;
>   	struct drm_dsc_picture_parameter_set pps;
>   	int ret;
> @@ -213,20 +214,13 @@ static int nt37705_prepare(struct drm_panel *panel)
>   	}
>   
>   	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
> +	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
> +	mipi_dsi_msleep(&dsi_ctx, 28); /* TODO: Is this panel-dependent? */
>   
> -	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
> -	if (ret < 0) {
> -		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
> -		goto err;
> -	}
> -
> -	ret = mipi_dsi_compression_mode(ctx->dsi, true);
> -	if (ret < 0) {
> -		dev_err(dev, "failed to enable compression mode: %d\n", ret);
> +	ret = dsi_ctx.accum_err;
> +	if (ret)
>   		goto err;
> -	}
> -
> -	msleep(28); /* TODO: Is this panel-dependent? */

I would rather do:

if (!dsi_ctx.accum_err)
	return 0;

>   
>   	return 0;
>   

