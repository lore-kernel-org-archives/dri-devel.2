Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DF7606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uUBvwIAF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE70A10F62F;
	Tue,  1 Dec 2026 08:26:46 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DF5910F62F
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:26:40 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so117827025e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 00:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796113599; x=1796718399; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ysRKuMElvL7/Gn0HRVCGBigKJq12Q3LCyXs8QCOicnM=;
 b=uUBvwIAFO9pRPk0qpNMocCyY5cn2p1N7wa1RA07U9Vx87Es9FeOUQTWb5GEf7yOEpp
 SiYten+9aUKqHVIazYu06pYkkqtdui3cOLKTuAzAeQasVkkZhKTUFj01pZgOBcFTgegJ
 oggUgZ6amr0K5dK5JV8cxOZQrhQbfGpBolDRy/ZPs/ajrUi7vZvXUQMDeM6j7Nox6eqp
 m1QI5qUKT/K5wdxLMWlkqa9xlF9P5suJjUKG2KwVOxu7eTvX74h+l2HQe+ljsLjpxaqa
 kkFfQDok8mlR6WpXOXMm3iqRIXtriPttz7RezXsOS6j84d3psS9csopmfqy/gFNCJCLm
 oSfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796113599; x=1796718399;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ysRKuMElvL7/Gn0HRVCGBigKJq12Q3LCyXs8QCOicnM=;
 b=pV3jSwr5UcVOWQ4ZhuN4L/RB3fw6cNm8TUyJAuR4ofRhJeh3kDQOTrpK+ZJoMwiU61
 MaYgOm+i/+piY7TE3abJo8zKx2fLgy/M05N8k+dKHgnUs0A6IoLWpdvP7nKVZxrOuljj
 iySA/5JFPVLP4QNCnO0M85PEiFQ2/3wH/ZnNFzdQT5lIVnoSGaUEJXYk04IitiFX1yFF
 IAXy0CMi0mJvkX/BomJfMggpwdqTWw4bBEtm/FwuTK9JDwLvyXoNdrUilciAHlLGwkkJ
 atSYK1UZ/Knvh52TkAs7qTn9FwT+rGPeSLIHpThDaSaGE3dKtMPzUmL/vME8RFUpZATu
 ZpNg==
X-Gm-Message-State: APuU4Z+ZMgASyKSSZVnoBj4hv5dDaqt759QT66xGkgRB/gkKRVzs39lo
 q1Us2CpUx3fUiMFxMCD3YP3IvrSotS+5cu1Um66HyrVhhbIKrvFM1L0fLUNpylxfERI=
X-Gm-Gg: AZFdTZfz1TKH3HiIWS4TYXVQ3PcUzZvy3dKbqVMxFYYXHjr71NnKono1rGAw01qN9Hb
 Mdb5ir+WBTCWGFBmqjcqgNChx/wpmtDfbmJxEzriDx15ppvmZBPZbLs0I71h5IaSahc8UGl1ak8
 vk8M/L3fLDlC7eVNAbXtPIuPT1UOukN/hnuXvDqerPQneZ2ygcUCG0pfWILXWUQhJegI4OCJFnC
 t3JQ0nNUXJhtKAhY5meLyrd5vEPeNCafyPTOQf5Q208vNcVBD6kyMd0BIreCbxXiteMOqZMsAIY
 xFpZlTTMhaUzLGnxOJZRfoZN59fdm/CqgyJFzpreD5+E9NRt2Wp7Wxv2BAf75VfZZc5fn3342W8
 y7YPAFEehNlbn4e2cOwj0ULpKEXyg/ZipoyPBuo9lo7eA+mfSwszUSHVlEwKceTyX4KzM53LTRW
 mJWlavQIP7DlQ3q31DqyYYYVzUPO1/7IeNqC0LMmen/pGQx7mwZ/3PVmkvETBBfRZeGYc8pl5FP
 ZrOSUNAAmknrEt5cxnVd5NhcxMsDukkKj3EDEKXc1vPuvfBsTeXhB1ZmaIBt1FYsrcSZhdouHS1
 9QioHG1VW4LBfA2d48adVtVp2anhq1HZyyoz3coXEmv7fFsrbZbqCJeROIdEjFry6g/lUltUxW9
 eyUpyNdY=
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id
 5b1f17b1804b1-4bb8e958ce4mr533759945e9.23.1796113598711; 
 Tue, 01 Dec 2026 00:26:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8?
 ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9066f6e6sm510798905e9.3.2026.12.01.00.26.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 00:26:38 -0800 (PST)
Message-ID: <39ecfb60-c790-4bbc-a45e-65035e8e8a0d@linaro.org>
Date: Tue, 1 Dec 2026 09:26:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 5/8] drm/meson: handle primary plane zpos allocation
 failure
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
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
> Return the allocation error and clean up the primary plane if its zpos
> property cannot be created. Otherwise probe succeeds without the property
> that describes the plane's fixed stacking order.
> 
> Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 3c73fd678fb2..1c65aedd3926 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -575,7 +575,11 @@ int meson_plane_create(struct meson_drm *priv)
>   	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
>   
>   	/* For now, OSD Primary plane is always on the front */
> -	drm_plane_create_zpos_immutable_property(plane, 1);
> +	ret = drm_plane_create_zpos_immutable_property(plane, 1);
> +	if (ret) {
> +		drm_plane_cleanup(plane);
> +		return ret;
> +	}
>   
>   	priv->primary_plane = plane;
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
