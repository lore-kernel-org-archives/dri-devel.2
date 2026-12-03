Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED004606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F7JSNOpC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5ACA4112B45;
	Thu,  3 Dec 2026 19:33:38 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 902E6112B41
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:33:31 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so182383f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326410; x=1796931210; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4n49K1U3TFJPrE4vrh2twLhBtj7Fg1cB4NCLWrpNVgU=;
 b=F7JSNOpC8E401qJB7584LnE4ktXQZa56NRYws14Yu236G+VqeGt2KznpCeBFcnuFEX
 Ol8I5EIKNZG910pDSCInQRnTCqMVgrGFtDqu34xDs94AEbwnsY/XM5EBwa6Www150Grf
 QJDY3bW45jTISxJ21abWmwsIYLdPQ9zhOfnAOLmXlJnHlJBkF9mHG97NvBEVt9tidaYw
 57vQZtACFgY7zYGQkUTLg0i2EueLIuZ9ptd4WBZBmTbyaDI9D4GedywJj70B3CzXMKgC
 Wq7tjLUh4BX9YjQKHiytSXkhJqlgOt1ZD3Ifr6tCLwAkjOWsoMlKO9a0FHYQCnkcrLn1
 DAzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326410; x=1796931210;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4n49K1U3TFJPrE4vrh2twLhBtj7Fg1cB4NCLWrpNVgU=;
 b=uJU2VyAU4GjruXyYRn7YRAKXNDZ2G4m2fWfZ9G8sYX5Squ5AuyI8H+OVUelmzWJgWt
 PTfq3S0U+Xw7udApvv/FWI5C90Bmf+9eJfnINDLyK7Oh/ETVvZeSdCWHgjRJrckUzm9K
 zTI7x0qqmJPpbUInZ+fni21S30ByFz415g4362APoAZ6GOU0g9mEWLukYcv1vYi9776h
 p9LrryaGwNly6T5xuome1LBxXTYKEhRef7NvXbkaxIuX5cUG6pvIoYRR5bXzLfHHdrTG
 HY4jbyccOfKmE+0fIv+ZwKbd6gdQQsaW4IwDmOOsxlz1g082+73/w5FgN3lMcQDmsFJ2
 TUzQ==
X-Gm-Message-State: APuU4Z+HS38UJfsaCfyQ6XZdhgAsedKfnOiU3GdJifVRF2bTm1CoU0bx
 z7fnLi9hV4veShd8GpkcDswt9Pg+tSUFkZlfWfxxo3Tpfng3RrhfFmuex1vBDjOUO9U=
X-Gm-Gg: AZFdTZf6k2viq1EnuqZiHGLSGEeslafzpOZ6+q97/aReDKAupBj0GRq9D89RJ3mZoQT
 IBWDyxwtAdGWeFwGPrrncbyVHilpXAF1sAyt6AWA6Zsc6WlFd2cgW2shZhuOhL1qttOycFlJGQG
 qAEJ4AcA2OgXGgcIi4LxUqe3U05W6eTHVzs5BYUH8VMvBzXqCnZWsUhgbn/DNs3IFBGXXgM81Hh
 30r2QN5jKJ/ND1AqlW0+fq3acbBvwLQMMDmr/Xlc6jrdZgLV5CwCR1Ni0SYLajpeLJKxj9LdvmN
 od9wZApWl9WqKFRfDSQ4DP0LWkoanwvEmOrTiFfSWfj93lZAIPkxAGFyngP0NrPlHjMROpe56E6
 yhwmzkbsVj/1he9wV4/Fcdjs+o3I03EPTGkdRMW8MKJNFBrVjgnBf4u0h0coGK1f5P2vWicPjGY
 19OfNr2XKd+nE/qtDFloeOfjWmP9/tKPJ42Ariv0EsmVLaMAEnolVL7V7lo3JhgxfXdxk7OfB9a
 GGVlPU5R6sLpPe9oZjWBK03FJ06JRFyPMi3lSuPQVjSjrOCoP//B45oiGwIYqV41/Te7f29OmAV
 71EDEmHNHHd2wC8cMxQkpE0Wiw+a63W18CWwiNuNCxIdh+pbFRyphlVBVy4b4j5sdF12pNWgHPU
 vun209h7/
X-Received: by 2002:a05:6000:29d3:b0:4a5:4367:dc84 with SMTP id
 ffacd0b85a97d-4abb400bcd6mr57837814f8f.18.1796326409781; 
 Thu, 03 Dec 2026 11:33:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737db151sm892299f8f.34.2026.12.03.11.33.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:33:29 -0800 (PST)
Message-ID: <605cc69b-52e3-42be-8182-20347728ad0f@linaro.org>
Date: Thu, 3 Dec 2026 20:33:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 7/9] drm/meson: serialize OSD state updates with the IRQ
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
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

On 12/3/26 20:21, Guillaume La Roque wrote:
> Use event_lock when the IRQ consumes the cached OSD state and when atomic
> flush publishes the commit flags, matching the lock held by plane update.
> 
> Clear the cached enable state under the same lock before disabling the
> primary hardware. This prevents the IRQ from programming it during
> teardown and prepares the shared state handling for a second OSD.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
>   drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
>   2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 71efaa58c183..70acb034b812 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
>   	DRM_DEBUG_DRIVER("\n");
>   
>   	drm_crtc_vblank_off(crtc);
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].enabled = false;
>   	priv->viu.osd[0].commit = false;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	priv->viu.vd1_enabled = false;
>   	priv->viu.vd1_commit = false;
> @@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
>   	DRM_DEBUG_DRIVER("\n");
>   
>   	drm_crtc_vblank_off(crtc);
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].enabled = false;
>   	priv->viu.osd[0].commit = false;
>   
> @@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>   	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
>   			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
>   			    priv->io_base + _REG(VPP_MISC));
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	if (crtc->state->event && !crtc->state->active) {
>   		spin_lock_irq(&crtc->dev->event_lock);
> @@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].commit = true;
>   	priv->viu.vd1_commit = true;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   }
>   
>   static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
> @@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
>   	unsigned long flags;
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
> +
>   	/* Update the OSD registers */
>   	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
>   		meson_crtc_flush_osd(priv, 0);
> @@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   		priv->viu.osd[0].commit = false;
>   	}
>   
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> +
>   	/* Update the VD1 registers */
>   	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
>   
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 4d8580263d36..ea198582ebbc 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -413,6 +413,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   {
>   	struct meson_plane *meson_plane = to_meson_plane(plane);
>   	struct meson_drm *priv = meson_plane->priv;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
> +	meson_plane->enabled = false;
> +	priv->viu.osd[meson_plane->index].enabled = false;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	if (priv->afbcd.ops) {
>   		priv->afbcd.ops->reset(priv);
> @@ -426,9 +432,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   	else
>   		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
>   				    priv->io_base + _REG(VPP_MISC));
> -
> -	meson_plane->enabled = false;
> -	priv->viu.osd[meson_plane->index].enabled = false;
>   }
>   
>   static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
