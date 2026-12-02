Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488D8606A333
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IJXZMfIx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04039112D48;
	Fri,  4 Dec 2026 08:00:06 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33B1011215A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 11:55:04 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so66241445e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 03:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796212502; x=1796817302;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Yf2nFkDWWYtDZasO0POAG8tilfFXGwlCpxvdxAOhaGA=;
 b=IJXZMfIxV82BlTrDnyqF6YdKfaeid8T9mch2RCDcghaio7+QTq2gyyM7pxzROpoiuu
 DpvGtmTt7IahqkqIPwy3OF3h56ufs+nlyEDYqmH/vOdKfP3WDDyVOmX7Bl3W0bv/gbaE
 j8JXk9eBGrMHE2USOEjPHykrlodrNFQ3wqHFbRNK10xOdyA5Y4sUUm23LdvW3NqtoGju
 ag4EaGR/kEbp8Uo7Zg2b+JFk3KJdwzx7F5axUKrjc94HyyE5kWNoSmt7Ula81m7BOppH
 FRu88rxrz9MytjQlb8OrKfPx9jCtkDdB2NSiLFlyRppuh16/FMkNyqpFjG844aSUxL+P
 /z6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796212502; x=1796817302;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yf2nFkDWWYtDZasO0POAG8tilfFXGwlCpxvdxAOhaGA=;
 b=V74MBTiYzf0hi6usfmHZWQshiESa8HnmsnPowZeK9ZkcctverH0kRwHcozTts5YNmw
 Tn5uHV+Z6qpGTTjQpW5Ih+U6rtpNPcbootWYQhZZsvDMvkdwv1UdUoFwfOf0HxcK/iE3
 e3cogyqX4S2V/5rFOvjNmoFog4vUyO4vJXA3g4m3mPNMdNsU36YjjVRZqE83o63DE5Bu
 5GScggPPEOYnpZpoHPUw0lkWtIQNB8BAKag+ywJmFqjU1wzO2MfSF/PBgw7idsDtWcbk
 XQMG/qWIYWBZp0frYHBKAEJgASoABpK5KlurVLmA0XwH3DT/egrceSfjZXfZ6Rn75sX0
 r4lA==
X-Gm-Message-State: APuU4Z9BUncL4KYPgsZ3MLsKKjgsiVNTPFwxsHlSxNHdOgC2Ve1TDXXe
 OEonzIHZCcoTVfdnMyrV0zL31HQ89Y3rTdjrWnZePdOELgI+pqCcYgcmJS8LZPHQEFo=
X-Gm-Gg: AZFdTZe+HlZvHqLdYtsJZk03Uw+iA2YpxVGfSFzohJLc57OSYNGjJhhp+Lun+2tlkLG
 pqbTXifOsyk8cP25e7RPldZr8oqdV8/pqnPk1CDlkaVrIT+HbV8q3NQERg6fNG0SWhHUiI7pSVo
 bdNzjlAD7fTQx66hkw/jy2KiLsRWe0Aqe2ZQ+V+VDDgE+VMVkJPb43lGWUaLvx5f/EF7tmUIXdV
 7AIssWkcBvnpgDTYX0SyYFBnu1NvjJob01/Q/z/Bnc6wGDQAJVCOGEaGFNN9Qx9xdNBrx9tcrxk
 7/P1qASfC7Av/yTZ9feNzI7Tku9DK4AO4IRZbHwHB7uouGrMFcRPZOMuyYlvb1hKsqrXvWLWfqT
 KX9gvmBlH14A+ZfoV3PlCkxQ5xitVbORnZzLIbDNWe6/LWx0IJr6ZfoI1ZsdDvZP6ZL2ycVF/+h
 PE+rR4f69SzgBY3Gi6nQQut5IUFWSqlwyUJw7jBm+iy8gvug6/F4x9haMEwZdu4bL5kzL0Llcab
 uCZ1NTLzrQvf5wNIvChjIbHUbfxo55NPclLYvh+Aw7l3e4s8sltrV9CivK8AWTT8vTNBe7QNLxH
 GiAQ9+wWbKC4rlcDN8D7wbh+DDBxQweLRkFaK5Xjx4I3Os6cXw1/Tc8tgl3/nHG37r5CqEsXB9b
 gUy1aO/lu1ka+MEK9ZcIniSLYJp0=
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id
 5b1f17b1804b1-4bbb7966874mr297087275e9.21.1796212502329; 
 Wed, 02 Dec 2026 03:55:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88f148aasm442082765e9.0.2026.12.02.03.55.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 03:55:02 -0800 (PST)
Message-ID: <06626b18-e2fb-4551-a079-2d0f78a30e4d@baylibre.com>
Date: Wed, 2 Dec 2026 12:55:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
 <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <7d819864-6493-4fa2-8455-47998ef78bda@linaro.org>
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

Le 01/12/2026 à 09:21, Neil Armstrong a écrit :
> On 11/30/26 22:57, Guillaume La Roque wrote:
>> The canvas and AFBC decoder use the GEM object address directly. Include
>> the framebuffer plane offset so scanout starts at the requested buffer
> offset ?
right i'll fix in v2
>
>> within the object.
>>
>> Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic 
>> Controller")
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   drivers/gpu/drm/meson/meson_plane.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/meson/meson_plane.c 
>> b/drivers/gpu/drm/meson/meson_plane.c
>> index 76eb8b80ad8a..639234d2f9d4 100644
>> --- a/drivers/gpu/drm/meson/meson_plane.c
>> +++ b/drivers/gpu/drm/meson/meson_plane.c
>> @@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct 
>> drm_plane *plane,
>>       /* Update Canvas with buffer address */
>>       gem = drm_fb_dma_get_gem_obj(fb, 0);
>>   -    priv->viu.osd1_addr = gem->dma_addr;
>> +    priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
>>       priv->viu.osd1_stride = fb->pitches[0];
>>       priv->viu.osd1_height = fb->height;
>>       priv->viu.osd1_width = fb->width;
>>
>

