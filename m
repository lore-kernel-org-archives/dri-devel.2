Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B91606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FEBpgzjm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D126B10FCB0;
	Tue,  8 Dec 2026 16:14:10 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFB3610FCB0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:14:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B1FDEC08C97;
 Tue,  8 Dec 2026 16:14:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0C0B260259;
 Tue,  8 Dec 2026 16:14:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C3C5A11EA0A90; Tue, 08 Dec 2026 17:13:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796746442; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=O4xW/5PT5IMNw2rAxrEBVIzB7y4YyGjHDxv0RSpjtI8=;
 b=FEBpgzjmkk2xDzhZFfno4owJ6mG/zgqqZCWVeAXM7F7fYW1qw2AO4Bx9GRe9bsBo8qR5IX
 ImeX5vqL1XgCxajNZ2jrv9K6RU98o6Gm/QT78ic4hz+twZhzE9pyiaU6AtzyxV4ixviFcw
 83rRxIp1G7FkuaoDR85Ur9ln3dlnE4otdjP4kIrCofFlhQPfDR3aSzUwSEd0IYbRW9MB+x
 +56s9qKq/BySsIXAUrDQttz0/G1IWZjIqdDVj0gTe8lYGfUNzSYadK1j8sV/HPRglozkge
 2peyWGB+ch0DbxosEgVSswlwjr96xV1wReO05t5F1bKPaewHGnWR2/wNJBlWEA==
Message-ID: <83666b9e-46e6-4e9f-9712-463507830f2d@bootlin.com>
Date: Tue, 8 Dec 2026 17:13:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/vkms: Use drm_dev_unplug() for ConfigFS device
 removal
To: Sebastian Wick <sebastian.wick@redhat.com>, dri-devel@lists.freedesktop.org
Cc: hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, Oarora Etimis <oaroraetimis@gmail.com>
References: <20261205001701.1125045-1-sebastian.wick@redhat.com>
 <20261205001701.1125045-3-sebastian.wick@redhat.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261205001701.1125045-3-sebastian.wick@redhat.com>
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



Le 05/12/2026 à 01:17, Sebastian Wick a écrit :
> VKMS ConfigFS devices can be disabled while userspace still holds open
> file descriptors. Using drm_dev_unregister() leaves the device in a
> state where ioctls are still accepted but internal locks can contend
> with the teardown path. Specifically, drmModeGetConnector() triggers
> fill_modes which acquires mode_config locks that contend with
> drm_atomic_helper_shutdown().
> 
> Use drm_dev_unplug() instead, which marks the device as unplugged so
> the ioctl layer rejects subsequent calls with -ENODEV. The previous
> commit added drm_dev_enter()/drm_dev_exit() guards to vkms callbacks,
> so synchronize_srcu() in drm_dev_unplug() properly waits for any
> in-flight operations before the teardown proceeds.
> 
> Signed-off-by: Sebastian Wick <sebastian.wick@redhat.com>
> Acked-by: Maxime Ripard <mripard@kernel.org>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
> ---
>   drivers/gpu/drm/vkms/vkms_drv.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index 5a640b531d88..716f9c966c21 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -259,7 +259,7 @@ void vkms_destroy(struct vkms_config *config)
>   
>   	fdev = config->dev->faux_dev;
>   
> -	drm_dev_unregister(&config->dev->drm);
> +	drm_dev_unplug(&config->dev->drm);
>   	drm_atomic_helper_shutdown(&config->dev->drm);
>   	devres_release_group(&fdev->dev, NULL);
>   	faux_device_destroy(fdev);

