Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E240C606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 08:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PW0Dfzxt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53C8210E77B;
	Sun, 27 Dec 2026 08:00:10 +0000 (UTC)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com
 [209.85.221.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6758F10E3BC
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 08:00:04 +0000 (UTC)
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so2471398f8f.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 00:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798358403; x=1798963203; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MojNtHnFfCKxvH0/dy6PmNM49N4i6CIoE4VFx8+eIlE=;
 b=PW0DfzxtEICdIOnnH3oMboOSblq/n+8rUpfXNE23z1Bi2yx5SGaeMSKJ4srDMmoZii
 jbti0UhhQrT6/92J+QF0fF1LJJABGZVDIZkp4MwMrNy7U+LClwBNHQ9PalvEdgOeKNnV
 grMIO7G/3vMJc6izqOZ6KTQNqVwNwDiIqj82gwsnmwSg72/JcFyVU1yNsobIKHpWpko9
 XRwZV02EtIcdftBgLPzksZrUqH/DcjZvdj+7tW9v23OsKJi/6q6WGh1MpGneO8cJIlXZ
 XkLHoEIp5OgSjNNhmuiGO0K9TYL4JjybKAr7doO/vEuqoqAZoEijPl8+V8tVHFZpivbg
 W7Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798358403; x=1798963203;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=MojNtHnFfCKxvH0/dy6PmNM49N4i6CIoE4VFx8+eIlE=;
 b=yu/j3AwwmvLNW85IEtArRLLdKYUGOTZMwPKjMkFgWU9e/iJVQQKRxl1nhOnDJsDIy7
 7ClvI0J860oEMraRUjBhqsTDYrdKiGaAIF1eEIJU1BxI2lRLU1OA5T1DVWOuyYGG/2bZ
 7ZWNGPrXuaR45f0oyAAj7xdkv2AHtOvfGvBhl/nuB1X51FBetlIXcaOCSPzfe5QuM+m4
 nyVwjfdndTtXEXVxBmS7aPfQ+Ielk+hAqDV0N2UFTnx0iYlLoaf/i3tk1yUXLBDzoo/U
 WQn5Jfq37yd6m0v7Thuwn1FxEQO1kTtaVAbC+PFrtzC7HhZdZlugFthKzdLgzC7Uf3fT
 WUiw==
X-Forwarded-Encrypted: i=1;
 AL+hErFKccMudoownAdKMke9DnEYpnqZpaYUoUTsWzs8JeEAYkLeAuyComF6trNXetaE9aS4MprXGKebLAE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIw1sMHAIphrQ+ihUzCBYbgPHT6psDxaHaNzWz8uBRW1YdMZXH
 14F6YvurSx5IrSQ56bDBsorv6lXpW6H81dzJoRnzLWVz+Cdzk7yBIZBHvMKpAQja/Bw=
X-Gm-Gg: AZFdTZdoiOTRFsVDlF/EjejqOljQ1c5M6MnP6SKb97EOseYSyL13PaUc+KNWdhRM+9e
 r7MxYDSzu2kCg4QdKGWe0P8urV5GySQn0D8nLorWbuFr6e6vqXIkIBGnEr1Lao1v5VtaGmwY+vB
 5H+/iOzAPNzDJ324840WbTuab5M6YIiKGRAE8O0xjJt/UlYx3Kizi4Eb8fuQXw9T7p/Iulw3DYB
 W1eygz6wcRjE6QKsi9TnqA1Q5tvVH6nQHybXfBaWdKPHn0NNRehGb3UD/Yvz4g7IHM6uSwAIjbQ
 RtNE+FgYDUm4Mk6zoArjOp6ZrttUBbBMDA77Kom+HuqQ3+clgfEey/14CHPVdLPhtcr5aR3LqQI
 e+8TFw1u6Gy9TesXREfi/3R1Ld2cmoj8j8BSwUjWmUEvDvBnylrQd1VKX8V6vM/BDf0M9rHzM1f
 3ml6hUebZedw8H/Wa3l15VVLOJfbB00TLK3sA+aYiKpYjOmgH1vPLQAXuheA81RO/xHpIRRHRB+
 n3PxsFkGBRBDo6AOVo40RnuRTObOX6MAncDWDqhVCl4My1kX4foYeLDC+1fULYJJSJnoI7BZelL
 GAvLxhkHpwOYhEca9KyXr5Y0XyxJfB/7YHFleWBC1wdcHt7SfuBR/ILwaRaH71CGupNn8f+Eqw=
 =
X-Received: by 2002:a05:6000:3109:b0:4f1:3f11:970e with SMTP id
 ffacd0b85a97d-4f13f11973amr19235405f8f.18.1798358402145; 
 Sun, 27 Dec 2026 00:00:02 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f14e68a620sm22122504f8f.2.2026.12.26.23.59.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 00:00:00 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Hwangyu Choi <asdsxc@nate.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 =?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/vkms: Don't fail the module load if the default
 device fails
Date: Sun, 27 Dec 2026 08:59:51 +0100
Message-ID: <azDBwlaAn6KrQxCa@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227043219.1238-1-asdsxc@nate.com>
References: <20261227043219.1238-1-asdsxc@nate.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Sun, Dec 27, 2026 at 01:32:19PM +0900, Hwangyu Choi wrote:
> vkms_init() registers the configfs subsystem first, and then creates
> the default device. When vkms_config_default_create() or vkms_create()
> fails, vkms_init() returns the error without unregistering configfs.
> The failed load frees the module, but vkms_subsys in that freed memory
> stays linked in the configfs subsystem list.
> 
> I hit this when I tested the error paths with fault injection (failslab
> with the stack filter, to make vkms_create() fail with -ENOMEM). After
> the failed load, there are two problems:
> 
> 1) Loading vkms again gives a list corruption warning, and the load
>    fails with -EBUSY:
> 
>   list_add corruption. prev->next should be next (ffffffffb9f7a1d0), but was ffffffffc0a6e0c0. (prev=ffffffffc0a6e0c0).
>   WARNING: lib/list_debug.c:32 at __list_add_valid_or_report+0x14b/0x1d0, CPU#2: insmod/1112
>   Call Trace:
>    link_group+0xb3/0x2d0
>    configfs_register_subsystem+0xc8/0x530
>    vkms_configfs_register+0x39/0x50 [vkms]
>    vkms_init+0x16/0xff0 [vkms]
>    do_one_initcall+0xc6/0x560
>    do_init_module+0x30b/0x940
>    load_module+0x5e9f/0x7f90
> 
> 2) mkdir in the stale /sys/kernel/config/vkms accesses the freed module
>    memory and gives an oops (needs root):
> 
>   BUG: unable to handle page fault for address: fffffbfff815ac17
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:kasan_check_range+0x194/0x200
>   Call Trace:
>    __kasan_check_write+0x14/0x30
>    config_item_get+0x26/0x70
>    configfs_mkdir+0x283/0xf30
>    vfs_mkdir+0x2ae/0x730
>    filename_mkdirat+0x3ee/0x5f0
>    __x64_sys_mkdir+0x6c/0xa0
> 
> Unregistering configfs on these error paths is not enough. While
> vkms_init() creates the default device, userspace can already create a
> configfs device or open /dev/dri/cardN, and a failed module init frees
> the module anyway. Registering configfs last only moves the problem to
> the card.
> 
> So don't fail the module load when the default device cannot be
> created. Log the error and return 0. vkms stays loaded in the same state
> as with create_default_dev=0, and devices can still be created via
> configfs. A failure in vkms_configfs_register() still fails the load.
> 
> This can also happen without fault injection, when an LSM denies the
> sysfs node of the default device in security_kernfs_init_security().
> 
> Fixes: 13fc9b9745cc ("drm/vkms: Add and remove VKMS instances via configfs")
> Cc: José Expósito <jose.exposito89@gmail.com>
> Signed-off-by: Hwangyu Choi <asdsxc@nate.com>
> ---
> Found with an AI coding assistant (Claude Code, Claude Opus 5.5) while it
> ran automated fault injection tests in a QEMU VM. It reported the bug
> and drafted the fix and this changelog. I reviewed the ways to fix it,
> had it test them, and chose this one. I reviewed the code and the test
> logs, and I take responsibility for this patch.
> 
> Testing (x86_64 QEMU, drm-misc-next 5eb3613c6c87):
> - Found with KASAN and failslab (stack filter) while testing the
>   drm_minor_alloc() fix [1] with vkms as a second driver.
> - With this patch (KASAN off, kmemleak and UBSAN on): when each slab
>   allocation under drm_sysfs_minor_alloc() fails, the load succeeds
>   without the default device, a configfs device works, and the unload
>   is clean. When each one under configfs_register_subsystem() fails,
>   the load fails cleanly and the next load works.
> - A mkdir loop and a process holding the card during a failed load:
>   no oops (the card case oopses on the first try without this patch).
> - A BPF LSM program that denies only /sys/devices/faux/vkms, without
>   failslab: without this patch configfs is left behind; with it the
>   load succeeds and a configfs device works.
> - Two unrelated reports also happen without this patch: a WARNING in
>   drm_mode_object_unregister() (drm_dev_register() does not clear
>   dev->registered on its error path), and UBSAN in
>   drm_connector_cleanup() (the hdmi/writeback union, pointed out by
>   Sashiko [2]).
> 
> If you prefer that the load still fails, I also tested unregistering
> configfs on the error paths and rejecting mkdir with -EBUSY until
> vkms_init() is done. It closes the configfs case, but not the card case.
>

Failed module init must fail the load.

vkms_init() returns the error instead of logging it and returning 0.
Returning 0 turns a failed init into a silent success, with the requested
default device missing.

The card case belongs to the core module unloader, not to the driver: the
unload path already waits for references to drain before freeing a module,
and the init-failure path is missing that step.

Nit: core is already fixing this,
https://lore.kernel.org/all/20261207114202.3068-1-mjambigi@linux.ibm.com/

vkms only needs to unregister configfs on the error paths and return the
error.

> Note for Louis: in your v8 series, Sashiko pointed out that the
> vkms_init() error paths also need rcu_barrier() with patch 15/42 [3].
> With this patch the module is not freed when the default device fails,
> so only vkms_exit() needs to wait.
> 
> [1] https://lore.kernel.org/all/20260929094322.1874-1-shechenglong@xfusion.com/
> [2] https://lore.kernel.org/all/sashiko-outbox-234745@kernel.org/
> [3] https://lore.kernel.org/all/20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com/
> 
>  drivers/gpu/drm/vkms/vkms_drv.c | 17 ++++++++++++++---
>  1 file changed, 14 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ff..15406a33bd 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -229,20 +229,31 @@ static int __init vkms_init(void)
>  	if (!create_default_dev)
>  		return 0;
> 
> +	/*
> +	 * Do not fail the module load if the default device cannot be created.
> +	 * A failed load frees the module right away, even if userspace already
> +	 * uses configfs or the device. Devices can still be created via configfs.
> +	 */
>  	config = vkms_config_default_create(enable_cursor, enable_writeback,
>  					    enable_overlay, enable_plane_pipeline);
> -	if (IS_ERR(config))
> -		return PTR_ERR(config);
> +	if (IS_ERR(config)) {
> +		ret = PTR_ERR(config);
> +		goto out_err;
> +	}
> 
>  	ret = vkms_create(config);
>  	if (ret) {
>  		vkms_config_destroy(config);
> -		return ret;
> +		goto out_err;
>  	}
> 
>  	default_config = config;
> 
>  	return 0;
> +
> +out_err:
> +	DRM_ERROR("Failed to create the default device: %d\n", ret);
> +	return 0;
>  }
> 
>  void vkms_destroy(struct vkms_config *config)
> 
> 

Thanks,
Oarora
