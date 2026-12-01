Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AF8606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OJbBUflj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D74810E3D8;
	Tue,  1 Dec 2026 13:56:27 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D5BA10E9AF
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796133380;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QetXP2Odrb/1RvzE5d0fPHVCWlEm827ABUoqaXz0MHs=;
 b=OJbBUfljjougK8TuUjtr4+sxZbxkYuaPE6FtZcIgXVAH19w3Q4TMEchz0fbp0lwnC/F2vG
 t+K6WQ4vDYnmmudiKjPYF+DizfvztiKmAeM3tmlA1h0Sq0xguCc08WoV0AMxAVmT5eoaX6
 kDLslJbgqucFOrHMbASRcRnnyYgb+mw=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-99pKnWUQPc-P9_6eDP96Jg-1; Tue, 1 Dec 2026 13:56:18 +0000
X-MC-Unique: 99pKnWUQPc-P9_6eDP96Jg-1
X-Mimecast-MFC-AGG-ID: 99pKnWUQPc-P9_6eDP96Jg_1796133378
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48e4d1e29f3so9923088f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:56:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133377; x=1796738177;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QetXP2Odrb/1RvzE5d0fPHVCWlEm827ABUoqaXz0MHs=;
 b=T3SpZ7jLmrmurUDeTalnt/TAGAWiuPiTYg9ls1uuG6kS0PjSEJDiQMZgsCNDRWxRZ+
 N8+4rQ9UBrZo7JxEcJoIrgy4HUQLNioDU9UERUuNX6LWGov/XKnKTqihdFAUYVxJmCmm
 KaOEO3xs60ep6lI3tO0cLMWvnXLlaLOwdEYdWiTvVBiAUHZ1xbFJsobP1jKW6kY2AhPM
 zaPEfxdecCmRicKP/Qti9N/m9uR28KIyyhRSoZj2bdx8yqbMAyakD3DIwRbP56IBHSTy
 3Tmdl+26N3wDCFAXZ/3IvV8GIfQjA4izL8XnmP818yzV+VTAtDia+finY4neVMKj/ZCa
 iSQw==
X-Forwarded-Encrypted: i=1;
 AL+hErGyhazoJnGJARC/TGWybxwbHnOOR4JryclE/YsnpyBTzVxipC69V5rczchSYG7Pil+QTGZbKkE4HQE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+i6D3zn6yQL/5XvpYJToqubAYCGiqoW54e4GwwXMaLRJBSO/lN
 QEC9lYU9tS5DP/2OTuTt9m9LWF87NZhRX1RGjeogXhh86n0DpeN/YSG8qU1Wz0H5+NWOb86dmTg
 UzB5Z6YkjqfzTHUNfu6nh6Qr2fiEN3+3ZQPaEFNijiVNG1zKotqDK/rJFiqFEP9X61IW/SQ==
X-Gm-Gg: AZFdTZeItHFV2nSWWVwmNG4VxQ5pw+zWDLUc9AH3mNXamL8u2AjtJQW4FwmNcY4BZBQ
 tRKiP7rsYnKuvM1urv1B0sAA0zkNFjnXppJ5xia9Nk0ouHVDAdYKg6sRRYs1FRlOCWPyp1sR+pQ
 AiFQXnARz5EjvaMkDcbYNKCeuJuiWM27M1uHtE0hYHHeQ9nI7z/gVBSGKt/07WvaBd+NP3RjPJi
 W1y+f9Iz0mnao0vquG9UkO+dMd5ixcSBIqMIlsEm2Q1Bt69AzlTduOPa2mrC5cfIhPR04BGAfT+
 mHwtyktSYjB7R/3shbi+xAxNgFFUsUXyZQOvKvVPnKs3DEpRk2KZmnvTyOshY4WXCZ7xb2aRRV4
 ZUew8rFzA9Pr0qhI/U14oP4wpgs++3X3MErWkp/FnfKR69SNhWU+RaRzHuSHm/lxh0snXDRfBq+
 LB2I4JHffSE4PLFuxg7Osz7e9l4ct4lKKL+hVsi8k=
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id
 ffacd0b85a97d-4abb47b0f64mr86267323f8f.37.1796133377413; 
 Tue, 01 Dec 2026 05:56:17 -0800 (PST)
X-Received: by 2002:a05:6000:2506:b0:48d:ba3b:af36 with SMTP id
 ffacd0b85a97d-4abb47b0f64mr86267229f8f.37.1796133376747; 
 Tue, 01 Dec 2026 05:56:16 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c50sm70153353f8f.37.2026.12.01.05.56.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:56:16 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 2/5] drm/verisilicon: fix DC8200 primary plane
 disable clearing FB_EN
In-Reply-To: <20261118153448.375639-3-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-3-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 14:56:15 +0100
Message-ID: <xlv1zeupp0jk.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Nf68FspprlSziVyUhG3g1VxxvdFj-FvDgbjLHP7xrcY_1796133378
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> From: Joey Lu <a0987203069@gmail.com>
>
> vs_primary_plane_atomic_disable() calls regmap_set_bits() on
> VSDC_FB_CONFIG_EX_FB_EN instead of regmap_clear_bits(), so disabling
> the primary plane on DC8200-family hardware actually leaves the
> framebuffer enable bit instead of clearing it.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Signed-off-by: Joey Lu <a0987203069@gmail.com>
> [Icenowy: rebased and reworked the commit message]
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  drivers/gpu/drm/verisilicon/vs_primary_plane.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/verisilicon/vs_primary_plane.c b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
> index 95f4a06039e76..c12fe54096c33 100644
> --- a/drivers/gpu/drm/verisilicon/vs_primary_plane.c
> +++ b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
> @@ -89,8 +89,8 @@ static void vs_primary_plane_atomic_disable(struct drm_plane *plane,
>  	unsigned int output = vcrtc->id;
>  	struct vs_dc *dc = vcrtc->dc;
>  
> -	regmap_set_bits(dc->regs, VSDC_FB_CONFIG_EX(output),
> -			VSDC_FB_CONFIG_EX_FB_EN);
> +	regmap_clear_bits(dc->regs, VSDC_FB_CONFIG_EX(output),
> +			  VSDC_FB_CONFIG_EX_FB_EN);

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
