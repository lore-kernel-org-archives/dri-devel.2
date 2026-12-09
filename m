Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DE6606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FEYLUD3H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC31310E7D9;
	Wed,  9 Dec 2026 13:19:40 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06B5B10E7D9
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 13:19:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 38AA24E4192B;
 Wed,  9 Dec 2026 13:19:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E3FA3601DE;
 Wed,  9 Dec 2026 13:19:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9E8A011ED1661; Wed, 09 Dec 2026 14:19:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796822368; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=83iQgXEro+RhXKQPgueUUO+rylOcX5Ru4KUnLLDk3Lw=;
 b=FEYLUD3H68ATywXGofjL2cCRiXL42o7rbk2vL/jtPq8oii6HFzSRbpWh3g37uIvkRLRPuM
 F44ikkUkKeReI8Gczph01esfYUlEQcqBmC3vsL4Lia+8y0/zEB90KhRwJEG5R0Bd793y9b
 HLiGxWfS8ZcgpeDnkgw9Ko6PI+NWuAD7MzJzOgAzHwQp8mCtZ7FzcQXeZAAbT0U6bLW8Z7
 nXx8W54pcVoQhTCzREIOQB5tLHXgV7y4AVitU5jJGm4ZiM5SWrML5wGBrpap84Ai+2uJJ+
 YbuDN9S6TyyLpsWCSLAuKHNBQgqpVgy/vzdLAOy1O5JmsISWt5Fxn4PggFNzTw==
Message-ID: <e2c14d16-15fd-468f-8224-1a87c21c2cda@bootlin.com>
Date: Wed, 9 Dec 2026 14:19:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Harry Wentland <harry.wentland@amd.com>,
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261209090712.478143-1-oaroraetimis@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 09/12/2026 à 10:07, Oarora Etimis a écrit :
> drm_vblank_init() registers its drmm release before vkms_modeset_init()
> allocates the CRTCs, so the CRTCs are freed before the vblank timer is
> canceled. An in-flight commit can re-enable a CRTC after
> drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
> then runs on freed memory at the final drm_dev_put().
> 
> Call drm_vblank_init() after vkms_modeset_init().
> 
> Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/vkms_drv.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index 28b99511f186..6b44ad9cecad 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -192,6 +192,10 @@ int vkms_create(struct vkms_config *config)
>   		goto out_devres;
>   	}
>   
> +	ret = vkms_modeset_init(vkms_device);
> +	if (ret)
> +		goto out_devres;
> +
>   	ret = drm_vblank_init(&vkms_device->drm,
>   			      vkms_config_get_num_crtcs(config));
>   	if (ret) {
> @@ -199,10 +203,6 @@ int vkms_create(struct vkms_config *config)
>   		goto out_devres;
>   	}
>   
> -	ret = vkms_modeset_init(vkms_device);
> -	if (ret)
> -		goto out_devres;
> -
>   	vkms_config_register_debugfs(vkms_device);
>   
>   	ret = drm_dev_register(&vkms_device->drm, 0);

