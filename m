Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A90606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KgNOL4oQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EAAE10E953;
	Fri, 11 Dec 2026 13:10:24 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 670B910E953
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:10:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id BECB14E4196B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:10:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8C01760223;
 Fri, 11 Dec 2026 13:10:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A3E5711ED00A9; Fri, 11 Dec 2026 14:10:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796994615; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=yJ+J83sRHgrZ6RNxqg8y17Cpqt2fwANwZcbhp90ut60=;
 b=KgNOL4oQDySAChATPNLCg4wx1GYJBXXsS7gFQcJSw5OeWdPFbDcWL4WI1qg04zkUBcb9u9
 RVYsZhjG4YgbfNeUD1rf2KpC0uLWp26WQ6bvyzSBazOzDuQ8JSxDZmfEINtmXcKVcbrQ6G
 IIOm29zVqDPC3ZZxBSk4i9GtuYlQRN8BCyohTx121uzrTuOjjSm0x792N8coW3XcaMHk16
 6LAiCzblHBAcu6XuCWKGB4G4J38yknOHOsaJ3N9qM6msvSx9u/EtJzbGoUA+23RZ/aoKJF
 j8aHTBetndWzSZfNnujvjU4DnULBZMAP5koijTMVfSqRSqG+ci8DP3PVh86Tew==
Message-ID: <a3ad36ab-2b1a-4d68-9a0d-a239d74ec29f@bootlin.com>
Date: Fri, 11 Dec 2026 14:10:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: Set preferred_depth to 24 for XRGB8888
 default
To: Karthik Sarvan <karthiks1mail@gmail.com>, dri-devel@lists.freedesktop.org
Cc: tzimmermann@suse.de, melissa.srw@gmail.com, simona@ffwll.ch,
 oaroraetimis@gmail.com
References: <20261107090238.18181-1-karthiks1mail@gmail.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261107090238.18181-1-karthiks1mail@gmail.com>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 07/11/2026 à 10:02, Karthik Sarvan a écrit :
> VKMS defaults to XRGB8888, which has a color depth of 24 bits stored
> in a 32 bpp container. Setting preferred_depth to 24 reports the actual
> depth to userspace (such as Xorg) via DRM_CAP_DUMB_PREFERRED_DEPTH
> rather than returning 0, while keeping the fbdev default intact.
> 
> Signed-off-by: Karthik Sarvan <karthiks1mail@gmail.com>
> Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
> v2:
> - Add commit description (Thomas Zimmermann).
> - Collect Reviewed-by from Oarora Etimis.
> - Resend as standalone thread per reviewer request.
> 
>   drivers/gpu/drm/vkms/vkms_drv.c | 8 ++------
>   1 file changed, 2 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index 5a640b531d88..10337889b1b0 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -146,12 +146,8 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
>   	dev->mode_config.max_height = YRES_MAX;
>   	dev->mode_config.cursor_width = 512;
>   	dev->mode_config.cursor_height = 512;
> -	/*
> -	 * FIXME: There's a confusion between bpp and depth between this and
> -	 * fbdev helpers. We have to go with 0, meaning "pick the default",
> -	 * which is XRGB8888 in all cases.
> -	 */
> -	dev->mode_config.preferred_depth = 0;
> +	/* XRGB8888 has 24 bits of color data stored in 32 bits per pixel. */
> +	dev->mode_config.preferred_depth = 24;
>   	dev->mode_config.helper_private = &vkms_mode_config_helpers;
>   
>   	return vkms_output_init(vkmsdev);

