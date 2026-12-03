Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8B3606A330
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ed0WlXea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 930C310E4E1;
	Thu,  3 Dec 2026 10:24:49 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BB9510E5DD
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:24:43 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso99679155e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796293482; x=1796898282; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XpZfNXdjWbQGgkQ4m1JJl9Fu+1oSLyHjaa5y8Mh6LQI=;
 b=Ed0WlXeaj//nfVY/MbbMbEqh+dHFMl7B5NlGsZGhUaQZCyvEu1zHOOvTAbb9UnWgmM
 ZL6GtUoCTD0L80U+M3LK+fUIwgxMzKfuPxZtIpbW+158/sWjDrxnNlW81hJxkiAQHZvw
 raCN/GDN3QiLOeGCEjn/lCPBjp6fCT6QpOV270n/4q6/W8n8oyH1TnjL5Xhbwe5lQ/hD
 Z3+QEa9XCsZZCWKKwFSL2sKRX5SqNH6uAz8WyRdrYelK0l8nvmMXsUTcf13lR78+G3cs
 tdoJK9MVq0cYIUYof+ZTuUgNa7e5HW+MRr91S7wcD2u9TY3AmC/Ej8no7sH45YhDPCTb
 YSBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293482; x=1796898282;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XpZfNXdjWbQGgkQ4m1JJl9Fu+1oSLyHjaa5y8Mh6LQI=;
 b=A7xxeD/IXptTxuiGuHpXANfsZ1YgTAVggQKxw43xzABh9/2rqQyfa8R7TCn/1W+yxE
 QIXO59YdTxIXtoSORmut+Pv9EOgzzY/QAQVKbA720utKcoxEGbG3sr/XeBosKB3C48ge
 H3FCIrpkEKo4YP92DJmb0JquhiaAuFIXLVEthjxqP002Ag96MUW/kkhMLkWsS/YmvRcZ
 na4XCmyUZfyAMGWDIHiZ22fh48+fqjg1TVWnQ1eXuPw+CLQcWb1HVy2NKrcchlCfrcM1
 W9FMSk/z7uCUc0BfqUYyNEm1Wg2wX6mRP5NMG/roo4NT6/N9D9RCsze4gTlItINlTfYx
 dJUw==
X-Forwarded-Encrypted: i=1;
 AL+hErF68MuiX540BZbGln+4XU2cCV2B1q2ag3LYu6doFGCJc5FXTNtAlFfsB0LUOVm1icrhf6MvC/fBMCo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8pgKBF9jYUPcNlEcxNbM3d1rgE4cxlmF8u0mk8vRRz56MI6wQb
 MopGXb17VzvyWn2KAgxaSGt12VyiA8+0Tps2c+lECz7CU2PT7u9WLqS4cuxOZeAz2ak=
X-Gm-Gg: AZFdTZd56JJ6LiKsmf68ExrMAEndvmk2/X+lMyxCV/j3nJxNxvEelaDMy1h87OHmhMY
 WlAm+KVF5vcFqN9+rPXnqLZUK7SQo3KM0270DatQqMIaxif/EvDWbTXZ0ZroyWyo/d+5mD302GU
 X61kSx/KE5jhzTzwzbUm5/+Lmrh27gltDxngdlIo0hBapAjBPv615mVVL9uOqRzzbrGNYJr87hJ
 t8kgr/5nbVvRUCp7SsQKgkNOCvK13QHWIBTfvnfKwpQzKmy2rTnMEYXfarBQSQVB5NhJVPt9YxX
 axwma51qe70g3W4/1LBrDjpqIFgTzl+0cXBp9YTbPVZc4J6Qmo9Q5u32dXkmd5hrPQmsXxM3Bd+
 NudHL3lzwjQbEs+vINTi/s0oGJ0K8AJ1GiPpoE8H5U6RMbqac1z7jK0bMC0Dr7qqC52nwTSveOc
 lBHnpH+0dnypb5WhA+ASEC8aOJa0jzi8YmqI7RvwETD298fldQukLrnvi/Cv2ut0pLh1w4n0Jv8
 gQrHR8shpFZ9NIn1Qt+973q6BK+Q0LHjuBGHRgsTtVHV2tUJBHvzr5rqUDmyWfx0rFASJdkW0Vg
 85OEnBN7Nc4SfjXntg59sE88zFj8AMWxfCfw2vSVgR+jSyv2n6TjaVaIXeADlEjGW5Xj9kZC+CS
 dz/6HP/dW
X-Received: by 2002:a05:600c:19d4:b0:4a1:f377:5c6c with SMTP id
 5b1f17b1804b1-4bb8880ac6amr847320505e9.10.1796293481565; 
 Thu, 03 Dec 2026 02:24:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf685asm86286428f8f.20.2026.12.03.02.24.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 02:24:41 -0800 (PST)
Message-ID: <117cc2e9-41d6-4dbb-a6f5-83ca8797a24c@linaro.org>
Date: Thu, 3 Dec 2026 11:24:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH] drm/panel: chipone-icna35xx: select the DSC helper
To: Pengpeng Hou <hppiscas@163.com>
Cc: jesszhan0024@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261130123707.73098-1-hppiscas@163.com>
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
In-Reply-To: <20261130123707.73098-1-hppiscas@163.com>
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

On 11/30/26 13:37, Pengpeng Hou wrote:
> The ICNA35XX panel initialization sequences call
> drm_dsc_pps_payload_pack(), but DRM_PANEL_CHIPONE_ICNA35XX selects
> only DRM_DISPLAY_HELPER, not its DSC component. The panel fails to
> link if no other driver enables the DSC helper.
> 
> Select DRM_DISPLAY_DSC_HELPER in addition to the existing display
> helper.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: f747473a838e ("drm/panel: Add panel driver for Chipone ICNA35XX based panels")
> Link: https://www.mail-archive.com/dri-devel@lists.freedesktop.org/msg611517.html
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>   drivers/gpu/drm/panel/Kconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
> index 7a520b4..4be87f2 100644
> --- a/drivers/gpu/drm/panel/Kconfig
> +++ b/drivers/gpu/drm/panel/Kconfig
> @@ -122,6 +122,7 @@ config DRM_PANEL_CHIPONE_ICNA35XX
>   	depends on DRM_MIPI_DSI
>   	depends on BACKLIGHT_CLASS_DEVICE
>   	select DRM_DISPLAY_HELPER
> +	select DRM_DISPLAY_DSC_HELPER
>   	help
>   	  Say Y here if you want to enable support for the panels built
>   	  around the Chipone ICNA3512 and ICNA3520 display controllers,
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
