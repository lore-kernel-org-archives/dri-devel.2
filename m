Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FFE606A687
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZNAlnDkB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7883310E7E2;
	Wed, 30 Dec 2026 15:00:59 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5A8410E7E2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 15:00:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8D99EC18147;
 Wed, 30 Dec 2026 15:00:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 37449604C9;
 Wed, 30 Dec 2026 15:00:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7376511550051; Wed, 30 Dec 2026 16:00:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798642846; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=EfJrK0FHPmEdeznj6D4vIs1xeXWw+ppfIc3hpePq3cM=;
 b=ZNAlnDkBO4k0rFXY4c12V6KPy43mV5zg+zifALAEyWJquYlEarGrPFThH8ktsOkDHICjsJ
 JZSQqCbUitjYRJoS7Fg5wTAW/lKx6Skd9a6icS3VWS1AJd2TghirYvc9n1ObOftkKNt6ge
 7bGkrKKm3VSLR8kTKiLSHOArw8iCiI8/1ehqiVrUIZXImhDn2wwMdDCpX1p+oGeCw8aabR
 h7Fw51gN1Wuqf43I1sBgnZqU1tt+Wh/URz7zKIiAzKfWJ8a22S0HQliRgbYK4kIUp1SLi9
 zQj/QzBBr8uu43+Mo0/FtfuRd02vXjwtclzC3SXnMxgyJ2271argduhuWU7aFw==
Message-ID: <f1324c50-c9e4-4f3d-b596-881457705851@bootlin.com>
Date: Wed, 30 Dec 2026 16:00:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 15/16] drm/vkms: Switch container_of helpers to
 container_of_const
To: Maxime Ripard <mripard@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>,
 Jocelyn Falempe <jfalempe@redhat.com>, =?UTF-8?Q?Jonas_=C3=85dahl?=
 <jadahl@redhat.com>, =?UTF-8?Q?Michel_D=C3=A4nzer?= <mdaenzer@redhat.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 Sebastian Wick <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>,
 Victoria Brekenfeld <victoria@system76.com>, Xaver Hugl
 <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261030-drm-reset-state-flag-v7-0-4e55eaeae683@kernel.org>
 <20261030-drm-reset-state-flag-v7-15-4e55eaeae683@kernel.org>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261030-drm-reset-state-flag-v7-15-4e55eaeae683@kernel.org>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 30/10/2026 à 11:27, Maxime Ripard a écrit :
> The vkms container_of helpers use container_of() which discards the
> const qualifier from the input pointer. This prevents passing a const
> state pointer to to_vkms_plane_state() without a cast, for instance
> in atomic_get_property which receives a const drm_plane_state.
> 
> Switch all four helpers to container_of_const() so the const qualifier
> is properly propagated to the result type.
> 
> Reviewed-by: Daniel Stone <daniels@collabora.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---
>   drivers/gpu/drm/vkms/vkms_drv.h | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
> index 381483aa4fb0..dea6cad3f1b9 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.h
> +++ b/drivers/gpu/drm/vkms/vkms_drv.h
> @@ -251,14 +251,14 @@ struct vkms_device {
>   
>   #define drm_crtc_to_vkms_output(target) \
> -	container_of(target, struct vkms_output, crtc)
> +	container_of_const(target, struct vkms_output, crtc)
>   
>   #define drm_device_to_vkms_device(target) \
> -	container_of(target, struct vkms_device, drm)
> +	container_of_const(target, struct vkms_device, drm)
>   
>   #define to_vkms_crtc_state(target)\
> -	container_of(target, struct vkms_crtc_state, base)
> +	container_of_const(target, struct vkms_crtc_state, base)
>   
>   #define to_vkms_plane_state(target)\
> -	container_of(target, struct vkms_plane_state, base.base)
> +	container_of_const(target, struct vkms_plane_state, base.base)
>   
>   /**
> 

