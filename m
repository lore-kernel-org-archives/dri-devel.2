Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC15D606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C2gGBwb2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F81A10FC98;
	Tue,  8 Dec 2026 16:28:42 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B542210FC98
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:28:34 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so5341185e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796747313; x=1797352113; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nTrvZKH/+LtLD4Etha03qe5+mq+tSYbcTHGydjMLKFE=;
 b=C2gGBwb2UvUFO0EH9YgPHY1K31eGe4tql75Lyex80W3SgXsiSaO8Ml/9E3DgztUOwZ
 5foygz5c1ZsOtMM6OIN9yBc8vWSV5xwEqNn7KG2bEFTLF8xWMQmDHK4VWAR9+I1gCUJs
 Dtziled33Xi0kSwfHCNFh2npO7T+zY/Sw2PSTh+LfFEMSgvMf5+uiWuTqFb/JwCJ6vDZ
 xQviybzy//ZZchumKCIy+Y6fCGtsdeSQWm6EklnoqE+HpcFY5c+LOaPaTkSH3Fb58myp
 /CKGj8rS7vwqFvKyRZBsEgjrY4JRXV1OP/LEgVacupobVn3Eimf9FV0PH9uALS36nb3p
 0Xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747313; x=1797352113;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nTrvZKH/+LtLD4Etha03qe5+mq+tSYbcTHGydjMLKFE=;
 b=tFNaWdKyaG+5s71P+w/nszzbgKyE7RbnHpbhQsiNtdbmNHs7cVT/WYPqIoSm+tpJiO
 g46FWKxArsoBcRoljX0qpPHc30Mcqv0rz26lPn6UcNywbRhJi9eqENAYCEr+ycRQjD9Z
 Zv1CBbjnRYF6dkjVf2A2yrIwUkx8joc3FTNjBX8hUhctIIWxDy0o0FNXQLPRUVnDFSlC
 x8LPD7oQE6NnP0dOCcK8it5kUA+xEKsiQf+2+X7vlx2giS5x531Zg+VuSej/DefufURp
 TDRIL4UeJNVKzXAeEf95Wk4TYZcxKE41sFsZTTXWbUskKVfDsCwQjVBKTQx164N3NKcB
 kUpg==
X-Gm-Message-State: APuU4Z+tzjddX8xj5v5s0c6Z+DRELGxQbfv7J+LZ6T0B2+cvT6MYF/7F
 uDL8YkjkKEkRsBPq2NerC2mUpjlu8+93FIVx6OJ6lJuCh5ps1OSAJuaPomuZuEkNgc0=
X-Gm-Gg: AZFdTZfRs4KduTO9qfZiHAiUFf0m8PprxkMuZzMBGfGipdF5xYjT9saJED6hWdVgJSg
 3GLEr4lI5T36YSQ7X6CFuemGcA89nNrpMdUHMtUGt6DU0mcC43iGmMwHJYvmyPXRFHRe3r36UCA
 bf0aZ+YQXqjUNZOvWLcfnomXgkMR11FbZ/x1RW1xQSsTvVqt9NWW/N1QPHsApav0AQJs78b2Wrq
 CXVedKyu5j6944OTfKDWYrgsZ8dDnJasf8+d35sQvbNdZeXAeLgc1WizD1gO5vAnUYF3I65DREZ
 mcPpINq9emkN4smKNrkRTaA46FVN/pnP+NIgrySn5Bh+bg0D3KmHEKBm4d6JNOWBsuhyR4erOKp
 inKm+cq34faAJHaGtJgwuSeWuq73vdaJbbZRWVkdMzV1ReivqxLgkFX8OdMWUpxoCyWPmBU+4td
 kN0rZAg6Sx5C4lVqcpC0h+RMIBpU9FoVj+fKlp6beOoOotb0VWQHUHmXpj1cFTy9m/HqD/MRT3T
 wS33vPoryg+G89UUcHktVkJjkwteZVU6onROQjSAZZ6HGTqBKX47am+VX2UG1Z/0tElc8bx64WW
 /mo/aVUYPx6dIH5Vw8NFa5mHyuYCTiQgjI5MGvqc3PAx7ITDbTE+5aQguH6TBSzpL+d9RxQ8ee2
 f3CeGLjE=
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id
 5b1f17b1804b1-4bbeb8776a6mr280886315e9.11.1796747312806; 
 Tue, 08 Dec 2026 08:28:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5?
 ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc08e0c76esm61381985e9.2.2026.12.08.08.28.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:28:32 -0800 (PST)
Message-ID: <f316cd1b-8968-4a92-ae7f-0c7880d8b4ff@linaro.org>
Date: Tue, 8 Dec 2026 17:28:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: neil.armstrong@linaro.org
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: sashiko-reviews@lists.linux.dev, Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
 <sashiko-outbox-254617@kernel.org>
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
In-Reply-To: <sashiko-outbox-254617@kernel.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 18:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/meson: undocumented core drm_gem_fb_prepare() API bundled in
>    driver fix
> --
> 
> commit d0c351326ae12c7b8da333d5bb09b1cc23ae438d
> Author: Guillaume La Roque <glaroque@baylibre.com>
> 
> drm/meson: honor framebuffer offsets for the primary plane
> 
> This commit adds framebuffer offset handling and alignment checks for the
> Meson primary plane, validates AFBC buffer bounds before registering the
> framebuffer, and programs the superblock-aligned height on G12A.
> 
>> diff --git a/drivers/gpu/drm/drm_gem_framebuffer_helper.c b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>> index 88808e972cc15..4468de3a94604 100644
>> --- a/drivers/gpu/drm/drm_gem_framebuffer_helper.c
>> +++ b/drivers/gpu/drm/drm_gem_framebuffer_helper.c
> 
> [ ... ]
> 
>> -int drm_gem_fb_init_with_funcs(struct drm_device *dev,
>> -			       struct drm_framebuffer *fb,
>> -			       struct drm_file *file,
>> -			       const struct drm_format_info *info,
>> -			       const struct drm_mode_fb_cmd2 *mode_cmd,
>> -			       const struct drm_framebuffer_funcs *funcs)
>> +int drm_gem_fb_prepare(struct drm_device *dev, struct drm_framebuffer *fb,
>> +		       struct drm_file *file, const struct drm_format_info *info,
>> +		       const struct drm_mode_fb_cmd2 *mode_cmd)
> 
> [ ... ]
> 
>> +EXPORT_SYMBOL_GPL(drm_gem_fb_prepare);
> 
> [Severity: Low]
> Should the DRM core helper changes be split into a separate prerequisite
> commit?
> 
> This patch is titled as a drm/meson fix with Fixes: bbbe775ec5b5 ("drm: Add
> support for Amlogic Meson Graphic Controller"), yet it exports the new
> drm_gem_fb_prepare() helper and changes drm_gem_fb_afbc_init() preconditions
> without mentioning either in the changelog.
> 
> Bundling a new exported DRM core API into a driver fix reduces core review
> visibility and complicates stable backports.
> 
> Also, meson_fb_create() checks afbc->offset + afbc->afbc_size locally rather
> than handling afbc_fb->offset in drm_gem_fb_afbc_init().  A prerequisite
> drm/gem-fb-helper commit could add drm_gem_fb_prepare() and that offset check,
> keeping the drm/meson fix self-contained.
> 

Send a followup patchset introducing a common helper.

Neil
