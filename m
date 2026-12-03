Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BAF60A3808
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DA7jVrxx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 451A8112B71;
	Thu,  3 Dec 2026 19:38:36 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6D3710E533
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:38:29 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so1025955e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326708; x=1796931508; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K7S+h4FnnCCA+O6dhFxA7ssjqo5kc3GFoMsw60odNjc=;
 b=DA7jVrxxPertv1i40kL5mJ32UJ11sQr7+yqWnb5oAHRQBROB2+mSkg9Zs0SeQm1mTF
 iGunKw4uYFwawGM4v+xcmVL3P7c0aNHCBXeO3GwejTppNid7xP5crE1mmZW4+u+dWtXw
 +r1JDgWjG2nQ/HoeH1O/JFLKZ51pBWJM9QupPA78EFFXpM8gFgZNeY900zfrhindhByO
 EscASfiN9ztw+ONx6eZi/CsrcnaCYh2egtBvv7HtEWoMzuheq5TAUqTafBQ/SiUVNY16
 C03grca+RYCCPHAvoE0tq+BGlNu2YHw+O8GxkOBXN0NRCzM25UrwUKyze/DBqN3/bPBT
 sCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326708; x=1796931508;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=K7S+h4FnnCCA+O6dhFxA7ssjqo5kc3GFoMsw60odNjc=;
 b=FlQUFQBLRhJqX0fkN9dvxtYbaqegKWGxqx7kHiAmDK5CWbW88Vy+B9ez7fpdlILPco
 rYFBr1O+EStpzHNcKeqKNJ7mCciVZaAYGPgzlJ/x4OiwtEKt/DHc5f0lXHqXBtvtgMNS
 sxxLMj5qw5of2jo4cUo6hX5zhZj4LzJ4Mr0phj42IVLrfC3SRo6JFY2Ih17Ti5uHH3Fe
 BsfUkUoaYpigMKnQtEUuJoOZgTBFnSEgSOFPhe2RytaD/hLcjEYoad60qNVAhW325nxe
 U0Po50fWQicHrtRa1RHsUyTLum4834usju0FgQShGz0SwaD6W2zbrefQ3MP9p7VlpMtn
 2ogg==
X-Gm-Message-State: APuU4Z90kY5gNiCjsQNemD1r8k12WqRkJtPGP53U5wERHWUJ5n9NByIh
 uzRC//BgxJscujB6oUqQtDKfh7lSjH6FzNzigXEFg31rXgt21dV4c6Nd4gnsqHSjizg=
X-Gm-Gg: AZFdTZdiqf4YlFJU+5UYEuWQxkl/cLDRA+NBjzn4LFZQynGoQF/PSIzESoUdxFqljjx
 8cs1PKvq359/T5qbS9t3TxbCZFBlssfNGBAdtAGcQEYC1rPuctMJ/tw5zLSBshz4ZoqOR7xM64L
 Zjvlvk/S/BP2yYBwFd+lgVH/ZS1nB6leQUBbBxlesYDFiucG3hU5ynThRMGMJB5mtHrEAlHepoT
 Jb8ZJ6FHcdaG2I5czUtGuLtVJlEYvSKq8rQiLUX1VO4F3a/IqgF7LmnrrPWhosqRcDytNKLN+NT
 4uGIIOHtkUj7BKjNqwc6Zk13qIK3RauTD7hyHZxlRIPpZVwl74rvRa5YAHbSwHQirzp+nejJH6P
 w6uQYx64cbB8dyMlw8WQ2VAHi96raTBOOlWmtmPjUpdu+IQ/0mGR0pgL7Ro9Mf9X6T6Yh0mTM2f
 Sk57OiGW9JW6nd8gh69fG6RgTnsF18qXXGjv6Cj0B5ySXvczbLe97IusQs/hwkLMvrWlGx3SUJ5
 5UxIFxvjZXi0/dfUuCrLGGV4Cp1mpup0DHuxy1ngI+W+G3wbHE9pGufDcv+f5/nOA8jU7/Pcrrq
 AXOshdtG4x0PcUOnsXEKr0lrmWQ0f2xUbFU6JceMOc7brb7mGg53HOooFP0gOBkkrO05qg+s6qc
 kVlZnuKF/L61sYyx0FWu0rHi027Zo3Q==
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id
 5b1f17b1804b1-4bb88826937mr840074985e9.9.1796326707926; 
 Thu, 03 Dec 2026 11:38:27 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea0a642asm214885e9.0.2026.12.03.11.38.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:38:27 -0800 (PST)
Message-ID: <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Date: Thu, 3 Dec 2026 20:38:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:21, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
> (1000,600) was checked against a border drawn by the primary plane.
> 
> Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.
> 
> Based on v7.4-rc4. Built for arm64 with Clang and W=1.
> 
> ---
> Changes in v2:
> - Address Neil's comments and add his Reviewed-by tags.
> - Keep the AFBC preparation in the OSD2 patch.
> - Lock the legacy CRTC disable path against the IRQ.
> - Split out the OSD1 pending-update fix, which also applies to older SoCs.
> - Bypass the OSD2 RGB-to-YUV matrix on DSI.
> - Flush OSD2 only when its plane is part of the atomic commit.
> - Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
> - Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com
> 
> ---
> Guillaume La Roque (9):
>        drm/meson: honor framebuffer offsets for the primary plane
>        drm/meson: isolate primary plane scaler setup
>        drm/meson: keep RGB scanout state per OSD
>        drm/meson: parameterize the G12A OSD color matrix setup
>        drm/meson: handle primary plane zpos allocation failure
>        drm/meson: select RGB plane registers by OSD index
>        drm/meson: serialize OSD state updates with the IRQ
>        drm/meson: clear pending primary updates while disabled
>        drm/meson: add a linear RGB overlay on G12A OSD2
> 
>   drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
>   drivers/gpu/drm/meson/meson_drv.c         |  25 +-
>   drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
>   drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
>   drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
>   drivers/gpu/drm/meson/meson_plane.c       | 409 +++++++++++++++++++-----------
>   drivers/gpu/drm/meson/meson_plane.h       |   2 +-
>   drivers/gpu/drm/meson/meson_registers.h   |   5 +
>   drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
>   9 files changed, 481 insertions(+), 238 deletions(-)
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> change-id: 20261124-meson-g12a-osd2-24b18a3c10c8
> 
> Best regards,
> --
> Guillaume La Roque <glaroque@baylibre.com>

Please rebase on drm-misc-next

Neil
