Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F277D606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbx1tot1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6194310E605;
	Tue, 22 Dec 2026 20:19:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34B4F10E844
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:19:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 109726022E;
 Tue, 22 Dec 2026 20:19:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956111F000DA;
 Tue, 22 Dec 2026 20:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797970755;
 bh=RWJb8CXeokg7+UQLMs2aZl59Zwm85R6WdlOu2Oor5gk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Kbx1tot1mzxMvX0rQpxu0To+hVJemOyxa44qc29okW2Ls/vEjIvaIC2PpMNwr6xSF
 Xc8Mt3+J0ztO9EkAdcM/wg0cRgEW4rren8Si8Ht461g6aAVuM/LvJptiQxGXA3pjd0
 qpueFyZ8AfHjXqpBfn+Zf3exwBxtj9QPFvMCAhm3TM2KZaLwU2+tNUcKiBR//sUdER
 9Lslsmz2fwAG2sHcgmS4GZweyl/kDijanHU81TY4YA1qLGIjQiBbUaKblGeXraslNf
 CNJLYj+xFZbGmmStZMU3eCxbBOE7fP9w7nitxv0HbNAAJg9zPAV4qqIf456bdF2f6t
 T3It5ng6haWlw==
Message-ID: <sashiko-outbox-284918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] drm/meson: serialize component unbind with shutdown
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
 <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:19:15 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/meson: meson_drv_bind_master() races with
  meson_drv_shutdown()
--

commit 46b999f6e6a6dc8aa7472a5d3216de5696e287db
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: serialize component unbind with shutdown

This commit adds meson_shutdown_lock to serialize drvdata access between
meson_drv_unbind() and meson_drv_shutdown(), and moves
platform_set_drvdata() after drm_dev_register().

> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/me=
son_drv.c
> index 910dc3b5be464..dbf5c75b51687 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c
> @@ -461,12 +461,11 @@ static int meson_drv_bind_master(struct device *dev=
, bool has_components)
> =20
>  	drm_kms_helper_poll_init(drm);
> =20
> -	platform_set_drvdata(pdev, priv);
> -
>  	ret =3D drm_dev_register(drm, 0);
>  	if (ret)
>  		goto uninstall_irq;
> =20
> +	platform_set_drvdata(pdev, priv);
>  	drm_client_setup(drm, NULL);
> =20
>  	return 0;

[Severity: Medium]
Can meson_drv_bind_master() still race with meson_drv_shutdown() because
bind never takes meson_shutdown_lock?

In component mode, a sysfs bind of meson-dw-hdmi goes through
device_driver_attach() -> __driver_probe_device() without incrementing
probe_count, so wait_for_device_probe() in device_shutdown() does not
wait for it, and bind does not hold the master device lock.

CPU0 (sysfs bind)                  CPU1 (reboot)
meson_dw_hdmi_probe()
  component_add()
    meson_drv_bind_master()
      drm_kms_helper_poll_init()
      drm_dev_register()
                                   device_shutdown()
                                     meson_drv_shutdown()
                                       mutex_lock(&meson_shutdown_lock)
                                       platform_get_drvdata() /* NULL */
                                       mutex_unlock(&meson_shutdown_lock)
      platform_set_drvdata()
      drm_client_setup()  <-- display stays active after shutdown

Delaying platform_set_drvdata() widens the window where shutdown sees
NULL and skips display teardown, leaving polling and scanout active into
meson_ee_pwrc_shutdown(). That risks the reboot hang fixed by
fa0c16caf3d7 ("drm: meson_drv add shutdown function").

Two related races remain on the same path: platform_set_drvdata() writes
dev->driver_data without meson_shutdown_lock or release-acquire ordering
against meson_drv_shutdown() on arm64, and shutdown can still finish
before drm_client_setup() runs and re-enables scanout.

Synchronizing meson_drv_bind_master() with meson_shutdown_lock across
publishing drvdata and setting up the display would close these windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-meson-flip=
-fixes-v1-0-888a015f0f3c@baylibre.com?part=3D6
