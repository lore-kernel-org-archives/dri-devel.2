Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C4A60A3825
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FPuAS7bC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA6AA10EB20;
	Thu,  3 Dec 2026 19:33:01 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B42E610EB20
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:32:54 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso1079625e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326373; x=1796931173; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OvfaTUQDlNSpEe9OHUbU5660WWSEhJDT5A6YXKsLFAM=;
 b=FPuAS7bC7kKjmCaEIpxa0lsshMo7ErIzl05NF+uW5kfKMqTn9wIaf4r8xa1bzS4yqs
 P6hyOeTGo6TfS/txWqHOtlIuFDOPE2omtcWgXgm60PKI239qhS2Ev4cPkanKU7Yi4ebA
 8tNkAZYemCgKJTEYyBC8dwh8lSUKjaYQVrdxAd2I8bzSh5VCjY3bAjjJsPfKs8KTnQz4
 dQbD/jj1z8P9hD8wbseyxbs5TD89rcZte2yCDiSCXX+TanCQ773WMxPWL5v5o1tf39J+
 zC1Br12fmUp4TQA8tsW2slt7MkDZo+XWeQBrm/irOE8tYH9oN4ixEqCkjRzssJPxaOis
 ZNBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326373; x=1796931173;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OvfaTUQDlNSpEe9OHUbU5660WWSEhJDT5A6YXKsLFAM=;
 b=iZLv60bVRv04hgrYiMI/5WZaXB23C2hCGiHheH2aAOVKqH2p+QqzCnhK3M46VUkdiy
 F2lDZgfSSLgp+ZDh0lxO2XhqzelcwPtne/Y5a/NElxWKHYoRJE5y7YstZFzWXm1oOMKo
 KzPj41lDodmtkjD/WSeLwOFsU0fypZFIQBR1xAp/2Pecdge0LTKybkuXz4vFlclOa7Ei
 g5kZNxH0xIO/it09OnLuJRvrxL/P0W9zSKe1JeYUBw9rZu3IY+b4qPha70mFnlHpvsj9
 Ljs/qJgpG7xFIaJtOlUE0V0DDDXAcQp/t4BRUZukpFOlOaSVObgQOT7WUtB+scUDmZ6h
 eOnQ==
X-Gm-Message-State: APuU4Z+sZ5BmBbOOtHj+4EOZjnHkh2YJYpcqUS73mMtSv/LBp+DuUvqW
 Yah+dG51y/6EOaiAt7VBybrUWLhWMSNNt9tzAPpbVig/Oe5EDmTqcXIMNHYq2UXxxE0=
X-Gm-Gg: AZFdTZfjkrN6PQjuVWm/AsA04wyBpVPO/+AhB1M+CwVMNsY3+l6jOfOthJIk4r9Bjgr
 k5qAV3dLHy/aj7LINorrpbiP/UBHfoIMWW0CrHR3yc9TDCfs2GYQQ2LwxCJDV0S950LGSsZAg5f
 IYcH2Qf/gxpwrW3h47DMdkyQZBOOcAlpKbKcHQZ5t70VrvMTRedZ/eA5ts6cszZ6CkaHE6X8tps
 +Z1HYCk+9Tnbg5RFneD9lRw7uLaAuFOxSmpPl7NjHKcdm7KeO2xeT4tMIki1JaCKJeOzx6KXw6e
 jbj/AspX3ktWSkV5q3wfp2m46AnybpsQugnq5IfRCUOk9gxCVkLaU/2WyaOlrDST1Hi4DJ1EDLK
 GKr9dxzOa7R1NMRzb13IpZKpGZ+2WCAN/VgSLClwUeQC6RbF/RD5vBDINUrPJmrAriJoD+FWuU+
 CN8J7MGRewdwe/XIFZQ8aOOm8q8TqVmo9pmmvZPq6r/ea8KDwbbbkKirMHFTk+j59cwXn/oVXc9
 USJA7C62CylP8ufBGPWKA/M/kNQiunL/G4D3znXqnhjP4tQVorkpDcme8MDeB7Fxd2L59g+hjpD
 siWEz2trF4Cy2y75VVYhQJdfddStt4Kud/JWe+bvFWxQa+yqbMEF1Q7jO7LkyCBlAbysWY+WDRu
 L/r81srKQ
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id
 5b1f17b1804b1-4bb887c994cmr828828885e9.2.1796326372933; 
 Thu, 03 Dec 2026 11:32:52 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm104965125e9.6.2026.12.03.11.32.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:32:52 -0800 (PST)
Message-ID: <88a6b5a1-641f-4864-a851-30547301b517@linaro.org>
Date: Thu, 3 Dec 2026 20:32:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 3/9] drm/meson: keep RGB scanout state per OSD
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-3-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-3-8a4a57d32e20@baylibre.com>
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
> Group the register cache and framebuffer parameters per RGB plane. Keep
> the primary scaler and AFBC controls separate so each OSD can own its
> scanout state.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c      | 58 ++++++++++++++--------------
>   drivers/gpu/drm/meson/meson_drv.c       |  6 +--
>   drivers/gpu/drm/meson/meson_drv.h       | 42 +++++++++++++-------
>   drivers/gpu/drm/meson/meson_osd_afbcd.c | 36 ++++++++---------
>   drivers/gpu/drm/meson/meson_plane.c     | 68 ++++++++++++++++-----------------
>   drivers/gpu/drm/meson/meson_viu.c       |  4 +-
>   6 files changed, 113 insertions(+), 101 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index d1317ddcdfab..27a10508c56e 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -155,8 +155,8 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>   
>   	drm_crtc_vblank_off(crtc);
>   
> -	priv->viu.osd1_enabled = false;
> -	priv->viu.osd1_commit = false;
> +	priv->viu.osd[0].enabled = false;
> +	priv->viu.osd[0].commit = false;
>   
>   	priv->viu.vd1_enabled = false;
>   	priv->viu.vd1_commit = false;
> @@ -180,8 +180,8 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>   
>   	drm_crtc_vblank_off(crtc);
>   
> -	priv->viu.osd1_enabled = false;
> -	priv->viu.osd1_commit = false;
> +	priv->viu.osd[0].enabled = false;
> +	priv->viu.osd[0].commit = false;
>   
>   	priv->viu.vd1_enabled = false;
>   	priv->viu.vd1_commit = false;
> @@ -222,7 +222,7 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
>   
> -	priv->viu.osd1_commit = true;
> +	priv->viu.osd[0].commit = true;
>   	priv->viu.vd1_commit = true;
>   }
>   
> @@ -268,16 +268,16 @@ static void meson_crtc_g12a_enable_osd1_afbc(struct meson_drm *priv)
>   
>   static void meson_g12a_crtc_enable_osd1(struct meson_drm *priv)
>   {
> -	writel_relaxed(priv->viu.osd_blend_din0_scope_h,
> +	writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
>   		       priv->io_base +
>   		       _REG(VIU_OSD_BLEND_DIN0_SCOPE_H));
> -	writel_relaxed(priv->viu.osd_blend_din0_scope_v,
> +	writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
>   		       priv->io_base +
>   		       _REG(VIU_OSD_BLEND_DIN0_SCOPE_V));
> -	writel_relaxed(priv->viu.osb_blend0_size,
> +	writel_relaxed(priv->viu.osd[0].blend_size,
>   		       priv->io_base +
>   		       _REG(VIU_OSD_BLEND_BLEND0_SIZE));
> -	writel_relaxed(priv->viu.osb_blend1_size,
> +	writel_relaxed(priv->viu.osd[0].blend_size,
>   		       priv->io_base +
>   		       _REG(VIU_OSD_BLEND_BLEND1_SIZE));
>   	writel_bits_relaxed(3 << 8, 3 << 8,
> @@ -316,21 +316,21 @@ void meson_crtc_irq(struct meson_drm *priv)
>   	unsigned long flags;
>   
>   	/* Update the OSD registers */
> -	if (priv->viu.osd1_enabled && priv->viu.osd1_commit) {
> -		writel_relaxed(priv->viu.osd1_ctrl_stat,
> -				priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
> -		writel_relaxed(priv->viu.osd1_ctrl_stat2,
> -				priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
> -		writel_relaxed(priv->viu.osd1_blk0_cfg[0],
> -				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
> -		writel_relaxed(priv->viu.osd1_blk0_cfg[1],
> -				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
> -		writel_relaxed(priv->viu.osd1_blk0_cfg[2],
> -				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
> -		writel_relaxed(priv->viu.osd1_blk0_cfg[3],
> -				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
> -		writel_relaxed(priv->viu.osd1_blk0_cfg[4],
> -				priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
> +	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
> +		writel_relaxed(priv->viu.osd[0].ctrl_stat,
> +			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
> +		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
> +			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
> +		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
> +			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
> +		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
> +			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
> +		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
> +			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
> +		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
> +			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
> +		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
> +			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
>   
>   		if (priv->viu.osd1_afbcd) {
>   			if (meson_crtc->enable_osd1_afbc)
> @@ -367,10 +367,10 @@ void meson_crtc_irq(struct meson_drm *priv)
>   				priv->io_base + _REG(VPP_OSD_VSC_CTRL0));
>   
>   		if (!priv->viu.osd1_afbcd)
> -			meson_canvas_config(priv->canvas, priv->canvas_id_osd1,
> -					    priv->viu.osd1_addr,
> -					    priv->viu.osd1_stride,
> -					    priv->viu.osd1_height,
> +			meson_canvas_config(priv->canvas, priv->canvas_id_osd[0],
> +					    priv->viu.osd[0].addr,
> +					    priv->viu.osd[0].stride,
> +					    priv->viu.osd[0].height,
>   					    MESON_CANVAS_WRAP_NONE,
>   					    MESON_CANVAS_BLKMODE_LINEAR, 0);
>   
> @@ -385,7 +385,7 @@ void meson_crtc_irq(struct meson_drm *priv)
>   			meson_crtc->vsync_forced = true;
>   		}
>   
> -		priv->viu.osd1_commit = false;
> +		priv->viu.osd[0].commit = false;
>   	}
>   
>   	/* Update the VD1 registers */
> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
> index 38bf2811d068..94d100d8963c 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c
> @@ -247,7 +247,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
>   		goto free_drm;
>   	}
>   
> -	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd1);
> +	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_osd[0]);
>   	if (ret)
>   		goto free_drm;
>   	ret = meson_canvas_alloc(priv->canvas, &priv->canvas_id_vd1_0);
> @@ -370,7 +370,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
>   free_canvas_vd1_0:
>   	meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
>   free_canvas_osd1:
> -	meson_canvas_free(priv->canvas, priv->canvas_id_osd1);
> +	meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
>   free_drm:
>   	drm_dev_put(drm);
>   
> @@ -395,7 +395,7 @@ static void meson_drv_unbind(struct device *dev)
>   	struct drm_device *drm = priv->drm;
>   
>   	if (priv->canvas) {
> -		meson_canvas_free(priv->canvas, priv->canvas_id_osd1);
> +		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
>   		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_0);
>   		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_1);
>   		meson_canvas_free(priv->canvas, priv->canvas_id_vd1_2);
> diff --git a/drivers/gpu/drm/meson/meson_drv.h b/drivers/gpu/drm/meson/meson_drv.h
> index be4b0e4df6e1..77a5c5e792e9 100644
> --- a/drivers/gpu/drm/meson/meson_drv.h
> +++ b/drivers/gpu/drm/meson/meson_drv.h
> @@ -40,6 +40,32 @@ struct meson_drm_soc_limits {
>   	unsigned long long max_hdmi_phy_freq;
>   };
>   
> +/**
> + * struct meson_osd_state - RGB plane registers applied at vblank
> + * @enabled: Whether the plane is visible
> + * @commit: Whether the register cache is ready to be applied
> + * @ctrl_stat: OSD control and global alpha
> + * @ctrl_stat2: Pixel alpha replacement control
> + * @blk0_cfg: Format and source/destination rectangles
> + * @addr: Framebuffer DMA address, including its plane offset
> + * @stride: Framebuffer pitch in bytes
> + * @height: Framebuffer height in pixels
> + * @width: Framebuffer width in pixels
> + * @blend_size: OSD blender input size
> + */
> +struct meson_osd_state {
> +	bool enabled;
> +	bool commit;
> +	u32 ctrl_stat;
> +	u32 ctrl_stat2;
> +	u32 blk0_cfg[5];
> +	u32 addr;
> +	u32 stride;
> +	u32 height;
> +	u32 width;
> +	u32 blend_size;
> +};
> +
>   struct meson_drm {
>   	struct device *dev;
>   	enum vpu_compatible compat;
> @@ -48,7 +74,7 @@ struct meson_drm {
>   	int vsync_irq;
>   
>   	struct meson_canvas *canvas;
> -	u8 canvas_id_osd1;
> +	u8 canvas_id_osd[2];
>   	u8 canvas_id_vd1_0;
>   	u8 canvas_id_vd1_1;
>   	u8 canvas_id_vd1_2;
> @@ -63,19 +89,11 @@ struct meson_drm {
>   
>   	/* Components Data */
>   	struct {
> -		bool osd1_enabled;
> +		struct meson_osd_state osd[2];
>   		bool osd1_interlace;
> -		bool osd1_commit;
>   		bool osd1_afbcd;
> -		uint32_t osd1_ctrl_stat;
> -		uint32_t osd1_ctrl_stat2;
> -		uint32_t osd1_blk0_cfg[5];
>   		uint32_t osd1_blk1_cfg4;
>   		uint32_t osd1_blk2_cfg4;
> -		uint32_t osd1_addr;
> -		uint32_t osd1_stride;
> -		uint32_t osd1_height;
> -		uint32_t osd1_width;
>   		uint32_t osd_sc_ctrl0;
>   		uint32_t osd_sc_i_wh_m1;
>   		uint32_t osd_sc_o_h_start_end;
> @@ -86,10 +104,6 @@ struct meson_drm {
>   		uint32_t osd_sc_h_phase_step;
>   		uint32_t osd_sc_h_ctrl0;
>   		uint32_t osd_sc_v_ctrl0;
> -		uint32_t osd_blend_din0_scope_h;
> -		uint32_t osd_blend_din0_scope_v;
> -		uint32_t osb_blend0_size;
> -		uint32_t osb_blend1_size;
>   
>   		bool vd1_enabled;
>   		bool vd1_commit;
> diff --git a/drivers/gpu/drm/meson/meson_osd_afbcd.c b/drivers/gpu/drm/meson/meson_osd_afbcd.c
> index 0cdbe899402f..8f6e9bb73a30 100644
> --- a/drivers/gpu/drm/meson/meson_osd_afbcd.c
> +++ b/drivers/gpu/drm/meson/meson_osd_afbcd.c
> @@ -133,28 +133,28 @@ static int meson_gxm_afbcd_setup(struct meson_drm *priv)
>   	writel_relaxed(mode, priv->io_base + _REG(OSD1_AFBCD_MODE));
>   
>   	writel_relaxed(FIELD_PREP(OSD1_AFBCD_HREG_VSIZE_IN,
> -				  priv->viu.osd1_width) |
> +				  priv->viu.osd[0].width) |
>   		       FIELD_PREP(OSD1_AFBCD_HREG_HSIZE_IN,
> -				  priv->viu.osd1_height),
> +				  priv->viu.osd[0].height),
>   		       priv->io_base + _REG(OSD1_AFBCD_SIZE_IN));
>   
> -	writel_relaxed(priv->viu.osd1_addr >> 4,
> +	writel_relaxed(priv->viu.osd[0].addr >> 4,
>   		       priv->io_base + _REG(OSD1_AFBCD_HDR_PTR));
> -	writel_relaxed(priv->viu.osd1_addr >> 4,
> +	writel_relaxed(priv->viu.osd[0].addr >> 4,
>   		       priv->io_base + _REG(OSD1_AFBCD_FRAME_PTR));
>   	/* TOFIX: bits 31:24 are not documented, nor the meaning of 0xe4 */
> -	writel_relaxed((0xe4 << 24) | (priv->viu.osd1_addr & 0xffffff),
> +	writel_relaxed((0xe4 << 24) | (priv->viu.osd[0].addr & 0xffffff),
>   		       priv->io_base + _REG(OSD1_AFBCD_CHROMA_PTR));
>   
> -	if (priv->viu.osd1_width <= 128)
> +	if (priv->viu.osd[0].width <= 128)
>   		conv_lbuf_len = 32;
> -	else if (priv->viu.osd1_width <= 256)
> +	else if (priv->viu.osd[0].width <= 256)
>   		conv_lbuf_len = 64;
> -	else if (priv->viu.osd1_width <= 512)
> +	else if (priv->viu.osd[0].width <= 512)
>   		conv_lbuf_len = 128;
> -	else if (priv->viu.osd1_width <= 1024)
> +	else if (priv->viu.osd[0].width <= 1024)
>   		conv_lbuf_len = 256;
> -	else if (priv->viu.osd1_width <= 2048)
> +	else if (priv->viu.osd[0].width <= 2048)
>   		conv_lbuf_len = 512;
>   	else
>   		conv_lbuf_len = 1024;
> @@ -164,12 +164,12 @@ static int meson_gxm_afbcd_setup(struct meson_drm *priv)
>   
>   	writel_relaxed(FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_BGN_H, 0) |
>   		       FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_END_H,
> -				  priv->viu.osd1_width - 1),
> +				  priv->viu.osd[0].width - 1),
>   		       priv->io_base + _REG(OSD1_AFBCD_PIXEL_HSCOPE));
>   
>   	writel_relaxed(FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_BGN_V, 0) |
>   		       FIELD_PREP(OSD1_AFBCD_DEC_PIXEL_END_V,
> -				  priv->viu.osd1_height - 1),
> +				  priv->viu.osd[0].height - 1),
>   		       priv->io_base + _REG(OSD1_AFBCD_PIXEL_VSCOPE));
>   
>   	return 0;
> @@ -359,23 +359,23 @@ static int meson_g12a_afbcd_setup(struct meson_drm *priv)
>   	meson_rdma_writel_sync(priv, format,
>   			       VPU_MAFBC_FORMAT_SPECIFIER_S0);
>   
> -	meson_rdma_writel_sync(priv, priv->viu.osd1_addr,
> +	meson_rdma_writel_sync(priv, priv->viu.osd[0].addr,
>   			       VPU_MAFBC_HEADER_BUF_ADDR_LOW_S0);
>   	meson_rdma_writel_sync(priv, 0,
>   			       VPU_MAFBC_HEADER_BUF_ADDR_HIGH_S0);
>   
> -	meson_rdma_writel_sync(priv, priv->viu.osd1_width,
> +	meson_rdma_writel_sync(priv, priv->viu.osd[0].width,
>   			       VPU_MAFBC_BUFFER_WIDTH_S0);
> -	meson_rdma_writel_sync(priv, ALIGN(priv->viu.osd1_height, 32),
> +	meson_rdma_writel_sync(priv, ALIGN(priv->viu.osd[0].height, 32),
>   			       VPU_MAFBC_BUFFER_HEIGHT_S0);
>   
>   	meson_rdma_writel_sync(priv, 0,
>   			       VPU_MAFBC_BOUNDING_BOX_X_START_S0);
> -	meson_rdma_writel_sync(priv, priv->viu.osd1_width - 1,
> +	meson_rdma_writel_sync(priv, priv->viu.osd[0].width - 1,
>   			       VPU_MAFBC_BOUNDING_BOX_X_END_S0);
>   	meson_rdma_writel_sync(priv, 0,
>   			       VPU_MAFBC_BOUNDING_BOX_Y_START_S0);
> -	meson_rdma_writel_sync(priv, priv->viu.osd1_height - 1,
> +	meson_rdma_writel_sync(priv, priv->viu.osd[0].height - 1,
>   			       VPU_MAFBC_BOUNDING_BOX_Y_END_S0);
>   
>   	meson_rdma_writel_sync(priv, MESON_G12A_AFBCD_OUT_ADDR,
> @@ -383,7 +383,7 @@ static int meson_g12a_afbcd_setup(struct meson_drm *priv)
>   	meson_rdma_writel_sync(priv, 0,
>   			       VPU_MAFBC_OUTPUT_BUF_ADDR_HIGH_S0);
>   
> -	meson_rdma_writel_sync(priv, priv->viu.osd1_width *
> +	meson_rdma_writel_sync(priv, priv->viu.osd[0].width *
>   			       (meson_g12a_afbcd_bpp(priv->afbcd.format) / 8),
>   			       VPU_MAFBC_OUTPUT_BUF_STRIDE_S0);
>   
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 04c28289106b..3c73fd678fb2 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -117,14 +117,14 @@ static u32 meson_g12a_afbcd_line_stride(struct meson_drm *priv)
>   
>   	switch (priv->afbcd.format) {
>   	case DRM_FORMAT_RGB565:
> -		line_stride = ((priv->viu.osd1_width << 4) + 127) >> 7;
> +		line_stride = ((priv->viu.osd[0].width << 4) + 127) >> 7;
>   		break;
>   	case DRM_FORMAT_RGB888:
>   	case DRM_FORMAT_XRGB8888:
>   	case DRM_FORMAT_ARGB8888:
>   	case DRM_FORMAT_XBGR8888:
>   	case DRM_FORMAT_ABGR8888:
> -		line_stride = ((priv->viu.osd1_width << 5) + 127) >> 7;
> +		line_stride = ((priv->viu.osd[0].width << 5) + 127) >> 7;
>   		break;
>   	}
>   
> @@ -251,6 +251,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   									   plane);
>   	struct drm_rect dest = drm_plane_state_dest(new_state);
>   	struct meson_drm *priv = meson_plane->priv;
> +	struct meson_osd_state *osd = &priv->viu.osd[0];
>   	struct drm_framebuffer *fb = new_state->fb;
>   	struct drm_gem_dma_object *gem;
>   	unsigned long flags;
> @@ -273,65 +274,65 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   		priv->viu.osd1_afbcd = false;
>   
>   	/* Enable OSD and BLK0, set max global alpha */
> -	priv->viu.osd1_ctrl_stat = OSD_ENABLE |
> +	osd->ctrl_stat = OSD_ENABLE |
>   				   (0x100 << OSD_GLOBAL_ALPHA_SHIFT) |
>   				   OSD_BLK0_ENABLE;
>   
> -	priv->viu.osd1_ctrl_stat2 = readl(priv->io_base +
> +	osd->ctrl_stat2 = readl(priv->io_base +
>   					  _REG(VIU_OSD1_CTRL_STAT2));
>   
> -	canvas_id_osd1 = priv->canvas_id_osd1;
> +	canvas_id_osd1 = priv->canvas_id_osd[0];
>   
>   	/* Set up BLK0 to point to the right canvas */
> -	priv->viu.osd1_blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
> +	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
>   
>   	if (priv->viu.osd1_afbcd) {
>   		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>   			/* This is the internal decoding memory address */
>   			priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
> -			priv->viu.osd1_blk0_cfg[0] |= OSD_ENDIANNESS_BE;
> -			priv->viu.osd1_ctrl_stat2 |= OSD_PENDING_STAT_CLEAN;
> -			priv->viu.osd1_ctrl_stat |= VIU_OSD1_CFG_SYN_EN;
> +			osd->blk0_cfg[0] |= OSD_ENDIANNESS_BE;
> +			osd->ctrl_stat2 |= OSD_PENDING_STAT_CLEAN;
> +			osd->ctrl_stat |= VIU_OSD1_CFG_SYN_EN;
>   		}
>   
>   		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM)) {
> -			priv->viu.osd1_blk0_cfg[0] |= OSD_ENDIANNESS_LE;
> -			priv->viu.osd1_ctrl_stat2 |= OSD_DPATH_MALI_AFBCD;
> +			osd->blk0_cfg[0] |= OSD_ENDIANNESS_LE;
> +			osd->ctrl_stat2 |= OSD_DPATH_MALI_AFBCD;
>   		}
>   	} else {
> -		priv->viu.osd1_blk0_cfg[0] |= OSD_ENDIANNESS_LE;
> +		osd->blk0_cfg[0] |= OSD_ENDIANNESS_LE;
>   
>   		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
> -			priv->viu.osd1_ctrl_stat2 &= ~OSD_DPATH_MALI_AFBCD;
> +			osd->ctrl_stat2 &= ~OSD_DPATH_MALI_AFBCD;
>   	}
>   
>   	/* On GXBB, Use the old non-HDR RGB2YUV converter */
>   	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
> -		priv->viu.osd1_blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
> +		osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
>   
>   	if (priv->viu.osd1_afbcd &&
>   	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> -		priv->viu.osd1_blk0_cfg[0] |= OSD_MALI_SRC_EN |
> +		osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
>   			priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
>   							  fb->format->format);
>   	} else {
>   		switch (fb->format->format) {
>   		case DRM_FORMAT_XRGB8888:
>   		case DRM_FORMAT_ARGB8888:
> -			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_32 |
> +			osd->blk0_cfg[0] |= OSD_BLK_MODE_32 |
>   						OSD_COLOR_MATRIX_32_ARGB;
>   			break;
>   		case DRM_FORMAT_XBGR8888:
>   		case DRM_FORMAT_ABGR8888:
> -			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_32 |
> +			osd->blk0_cfg[0] |= OSD_BLK_MODE_32 |
>   						OSD_COLOR_MATRIX_32_ABGR;
>   			break;
>   		case DRM_FORMAT_RGB888:
> -			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_24 |
> +			osd->blk0_cfg[0] |= OSD_BLK_MODE_24 |
>   						OSD_COLOR_MATRIX_24_RGB;
>   			break;
>   		case DRM_FORMAT_RGB565:
> -			priv->viu.osd1_blk0_cfg[0] |= OSD_BLK_MODE_16 |
> +			osd->blk0_cfg[0] |= OSD_BLK_MODE_16 |
>   						OSD_COLOR_MATRIX_16_RGB565;
>   			break;
>   		}
> @@ -341,12 +342,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	case DRM_FORMAT_XRGB8888:
>   	case DRM_FORMAT_XBGR8888:
>   		/* For XRGB, replace the pixel's alpha by 0xFF */
> -		priv->viu.osd1_ctrl_stat2 |= OSD_REPLACE_EN;
> +		osd->ctrl_stat2 |= OSD_REPLACE_EN;
>   		break;
>   	case DRM_FORMAT_ARGB8888:
>   	case DRM_FORMAT_ABGR8888:
>   		/* For ARGB, use the pixel's alpha */
> -		priv->viu.osd1_ctrl_stat2 &= ~OSD_REPLACE_EN;
> +		osd->ctrl_stat2 &= ~OSD_REPLACE_EN;
>   		break;
>   	}
>   
> @@ -357,14 +358,14 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	 * where x2 is exclusive.
>   	 * e.g. +30x1920 would be (1919 << 16) | 30
>   	 */
> -	priv->viu.osd1_blk0_cfg[1] =
> +	osd->blk0_cfg[1] =
>   				((fixed16_to_int(new_state->src.x2) - 1) << 16) |
>   				fixed16_to_int(new_state->src.x1);
> -	priv->viu.osd1_blk0_cfg[2] =
> +	osd->blk0_cfg[2] =
>   				((fixed16_to_int(new_state->src.y2) - 1) << 16) |
>   				fixed16_to_int(new_state->src.y1);
> -	priv->viu.osd1_blk0_cfg[3] = ((dest.x2 - 1) << 16) | dest.x1;
> -	priv->viu.osd1_blk0_cfg[4] = ((dest.y2 - 1) << 16) | dest.y1;
> +	osd->blk0_cfg[3] = ((dest.x2 - 1) << 16) | dest.x1;
> +	osd->blk0_cfg[4] = ((dest.y2 - 1) << 16) | dest.y1;
>   
>   	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>   		int dst_w = new_state->crtc_w;
> @@ -373,19 +374,16 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   		if (new_state->crtc->mode.flags & DRM_MODE_FLAG_INTERLACE)
>   			dst_h /= 2;
>   
> -		priv->viu.osd_blend_din0_scope_h = ((dest.x2 - 1) << 16) | dest.x1;
> -		priv->viu.osd_blend_din0_scope_v = ((dest.y2 - 1) << 16) | dest.y1;
> -		priv->viu.osb_blend0_size = dst_h << 16 | dst_w;
> -		priv->viu.osb_blend1_size = dst_h << 16 | dst_w;
> +		osd->blend_size = dst_h << 16 | dst_w;
>   	}
>   
>   	/* Update Canvas with buffer address */
>   	gem = drm_fb_dma_get_gem_obj(fb, 0);
>   
> -	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
> -	priv->viu.osd1_stride = fb->pitches[0];
> -	priv->viu.osd1_height = fb->height;
> -	priv->viu.osd1_width = fb->width;
> +	osd->addr = gem->dma_addr + fb->offsets[0];
> +	osd->stride = fb->pitches[0];
> +	osd->height = fb->height;
> +	osd->width = fb->width;
>   
>   	if (priv->viu.osd1_afbcd) {
>   		priv->afbcd.modifier = fb->modifier;
> @@ -406,7 +404,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   		meson_plane->enabled = true;
>   	}
>   
> -	priv->viu.osd1_enabled = true;
> +	osd->enabled = true;
>   
>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   }
> @@ -431,7 +429,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   				    priv->io_base + _REG(VPP_MISC));
>   
>   	meson_plane->enabled = false;
> -	priv->viu.osd1_enabled = false;
> +	priv->viu.osd[0].enabled = false;
>   }
>   
>   static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
> diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
> index cd399b0b7181..2716d970fe8c 100644
> --- a/drivers/gpu/drm/meson/meson_viu.c
> +++ b/drivers/gpu/drm/meson/meson_viu.c
> @@ -500,7 +500,7 @@ void meson_viu_init(struct meson_drm *priv)
>   	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
>   		meson_viu_gxm_disable_osd1_afbc(priv);
>   
> -	priv->viu.osd1_enabled = false;
> -	priv->viu.osd1_commit = false;
> +	priv->viu.osd[0].enabled = false;
> +	priv->viu.osd[0].commit = false;
>   	priv->viu.osd1_interlace = false;
>   }
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
