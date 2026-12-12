Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3854C606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErrGat+Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9800510E004;
	Sat, 12 Dec 2026 04:29:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04A4210E004
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 04:29:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8C5674087D;
 Sat, 12 Dec 2026 04:29:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6A51F01562;
 Sat, 12 Dec 2026 04:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797049745;
 bh=l+KB5z0tdW5m2fGWLHL5xGXU+tkhjXCqBjloux8luxc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ErrGat+QOlN+ewHdMOxzXc3ol8GjxYKRpLCy8Hexa13YbmkNastAU+r57+xnI++8z
 mN2367CXAVAr3Zxqv4FxX9BqKTXBlSSLflA0TV1thS9auBBdkuW8vM+8ZgqUEp0p73
 Q70A3loJMSfyS5PKopqJk6Zu97esMOHYVy8QiHQfbAbOgPRCpH9BrHiCmz0vHz3Ea0
 Gy3C97SEC21vA7XJbSwsNVOXau2LZo3ddS5Z9ZNHvVbfYiXx+d48wAw4FRivMUUCL4
 rAHbnU4g7FTeJQymFCGMo8kQabpiemWT71sZ3J63Rudtz0jF76xcTig/Jh01Twr8Tc
 tfjLHo8i8t4ig==
Message-ID: <sashiko-outbox-265012@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fbdev: radeonfb: set pdata->rinfo before registering
 backlight
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 04:29:04 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fbdev: radeonfb: CONFIG_PMAC_BACKLIGHT pdata->negative left
  after register
--

commit 4988735ef7deda109b8dd3fc09ddf06a209236fc
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

fbdev: radeonfb: set pdata->rinfo before registering backlight

This commit moves the initialization of pdata->rinfo and the chip-family
part of pdata->negative in radeonfb_bl_init() ahead of
backlight_device_register() so concurrent sysfs writes do not dereference
an uninitialized pdata->rinfo pointer.

> diff --git a/drivers/video/fbdev/aty/radeon_backlight.c b/drivers/video/f=
bdev/aty/radeon_backlight.c
> index 32d7f32db46a6..c0b34f6a1f700 100644
> --- a/drivers/video/fbdev/aty/radeon_backlight.c
> +++ b/drivers/video/fbdev/aty/radeon_backlight.c
> @@ -142,6 +142,17 @@ void radeonfb_bl_init(struct radeonfb_info *rinfo)
>  		goto error;
>  	}
> =20
> +	pdata->rinfo =3D rinfo;
> +
> +	/* Pardon me for that hack... maybe some day we can figure out in what
> +	 * direction backlight should work on a given panel?
> +	 */
> +	pdata->negative =3D
> +		(rinfo->family !=3D CHIP_FAMILY_RV200 &&
> +		 rinfo->family !=3D CHIP_FAMILY_RV250 &&
> +		 rinfo->family !=3D CHIP_FAMILY_RV280 &&
> +		 rinfo->family !=3D CHIP_FAMILY_RV350);
> +
>  	snprintf(name, sizeof(name), "radeonbl%d", rinfo->info->node);
> =20
>  	memset(&props, 0, sizeof(struct backlight_properties));
> @@ -155,17 +166,6 @@ void radeonfb_bl_init(struct radeonfb_info *rinfo)
>  		goto error;
>  	}
> =20
> -	pdata->rinfo =3D rinfo;
> -
> -	/* Pardon me for that hack... maybe some day we can figure out in what
> -	 * direction backlight should work on a given panel?
> -	 */
> -	pdata->negative =3D
> -		(rinfo->family !=3D CHIP_FAMILY_RV200 &&
> -		 rinfo->family !=3D CHIP_FAMILY_RV250 &&
> -		 rinfo->family !=3D CHIP_FAMILY_RV280 &&
> -		 rinfo->family !=3D CHIP_FAMILY_RV350);
> -
>  #ifdef CONFIG_PMAC_BACKLIGHT
>  	pdata->negative =3D pdata->negative ||
>  		of_machine_is_compatible("PowerBook4,3") ||

[Severity: Medium]
Should the CONFIG_PMAC_BACKLIGHT update to pdata->negative also be moved
ahead of backlight_device_register()?

backlight_device_register() publishes the device and sets new_bd->ops
before returning, so a concurrent sysfs brightness write can read
pdata->negative in radeon_bl_get_level_brightness() while
radeonfb_bl_init() is still updating it:

CPU0                              CPU1
radeonfb_bl_init()
  pdata->negative =3D 0;
  backlight_device_register(...)
    new_bd->ops =3D ops;
                                  brightness_store()
                                    radeon_bl_update_status()
                                      radeon_bl_get_level_brightness()
                                        if (pdata->negative)  <-- data race
  pdata->negative =3D ... ||
    of_machine_is_compatible(...);

On PowerBook4,3, PowerBook6,3, and PowerBook6,5, where the chip-family
check initially sets pdata->negative to 0, this leaves a data race on
pdata->negative and can program an inverted brightness level to
LVDS_GEN_CNTL.

Because of_machine_is_compatible() has no dependency on bd, moving the
CONFIG_PMAC_BACKLIGHT block ahead of backlight_device_register() closes
this window and matches the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212041703.2912=
182-1-yuanfuxie@stu.pku.edu.cn?part=3D1
