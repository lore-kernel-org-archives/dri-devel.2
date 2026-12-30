Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B49F606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WjIhIbru
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8652710E298;
	Wed, 30 Dec 2026 14:53:01 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9045A10E298
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:52:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 52BA31A1CB9;
 Wed, 30 Dec 2026 14:52:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1C0A3604C9;
 Wed, 30 Dec 2026 14:52:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 227B211550051; Wed, 30 Dec 2026 15:52:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798642368; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=84BN9fg0Sfbs/YsY6RinG25XqgCQjn1mYb0/pjA1sok=;
 b=WjIhIbruyB0XifPUtUXpYel7DQKHXNPOoMJRVzcvnO6t36OJ5gaYOeK0Vs+f8HgaZIYyVb
 ZYQLxmvC8joTygQpgbkYos4pLX32fGN1ZZRCCVm0hJ6CK7fbxVEnIba2h9ClvRl60RYhyC
 SlUjD+dH/8hePTy+kvxY365WEEd9Qj0La/1QM9l0VGCEpaUnjMvY2SfN5MYl3DRRoP99sz
 oKJTX6CAMueb4gikoozf/AMXH4Ch42yaP4VmXpkgSyIYrSFlXFnZPD8MH9R2zMfrhT7HiM
 nBsru7hTKCpGAHBRZoj6+kspbLmLYwYp3heq4uviSuDbkuTI6IZ3/AgGZJMJ4A==
Message-ID: <273c876d-67bd-464a-a390-8d05883b18c9@bootlin.com>
Date: Wed, 30 Dec 2026 15:52:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: Fix vertical block step calculation
To: yaolu@kylinos.cn
Cc: hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 dri-devel@lists.freedesktop.org
References: <20261221071738.601825-1-yaolu@kylinos.cn>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261221071738.601825-1-yaolu@kylinos.cn>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 21/12/2026 à 08:17, yaolu@kylinos.cn a écrit :
> From: Lu Yao <yaolu@kylinos.cn>
> 
> Moving vertically advances by one block row, which is
> pitches[plane_index] * block_height bytes, but the function
> uses block_width instead.
> 
> Use drm_format_info_block_height() for both vertical directions.
> 
> Fixes: b52fd27356af ("drm/vkms: Introduce pixel_read_direction enum")
> Signed-off-by: Lu Yao <yaolu@kylinos.cn>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/vkms_formats.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
> index a7cf88c4a899..4fa047170e7b 100644
> --- a/drivers/gpu/drm/vkms/vkms_formats.c
> +++ b/drivers/gpu/drm/vkms/vkms_formats.c
> @@ -103,11 +103,11 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
>   	case READ_RIGHT_TO_LEFT:
>   		return -fb->format->char_per_block[plane_index];
>   	case READ_TOP_TO_BOTTOM:
> -		return (int)fb->pitches[plane_index] * drm_format_info_block_width(fb->format,
> -										   plane_index);
> +		return (int)fb->pitches[plane_index] *
> +		       drm_format_info_block_height(fb->format, plane_index);
>   	case READ_BOTTOM_TO_TOP:
> -		return -(int)fb->pitches[plane_index] * drm_format_info_block_width(fb->format,
> -										    plane_index);
> +		return -(int)fb->pitches[plane_index] *
> +		       drm_format_info_block_height(fb->format, plane_index);
>   	}
>   
>   	return 0;

