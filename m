Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC23F606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XOuzSl0A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02435112D00;
	Fri,  4 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDC9010E9B0
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 11:56:19 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so90881985e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 03:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796212578; x=1796817378;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zqETSvvmnrsuG31bE9S0dWI0ggvAkouCYp46LiyBNss=;
 b=XOuzSl0ANs2vUiev5SnBduBlqLYT9OTlfDzP6H1ahUNVEp20c2Tu1q8seW2xBi+8vi
 23KBgO75TOPWYJBS8rHQGc/a+UAdhYFHDHKSu6PxSQ0MfeBRmhWLElzd5eJ+e8Otzzkp
 /zRESEYZrGc1JVaFzzAYVs03cBPKCiOf4u2lQjUvQXFTmjkAtUCoB+wfqbWooVTEP5rK
 /GCUqCmjpTemGmzbuby33wcBb1dbc56348X0UjiWqK3LX/Di5I+e5XtVEcws4b7Exg13
 O9HXxYA40t/1GUQG+d2QU2Kp0K2FMhJ/vOwMGTOagsAg33h5shCTC1udFqLIJGegqZp/
 +9Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212578; x=1796817378;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zqETSvvmnrsuG31bE9S0dWI0ggvAkouCYp46LiyBNss=;
 b=LR09j5zF3gv3ZGolUHmoZVai7nXpA3wZp5sBAXqURoiuN0+M7h8TT1c7pNKGREqy52
 EGyeMSkcNZNlzd6lGcWEAyrlJGmdCe9F4HgLDFomfj4lC7E+zgAzBJV4BZWBxUxSvtp4
 4EfR3fNO3xN6sQBh8KcnKUW41TOxbYcmnb0QtSH9BHRF9U3Nz+xaMszRAZAN4AEqg3ZH
 bZqvimAhzf1ZVBLv648Ip+fQxxeFi488N7P6m11ujKdOTgTRavFBk2jVn5aD8b3ketHh
 hse2wITNsbFczgo+/3BF+qLaPxAXvta40T2j0SHGZzYu8RoOHgdrYqE/tXGsmwFt11h4
 BB+w==
X-Gm-Message-State: APuU4Z+dm8mv5qmoiQoNauOHYeaejka0EOzmtQagVUXy8lfN29LXHFqy
 ChKAUfm1GifA/j/WRffy4xPbz4t8CWV0JgbpKoRc3Gpfp06MxeQmVKImvXlkE+04axY=
X-Gm-Gg: AZFdTZesMPeXTvjjLE2pWxPxgwIlsc7/Bl0Slw5bIBLHSHSu5rCO5uo2XBuWqgX8y0J
 j1HG+fvUhYoYsfVA71W9TsGRS0TR/875ckIU5KC2/U49swVgV1kJ86G4p/BKGs5LTmVkOHeDF5b
 5sGb3Hfbn9gtfoNCXZX8QpLpJxlrrwYI8tVGyHbGg/8kCstN8clnruyMSJW+ataH4wIkGXu8wVy
 4Qn92iEkXRJHS1RWHqw7fMQRXobkuzAN5wx8TY/AAoiZxD2cstKhaZAkMOD6vTQDfkALcPpauw8
 4eAiLfZjJ5Ga5o7a0tLNSin/nBc4EUJEpU/hLEfFhHGeISTcMJGegKPDX3jZNPp0VoUxDHT1jIZ
 SyCN++dCSITySH/3KHt/e2+AGrqDl5lnF49EqvEgN2JcTeA1DnR/PbZ/28rdiZshRsN+jiE4AHW
 Wuy41qBvJRTyq2cA9Qgx9VZZU+H6p6W5AKyQ0HdR50dC1k0p7esB60EqeWm6pwYJ7mHuvd00hc2
 TOqobsVQqaNiOxTjfLSnFdVENvxbxfMhJLdhfVPk5LvoS2KIAsVwbZZXw9BN4390ows63QkSUlD
 LVc/s/l0PZcDik9Ua33qMd6nD78M5NHOeJnmvCGKnBcE6CQABVmM31e93zKmQcQ6jwn914JpUKW
 TtU54RQ==
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id
 5b1f17b1804b1-4bb88938d2dmr745191865e9.32.1796212578075; 
 Wed, 02 Dec 2026 03:56:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9066f6e6sm566427185e9.3.2026.12.02.03.56.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 03:56:17 -0800 (PST)
Message-ID: <e1a5fd7a-0fef-49ad-b74e-c5b721c9149d@baylibre.com>
Date: Wed, 2 Dec 2026 12:56:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
 <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

Le 01/12/2026 à 09:28, Neil Armstrong a écrit :
> On 11/30/26 22:57, Guillaume La Roque wrote:
>> The OSD wrap matrices have the same register layout at different bases.
>> Select the base by OSD index so both RGB planes can share the CSC setup.
>>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   drivers/gpu/drm/meson/meson_viu.c | 32 
>> ++++++++++++++++----------------
>>   1 file changed, 16 insertions(+), 16 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/meson/meson_viu.c 
>> b/drivers/gpu/drm/meson/meson_viu.c
>> index 2716d970fe8c..eb6a6f44cb2d 100644
>> --- a/drivers/gpu/drm/meson/meson_viu.c
>> +++ b/drivers/gpu/drm/meson/meson_viu.c
>> @@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
>>       EOTF_COEFF_RIGHTSHIFT /* right shift */
>>   };
>>   -static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
>> -                       int *m, bool csc_on)
>> +static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
>> +                      unsigned int index, int *m)
>>   {
>> -    /* VPP WRAP OSD1 matrix */
>> +    u32 offset = index * (VPP_WRAP_OSD2_MATRIX_COEF00_01 -
>> +                  VPP_WRAP_OSD1_MATRIX_COEF00_01);
>
> You can simplify as:
>
> offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 - 
> VPP_WRAP_OSD2_MATRIX_COEF00_01 : 0;
>
> Or define:
> #define VPP_WRAP_OSD2_MATRIX_OFFSET (VPP_WRAP_OSD2_MATRIX_COEF00_01 - 
> VPP_WRAP_OSD2_MATRIX_COEF00_01)
>
> and:
> offset = index ? VPP_WRAP_OSD2_MATRIX_OFFSET : 0;

you're right i'll fix it .

>
>>       writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + 
>> offset));
>>       writel(m[2] & 0xfff,
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + 
>> offset));
>>       writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
>>       writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
>>       writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
>>       writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
>>       writel((m[11] & 0x1fff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF22));
>> +        priv->io_base +    _REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
>>         writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
>>       writel(m[20] & 0xfff,
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
>> +        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
>>   -    writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
>> -        priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
>> +    writel_bits_relaxed(BIT(0), BIT(0),
>> +                priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + 
>> offset));
>>   }
>>     static void meson_viu_set_osd_matrix(struct meson_drm *priv,
>> @@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
>>           meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
>>           meson_viu_load_matrix(priv);
>>       else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
>> -        meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
>> -                           true);
>> +        meson_viu_set_g12a_osd_matrix(priv, 0, 
>> RGB709_to_YUV709l_coeff);
>>           /* fix green/pink color distortion from vendor u-boot */
>>           writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
>>                   OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,
>>
>
> Otherwise:
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
>
> Thanks,
> Neil

Thanks for review
Guillaume

