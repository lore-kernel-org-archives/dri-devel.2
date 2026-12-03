Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E2A606A693
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GOxsnOqT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12FB0112B42;
	Thu,  3 Dec 2026 19:33:19 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3863F112B41
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:33:13 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so895215e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326392; x=1796931192; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PfqUUPtLhg0k46/7SE+N0AwwpuWtoAPq84i3wHsbyBc=;
 b=GOxsnOqTi9KSN/j5r5PdHQX090DZEd+Cvmc9cL+QpzpaVSkkt26bh1xeJ51y8bLaI/
 B106MW0B5l5hbhQBrZOxGJQATPD25gKrOFOwaphi9qT+wtRKRWTikkDBGU55B35dQkkN
 yVk4Azd27CXb2xuMaRBwcHcONv7042tzumnCq1lksYFUsl6mnbe0At/Om+mCR5lG1V40
 RIFs6+e3KdLXbl7C/8C+CGtpx98zGBmoSD6+tHEJK1uD51kmIxfUHs4o4r2TViLYYUF+
 KKPoCXmdhqafIG4TbqDM1DtZB0IUZRlxkKlWKklU19cJyaS4kBaPkcVZKTo+EjQKc2K3
 DY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326392; x=1796931192;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PfqUUPtLhg0k46/7SE+N0AwwpuWtoAPq84i3wHsbyBc=;
 b=RmCyka7auXsj+9U1gGeuYya0cDXiRwcraxs42/L48ahAheS4JzhV+rzu+3f69aQ587
 Hd0cmnDBCnMDJwHd3hM1hJITLvK6bJ+e1Fl/sgcFkbiFgUIJs5gni/7WzSCXimmGr8jT
 eATWXjpJqy8Z6lAqbUvy2XdgS3W1ELpvi80H3ogcLDKUrJ805i0cLpz65VVfqjmo2qJ/
 LxMSzReQeqGojSMcx3IYm4Y6ROnM0p5mKEWvrgHP3x13x7T6890zTb4QpxepQQ3aN0oW
 WW/+RYSTxUNpuSKiSDlIv9/+z1J2qF6yssl086MZaR3TRpkRasFZjlYjOcrREAnx71Ey
 bWkQ==
X-Gm-Message-State: APuU4Z+y5R5o1eBEbnEvglZ6TW0TCytNfR2Cne3mgvbRgApx5fXODL4d
 mM4MvfujhJj6H/FubZESzZTXUheaLgy9LNOFwwIzXXrQREqjYGAazrEcCDz/FSUuk/w=
X-Gm-Gg: AZFdTZcbrov0gkrpISGF3wMQVv7HV707NQGUPtWCQEAT4CrS522A3lYyk++t/iYgEDo
 LAk8YK85LQz1JSoTiVuBWzUR/fJ1sjBVLqWgqKZY9UVkW3NHypoNBXaItisH9QCfX44vhIDUlTF
 oDFZqFduDnS/lRjanafrUV9OjirkONagZbj3HUAGM15E+IIjBkIUUfZjSHY/pwSDlK8QvXRAKMk
 JXQ46SlXgepfU/HhJ5PatHRMca7RGSBFaYDTnyktboU2kVJOD2rCvl6CXY1AosUg1rH2cTtrDpG
 F4HK5MPlFcgah3CunseP+oAjVfJFZWj6IiffnxakfaiVwTrokKl/qHnHQXkw/JLiZpqsCS1hx8S
 1kWaTcjLYfhaoqpi2duI90uo656cdrBUbwsgIpacOiZwrJ9Oc5CPPEjIhmursSKQ6Sq7aTNj4pZ
 7Gco10DvXa2R/nwNeWHMlPCKG7yUsedXvmB/09xOL0lIe7oXDUwAmZRMUntABEveUcuWlZoXLEM
 GOWHENe2/ZEU6ifXceXDWMUXq/fMLXGW/33zn/bTNcFnbPs41GjthAmrLezH1uxmH92TiybY6jh
 J70i125mCwd9/OwXIsOTec3g87Lmf9eiKlJvX67nyhNutQVl4u6Jid12zXxfcd3LFNg4Y57Xr5a
 f336HVg9J0IxNEFJvx928ZTDuhcwPwcM=
X-Received: by 2002:a05:600c:1389:b0:4af:83ad:8f70 with SMTP id
 5b1f17b1804b1-4bb88924f66mr880809905e9.35.1796326391422; 
 Thu, 03 Dec 2026 11:33:11 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm1271531f8f.9.2026.12.03.11.33.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 11:33:11 -0800 (PST)
Message-ID: <4838252c-e270-4528-8c21-ff400639679f@linaro.org>
Date: Thu, 3 Dec 2026 20:33:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 6/9] drm/meson: select RGB plane registers by OSD index
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-6-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-6-8a4a57d32e20@baylibre.com>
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
> Pass the OSD index through plane creation and use it to select the scanout
> cache, canvas and control registers. Move the common register writes to
> meson_crtc_flush_osd() so OSD2 can reuse them.
> 
> Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
> hardware programming order.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c  | 33 +++++++++++++++++++--------------
>   drivers/gpu/drm/meson/meson_drv.c   |  2 +-
>   drivers/gpu/drm/meson/meson_plane.c | 25 ++++++++++++++++---------
>   drivers/gpu/drm/meson/meson_plane.h |  2 +-
>   4 files changed, 37 insertions(+), 25 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 27a10508c56e..71efaa58c183 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -145,6 +145,24 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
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
> +	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
> +	writel_relaxed(osd->ctrl_stat2, priv->io_base + _REG(ctrl_stat2));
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
> @@ -317,20 +335,7 @@ void meson_crtc_irq(struct meson_drm *priv)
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
> index 1c65aedd3926..4d8580263d36 100644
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
> @@ -251,11 +252,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
>   
>   	/*
>   	 * Update Coordinates
> @@ -279,12 +280,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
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
>   	if (priv->viu.osd1_afbcd) {
>   		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> @@ -429,7 +428,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   				    priv->io_base + _REG(VPP_MISC));
>   
>   	meson_plane->enabled = false;
> -	priv->viu.osd[0].enabled = false;
> +	priv->viu.osd[meson_plane->index].enabled = false;
>   }
>   
>   static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
> @@ -542,7 +541,14 @@ static const uint64_t format_modifiers_default[] = {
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
> @@ -554,6 +560,7 @@ int meson_plane_create(struct meson_drm *priv)
>   		return -ENOMEM;
>   
>   	meson_plane->priv = priv;
> +	meson_plane->index = index;
>   	plane = &meson_plane->base;
>   
>   	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
> @@ -575,7 +582,7 @@ int meson_plane_create(struct meson_drm *priv)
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
