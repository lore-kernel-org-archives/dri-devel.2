Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7972606A6A0
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bgViQFG+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25A9C112E1C;
	Thu, 17 Dec 2026 08:39:30 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82303112E1A
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:39:23 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso196411f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797496762; x=1798101562; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
 b=bgViQFG++u4Ih/w6eLLVrfMMU2zwmEnFvWUj/Sz/5GznbXjUJ47UEsWpfrk1Rdigb7
 ZsZOYFoJShXWq6rDkvctnmqGrxApD6OiRTCd1Ks0Sd1W6KRF/ALXf4PsJ9ycHMGWuS18
 UaxPvtNH4+KviP4ni3zZQIUOS3FRUhJkmVYtnzLlfJLKcDPwBpVuZms035H+h5URG5yc
 pAOAEPX3OmdfCzhhdOvcOv3LGViUwOYoEKLby8cBazSNHK8p5PXnhXb/cMLnfu9qUszw
 Q5epbCbSbJt0OoG8ftPPjsc78fXMS/zj8dvOZ3z614twiOwDkGgXXf4K/1J+TcXZfE84
 zSsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797496762; x=1798101562;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
 b=xuCbOQ0RfclLHGf31xeLfSZ0d+rJ23Pc5fqrc0ozL8b42NmJhSfU+8ioinwSwY+vCu
 G9Zhx5/OqzHXJbrn9iGCAdPvLGK5+tIOfbKlhLOdl+ojElNE2SDueRfotom2hgstnFtw
 xik/wjfkcmKNuRdsQjnlbcG9LTt8lWdHghc4qQdNWGh6xxCRK18jpsJpO8RAF9PMqu7g
 HD930eoh4bKoia8qiA+TCEYgy7Z8KQoqKH6LGwsKA5GoektIEJ7z+CIAmsoqL5Ppk4Bh
 plEgwa/u99A9C4Jq41VGBok3w+xJUAcSEiTYolnIj7Q8BO25qie2Vvm2x44GQQu8Id9+
 j4HA==
X-Gm-Message-State: AB4q+uELiaAz+BHCLjbQINMVNkxLm4x1GPtlcKzDotliKd+fiqOk0jrh
 wf7N7A8X1i9McrF+6oabSMdjAvn/AiJM5rhfhvDTRiRa4Alc84NEwbec/xGCGsQR1xk=
X-Gm-Gg: AZFdTZfMU3KowES679Cc+tN94rfgSgoMAOr8SJmPCi1GFYyl34ZvilvxLEov1iqvXhP
 JV1T19cCcWQtciU5zxOvRYTugfPZqZmN3y/e5uK9gO96m3/RSWeFgGyN40AvhYkV7CPMggL0gTW
 TXVwkJnaB4IApDVE0mtnsmilyHGUX4pyytuND7L9+1/uu4UaKvCqE38pzJ8AT5ddHBoOLALDJUO
 uxqDlJwANlW3lvcjGXQ+q8iap9byby8v0azzukiETPby1gOsrWK3TxrncRK5wdRFLVoudnOC24l
 ro4ujxpFVW0doMAHOt6QbYyrisDOuFZRReGUULp1NXm+92glfu5TIOsx+FREbo6Luxt6Z/f6mFV
 a/ettYl4wtqX0Zj0oQ5JD0ZiDSg71pk4zw0b4kCgC5KuCZ1HhzCPZiE4Jaf2lqypnJIxz2BctUQ
 VJ7NTPulk/7vW5dBoDFo8zfraTLP/WCrCt7MUcwSSlGWDvJqxUOUXFMq+oiA0yMfT7H09kNgEqD
 sBlrtlinRqlSd6x+PK2ErZVojh5S0oac+TRqCiERZOsaPGUwqmniu59URxkvK/jg8YSatAWNiaX
 Im0+LePgP8qXYT1ApTEnatpo25yXUCculwp5qvbgUoP1vh+c5l/EX0Cnk6yhpM5cgCxjdOVYW1F
 aa8wAM2CrsfsHQTw36NYyw0+UYKqCvw==
X-Received: by 2002:a05:600c:4e50:b0:4bd:993b:bc0d with SMTP id
 5b1f17b1804b1-4bd9e0fc6dcmr20290535e9.35.1797496761773; 
 Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3?
 ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8c775a68sm200497265e9.9.2026.12.17.00.39.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Message-ID: <f753d73a-159c-4960-b5b1-49c9e1c32af0@linaro.org>
Date: Thu, 17 Dec 2026 09:39:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 10/11] drm/panel: use the orientation from the panel
 core
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel core handles the "rotation" property now, so the drivers' own
> copies are redundant.
> 
> ili9881c keeps overriding the value for the 180 degree rotation, the
> panel performs that one in the hardware. The -ENODEV exemption in
> renesas-r63419 was dead code, drm_of_get_panel_orientation() never
> returns that.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/panel/panel-anbernic-td4310.c       | 14 --------------
>   .../gpu/drm/panel/panel-boe-th101mb31ig002-28a.c    | 19 -------------------
>   drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipone-icna35xx.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c   | 16 ----------------
>   drivers/gpu/drm/panel/panel-edp.c                   | 16 ----------------
>   drivers/gpu/drm/panel/panel-elida-kd35t133.c        | 16 ----------------
>   drivers/gpu/drm/panel/panel-focaltech-ota7290b.c    | 17 -----------------
>   drivers/gpu/drm/panel/panel-himax-hx83102.c         | 14 --------------
>   drivers/gpu/drm/panel/panel-himax-hx8394.c          | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili7836a.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9488.c        | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c   | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9881c.c       | 21 ++-------------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9882t.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c    | 13 -------------
>   drivers/gpu/drm/panel/panel-lvds.c                  | 15 ---------------
>   drivers/gpu/drm/panel/panel-novatek-nt36523.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-novatek-nt36850.c       | 15 ---------------
>   drivers/gpu/drm/panel/panel-renesas-r63419.c        | 17 -----------------
>   drivers/gpu/drm/panel/panel-simple.c                | 15 ---------------
>   drivers/gpu/drm/panel/panel-sitronix-st7701.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7703.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7789v.c      | 14 --------------
>   drivers/gpu/drm/panel/panel-visionox-vtdr6130.c     | 16 ----------------
>   25 files changed, 2 insertions(+), 388 deletions(-)
> 
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
