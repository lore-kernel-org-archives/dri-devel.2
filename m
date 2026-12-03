Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC166606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lwwALJ5w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4271E10E625;
	Thu,  3 Dec 2026 10:26:41 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1150511266A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:26:35 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso99693945e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293593; x=1796898393; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
 b=lwwALJ5wQPg8Bxqri3E+xauGMRQagtKZXnkpwHgVeVUhwVTqm29/dVldaa3lnAHiP2
 yvw9OX2JXVra67XunsLoApmArBCsmYx1tXHFK/T4UzJvenA01qPo1UhMZG8Z7oIrsGc5
 +p0hZ+Nh+KhWzR3Xc5bx4BN/GUhL0w7oV1GIRe51JBJIGQ6dCvMKuWame6hx+MA0JvH5
 +51VFSAf0lnmjl0wxz59gFRY2Uao6/EzyzxVdp3/Gx9SxiC++uatDr4OoMKsdMf2Y6X4
 AvxN/SbQ3b7lrq430ktG6zrMv4fz0K1J/glyYyRa5+txstJZd2vKpVSeThRJY3+u7chW
 O7Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293593; x=1796898393;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jAFh9Bu9Rx+XF+x8ZkSSj5E15xnh/7voHWp5QC+a/pA=;
 b=UG29opNYYGsFcPlx+q5CWJJ4MbEqxzqjNIFWZLszLi5vbfusB34HZQOTWe46lrOHJC
 j2s8DQwOF1DDRzCcEEgfl6KpEtBCe79InNMBXeZnWv9E7gVIyD6iARW3V62SjsyNyPqM
 8zR5J9ir7z9ti6dIAYpVWpLfLPlsV1y30kVbXM54ufWnbuFEgKao7nva0284I/wLU+US
 TlERSmpvPswUkJdTuzX32gAMQxcdYj1EbRxWNPO4ifWRr2rQM4grRoBbSicIcEuVgjR+
 3RWX6Mpo0PGcwfb8GH7zHIZyTnTfgiLm5Jv2pEGV3dS0WluU2qXMO+bjAHchjo6Lv+ox
 27kQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEKTcVgWaY7pjbFfCVmUha02/WMr0sMC7qNuV65PB2LwaiexZaNoPfr67783n2/JJdCrY0N08EzhrM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ZxfqzeS9yI+dYM6o2zuNcPXPa1aB/BSNOr25QS4hU/YLCHvR1
 PinL5TNDXhPv2IvchL/DcmtVzQLznsvvbvSQUZN4MEUigR3byG4ZqeQdfj122VOgmps=
X-Gm-Gg: AZFdTZejByC7zDwwM7keYCmRRodjVkH8DnplBhThmB8ZQY/+/zPJ1LaXh3wruF+vVy2
 d26IhaGjk9UKm/I4UWdTUAZaQGU1H27shN9uVmJB7Liqcz4/uzJ3Zuk7p+uezQZ5B9i2tsCSFEV
 MsT3UxcX8AJ3055OwD+3L83ttipqsbN5uE2vfVxPPHqgUuS9tAolPnDhJE1rmKxscQYFwBMK6LI
 +Qjj9XFqXeiyL3IxxanOFkky2SM86EhzqlyRNH8umIAd0G5SyZol87w8Ife/jHRLwP42jX6sfBY
 12IOYC0qi3Xrb3wcB1H+lWe8ABptpDLAGx6THN4x0paX8RR2U4nqVmIMspSQ3qos9InLNYF2KLL
 tLy6ySlTT4Pldsb5ZrguIXg2y5VWLLYYJlo4/TCNgyPyLkgouXDVkXKRTko/9d66OD2IduYZImO
 7NbHcX3lzeu27V9Hrxqzxlw5qHwYZkR6u3aNCupv1LGPfyKYH2cXWaQLQPMnJMe/ataI2g6ig0w
 0Nua2sHZOCXjJX2hs85aAgiYPkqaV5UV68yP2KslCX5qyCKBSY6mcurbrEhknzYWb7YD9OXLGNq
 8/3hDD1oXrfcgrpzDfqFRkNca3jwIAXQFFuUY+vVlEEPpKeyjn4jIgclxWhA1GeL2YVMjPpT/QP
 PL2edHE7Shlu9EacU9YhJ4BgK2XxV
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id
 5b1f17b1804b1-4bb888120famr864914565e9.16.1796293593354; 
 Thu, 03 Dec 2026 02:26:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab9cf005f2sm69923598f8f.45.2026.12.03.02.26.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:26:32 -0800 (PST)
Message-ID: <d1b966ae-3439-4fbb-bd27-c3af0d6af89a@linaro.org>
Date: Thu, 3 Dec 2026 11:26:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 3/5] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
To: Vladimir Bely <vlwwwwww@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>, Michael Srba
 <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-4-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-4-vlwwwwww@gmail.com>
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

On 11/29/26 14:00, Vladimir Bely wrote:
> From: Stephan Gerhold <stephan@gerhold.net>
> 
> This is needed to be able to send DSI commands when DRM_PANEL_BRIDGE is
> used, because otherwise the DSI host is powered up after the panel
> pre_enable() hook is called.
> 
> Signed-off-by: Stephan Gerhold <stephan@gerhold.net>
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>   drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> index 2178e03e4..a4063a5af 100644
> --- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> @@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
>   	dsi->lanes = 2;
>   	dsi->format = MIPI_DSI_FMT_RGB888;
>   	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
> +	ctx->panel.prepare_prev_first = true;
>   
>   	ret = devm_drm_panel_add(dev, &ctx->panel);
>   	if (ret)

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
