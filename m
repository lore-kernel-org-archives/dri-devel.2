Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A97606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpTTjYJF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4280810E8A8;
	Tue, 15 Dec 2026 09:21:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 086AD10E8A8
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:21:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29726609F4;
 Tue, 15 Dec 2026 09:21:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C671F00936;
 Tue, 15 Dec 2026 09:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797326489;
 bh=QLDF0J2V+MaU3vSk1FF3OkKLKU4vpeD5hs/80bMH4ow=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OpTTjYJFMSTZI4R/iKDLIsWXS+oTCXagjBMh13810yKcCkMPyZvv2fg9IvN7YSnbd
 +/Zh34pe14Mk/0hbBafmIJ5i9NCJHZj7XK9qxcjJCUS5HLqdsM9QM1CMZtHJXMPP8H
 wtybtaoZqwClAZG9PPe8Ff3XK8ccmtSWPBkOoYv9g0FpZBPWSFlRWkSN8MsRDIuMIe
 KwFYwM/uDcUjzWGyHwiUYIwEDucPuLmVB8gPbPXZ6DPzDwghemu7sfL6nD8MphiHTw
 phdZbKVTQXkdv8RTHKobHEDQ6Tw5mFU3kxdEK10MeXnTsECmNRoxulLngyFpbdhYFb
 gszKLecLi0OAw==
Message-ID: <sashiko-outbox-270295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/mediatek: Wait for the mutex driver to bind
To: "Karp Arabachyan" <karpacho8@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-mtk-drm-probe-order-v1-2-67d5723e5fba@gmail.com>
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
 <20261215-mtk-drm-probe-order-v1-2-67d5723e5fba@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:21:29 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/mediatek: unlocked device_is_bound() without link in
  mtk_drm_bind()
- [Low] drm/mediatek: Fixes trailer cites e1e4f7fea375 instead of
  119f5173628a
--

commit ef16f802f7ea0f2f22cadeb75d8328b7755cabcc
Author: Karp Arabachyan <karpacho8@gmail.com>

> drm/mediatek: Wait for the mutex driver to bind
>
> mtk_drm_bind() looks the mutex up by its device node and goes on as
> soon as the device exists. The mutex is not a component, so its driver
> may not have bound yet: it may be still to come in the probe order or
> have deferred its own probe. mtk_crtc_create() then calls
> mtk_mutex_get() on it, which dereferences the driver data the mutex
> driver has not set yet.
>
> Defer the bind until the mutex driver is bound, as it is already
> deferred until the mutex device exists.
>
> Fixes: e1e4f7fea375 ("soc / drm: mediatek: Move mtk mutex driver to soc f=
older")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>

[Severity: Low]
Should the Fixes tag cite 119f5173628a ("drm/mediatek: Add DRM Driver for
Mediatek SoC MT8173.") instead of e1e4f7fea375 ("soc / drm: mediatek: Move
mtk mutex driver to soc folder")?

The soc-folder move only relocated the mutex driver.  The unbound lookup
via of_find_device_by_node() and the unconditional dev_get_drvdata()
dereference were already present in the initial MT8173 DRM driver commit,
where the mutex driver could already defer its probe on devm_clk_get().

> diff --git a/drivers/gpu/drm/mediatek/mtk_drm_drv.c b/drivers/gpu/drm/med=
iatek/mtk_drm_drv.c
> index b2bceab416cc6..26417856ca14e 100644
> --- a/drivers/gpu/drm/mediatek/mtk_drm_drv.c
> +++ b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
> @@ -639,6 +639,14 @@ static int mtk_drm_bind(struct device *dev)
>  		return -EPROBE_DEFER;
>  	}
> =20
> +	/* The mutex is not a component: its driver may not be bound yet */
> +	if (!device_is_bound(&pdev->dev)) {
> +		dev_dbg(dev, "Waiting for disp-mutex driver %pOF\n",
> +			private->mutex_node);
> +		put_device(&pdev->dev);
> +		return -EPROBE_DEFER;
> +	}
> +
>  	private->mutex_dev =3D &pdev->dev;
>  	private->mtk_drm_bound =3D true;
>  	private->dev =3D dev;

[Severity: High]
Can calling device_is_bound(&pdev->dev) without holding
device_lock(&pdev->dev) race with mediatek-mutex unbinding and still lead
to a NULL pointer dereference or use-after-free on struct mtk_mutex_ctx?

device_is_bound() requires the device lock.  During unbind,
__device_release_driver() frees devres (including struct mtk_mutex_ctx)
and clears drvdata to NULL before detaching knode_driver:

CPU0                              CPU1
__device_release_driver()
  device_unbind_cleanup()
    devres_release_all()
    dev_set_drvdata(dev, NULL)
                                  mtk_drm_bind()
                                    device_is_bound(&pdev->dev) -> true
  klist_remove(&knode_driver)
                                    ...
                                    mtk_mutex_get()
                                      mtx->mutex[i].claimed  <-- NULL deref

Even with device_lock(&pdev->dev) held around the check, mtk_mutex_driver
does not set suppress_bind_attrs and can be unbound via sysfs or module
unload right after mtk_drm_bind() checks it or after DRM bind completes,
leaving mtk_crtc->mutex pointing into freed memory.

Adding a supplier link with device_link_add(dev, &pdev->dev,
DL_FLAG_AUTOREMOVE_CONSUMER) under device_lock(&pdev->dev) (as in
sun8i_mixer_bind()) would close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mtk-drm-pr=
obe-order-v1-0-67d5723e5fba@gmail.com?part=3D2
