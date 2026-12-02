Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5524606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EV7Bi14I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 021CA112CFE;
	Fri,  4 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0B5E10E1BE
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 11:57:11 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so7318591f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 03:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796212630; x=1796817430;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s3obPWrFuOKjkd2lQ4EMVNbGhEFHdV7pgpDxx5X4OW0=;
 b=EV7Bi14IHzlL+dSQkK8OAhiC0cEZQmuCeMdRMEaGuXpW3xJ07u843465XqNrKJ5UzJ
 yUw8EnXpAMtCX5ZBehE1AS9CRuchbkBNuAskk7TYVEFqJkRdhj3h2bBsA9BLjxt7xf/s
 c7jGGSKHnXeKrRiY0nZOzT1S/kwoYeGsHvx68gRhEslN9GMzqELWiq9f+5GddLWVRqZo
 lYTGIyvwQN5eTd6jr7Iij/hHH6yk42YUVsaW2fFNza4EOs2fiiY1rc2eG+tQqz25mOfa
 iHSEeI+uDUbN/yumyRElhXFiBNCMjkLfAPVphQ29AHsuLFEQgqqaIuwZOAzFF8c3uB7F
 YzVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212630; x=1796817430;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s3obPWrFuOKjkd2lQ4EMVNbGhEFHdV7pgpDxx5X4OW0=;
 b=bqoiYwI5fRadphjuhehkrXE+Jpx7aodKBYTVz8XD2hm6vrVw/1qYmBnAH/90OV55+x
 pMBt4fIIFP7s7Ubblx+65MIaTLGHpg38VExqTJANrRjFXnqcKMbqY/7bmczAjEd33pNB
 0XWDnzbZIHjeTRJxCFOCas4hLwH/WCoYUgPTwda43rp7JWiXMC5u1/duXKUZosnFgkJK
 CkyuoLtc7AK5DdE0HCnDY0gUUFbnUlJa3ZUYHvO0iW/QX53OLlKf8Q5MIPslLUSeq4sh
 M8xup6Cu7BS6U3LJwa1v3odtpGypgaqNk6fTiMsjLu7jg/o4Z8cdyscf+dR1Q/MEwbCB
 m9TA==
X-Gm-Message-State: APuU4Z8fi1/yYIgrXirk28QwTCXcCtTh0zvufVH7qgRze3SKKAU8e9J8
 8x93SXlS6Otw2f5bS8c9JOfIUW0YYvH6LQQ1YbvgOKBNBBpjtnX1ICIq6L+kyrQNpT4=
X-Gm-Gg: AZFdTZcHej3mSnp8eIST7w1FC6X5oPzs09rnSDiXySqheypWd6Bc4DIiTHxlf4Fbzyx
 aD02aag24l9S634lXZIzXrWh07gqU4qe7HgFp79lsn0vh6euHQawodB1u4/U/JZ0t9RhLUmETpQ
 jPME+YzIGQdvf4GSgsFCOiV8xCedTOCVuSJuOz3dLXwqOP63+t0rfZGsdC5K51p+3421Mlbjd5h
 P8hIcUx2ErQRFw20w5nfeOCK2y3JFeelnb0a/y3te8JNvVmS1zOYYFb72KNIvFfKBwXoPAAOJUA
 d7c/KUvQi0i4gjrkyxe10t11Cgu7pSnh8WXcQLZQy0L9W0xP0SjOpVN7fwPrG+0b1njakiSYMZs
 WM1hxCUaZq78hoO/DO+gjvOIrIadykmZhjCu62ywHb7mVxyJtWuGEfAqvG+6dhkfYoKLxnvoFac
 2rhh777t94xoP+57AfuL9Pgt/2XTzNYDc0PMkt13h5C6Lsw7HSPc308J1zMcFuPdsRuy8gvrJnI
 gn6QuAmbA+mDVk8CzA5JnJGwZ9Dvzdv/UOUpgjM0E4Xlrn4V/W9QV5uHnpPHqRRpYUC/1onnqMY
 Y6sfbl6j1V0mnuc5c1jJuXBwWnwmaQcWMuuESFUcI9OLiZZNr/wxaxK6sHg7WEOYQ4E4Yebqdn7
 jIUHNiWIhXpAzHLWWS7SUz65dNno=
X-Received: by 2002:a5d:5f93:0:b0:48d:fd4b:cdd6 with SMTP id
 ffacd0b85a97d-4abb0a70fabmr75446662f8f.25.1796212629878; 
 Wed, 02 Dec 2026 03:57:09 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2050f1sm74604606f8f.38.2026.12.02.03.57.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 03:57:09 -0800 (PST)
Message-ID: <904db6eb-969f-4111-954d-4402f21ef436@baylibre.com>
Date: Wed, 2 Dec 2026 12:57:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/8] drm/meson: select RGB plane registers by OSD index
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-6-aa982300c20e@baylibre.com>
 <0a3316ae-37f9-4739-a3b7-4b521427abd2@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <0a3316ae-37f9-4739-a3b7-4b521427abd2@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:45 +0000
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 01/12/2026 à 09:32, Neil Armstrong a écrit :
> On 11/30/26 22:57, Guillaume La Roque wrote:
>> Pass the OSD index through plane creation and use it to select the 
>> scanout
>> cache, canvas and control registers. Move the common register writes to
>> meson_crtc_flush_osd() so OSD2 can reuse them.
>>
>> Keep OSD1 as the only registered RGB plane and preserve its AFBC test 
>> and
>> hardware programming order.
>>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   drivers/gpu/drm/meson/meson_crtc.c  | 35 
>> +++++++++++++++++++++--------------
>>   drivers/gpu/drm/meson/meson_drv.c   |  2 +-
>>   drivers/gpu/drm/meson/meson_plane.c | 37 
>> +++++++++++++++++++++++--------------
>>   drivers/gpu/drm/meson/meson_plane.h |  2 +-
>>   4 files changed, 46 insertions(+), 30 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/meson/meson_crtc.c 
>> b/drivers/gpu/drm/meson/meson_crtc.c
>> index 27a10508c56e..55edb8e2e1af 100644
>> --- a/drivers/gpu/drm/meson/meson_crtc.c
>> +++ b/drivers/gpu/drm/meson/meson_crtc.c
>> @@ -145,6 +145,26 @@ static void meson_crtc_atomic_enable(struct 
>> drm_crtc *crtc,
>>       drm_crtc_vblank_on(crtc);
>>   }
>>   +static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned 
>> int index)
>> +{
>> +    struct meson_osd_state *osd = &priv->viu.osd[index];
>> +    u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
>> +    u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
>> +    u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
>> +    u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : 
>> VIU_OSD1_BLK0_CFG_W4;
>> +    unsigned int i;
>> +
>> +    writel_relaxed(osd->ctrl_stat,
>> +               priv->io_base + _REG(ctrl_stat));
>> +    writel_relaxed(osd->ctrl_stat2,
>> +               priv->io_base + _REG(ctrl_stat2));
>
> Both can fit in a single line
>
ok i will do in v2


>> +    for (i = 0; i < 4; i++)
>> +        writel_relaxed(osd->blk0_cfg[i],
>> +                   priv->io_base + _REG(blk0_cfg + i));
>> +
>> +    writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
>> +}
>> +
>>   static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>>                          struct drm_atomic_commit *state)
>>   {
>> @@ -317,20 +337,7 @@ void meson_crtc_irq(struct meson_drm *priv)
>>         /* Update the OSD registers */
>>       if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
>> -        writel_relaxed(priv->viu.osd[0].ctrl_stat,
>> -                   priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
>> -        writel_relaxed(priv->viu.osd[0].ctrl_stat2,
>> -                   priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
>> -        writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
>> -                   priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
>> +        meson_crtc_flush_osd(priv, 0);
>>             if (priv->viu.osd1_afbcd) {
>>               if (meson_crtc->enable_osd1_afbc)
>> diff --git a/drivers/gpu/drm/meson/meson_drv.c 
>> b/drivers/gpu/drm/meson/meson_drv.c
>> index 94d100d8963c..1a3215bf239c 100644
>> --- a/drivers/gpu/drm/meson/meson_drv.c
>> +++ b/drivers/gpu/drm/meson/meson_drv.c
>> @@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device 
>> *dev, bool has_components)
>>               goto exit_afbcd;
>>       }
>>   -    ret = meson_plane_create(priv);
>> +    ret = meson_plane_create(priv, 0);
>>       if (ret)
>>           goto exit_afbcd;
>>   diff --git a/drivers/gpu/drm/meson/meson_plane.c 
>> b/drivers/gpu/drm/meson/meson_plane.c
>> index 1c65aedd3926..dca295841728 100644
>> --- a/drivers/gpu/drm/meson/meson_plane.c
>> +++ b/drivers/gpu/drm/meson/meson_plane.c
>> @@ -66,6 +66,7 @@
>>   struct meson_plane {
>>       struct drm_plane base;
>>       struct meson_drm *priv;
>> +    unsigned int index;
>>       bool enabled;
>>   };
>>   #define to_meson_plane(x) container_of(x, struct meson_plane, base)
>> @@ -251,11 +252,12 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>                                          plane);
>>       struct drm_rect dest = drm_plane_state_dest(new_state);
>>       struct meson_drm *priv = meson_plane->priv;
>> -    struct meson_osd_state *osd = &priv->viu.osd[0];
>>       struct drm_framebuffer *fb = new_state->fb;
>>       struct drm_gem_dma_object *gem;
>>       unsigned long flags;
>> -    u8 canvas_id_osd1;
>> +    unsigned int index = meson_plane->index;
>> +    struct meson_osd_state *osd = &priv->viu.osd[index];
>> +    bool afbcd;
>>         /*
>>        * Update Coordinates
>> @@ -269,9 +271,10 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       if ((meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM) ||
>>            meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) &&
>>           fb->modifier & 
>> DRM_FORMAT_MOD_ARM_AFBC(MESON_MOD_AFBC_VALID_BITS))
>> -        priv->viu.osd1_afbcd = true;
>> +        afbcd = true;
>>       else
>> -        priv->viu.osd1_afbcd = false;
>> +        afbcd = false;
>> +    priv->viu.osd1_afbcd = afbcd;
>
> Drop this since you're rewritting it completly in patch 8, keep afbcd 
> handling as-is for this patch
>
>>         /* Enable OSD and BLK0, set max global alpha */
>>       osd->ctrl_stat = OSD_ENABLE |
>> @@ -279,14 +282,12 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>                      OSD_BLK0_ENABLE;
>>         osd->ctrl_stat2 = readl(priv->io_base +
>> -                      _REG(VIU_OSD1_CTRL_STAT2));
>> -
>> -    canvas_id_osd1 = priv->canvas_id_osd[0];
>> +                      _REG(index ? VIU_OSD2_CTRL_STAT2 : 
>> VIU_OSD1_CTRL_STAT2));
>>         /* Set up BLK0 to point to the right canvas */
>> -    osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
>> +    osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
>>   -    if (priv->viu.osd1_afbcd) {
>> +    if (afbcd) {
>>           if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>>               /* This is the internal decoding memory address */
>>               priv->viu.osd1_blk1_cfg4 = MESON_G12A_AFBCD_OUT_ADDR;
>> @@ -310,7 +311,7 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXBB))
>>           osd->blk0_cfg[0] |= OSD_OUTPUT_COLOR_RGB;
>>   -    if (priv->viu.osd1_afbcd &&
>> +    if (afbcd &&
>>           meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>>           osd->blk0_cfg[0] |= OSD_MALI_SRC_EN |
>> priv->afbcd.ops->fmt_to_blk_mode(fb->modifier,
>> @@ -385,7 +386,7 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       osd->height = fb->height;
>>       osd->width = fb->width;
>>   -    if (priv->viu.osd1_afbcd) {
>> +    if (afbcd) {
>>           priv->afbcd.modifier = fb->modifier;
>>           priv->afbcd.format = fb->format->format;
>>   @@ -429,7 +430,7 @@ static void meson_plane_atomic_disable(struct 
>> drm_plane *plane,
>>                       priv->io_base + _REG(VPP_MISC));
>>         meson_plane->enabled = false;
>> -    priv->viu.osd[0].enabled = false;
>> +    priv->viu.osd[meson_plane->index].enabled = false;
>>   }
>>     static const struct drm_plane_helper_funcs 
>> meson_plane_helper_funcs = {
>> @@ -542,7 +543,14 @@ static const uint64_t format_modifiers_default[] 
>> = {
>>       DRM_FORMAT_MOD_INVALID,
>>   };
>>   -int meson_plane_create(struct meson_drm *priv)
>> +/**
>> + * meson_plane_create - Register an RGB plane
>> + * @priv: Meson DRM device
>> + * @index: Zero-based OSD index
>> + *
>> + * Return: 0 on success or a negative error code.
>> + */
>> +int meson_plane_create(struct meson_drm *priv, unsigned int index)
>>   {
>>       struct meson_plane *meson_plane;
>>       struct drm_plane *plane;
>> @@ -554,6 +562,7 @@ int meson_plane_create(struct meson_drm *priv)
>>           return -ENOMEM;
>>         meson_plane->priv = priv;
>> +    meson_plane->index = index;
>>       plane = &meson_plane->base;
>>         if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
>> @@ -575,7 +584,7 @@ int meson_plane_create(struct meson_drm *priv)
>>       drm_plane_helper_add(plane, &meson_plane_helper_funcs);
>>         /* For now, OSD Primary plane is always on the front */
>> -    ret = drm_plane_create_zpos_immutable_property(plane, 1);
>> +    ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
>>       if (ret) {
>>           drm_plane_cleanup(plane);
>>           return ret;
>> diff --git a/drivers/gpu/drm/meson/meson_plane.h 
>> b/drivers/gpu/drm/meson/meson_plane.h
>> index 1460e182cd22..6e891d54bb63 100644
>> --- a/drivers/gpu/drm/meson/meson_plane.h
>> +++ b/drivers/gpu/drm/meson/meson_plane.h
>> @@ -13,6 +13,6 @@
>>     #include "meson_drv.h"
>>   -int meson_plane_create(struct meson_drm *priv);
>> +int meson_plane_create(struct meson_drm *priv, unsigned int index);
>>     #endif /* __MESON_PLANE_H */
>>
>

