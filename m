Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3E1606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=db0JK3vl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19A2A112766;
	Wed, 16 Dec 2026 11:05:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD5EE11276E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2D22A609EC;
 Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82401F00936;
 Wed, 16 Dec 2026 11:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797419115;
 bh=691Xg+4PGHBvzaieGir0ofl4L7pB+GEvniCUOqPlV4g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=db0JK3vlPUT3fY3apddmdxM84GnlbJnmOQHO95FLldkVNJUmhf5bKW45e+FH2tQmN
 d4HnFvpwdODLn1kwslSfNGUJKz5YspIvxLhll26NUMmwGN4p6C0LiSOHjEcnYE01u8
 f844lVUW2MEWC8l7/B7s1pBDYc+XeZ+Liv773BUkhBGndsTWeppKZSANNfT/vPd4FQ
 +RLaqMyBLS8DU6n5jNT/CuuxcH4Tm1V62xyNvxSpXphQWuptnnmODBS8qdflQ2vZm1
 CS6Dy8zp+7LG6JDy+l5nEYarhWaHZIrnp3TwXwFII9pVUxjURTQrIxP52ed5PMk5Qu
 4oR2Yg42rb67w==
Message-ID: <sashiko-outbox-272840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 3/3] drm/panel: simple: Keep the enable GPIO as
 left by the bootloader
To: =?utf-8?b?TcOgeGltIFBlZHJhemEgUGFkaWxsYQ==?= <maximpedraza@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216104053.3457080-4-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
 <20261216104053.3457080-4-maximpedraza@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:05:15 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/panel: simple: enable_gpio state desync in
  panel_simple_probe()
- [Medium] drm/panel: simple: unchecked gpiod_direction_output() in
  panel_simple_resume()
--

commit 3e42df457f329e875cd44f2168e02c0b449b6823
Author: M=C3=A0xim Pedraza Padilla <maximpedraza@gmail.com>

drm/panel: simple: Keep the enable GPIO as left by the bootloader

This commit requests the panel enable GPIO with GPIOD_ASIS during probe
instead of GPIOD_OUT_LOW, and switches panel_simple_resume() to
gpiod_direction_output() so the GPIO direction is configured on power-up.

> diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel=
/panel-simple.c
> index 4455de340c346..65dc5add4b382 100644
> --- a/drivers/gpu/drm/panel/panel-simple.c
> +++ b/drivers/gpu/drm/panel/panel-simple.c
> @@ -336,7 +336,7 @@ static int panel_simple_resume(struct device *dev)
>  		return err;
>  	}
> =20
> -	gpiod_set_value_cansleep(p->enable_gpio, 1);
> +	gpiod_direction_output(p->enable_gpio, 1);
> =20
>  	if (p->desc->delay.prepare)
>  		msleep(p->desc->delay.prepare);

[Severity: Medium]
Should the return value of gpiod_direction_output() be checked here?

With GPIOD_ASIS in probe, output setup is deferred here.  If it fails (for
example on a GPIO expander error), p->supply stays enabled and
GPIOD_FLAG_IS_OUT remains unset, so panel_simple_suspend() later fails
with -EPERM when clearing the GPIO.

Because DRM_PANEL_SIMPLE does not depend on GPIOLIB and the
!CONFIG_GPIOLIB stub returns -ENOSYS even for a NULL desc, the check needs
to be guarded by if (p->enable_gpio) and disable p->supply on error.

> @@ -664,7 +664,7 @@ static struct panel_simple *panel_simple_probe(struct=
 device *dev)
>  		return ERR_CAST(panel->supply);
> =20
>  	panel->enable_gpio =3D devm_gpiod_get_optional(dev, "enable",
> -						     GPIOD_OUT_LOW);
> +						     GPIOD_ASIS);
>  	if (IS_ERR(panel->enable_gpio))
>  		return dev_err_cast_probe(dev, panel->enable_gpio,
>  					  "failed to request GPIO\n");

[Severity: High]
Does leaving enable_gpio untouched with GPIOD_ASIS desynchronize the
driver's power state from a bootloader-enabled panel?

panel_simple_probe() still leaves panel->base.prepared and
panel->base.enabled false, panel->supply unenabled, and the device in
RPM_SUSPENDED via pm_runtime_enable(), with no readout hook to adopt an
already-on panel.

When the display state is kept without calling drm_panel_prepare(),
regulator_late_cleanup() disables a non-always-on panel->supply at
late_initcall_sync while enable_gpio stays high, blanking the panel and
risking back-powering through the enable pin.

In the same handoff case, panels with p->ddc autosuspend 1000 ms after
panel_simple_get_modes() and turn off the active display.  Later DPMS off
or shutdown also hits the !panel->prepared and !panel->enabled guards in
drm_panel_unprepare() and drm_panel_disable(), leaving enable_gpio high.

Even without readout, if drm_panel_prepare() is never called,
pm_runtime_force_suspend() and panel_simple_shutdown() skip powering the
panel down because the device is already RPM_SUSPENDED and unprepared,
leaving enable_gpio asserted across suspend, shutdown, and removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104053.3457=
080-1-maximpedraza@gmail.com?part=3D3
