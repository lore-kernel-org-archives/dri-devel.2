Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FB5606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SDz8Vp/c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C558811268C;
	Thu,  3 Dec 2026 10:27:02 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D6D811268B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:26:56 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso3291244f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293614; x=1796898414; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
 b=SDz8Vp/cBOvwHGKwM5KzE5VucB17tBynst759eMb255rMsiaIwP9ikkoXWqJ7l+YnP
 mEjXmZslzOt6ck7fLTMn8IRtnd7dBqDDcL7Nbi2YklHrSH6x7QJ6S1MJlWItIAPThBrc
 IaAzbHsCKq1hhVqbV5OvJ0R8urhDVurUadCnf0e6AdKr0RC5iCkmRy2owhjFC2tcpgKf
 XjQxExDd1MkRCrWKpH7JHxV7unYeCtlxVRevsUJkjN24bMW1wcnkFjdt7qK0WfB4ITa+
 8H+VCFmNcBQCBYkFElWSTNzxKwaE1pKbHq0U+5Ry4OSHaWnwW7LMHXbjAo3xredFlyrg
 Hncg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293614; x=1796898414;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+rmcjiDtHte7pyH2CouypInVoxPk2bIRe13spShavPg=;
 b=0+a1jhktPB0iHVRJYoztGLlw2iiZXn11LU8SKssOmq9TDrC5BRoqI6g7mcs6ENUTH4
 QS8AnfSL/2qxHDrNBDIKdysR1TaVdgj7AD1ujpa2VPcEq1Fa6EdgGTl+UiTNaVD06/Gv
 E/zAT0uh5C9MOvefqbbe79tnBgruuYhKOjJlYh937tOrv20CwJjWGL9Kuscb1gwHA4TF
 wqKo5JIbPjdSA/hSwBI92eyVPwe3XRvuUzH6qGpx1OheUdtSJysrqxECthJ00qkeM7Z7
 mklWnkL1C4ajZ6xYFoEwsbHGMOfc9ER1z+hBFPUGnmC5riI96qhI74F4OOegjKuUJcRS
 UBhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgWcoAJafjheS+NHxtWXuVKe43YjBJ6rAEWVqHk3aIGn/Whq8+oEmF54F6iVZMl79YRnDWheGWEJI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9cqbPFjU9zIs07TWXJgL4kdlNvUIJNN+VXo+pywFe7XKbxLE88
 YNn+jmCbNDxTjfHTAklN25rynCv+6Oj4IB+Q8IvR2N1LT0nudKhR9vsNpTieiYlm0uY=
X-Gm-Gg: AZFdTZcpx/garq/Djk3u2/6/ZSlQx0V3ZyIPyhHioPbIDWh+LvO0nAxCInaokQaMk/Y
 M2U4prBEXkrF75tpslk+cpyY7DtyIOTyn0fb9pCEyDUGo1MTB1uboayxpadCI2VDZfhoOulN64w
 Dna2Q9eacqp27IVJjBZSJdxmpynZNuxOZnzr3eDp138u0EPoYsnKllcjXqvXRXS2pLOdlxIGsVn
 c/mJ9drNR3iexIv9+UgjV7KwF+HzMPnTJBSj3MHOPhzcrU9he2Nmrwwlq8Dr8hDefGLrUFRbckQ
 qeaY3lzBcu0vyehLOZIJYUlnhi0UHbFDIPJ8EBFMkRmkODd5L0q4WWH0AXxmnBBv3T/EF7hNfEY
 q3WEhnBK+3kn89jDEhEWZiLOGGBuKuCzSuyX2vj2KFm/UZLpLe+3ZjNVvep5sDa+7odMo41nJmS
 KvwS/m2pZKW4m0+ccZ/J1fuLwoMBnZr70rhIL3Cjmt2v4mHvwqqiHmoKEcMDxsdszc0bKsjqkY8
 KV9RAn0tLEPMlx3SUE6qou4awnkJSPDm4fY1+k6lfGYJs4ETcuuivJMbyH8EEFkCVcn3I3hMS2i
 q9UhSVhdZLW+vh8Ezty7CZdttS9kYUcd7xFjS5iAWnPwDJ86opLb/+VrTBa6ZAO+FTRm4BYOUL0
 VZcAa7Fc=
X-Received: by 2002:a05:6000:4501:b0:4cb:7c18:892f with SMTP id
 ffacd0b85a97d-4cb7c188eecmr8002908f8f.15.1796293614458; 
 Thu, 03 Dec 2026 02:26:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm83820694f8f.3.2026.12.03.02.26.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:26:54 -0800 (PST)
Message-ID: <16a3cff1-d0e7-4d41-8131-6a389262c955@linaro.org>
Date: Thu, 3 Dec 2026 11:26:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/5] drm/panel: s6e88a0-ams452ef01: move display off to
 disable callback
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
 <20261129130026.581466-5-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129130026.581466-5-vlwwwwww@gmail.com>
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
> Currently the driver has no .disable callback and only sends
> MIPI_DCS_SET_DISPLAY_OFF in unprepare(), after the DSI host has already
> stopped the video stream. Because this is a video-mode AMOLED panel
> without internal frame memory, leaving display-on active after video
> stops produces ~160 ms of visible noise/stripes on every screen blank.
> 
> Add a .disable callback that sends display-off and waits 35 ms while
> the video stream is still active, keeping sleep-in in unprepare().
> Tested on Samsung Galaxy A3 (SM-A300F).
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>   .../drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 16 ++++++++++++++--
>   1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> index a4063a5af..43502a3ea 100644
> --- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> +++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
> @@ -82,8 +82,6 @@ static void s6e88a0_ams452ef01_off(struct s6e88a0_ams452ef01 *ctx)
>   
>   	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
>   
> -	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> -	mipi_dsi_msleep(&dsi_ctx, 35);
>   	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
>   	mipi_dsi_msleep(&dsi_ctx, 120);
>   }
> @@ -110,6 +108,19 @@ static int s6e88a0_ams452ef01_prepare(struct drm_panel *panel)
>   	return 0;
>   }
>   
> +/* Blank the panel while the video stream still runs, it shows noise without */
> +static int s6e88a0_ams452ef01_disable(struct drm_panel *panel)
> +{
> +	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
> +	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
> +
> +	ctx->dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
> +	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
> +	mipi_dsi_msleep(&dsi_ctx, 35);
> +
> +	return dsi_ctx.accum_err;
> +}
> +
>   static int s6e88a0_ams452ef01_unprepare(struct drm_panel *panel)
>   {
>   	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
> @@ -156,6 +167,7 @@ static int s6e88a0_ams452ef01_get_modes(struct drm_panel *panel,
>   }
>   
>   static const struct drm_panel_funcs s6e88a0_ams452ef01_panel_funcs = {
> +	.disable = s6e88a0_ams452ef01_disable,
>   	.unprepare = s6e88a0_ams452ef01_unprepare,
>   	.prepare = s6e88a0_ams452ef01_prepare,
>   	.get_modes = s6e88a0_ams452ef01_get_modes,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
