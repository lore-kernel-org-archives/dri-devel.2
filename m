Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC62606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GsLDfcrn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4823510E393;
	Tue,  1 Dec 2026 08:32:25 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA28F10E393
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 08:32:19 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so106400425e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 00:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796113938; x=1796718738; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zbKgi812c8Bkr/LSFdokfL8kcBDKFV7Ja0639RdAGlo=;
 b=GsLDfcrnoXW0F4lhf/2dNdtPhRZj4jg59D6f2CKb2g0lUSMXVNVee0pIG+pPMDmv6R
 nePo0+lYp+XtvX453zDSCFE4j4FmQDqUj2auee7yRVzeqK8+zyVQPubT8peZw6oJRzBK
 JCPd1ybWDSz66dSMW/rm7a5NQU9LGO6Gsb+vMqn6q+r/E+RYt+C4eQzXcVsFJ8IvDBnv
 UJTolSjFv6z6zXcuGrQ5snMMScY0ZL6CHYizocP7oVpY6QNbCXlu5riZRX+Q5UlB6E4c
 xbX7iGa2vafXvbCuF7JhciSfc1p2nDHf+BNDJcm5b9g6/3jgqYYhQN56EuSu20sEsT2E
 f1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796113938; x=1796718738;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zbKgi812c8Bkr/LSFdokfL8kcBDKFV7Ja0639RdAGlo=;
 b=Ap0a4JXmmSiiyqcSVsg9FvjWnsq4jsYDF+rsWLL31RNB0zkjyXOijRObrpdIlvwZOb
 0cq4CZlkfMp9ts9lDeKZfiSOPjkEKastU/u3uArgzebRqlYPU/RPDLBOfajI4g3X0IYD
 7wFa7lnDiEeWdxoDur6BDrdyYrzFjSxVHteJ0YgVJVimHoxozmjBw2E85q6GQHW8SPrf
 n4iy6a2fiExgwXmZ5NFNHj1hcKvKPpVEriZCSUcPh8f7gLl5w+noEiYgkaGbE7Ql742+
 8PMTLwopKI0FCu9H+iLDSbc9GPFIZ9h4Hf4pMfQNGdCNC8zsvTBrFwAWDbykg4sh0dIu
 EkMw==
X-Gm-Message-State: APuU4Z8Exw7+JXgUOMhvc1XTx90pG/trY0x0wGkrWgzt+HGfSJFXRe/F
 iz3//JZXawi6+5Y7OuyShv3X303OicWWZK4J0CuETjfHKykdds6pGb3yRUlICupDcGk=
X-Gm-Gg: AZFdTZfiBAEnR4ERuqc/36t1vOcdff/47iec9J4T4JOrYf0vywfBLWzojkcmsn4nMmq
 ktlxMkaY1Imr05uLW/SWeoISvKArItuLq1B7Aaag7fw2CH8lQ1W/EdVyKhQMqg5/bZq7IrIFWT3
 7S3okD8+gaykQcFRkJwegX33Nm3etlIAb5BSiUNJAOaAM+aqQGaVci7ODXRLzCxdVkmYI9OGt1k
 Tnao73Z7E6xSzaFDQUfpckHPCAlMj4ApweA7pZpVP7rX/DR31kdIlFXCwOeiwUtu1a3ICRNOLwu
 X5szDAxyi/iuHOFYIIRr6xk9QoNvDgcONKIq1cFCFanP7IH9cxcpB61LWWBlpEC61Sdqp0UVDZD
 8oLD6djzLN6ovHczSBGHTFi1KYs4Ox2ib6uvcDW/6NtGGmAi+Baa0iEdz/8zLSuw3BGAZsuYztO
 Tvh9WvNRO0Nu9pkG5gvr0+u2euTOY8itnUvMQwXOMIPKVuzPwpag03wqbHLp+6Hcl6ebiXGKgwT
 rwJY/kvtrrOkfEcPIMDNefc2PHu/Tm3+m1/lCzNyOx0rNWFMLaPlAcVI23Ja15taU3SBLum5sI/
 5vtOkGPaMY1eku5Naes4UKNDYDx6JuFKZMzrKlN4x8CW1t8jmgeWgY+hc56c3Dssyy2AxORFZYO
 ExF62xP6k
X-Received: by 2002:a05:600c:674b:b0:4bb:6947:3e1d with SMTP id
 5b1f17b1804b1-4bb8892c0fcmr630667265e9.20.1796113937791; 
 Tue, 01 Dec 2026 00:32:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8?
 ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865a2sm1040027195e9.3.2026.12.01.00.32.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 00:32:17 -0800 (PST)
Message-ID: <0a3316ae-37f9-4739-a3b7-4b521427abd2@linaro.org>
Date: Tue, 1 Dec 2026 09:32:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 6/8] drm/meson: select RGB plane registers by OSD index
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-6-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-6-aa982300c20e@baylibre.com>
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
> Pass the OSD index through plane creation and use it to select the scanout
> cache, canvas and control registers. Move the common register writes to
> meson_crtc_flush_osd() so OSD2 can reuse them.
> 
> Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
> hardware programming order.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c  | 35 +++++++++++++++++++++--------------
>   drivers/gpu/drm/meson/meson_drv.c   |  2 +-
>   drivers/gpu/drm/meson/meson_plane.c | 37 +++++++++++++++++++++++--------------
>   drivers/gpu/drm/meson/meson_plane.h |  2 +-
>   4 files changed, 46 insertions(+), 30 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 27a10508c56e..55edb8e2e1af 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -145,6 +145,26 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
>   	drm_crtc_vblank_on(crtc);
>   }
>   
> +static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
> +{
> +	struct meson_osd_state *osd = &priv->viu.osd[index];
> +	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
> +	u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
> +	u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
> +	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
> +	unsigned int i;
> +
> +	writel_relaxed(osd->ctrl_stat,
> +		       priv->io_base + _REG(ctrl_stat));
> +	writel_relaxed(osd->ctrl_stat2,
> +		       priv->io_base + _REG(ctrl_stat2));

Both can fit in a single line

> +	for (i = 0; i < 4; i++)
> +		writel_relaxed(osd->blk0_cfg[i],
> +			       priv->io_base + _REG(blk0_cfg + i));
> +
> +	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
> +}
> +
>   static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>   					   struct drm_atomic_commit *state)
>   {
> @@ -317,20 +337,7 @@ void meson_crtc_irq(struct meson_drm *priv)
>   
>   	/* Update the OSD registers */
>   	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
> -		writel_relaxed(priv->viu.osd[0].ctrl_stat,
> -			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
> -		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
> -			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
> +		meson_crtc_flush_osd(priv, 0);
>   
>   		if (priv->viu.osd1_afbcd) {
>   			if (meson_crtc->enable_osd1_afbc)
> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
> index 94d100d8963c..1a3215bf239c 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c
> @@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
>   			goto exit_afbcd;
>   	}
>   
> -	ret = meson_plane_create(priv);
> +	ret = meson_plane_create(priv, 0);
>   	if (ret)
>   		goto exit_afbcd;
>   
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 1c65aedd3926..dca295841728 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -66,6 +66,7 @@
>   struct meson_plane {
>   	struct drm_plane base;
>   	struct meson_drm *priv;
> +	unsigned int index;
>   	bool enabled;
>   };
>   #define to_meson_plane(x) container_of(x, struct meson_plane, base)
> @@ -251,11 +252,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   									   plane);
>   	struct drm_rect dest = drm_plane_state_dest(new_state);
>   	struct meson_drm *priv = meson_plane->priv;
> -	struct meson_osd_state *osd = &priv->viu.osd[0];
>   	struct drm_framebuffer *fb = new_state->fb;
>   	struct drm_gem_dma_object *gem;
>   	unsigned long flags;
> -	u8 canvas_id_osd1;
> +	unsigned int index = meson_plane->index;
> +	struct meson_osd_state *osd = &priv->viu.osd[index];
> +	bool afbcd;
>   
>   	/*
>   	 * Update Coordinates
> @@ -269,9 +271,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
>   	     meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
>   	    fb->modifier & DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
> -		priv->viu.osd1_afbcd = true;
> +		afbcd = true;
>   	else
> -		priv->viu.osd1_afbcd = false;
> +		afbcd = false;
> +	priv->viu.osd1_afbcd = afbcd;

Drop this since you're rewritting it completly in patch 8, keep afbcd handling as-is for this patch

>   
>   	/* Enable OSD and BLK0, set max global alpha */
>   	osd->ctrl_stat = OSD_ENABLE |
> @@ -279,14 +282,12 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   				   OSD_BLK0_ENABLE;
>   
>   	osd->ctrl_stat2 = readl(priv->io_base +
> -					  _REG(VIU_OSD1_CTRL_STAT2));
> -
> -	canvas_id_osd1 = priv->canvas_id_osd[0];
> +					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
>   
>   	/* Set up BLK0 to point to the right canvas */
> -	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
> +	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
>   
> -	if (priv->viu.osd1_afbcd) {
> +	if (afbcd) {
>   		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>   			/* This is the internal decoding memory address */
>   			priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
> @@ -310,7 +311,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
>   		osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
>   
> -	if (priv->viu.osd1_afbcd &&
> +	if (afbcd &&
>   	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>   		osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
>   			priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
> @@ -385,7 +386,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	osd->height = fb->height;
>   	osd->width = fb->width;
>   
> -	if (priv->viu.osd1_afbcd) {
> +	if (afbcd) {
>   		priv->afbcd.modifier = fb->modifier;
>   		priv->afbcd.format = fb->format->format;
>   
> @@ -429,7 +430,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   				    priv->io_base + _REG(VPP_MISC));
>   
>   	meson_plane->enabled = false;
> -	priv->viu.osd[0].enabled = false;
> +	priv->viu.osd[meson_plane->index].enabled = false;
>   }
>   
>   static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
> @@ -542,7 +543,14 @@ static const uint64_t format_modifiers_default[] = {
>   	DRM_FORMAT_MOD_INVALID,
>   };
>   
> -int meson_plane_create(struct meson_drm *priv)
> +/**
> + * meson_plane_create - Register an RGB plane
> + * @priv: Meson DRM device
> + * @index: Zero-based OSD index
> + *
> + * Return: 0 on success or a negative error code.
> + */
> +int meson_plane_create(struct meson_drm *priv, unsigned int index)
>   {
>   	struct meson_plane *meson_plane;
>   	struct drm_plane *plane;
> @@ -554,6 +562,7 @@ int meson_plane_create(struct meson_drm *priv)
>   		return -ENOMEM;
>   
>   	meson_plane->priv = priv;
> +	meson_plane->index = index;
>   	plane = &meson_plane->base;
>   
>   	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
> @@ -575,7 +584,7 @@ int meson_plane_create(struct meson_drm *priv)
>   	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
>   
>   	/* For now, OSD Primary plane is always on the front */
> -	ret = drm_plane_create_zpos_immutable_property(plane, 1);
> +	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
>   	if (ret) {
>   		drm_plane_cleanup(plane);
>   		return ret;
> diff --git a/drivers/gpu/drm/meson/meson_plane.h b/drivers/gpu/drm/meson/meson_plane.h
> index 1460e182cd22..6e891d54bb63 100644
> --- a/drivers/gpu/drm/meson/meson_plane.h
> +++ b/drivers/gpu/drm/meson/meson_plane.h
> @@ -13,6 +13,6 @@
>   
>   #include "meson_drv.h"
>   
> -int meson_plane_create(struct meson_drm *priv);
> +int meson_plane_create(struct meson_drm *priv, unsigned int index);
>   
>   #endif /* __MESON_PLANE_H */
> 

