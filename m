Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E3C606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 12:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAM49ZKb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19E5110E452;
	Sun, 27 Dec 2026 12:03:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC6FA10E452
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:03:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 707D440BB3;
 Sun, 27 Dec 2026 12:03:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402CF1F000D9;
 Sun, 27 Dec 2026 12:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798373029;
 bh=8Z6kxUQyMOKU8TgBBIO/+AhH2gDMTVCPsCzyvGkDmGQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GAM49ZKbZBqgxZKETatnp1/BvqBDVT9lUeaQYo1+JJducMEZz2+wgizFKxYaoqTKb
 PrpcuAtF5yGrZl5wSdd9fxjaxVIPpJgAr09NRgtK2ZKguMyp+MGXRQmyK7lcTTgCwC
 pMmE+dtonoUQZy3YkKNyJPyNpy3ITtQCXVZwelJUpIhp8KEbAbJnRfwtOTY3t6nLP0
 1dF/Fy8qk+54yltmpPi7F1MDuuNobM7bEcv9IctcRz0wUZL8ZyoHU0nWGSJqW2KFoE
 btYsXUb61ytKsgeV6CsHobmY8cicozQ5kIOmZfRd2THS7u4mvkPhR30cB8xs5sJUBE
 uMxXMBWu2gl9g==
Message-ID: <sashiko-outbox-289565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/vkms: Register configfs last in vkms_init()
To: "Hwangyu Choi" <asdsxc@nate.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261227115308.1432-1-asdsxc@nate.com>
References: <20261227115308.1432-1-asdsxc@nate.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 12:03:48 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/vkms: vkms_init() exposes DRM/fbdev devices before
  configfs registration
--

commit fed21146b91be8e4b9a3c0b4df86e7d08ad4ab22
Author: Hwangyu Choi <asdsxc@nate.com>

drm/vkms: Register configfs last in vkms_init()

This commit moves vkms_configfs_register() to the end of vkms_init() so
that configfs is only registered after creating the default VKMS device,
tearing down the default device if configfs registration fails.

> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_=
drv.c
> index f851cef4ffa68..dcee3d482ef8a 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c

[ ... ]

> @@ -235,14 +231,27 @@ static int __init vkms_init(void)
>  		return PTR_ERR(config);
> =20
>  	ret =3D vkms_create(config);
> -	if (ret) {
> -		vkms_config_destroy(config);
> -		return ret;
> -	}
> +	if (ret)
> +		goto out_config;
> +
> +	/*
> +	 * Register configfs last. Once it is registered, userspace can create
> +	 * devices that hold module references, and a failed init cannot
> +	 * remove them.
> +	 */
> +	ret =3D vkms_configfs_register();
> +	if (ret)
> +		goto out_destroy;
> =20
>  	default_config =3D config;
> =20
>  	return 0;
> +
> +out_destroy:
> +	vkms_destroy(config);
> +out_config:
> +	vkms_config_destroy(config);
> +	return ret;
>  }

[Severity: Medium]
Can calling vkms_create() before vkms_configfs_register() cause a
use-after-free of the module and vkms_config if configfs registration
fails?

vkms_create() publishes /dev/dri/cardX via drm_dev_register() while
vkms_init() is still in MODULE_STATE_COMING.  Because module_is_live()
is true in that state, userspace can open the device and take a module
reference via drm_stub_open() before vkms_configfs_register() runs.

CPU0                              CPU1
do_init_module()
  vkms_init()
    vkms_create(config)
      drm_dev_register()
                                  open("/dev/dri/cardX")
                                    drm_stub_open()
                                      fops_get(vkms_driver_fops)
    vkms_configfs_register()
      /* fails */
    vkms_destroy(config)
    vkms_config_destroy(config)
  free_module(mod)
                                  ioctl() / close()
                                    vkms_driver_fops  <-- use-after-free

On a failed init, do_init_module() drops only its own module reference
and calls free_module() without waiting for open file descriptors.  Any
later ioctl or close on that fd then dereferences freed module memory;
/dev/fbX registered by drm_client_setup() has the same problem.

Even with the pending module-loader patch that waits for module
references, an open fd keeps insmod blocked.  Because vkms_destroy()
uses drm_dev_unregister() rather than drm_dev_unplug(), an ioctl on the
open fd can also reach vkms_connector_detect() and use freed config.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227115308.1432=
-1-asdsxc@nate.com?part=3D1
