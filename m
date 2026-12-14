Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA82F606A331
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mevu8muU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E75A10F6DF;
	Mon, 14 Dec 2026 14:49:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A94DC10F6DF
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:48:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0881C429F8;
 Mon, 14 Dec 2026 14:48:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38AE81F00936;
 Mon, 14 Dec 2026 14:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259737;
 bh=vVLsx9r4/UFqHsgwehPTYLiI4yywllg+fSjsK+FkxDI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mevu8muUy0VEuEjDkjwXz3u5t+ywGz8GtChocouJ64bz5erqAb5Saxx2Xa0ftMjTL
 lJM773PfcrBXWcrZRSBDoZ+J+iTdQpjEdRhFExJHi8Drf6Hnuc1kTYRqdzkPyTZN5H
 qgFPG2erFm48nZLhHkiS9LizrmoHJcjZj/ojzcWMiT0OL1JGT+Zr34a7YcX9HIAviR
 3InEQsAv5mXUTHkNznAeXKzzv90ANW+f6WZ8fJSEZD4dXGZHQzAk39Ibyjr+4Qovdi
 ODwTl7Vfn+fi5YBE/7uKZJX+gT7Vt3gp0j5wCELnm+bPOi21yIY2SNLyEmVvsEouYS
 rPOoExlWbRkeA==
Message-ID: <sashiko-outbox-268767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] fbdev: acquire firmware framebuffer apertures
 before mapping
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>,
 "Ard Biesheuvel" <ardb@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Javier
 Martinez Canillas" <javierm@redhat.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime
 Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>,
 "Helge Deller" <deller@gmx.de>, "Hans
 de Goede" <hansg@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-efi-earlycon-v4-2-b4b2bb62a6e4@yandex-team.ru>
References: <20261214-efi-earlycon-v4-0-b4b2bb62a6e4@yandex-team.ru>
 <20261214-efi-earlycon-v4-2-b4b2bb62a6e4@yandex-team.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 14:48:56 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fbdev: simplefb: AB-BA deadlock on -EPROBE_DEFER after early
  aperture acquire
--

commit ff5bac122dfe845475322e1f30a173cf4e789057
Author: Mikhail Rudenko <xyzzy@yandex-team.ru>

fbdev: acquire firmware framebuffer apertures before mapping

This commit moves devm_aperture_acquire_for_platform_device() ahead of
framebuffer mapping in efifb_probe() and simplefb_probe() so each driver
claims its aperture before mapping the range.

> diff --git a/drivers/video/fbdev/simplefb.c b/drivers/video/fbdev/simplef=
b.c
> index 60e5dcec201ff..f682ead384bf6 100644
> --- a/drivers/video/fbdev/simplefb.c
> +++ b/drivers/video/fbdev/simplefb.c
> @@ -599,6 +599,12 @@ static int simplefb_probe(struct platform_device *pd=
ev)
>  	par->size =3D info->fix.smem_len;
> =20
>  	info->fbops =3D &simplefb_ops;
> +	ret =3D devm_aperture_acquire_for_platform_device(pdev, par->base, par-=
>size);
> +	if (ret) {
> +		dev_err(&pdev->dev, "Unable to acquire aperture: %d\n", ret);
> +		goto error_fb_release;
> +	}
> +
>  	info->screen_base =3D ioremap_wc(info->fix.smem_start,
>  				       info->fix.smem_len);
>  	if (!info->screen_base) {

[Severity: High]
Can acquiring the aperture here introduce an ABBA deadlock between
device_lock(&pdev->dev) and apertures_lock when probe defers?

simplefb_clocks_get(), simplefb_regulators_get(), and
simplefb_attach_genpds() run after this point and can return -EPROBE_DEFER
on Device Tree systems.  When probe defers, really_probe() runs
devm_aperture_acquire_release() while still holding device_lock(&pdev->dev).

If devm_aperture_acquire_release() reads ap->dev before a concurrent native
GPU driver enters aperture_detach_devices() and clears ap->dev, the two
paths lock in opposite orders:

CPU0                              CPU1
----                              ----
lock(&pdev->dev.mutex)
                                  lock(&apertures_lock)
lock(&apertures_lock)
                                  lock(&pdev->dev.mutex)

 *** DEADLOCK ***

CPU0: __device_attach() -> really_probe() -> device_unbind_cleanup()
      -> devm_aperture_acquire_release()
CPU1: aperture_detach_devices() -> aperture_detach_platform_device()
      -> platform_device_unregister() -> device_del()

Both simplefb and the native GPU driver hang during boot, and any later
driver acquiring apertures_lock blocks as well.

Moving clock, regulator, and genpd acquisition ahead of
devm_aperture_acquire_for_platform_device(), as simpledrm_device_create()
does, avoids publishing the aperture across -EPROBE_DEFER since none of
them use info->screen_base.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-efi-earlyc=
on-v4-0-b4b2bb62a6e4@yandex-team.ru?part=3D2
