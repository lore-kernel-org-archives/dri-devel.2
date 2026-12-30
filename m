Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2DC606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bq7FDmQv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D339E10E2E4;
	Wed, 30 Dec 2026 14:53:13 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AF8C10E68F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:53:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E354D1A1CB9;
 Wed, 30 Dec 2026 14:53:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A5464604C9;
 Wed, 30 Dec 2026 14:53:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1CC5F11550051; Wed, 30 Dec 2026 15:52:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798642379; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=q5LFGRpnpGt2Kcm3XY+VQ2W8k+PMf648tHfQmSqEYhQ=;
 b=bq7FDmQvLcnXgszn5Z4mObQ7nmzL7mdXpFDUU6HVTUiLz+Bo6h5H1i8VCbs8FGW+KPnGka
 utFxN1BCo/H2vs9FaIP34+QMlimUuWBF4h7Bk0fY6EBEEGzg2B5vYaZgPE2yrX0k+Q9xMo
 jKKy+LGNxAEV4HpLI/RTLV0b/7LzpXlTTNzTyMOKF+lddGb40s+9Lbv6CokRoLZQixotgu
 iuDiCKTnU46DQeYhCgenAOjWjYt+rM2YbnjNNq/3XqV+ZoRqF7snENGnvtCAOOKdH1nuhY
 itfBCCHlzjltmTgp8WUBCzY03JUZ3na85VkhTn3rgPrXgHeHNnWYc+FENvroMg==
Message-ID: <e1ce00bf-34e5-4203-99bc-96e6424479be@bootlin.com>
Date: Wed, 30 Dec 2026 15:52:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: Register configfs last in vkms_init()
To: sashiko-reviews@lists.linux.dev, Hwangyu Choi <asdsxc@nate.com>
Cc: dri-devel@lists.freedesktop.org
References: <20261227115308.1432-1-asdsxc@nate.com>
 <sashiko-outbox-289565@kernel.org>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-289565@kernel.org>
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



Le 27/12/2026 à 13:03, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/vkms: vkms_init() exposes DRM/fbdev devices before
>    configfs registration
> --
> 
> commit fed21146b91be8e4b9a3c0b4df86e7d08ad4ab22
> Author: Hwangyu Choi <asdsxc@nate.com>
> 
> drm/vkms: Register configfs last in vkms_init()
> 
> This commit moves vkms_configfs_register() to the end of vkms_init() so
> that configfs is only registered after creating the default VKMS device,
> tearing down the default device if configfs registration fails.
> 
>> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
>> index f851cef4ffa68..dcee3d482ef8a 100644
>> --- a/drivers/gpu/drm/vkms/vkms_drv.c
>> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> 
> [ ... ]
> 
>> @@ -235,14 +231,27 @@ static int __init vkms_init(void)
>>   		return PTR_ERR(config);
>>   
>>   	ret = vkms_create(config);
>> -	if (ret) {
>> -		vkms_config_destroy(config);
>> -		return ret;
>> -	}
>> +	if (ret)
>> +		goto out_config;
>> +
>> +	/*
>> +	 * Register configfs last. Once it is registered, userspace can create
>> +	 * devices that hold module references, and a failed init cannot
>> +	 * remove them.
>> +	 */
>> +	ret = vkms_configfs_register();
>> +	if (ret)
>> +		goto out_destroy;
>>   
>>   	default_config = config;
>>   
>>   	return 0;
>> +
>> +out_destroy:
>> +	vkms_destroy(config);
>> +out_config:
>> +	vkms_config_destroy(config);
>> +	return ret;
>>   }
> 
> [Severity: Medium]
> Can calling vkms_create() before vkms_configfs_register() cause a
> use-after-free of the module and vkms_config if configfs registration
> fails?
> 
> vkms_create() publishes /dev/dri/cardX via drm_dev_register() while
> vkms_init() is still in MODULE_STATE_COMING.  Because module_is_live()
> is true in that state, userspace can open the device and take a module
> reference via drm_stub_open() before vkms_configfs_register() runs.
> 
> CPU0                              CPU1
> do_init_module()
>    vkms_init()
>      vkms_create(config)
>        drm_dev_register()
>                                    open("/dev/dri/cardX")
>                                      drm_stub_open()
>                                        fops_get(vkms_driver_fops)
>      vkms_configfs_register()
>        /* fails */
>      vkms_destroy(config)
>      vkms_config_destroy(config)
>    free_module(mod)
>                                    ioctl() / close()
>                                      vkms_driver_fops  <-- use-after-free
> 
> On a failed init, do_init_module() drops only its own module reference
> and calls free_module() without waiting for open file descriptors.  Any
> later ioctl or close on that fd then dereferences freed module memory;
> /dev/fbX registered by drm_client_setup() has the same problem.
> 
> Even with the pending module-loader patch that waits for module
> references, an open fd keeps insmod blocked.  Because vkms_destroy()
> uses drm_dev_unregister() rather than drm_dev_unplug(), an ioctl on the
> open fd can also reach vkms_connector_detect() and use freed config.
> 

This is maybe an issue, but this patch is already an improvement of the 
situation.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

